<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="csrf-token" content="{{ csrf_token() }}">
        <title>{{ config('app.name', 'School System') }}</title>
        <link rel="preconnect" href="https://fonts.bunny.net">
        <link href="https://fonts.bunny.net/css?family=figtree:400,500,600,700,800&display=swap" rel="stylesheet" />
        @vite(['resources/css/app.css', 'resources/js/app.js'])
    </head>
    <body class="font-sans text-slate-900 antialiased">
        <main class="min-h-screen bg-[radial-gradient(circle_at_top_left,_rgba(6,182,212,0.18),_transparent_32rem),linear-gradient(135deg,#f8fafc_0%,#dbeafe_55%,#ecfeff_100%)] px-4 py-8">
            <div id="pageContent" class="page-blur mx-auto grid min-h-[calc(100vh-4rem)] max-w-6xl items-center gap-8 lg:grid-cols-[1fr_29rem]">
                <section class="hidden lg:block">
                    <a href="/" class="inline-flex items-center gap-3">
                        <span class="grid h-12 w-12 place-items-center rounded-lg bg-slate-950 text-xl font-black text-white shadow-glow">S</span>
                        <span>
                            <span class="block text-lg font-bold text-slate-950">School Panel</span>
                            <span class="block text-sm text-slate-500">Modern campus operations</span>
                        </span>
                    </a>

                    <div class="mt-12 max-w-xl">
                        <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700">Secure school management</p>
                        <h1 class="mt-3 text-5xl font-extrabold leading-tight text-slate-950">A calmer way to manage students, teachers, parents, and results.</h1>
                        <p class="mt-5 text-lg leading-8 text-slate-600">Attendance, homework, marks, fee updates, and conversations stay in one focused workspace.</p>
                    </div>

                    <div class="mt-10 grid max-w-xl grid-cols-3 gap-4">
                        <div class="sms-card p-4">
                            <p class="text-2xl font-bold text-slate-950">24/7</p>
                            <p class="mt-1 text-sm text-slate-500">Portal access</p>
                        </div>
                        <div class="sms-card p-4">
                            <p class="text-2xl font-bold text-slate-950">Live</p>
                            <p class="mt-1 text-sm text-slate-500">Notifications</p>
                        </div>
                        <div class="sms-card p-4">
                            <p class="text-2xl font-bold text-slate-950">Role</p>
                            <p class="mt-1 text-sm text-slate-500">Dashboards</p>
                        </div>
                    </div>
                </section>

                <section class="mx-auto w-full max-w-md">
                    <div class="mb-6 flex justify-center lg:hidden">
                        <a href="/" class="inline-flex items-center gap-3">
                            <span class="grid h-11 w-11 place-items-center rounded-lg bg-slate-950 text-lg font-black text-white">S</span>
                            <span class="text-lg font-bold text-slate-950">School Panel</span>
                        </a>
                    </div>
                    <div class="sms-card p-6 sm:p-8">
                        {{ $slot }}
                    </div>
                </section>
            </div>
        </main>
    </body>
</html>