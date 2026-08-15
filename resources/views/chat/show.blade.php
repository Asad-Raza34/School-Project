@extends('layouts.app')
@section('page-title', $participants->pluck('name')->implode(', ') ?: 'Chat')
@section('content')
<div
    class="mx-auto max-w-5xl"
    x-data="chatThread({{ $conversation->id }})"
    x-init="init()"
>
    <div class="sms-panel flex min-h-[72vh] flex-col overflow-hidden !p-0">

        {{-- ================= HEADER ================= --}}
        <header class="flex items-center justify-between gap-3 border-b border-slate-200 bg-white/70 p-3 dark:border-slate-800 dark:bg-slate-900/70 sm:p-4">
            <div class="flex min-w-0 items-center gap-3">
                
                  <a  href="/chat"
                    aria-label="Back to conversations"
                    class="shrink-0 rounded-lg border border-slate-200 p-2 text-slate-600 transition duration-150 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300"
                >
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19 8 12l7-7"/>
                    </svg>
                </a>
                <span class="grid h-11 w-11 shrink-0 place-items-center rounded-full bg-slate-950 text-base font-bold text-white dark:bg-cyan-400 dark:text-slate-950">
                    {{ str($participants->pluck('name')->implode(', ') ?: 'C')->substr(0, 1)->upper() }}
                </span>
                <div class="min-w-0">
                    <h1 class="truncate text-lg font-bold leading-tight text-slate-950 dark:text-white">
                        {{ $participants->pluck('name')->implode(', ') ?: 'Chat' }}
                    </h1>
                    <p class="flex items-center gap-1.5 text-xs text-slate-500 dark:text-slate-400">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5 shrink-0 text-cyan-500 dark:text-cyan-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 11.5a8.5 8.5 0 0 1-12.36 7.57L3 20l1.07-5.29A8.5 8.5 0 1 1 21 11.5Z"/>
                        </svg>
                        School messaging
                    </p>
                </div>
            </div>
            <span class="sms-badge shrink-0 bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200" aria-label="Messages refresh automatically">
                Auto-refresh
            </span>
        </header>

        {{-- ================= VALIDATION ERRORS ================= --}}
        @if($errors->any())
            <div class="m-4 sms-alert-error">
                @foreach($errors->all() as $error)
                    <p>{{ $error }}</p>
                @endforeach
            </div>
        @endif

        {{-- ================= MESSAGE AREA ================= --}}
        <div class="relative flex-1 overflow-hidden">
            <div
                class="h-full overflow-y-auto scroll-smooth bg-slate-100/70 p-3 dark:bg-slate-950/60 sm:p-4"
                id="messages"
                x-ref="messages"
                @scroll="checkNearBottom()"
            >
                <div class="space-y-3">
                    @forelse($messages as $message)
                        @php($mine = $message->sender_id === auth()->id())
                        <div class="flex {{ $mine ? 'justify-end' : 'justify-start' }}">
                            <div class="flex max-w-[85%] items-end gap-2 sm:max-w-[75%] {{ $mine ? 'flex-row-reverse' : '' }}">
                                <span
                                    class="mb-1 grid h-8 w-8 shrink-0 place-items-center rounded-full text-xs font-bold {{ $mine ? 'bg-cyan-500 text-slate-950' : 'bg-slate-900 text-white dark:bg-slate-700' }}"
                                    aria-hidden="true"
                                >
                                    {{ str($message->sender?->name ?: 'U')->substr(0, 1)->upper() }}
                                </span>
                                <div
                                    class="rounded-2xl px-4 py-2.5 shadow-sm {{ $mine ? 'rounded-br-md bg-cyan-500 text-slate-950' : 'rounded-bl-md border border-slate-200 bg-white text-slate-900 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-100' }}"
                                >
                                    <p class="text-[11px] font-semibold {{ $mine ? 'text-slate-900/70' : 'text-slate-500 dark:text-slate-400' }}">
                                        {{ $message->sender?->name }} <span aria-hidden="true">·</span> {{ $message->created_at->format('H:i') }}
                                    </p>
                                    <p class="mt-1 whitespace-pre-wrap break-words text-sm leading-6">{{ $message->body }}</p>
                                    @if($mine)
                                        <p class="mt-1 text-right text-[11px] {{ $mine ? 'text-slate-900/60' : 'text-slate-400' }}">Sent</p>
                                    @endif
                                </div>
                            </div>
                        </div>
                    @empty
                        <div class="flex h-full min-h-[40vh] items-center justify-center">
                            <div class="text-center">
                                <div class="mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-full bg-cyan-50 text-cyan-600 dark:bg-cyan-950 dark:text-cyan-300">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.6" d="M21 11.5a8.5 8.5 0 0 1-12.36 7.57L3 20l1.07-5.29A8.5 8.5 0 1 1 21 11.5Z"/>
                                    </svg>
                                </div>
                                <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No messages yet</p>
                                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Start the conversation by sending a message below.</p>
                            </div>
                        </div>
                    @endforelse
                </div>
            </div>

            {{-- Frontend-only "new messages" indicator, shown when new messages arrive while scrolled up --}}
            <button
                type="button"
                x-show="newMessages"
                x-cloak
                x-transition
                @click="scrollToBottom(); newMessages = false"
                class="absolute bottom-3 left-1/2 -translate-x-1/2 inline-flex items-center gap-1.5 rounded-full bg-cyan-600 px-3 py-1.5 text-xs font-semibold text-white shadow-md transition duration-150 hover:bg-cyan-700"
            >
                <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 5v14m0 0-6-6m6 6 6-6"/>
                </svg>
                New messages
            </button>
        </div>

        {{-- ================= COMPOSER ================= --}}
        <form
            method="POST"
            action="/chat/{{ $conversation->id }}/messages"
            class="border-t border-slate-200 bg-white p-3 dark:border-slate-800 dark:bg-slate-900 sm:p-4"
            @submit="charCount = 0"
        >
            @csrf
            <div class="flex items-center gap-3">
                <div class="min-w-0 flex-1">
                    <input
                        type="text"
                        name="body"
                        x-model="draft"
                        @input="charCount = draft.length"
                        class="w-full rounded-full border border-slate-300 bg-white px-4 py-2.5 text-sm text-slate-800 shadow-sm transition duration-150 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-100 dark:border-slate-700 dark:bg-slate-900 dark:text-white dark:placeholder:text-slate-500 dark:focus:border-cyan-500 dark:focus:ring-cyan-950"
                        placeholder="Type a message..."
                        required
                        autocomplete="off"
                        aria-label="Type a message"
                    >
                </div>
                <button
                    type="submit"
                    aria-label="Send message"
                    class="grid h-11 w-11 shrink-0 place-items-center rounded-full bg-cyan-500 text-slate-950 shadow-sm transition duration-150 hover:bg-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-200 active:scale-95 dark:focus:ring-cyan-800"
                >
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m5 12 14-7-7 14-2-5-5-2Z"/>
                    </svg>
                </button>
            </div>
            <p class="mt-1.5 pl-1 text-right text-[11px] text-slate-400 dark:text-slate-500" x-show="charCount > 0" x-cloak>
                <span x-text="charCount"></span> characters
            </p>
        </form>
    </div>
