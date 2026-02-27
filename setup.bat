@echo off
echo ========================================
echo University Management System - Setup
echo ========================================
echo.

echo Step 1: Installing dependencies...
call npm install
echo.

echo Step 2: Generating Prisma Client...
call npx prisma generate
echo.

echo Step 3: Pushing database schema...
call npx prisma db push
echo.

echo Step 4: Starting development server...
echo The app will be available at http://localhost:3000
echo.
call npm run dev

pause
