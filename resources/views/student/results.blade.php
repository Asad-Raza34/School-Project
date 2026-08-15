@extends('layouts.app')
@section('page-title', 'My Results')
@section('content')
<div class="sms-panel">

    {{-- ================= HEADER ================= --}}
    <div class="mb-6 flex flex-col gap-4 border-b border-slate-200 pb-5 dark:border-slate-800 sm:flex-row sm:items-center sm:justify-between">
        <div class="flex items-start gap-3">
            <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-600 ring-1 ring-cyan-100 dark:bg-cyan-950 dark:text-cyan-300 dark:ring-cyan-900">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-6 w-6">
                    <path d="M12 3 3 7.5 12 12l9-4.5L12 3Z" />
                    <path d="M6 10v5.25c0 .69 2.686 2.25 6 2.25s6-1.56 6-2.25V10" />
                    <path d="M21 7.5v6" />
                </svg>
            </div>
            <div>
                <h1 class="text-2xl font-extrabold tracking-tight text-slate-950 dark:text-white">My Test Results</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400">Published marks and assessment history.</p>
            </div>
        </div>

        <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $results->count() }} results</span>
    </div>

    @if($results->count() > 0)
        @php
            // View-only calculations from the existing $results collection — no backend/DB changes.
            $totalAssessments = $results->count();
            $averagePercentage = $results->avg(function ($result) {
                return $result->total_marks > 0 ? ($result->marks / $result->total_marks) * 100 : 0;
            });
            $highestResult = $results->sortByDesc(function ($result) {
                return $result->total_marks > 0 ? ($result->marks / $result->total_marks) : 0;
            })->first();
            $highestPercentage = $highestResult && $highestResult->total_marks > 0
                ? ($highestResult->marks / $highestResult->total_marks) * 100
                : 0;
        @endphp

        {{-- ================= SUMMARY CARDS ================= --}}
        <div class="mb-6 grid grid-cols-1 gap-3 sm:grid-cols-3">
            <div class="flex items-center gap-3 rounded-xl border border-slate-200 bg-slate-50 px-4 py-3 shadow-sm dark:border-slate-800 dark:bg-slate-900/60">
                <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-cyan-50 text-cyan-600 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                        <path d="M4 19.5V6a2 2 0 0 1 2-2h11a1 1 0 0 1 1 1v14" />
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H18" />
                        <path d="M8 7h7M8 10.5h7" />
                    </svg>
                </div>
                <div class="leading-tight">
                    <p class="text-lg font-bold text-slate-950 dark:text-white">{{ $totalAssessments }}</p>
                    <p class="text-xs font-medium text-slate-500 dark:text-slate-400">Total Assessments</p>
                </div>
            </div>

            <div class="flex items-center gap-3 rounded-xl border border-slate-200 bg-slate-50 px-4 py-3 shadow-sm dark:border-slate-800 dark:bg-slate-900/60">
                <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-amber-50 text-amber-600 dark:bg-amber-950 dark:text-amber-300">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                        <path d="M3 3v16a2 2 0 0 0 2 2h16" />
                        <path d="M7 15.5 11 11l3 3 5-5.5" />
                    </svg>
                </div>
                <div class="leading-tight">
                    <p class="text-lg font-bold text-slate-950 dark:text-white">{{ number_format($averagePercentage, 1) }}%</p>
                    <p class="text-xs font-medium text-slate-500 dark:text-slate-400">Average Score</p>
                </div>
            </div>

            <div class="flex items-center gap-3 rounded-xl border border-slate-200 bg-slate-50 px-4 py-3 shadow-sm dark:border-slate-800 dark:bg-slate-900/60">
                <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-5 w-5">
                        <path d="M12 2.5 14.5 9l6.5.5-5 4.3L17.5 21 12 17.3 6.5 21 8 13.8l-5-4.3L9.5 9 12 2.5Z" />
                    </svg>
                </div>
                <div class="leading-tight">
                    <p class="text-lg font-bold text-slate-950 dark:text-white">{{ number_format($highestPercentage, 1) }}%</p>
                    <p class="text-xs font-medium text-slate-500 dark:text-slate-400">Highest Score</p>
                </div>
            </div>
        </div>

        {{-- ================= TABLE ================= --}}
        <div class="overflow-x-auto rounded-xl border border-slate-200 dark:border-slate-800">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Subject</th>
                        <th>Marks</th>
                        <th class="whitespace-nowrap">Total</th>
                        <th class="whitespace-nowrap">Date</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($results as $result)
                        @php
                            $percentage = $result->total_marks > 0 ? ($result->marks / $result->total_marks) * 100 : 0;

                            if ($percentage >= 80) {
                                $statusLabel = 'Excellent';
                                $statusClasses = 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200';
                                $barClasses = 'bg-emerald-500 dark:bg-emerald-400';
                            } elseif ($percentage >= 60) {
                                $statusLabel = 'Good';
                                $statusClasses = 'bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200';
                                $barClasses = 'bg-cyan-500 dark:bg-cyan-400';
                            } elseif ($percentage >= 40) {
                                $statusLabel = 'Average';
                                $statusClasses = 'bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-200';
                                $barClasses = 'bg-amber-500 dark:bg-amber-400';
                            } else {
                                $statusLabel = 'Needs Improvement';
                                $statusClasses = 'bg-rose-50 text-rose-700 dark:bg-rose-950 dark:text-rose-200';
                                $barClasses = 'bg-rose-500 dark:bg-rose-400';
                            }
                        @endphp
                        <tr class="align-top transition-colors duration-150 hover:bg-cyan-50/60 dark:hover:bg-cyan-950/30">
                            <td class="font-semibold">
                                <span class="inline-flex items-center gap-2 text-slate-800 dark:text-slate-100">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4 shrink-0 text-cyan-500 dark:text-cyan-400">
                                        <path d="M4 19.5V6a2 2 0 0 1 2-2h11a1 1 0 0 1 1 1v14" />
                                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H18" />
                                        <path d="M8 7h7M8 10.5h4" />
                                    </svg>
                                    {{ $result->subject }}
                                </span>
                            </td>
                            <td>
                                <div class="flex min-w-[140px] flex-col gap-1.5">
                                    <div class="flex items-center justify-between gap-2 text-sm">
                                        <span class="font-bold text-slate-900 dark:text-white">{{ $result->marks }}<span class="font-normal text-slate-400 dark:text-slate-500">/{{ $result->total_marks }}</span></span>
                                        <span class="sms-badge {{ $statusClasses }}">{{ $statusLabel }}</span>
                                    </div>
                                    <div
                                        class="h-1.5 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800"
                                        role="progressbar"
                                        aria-valuenow="{{ round($percentage) }}"
                                        aria-valuemin="0"
                                        aria-valuemax="100"
                                        aria-label="{{ $result->subject }} score: {{ round($percentage) }} percent"
                                    >
                                        <div class="h-full rounded-full {{ $barClasses }} transition-all duration-300" style="width: {{ min(100, max(0, $percentage)) }}%"></div>
                                    </div>
                                </div>
                            </td>
                            <td class="whitespace-nowrap text-slate-500 dark:text-slate-400">{{ $result->total_marks }}</td>
                            <td class="whitespace-nowrap">
                                <span class="inline-flex items-center gap-1.5 text-sm text-slate-600 dark:text-slate-300">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" class="h-4 w-4 shrink-0 text-slate-400 dark:text-slate-500">
                                        <rect x="3" y="4.5" width="18" height="16" rx="2" />
                                        <path d="M3 9.5h18M8 3v3M16 3v3" />
                                    </svg>
                                    {{ $result->date }}
                                </span>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @else
        <div class="sms-empty">
            <div class="flex flex-col items-center justify-center gap-3 py-12 text-center">
                <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" class="h-7 w-7">
                        <path d="M12 3 3 7.5 12 12l9-4.5L12 3Z" />
                        <path d="M6 10v5.25c0 .69 2.686 2.25 6 2.25s6-1.56 6-2.25V10" />
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No results available</p>
                    <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Published test results will appear here once they're available.</p>
                </div>
            </div>
        </div>
    @endif
</div>
@endsection