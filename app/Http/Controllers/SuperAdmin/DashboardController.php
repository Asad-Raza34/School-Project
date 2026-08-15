<?php

namespace App\Http\Controllers\SuperAdmin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\ChatbotConversation;
use App\Models\Message;
use App\Models\SupportTicket;
use App\Models\User;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function index()
    {
        return view('super-admin.dashboard', [
            'totalUsers' => User::count(),
            'blockedUsers' => User::whereNotNull('blocked_at')->orWhere('status', 'blocked')->count(),
            'openTickets' => SupportTicket::whereIn('status', ['open', 'in_progress'])->count(),
            'chatbotConversations' => ChatbotConversation::count(),
            'messages' => Message::count(),
        ]);
    }

    public function users(Request $request)
    {
        $users = User::with('roles')
            ->when($request->filled('role'), fn ($query) => $query->role($request->role))
            ->when($request->filled('status'), fn ($query) => $query->where('status', $request->status))
            ->latest()
            ->paginate(20)
            ->withQueryString();

        return view('super-admin.users', compact('users'));
    }

    public function block(User $user)
    {
        abort_if($user->id === auth()->id(), 422, 'You cannot block your own account.');

        $user->update([
            'status' => 'blocked',
            'blocked_at' => now(),
        ]);

        return back()->with('success', 'User blocked.');
    }

    public function unblock(User $user)
    {
        $user->update([
            'status' => 'active',
            'blocked_at' => null,
            'suspended_until' => null,
            'suspension_reason' => null,
        ]);

        return back()->with('success', 'User unblocked.');
    }

    public function suspend(Request $request, User $user)
    {
        abort_if($user->id === auth()->id(), 422, 'You cannot suspend your own account.');

        $validated = $request->validate([
            'suspended_until' => ['required', 'date', 'after:now'],
            'suspension_reason' => ['nullable', 'string'],
        ]);

        $user->update([
            'status' => 'suspended',
            'suspended_until' => $validated['suspended_until'],
            'suspension_reason' => $validated['suspension_reason'] ?? null,
        ]);

        return back()->with('success', 'User suspended.');
    }

    public function destroy(User $user)
    {
        abort_if($user->id === auth()->id(), 422, 'You cannot delete your own account.');

        $user->delete();

        return back()->with('success', 'User deleted.');
    }

    public function activityLogs()
    {
        $logs = ActivityLog::with('user')->latest('created_at')->paginate(40);

        return view('super-admin.activity-logs', compact('logs'));
    }

    public function chatbotConversations()
    {
        $conversations = ChatbotConversation::with(['user', 'messages' => fn ($query) => $query->latest()->limit(5)])
            ->latest('last_message_at')
            ->paginate(20);

        return view('super-admin.chatbot-conversations', compact('conversations'));
    }

    public function tickets()
    {
        $tickets = SupportTicket::with(['requester', 'student', 'chatbotConversation'])
            ->latest()
            ->paginate(20);

        return view('super-admin.tickets', compact('tickets'));
    }
}
