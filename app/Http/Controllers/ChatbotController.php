<?php

namespace App\Http\Controllers;

use App\Models\ChatbotConversation;
use App\Models\ChatbotMessage;
use App\Services\ChatbotService;
use Illuminate\Http\Request;

class ChatbotController extends Controller
{
    public function index()
    {
        $conversation = ChatbotConversation::firstOrCreate(
            [
                'user_id' => auth()->id(),
                'mode' => auth()->user()->roles->pluck('name')->first() ?: 'general',
            ],
            [
                'title' => 'School Assistant',
                'last_message_at' => now(),
            ]
        );

        $messages = $conversation->messages()->oldest()->get();

        return view('chatbot.index', compact('conversation', 'messages'));
    }

    public function ask(Request $request, ChatbotService $service)
    {
        $validated = $request->validate([
            'conversation_id' => ['required', 'exists:chatbot_conversations,id'],
            'message' => ['required', 'string'],
        ]);

        $conversation = ChatbotConversation::where('user_id', auth()->id())
            ->findOrFail($validated['conversation_id']);

        ChatbotMessage::create([
            'conversation_id' => $conversation->id,
            'sender' => 'user',
            'message' => $validated['message'],
        ]);

        $reply = $service->reply(auth()->user(), $conversation, $validated['message']);

        ChatbotMessage::create([
            'conversation_id' => $conversation->id,
            'sender' => 'bot',
            'message' => $reply['message'],
            'metadata' => ['source' => $reply['source']],
        ]);

        $conversation->update(['last_message_at' => now()]);

        return back();
    }
}
