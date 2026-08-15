@extends('layouts.app')

@section('page-title', 'Complaint Tickets')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Complaint Tickets
            </h1>
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Complaints created through the chatbot and support workflow.
            </p>
        </div>

        <a href="/dashboard" class="sms-btn">
            Dashboard
        </a>
    </div>

    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    <form method="GET" action="/tickets" class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-4">

        <select name="status" class="rounded-lg">
            <option value="">All statuses</option>
            <option value="open" @selected(request('status') === 'open')>Open</option>
            <option value="in_progress" @selected(request('status') === 'in_progress')>In Progress</option>
            <option value="resolved" @selected(request('status') === 'resolved')>Resolved</option>
            <option value="closed" @selected(request('status') === 'closed')>Closed</option>
        </select>

        <select name="type" class="rounded-lg">
            <option value="">All types</option>
            <option value="complaint" @selected(request('type') === 'complaint')>Complaint</option>
            <option value="general" @selected(request('type') === 'general')>General</option>
        </select>

        <div>
            <button class="sms-btn w-full md:w-auto">
                Filter
            </button>
        </div>

    </form>

    <div class="sms-panel">
        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Requester</th>
                        <th>Student</th>
                        <th>Type</th>
                        <th>Priority</th>
                        <th>Status</th>
                        <th>Subject</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>

                <tbody>
                    @forelse($tickets as $ticket)
                        <tr>
                            <td>#{{ $ticket->id }}</td>

                            <td class="font-semibold">
                                {{ $ticket->requester?->name }}
                            </td>

                            <td>
                                {{ $ticket->student?->name ?: '-' }}
                            </td>

                            <td>
                                {{ ucfirst($ticket->type) }}
                            </td>

                            <td>
                                {{ ucfirst($ticket->priority) }}
                            </td>

                            <td>
                                {{ str_replace('_', ' ', ucfirst($ticket->status)) }}
                            </td>

                            <td>
                                {{ $ticket->subject }}
                            </td>

                            <td class="text-right">
                                <a href="/tickets/{{ $ticket->id }}" class="sms-btn text-sm px-3 py-2">
                                    View
                                </a>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="8">
                                <div class="sms-empty">
                                    No tickets yet.
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="mt-6">
            {{ $tickets->links() }}
        </div>
    </div>

</div>
@endsection