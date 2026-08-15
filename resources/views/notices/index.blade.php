@extends('layouts.app')
@section('page-title', 'Notices')
@section('content')
<div class="space-y-6">

    {{-- ================= HEADER ================= --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
        <div class="flex items-start gap-3">
            <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-600 ring-1 ring-cyan-100 dark:bg-cyan-950 dark:text-cyan-300 dark:ring-cyan-900">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                    <path d="M10.5 20a1.5 1.5 0 0 0 3 0" />
                    <path d="M5.5 16.5V11a6.5 6.5 0 1 1 13 0v5.5l1.5 2.25H4l1.5-2.25Z" />
                </svg>
            </div>
            <div>
                <h1 class="text-2xl font-extrabold tracking-tight text-slate-950 dark:text-white">
                    Notices
                </h1>
                <p class="text-sm text-slate-500 dark:text-slate-400">
                    Latest announcements are shown first.
                </p>
            </div>
        </div>
        @if($canManage)
            <a href="/notices/create" class="sms-btn inline-flex items-center justify-center gap-2">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                    <path d="M12 5v14M5 12h14" />
                </svg>
                Create Notice
            </a>
        @endif
    </div>

    {{-- ================= SUCCESS MESSAGE ================= --}}
    @if(session('success'))
        <div
            x-data="{ show: true }"
            x-show="show"
            x-transition
            class="flex items-start gap-3 rounded-xl border border-emerald-200 bg-emerald-50 p-4 text-emerald-700 shadow-sm dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-300"
            role="alert"
        >
            <span class="mt-0.5 flex h-6 w-6 shrink-0 items-center justify-center rounded-full bg-emerald-100 text-emerald-600 dark:bg-emerald-900 dark:text-emerald-300">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-3.5 w-3.5">
                    <path d="M20 6 9 17l-5-5" />
                </svg>
            </span>
            <p class="flex-1 text-sm font-medium leading-relaxed">
                {{ session('success') }}
            </p>
            <button
                type="button"
                @click="show = false"
                aria-label="Dismiss success message"
                class="shrink-0 rounded-md p-1 text-emerald-500 transition hover:bg-emerald-100 hover:text-emerald-700 dark:text-emerald-400 dark:hover:bg-emerald-900/60 dark:hover:text-emerald-200"
            >
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                    <path d="M18 6 6 18M6 6l12 12" />
                </svg>
            </button>
        </div>
    @endif

    {{-- ================= NOTICE LIST ================= --}}
    <div class="space-y-4">
        @forelse($notices as $notice)
            <div class="sms-panel relative overflow-hidden border-l-4 border-l-cyan-400 dark:border-l-cyan-500">
                <div class="flex flex-col gap-4 md:flex-row md:items-start md:justify-between">
                    <div class="flex flex-1 items-start gap-3">
                        <div class="mt-0.5 flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-cyan-50 text-cyan-600 dark:bg-cyan-950 dark:text-cyan-300">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                                <path d="M10.5 20a1.5 1.5 0 0 0 3 0" />
                                <path d="M5.5 16.5V11a6.5 6.5 0 1 1 13 0v5.5l1.5 2.25H4l1.5-2.25Z" />
                            </svg>
                        </div>
                        <div class="min-w-0 flex-1">
                            <div class="flex flex-wrap items-center gap-2">
                                <h2 class="text-lg font-bold text-slate-950 dark:text-white">
                                    {{ $notice->title }}
                                </h2>
                                <span class="sms-badge {{ $notice->target_type === 'school' ? 'bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-200' : 'bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200' }}">
                                    {{ $notice->target_type === 'school'
                                        ? 'Whole school'
                                        : 'Class: ' . ($notice->schoolClass?->name ?: '-') }}
                                </span>
                            </div>

                            <div class="mt-2 flex flex-wrap items-center gap-x-4 gap-y-1.5 text-xs text-slate-500 dark:text-slate-400">
                                <span class="inline-flex items-center gap-1.5">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-3.5 w-3.5 shrink-0 text-slate-400 dark:text-slate-500">
                                        <rect x="3" y="4.5" width="18" height="16" rx="2" />
                                        <path d="M3 9.5h18M8 3v3M16 3v3" />
                                    </svg>
                                    {{ $notice->created_at->format('Y-m-d H:i') }}
                                </span>
                                <span class="inline-flex items-center gap-1.5">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-3.5 w-3.5 shrink-0 text-slate-400 dark:text-slate-500">
                                        <circle cx="12" cy="8" r="3.25" />
                                        <path d="M5 19.5c1.2-3.2 4-4.75 7-4.75s5.8 1.55 7 4.75" />
                                    </svg>
                                    By {{ $notice->author?->name }}
                                </span>
                            </div>
                        </div>
                    </div>

                    @if($canManage && (auth()->user()->hasAnyRole(['admin', 'super_admin']) || $notice->user_id === auth()->id()))
                        <form method="POST"
                              action="/notices/{{ $notice->id }}"
                              onsubmit="return confirm('Delete this notice?')"
                              class="shrink-0 self-start">
                            @csrf
                            @method('DELETE')
                            <button
                                type="submit"
                                aria-label="Delete notice: {{ $notice->title }}"
                                class="inline-flex items-center gap-1.5 rounded-lg bg-rose-600 px-3 py-2 text-sm font-medium text-white shadow-sm transition duration-150 hover:bg-rose-700 focus:outline-none focus:ring-2 focus:ring-rose-300 dark:focus:ring-rose-800"
                            >
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                                    <path d="M4 6h16" />
                                    <path d="M9 6V4.5A1.5 1.5 0 0 1 10.5 3h3A1.5 1.5 0 0 1 15 4.5V6" />
                                    <path d="M6 6v13a1.5 1.5 0 0 0 1.5 1.5h9A1.5 1.5 0 0 0 18 19V6" />
                                    <path d="M10 10.5v6M14 10.5v6" />
                                </svg>
                                <span>Delete</span>
                            </button>
                        </form>
                    @endif
                </div>

                <div class="mt-4 border-t border-slate-100 pt-4 dark:border-slate-800">
                    <p class="whitespace-pre-line text-sm leading-relaxed text-slate-600 dark:text-slate-300">
                        {{ $notice->body }}
                    </p>
                </div>
            </div>
        @empty
            <div class="sms-panel">
                <div class="sms-empty">
                    <div class="flex flex-col items-center justify-center gap-3 py-12 text-center">
                        <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="h-7 w-7">
                                <path d="M10.5 20a1.5 1.5 0 0 0 3 0" />
                                <path d="M5.5 16.5V11a6.5 6.5 0 1 1 13 0v5.5l1.5 2.25H4l1.5-2.25Z" />
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No notices available</p>
                            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">New announcements will appear here as soon as they're published.</p>
                        </div>
                    </div>
                </div>
            </div>
        @endforelse
    </div>

    {{-- ================= PAGINATION ================= --}}
    <div class="mt-6 flex justify-center sm:justify-start">
        {{ $notices->links() }}
    </div>
</div>
@endsection