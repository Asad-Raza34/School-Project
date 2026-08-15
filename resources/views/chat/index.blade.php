@extends('layouts.app')
@section('page-title', 'Messages')
@section('content')
<div
    class="grid grid-cols-1 gap-5 xl:grid-cols-[22rem_1fr]"
    x-data="{
        search: '',
        filter: 'all',
        items: [
            @foreach($conversations as $conversation)
                @php
                    $itemOtherUsers = $conversation->users->where('id', '!=', auth()->id());
                    $itemOtherNames = $itemOtherUsers->pluck('name')->implode(', ');
                    $itemLatest = $conversation->messages->first();
                    $itemPivot = $conversation->users->firstWhere('id', auth()->id())?->pivot;
                    $itemUnread = $itemLatest && (!$itemPivot?->last_read_at || $itemLatest->created_at->gt($itemPivot->last_read_at));
                    $itemSearchText = strtolower(($itemOtherNames ?: 'Conversation') . ' ' . ($itemLatest?->body ?: ''));
                @endphp
                {
                    id: {{ $conversation->id }},
                    search: @js($itemSearchText),
                    unread: {{ $itemUnread ? 'true' : 'false' }},
                    ts: {{ $itemLatest?->created_at?->timestamp ?? 0 }}
                },
            @endforeach
        ],
        get visibleIds() {
            const now = Math.floor(Date.now() / 1000);
            const dayAgo = now - 86400;
            return this.items
                .filter(i => i.search.includes(this.search.toLowerCase()))
                .filter(i => this.filter === 'all' || (this.filter === 'unread' && i.unread) || (this.filter === 'recent' && i.ts >= dayAgo))
                .map(i => i.id);
        },
        isVisible(id) { return this.visibleIds.includes(id); }
    }"
