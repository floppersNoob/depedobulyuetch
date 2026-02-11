import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import react from '@vitejs/plugin-react';

export default defineConfig({
    plugins: [
        react(), // ✅ FIRST
        laravel({
            input: ['resources/js/app.jsx'],
            refresh: true, // Enable hot reload in development
            buildDirectory: 'build', // Use build directory for production assets
            buildSsrDirectory: 'bootstrap/ssr',
        }),
    ],
    base: '/', // Base URL for Vite assets in development
    server: {
        host: 'localhost', // Match development server
        port: 5173,
        strictPort: true,
    },
    build: {
        outDir: 'public/build',
        assetsDir: 'assets',
        manifest: true,
        rollupOptions: {
            output: {
                manualChunks: undefined, // Disable code splitting for simpler deployment
            },
        },
    },
});