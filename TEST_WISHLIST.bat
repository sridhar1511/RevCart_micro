@echo off
color 0A
echo ========================================
echo RevCart - Testing Wishlist Functionality
echo ========================================
echo.

echo [1/3] Testing Wishlist API endpoints...
echo.

echo Testing GET wishlist for user 1:
curl -s "http://localhost:8090/api/wishlist/1" | echo.
echo.

echo Testing ADD to wishlist (product 1 for user 1):
curl -s -X POST "http://localhost:8090/api/wishlist/1/add/1" | echo.
echo.

echo Testing GET wishlist again to verify addition:
curl -s "http://localhost:8090/api/wishlist/1" | echo.
echo.

echo [2/3] Testing duplicate addition (should not create duplicate):
curl -s -X POST "http://localhost:8090/api/wishlist/1/add/1" | echo.
echo.

echo Testing GET wishlist to verify no duplicate:
curl -s "http://localhost:8090/api/wishlist/1" | echo.
echo.

echo [3/3] Testing REMOVE from wishlist:
curl -s -X DELETE "http://localhost:8090/api/wishlist/1/remove/1" | echo.
echo.

echo Final GET wishlist to verify removal:
curl -s "http://localhost:8090/api/wishlist/1" | echo.

echo.
echo ========================================
echo Wishlist Test Complete!
echo ========================================
echo.
echo Check the frontend at: http://localhost:4200/products
echo Try adding/removing items from wishlist
echo.
pause