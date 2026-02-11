Write-Host "🚀 Simple DPWH Development Start" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green

# Go to project directory
Set-Location $PSScriptRoot

# Clear caches
Write-Host "🧹 Clearing caches..." -ForegroundColor Yellow
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Build assets (creates manifest)
Write-Host "🔨 Building assets..." -ForegroundColor Yellow
npm run build

# Start Laravel server
Write-Host "🌐 Starting Laravel server..." -ForegroundColor Yellow
Write-Host "" -ForegroundColor White
Write-Host "📍 Application: http://127.0.0.1:8000/login" -ForegroundColor Green
Write-Host "👤 Admin Login: admin@dpwh / admin" -ForegroundColor Cyan
Write-Host "" -ForegroundColor White
Write-Host "💡 For UI changes, run 'npm run build' after editing React files" -ForegroundColor Magenta
Write-Host "⛔ Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host "" -ForegroundColor White

php artisan serve --host=127.0.0.1 --port=8000
