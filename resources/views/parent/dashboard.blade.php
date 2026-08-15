@extends('layouts.app')
@section('page-title', 'Parent Dashboard')
@section('content')
@php
    $firstChild = $children->first();
    $present = $firstChild ? $firstChild->attendances->where('status', 'present')->count() : 0;
    $absent = $firstChild ? $firstChild->attendances->where('status', 'absent')->count() : 0;
    $attendancePercent = round(($present / max(1, $present + $absent)) * 100);
    $homeworkCount = $firstChild ? \App\Models\Homework::where('class', $firstChild->class)->count() : 0;
    $resultCount = $firstChild ? \App\Models\TestMark::where('student_id', $firstChild->id)->count() : 0;

    // UI-only helpers (no new queries, no logic changes)
    $attendanceStatus = $attendancePercent >= 90 ? 'Excellent' : ($attendancePercent >= 75 ? 'Good' : 'Needs Attention');
    $attendanceColor = $attendancePercent >= 90 ? 'emerald' : ($attendancePercent >= 75 ? 'cyan' : 'rose');
@endphp
<div class="space-y-6">

    {{-- ============ HEADER ============ --}}
    <section class="sms-panel">
        <div class="flex flex-col gap-5 md:flex-row md:items-center md:justify-between">
            <div class="flex items-start gap-4">
                <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M17 21v-2a4 4 0 0 0-4-4H7a4 4 0 0 0-4 4v2"/>
                        <circle cx="9" cy="7" r="4"/>
                        <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                        <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Family Portal</p>
                    <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">Linked Children</h2>
                    <p class="mt-1 max-w-xl text-sm text-slate-500 dark:text-slate-400">Your central control center for monitoring attendance, homework, fees, and results for your child.</p>
                </div>
            </div>
            <a href="/parent/link-student" class="sms-btn inline-flex items-center justify-center gap-2 whitespace-nowrap">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 5v14M5 12h14"/>
                </svg>
                Link Child
            </a>
        </div>
    </section>

    {{-- ============ ATTENTION ALERT (only real data) ============ --}}
    @if($firstChild && $attendancePercent < 75)
        <section class="rounded-xl border border-rose-200 bg-rose-50 p-4 dark:border-rose-900 dark:bg-rose-950/40">
            <div class="flex items-start gap-3">
                <div class="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-rose-100 text-rose-700 dark:bg-rose-900 dark:text-rose-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 9v4M12 17h.01"/>
                        <path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z"/>
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-bold text-rose-800 dark:text-rose-200">Attention Required</p>
                    <p class="mt-0.5 text-sm text-rose-700 dark:text-rose-300">Attendance for {{ $firstChild->name }} is below the recommended level ({{ $attendancePercent }}%).</p>
                </div>
            </div>
        </section>
    @endif

    {{-- ============ STATISTICS CARDS ============ --}}
    <section class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-4">
        <div class="sms-stat-card flex flex-col justify-between transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Children</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M17 21v-2a4 4 0 0 0-4-4H7a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                    </svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $children->count() }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $children->count() == 1 ? '1 linked student' : $children->count() . ' linked students' }}</p>
        </div>

        <div class="sms-stat-card flex flex-col justify-between transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Child Attendance</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="M22 4 12 14.01l-3-3"/>
                    </svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-emerald-600">{{ $attendancePercent }}%</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $present }} present &bull; {{ $absent }} absent</p>
        </div>

        <div class="sms-stat-card flex flex-col justify-between transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Homework Updates</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-amber-50 text-amber-600 dark:bg-amber-950 dark:text-amber-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/>
                    </svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $homeworkCount }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $homeworkCount > 0 ? 'Latest updates available' : 'No updates yet' }}</p>
        </div>

        <div class="sms-stat-card flex flex-col justify-between transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Latest Results</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 20V10M18 20V4M6 20v-4"/>
                    </svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $resultCount }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">{{ $resultCount > 0 ? 'Latest marks published' : 'No results yet' }}</p>
        </div>
    </section>

    {{-- ============ QUICK ACTIONS (existing routes only) ============ --}}
    <section class="sms-panel">
        <h3 class="text-lg font-bold text-slate-950 dark:text-white">Quick Actions</h3>
        <div class="mt-4 grid grid-cols-2 gap-3 sm:grid-cols-3 xl:grid-cols-5">
            <a href="/parent/link-student" class="flex flex-col items-center gap-2 rounded-lg border border-slate-200 p-3 text-center text-sm font-semibold text-slate-700 transition hover:border-cyan-300 hover:bg-cyan-50 dark:border-slate-800 dark:text-slate-200 dark:hover:border-cyan-800 dark:hover:bg-cyan-950/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-cyan-600 dark:text-cyan-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
                Link Child
            </a>
            @if($firstChild)
                <a href="/parent/student/{{ $firstChild->id }}/attendance" class="flex flex-col items-center gap-2 rounded-lg border border-slate-200 p-3 text-center text-sm font-semibold text-slate-700 transition hover:border-cyan-300 hover:bg-cyan-50 dark:border-slate-800 dark:text-slate-200 dark:hover:border-cyan-800 dark:hover:bg-cyan-950/40">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-emerald-600 dark:text-emerald-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    Attendance
                </a>
                <a href="/parent/student/{{ $firstChild->id }}/homework" class="flex flex-col items-center gap-2 rounded-lg border border-slate-200 p-3 text-center text-sm font-semibold text-slate-700 transition hover:border-cyan-300 hover:bg-cyan-50 dark:border-slate-800 dark:text-slate-200 dark:hover:border-cyan-800 dark:hover:bg-cyan-950/40">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-amber-600 dark:text-amber-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                    Homework
                </a>
            @endif
            <a href="/parent/results" class="flex flex-col items-center gap-2 rounded-lg border border-slate-200 p-3 text-center text-sm font-semibold text-slate-700 transition hover:border-cyan-300 hover:bg-cyan-50 dark:border-slate-800 dark:text-slate-200 dark:hover:border-cyan-800 dark:hover:bg-cyan-950/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-cyan-600 dark:text-cyan-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20V10M18 20V4M6 20v-4"/></svg>
                Results
            </a>
            <a href="/parent/monthly-planners" class="flex flex-col items-center gap-2 rounded-lg border border-slate-200 p-3 text-center text-sm font-semibold text-slate-700 transition hover:border-cyan-300 hover:bg-cyan-50 dark:border-slate-800 dark:text-slate-200 dark:hover:border-cyan-800 dark:hover:bg-cyan-950/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-slate-600 dark:text-slate-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292"/><path d="M12 6.042A8.966 8.966 0 0118 3.75c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292"/></svg>
                Planner
            </a>
        </div>
    </section>

    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Today's Planner Tasks</h3>
            <a href="/parent/monthly-planners" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">View planner</a>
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

    {{-- ============ CHILD INFORMATION + ATTENDANCE OVERVIEW ============ --}}
    <section class="grid grid-cols-1 gap-5 xl:grid-cols-[1fr_.9fr]">
        <div class="sms-panel">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Child Information</h3>
            <div class="mt-4 grid gap-4">
                @forelse($children as $child)
                    @php
                        $childPresent = $child->attendances->where('status', 'present')->count();
                        $childAbsent = $child->attendances->where('status', 'absent')->count();
                        $childPercent = round(($childPresent / max(1, $childPresent + $childAbsent)) * 100);
                        $childStatus = $childPercent >= 90 ? 'Excellent Attendance' : ($childPercent >= 75 ? 'Good Attendance' : 'Needs Attention');
                        $childColor = $childPercent >= 90 ? 'emerald' : ($childPercent >= 75 ? 'cyan' : 'rose');
                        $initials = collect(explode(' ', trim($child->name)))->map(fn($w) => mb_substr($w, 0, 1))->take(2)->implode('');
                    @endphp
                    <article class="rounded-lg border border-slate-200 p-4 transition hover:border-cyan-200 hover:shadow-glow dark:border-slate-800">
                        <div class="flex flex-col gap-4 md:flex-row md:items-start md:justify-between">
                            <div class="flex items-start gap-3">
                                <div class="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-cyan-50 text-sm font-bold text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                    {{ strtoupper($initials) }}
                                </div>
                                <div>
                                    <h4 class="text-lg font-bold text-slate-950 dark:text-white">{{ $child->name }}</h4>
                                    <p class="text-sm text-slate-500 dark:text-slate-400">Roll {{ $child->roll_number }} &bull; Class {{ $child->class }}</p>
                                </div>
                            </div>
                            <span class="sms-badge bg-{{ $childColor }}-50 text-{{ $childColor }}-700 dark:bg-{{ $childColor }}-950 dark:text-{{ $childColor }}-200 whitespace-nowrap">{{ $childPercent }}% attendance</span>
                        </div>

                        <div class="mt-4">
                            <div class="flex items-center justify-between text-xs text-slate-500 dark:text-slate-400">
                                <span>Attendance</span>
                                <span class="font-semibold text-{{ $childColor }}-600 dark:text-{{ $childColor }}-300">{{ $childStatus }}</span>
                            </div>
                            <div class="mt-1.5 h-2 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                                <div class="h-full rounded-full bg-{{ $childColor }}-500 transition-all duration-500" style="width: {{ min(100, max(0, $childPercent)) }}%"></div>
                            </div>
                        </div>

                        <div class="mt-4 flex flex-wrap gap-2">
                            <a href="/parent/student/{{ $child->id }}/attendance" class="sms-btn-secondary inline-flex items-center gap-1.5">
                                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                                Attendance
                            </a>
                            <a href="/parent/student/{{ $child->id }}/homework" class="sms-btn-secondary inline-flex items-center gap-1.5">
                                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                                Homework
                            </a>
                            <a href="/parent/results" class="sms-btn-secondary inline-flex items-center gap-1.5">
                                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20V10M18 20V4M6 20v-4"/></svg>
                                Results
                            </a>
                        </div>
                    </article>
                @empty
                    <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                        <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M17 21v-2a4 4 0 0 0-4-4H7a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                            </svg>
                        </div>
                        <div>
                            <p class="text-base font-bold text-slate-950 dark:text-white">No Child Linked Yet</p>
                            <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Connect your child's student profile to view attendance, homework, results, and other school updates.</p>
                        </div>
                        <a href="/parent/link-student" class="sms-btn mt-2 inline-flex items-center gap-2">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 5v14M5 12h14"/></svg>
                            Link Child
                        </a>
                    </div>
                @endforelse
            </div>
        </div>

        <div class="sms-panel">
            <div class="flex items-center justify-between">
                <div>
                    <h3 class="text-lg font-bold text-slate-950 dark:text-white">Attendance Overview</h3>
                    <p class="mt-0.5 text-sm text-slate-500 dark:text-slate-400">Present vs. absent days for {{ $firstChild->name ?? 'your child' }}</p>
                </div>
                <span class="sms-badge bg-{{ $attendanceColor }}-50 text-{{ $attendanceColor }}-700 dark:bg-{{ $attendanceColor }}-950 dark:text-{{ $attendanceColor }}-200">{{ $attendanceStatus }}</span>
            </div>

            <div class="mt-4 h-64 sm:h-72">
                <canvas id="parentAttendanceChart"></canvas>
            </div>

            <div class="mt-4 flex items-center justify-center gap-6 text-sm">
                <span class="flex items-center gap-2 text-slate-600 dark:text-slate-300">
                    <span class="h-2.5 w-2.5 rounded-full bg-cyan-500"></span> Present ({{ $present }})
                </span>
                <span class="flex items-center gap-2 text-slate-600 dark:text-slate-300">
                    <span class="h-2.5 w-2.5 rounded-full bg-slate-300 dark:bg-slate-600"></span> Absent ({{ $absent }})
                </span>
            </div>
        </div>
    </section>
</div>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        const chart = document.getElementById('parentAttendanceChart');
        if (!chart || !window.Chart) return;
        const isDark = document.documentElement.classList.contains('dark');
        new Chart(chart, {
            type: 'doughnut',
            data: {
                labels: ['Present', 'Absent'],
                datasets: [{
                    data: [@json($present), @json($absent)],
                    backgroundColor: ['#06b6d4', isDark ? '#475569' : '#e2e8f0'],
                    borderColor: isDark ? '#0f172a' : '#ffffff',
                    borderWidth: 3,
                    hoverOffset: 6,
                }],
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '68%',
                plugins: { legend: { display: false } },
            },
        });
    });
</script>
@endsection
