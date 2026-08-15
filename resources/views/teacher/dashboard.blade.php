@extends('layouts.app')

@section('page-title', 'Teacher Dashboard')

@section('content')
<div class="space-y-6">
    <section class="sms-panel overflow-hidden">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Welcome back</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">{{ $teacher->name }}</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Manage classes, homework, attendance, and marks from one workspace.</p>
            </div>
            <div class="flex flex-wrap gap-2">
                <a href="/teacher/monthly-planners/create" class="sms-btn-secondary">Create Planner</a>
                <a href="/teacher/homework" class="sms-btn">Assign Homework</a>
            </div>
        </div>
    </section>

    @if(!$teacherProfile)
        <div class="rounded-lg border border-amber-200 bg-amber-50 p-4 text-sm font-medium text-amber-800 dark:border-amber-900/60 dark:bg-amber-950/50 dark:text-amber-200">
            No teacher profile is linked to this account yet.
        </div>
    @endif

    <section class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-5">
        <div class="sms-stat-card"><p class="text-sm text-slate-500 dark:text-slate-400">Assigned Classes</p><p class="mt-3 text-3xl font-extrabold">{{ $classNames->count() }}</p></div>
        <div class="sms-stat-card"><p class="text-sm text-slate-500 dark:text-slate-400">Assigned Subjects</p><p class="mt-3 text-3xl font-extrabold">{{ $subjectNames->count() }}</p></div>
        <div class="sms-stat-card"><p class="text-sm text-slate-500 dark:text-slate-400">Students Count</p><p class="mt-3 text-3xl font-extrabold">{{ $students->count() }}</p></div>
        <div class="sms-stat-card"><p class="text-sm text-slate-500 dark:text-slate-400">Assigned Homework</p><p class="mt-3 text-3xl font-extrabold">{{ $recentHomework->count() }}</p></div>
        <div class="sms-stat-card">
            <p class="text-sm text-slate-500 dark:text-slate-400">Planner Progress</p>
            <p class="mt-3 text-3xl font-extrabold">{{ $plannerProgress }}%</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $pendingPlannerCount }} pending</p>
        </div>
    </section>

    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Current Month Planner</h3>
            <a href="/teacher/monthly-planners" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">View all</a>
        </div>
        <div class="grid grid-cols-1 gap-3 md:grid-cols-2 xl:grid-cols-3">
            @forelse($currentMonthPlanners as $planner)
                <a href="/teacher/monthly-planners/{{ $planner->id }}/edit" class="rounded-lg border border-slate-200 p-4 transition hover:border-cyan-300 hover:shadow-glow dark:border-slate-800">
                    <div class="flex items-start justify-between gap-3">
                        <div>
                            <p class="text-sm font-bold text-slate-950 dark:text-white">{{ $planner->subject?->name }}</p>
                            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $planner->schoolClass?->name }}{{ $planner->schoolClass?->section ? ' - '.$planner->schoolClass->section : '' }}</p>
                        </div>
                        <span class="sms-badge {{ $planner->status === 'submitted' ? 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200' : 'bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-200' }}">{{ ucfirst($planner->status) }}</span>
                    </div>
                    <div class="mt-4 h-2 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                        <div class="h-full rounded-full bg-cyan-500" style="width: {{ $planner->completion_percent }}%"></div>
                    </div>
                    <p class="mt-2 text-xs font-semibold text-slate-500 dark:text-slate-400">{{ $planner->completion_percent }}% complete</p>
                </a>
            @empty
                <div class="sms-empty md:col-span-2 xl:col-span-3">No planner created for the current month.</div>
            @endforelse
        </div>
    </section>

    <section class="grid grid-cols-1 gap-5 xl:grid-cols-[1fr_1fr]">
        <div class="sms-panel">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Teaching Load</h3>
            <div class="mt-4 h-72"><canvas id="teacherLoadChart"></canvas></div>
        </div>

        <div class="sms-panel">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Assigned Scope</h3>
            <div class="mt-4 grid gap-4 sm:grid-cols-2">
                <div>
                    <p class="mb-2 text-sm font-semibold text-slate-500 dark:text-slate-400">Classes</p>
                    <div class="flex flex-wrap gap-2">
                        @forelse($classNames as $className)
                            <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $className }}</span>
                        @empty
                            <span class="text-sm text-slate-500">No class assigned.</span>
                        @endforelse
                    </div>
                </div>
                <div>
                    <p class="mb-2 text-sm font-semibold text-slate-500 dark:text-slate-400">Subjects</p>
                    <div class="flex flex-wrap gap-2">
                        @forelse($subjectNames as $subjectName)
                            <span class="sms-badge bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200">{{ $subjectName }}</span>
                        @empty
                            <span class="text-sm text-slate-500">No subject assigned.</span>
                        @endforelse
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="grid grid-cols-1 gap-5 xl:grid-cols-3">
        <div class="sms-panel">
            <div class="mb-3 flex items-center justify-between"><h3 class="font-bold">Recent Attendance</h3><a href="/teacher/attendance" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">Manage</a></div>
            <div class="space-y-2">
                @forelse($recentAttendance as $attendance)
                    <div class="rounded-lg border border-slate-100 p-3 text-sm dark:border-slate-800">
                        <p class="font-semibold">{{ $attendance->student?->name }}</p>
                        <p class="text-slate-500 dark:text-slate-400">{{ ucfirst($attendance->status) }} on {{ $attendance->date }}</p>
                    </div>
                @empty
                    <div class="sms-empty">No attendance records yet.</div>
                @endforelse
            </div>
        </div>

        <div class="sms-panel">
            <div class="mb-3 flex items-center justify-between"><h3 class="font-bold">Homework</h3><a href="/teacher/homework" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">Upload</a></div>
            <div class="space-y-2">
                @forelse($recentHomework as $homework)
                    <div class="rounded-lg border border-slate-100 p-3 text-sm dark:border-slate-800">
                        <p class="font-semibold">{{ $homework->class }} - {{ $homework->subject }}</p>
                        <p class="text-slate-500 dark:text-slate-400">{{ $homework->date }}</p>
                    </div>
                @empty
                    <div class="sms-empty">No homework uploaded yet.</div>
                @endforelse
            </div>
        </div>

        <div class="sms-panel">
            <div class="mb-3 flex items-center justify-between"><h3 class="font-bold">Published Results</h3><a href="/teacher/marks" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">Upload</a></div>
            <div class="space-y-2">
                @forelse($recentResults as $result)
                    <div class="rounded-lg border border-slate-100 p-3 text-sm dark:border-slate-800">
                        <p class="font-semibold">{{ $result->student?->name }} - {{ $result->subject }}</p>
                        <p class="text-slate-500 dark:text-slate-400">{{ $result->marks }}/{{ $result->total_marks }}</p>
                    </div>
                @empty
                    <div class="sms-empty">No marks uploaded yet.</div>
                @endforelse
            </div>
        </div>
    </section>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const chart = document.getElementById('teacherLoadChart');
        if (!chart || !window.Chart) return;

        new Chart(chart, {
            type: 'pie',
            data: {
                labels: ['Classes', 'Subjects', 'Students', 'Results'],
                datasets: [{
                    data: [@json($classNames->count()), @json($subjectNames->count()), @json($students->count()), @json($recentResults->count())],
                    backgroundColor: ['#06b6d4', '#10b981', '#6366f1', '#f59e0b'],
                }],
            },
            options: { responsive: true, maintainAspectRatio: false },
        });
    });
</script>
@endsection
