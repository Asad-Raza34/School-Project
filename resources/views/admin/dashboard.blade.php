@extends('layouts.app')

@section('page-title', 'Admin Dashboard')

@section('content')
@php
    $attendanceTotal = max(1, $todayPresent + $todayAbsent);
    $presentRate = round(($todayPresent / $attendanceTotal) * 100);
@endphp

<div class="space-y-6">
    <section class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Total Students</p>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $totalStudents }}</p>
            <p class="mt-2 text-xs text-cyan-700 dark:text-cyan-300">Active enrollment</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Today Present</p>
            <p class="mt-3 text-3xl font-extrabold text-emerald-600">{{ $todayPresent }}</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">{{ $presentRate }}% of marked attendance</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Today Absent</p>
            <p class="mt-3 text-3xl font-extrabold text-rose-600">{{ $todayAbsent }}</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">Needs follow-up</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Overall Attendance</p>
            <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $overallPercentage }}%</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">Across recorded history</p>
        </div>
    </section>

    <section class="grid grid-cols-1 gap-4 md:grid-cols-3">
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Master Timetable</p>
            <p class="mt-3 text-3xl font-extrabold text-slate-950 dark:text-white">{{ $masterTimetableCount }}</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">Scheduled periods</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Substitutes Today</p>
            <p class="mt-3 text-3xl font-extrabold text-cyan-700 dark:text-cyan-300">{{ $substituteCount }}</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">Assigned replacements</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm font-semibold text-slate-500 dark:text-slate-400">Timetable Conflicts</p>
            <p class="mt-3 text-3xl font-extrabold text-rose-600">{{ $timetableConflictCount }}</p>
            <p class="mt-2 text-xs text-slate-500 dark:text-slate-400">Need admin review</p>
        </div>
    </section>

    <section class="grid grid-cols-1 gap-5 xl:grid-cols-[1.4fr_.8fr]">
        <div class="sms-panel">
            <div class="mb-4 flex items-center justify-between">
                <div>
                    <h2 class="text-lg font-bold text-slate-950 dark:text-white">Attendance Snapshot</h2>
                    <p class="text-sm text-slate-500 dark:text-slate-400">Today by status</p>
                </div>
                <a href="/attendance" class="sms-btn-secondary">Manage</a>
            </div>
            <div class="h-72">
                <canvas id="adminAttendanceChart"></canvas>
            </div>
        </div>

        <div class="sms-panel">
            <h2 class="text-lg font-bold text-slate-950 dark:text-white">Quick Actions</h2>
            <div class="mt-4 grid gap-3">
                <a href="/add-student" class="sms-btn-secondary justify-between">Add Student <span>+</span></a>
                <a href="/add-homework" class="sms-btn-secondary justify-between">Assign Homework <span>+</span></a>
                <a href="/add-test-mark" class="sms-btn-secondary justify-between">Publish Result <span>+</span></a>
                <a href="/teachers" class="sms-btn-secondary justify-between">Manage Teachers <span>+</span></a>
                <a href="/admin/timetable" class="sms-btn-secondary justify-between">Master Timetable <span>+</span></a>
                <a href="/admin/timetable/substitute" class="sms-btn-secondary justify-between">Assign Substitute <span>+</span></a>
            </div>
        </div>
    </section>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        const chart = document.getElementById('adminAttendanceChart');
        if (!chart || !window.Chart) return;

        new Chart(chart, {
            type: 'bar',
            data: {
                labels: ['Present', 'Absent'],
                datasets: [{
                    label: 'Students',
                    data: [@json($todayPresent), @json($todayAbsent)],
                    backgroundColor: ['#10b981', '#f43f5e'],
                    borderRadius: 8,
                }],
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: { legend: { display: false } },
                scales: { y: { beginAtZero: true, ticks: { precision: 0 } } },
            },
        });
    });
</script>
@endsection
