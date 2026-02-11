Write-Host "🚀 DPWH Development Workflow" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# Go to project directory
Set-Location $PSScriptRoot

# Step 1: Clear all caches
Write-Host "🧹 Clearing caches..." -ForegroundColor Yellow
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan cache:clear 2>$null

# Step 2: Install/update dependencies
Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
composer install
npm install

# Step 3: Start Vite development server in background
Write-Host "⚡ Starting Vite development server..." -ForegroundColor Cyan
Start-Process -FilePath "npm" -ArgumentList "run dev" -WindowStyle Hidden

# Step 4: Wait for Vite to start
Write-Host "⏳ Waiting for Vite to initialize..." -ForegroundColor Gray
Start-Sleep -Seconds 5

# Step 5: Start Laravel development server
Write-Host "🌐 Starting Laravel development server..." -ForegroundColor Yellow
Write-Host "" -ForegroundColor White
Write-Host "📍 Laravel App: http://127.0.0.1:8000" -ForegroundColor Green
Write-Host "🔥 Vite Dev Server: http://localhost:5173" -ForegroundColor Green
Write-Host "🔑 Login Page: http://127.0.0.1:8000/login" -ForegroundColor Cyan
Write-Host "" -ForegroundColor White
Write-Host "💡 Hot reload is enabled - changes will auto-refresh!" -ForegroundColor Magenta
Write-Host "⛔ Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host "" -ForegroundColor White

php artisan serve --host=127.0.0.1 --port=8000
