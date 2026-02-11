<?php

namespace App\Providers;

use Illuminate\Support\Facades\Vite;
use Illuminate\Support\ServiceProvider;
use Inertia\Inertia;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Vite::prefetch(concurrency: 3);
        
        // Share asset URLs with all Inertia responses
        try {
            Inertia::share([
                'assetUrl' => asset(''),
            ]);
        } catch (\Exception $e) {
            // Fallback if asset() fails
            Inertia::share([
                'assetUrl' => '/dpwh_project/public/',
            ]);
        }
    }
}
