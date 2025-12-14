@echo off
color 0A
echo ========================================
echo RevCart Microservices - Starting...
echo ========================================
echo.

echo [1/6] Starting API Gateway (Port 8090)...
start "API Gateway" cmd /k "cd backend-services\api-gateway && mvn spring-boot:run"
timeout /t 20

echo [2/6] Starting User Service (Port 8081)...
start "User Service" cmd /k "cd backend-services\user-service && mvn spring-boot:run"
timeout /t 20

echo [3/6] Starting Product Service (Port 8082)...
start "Product Service" cmd /k "cd backend-services\product-service && mvn spring-boot:run"
timeout /t 20

echo [4/6] Starting Cart Service (Port 8083)...
start "Cart Service" cmd /k "cd backend-services\cart-service && mvn spring-boot:run"
timeout /t 20

echo [5/6] Starting Order Service (Port 8084)...
start "Order Service" cmd /k "cd backend-services\order-service && mvn spring-boot:run"
timeout /t 20

echo [6/6] Starting Frontend (Port 4200)...
start "RevCart Frontend" cmd /k "cd frontend-services\shell-app && npm start"

echo.
echo ========================================
echo ALL SERVICES STARTING!
echo ========================================
echo.
echo Wait 3-4 minutes for all services to start
echo.
echo ACCESS POINTS:
echo Frontend:     http://localhost:4200
echo API Gateway:  http://localhost:8090
echo.
echo TEST API:
echo http://localhost:8090/api/products
echo.
pause