@extends('layouts.app')

@section('page-title', 'Ticket Details')

@section('content')
<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Ticket #{{ $ticket->id }}
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                View and manage complaint ticket information.
            </p>
        </div>

        <a href="/tickets"
           class="inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-white transition hover:bg-slate-800">
            All Tickets
        </a>

    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Ticket Information --}}
    <div class="sms-panel">

        <div class="grid grid-cols-1 gap-4 text-sm md:grid-cols-2 mb-6">

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Requester:
                </span>
                {{ $ticket->requester?->name }}
            </div>

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Student:
                </span>
                {{ $ticket->student?->name ?: '-' }}
            </div>

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Type:
                </span>
                {{ ucfirst($ticket->type) }}
            </div>

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Priority:
                </span>
                {{ ucfirst($ticket->priority) }}
            </div>

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Status:
                </span>

                <span class="inline-flex rounded-full bg-blue-100 px-3 py-1 text-xs font-semibold text-blue-700 dark:bg-blue-900/30 dark:text-blue-300">
                    {{ str_replace('_', ' ', ucfirst($ticket->status)) }}
                </span>
            </div>

            <div>
                <span class="font-semibold text-slate-700 dark:text-slate-300">
                    Created:
                </span>
                {{ $ticket->created_at?->format('Y-m-d H:i') }}
            </div>

        </div>

        <div class="border-t border-slate-200 pt-5 dark:border-slate-700">

            <h2 class="mb-3 text-lg font-bold text-slate-950 dark:text-white">
                {{ $ticket->subject }}
            </h2>

            <p class="whitespace-pre-line text-sm text-slate-600 dark:text-slate-300">
                {{ $ticket->description }}
            </p>

        </div>

    </div>

    {{-- Update Status --}}
    <div class="sms-panel">

        <h2 class="mb-4 text-lg font-bold text-slate-950 dark:text-white">
            Update Status
        </h2>

        <form method="POST"
              action="/tickets/{{ $ticket->id }}"
              class="flex flex-col gap-3 md:flex-row">

            @csrf
            @method('PATCH')

            <select
                name="status"
                class="flex-1 rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="open" @selected($ticket->status === 'open')>
                    Open
                </option>

                <option value="in_progress" @selected($ticket->status === 'in_progress')>
                    In Progress
                </option>

                <option value="resolved" @selected($ticket->status === 'resolved')>
                    Resolved
                </option>

                <option value="closed" @selected($ticket->status === 'closed')>
                    Closed
                </option>

            </select>

            <button class="sms-btn">
                Update Status
            </button>

        </form>

    </div>

    {{-- Chatbot Conversation --}}
    @if($ticket->chatbotConversation)

        <div class="sms-panel">

            <h2 class="mb-5 text-lg font-bold text-slate-950 dark:text-white">
                Chatbot Conversation
            </h2>

            <div class="space-y-4">

                @foreach($ticket->chatbotConversation->messages as $message)

                    <div class="rounded-xl p-4
                        {{ $message->sender === 'user'
                            ? 'bg-blue-50 dark:bg-blue-900/20'
                            : 'bg-slate-50 dark:bg-slate-800' }}">

                        <div class="mb-2 text-xs font-semibold text-slate-500 dark:text-slate-400">
                            {{ ucfirst($message->sender) }}
                            •
                            {{ $message->created_at?->format('Y-m-d H:i') }}
                        </div>

                        <div class="whitespace-pre-line text-sm text-slate-700 dark:text-slate-300">
                            {{ $message->message }}
                        </div>

                    </div>

                @endforeach

            </div>

        </div>

    @endif

</div>
@endsection