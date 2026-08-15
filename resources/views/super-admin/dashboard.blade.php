@extends('layouts.app')

@section('page-title', 'Super Admin Dashboard')

@section('content')

<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Super Admin Dashboard
        </h1>

        <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
            Global monitoring and account control.
        </p>
    </div>

    <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-5">

        <div class="sms-panel">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Users
            </p>

            <h2 class="mt-2 text-3xl font-extrabold text-slate-900 dark:text-white">
                {{ $totalUsers }}
            </h2>
        </div>

        <div class="sms-panel">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Blocked
            </p>

            <h2 class="mt-2 text-3xl font-extrabold text-rose-600 dark:text-rose-400">
                {{ $blockedUsers }}
            </h2>
        </div>

        <div class="sms-panel">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Open Tickets
            </p>

            <h2 class="mt-2 text-3xl font-extrabold text-amber-600 dark:text-amber-400">
                {{ $openTickets }}
            </h2>
        </div>

        <div class="sms-panel">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Bot Chats
            </p>

            <h2 class="mt-2 text-3xl font-extrabold text-cyan-600 dark:text-cyan-400">
                {{ $chatbotConversations }}
            </h2>
        </div>

        <div class="sms-panel">
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Messages
            </p>

            <h2 class="mt-2 text-3xl font-extrabold text-emerald-600 dark:text-emerald-400">
                {{ $messages }}
            </h2>
        </div>

    </div>

    <div class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">

        <a href="/super-admin/users"
           class="sms-panel group transition hover:-translate-y-1 hover:border-blue-500">

            <div class="flex items-center justify-between">

                <div>

                    <h3 class="font-bold text-slate-900 dark:text-white">
                        Manage Users
                    </h3>

                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        Create, edit and manage user accounts.
                    </p>

                </div>

                <span class="text-2xl transition group-hover:translate-x-1">
                    →
                </span>

            </div>

        </a>

        <a href="/super-admin/activity-logs"
           class="sms-panel group transition hover:-translate-y-1 hover:border-violet-500">

            <div class="flex items-center justify-between">

                <div>

                    <h3 class="font-bold text-slate-900 dark:text-white">
                        Activity Logs
                    </h3>

                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        Review all system activities.
                    </p>

                </div>

                <span class="text-2xl transition group-hover:translate-x-1">
                    →
                </span>

            </div>

        </a>

        <a href="/super-admin/chatbot-conversations"
           class="sms-panel group transition hover:-translate-y-1 hover:border-cyan-500">

            <div class="flex items-center justify-between">

                <div>

                    <h3 class="font-bold text-slate-900 dark:text-white">
                        Chatbot Conversations
                    </h3>

                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        Monitor AI conversations.
                    </p>

                </div>

                <span class="text-2xl transition group-hover:translate-x-1">
                    →
                </span>

            </div>

        </a>

        <a href="/super-admin/tickets"
           class="sms-panel group transition hover:-translate-y-1 hover:border-amber-500">

            <div class="flex items-center justify-between">

                <div>

                    <h3 class="font-bold text-slate-900 dark:text-white">
                        Support Tickets
                    </h3>

                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        View and manage complaints.
                    </p>

                </div>

                <span class="text-2xl transition group-hover:translate-x-1">
                    →
                </span>

            </div>

        </a>

    </div>

</div>

@endsection