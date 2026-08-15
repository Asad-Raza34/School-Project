<?php

use App\Models\ChatbotConversation;
use App\Models\Homework;
use App\Models\Student;
use App\Models\User;
use App\Services\ChatbotService;
use Illuminate\Http\Client\Request;
use Illuminate\Support\Facades\Http;
use Spatie\Permission\Models\Role;

it('routes direct homework solving requests to the ai tutor', function () {
    config(['services.groq.key' => 'test-groq-key']);

    Http::fake([
        'https://api.groq.com/openai/v1/chat/completions' => Http::response([
            'choices' => [
                [
                    'message' => [
                        'content' => 'Solved by Groq step by step.',
                    ],
                ],
            ],
        ]),
    ]);

    [$user, $conversation] = createStudentChatbotContext();

    $reply = app(ChatbotService::class)->reply($user, $conversation, 'please solve my homework');

    expect($reply)->toMatchArray([
        'message' => 'Solved by Groq step by step.',
        'source' => 'ai_tutor',
        'mode' => 'ai',
    ]);

    Http::assertSent(function (Request $request) {
        $payload = $request->data();
        $systemPrompt = $payload['messages'][0]['content'] ?? '';

        return $request->url() === 'https://api.groq.com/openai/v1/chat/completions'
            && $payload['model'] === 'llama-3.3-70b-versatile'
            && str_contains($systemPrompt, 'Solve 12 + 8')
            && str_contains($systemPrompt, 'solve homework step by step');
    });
});

it('falls back to gemini when groq fails', function () {
    config([
        'services.groq.key' => 'test-groq-key',
        'services.gemini.key' => 'test-gemini-key',
    ]);

    Http::fake([
        'https://api.groq.com/openai/v1/chat/completions' => Http::response([
            'error' => [
                'message' => 'rate limited',
            ],
        ], 429),
        'https://generativelanguage.googleapis.com/*' => Http::response([
            'candidates' => [
                [
                    'content' => [
                        'parts' => [
                            [
                                'text' => 'Solved by Gemini.',
                            ],
                        ],
                    ],
                ],
            ],
        ]),
    ]);

    [$user, $conversation] = createStudentChatbotContext();

    $reply = app(ChatbotService::class)->reply($user, $conversation, 'please solve my homework');

    expect($reply['message'])->toBe('Solved by Gemini.');

    Http::assertSent(fn (Request $request) => $request->url() === 'https://api.groq.com/openai/v1/chat/completions');
    Http::assertSent(fn (Request $request) => str_starts_with($request->url(), 'https://generativelanguage.googleapis.com/'));
});

function createStudentChatbotContext(): array
{
    $role = Role::firstOrCreate(['name' => 'student']);
    $user = User::factory()->create();
    $user->assignRole($role);

    Student::create([
        'name' => 'Ali',
        'email' => 'ali@example.com',
        'class' => 'Grade 5',
        'roll_number' => 'G5-01',
        'user_id' => $user->id,
    ]);

    Homework::create([
        'class' => 'Grade 5',
        'subject' => 'Math',
        'description' => 'Solve 12 + 8',
        'date' => now()->toDateString(),
    ]);

    $conversation = ChatbotConversation::create([
        'user_id' => $user->id,
        'mode' => 'student',
        'title' => 'School Assistant',
        'last_message_at' => now(),
    ]);

    return [$user, $conversation];
}
