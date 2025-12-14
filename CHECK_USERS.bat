@echo off
color 0A
echo ========================================
echo RevCart - Checking Users in Database
echo ========================================
echo.

echo Checking users in user_service_db...
mysql -h localhost -P 3307 -u root -proot -e "USE user_service_db; SELECT id, email, name, role, email_verified, is_verified FROM users;"

if %errorlevel% neq 0 (
    echo [ERROR] Failed to connect to user database on port 3307!
    echo Trying alternative connection on port 3306...
    mysql -h localhost -P 3306 -u root -padmin -e "USE user_service_db; SELECT id, email, name, role, email_verified, is_verified FROM users;"
)

echo.
pause