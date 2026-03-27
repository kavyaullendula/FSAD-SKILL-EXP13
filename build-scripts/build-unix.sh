#!/usr/bin/env sh
# Build frontend and backend on Unix-like systems
set -e
FRONTEND_DIR=skill-11-react-api-integration
BACKEND_DIR=.

echo "Building React frontend in $FRONTEND_DIR..."
if [ -f "$FRONTEND_DIR/package.json" ]; then
  (cd "$FRONTEND_DIR" && npm install)
  (cd "$FRONTEND_DIR" && npm run build)
else
  echo "package.json not found in $FRONTEND_DIR - skipping frontend build"
fi

# Inject runtime envs
echo "Injecting runtime env into frontend build..."
node "$(dirname "$0")/inject-env.js" "$(pwd)/$FRONTEND_DIR/build" "API_URL" "http://localhost:8080/api" || echo "inject-env failed"

# Package backend
echo "Packaging backend (Maven)..."
if [ -x ./mvnw ]; then
  ./mvnw clean package -DskipTests
else
  mvn -B clean package -DskipTests
fi

echo "Build completed."
