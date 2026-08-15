@extends('layouts.app')
@section('page-title', 'Results')
@section('content')
@php
    // UI-only calculations — derived entirely from the existing $results collection.
    // No controller/query changes. Division-by-zero and empty-collection safe.
    $totalTests = $results->count();

    $validPercents = $results->filter(fn($r) => $r->total_marks > 0)
                              ->map(fn($r) => ($r->marks / $r->total_marks) * 100);
    $averagePercent = $validPercents->count() > 0 ? round($validPercents->avg(), 1) : 0;

    $highestResult = $results->filter(fn($r) => $r->total_marks > 0)
                              ->sortByDesc(fn($r) => $r->marks / $r->total_marks)
                              ->first();
    $highestPercent = $highestResult ? round(($highestResult->marks / $highestResult->total_marks) * 100, 1) : null;

    $subjectsCovered = $results->pluck('subject')->filter()->unique()->values();
    $subjectsCoveredCount = $subjectsCovered->count();

    $overallLabel = $averagePercent >= 90 ? 'Excellent' : ($averagePercent >= 80 ? 'Very Good' : ($averagePercent >= 60 ? 'Good' : 'Needs Improvement'));
    $overallColor = $averagePercent >= 90 ? 'emerald' : ($averagePercent >= 80 ? 'emerald' : ($averagePercent >= 60 ? 'cyan' : 'rose'));
