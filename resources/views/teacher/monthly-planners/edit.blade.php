@extends('layouts.app')

@section('page-title', 'Edit Monthly Planner')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 lg:flex-row lg:items-center lg:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">{{ $planner->month_label }}</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">{{ $planner->schoolClass?->name }} - {{ $planner->subject?->name }}</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Edit each day individually. Save as draft or submit when the planner is ready for students and parents.</p>
            </div>
            <div class="flex flex-wrap gap-2">
                <form method="POST" action="/teacher/monthly-planners/{{ $planner->id }}/copy-previous">
                    @csrf
                    <button class="sms-btn-secondary" type="submit">Copy Previous Month</button>
                </form>
                <a href="/teacher/monthly-planners/{{ $planner->id }}/print" class="sms-btn-secondary" target="_blank">Print</a>
                <a href="/teacher/monthly-planners/{{ $planner->id }}/export" class="sms-btn-secondary">Export PDF</a>
            </div>
        </div>
    </section>

    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h3 class="font-bold text-slate-950 dark:text-white">Planner Progress</h3>
            <span class="text-sm font-bold text-cyan-700 dark:text-cyan-300">{{ $planner->completion_percent }}%</span>
        </div>
        <div class="h-2 overflow-hidden rounded-full bg-slate-100 dark:bg-slate-800">
            <div class="h-full rounded-full bg-cyan-500" style="width: {{ $planner->completion_percent }}%"></div>
        </div>
    </section>

    <form method="POST" action="/teacher/monthly-planners/{{ $planner->id }}" class="space-y-4">
        @csrf
        @method('PUT')

        <div class="grid grid-cols-1 gap-4">
            @foreach($planner->days as $day)
                <article class="sms-panel">
                    <div class="mb-4 flex flex-col gap-1 sm:flex-row sm:items-center sm:justify-between">
                        <h3 class="text-lg font-bold text-slate-950 dark:text-white">Day {{ $day->day_number }}</h3>
                        <span class="text-sm font-semibold text-slate-500 dark:text-slate-400">{{ $day->plan_date->format('l, M d, Y') }}</span>
                    </div>
                    <div class="grid grid-cols-1 gap-4 md:grid-cols-2">
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Topic</label>
                            <input name="days[{{ $day->id }}][topic]" value="{{ old("days.{$day->id}.topic", $day->topic) }}" class="w-full rounded-md">
                        </div>
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Chapter</label>
                            <input name="days[{{ $day->id }}][chapter]" value="{{ old("days.{$day->id}.chapter", $day->chapter) }}" class="w-full rounded-md">
                        </div>
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Learning Objective</label>
                            <textarea name="days[{{ $day->id }}][learning_objective]" rows="3" class="w-full rounded-md">{{ old("days.{$day->id}.learning_objective", $day->learning_objective) }}</textarea>
                        </div>
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Class Activity</label>
                            <textarea name="days[{{ $day->id }}][class_activity]" rows="3" class="w-full rounded-md">{{ old("days.{$day->id}.class_activity", $day->class_activity) }}</textarea>
                        </div>
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Homework</label>
                            <textarea name="days[{{ $day->id }}][homework]" rows="3" class="w-full rounded-md">{{ old("days.{$day->id}.homework", $day->homework) }}</textarea>
                        </div>
                        <div>
                            <label class="mb-1 block text-sm font-semibold">Notes</label>
                            <textarea name="days[{{ $day->id }}][notes]" rows="3" class="w-full rounded-md">{{ old("days.{$day->id}.notes", $day->notes) }}</textarea>
                        </div>
                    </div>
                </article>
            @endforeach
        </div>

        <div class="sticky bottom-4 flex justify-end gap-2 rounded-lg border border-slate-200 bg-white/95 p-3 shadow-soft backdrop-blur dark:border-slate-800 dark:bg-slate-900/95">
            <button name="action" value="draft" class="sms-btn-secondary" type="submit">Save Draft</button>
            <button name="action" value="submit" class="sms-btn" type="submit">Submit Planner</button>
        </div>
    </form>
</div>
@endsection
