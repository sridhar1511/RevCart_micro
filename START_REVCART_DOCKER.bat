@echo off
color 0A
echo ========================================
echo RevCart P2 Micro - Docker Deployment
echo ========================================
echo.

echo [1/3] Building all Docker images...
docker-compose -f docker-compose-complete.yml build

echo.
echo [2/3] Starting all services...
docker-compose -f docker-compose-complete.yml up -d

echo.
echo [3/3] Waiting for services to start...
timeout /t 30

echo.
echo ========================================
echo RevCart P2 Micro Started Successfully!
echo ========================================
echo.
echo Access Points:
echo Frontend:     http://localhost:4200
cdecho API Gateway:  http://localhost:8080
echo Consul:       http://localhost:8500
echo.
echo Databases:
echo Users DB:     localhost:3307
echo Products DB:  localhost:3308
echo Orders DB:    localhost:3309
echo Payments DB:  localhost:3310
echo Delivery DB:  localhost:3311
echo MongoDB:      localhost:27018
echo Redis:        localhost:6379
echo.
echo To stop all services: docker-compose -f docker-compose-complete.yml down
echo To view logs: docker-compose -f docker-compose-complete.yml logs -f
echo.
pause