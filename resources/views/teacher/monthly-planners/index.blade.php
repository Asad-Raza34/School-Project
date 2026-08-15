@extends('layouts.app')

@section('page-title', 'Monthly Planners')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 md:flex-row md:items-center md:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Lesson Planning</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">Monthly Planners</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Prepare, track, print, and share monthly lesson plans with students and parents.</p>
            </div>
            <a href="/teacher/monthly-planners/create" class="sms-btn">Create Planner</a>
        </div>
    </section>

    <section class="sms-panel">
        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Month</th>
                        <th>Class</th>
                        <th>Subject</th>
                        <th>Progress</th>
                        <th>Status</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($planners as $planner)
                        <tr>
                            <td class="font-semibold">{{ $planner->month_label }}</td>
                            <td>{{ $planner->schoolClass?->name }}{{ $planner->schoolClass?->section ? ' - '.$planner->schoolClass->section : '' }}</td>
                            <td>{{ $planner->subject?->name }}</td>
                            <td>
                                <div class="flex min-w-40 items-center gap-2">
                                    <div class="h-2 flex-1 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
                                        <div class="h-full rounded-full bg-cyan-500" style="width: {{ $planner->completion_percent }}%"></div>
                                    </div>
                                    <span class="text-xs font-bold">{{ $planner->completion_percent }}%</span>
                                </div>
                            </td>
                            <td><span class="sms-badge {{ $planner->status === 'submitted' ? 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200' : 'bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-200' }}">{{ ucfirst($planner->status) }}</span></td>
                            <td>
                                <div class="flex justify-end gap-2">
                                    <a href="/teacher/monthly-planners/{{ $planner->id }}" class="sms-btn-secondary px-3 py-1.5">View</a>
                                    <a href="/teacher/monthly-planners/{{ $planner->id }}/edit" class="sms-btn-secondary px-3 py-1.5">Edit</a>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="6"><div class="sms-empty">No monthly planners created yet.</div></td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="mt-4">{{ $planners->links() }}</div>
    </section>
</div>
@endsection
