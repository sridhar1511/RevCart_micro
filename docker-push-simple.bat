@echo off
echo ========================================
echo RevCart P2 - Push Core Services to Docker Registry
echo ========================================

REM Replace 'yourusername' with your Docker Hub username
set DOCKER_USERNAME=yourusername

echo Building and pushing core services...

docker build -t %DOCKER_USERNAME%/revcart-p2-user-service:latest ./backend-services/user-service
docker push %DOCKER_USERNAME%/revcart-p2-user-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-product-service:latest ./backend-services/product-service
docker push %DOCKER_USERNAME%/revcart-p2-product-service:latest

docker build -t %DOCKER_USERNAME%/revcart-p2-cart-service:latest ./backend-services/cart-service
docker push %DOCKER_USERNAME%/revcart-p2-cart-service:latest

echo Core services pushed successfully!