</div>

<script>
    window.chatThread = function (conversationId) {
        return {
            conversationId,
            draft: '',
            charCount: 0,
            newMessages: false,
            nearBottom: true,
            lastMessageCount: {{ $messages->count() }},
            init() {
                this.scrollToBottom();
                window.setInterval(() => this.refresh(), 6000);
            },
            checkNearBottom() {
                const box = this.$refs.messages;
                if (!box) return;
                this.nearBottom = box.scrollHeight - box.scrollTop - box.clientHeight < 80;
                if (this.nearBottom) this.newMessages = false;
            },
            scrollToBottom() {
                this.$nextTick(() => {
                    if (this.$refs.messages) this.$refs.messages.scrollTop = this.$refs.messages.scrollHeight;
                });
            },
            refresh() {
                fetch(`/chat/${this.conversationId}/messages.json`, { headers: { 'Accept': 'application/json' } })
                    .then((response) => response.ok ? response.json() : [])
                    .then((messages) => {
                        if (!Array.isArray(messages)) return;
                        const box = this.$refs.messages;
                        if (!box) return;
                        const shouldPin = box.scrollHeight - box.scrollTop - box.clientHeight < 80;
                        const container = box.querySelector('.space-y-3');
                        if (container) {
                            container.innerHTML = messages.map((message) => this.render(message)).join('');
                        }
                        if (shouldPin) {
                            this.scrollToBottom();
                            this.newMessages = false;
                        } else if (messages.length > this.lastMessageCount) {
                            this.newMessages = true;
                        }
                        this.lastMessageCount = messages.length;
                    })
                    .catch(() => {});
            },
            render(message) {
                const mine = Number(message.sender_id) === {{ auth()->id() }};
                const name = message.sender?.name || 'User';
                const initial = name.charAt(0).toUpperCase();
                const time = new Date(message.created_at).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
                const body = String(message.body || '').replace(/[&<>"']/g, (char) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#039;' }[char]));
                return `
                    <div class="flex ${mine ? 'justify-end' : 'justify-start'}">
                        <div class="flex max-w-[85%] items-end gap-2 sm:max-w-[75%] ${mine ? 'flex-row-reverse' : ''}">
                            <span class="mb-1 grid h-8 w-8 shrink-0 place-items-center rounded-full text-xs font-bold ${mine ? 'bg-cyan-500 text-slate-950' : 'bg-slate-900 text-white dark:bg-slate-700'}">${initial}</span>
                            <div class="rounded-2xl px-4 py-2.5 shadow-sm ${mine ? 'rounded-br-md bg-cyan-500 text-slate-950' : 'rounded-bl-md border border-slate-200 bg-white text-slate-900 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-100'}">
                                <p class="text-[11px] font-semibold ${mine ? 'text-slate-900/70' : 'text-slate-500 dark:text-slate-400'}">${name} &middot; ${time}</p>
                                <p class="mt-1 whitespace-pre-wrap break-words text-sm leading-6">${body}</p>
                                ${mine ? '<p class="mt-1 text-right text-[11px] text-slate-900/60">Sent</p>' : ''}
                            </div>
                        </div>
                    </div>`;
            },
        };
    };
</script>
@endsection