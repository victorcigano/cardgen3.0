#!/bin/bash
set -e

echo "Building application..."
./gradlew build --no-daemon

echo "Starting application..."
java -Dserver.port=${PORT:-8080} -jar build/libs/CardGeneratorVictorNicolauNeto-0.0.1-SNAPSHOT.jar