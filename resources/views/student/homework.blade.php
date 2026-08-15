@extends('layouts.app')
@section('page-title', 'My Homework')
@section('content')
<div class="sms-panel">

    {{-- ================= HEADER ================= --}}
    <div class="mb-6 flex flex-col gap-4 border-b border-slate-200 pb-5 dark:border-slate-800 sm:flex-row sm:items-center sm:justify-between">
        <div class="flex items-start gap-3">
            <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-600 ring-1 ring-cyan-100 dark:bg-cyan-950 dark:text-cyan-300 dark:ring-cyan-900">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                    <path d="M4 19.5V6a2 2 0 0 1 2-2h11a1 1 0 0 1 1 1v14" />
                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H18" />
                    <path d="M8 7h7M8 10.5h7" />
                </svg>
            </div>
            <div>
                <h2 class="text-2xl font-extrabold tracking-tight text-slate-950 dark:text-white">My Homework</h2>
                <p class="text-sm text-slate-500 dark:text-slate-400">Newest assignments appear first.</p>
            </div>
        </div>

        {{-- ================= SUMMARY CARD ================= --}}
        <div class="flex items-center gap-3 rounded-xl border border-slate-200 bg-slate-50 px-4 py-3 shadow-sm dark:border-slate-800 dark:bg-slate-900/60 sm:min-w-[190px]">
            <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                    <path d="M9 12l2 2 4-4" />
                    <circle cx="12" cy="12" r="9" />
                </svg>
            </div>
            <div class="leading-tight">
                <p class="text-lg font-bold text-slate-950 dark:text-white">{{ $homeworks->count() }}</p>
                <p class="text-xs font-medium text-slate-500 dark:text-slate-400">Total Assignments</p>
            </div>
        </div>
    </div>

    {{-- ================= SEARCH ================= --}}
    <div class="mb-5">
        <label for="homework-search" class="mb-1.5 block text-xs font-semibold uppercase tracking-wide text-slate-500 dark:text-slate-400">
            Search assignments
        </label>
        <div class="relative w-full sm:max-w-sm">
            <span class="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400 dark:text-slate-500">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4">
                    <circle cx="11" cy="11" r="7" />
                    <path d="m21 21-4.3-4.3" />
                </svg>
            </span>
            <input
                type="search"
                id="homework-search"
                aria-label="Search homework by date, subject or description"
                class="w-full rounded-lg border border-slate-200 bg-white py-2 pl-9 pr-3 text-sm text-slate-800 shadow-sm transition duration-150 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-2 focus:ring-cyan-100 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-100 dark:placeholder:text-slate-500 dark:focus:border-cyan-500 dark:focus:ring-cyan-950"
                placeholder="Search homework..."
                oninput="(function(el){
                    var q = el.value.toLowerCase();
                    var rows = document.querySelectorAll('[data-homework-row]');
                    var visible = 0;
                    rows.forEach(function(row){
                        var match = row.dataset.search.includes(q);
                        row.hidden = !match;
                        if (match) visible++;
                    });
                    var noResults = document.getElementById('homework-no-results');
                    if (noResults) { noResults.hidden = !(rows.length > 0 && visible === 0); }
                })(this)"
            >
        </div>
    </div>

    {{-- ================= TABLE ================= --}}
    <div class="overflow-x-auto rounded-xl border border-slate-200 dark:border-slate-800">
        <table class="sms-table">
            <thead>
                <tr>
                    <th class="whitespace-nowrap">Date</th>
                    <th class="whitespace-nowrap">Subject</th>
                    <th>Homework</th>
                </tr>
            </thead>
            <tbody>
                @forelse($homeworks as $hw)
                    <tr data-homework-row data-search="{{ strtolower($hw->date.' '.$hw->subject.' '.$hw->description) }}" class="align-top transition-colors duration-150 hover:bg-cyan-50/60 dark:hover:bg-cyan-950/30">
                        <td class="whitespace-nowrap">
                            <span class="inline-flex items-center gap-1.5 text-sm font-medium text-slate-600 dark:text-slate-300">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4 shrink-0 text-slate-400 dark:text-slate-500">
                                    <rect x="3" y="4.5" width="18" height="16" rx="2" />
                                    <path d="M3 9.5h18M8 3v3M16 3v3" />
                                </svg>
                                {{ $hw->date }}
                            </span>
                        </td>
                        <td class="whitespace-nowrap">
                            <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $hw->subject }}</span>
                        </td>
                        <td class="max-w-xs sm:max-w-md">
                            <p class="whitespace-pre-line break-words text-sm leading-relaxed text-slate-700 dark:text-slate-300">{{ $hw->description }}</p>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="3" class="py-0">
                            <div class="flex flex-col items-center justify-center gap-3 py-12 text-center">
                                <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="h-7 w-7">
                                        <path d="M4 19.5V6a2 2 0 0 1 2-2h11a1 1 0 0 1 1 1v14" />
                                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H18" />
                                        <path d="M9 10.5h5M9 13.5h3" />
                                    </svg>
                                </div>
                                <div>
                                    <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No homework assigned</p>
                                    <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">You're all caught up — new assignments will appear here.</p>
                                </div>
                            </div>
                        </td>
                    </tr>
                @endforelse

                {{-- Search no-results state (hidden by default, toggled client-side only) --}}
                <tr id="homework-no-results" hidden>
                    <td colspan="3" class="py-0">
                        <div class="flex flex-col items-center justify-center gap-2 py-10 text-center">
                            <div class="flex h-12 w-12 items-center justify-center rounded-full bg-rose-50 text-rose-400 dark:bg-rose-950 dark:text-rose-300">
                                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                                    <circle cx="11" cy="11" r="7" />
                                    <path d="m21 21-4.3-4.3" />
                                </svg>
                            </div>
                            <div>
                                <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No matching homework found</p>
                                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Try a different date, subject, or keyword.</p>
                            </div>
                        </div>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</div>
@endsection