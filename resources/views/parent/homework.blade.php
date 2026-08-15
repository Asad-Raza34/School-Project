@extends('layouts.app')
@section('page-title', 'Homework')
@section('content')
@php
    // UI-only calculations — derived entirely from the existing $homeworks collection.
    // No controller/query changes.
    $totalHomework = $homeworks->count();
    $subjectsCovered = $homeworks->pluck('subject')->filter()->unique()->values();
    $subjectsCoveredCount = $subjectsCovered->count();
    $latestHomework = $homeworks->sortByDesc('date')->first();
@endphp
<div class="space-y-6">

    {{-- ============ HEADER ============ --}}
    <div class="sms-panel">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
            <div class="flex items-center gap-4">
                <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/>
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Homework</p>
                    <h1 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">
                        {{ $child->name }}
                    </h1>
                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        Track every assignment given to your child, subject by subject.
                    </p>
                </div>
            </div>

            {{-- Quick navigation — only routes already confirmed in this app --}}
            <div class="flex flex-wrap items-center gap-2">
                <button type="button" onclick="history.back()" class="sms-btn-secondary inline-flex items-center gap-1.5">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
                    Back
                </button>
                @isset($child->id)
                    <a href="/parent/student/{{ $child->id }}/attendance" class="sms-btn-secondary inline-flex items-center gap-1.5">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                        Attendance
                    </a>
                @endisset
                <a href="/parent/results" class="sms-btn-secondary inline-flex items-center gap-1.5">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20V10M18 20V4M6 20v-4"/></svg>
                    Results
                </a>
            </div>
        </div>
    </div>

    {{-- ============ SUMMARY CARDS ============ --}}
    <div class="grid grid-cols-1 gap-4 sm:grid-cols-3">
        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Total Homework</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $totalHomework }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Assignments recorded</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Latest Homework</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>
                </span>
            </div>
            @if($latestHomework)
                <p class="mt-3 text-xl font-extrabold text-slate-950 dark:text-white">{{ $latestHomework->subject }}</p>
                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $latestHomework->date }}</p>
            @else
                <p class="mt-3 text-xl font-extrabold text-slate-400 dark:text-slate-500">&mdash;</p>
                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">No homework yet</p>
            @endif
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Subjects Covered</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $subjectsCoveredCount }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $subjectsCoveredCount > 0 ? $subjectsCovered->implode(', ') : 'No subjects yet' }}</p>
        </div>
    </div>

    {{-- ============ HOMEWORK TABLE (search + subject filter, forelse preserved) ============ --}}
    <div class="sms-panel"
         x-data="{
            search: '',
            subject: 'all',
            visibleCount: {{ $totalHomework }},
            applyFilter() {
                const term = this.search.trim().toLowerCase();
                const test = (el) => {
                    const matchesSubject = this.subject === 'all' || el.dataset.subject === this.subject;
                    const matchesSearch = term === '' || el.dataset.search.includes(term);
                    return matchesSubject && matchesSearch;
                };

                const rows = this.$refs.tbody ? this.$refs.tbody.querySelectorAll('tr[data-row]') : [];
                let count = 0;
                rows.forEach(row => {
                    const visible = test(row);
                    row.style.display = visible ? '' : 'none';
                    if (visible) count++;
                });

                const cards = this.$refs.mobileList ? this.$refs.mobileList.querySelectorAll('[data-row-mobile]') : [];
                cards.forEach(card => {
                    card.style.display = test(card) ? '' : 'none';
                });

                this.visibleCount = count;
            }
         }"
         x-init="applyFilter()">

        <div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Homework List</h3>

            <div class="flex flex-col gap-2 sm:flex-row sm:items-center">
                {{-- Search --}}
                <div class="relative">
                    <svg xmlns="http://www.w3.org/2000/svg" class="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
                    <input
                        type="text"
                        x-model="search"
                        @input="applyFilter()"
                        placeholder="Search subject, description, date..."
                        class="w-full rounded-lg border border-slate-200 bg-white py-2 pl-9 pr-3 text-sm text-slate-700 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-1 focus:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200 sm:w-64"
                    >
                </div>

                {{-- Subject filter — options built only from subjects that actually exist in $homeworks --}}
                <select
                    x-model="subject"
                    @change="applyFilter()"
                    class="rounded-lg border border-slate-200 bg-white py-2 px-3 text-sm text-slate-700 focus:border-cyan-400 focus:outline-none focus:ring-1 focus:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200"
                >
                    <option value="all">All Subjects</option>
                    @foreach($subjectsCovered as $subjectOption)
                        <option value="{{ $subjectOption }}">{{ $subjectOption }}</option>
                    @endforeach
                </select>
            </div>
        </div>

        {{-- Desktop / tablet table --}}
        <div class="mt-4 hidden overflow-x-auto sm:block">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Subject</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody x-ref="tbody">
                    @forelse($homeworks as $hw)
                        @php
                            $isLatest = $latestHomework && $hw === $latestHomework;
                            $searchIndex = strtolower($hw->subject.' '.$hw->description.' '.$hw->date);
                        @endphp
                        <tr data-row data-subject="{{ $hw->subject }}" data-search="{{ $searchIndex }}"
                            class="transition hover:bg-slate-50 dark:hover:bg-slate-800/60 {{ $isLatest ? 'bg-cyan-50/50 dark:bg-cyan-950/20' : '' }}">
                            <td class="align-top font-medium text-slate-700 dark:text-slate-200">
                                <div class="flex items-center gap-2">
                                    {{ $hw->date }}
                                    @if($isLatest)
                                        <span class="sms-badge bg-cyan-100 text-cyan-800 dark:bg-cyan-900 dark:text-cyan-200">Recent</span>
                                    @endif
                                </div>
                            </td>
                            <td class="align-top">
                                <span class="sms-badge inline-flex items-center gap-1 bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                                    {{ $hw->subject }}
                                </span>
                            </td>
                            <td class="max-w-md align-top text-slate-600 dark:text-slate-300">
                                <div x-data="{ expanded: false }">
                                    <p class="whitespace-pre-line" :class="expanded ? '' : 'line-clamp-3'">{{ $hw->description }}</p>
                                    <button
                                        type="button"
                                        x-show="$el.previousElementSibling.scrollHeight > $el.previousElementSibling.clientHeight + 4 || expanded"
                                        @click="expanded = !expanded"
                                        class="mt-1 text-xs font-semibold text-cyan-700 hover:underline dark:text-cyan-300"
                                        x-text="expanded ? 'Show less' : 'Read more'"
                                    ></button>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="3">
                                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                                    <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                                    </div>
                                    <div>
                                        <p class="text-base font-bold text-slate-950 dark:text-white">No homework assigned yet</p>
                                        <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Homework for this student will appear here when teachers add new assignments.</p>
                                    </div>
                                </div>
                            </td>
                        </tr>
                    @endforelse

                    @if($totalHomework > 0)
                        <tr x-show="visibleCount === 0" style="display:none">
                            <td colspan="3">
                                <div class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                                    No homework matches your search or filter.
                                </div>
                            </td>
                        </tr>
                    @endif
                </tbody>
            </table>
        </div>

        {{-- Mobile card layout (mirrors the same forelse source, no duplicated query) --}}
        <div class="mt-4 space-y-3 sm:hidden" x-ref="mobileList">
            @forelse($homeworks as $hw)
                @php
                    $isLatestMobile = $latestHomework && $hw === $latestHomework;
                    $searchIndexMobile = strtolower($hw->subject.' '.$hw->description.' '.$hw->date);
                @endphp
                <div data-row-mobile data-subject="{{ $hw->subject }}" data-search="{{ $searchIndexMobile }}"
                     class="rounded-lg border border-slate-200 p-3 dark:border-slate-800 {{ $isLatestMobile ? 'border-cyan-300 bg-cyan-50/50 dark:border-cyan-800 dark:bg-cyan-950/20' : '' }}">
                    <div class="flex items-center justify-between gap-2">
                        <span class="sms-badge inline-flex items-center gap-1 bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                            {{ $hw->subject }}
                        </span>
                        <span class="flex items-center gap-1.5 text-xs text-slate-500 dark:text-slate-400">
                            {{ $hw->date }}
                            @if($isLatestMobile)
                                <span class="sms-badge bg-cyan-100 text-cyan-800 dark:bg-cyan-900 dark:text-cyan-200">Recent</span>
                            @endif
                        </span>
                    </div>
                    <div class="mt-2" x-data="{ expanded: false }">
                        <p class="whitespace-pre-line text-sm text-slate-600 dark:text-slate-300" :class="expanded ? '' : 'line-clamp-3'">{{ $hw->description }}</p>
                        <button
                            type="button"
                            x-show="$el.previousElementSibling.scrollHeight > $el.previousElementSibling.clientHeight + 4 || expanded"
                            @click="expanded = !expanded"
                            class="mt-1 text-xs font-semibold text-cyan-700 hover:underline dark:text-cyan-300"
                            x-text="expanded ? 'Show less' : 'Read more'"
                        ></button>
                    </div>
                </div>
            @empty
                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                    <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                    </div>
                    <div>
                        <p class="text-base font-bold text-slate-950 dark:text-white">No homework assigned yet</p>
                        <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Homework for this student will appear here when teachers add new assignments.</p>
                    </div>
                </div>
            @endforelse

            @if($totalHomework > 0)
                <div x-show="visibleCount === 0" style="display:none" class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                    No homework matches your search or filter.
                </div>
            @endif
        </div>
    </div>
</div>
@endsection