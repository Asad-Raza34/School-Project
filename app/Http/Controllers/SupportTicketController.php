<?php

namespace App\Http\Controllers;

use App\Models\SupportTicket;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class SupportTicketController extends Controller
{
    public function index(Request $request)
    {
        Gate::authorize('viewAny', SupportTicket::class);

        $tickets = SupportTicket::with(['requester', 'student', 'assignee'])
            ->when($request->filled('status'), fn ($query) => $query->where('status', $request->status))
            ->when($request->filled('type'), fn ($query) => $query->where('type', $request->type))
            ->latest()
            ->paginate(20)
            ->withQueryString();

        return view('tickets.index', compact('tickets'));
    }

    public function show(SupportTicket $ticket)
    {
        Gate::authorize('view', $ticket);

        $ticket->load([
            'requester',
            'student',
            'assignee',
            'chatbotConversation.messages' => fn ($query) => $query->oldest(),
        ]);

        return view('tickets.show', compact('ticket'));
    }

    public function update(Request $request, SupportTicket $ticket)
    {
        Gate::authorize('update', $ticket);

        $validated = $request->validate([
            'status' => ['required', 'in:open,in_progress,resolved,closed'],
        ]);

        $ticket->update([
            'status' => $validated['status'],
            'resolved_at' => in_array($validated['status'], ['resolved', 'closed'], true) ? now() : null,
        ]);

        return back()->with('success', 'Ticket status updated.');
    }
}
