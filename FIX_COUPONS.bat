@echo off
color 0A
echo ========================================
echo RevCart - Fixing Coupon Issues
echo ========================================
echo.

echo [1/3] Connecting to Order Service Database...
echo Inserting coupon data into order_service_db...

mysql -h localhost -P 3309 -u root -proot < INSERT_COUPONS.sql

if %errorlevel% neq 0 (
    echo [ERROR] Failed to insert coupons into order database!
    echo Trying alternative connection...
    mysql -h localhost -P 3306 -u root -padmin < INSERT_COUPONS.sql
)

echo.
echo [2/3] Verifying coupon data...
mysql -h localhost -P 3309 -u root -proot -e "USE order_service_db; SELECT COUNT(*) as coupon_count FROM coupons;"

echo.
echo [3/3] Testing coupon API endpoint...
echo Testing: http://localhost:8090/api/coupons
curl -s http://localhost:8090/api/coupons | echo.

echo.
echo ========================================
echo Coupon Fix Complete!
echo ========================================
echo.
echo You can now access coupons at:
echo Frontend: http://localhost:4200/coupons
echo API: http://localhost:8090/api/coupons
echo.
pause