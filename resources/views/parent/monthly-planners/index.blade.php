@extends('layouts.app')

@section('page-title', 'Child Monthly Planner')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <h2 class="text-2xl font-extrabold text-slate-950 dark:text-white">Child Monthly Planner</h2>
        <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Follow your child's monthly lesson plan and daily classroom tasks.</p>
    </section>

    <section class="sms-panel">
        <h3 class="mb-4 text-lg font-bold">Today's Planner Tasks</h3>
        <div class="grid grid-cols-1 gap-3 md:grid-cols-2">
            @forelse($todayTasks as $task)
                <div class="rounded-lg border border-cyan-100 bg-cyan-50 p-4 text-sm text-cyan-900 dark:border-cyan-900 dark:bg-cyan-950 dark:text-cyan-100">
                    <p class="font-bold">{{ $task->planner?->subject?->name }}: {{ $task->topic }}</p>
                    <p class="mt-1">{{ $task->homework }}</p>
                </div>
            @empty
                <div class="sms-empty md:col-span-2">No planner task assigned for today.</div>
            @endforelse
        </div>
    </section>

    <section class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-3">
        @forelse($planners as $planner)
            <a href="/parent/monthly-planners/{{ $planner->id }}" class="sms-stat-card block">
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">{{ $planner->month_label }}</p>
                <h3 class="mt-2 text-xl font-bold text-slate-950 dark:text-white">{{ $planner->subject?->name }}</h3>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">{{ $planner->schoolClass?->name }}</p>
                <div class="mt-4 h-2 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800"><div class="h-full rounded-full bg-cyan-500" style="width: {{ $planner->completion_percent }}%"></div></div>
            </a>
        @empty
            <div class="sms-empty md:col-span-2 xl:col-span-3">No submitted planners available yet.</div>
        @endforelse
    </section>
</div>
@endsection
