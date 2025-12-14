@echo off
color 0A
echo ========================================
echo RevCart - Adding Test Users
echo ========================================
echo.

echo Inserting test users into user_service_db...
mysql -h localhost -P 3307 -u root -proot < INSERT_TEST_USERS.sql

if %errorlevel% neq 0 (
    echo [ERROR] Failed to insert users into user database!
    echo Trying alternative connection...
    mysql -h localhost -P 3306 -u root -padmin < INSERT_TEST_USERS.sql
)

echo.
echo ========================================
echo Test Users Added Successfully!
echo ========================================
echo.
echo You can now login with:
echo Email: user@test.com     Password: password123
echo Email: admin@test.com    Password: password123  (Admin)
echo Email: john@example.com  Password: password123
echo Email: jane@example.com  Password: password123
echo.
pause