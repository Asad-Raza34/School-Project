@extends('layouts.app')
@section('page-title', 'My Attendance')
@section('content')
@php
    $presentCount = $attendances->where('status', 'present')->count();
    $absentCount = $attendances->where('status', 'absent')->count();
    $totalCount = $attendances->count();
    $presentPercent = $totalCount > 0 ? round(($presentCount / $totalCount) * 100) : 0;
@endphp

<div class="space-y-6">

    {{-- ================= HEADER ================= --}}
    <div class="sms-panel relative overflow-hidden">
        <div class="pointer-events-none absolute -right-10 -top-10 h-40 w-40 rounded-full bg-cyan-500/10 blur-2xl"></div>

        <div class="relative flex items-start gap-4">
            <div class="hidden shrink-0 items-center justify-center rounded-2xl bg-cyan-50 p-3 text-cyan-700 dark:bg-cyan-900/30 dark:text-cyan-300 sm:flex">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="4" width="18" height="18" rx="2"></rect>
                    <path d="M16 2v4"></path><path d="M8 2v4"></path><path d="M3 10h18"></path>
                    <path d="M9 15l2 2 4-4"></path>
                </svg>
            </div>
            <div>
                <p class="inline-flex items-center gap-1.5 text-xs font-bold uppercase tracking-widest text-cyan-700 dark:text-cyan-300">
                    <span class="h-1.5 w-1.5 rounded-full bg-cyan-500"></span>
                    Attendance Record
                </p>
                <h2 class="mt-2 text-2xl font-extrabold text-slate-950 dark:text-white">Attendance History</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Daily attendance records for your account.</p>
            </div>
        </div>
    </div>

    {{-- ================= SUMMARY CARDS ================= --}}
    <div class="grid grid-cols-1 gap-4 sm:grid-cols-3">

        {{-- Present --}}
        <div class="sms-stat-card group transition-all duration-300 hover:-translate-y-1 hover:shadow-lg">
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Present</p>
                    <p class="mt-3 text-3xl font-extrabold text-emerald-600 dark:text-emerald-400">{{ $presentCount }}</p>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">Days attended</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-emerald-50 text-emerald-600 transition-transform duration-300 group-hover:scale-105 dark:bg-emerald-900/30 dark:text-emerald-400">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 11-5.93-9.14"></path>
                        <path d="M22 4L12 14.01l-3-3"></path>
                    </svg>
                </div>
            </div>
        </div>

        {{-- Absent --}}
        <div class="sms-stat-card group transition-all duration-300 hover:-translate-y-1 hover:shadow-lg">
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Absent</p>
                    <p class="mt-3 text-3xl font-extrabold text-rose-600 dark:text-rose-400">{{ $absentCount }}</p>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">Days missed</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-rose-50 text-rose-600 transition-transform duration-300 group-hover:scale-105 dark:bg-rose-900/30 dark:text-rose-400">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"></circle>
                        <path d="M15 9l-6 6"></path><path d="M9 9l6 6"></path>
                    </svg>
                </div>
            </div>
        </div>

        {{-- Present Percentage --}}
        <div class="sms-stat-card group transition-all duration-300 hover:-translate-y-1 hover:shadow-lg sm:col-span-1">
            <div class="flex items-start justify-between">
                <div class="w-full">
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Present Percentage</p>
                    <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $presentPercent }}%</p>
                    <div class="mt-3 h-1.5 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                        <div class="h-full rounded-full bg-cyan-500 transition-all duration-500" style="width: {{ $presentPercent }}%"></div>
                    </div>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">{{ $totalCount }} total records</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 transition-transform duration-300 group-hover:scale-105 dark:bg-cyan-900/30 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21.21 15.89A10 10 0 118 2.83"></path>
                        <path d="M22 12A10 10 0 0012 2v10z"></path>
                    </svg>
                </div>
            </div>
        </div>
    </div>

    {{-- ================= ATTENDANCE TABLE ================= --}}
    <div class="sms-panel">
        <div class="mb-5 flex items-center justify-between">
            <div>
                <h3 class="text-lg font-bold text-slate-950 dark:text-white">Attendance Log</h3>
                <p class="text-sm text-slate-500 dark:text-slate-400">Complete record of your daily attendance.</p>
            </div>
        </div>

        <div class="overflow-x-auto">
            <table class="sms-table min-w-full">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($attendances as $att)
                        <tr class="transition-colors duration-200 hover:bg-slate-50 dark:hover:bg-slate-800/50">
                            <td>
                                <div class="flex items-center gap-2.5">
                                    <span class="flex h-9 w-9 shrink-0 flex-col items-center justify-center rounded-lg border border-slate-200 bg-slate-50 text-slate-600 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <rect x="3" y="4" width="18" height="18" rx="2"></rect>
                                            <path d="M16 2v4"></path><path d="M8 2v4"></path><path d="M3 10h18"></path>
                                        </svg>
                                    </span>
                                    <span class="font-medium text-slate-700 dark:text-slate-200">{{ $att->date }}</span>
                                </div>
                            </td>
                            <td>
                                @if($att->status == 'present')
                                    <span class="sms-badge inline-flex items-center gap-1.5 bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200">
                                        <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                        Present
                                    </span>
                                @else
                                    <span class="sms-badge inline-flex items-center gap-1.5 bg-rose-50 text-rose-700 dark:bg-rose-950 dark:text-rose-200">
                                        <span class="h-1.5 w-1.5 rounded-full bg-rose-500"></span>
                                        Absent
                                    </span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="2">
                                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10 text-slate-300 dark:text-slate-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                        <rect x="3" y="4" width="18" height="18" rx="2"></rect>
                                        <path d="M16 2v4"></path><path d="M8 2v4"></path><path d="M3 10h18"></path>
                                    </svg>
                                    <div>
                                        <p class="text-sm font-semibold text-slate-700 dark:text-slate-200">No attendance records yet</p>
                                        <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">Your attendance history will appear here once records are added.</p>
                                    </div>
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
</div>
@endsection