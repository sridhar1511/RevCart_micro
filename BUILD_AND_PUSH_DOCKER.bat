@echo off
color 0A
echo ========================================
echo RevCart - Building and Pushing to Docker
echo ========================================
echo.

echo [1/10] Building Backend Services...
cd backend-services

echo Building User Service...
cd user-service
docker build -t revcart/user-service:latest .
cd ..

echo Building Product Service...
cd product-service
docker build -t revcart/product-service:latest .
cd ..

echo Building Cart Service...
cd cart-service
docker build -t revcart/cart-service:latest .
cd ..

echo Building Order Service...
cd order-service
docker build -t revcart/order-service:latest .
cd ..

echo Building Payment Service...
cd payment-service
docker build -t revcart/payment-service:latest .
cd ..

echo Building Delivery Service...
cd delivery-service
docker build -t revcart/delivery-service:latest .
cd ..

echo Building Notification Service...
cd notification-service
docker build -t revcart/notification-service:latest .
cd ..

echo Building Analytics Service...
cd analytics-service
docker build -t revcart/analytics-service:latest .
cd ..

echo Building API Gateway...
cd api-gateway
docker build -t revcart/api-gateway:latest .
cd ..

cd ..

echo [2/10] Building Frontend...
cd frontend-services\shell-app
docker build -t revcart/frontend:latest .
cd ..\..

echo [3/10] All images built successfully!
echo.
echo To push to Docker Hub (optional):
echo docker push revcart/user-service:latest
echo docker push revcart/product-service:latest
echo docker push revcart/cart-service:latest
echo docker push revcart/order-service:latest
echo docker push revcart/payment-service:latest
echo docker push revcart/delivery-service:latest
echo docker push revcart/notification-service:latest
echo docker push revcart/analytics-service:latest
echo docker push revcart/api-gateway:latest
echo docker push revcart/frontend:latest
echo.
pause