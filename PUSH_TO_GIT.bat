@echo off
color 0A
echo ========================================
echo RevCart P2 Micro - Git Setup and Push
echo ========================================
echo.

echo [1/6] Initializing Git repository...
git init

echo.
echo [2/6] Adding all files to Git...
git add .

echo.
echo [3/6] Creating initial commit...
git commit -m "Initial commit: RevCart P2 Micro - Complete microservices application with Docker support"

echo.
echo [4/6] Setting up remote repository...
echo Please enter your GitHub repository URL (e.g., https://github.com/username/revcart-p2-micro.git):
set /p REPO_URL=

git remote add origin %REPO_URL%

echo.
echo [5/6] Pushing to GitHub...
git branch -M main
git push -u origin main

echo.
echo [6/6] Git setup complete!
echo ========================================
echo RevCart P2 Micro pushed to Git successfully!
echo ========================================
echo.
echo Repository: %REPO_URL%
echo Branch: main
echo.
pause