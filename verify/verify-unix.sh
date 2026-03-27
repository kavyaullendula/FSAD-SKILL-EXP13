#!/usr/bin/env sh
set -e

echo "Checking backend API root..."
if ! curl -s -I http://localhost:8080/api/ >/dev/null; then
  echo "Backend not reachable";
  exit 1;
fi

echo "Checking frontend index..."
if ! curl -s -I http://localhost/ >/dev/null; then
  echo "Frontend not reachable";
  exit 1;
fi

echo "All checks passed."
