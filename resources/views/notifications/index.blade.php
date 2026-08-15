@extends('layouts.app')

@section('page-title', 'Notification Center')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Notification Center</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">Notification History</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Review alerts by title, module, type, time, and read status.</p>
            </div>
            <form method="POST" action="/notifications/read-all">
                @csrf
                @method('PATCH')
                <button class="sms-btn-secondary">Mark All Read</button>
            </form>
        </div>
    </section>

    <section class="sms-panel">
        <div class="space-y-3">
            @forelse($notifications as $notification)
                @php($data = $notification->data)
                <article class="rounded-lg border {{ $notification->read_at ? 'border-slate-200 dark:border-slate-800' : 'border-cyan-200 bg-cyan-50 dark:border-cyan-900 dark:bg-cyan-950/40' }} p-4">
                    <div class="flex flex-col gap-3 md:flex-row md:items-start md:justify-between">
                        <div>
                            <div class="flex flex-wrap items-center gap-2">
                                <h3 class="font-bold text-slate-950 dark:text-white">{{ $data['title'] ?? class_basename($notification->type) }}</h3>
                                <span class="sms-badge bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-200">{{ str($data['related_module'] ?? 'general')->headline() }}</span>
                                <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ str($data['notification_type'] ?? 'info')->headline() }}</span>
                            </div>
                            <p class="mt-2 text-sm text-slate-600 dark:text-slate-300">{{ $data['description'] ?? 'Notification update' }}</p>
                            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">{{ $notification->created_at->diffForHumans() }} &bull; {{ $notification->read_at ? 'Read' : 'Unread' }}</p>
                        </div>
                        @unless($notification->read_at)
                            <form method="POST" action="/notifications/{{ $notification->id }}/read">
                                @csrf
                                @method('PATCH')
                                <button class="sms-btn-secondary whitespace-nowrap">Mark Read</button>
                            </form>
                        @endunless
                    </div>
                </article>
            @empty
                <div class="sms-empty">No notifications yet.</div>
            @endforelse
        </div>
        <div class="mt-4">{{ $notifications->links() }}</div>
    </section>
</div>
@endsection
