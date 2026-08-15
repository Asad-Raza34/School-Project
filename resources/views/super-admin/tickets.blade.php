@extends('layouts.app')

@section('content')

<div class="max-w-7xl mx-auto">
    <div class="flex justify-between mb-5">
        <h1 class="text-2xl font-bold">Support Tickets</h1>
        <a href="/super-admin/dashboard" class="bg-gray-900 text-white px-4 py-2 rounded">Dashboard</a>
    </div>

    <div class="bg-white border rounded overflow-hidden">
        <table class="w-full text-sm">
            <thead class="bg-gray-900 text-white">
                <tr>
                    <th class="p-3 text-left">ID</th>
                    <th class="p-3 text-left">Requester</th>
                    <th class="p-3 text-left">Student</th>
                    <th class="p-3 text-left">Type</th>
                    <th class="p-3 text-left">Status</th>
                    <th class="p-3 text-left">Subject</th>
                    <th class="p-3 text-right">Actions</th>
                </tr>
            </thead>
            <tbody>
                @forelse($tickets as $ticket)
                    <tr class="border-b">
                        <td class="p-3">#{{ $ticket->id }}</td>
                        <td class="p-3">{{ $ticket->requester?->name }}</td>
                        <td class="p-3">{{ $ticket->student?->name ?: '-' }}</td>
                        <td class="p-3">{{ $ticket->type }}</td>
                        <td class="p-3">{{ $ticket->status }}</td>
                        <td class="p-3">{{ $ticket->subject }}</td>
                        <td class="p-3 text-right">
                            <a href="/tickets/{{ $ticket->id }}" class="bg-gray-900 text-white px-3 py-1 rounded">View</a>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="7" class="p-6 text-center text-gray-500">No tickets yet.</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    <div class="mt-4">{{ $tickets->links() }}</div>
</div>

@endsection
