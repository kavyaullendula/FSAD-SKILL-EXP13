#!/usr/bin/env node
// Simple runtime env injection for a static React build.
// Usage: node inject-env.js <buildDir> <VAR_NAME> <VAR_VALUE>

const fs = require('fs');
const path = require('path');

const args = process.argv.slice(2);
if (args.length < 3) {
  console.error('Usage: node inject-env.js <buildDir> <VAR_NAME> <VAR_VALUE>');
  process.exit(2);
}

const [buildDir, varName, varValue] = args;
const indexPath = path.join(buildDir, 'index.html');

if (!fs.existsSync(indexPath)) {
  console.error('index.html not found in buildDir:', indexPath);
  process.exit(1);
}

let html = fs.readFileSync(indexPath, 'utf8');
// Insert a small script to expose window.__RUNTIME__
const marker = '<head>';
const snippet = `\n  <script>window.__RUNTIME__ = window.__RUNTIME__ || {}; window.__RUNTIME__.${varName} = ${JSON.stringify(varValue)};</script>\n`;
if (html.includes(snippet)) {
  console.log('Snippet already present');
} else if (html.includes(marker)) {
  html = html.replace(marker, marker + snippet);
  fs.writeFileSync(indexPath, html, 'utf8');
  console.log('Injected', varName, 'into', indexPath);
} else {
  console.error('Failed to inject - <head> tag not found in index.html');
  process.exit(1);
}
