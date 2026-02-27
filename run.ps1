# Bypass execution policy for this session
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Change to project directory
Set-Location "c:\Users\Gebrehiwot\Desktop\university-management-system-main\university-management-system-main"

Write-Host "Installing dependencies..." -ForegroundColor Green
npm install

Write-Host "Generating Prisma Client..." -ForegroundColor Green
npx prisma generate

Write-Host "Pushing database schema..." -ForegroundColor Green
npx prisma db push

Write-Host "Starting development server..." -ForegroundColor Green
Write-Host "The app will be available at http://localhost:3000" -ForegroundColor Cyan
npm run dev