@endphp
<div class="space-y-6">

    {{-- ============ HEADER ============ --}}
    <div class="sms-panel">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
            <div class="flex items-center gap-4">
                <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 10v6M2 10l10-5 10 5-10 5-10-5Z"/>
                        <path d="M6 12v5c0 1.5 3 3 6 3s6-1.5 6-3v-5"/>
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Academic Results</p>
                    <h1 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">
                        {{ $student ? $student->name . "'s Results" : 'Results' }}
                    </h1>
                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        Examination and test performance, subject by subject.
                    </p>
                </div>
            </div>

            {{-- Quick navigation — only routes already confirmed in this app --}}
            <div class="flex flex-wrap items-center gap-2">
                <button type="button" onclick="history.back()" class="sms-btn-secondary inline-flex items-center gap-1.5">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
                    Back
                </button>
                @isset($student->id)
                    <a href="/parent/student/{{ $student->id }}/attendance" class="sms-btn-secondary inline-flex items-center gap-1.5">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                        Attendance
                    </a>
                    <a href="/parent/student/{{ $student->id }}/homework" class="sms-btn-secondary inline-flex items-center gap-1.5">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                        Homework
                    </a>
                @endisset
            </div>
        </div>
    </div>

    {{-- ============ SUMMARY CARDS ============ --}}
    <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-4">
        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Total Tests</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 11l3 3L22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $totalTests }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Results recorded</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Average Marks</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 3v18h18"/><path d="m19 9-5 5-4-4-3 3"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $averagePercent }}%</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Across all tests</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Highest Score</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0V4Z"/><path d="M17 5h3a2 2 0 0 1-2 4M7 5H4a2 2 0 0 0 2 4"/></svg>
                </span>
            </div>
            @if($highestResult)
                <p class="mt-3 text-3xl font-extrabold text-emerald-600">{{ $highestPercent }}%</p>
                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $highestResult->subject }}</p>
            @else
                <p class="mt-3 text-3xl font-extrabold text-slate-400 dark:text-slate-500">&mdash;</p>
                <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">No results yet</p>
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

    {{-- ============ PERFORMANCE OVERVIEW ============ --}}
    @if($totalTests > 0)
        <div class="sms-panel">
            <div class="flex items-center justify-between">
                <div>
                    <h3 class="text-base font-bold text-slate-950 dark:text-white">Overall Performance</h3>
                    <p class="text-sm text-slate-500 dark:text-slate-400">Average across {{ $totalTests }} recorded {{ Str::plural('test', $totalTests) }}</p>
                </div>
                <div class="text-right">
                    <span class="text-2xl font-extrabold text-{{ $overallColor }}-600 dark:text-{{ $overallColor }}-300">{{ $averagePercent }}%</span>
                    <p class="text-xs font-semibold text-{{ $overallColor }}-600 dark:text-{{ $overallColor }}-300">{{ $overallLabel }}</p>
                </div>
            </div>
            <div class="mt-3 h-2.5 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                <div class="h-full rounded-full bg-{{ $overallColor }}-500 transition-all duration-500" style="width: {{ min(100, max(0, $averagePercent)) }}%"></div>
            </div>
        </div>
    @endif

    {{-- ============ RESULTS TABLE ============ --}}
    @if($results->count() > 0)
        <div class="sms-panel"
             x-data="{
                search: '',
                subject: 'all',
                visibleCount: {{ $totalTests }},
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
                <h3 class="text-lg font-bold text-slate-950 dark:text-white">Test Results</h3>

                <div class="flex flex-col gap-2 sm:flex-row sm:items-center">
                    {{-- Search --}}
                    <div class="relative">
                        <svg xmlns="http://www.w3.org/2000/svg" class="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
                        <input
                            type="text"
                            x-model="search"
                            @input="applyFilter()"
                            placeholder="Search subject or date..."
                            class="w-full rounded-lg border border-slate-200 bg-white py-2 pl-9 pr-3 text-sm text-slate-700 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-1 focus:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200 sm:w-64"
                        >
                    </div>

                    {{-- Subject filter — options built only from subjects that actually exist in $results --}}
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
                            <th>Subject</th>
                            <th>Marks</th>
                            <th>Performance</th>
                            <th>Test Date</th>
                        </tr>
                    </thead>
                    <tbody x-ref="tbody">
                        @foreach($results as $result)
                            @php
                                $hasTotal = $result->total_marks > 0;
                                $resultPercent = $hasTotal ? round(($result->marks / $result->total_marks) * 100, 1) : null;
                                $resultLabel = $resultPercent === null ? null : ($resultPercent >= 90 ? 'Excellent' : ($resultPercent >= 80 ? 'Very Good' : ($resultPercent >= 60 ? 'Good' : 'Needs Improvement')));
                                $resultColor = $resultPercent === null ? 'slate' : ($resultPercent >= 90 ? 'emerald' : ($resultPercent >= 80 ? 'emerald' : ($resultPercent >= 60 ? 'cyan' : 'rose')));
                                $isBest = $highestResult && $result === $highestResult;
                                try {
                                    $displayDate = \Carbon\Carbon::parse($result->date)->format('d M Y');
                                } catch (\Throwable $e) {
                                    $displayDate = $result->date;
                                }
                                $searchIndex = strtolower($result->subject.' '.$result->date);
                            @endphp
                            <tr data-row data-subject="{{ $result->subject }}" data-search="{{ $searchIndex }}"
                                class="transition hover:bg-slate-50 dark:hover:bg-slate-800/60 {{ $isBest ? 'bg-emerald-50/50 dark:bg-emerald-950/20' : '' }}">
                                <td class="align-top">
                                    <div class="flex items-center gap-2">
                                        <span class="sms-badge inline-flex items-center gap-1 bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                                            {{ $result->subject }}
                                        </span>
                                        @if($isBest)
                                            <span class="sms-badge inline-flex items-center gap-1 bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                                <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0V4Z"/><path d="M17 5h3a2 2 0 0 1-2 4M7 5H4a2 2 0 0 0 2 4"/></svg>
                                                Best
                                            </span>
                                        @endif
                                    </div>
                                </td>
                                <td class="align-top font-semibold text-slate-800 dark:text-slate-100">
                                    {{ $result->marks }} / {{ $result->total_marks }}
                                </td>
                                <td class="align-top">
                                    @if($resultPercent !== null)
                                        <div class="flex items-center gap-2">
                                            <div class="h-2 w-24 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                                                <div class="h-full rounded-full bg-{{ $resultColor }}-500" style="width: {{ min(100, max(0, $resultPercent)) }}%"></div>
                                            </div>
                                            <span class="sms-badge bg-{{ $resultColor }}-50 text-{{ $resultColor }}-700 dark:bg-{{ $resultColor }}-950 dark:text-{{ $resultColor }}-200 whitespace-nowrap">
                                                {{ $resultPercent }}% &bull; {{ $resultLabel }}
                                            </span>
                                        </div>
                                    @else
                                        <span class="text-xs text-slate-400 dark:text-slate-500">N/A</span>
                                    @endif
                                </td>
                                <td class="align-top text-slate-600 dark:text-slate-300">
                                    {{ $displayDate }}
                                </td>
                            </tr>
                        @endforeach

                        <tr x-show="visibleCount === 0" style="display:none">
                            <td colspan="4">
                                <div class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                                    No results match your search or filter.
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            {{-- Mobile card layout (mirrors the same foreach source, no duplicated query) --}}
            <div class="mt-4 space-y-3 sm:hidden" x-ref="mobileList">
                @foreach($results as $result)
                    @php
                        $hasTotalM = $result->total_marks > 0;
                        $resultPercentM = $hasTotalM ? round(($result->marks / $result->total_marks) * 100, 1) : null;
                        $resultLabelM = $resultPercentM === null ? null : ($resultPercentM >= 90 ? 'Excellent' : ($resultPercentM >= 80 ? 'Very Good' : ($resultPercentM >= 60 ? 'Good' : 'Needs Improvement')));
                        $resultColorM = $resultPercentM === null ? 'slate' : ($resultPercentM >= 90 ? 'emerald' : ($resultPercentM >= 80 ? 'emerald' : ($resultPercentM >= 60 ? 'cyan' : 'rose')));
                        $isBestM = $highestResult && $result === $highestResult;
                        try {
                            $displayDateM = \Carbon\Carbon::parse($result->date)->format('d M Y');
                        } catch (\Throwable $e) {
                            $displayDateM = $result->date;
                        }
                        $searchIndexM = strtolower($result->subject.' '.$result->date);
                    @endphp
                    <div data-row-mobile data-subject="{{ $result->subject }}" data-search="{{ $searchIndexM }}"
                         class="rounded-lg border border-slate-200 p-3 dark:border-slate-800 {{ $isBestM ? 'border-emerald-300 bg-emerald-50/50 dark:border-emerald-800 dark:bg-emerald-950/20' : '' }}">
                        <div class="flex items-center justify-between gap-2">
                            <div class="flex flex-wrap items-center gap-1.5">
                                <span class="sms-badge inline-flex items-center gap-1 bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>
                                    {{ $result->subject }}
                                </span>
                                @if($isBestM)
                                    <span class="sms-badge inline-flex items-center gap-1 bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 21h8M12 17v4M7 4h10v5a5 5 0 0 1-10 0V4Z"/><path d="M17 5h3a2 2 0 0 1-2 4M7 5H4a2 2 0 0 0 2 4"/></svg>
                                        Best
                                    </span>
                                @endif
                            </div>
                            <span class="text-xs text-slate-500 dark:text-slate-400">{{ $displayDateM }}</span>
                        </div>
                        <div class="mt-2 flex items-center justify-between">
                            <span class="text-sm font-semibold text-slate-800 dark:text-slate-100">{{ $result->marks }} / {{ $result->total_marks }}</span>
                            @if($resultPercentM !== null)
                                <span class="sms-badge bg-{{ $resultColorM }}-50 text-{{ $resultColorM }}-700 dark:bg-{{ $resultColorM }}-950 dark:text-{{ $resultColorM }}-200">
                                    {{ $resultPercentM }}% &bull; {{ $resultLabelM }}
                                </span>
                            @endif
                        </div>
                        @if($resultPercentM !== null)
                            <div class="mt-2 h-2 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                                <div class="h-full rounded-full bg-{{ $resultColorM }}-500" style="width: {{ min(100, max(0, $resultPercentM)) }}%"></div>
                            </div>
                        @endif
                    </div>
                @endforeach

                <div x-show="visibleCount === 0" style="display:none" class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                    No results match your search or filter.
                </div>
            </div>
        </div>
    @else
        <div class="sms-panel">
            <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M22 10v6M2 10l10-5 10 5-10 5-10-5Z"/><path d="M6 12v5c0 1.5 3 3 6 3s6-1.5 6-3v-5"/></svg>
                </div>
                <div>
                    <p class="text-base font-bold text-slate-950 dark:text-white">No results available yet</p>
                    <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Examination results will appear here once they are published.</p>
                </div>
            </div>
        </div>
    @endif
</div>
@endsection