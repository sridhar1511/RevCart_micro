@echo off
echo Building all services locally...

REM Build Maven projects first
echo Building Maven projects...
mvn clean package -DskipTests

REM Build Docker images
echo Building Docker images...
docker-compose build

echo All services built successfully!
echo To start: docker-compose up -d