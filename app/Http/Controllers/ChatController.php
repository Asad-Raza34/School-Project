<?php

namespace App\Http\Controllers;

use App\Events\MessageSent;
use App\Models\Conversation;
use App\Models\Message;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ChatController extends Controller
{
    public function index()
    {
        $user = auth()->user();

        $contacts = User::query()
            ->where('id', '!=', $user->id)
            ->where(function ($query) use ($user) {
                if ($user->hasRole('student')) {
                    $query->role(['student', 'teacher']);
                } elseif ($user->hasRole('parent')) {
                    $query->role('teacher');
                } elseif ($user->hasRole('teacher')) {
                    $query->role(['student', 'parent']);
                } else {
                    $query->whereRaw('1 = 0');
                }
            })
            ->orderBy('name')
            ->get();

        $conversations = $user->conversations()
            ->with(['users', 'messages' => fn ($query) => $query->latest()->limit(1)])
            ->latest('last_message_at')
            ->get();

        return view('chat.index', compact('contacts', 'conversations'));
    }

    public function start(Request $request)
    {
        $validated = $request->validate([
            'contact_id' => ['required', 'exists:users,id'],
        ]);

        $contact = User::findOrFail($validated['contact_id']);
        abort_unless($this->canChatWith(auth()->user(), $contact), 403);

        $conversation = $this->findDirectConversation(auth()->id(), $contact->id);

        if (!$conversation) {
            $conversation = Conversation::create([
                'type' => 'direct',
                'created_by' => auth()->id(),
                'last_message_at' => now(),
            ]);

            $conversation->users()->attach([
                auth()->id() => ['last_read_at' => now()],
                $contact->id => ['last_read_at' => null],
            ]);
        }

        return redirect('/chat/' . $conversation->id);
    }

    public function show(Conversation $conversation)
    {
        $this->authorizeParticipant($conversation);

        $conversation->users()->updateExistingPivot(auth()->id(), ['last_read_at' => now()]);
        $messages = $conversation->messages()->with('sender')->oldest()->get();
        $participants = $conversation->users()->where('users.id', '!=', auth()->id())->get();

        return view('chat.show', compact('conversation', 'messages', 'participants'));
    }

    public function store(Request $request, Conversation $conversation)
    {
        $this->authorizeParticipant($conversation);

        $validated = $request->validate([
            'body' => ['required', 'string'],
        ]);

        $message = Message::create([
            'conversation_id' => $conversation->id,
            'sender_id' => auth()->id(),
            'body' => $validated['body'],
        ]);

        $conversation->update(['last_message_at' => now()]);
        $conversation->users()->updateExistingPivot(auth()->id(), ['last_read_at' => now()]);

        MessageSent::dispatch($message);

        return back();
    }

    public function messages(Conversation $conversation)
    {
        $this->authorizeParticipant($conversation);

        $conversation->users()->updateExistingPivot(auth()->id(), ['last_read_at' => now()]);

        return $conversation->messages()
            ->with('sender:id,name')
            ->oldest()
            ->get();
    }

    private function canChatWith(User $user, User $contact): bool
    {
        if ($user->hasRole('student')) {
            return $contact->hasAnyRole(['student', 'teacher']);
        }

        if ($user->hasRole('parent')) {
            return $contact->hasRole('teacher');
        }

        if ($user->hasRole('teacher')) {
            return $contact->hasAnyRole(['student', 'parent']);
        }

        return false;
    }

    private function findDirectConversation(int $userId, int $contactId): ?Conversation
    {
        return Conversation::where('type', 'direct')
            ->whereHas('users', fn ($query) => $query->where('users.id', $userId))
            ->whereHas('users', fn ($query) => $query->where('users.id', $contactId))
            ->first();
    }

    private function authorizeParticipant(Conversation $conversation): void
    {
        abort_unless(
            DB::table('conversation_user')
                ->where('conversation_id', $conversation->id)
                ->where('user_id', auth()->id())
                ->exists(),
            403
        );
    }
}
