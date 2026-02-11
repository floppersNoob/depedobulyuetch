Write-Host "Starting DPWH System in Development Mode..." -ForegroundColor Green

# Go to project directory
Set-Location $PSScriptRoot

# Clear cache for development
Write-Host "Clearing cache for development..." -ForegroundColor Yellow
php artisan config:clear
php artisan route:clear
php artisan view:clear
php artisan cache:clear 2>$null

# Start Laravel development server
Write-Host "Starting Laravel development server..." -ForegroundColor Yellow
Write-Host "Server will be available at: http://127.0.0.1:8000" -ForegroundColor Cyan
Write-Host "Login page: http://127.0.0.1:8000/login" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray

php artisan serve --host=127.0.0.1 --port=8000
