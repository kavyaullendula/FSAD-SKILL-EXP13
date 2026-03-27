#!/usr/bin/env sh
set -e
if [ -x ./mvnw ]; then
  ./mvnw clean package -DskipTests
else
  mvn -B clean package -DskipTests
fi

echo "Backend packaged. JAR will be in target/"