>
    {{-- ================= NEW CONVERSATION PANEL ================= --}}
    <aside class="sms-panel h-fit">
        <div class="flex items-center gap-3">
            <div class="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-600 dark:bg-cyan-950 dark:text-cyan-300">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                    <path d="M21 11.5a8.5 8.5 0 0 1-12.36 7.57L3 20l1.07-5.29A8.5 8.5 0 1 1 21 11.5Z" />
                </svg>
            </div>
            <div>
                <h2 class="text-lg font-bold text-slate-950 dark:text-white">New Conversation</h2>
                <p class="text-xs text-slate-500 dark:text-slate-400">Message a student, teacher, or parent.</p>
            </div>
        </div>

        <form method="POST" action="/chat/start" class="mt-5 space-y-3">
            @csrf
            <div>
                <label for="contact_id" class="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-500 dark:text-slate-400">
                    Select contact
                </label>
                <select
                    id="contact_id"
                    name="contact_id"
                    required
                    aria-label="Select a contact to start a conversation"
                    class="w-full rounded-lg border border-slate-300 bg-white px-3 py-2.5 text-sm text-slate-800 shadow-sm transition duration-150 focus:border-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-100 dark:border-slate-700 dark:bg-slate-900 dark:text-white dark:focus:border-cyan-500 dark:focus:ring-cyan-950"
                >
                    <option value="">Choose a contact...</option>
                    @foreach($contacts as $contact)
                        <option value="{{ $contact->id }}">{{ $contact->name }} ({{ $contact->roles->pluck('name')->implode(', ') }})</option>
                    @endforeach
                </select>
            </div>
            <button type="submit" class="sms-btn w-full inline-flex items-center justify-center gap-2">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                    <path d="M12 5v14M5 12h14" />
                </svg>
                Start Conversation
            </button>
        </form>

        {{-- ================= SEARCH ================= --}}
        <div class="mt-6 border-t border-slate-100 pt-5 dark:border-slate-800">
            <label for="conversation-search" class="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-500 dark:text-slate-400">
                Search conversations
            </label>
            <div class="relative">
                <span class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400 dark:text-slate-500">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                        <circle cx="11" cy="11" r="7" />
                        <path d="m21 21-4.3-4.3" />
                    </svg>
                </span>
                <input
                    id="conversation-search"
                    x-model="search"
                    type="search"
                    aria-label="Search conversations by name or message"
                    class="w-full rounded-lg border border-slate-300 bg-white py-2.5 pl-9 pr-9 text-sm text-slate-800 shadow-sm transition duration-150 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-100 dark:border-slate-700 dark:bg-slate-900 dark:text-white dark:placeholder:text-slate-500 dark:focus:border-cyan-500 dark:focus:ring-cyan-950"
                    placeholder="Search by name or message"
                >
                <button
                    type="button"
                    x-show="search.length > 0"
                    x-cloak
                    @click="search = ''"
                    aria-label="Clear search"
                    class="absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition hover:text-slate-600 dark:text-slate-500 dark:hover:text-slate-300"
                >
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                        <path d="M18 6 6 18M6 6l12 12" />
                    </svg>
                </button>
            </div>
        </div>
    </aside>

    {{-- ================= CONVERSATIONS PANEL ================= --}}
    <section class="sms-panel">
        <div class="mb-4 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <div>
                <h1 class="text-xl font-bold text-slate-950 dark:text-white">Conversations</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400">Your recent conversations and unread messages.</p>
            </div>
            <span class="sms-badge shrink-0 self-start bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200 sm:self-auto">{{ $conversations->count() }} total</span>
        </div>

        {{-- ================= FRONTEND-ONLY FILTER TABS ================= --}}
        <div class="mb-4 flex flex-wrap gap-2" role="tablist" aria-label="Filter conversations">
            <button
                type="button"
                role="tab"
                @click="filter = 'all'"
                :aria-selected="filter === 'all'"
                :class="filter === 'all' ? 'bg-cyan-600 text-white shadow-sm' : 'border border-slate-200 bg-white text-slate-600 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300'"
                class="rounded-full px-3 py-1.5 text-xs font-semibold transition duration-150"
            >
                All
            </button>
            <button
                type="button"
                role="tab"
                @click="filter = 'unread'"
                :aria-selected="filter === 'unread'"
                :class="filter === 'unread' ? 'bg-cyan-600 text-white shadow-sm' : 'border border-slate-200 bg-white text-slate-600 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300'"
                class="rounded-full px-3 py-1.5 text-xs font-semibold transition duration-150"
            >
                Unread
            </button>
            <button
                type="button"
                role="tab"
                @click="filter = 'recent'"
                :aria-selected="filter === 'recent'"
                :class="filter === 'recent' ? 'bg-cyan-600 text-white shadow-sm' : 'border border-slate-200 bg-white text-slate-600 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300'"
                class="rounded-full px-3 py-1.5 text-xs font-semibold transition duration-150"
            >
                Recent
            </button>
        </div>

        <div class="space-y-2">
            @forelse($conversations as $conversation)
                @php
                    $otherUsers = $conversation->users->where('id', '!=', auth()->id());
                    $otherNames = $otherUsers->pluck('name')->implode(', ');
                    $latest = $conversation->messages->first();
                    $pivot = $conversation->users->firstWhere('id', auth()->id())?->pivot;
                    $unread = $latest && (!$pivot?->last_read_at || $latest->created_at->gt($pivot->last_read_at));
                    $searchText = strtolower(($otherNames ?: 'Conversation') . ' ' . ($latest?->body ?: ''));
                @endphp
                
                    <a href="/chat/{{ $conversation->id }}"
                    class="flex items-center gap-4 rounded-xl border p-3 shadow-sm transition duration-150 hover:-translate-y-0.5 hover:shadow-md {{ $unread ? 'border-cyan-200 bg-cyan-50/70 dark:border-cyan-800 dark:bg-cyan-950/30' : 'border-slate-200 bg-white dark:border-slate-800 dark:bg-slate-900' }}"
                    data-search="{{ $searchText }}"
                    x-show="isVisible({{ $conversation->id }})"
                >
                    <div class="relative shrink-0">
                        <span class="grid h-12 w-12 place-items-center rounded-full bg-slate-950 text-base font-bold text-white dark:bg-cyan-400 dark:text-slate-950">{{ str($otherNames ?: 'C')->substr(0, 1)->upper() }}</span>
                        <span class="absolute bottom-0 right-0 h-3.5 w-3.5 rounded-full border-2 border-white bg-emerald-500 dark:border-slate-900" aria-hidden="true"></span>
                    </div>
                    <div class="min-w-0 flex-1">
                        <div class="flex items-center justify-between gap-3">
                            <p class="truncate font-bold text-slate-950 dark:text-white">{{ $otherNames ?: 'Conversation' }}</p>
                            <p class="shrink-0 text-xs text-slate-500 dark:text-slate-400">{{ $latest?->created_at?->format('H:i') }}</p>
                        </div>
                        <p class="mt-1 truncate text-sm {{ $unread ? 'font-semibold text-slate-800 dark:text-slate-100' : 'text-slate-500 dark:text-slate-400' }}">{{ $latest?->body ?: 'No messages yet' }}</p>
                    </div>
                    @if($unread)
                        <span class="grid h-6 min-w-6 shrink-0 place-items-center rounded-full bg-rose-500 px-2 text-xs font-bold text-white" aria-label="Unread message">New</span>
                    @endif
                </a>
            @empty
                <div class="sms-empty">
                    <div class="flex flex-col items-center justify-center gap-3 py-12 text-center">
                        <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="h-7 w-7">
                                <path d="M21 11.5a8.5 8.5 0 0 1-12.36 7.57L3 20l1.07-5.29A8.5 8.5 0 1 1 21 11.5Z" />
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No conversations yet</p>
                            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Start your first conversation by selecting a contact from the panel.</p>
                        </div>
                    </div>
                </div>
            @endforelse

            {{-- ================= NO SEARCH/FILTER RESULTS STATE ================= --}}
            @if($conversations->count() > 0)
                <div x-show="visibleIds.length === 0" x-cloak class="sms-empty">
                    <div class="flex flex-col items-center justify-center gap-3 py-10 text-center">
                        <div class="flex h-12 w-12 items-center justify-center rounded-full bg-rose-50 text-rose-400 dark:bg-rose-950 dark:text-rose-300">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                                <circle cx="11" cy="11" r="7" />
                                <path d="m21 21-4.3-4.3" />
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No matching conversations found</p>
                            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Try searching by another name or message, or switch filters.</p>
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </section>
</div>
@endsection