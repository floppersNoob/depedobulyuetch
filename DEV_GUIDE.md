# Development Guide for DPWH System

## 🚀 Quick Start

### Option 1: Full Development Workflow (Recommended)
```powershell
.\dev-workflow.ps1
```
This script:
- Clears all caches
- Installs dependencies
- Starts Vite dev server with hot reload
- Starts Laravel dev server
- Opens all necessary URLs

### Option 2: Simple Laravel Server
```powershell
php artisan serve --host=127.0.0.1 --port=8000
```

### Option 3: Laravel + Vite (Manual)
Terminal 1:
```powershell
npm run dev
```

Terminal 2:
```powershell
php artisan serve --host=127.0.0.1 --port=8000
```

## 📍 Development URLs

- **Laravel App**: http://127.0.0.1:8000
- **Login Page**: http://127.0.0.1:8000/login
- **Vite Dev Server**: http://localhost:5173

## 🔧 Development Features Enabled

- ✅ **Debug Mode**: Detailed error messages
- ✅ **Hot Reload**: Auto-refresh on file changes
- ✅ **No Cache**: Real-time updates
- ✅ **Detailed Logs**: Full stack traces

## 📝 Working with UI/Features

### When updating React Components:
1. Edit files in `resources/js/`
2. Save changes - they auto-refresh in browser
3. Check browser console for errors

### When updating Laravel Backend:
1. Edit controllers/models/routes
2. Changes take effect immediately
3. Check Laravel logs for errors

### When updating Styles:
1. Edit CSS/Tailwind files
2. Changes auto-compile via Vite
3. Browser refreshes automatically

## 🐛 Debugging Tips

### Laravel Errors:
- Check terminal output for detailed errors
- View `storage/logs/laravel.log` for full logs
- Use `dd($variable)` in controllers for debugging

### Frontend Errors:
- Check browser console (F12)
- Network tab shows failed requests
- React DevTools for component debugging

## 🔄 Common Development Commands

```powershell
# Clear specific cache
php artisan config:clear
php artisan route:clear
php artisan view:clear

# Run migrations
php artisan migrate

# Create new controller
php artisan make:controller MyController

# Install new package
composer require package-name
npm install package-name
```
