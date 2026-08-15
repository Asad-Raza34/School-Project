@extends('layouts.app')

@section('page-title', 'Chatbot Conversations')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Chatbot Conversations
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                View conversations between users and the AI assistant.
            </p>
        </div>

        <a href="/super-admin/dashboard" class="sms-btn">
            Dashboard
        </a>

    </div>

    {{-- Conversations --}}
    <div class="space-y-5">

        @forelse($conversations as $conversation)

            <div class="sms-panel">

                <div class="flex flex-col gap-3 md:flex-row md:items-center md:justify-between">

                    <div>

                        <h2 class="text-lg font-bold text-slate-900 dark:text-white">
                            {{ $conversation->user?->name }}
                        </h2>

                        <div class="mt-2 flex flex-wrap items-center gap-2">

                            <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                {{ ucfirst($conversation->mode) }}
                            </span>

                            <span class="text-xs text-slate-500 dark:text-slate-400">
                                Last Message:
                                {{ $conversation->last_message_at?->format('Y-m-d H:i') ?: '-' }}
                            </span>

                        </div>

                    </div>

                </div>

                <div class="mt-6 space-y-3">

                    @foreach($conversation->messages->reverse() as $message)

                        <div class="rounded-xl p-4
                            {{ $message->sender === 'user'
                                ? 'bg-blue-50 dark:bg-blue-900/20'
                                : 'bg-slate-50 dark:bg-slate-800' }}">

                            <div class="mb-2 text-xs font-semibold text-slate-500 dark:text-slate-400">
                                {{ ucfirst($message->sender) }}
                            </div>

                            <div class="whitespace-pre-line text-sm text-slate-700 dark:text-slate-300">
                                {{ $message->message }}
                            </div>

                        </div>

                    @endforeach

                </div>

            </div>

        @empty

            <div class="sms-panel">

                <div class="sms-empty">

                    No chatbot conversations yet.

                </div>

            </div>

        @endforelse

    </div>

    <div>

        {{ $conversations->links() }}

    </div>

</div>

@endsection