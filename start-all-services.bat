@echo off
echo Starting all RevCart microservices...

echo Starting Product Service on port 8082...
start "Product Service" cmd /k "cd backend-services\product-service && mvn spring-boot:run"

timeout /t 5

echo Starting Cart Service on port 8083...
start "Cart Service" cmd /k "cd backend-services\cart-service && mvn spring-boot:run"

timeout /t 5

echo Starting Order Service on port 8084...
start "Order Service" cmd /k "cd backend-services\order-service && mvn spring-boot:run"

timeout /t 5

echo Starting Payment Service on port 8085...
start "Payment Service" cmd /k "cd backend-services\payment-service && mvn spring-boot:run"

timeout /t 5

echo Starting Delivery Service on port 8086...
start "Delivery Service" cmd /k "cd backend-services\delivery-service && mvn spring-boot:run"

timeout /t 5

echo Starting Notification Service on port 8087...
start "Notification Service" cmd /k "cd backend-services\notification-service && mvn spring-boot:run"

timeout /t 5

echo Starting Analytics Service on port 8088...
start "Analytics Service" cmd /k "cd backend-services\analytics-service && mvn spring-boot:run"

timeout /t 10

echo Starting API Gateway on port 8080...
start "API Gateway" cmd /k "cd backend-services\api-gateway && mvn spring-boot:run"

echo All services are starting...
echo Check Consul UI at: http://localhost:8500
echo API Gateway will be at: http://localhost:8080
pause