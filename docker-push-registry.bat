@echo off
echo ========================================
echo RevCart - Push to Docker Registry
echo ========================================

REM Replace 'yourusername' with your Docker Hub username
set DOCKER_USERNAME=yourusername

echo Building and pushing all services...

REM Build and push each service
docker build -t %DOCKER_USERNAME%/revcart-p2-user-service:latest ./backend-services/user-service
docker push %DOCKER_USERNAME%/revcart-p2-user-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-product-service:latest ./backend-services/product-service
docker push %DOCKER_USERNAME%/revcart-p2-product-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-cart-service:latest ./backend-services/cart-service
docker push %DOCKER_USERNAME%/revcart-p2-cart-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-order-service:latest ./backend-services/order-service
docker push %DOCKER_USERNAME%/revcart-p2-order-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-payment-service:latest ./backend-services/payment-service
docker push %DOCKER_USERNAME%/revcart-p2-payment-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-delivery-service:latest ./backend-services/delivery-service
docker push %DOCKER_USERNAME%/revcart-p2-delivery-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-notification-service:latest ./backend-services/notification-service
docker push %DOCKER_USERNAME%/revcart-p2-notification-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-analytics-service:latest ./backend-services/analytics-service
docker push %DOCKER_USERNAME%/revcart-p2-analytics-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-api-gateway:latest ./backend-services/api-gateway
docker push %DOCKER_USERNAME%/revcart-p2-api-gateway:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-config-server:latest ./infrastructure/config-server
docker push %DOCKER_USERNAME%/revcart-p2-config-server:latest

echo All services pushed successfully!