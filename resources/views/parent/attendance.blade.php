@extends('layouts.app')
@section('page-title', 'Student Attendance')
@section('content')
@php
    // UI-only calculations — derived entirely from the existing $attendances collection.
    // No controller/query changes.
    $totalAttendance = $attendances->count();
    $presentCount = $attendances->where('status', 'present')->count();
    $absentCount = $attendances->where('status', 'absent')->count();
    $attendanceRate = $totalAttendance > 0 ? round(($presentCount / $totalAttendance) * 100, 1) : 0;
    $rateColor = $attendanceRate >= 90 ? 'emerald' : ($attendanceRate >= 75 ? 'cyan' : 'rose');
@endphp
<div class="space-y-6">

    {{-- ============ HEADER ============ --}}
    <div class="sms-panel">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
            <div class="flex items-center gap-4">
                <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="4" width="18" height="18" rx="2"/>
                        <path d="M16 2v4M8 2v4M3 10h18"/>
                        <path d="m9 16 2 2 4-4"/>
                    </svg>
                </div>
                <div>
                    <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Attendance Record</p>
                    <h1 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">
                        {{ $student->name }}
                    </h1>
                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        A complete history of daily attendance for this student.
                    </p>
                </div>
            </div>

            {{-- Quick navigation — only rendered where the route is already established elsewhere in the app --}}
            <div class="flex flex-wrap items-center gap-2">
                <button type="button" onclick="history.back()" class="sms-btn-secondary inline-flex items-center gap-1.5">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m15 18-6-6 6-6"/></svg>
                    Back
                </button>
                @isset($student->id)
                    <a href="/parent/student/{{ $student->id }}/homework" class="sms-btn-secondary inline-flex items-center gap-1.5">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2Z"/></svg>
                        Homework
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
    <div class="grid grid-cols-1 gap-4 sm:grid-cols-2 md:grid-cols-4">
        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Total Records</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $totalAttendance }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Attendance entries logged</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Present Days</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-emerald-50 text-emerald-600 dark:bg-emerald-950 dark:text-emerald-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><path d="M22 4 12 14.01l-3-3"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-emerald-600">{{ $presentCount }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Days marked present</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Absent Days</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-rose-50 text-rose-600 dark:bg-rose-950 dark:text-rose-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><path d="m15 9-6 6M9 9l6 6"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-rose-600">{{ $absentCount }}</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Days marked absent</p>
        </div>

        <div class="sms-stat-card transition hover:-translate-y-0.5 hover:shadow-glow">
            <div class="flex items-center justify-between">
                <p class="text-sm text-slate-500 dark:text-slate-400">Attendance Rate</p>
                <span class="flex h-9 w-9 items-center justify-center rounded-lg bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-4.5 w-4.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 3v18h18"/><path d="m19 9-5 5-4-4-3 3"/></svg>
                </span>
            </div>
            <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $attendanceRate }}%</p>
            <p class="mt-1 text-xs text-slate-500 dark:text-slate-400">Overall attendance</p>
        </div>
    </div>

    {{-- ============ ATTENDANCE PROGRESS ============ --}}
    <div class="sms-panel">
        <div class="flex items-center justify-between">
            <div>
                <h3 class="text-base font-bold text-slate-950 dark:text-white">Attendance Rate</h3>
                <p class="text-sm text-slate-500 dark:text-slate-400">Based on {{ $totalAttendance }} recorded {{ Str::plural('day', $totalAttendance) }}</p>
            </div>
            <span class="text-2xl font-extrabold text-{{ $rateColor }}-600 dark:text-{{ $rateColor }}-300">{{ $attendanceRate }}%</span>
        </div>
        <div class="mt-3 h-2.5 w-full overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
            <div class="h-full rounded-full bg-{{ $rateColor }}-500 transition-all duration-500" style="width: {{ min(100, max(0, $attendanceRate)) }}%"></div>
        </div>
    </div>

    {{-- ============ ATTENDANCE TABLE (search + filter, forelse preserved) ============ --}}
    <div class="sms-panel"
         x-data="{
            search: '',
            status: 'all',
            visibleCount: {{ $totalAttendance }},
            applyFilter() {
                const term = this.search.trim().toLowerCase();
                const test = (el) => {
                    const matchesStatus = this.status === 'all' || el.dataset.status === this.status;
                    const matchesSearch = term === '' || el.dataset.date.toLowerCase().includes(term);
                    return matchesStatus && matchesSearch;
                };

                const rows = this.$refs.tbody ? this.$refs.tbody.querySelectorAll('tr[data-row]') : [];
                let count = 0;
                rows.forEach(row => {
                    const visible = test(row);
                    row.style.display = visible ? '' : 'none';
                    if (visible) count++;
                });

                const mobileRows = this.$refs.mobileList ? this.$refs.mobileList.querySelectorAll('[data-row-mobile]') : [];
                mobileRows.forEach(row => {
                    row.style.display = test(row) ? '' : 'none';
                });

                this.visibleCount = count;
            }
         }"
         x-init="applyFilter()">

        <div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Attendance History</h3>

            <div class="flex flex-col gap-2 sm:flex-row sm:items-center">
                {{-- Search --}}
                <div class="relative">
                    <svg xmlns="http://www.w3.org/2000/svg" class="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
                    <input
                        type="text"
                        x-model="search"
                        @input="applyFilter()"
                        placeholder="Search by date..."
                        class="w-full rounded-lg border border-slate-200 bg-white py-2 pl-9 pr-3 text-sm text-slate-700 placeholder:text-slate-400 focus:border-cyan-400 focus:outline-none focus:ring-1 focus:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200 sm:w-56"
                    >
                </div>

                {{-- Status filter --}}
                <div class="flex items-center gap-1 rounded-lg border border-slate-200 p-1 dark:border-slate-700">
                    <button type="button" @click="status='all'; applyFilter()"
                        class="rounded-md px-3 py-1.5 text-xs font-semibold transition"
                        :class="status === 'all' ? 'bg-cyan-600 text-white' : 'text-slate-500 hover:bg-slate-100 dark:text-slate-400 dark:hover:bg-slate-800'">
                        All
                    </button>
                    <button type="button" @click="status='present'; applyFilter()"
                        class="rounded-md px-3 py-1.5 text-xs font-semibold transition"
                        :class="status === 'present' ? 'bg-emerald-600 text-white' : 'text-slate-500 hover:bg-slate-100 dark:text-slate-400 dark:hover:bg-slate-800'">
                        Present
                    </button>
                    <button type="button" @click="status='absent'; applyFilter()"
                        class="rounded-md px-3 py-1.5 text-xs font-semibold transition"
                        :class="status === 'absent' ? 'bg-rose-600 text-white' : 'text-slate-500 hover:bg-slate-100 dark:text-slate-400 dark:hover:bg-slate-800'">
                        Absent
                    </button>
                </div>
            </div>
        </div>

        {{-- Desktop / tablet table --}}
        <div class="mt-4 hidden overflow-x-auto sm:block">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody x-ref="tbody">
                    @forelse($attendances as $att)
                        @php
                            try {
                                $displayDate = \Carbon\Carbon::parse($att->date)->format('d M Y');
                            } catch (\Throwable $e) {
                                $displayDate = $att->date;
                            }
                        @endphp
                        <tr data-row data-status="{{ $att->status }}" data-date="{{ $att->date }}" class="transition hover:bg-slate-50 dark:hover:bg-slate-800/60">
                            <td class="font-medium text-slate-700 dark:text-slate-200">
                                {{ $displayDate }}
                            </td>
                            <td>
                                @if($att->status == 'present')
                                    <span class="sms-badge inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                                        Present
                                    </span>
                                @else
                                    <span class="sms-badge inline-flex items-center gap-1 bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M18 6 6 18M6 6l12 12"/></svg>
                                        Absent
                                    </span>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="2">
                                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                                    <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                                    </div>
                                    <div>
                                        <p class="text-base font-bold text-slate-950 dark:text-white">No attendance records yet</p>
                                        <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Attendance records for this student will appear here when available.</p>
                                    </div>
                                </div>
                            </td>
                        </tr>
                    @endforelse

                    @if($totalAttendance > 0)
                        <tr x-show="visibleCount === 0" style="display:none">
                            <td colspan="2">
                                <div class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                                    No attendance records match your search or filter.
                                </div>
                            </td>
                        </tr>
                    @endif
                </tbody>
            </table>
        </div>

        {{-- Mobile card layout (same data, no duplicated query/loop logic — mirrors the table via CSS breakpoints) --}}
        <div class="mt-4 space-y-2 sm:hidden" x-ref="mobileList">
            @forelse($attendances as $att)
                @php
                    try {
                        $displayDateMobile = \Carbon\Carbon::parse($att->date)->format('d M Y');
                    } catch (\Throwable $e) {
                        $displayDateMobile = $att->date;
                    }
                @endphp
                <div data-row-mobile data-status="{{ $att->status }}" data-date="{{ $att->date }}"
                     class="flex items-center justify-between rounded-lg border border-slate-200 p-3 dark:border-slate-800">
                    <div class="flex items-center gap-2">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                        <span class="text-sm font-medium text-slate-700 dark:text-slate-200">{{ $displayDateMobile }}</span>
                    </div>
                    @if($att->status == 'present')
                        <span class="sms-badge inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                            Present
                        </span>
                    @else
                        <span class="sms-badge inline-flex items-center gap-1 bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                            <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M18 6 6 18M6 6l12 12"/></svg>
                            Absent
                        </span>
                    @endif
                </div>
            @empty
                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                    <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                    </div>
                    <div>
                        <p class="text-base font-bold text-slate-950 dark:text-white">No attendance records yet</p>
                        <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Attendance records for this student will appear here when available.</p>
                    </div>
                </div>
            @endforelse

            @if($totalAttendance > 0)
                <div x-show="visibleCount === 0" style="display:none" class="sms-empty py-8 text-center text-sm text-slate-500 dark:text-slate-400">
                    No attendance records match your search or filter.
                </div>
            @endif
        </div>
    </div>
</div>
@endsection