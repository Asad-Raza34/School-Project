@extends('layouts.app')
@section('page-title', 'Student Dashboard')
@section('content')
@php
    $student = \App\Models\Student::where('user_id', auth()->id())->first();
    $results = $student ? \App\Models\TestMark::where('student_id', $student->id)->latest()->limit(5)->get() : collect();
    $present = $attendances->where('status', 'present')->count();
    $absent = $attendances->where('status', 'absent')->count();
    $totalAttendance = max(1, $present + $absent);
    $attendancePercent = round(($present / $totalAttendance) * 100);
@endphp

<div class="space-y-6">

    {{-- ================= HERO / WELCOME SECTION ================= --}}
    <section class="sms-panel relative overflow-hidden">
        <div class="pointer-events-none absolute -right-10 -top-10 h-40 w-40 rounded-full bg-cyan-500/10 blur-2xl"></div>
        <div class="pointer-events-none absolute -bottom-12 left-1/3 h-32 w-32 rounded-full bg-emerald-500/10 blur-2xl"></div>

        <div class="relative flex flex-col gap-5 sm:flex-row sm:items-center sm:justify-between">
            <div class="flex items-start gap-4">
                <div class="hidden shrink-0 items-center justify-center rounded-2xl bg-cyan-50 p-3 text-cyan-700 dark:bg-cyan-900/30 dark:text-cyan-300 sm:flex">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 10L12 4 2 10l10 6 10-6z"></path>
                        <path d="M6 12v5c0 1.66 2.69 3 6 3s6-1.34 6-3v-5"></path>
                    </svg>
                </div>
                <div>
                    <p class="inline-flex items-center gap-1.5 text-xs font-bold uppercase tracking-widest text-cyan-700 dark:text-cyan-300">
                        <span class="h-1.5 w-1.5 rounded-full bg-cyan-500"></span>
                        Student Portal
                    </p>
                    <h2 class="mt-2 text-2xl font-extrabold text-slate-950 dark:text-white sm:text-3xl">
                        Welcome back, {{ auth()->user()->name }} 👋
                    </h2>
                    <p class="mt-1.5 max-w-xl text-sm text-slate-500 dark:text-slate-400">
                        Here's a quick overview of your homework, attendance, and results — all in one place.
                    </p>
                </div>
            </div>

            <div class="flex shrink-0 flex-wrap gap-2 sm:flex-col sm:items-end">
                <a href="/student/results" class="sms-btn inline-flex items-center gap-2 whitespace-nowrap transition-all duration-300 hover:-translate-y-0.5">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 17H5a2 2 0 01-2-2V5a2 2 0 012-2h14a2 2 0 012 2v10a2 2 0 01-2 2h-4"></path>
                        <path d="M9 21h6"></path><path d="M12 17v4"></path>
                    </svg>
                    View Results
                </a>
                <a href="/student/homework" class="inline-flex items-center gap-2 whitespace-nowrap rounded-lg border border-slate-200 px-3.5 py-2 text-sm font-semibold text-slate-600 transition-all duration-300 hover:-translate-y-0.5 hover:border-cyan-300 hover:text-cyan-700 dark:border-slate-700 dark:text-slate-300 dark:hover:border-cyan-700 dark:hover:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"></path>
                        <path d="M14 2v6h6"></path><path d="M9 15l2 2 4-4"></path>
                    </svg>
                    View Homework
                </a>
            </div>
        </div>
    </section>

    {{-- ================= STAT CARDS ================= --}}
    <section class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-3">

        {{-- Homework Count --}}
        <div class="sms-stat-card group relative overflow-hidden transition-all duration-300 hover:-translate-y-1 hover:shadow-lg">
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Homework Count</p>
                    <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $homeworks->count() }}</p>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">Assignments tracked</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 transition-transform duration-300 group-hover:scale-105 dark:bg-cyan-900/30 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"></path>
                        <path d="M14 2v6h6"></path><path d="M9 13h6"></path><path d="M9 17h6"></path>
                    </svg>
                </div>
            </div>
        </div>

        {{-- Attendance Percentage --}}
        <div class="sms-stat-card group relative overflow-hidden transition-all duration-300 hover:-translate-y-1 hover:shadow-lg">
            <div class="flex items-start justify-between">
                <div class="w-full">
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Attendance Percentage</p>
                    <p class="mt-3 text-3xl font-extrabold text-emerald-600 dark:text-emerald-400">{{ $attendancePercent }}%</p>
                    <div class="mt-3 h-1.5 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                        <div class="h-full rounded-full bg-emerald-500 transition-all duration-500" style="width: {{ $attendancePercent }}%"></div>
                    </div>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">{{ $present }} present · {{ $absent }} absent</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-emerald-50 text-emerald-600 transition-transform duration-300 group-hover:scale-105 dark:bg-emerald-900/30 dark:text-emerald-400">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 11-5.93-9.14"></path>
                        <path d="M22 4L12 14.01l-3-3"></path>
                    </svg>
                </div>
            </div>
        </div>

        {{-- Latest Results --}}
        <div class="sms-stat-card group relative overflow-hidden transition-all duration-300 hover:-translate-y-1 hover:shadow-lg sm:col-span-2 md:col-span-1">
            <div class="flex items-start justify-between">
                <div>
                    <p class="text-sm font-medium text-slate-500 dark:text-slate-400">Latest Results</p>
                    <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $results->count() }}</p>
                    <p class="mt-1 text-xs text-slate-400 dark:text-slate-500">Recent test records</p>
                </div>
                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 transition-transform duration-300 group-hover:scale-105 dark:bg-cyan-900/30 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 17H5a2 2 0 01-2-2V5a2 2 0 012-2h14a2 2 0 012 2v10a2 2 0 01-2 2h-4"></path>
                        <path d="M9 21h6"></path><path d="M12 17v4"></path><path d="M8 11l2 2 4-4"></path>
                    </svg>
                </div>
            </div>
        </div>
    </section>

    {{-- ================= QUICK ACTIONS ================= --}}
    <section class="sms-panel">
        <h3 class="text-lg font-bold text-slate-950 dark:text-white">Quick Actions</h3>
        <div class="mt-4 grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4">
            <a href="/student/homework" class="group flex items-center gap-3 rounded-xl border border-slate-100 p-3.5 transition-all duration-300 hover:-translate-y-1 hover:border-cyan-200 hover:shadow-md dark:border-slate-800 dark:hover:border-cyan-800">
                <span class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 transition-colors duration-300 dark:bg-cyan-900/30 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"></path>
                        <path d="M14 2v6h6"></path><path d="M9 13h6"></path><path d="M9 17h6"></path>
                    </svg>
                </span>
                <span>
                    <span class="block text-sm font-semibold text-slate-950 dark:text-white">View Homework</span>
                    <span class="block text-xs text-slate-500 dark:text-slate-400">See all assignments</span>
                </span>
            </a>

            <a href="#attendance-section" class="group flex items-center gap-3 rounded-xl border border-slate-100 p-3.5 transition-all duration-300 hover:-translate-y-1 hover:border-emerald-200 hover:shadow-md dark:border-slate-800 dark:hover:border-emerald-800">
                <span class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 transition-colors duration-300 dark:bg-emerald-900/30 dark:text-emerald-400">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="4" width="18" height="18" rx="2"></rect>
                        <path d="M16 2v4"></path><path d="M8 2v4"></path><path d="M3 10h18"></path>
                    </svg>
                </span>
                <span>
                    <span class="block text-sm font-semibold text-slate-950 dark:text-white">View Attendance</span>
                    <span class="block text-xs text-slate-500 dark:text-slate-400">Check your record</span>
                </span>
            </a>

            <a href="/student/results" class="group flex items-center gap-3 rounded-xl border border-slate-100 p-3.5 transition-all duration-300 hover:-translate-y-1 hover:border-cyan-200 hover:shadow-md dark:border-slate-800 dark:hover:border-cyan-800">
                <span class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 transition-colors duration-300 dark:bg-cyan-900/30 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 17H5a2 2 0 01-2-2V5a2 2 0 012-2h14a2 2 0 012 2v10a2 2 0 01-2 2h-4"></path>
                        <path d="M9 21h6"></path><path d="M12 17v4"></path><path d="M8 11l2 2 4-4"></path>
                    </svg>
                </span>
                <span>
                    <span class="block text-sm font-semibold text-slate-950 dark:text-white">View Results</span>
                    <span class="block text-xs text-slate-500 dark:text-slate-400">Track your marks</span>
                </span>
            </a>

            <a href="/student/monthly-planners" class="group flex items-center gap-3 rounded-xl border border-slate-100 p-3.5 transition-all duration-300 hover:-translate-y-1 hover:border-cyan-200 hover:shadow-md dark:border-slate-800 dark:hover:border-cyan-800">
                <span class="flex h-10 w-10 shrink-0 items-center justify-center rounded-lg bg-slate-100 text-slate-700 transition-colors duration-300 dark:bg-slate-800 dark:text-slate-200">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292"></path>
                        <path d="M12 6.042A8.966 8.966 0 0118 3.75c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292"></path>
                    </svg>
                </span>
                <span>
                    <span class="block text-sm font-semibold text-slate-950 dark:text-white">Monthly Planner</span>
                    <span class="block text-xs text-slate-500 dark:text-slate-400">See lesson plans</span>
                </span>
            </a>
        </div>
    </section>

    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Today's Planner Task</h3>
            <a href="/student/monthly-planners" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">View planner</a>
        </div>
        <div class="grid grid-cols-1 gap-3 md:grid-cols-2">
            @forelse($todayPlannerTasks as $task)
                <div class="rounded-lg border border-cyan-100 bg-cyan-50 p-4 dark:border-cyan-900 dark:bg-cyan-950">
                    <p class="text-sm font-bold text-cyan-900 dark:text-cyan-100">{{ $task->planner?->subject?->name }}: {{ $task->topic }}</p>
                    <p class="mt-1 text-sm text-cyan-800 dark:text-cyan-200">{{ $task->homework ?: $task->learning_objective }}</p>
                </div>
            @empty
                <div class="sms-empty md:col-span-2">No planner task assigned for today.</div>
            @endforelse
        </div>
    </section>

    {{-- ================= ATTENDANCE + HOMEWORK ================= --}}
    <section class="grid grid-cols-1 gap-5 xl:grid-cols-[1fr_1fr]">

        {{-- Attendance --}}
        <div id="attendance-section" class="sms-panel">
            <div class="mb-4 flex items-center justify-between">
                <h3 class="text-lg font-bold text-slate-950 dark:text-white">Attendance Trend</h3>
                <span class="rounded-full bg-emerald-50 px-3 py-1 text-xs font-bold text-emerald-700 dark:bg-emerald-900/30 dark:text-emerald-400">
                    {{ $attendancePercent }}% overall
                </span>
            </div>

            <div class="relative mx-auto h-64 max-w-xs sm:h-72">
                <canvas id="studentAttendanceChart"></canvas>
            </div>

            <div class="mt-5 grid grid-cols-2 gap-3">
                <div class="flex items-center gap-2.5 rounded-lg border border-slate-100 p-3 dark:border-slate-800">
                    <span class="h-2.5 w-2.5 shrink-0 rounded-full bg-emerald-500"></span>
                    <div>
                        <p class="text-xs text-slate-500 dark:text-slate-400">Present</p>
                        <p class="text-sm font-bold text-slate-950 dark:text-white">{{ $present }}</p>
                    </div>
                </div>
                <div class="flex items-center gap-2.5 rounded-lg border border-slate-100 p-3 dark:border-slate-800">
                    <span class="h-2.5 w-2.5 shrink-0 rounded-full bg-rose-500"></span>
                    <div>
                        <p class="text-xs text-slate-500 dark:text-slate-400">Absent</p>
                        <p class="text-sm font-bold text-slate-950 dark:text-white">{{ $absent }}</p>
                    </div>
                </div>
            </div>
        </div>

        {{-- Latest Homework --}}
        <div class="sms-panel">
            <div class="mb-4 flex items-center justify-between">
                <h3 class="text-lg font-bold text-slate-950 dark:text-white">Latest Homework</h3>
                <a href="/student/homework" class="text-sm font-semibold text-cyan-700 transition-colors duration-300 hover:text-cyan-800 dark:text-cyan-300 dark:hover:text-cyan-200">View all</a>
            </div>
            <div class="space-y-3">
                @forelse($homeworks->take(5) as $homework)
                    <div class="group rounded-lg border border-slate-100 p-3.5 transition-all duration-300 hover:-translate-y-0.5 hover:border-cyan-200 hover:shadow-sm dark:border-slate-800 dark:hover:border-cyan-800">
                        <div class="flex items-start justify-between gap-3">
                            <span class="inline-flex items-center rounded-full bg-cyan-50 px-2.5 py-0.5 text-xs font-bold text-cyan-700 dark:bg-cyan-900/30 dark:text-cyan-300">
                                {{ $homework->subject }}
                            </span>
                            <span class="shrink-0 whitespace-nowrap text-xs font-semibold text-slate-400 dark:text-slate-500">{{ $homework->date }}</span>
                        </div>
                        <p class="mt-2 text-sm leading-relaxed text-slate-600 dark:text-slate-400">{{ $homework->description }}</p>
                    </div>
                @empty
                    <div class="sms-empty flex flex-col items-center gap-2 py-6 text-center">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8 text-slate-300 dark:text-slate-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"></path>
                            <path d="M14 2v6h6"></path>
                        </svg>
                        <span>No homework assigned yet.</span>
                    </div>
                @endforelse
            </div>
        </div>
    </section>

    {{-- ================= LATEST RESULTS ================= --}}
    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Latest Results</h3>
            <a href="/student/results" class="text-sm font-semibold text-cyan-700 transition-colors duration-300 hover:text-cyan-800 dark:text-cyan-300 dark:hover:text-cyan-200">View marks</a>
        </div>
        <div class="overflow-x-auto">
            <table class="sms-table min-w-full">
                <thead>
                    <tr>
                        <th>Subject</th>
                        <th>Marks</th>
                        <th>Total</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($results as $result)
                        <tr class="transition-colors duration-200 hover:bg-slate-50 dark:hover:bg-slate-800/50">
                            <td class="font-medium">{{ $result->subject }}</td>
                            <td class="font-semibold text-cyan-700 dark:text-cyan-300">{{ $result->marks }}</td>
                            <td>{{ $result->total_marks }}</td>
                            <td class="text-slate-500 dark:text-slate-400">{{ $result->date }}</td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4">
                                <div class="sms-empty flex flex-col items-center gap-2 py-6 text-center">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-8 w-8 text-slate-300 dark:text-slate-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M9 17H5a2 2 0 01-2-2V5a2 2 0 012-2h14a2 2 0 012 2v10a2 2 0 01-2 2h-4"></path>
                                        <path d="M9 21h6"></path><path d="M12 17v4"></path>
                                    </svg>
                                    <span>No results available.</span>
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </section>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const chart = document.getElementById('studentAttendanceChart');
        if (!chart || !window.Chart) return;
        new Chart(chart, {
            type: 'doughnut',
            data: {
                labels: ['Present', 'Absent'],
                datasets: [{ data: [@json($present), @json($absent)], backgroundColor: ['#10b981', '#f43f5e'] }],
            },
            options: { responsive: true, maintainAspectRatio: false },
        });
    });
</script>
@endsection
