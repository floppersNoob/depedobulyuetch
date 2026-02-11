<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <title inertia>{{ config('app.name', 'DPWH') }}</title>

        <!-- Favicon -->
        <link rel="icon" type="image/x-icon" href="{{ asset('favicon.ico?v=' . time()) }}">
        <link rel="icon" type="image/png" sizes="32x32" href="{{ asset('assets/images/DPWH_logo.png?v=' . time()) }}">
        <link rel="icon" type="image/png" sizes="16x16" href="{{ asset('assets/images/DPWH_logo.png?v=' . time()) }}">
        <link rel="apple-touch-icon" sizes="180x180" href="{{ asset('assets/images/DPWH_logo.png?v=' . time()) }}">
        <link rel="shortcut icon" href="{{ asset('favicon.ico?v=' . time()) }}">

        <!-- Fonts -->
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600&display=swap" rel="stylesheet" />

    
       @routes
        @viteReactRefresh
        @vite('resources/js/app.jsx')
        @inertiaHead
    <body class="font-sans antialiased">
        @inertia
    </body>
</html>
