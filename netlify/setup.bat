@echo off
REM Quick Start Script for Login & Auth System

echo.
echo ========================================
echo  Login & Authentication System Setup
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo [✓] Node.js is installed
echo.

REM Install backend dependencies
echo Installing backend dependencies...
cd backend
echo.
npm install
echo.

REM Create .env file if it doesn't exist
if not exist .env (
    echo Creating .env file from template...
    copy .env.example .env
    echo Please edit the .env file with your settings if needed.
)

echo.
echo ========================================
echo  Setup Complete!
echo ========================================
echo.
echo To start the application:
echo.
echo 1. Backend server (in new terminal):
echo    cd backend
echo    npm start
echo.
echo 2. Frontend (in new terminal):
echo    cd frontend
echo    Start a local server (e.g., python -m http.server 8000)
echo.
echo Backend will run on: http://localhost:5000
echo Frontend can run on: http://localhost:8000
echo.
echo For more information, see README.md
echo.
pause
