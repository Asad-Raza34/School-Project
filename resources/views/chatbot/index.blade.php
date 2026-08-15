@extends('layouts.app')
@section('page-title', 'AI School Assistant')
@section('content')
<div class="space-y-6">

    {{-- ================= HEADER ================= --}}
    <div class="sms-panel">
        <div class="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
            <div class="flex items-center gap-3">
                <div class="relative flex h-12 w-12 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-600 ring-1 ring-cyan-100 dark:bg-cyan-950 dark:text-cyan-300 dark:ring-cyan-900">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                        <rect x="4" y="7" width="16" height="12" rx="3" />
                        <path d="M9 3v4M15 3v4" />
                        <circle cx="9" cy="13" r="1" fill="currentColor" stroke="none" />
                        <circle cx="15" cy="13" r="1" fill="currentColor" stroke="none" />
                        <path d="M9.5 16.5c.9.7 3.1.7 5 0" />
                    </svg>
                    <span class="absolute -bottom-0.5 -right-0.5 h-3.5 w-3.5 rounded-full border-2 border-white bg-emerald-500 dark:border-slate-900"></span>
                </div>
                <div>
                    <h1 class="text-2xl font-extrabold tracking-tight text-slate-950 dark:text-white">
                        AI School Assistant
                    </h1>
                    <p class="text-sm text-slate-500 dark:text-slate-400">
                        Answers school-data questions first, then uses the configured AI fallback when needed.
                    </p>
                </div>
            </div>
            <div class="flex items-center gap-2 self-start rounded-full border border-emerald-200 bg-emerald-50 px-3 py-1.5 text-xs font-semibold text-emerald-700 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-300 sm:self-auto">
                <span class="relative flex h-2 w-2">
                    <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                    <span class="relative inline-flex h-2 w-2 rounded-full bg-emerald-500"></span>
                </span>
                Online • Ready to help
            </div>
        </div>
    </div>

    {{-- ================= VALIDATION ERRORS ================= --}}
    @if($errors->any())
        <div class="sms-alert-error">
            <ul class="list-disc pl-5 space-y-1">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    {{-- ================= CHAT WINDOW ================= --}}
    <div class="sms-panel flex h-[560px] flex-col overflow-hidden !p-0">
        <div id="chat-scroll-area" class="flex-1 space-y-4 overflow-y-auto scroll-smooth px-4 py-5 sm:px-6">
            @forelse($messages as $message)
                @if($message->sender === 'user')
                    {{-- ===== USER MESSAGE ===== --}}
                    <div class="flex justify-end">
                        <div class="flex max-w-[85%] items-end gap-2 sm:max-w-[75%]">
                            <div class="flex flex-col items-end gap-1">
                                <span class="pr-1 text-[11px] font-medium text-slate-400 dark:text-slate-500">You</span>
                                <div class="rounded-2xl rounded-br-md bg-cyan-600 px-4 py-3 text-white shadow-sm">
                                    <p class="whitespace-pre-line text-sm leading-relaxed">
                                        {{ $message->message }}
                                    </p>
                                    @if($message->metadata && isset($message->metadata['source']))
                                        <div class="mt-3 border-t border-white/20 pt-2 text-xs text-cyan-50/80">
                                            <span class="inline-flex items-center gap-1 rounded-full bg-white/10 px-2 py-0.5">
                                                {{ $message->metadata['source'] === 'database' ? '🗄️ School Data' : ($message->metadata['source'] === 'ai' ? '✨ AI Assistant' : $message->metadata['source']) }}
                                            </span>
                                        </div>
                                    @endif
                                </div>
                            </div>
                            <div class="mb-4 flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-cyan-100 text-cyan-700 dark:bg-cyan-900 dark:text-cyan-200" aria-hidden="true">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                                    <circle cx="12" cy="8" r="3.25" />
                                    <path d="M5 19.5c1.2-3.2 4-4.75 7-4.75s5.8 1.55 7 4.75" />
                                </svg>
                            </div>
                        </div>
                    </div>
                @else
                    {{-- ===== AI MESSAGE ===== --}}
                    <div class="flex justify-start">
                        <div class="group flex max-w-[85%] items-end gap-2 sm:max-w-[75%]">
                            <div class="mb-4 flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-slate-100 text-slate-500 dark:bg-slate-800 dark:text-slate-300" aria-hidden="true">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                                    <rect x="4" y="7" width="16" height="12" rx="3" />
                                    <path d="M9 3v4M15 3v4" />
                                    <circle cx="9" cy="13" r="1" fill="currentColor" stroke="none" />
                                    <circle cx="15" cy="13" r="1" fill="currentColor" stroke="none" />
                                </svg>
                            </div>
                            <div class="flex flex-col items-start gap-1">
                                <span class="pl-1 text-[11px] font-medium text-slate-400 dark:text-slate-500">AI Assistant</span>
                                <div class="relative rounded-2xl rounded-bl-md border border-slate-200 bg-slate-50 px-4 py-3 text-slate-800 shadow-sm dark:border-slate-700 dark:bg-slate-800 dark:text-slate-200">
                                    <p class="ai-message-text whitespace-pre-line text-sm leading-relaxed">{{ $message->message }}</p>
                                    @if($message->metadata && isset($message->metadata['source']))
                                        <div class="mt-3 border-t border-slate-200 pt-2 text-xs text-slate-500 dark:border-slate-700 dark:text-slate-400">
                                            <span class="inline-flex items-center gap-1 rounded-full bg-slate-100 px-2 py-0.5 font-medium dark:bg-slate-700">
                                                {{ $message->metadata['source'] === 'database' ? '🗄️ School Data' : ($message->metadata['source'] === 'ai' ? '✨ AI Assistant' : $message->metadata['source']) }}
                                            </span>
                                        </div>
                                    @endif
                                    <button
                                        type="button"
                                        onclick="copyAiMessage(this)"
                                        aria-label="Copy this response"
                                        class="copy-btn absolute -top-2 -right-2 flex items-center gap-1 rounded-full border border-slate-200 bg-white px-2 py-1 text-[11px] font-medium text-slate-500 opacity-0 shadow-sm transition duration-150 hover:text-cyan-600 focus:opacity-100 group-hover:opacity-100 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-400"
                                    >
                                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-3 w-3">
                                            <rect x="8" y="8" width="12" height="12" rx="2" />
                                            <path d="M4 16V6a2 2 0 0 1 2-2h10" />
                                        </svg>
                                        <span class="copy-btn-label">Copy</span>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                @endif
            @empty
                {{-- ===== EMPTY STATE ===== --}}
                <div class="sms-empty flex h-full items-center justify-center">
                    <div class="mx-auto max-w-md text-center">
                        <div class="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-cyan-50 text-cyan-600 dark:bg-cyan-950 dark:text-cyan-300">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="h-7 w-7">
                                <rect x="4" y="7" width="16" height="12" rx="3" />
                                <path d="M9 3v4M15 3v4" />
                                <circle cx="9" cy="13" r="1" fill="currentColor" stroke="none" />
                                <circle cx="15" cy="13" r="1" fill="currentColor" stroke="none" />
                                <path d="M9.5 16.5c.9.7 3.1.7 5 0" />
                            </svg>
                        </div>
                        <h3 class="mb-1.5 text-lg font-semibold text-slate-700 dark:text-slate-200">
                            Start a Conversation
                        </h3>
                        <p class="mb-5 text-sm text-slate-500 dark:text-slate-400">
                            Ask about homework, attendance, marks, notices, fees, timetable or study help.
                        </p>
                        <div class="flex flex-wrap justify-center gap-2">
                            <button type="button" data-quick-question="Check my attendance" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                📊 Check my attendance
                            </button>
                            <button type="button" data-quick-question="Show my homework" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                📚 Show my homework
                            </button>
                            <button type="button" data-quick-question="Show my latest marks" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                📝 Show my latest marks
                            </button>
                            <button type="button" data-quick-question="What is my timetable?" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                📅 What is my timetable?
                            </button>
                            <button type="button" data-quick-question="Show latest notices" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                📢 Show latest notices
                            </button>
                            <button type="button" data-quick-question="Help me study" class="quick-question inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-medium text-slate-600 shadow-sm transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                                💡 Help me study
                            </button>
                        </div>
                    </div>
                </div>
            @endforelse

            {{-- Thinking indicator (hidden by default, shown via JS on submit) --}}
            <div id="ai-thinking-indicator" class="hidden justify-start">
                <div class="flex items-end gap-2">
                    <div class="mb-1 flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-slate-100 text-slate-500 dark:bg-slate-800 dark:text-slate-300" aria-hidden="true">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                            <rect x="4" y="7" width="16" height="12" rx="3" />
                            <path d="M9 3v4M15 3v4" />
                        </svg>
                    </div>
                    <div class="flex items-center gap-2 rounded-2xl rounded-bl-md border border-slate-200 bg-slate-50 px-4 py-3 text-sm text-slate-500 shadow-sm dark:border-slate-700 dark:bg-slate-800 dark:text-slate-400">
                        <span>AI Assistant is thinking</span>
                        <span class="flex items-center gap-1">
                            <span class="h-1.5 w-1.5 animate-bounce rounded-full bg-slate-400 [animation-delay:-0.3s] dark:bg-slate-500"></span>
                            <span class="h-1.5 w-1.5 animate-bounce rounded-full bg-slate-400 [animation-delay:-0.15s] dark:bg-slate-500"></span>
                            <span class="h-1.5 w-1.5 animate-bounce rounded-full bg-slate-400 dark:bg-slate-500"></span>
                        </span>
                    </div>
                </div>
            </div>
        </div>

        {{-- ================= MESSAGE COMPOSER ================= --}}
        <form id="chatbot-form"
              method="POST"
              action="/chatbot/ask"
              class="border-t border-slate-200 bg-white/60 p-3 dark:border-slate-800 dark:bg-slate-900/60 sm:p-4">
            @csrf
            <input type="hidden"
                   name="conversation_id"
                   value="{{ $conversation->id }}">
            <div class="flex flex-col gap-2 sm:flex-row sm:items-center sm:gap-3">
                <input
                    id="chatbot-message-input"
                    type="text"
                    name="message"
                    placeholder="Type your question..."
                    required
                    autocomplete="off"
                    aria-label="Type your question to the AI School Assistant"
                    class="flex-1 rounded-xl border border-slate-300 bg-white px-4 py-3 text-sm text-slate-800 shadow-sm transition duration-150 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-100 dark:border-slate-700 dark:bg-slate-900 dark:text-white dark:placeholder:text-slate-500 dark:focus:border-cyan-500 dark:focus:ring-cyan-950">
                <button
                    id="chatbot-send-btn"
                    type="submit"
                    aria-label="Send message"
                    class="sms-btn inline-flex items-center justify-center gap-2 whitespace-nowrap">
                    <span id="chatbot-send-label">Send</span>
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                        <path d="M22 2 11 13" />
                        <path d="M22 2 15 22l-4-9-9-4 20-7Z" />
                    </svg>
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    (function () {
        // Auto-scroll chat window to latest message on load
        var scrollArea = document.getElementById('chat-scroll-area');
        if (scrollArea) {
            scrollArea.scrollTop = scrollArea.scrollHeight;
        }

        // Quick suggestion buttons -> fill existing message input (frontend only)
        var quickButtons = document.querySelectorAll('.quick-question');
        var messageInput = document.getElementById('chatbot-message-input');
        quickButtons.forEach(function (btn) {
            btn.addEventListener('click', function () {
                if (!messageInput) return;
                messageInput.value = btn.getAttribute('data-quick-question');
                messageInput.focus();
            });
        });

        // Loading/thinking feedback on submit (frontend only, form still submits normally)
        var form = document.getElementById('chatbot-form');
        var sendBtn = document.getElementById('chatbot-send-btn');
        var sendLabel = document.getElementById('chatbot-send-label');
        var thinkingIndicator = document.getElementById('ai-thinking-indicator');

        if (form) {
            form.addEventListener('submit', function (e) {
                if (!messageInput || messageInput.value.trim() === '') {
                    return;
                }
                if (form.dataset.submitting === 'true') {
                    e.preventDefault();
                    return;
                }
                form.dataset.submitting = 'true';

                if (sendBtn) {
                    sendBtn.disabled = true;
                    sendBtn.classList.add('opacity-70', 'cursor-not-allowed');
                }
                if (sendLabel) {
                    sendLabel.textContent = 'Sending...';
                }
                if (thinkingIndicator) {
                    thinkingIndicator.classList.remove('hidden');
                    thinkingIndicator.classList.add('flex');
                    if (scrollArea) {
                        scrollArea.scrollTop = scrollArea.scrollHeight;
                    }
                }
            });
        }

        // Copy button for AI responses (frontend only)
        window.copyAiMessage = function (btn) {
            var bubble = btn.closest('div.relative');
            if (!bubble) return;
            var textEl = bubble.querySelector('.ai-message-text');
            if (!textEl) return;
            var text = textEl.innerText;

            var labelEl = btn.querySelector('.copy-btn-label');

            function showCopied() {
                if (labelEl) {
                    var original = labelEl.textContent;
                    labelEl.textContent = 'Copied';
                    setTimeout(function () {
                        labelEl.textContent = original;
                    }, 1500);
                }
            }

            if (navigator.clipboard && navigator.clipboard.writeText) {
                navigator.clipboard.writeText(text).then(showCopied).catch(function () {});
            } else {
                var temp = document.createElement('textarea');
                temp.value = text;
                document.body.appendChild(temp);
                temp.select();
                try { document.execCommand('copy'); } catch (err) {}
                document.body.removeChild(temp);
                showCopied();
            }
        };
    })();
</script>
@endsection