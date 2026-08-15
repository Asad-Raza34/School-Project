import defaultTheme from 'tailwindcss/defaultTheme';
import forms from '@tailwindcss/forms';

/** @type {import('tailwindcss').Config} */
export default {
    darkMode: 'class',

    content: [
        './vendor/laravel/framework/src/Illuminate/Pagination/resources/views/*.blade.php',
        './storage/framework/views/*.php',
        './resources/views/**/*.blade.php',
        './resources/js/**/*.js',
    ],

    theme: {
        extend: {
            fontFamily: {
                sans: ['Figtree', ...defaultTheme.fontFamily.sans],
            },
            colors: {
                ink: {
                    50: '#f8fafc',
                    100: '#eef2f7',
                    200: '#d8e0eb',
                    500: '#65758b',
                    700: '#334155',
                    900: '#0f172a',
                },
                brand: {
                    50: '#ecfeff',
                    100: '#cffafe',
                    500: '#06b6d4',
                    600: '#0891b2',
                    700: '#0e7490',
                },
            },
            boxShadow: {
                soft: '0 18px 55px -28px rgba(15, 23, 42, 0.45)',
                glow: '0 0 0 1px rgba(34, 211, 238, 0.18), 0 18px 40px -28px rgba(6, 182, 212, 0.85)',
            },
            keyframes: {
                bell: {
                    '0%, 100%': { transform: 'rotate(0)' },
                    '20%': { transform: 'rotate(12deg)' },
                    '40%': { transform: 'rotate(-10deg)' },
                    '60%': { transform: 'rotate(7deg)' },
                    '80%': { transform: 'rotate(-5deg)' },
                },
                pulseGlow: {
                    '0%, 100%': { boxShadow: '0 0 0 rgba(244, 63, 94, 0)' },
                    '50%': { boxShadow: '0 0 24px rgba(244, 63, 94, 0.38)' },
                },
            },
            animation: {
                bell: 'bell 1.2s ease-in-out infinite',
                'pulse-glow': 'pulseGlow 1.9s ease-in-out infinite',
            },
        },
    },

    plugins: [forms],
};
