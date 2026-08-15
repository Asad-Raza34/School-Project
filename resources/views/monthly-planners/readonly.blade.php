<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 lg:flex-row lg:items-center lg:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">{{ $planner->month_label }}</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">{{ $planner->subject?->name }} Planner</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">{{ $planner->schoolClass?->name }}{{ $planner->schoolClass?->section ? ' - '.$planner->schoolClass->section : '' }} &bull; {{ $planner->academic_session }}</p>
            </div>
            <div class="flex flex-wrap gap-2">
                <a href="{{ $backUrl }}" class="sms-btn-secondary">Back</a>
                @if($canManage ?? false)
                    <a href="/teacher/monthly-planners/{{ $planner->id }}/edit" class="sms-btn-secondary">Edit</a>
                    <a href="/teacher/monthly-planners/{{ $planner->id }}/print" class="sms-btn-secondary" target="_blank">Print</a>
                    <a href="/teacher/monthly-planners/{{ $planner->id }}/export" class="sms-btn-secondary">Export PDF</a>
                    <form method="POST" action="/teacher/monthly-planners/{{ $planner->id }}" onsubmit="return confirm('Delete this planner?')">
                        @csrf
                        @method('DELETE')
                        <button class="sms-btn-secondary text-rose-600" type="submit">Delete</button>
                    </form>
                @endif
            </div>
        </div>
    </section>

    <section class="grid grid-cols-1 gap-4 md:grid-cols-3">
        <div class="sms-stat-card"><p class="text-sm text-slate-500">Total Days</p><p class="mt-2 text-3xl font-extrabold">{{ $planner->days->count() }}</p></div>
        <div class="sms-stat-card"><p class="text-sm text-slate-500">Progress</p><p class="mt-2 text-3xl font-extrabold">{{ $planner->completion_percent }}%</p></div>
        <div class="sms-stat-card"><p class="text-sm text-slate-500">Status</p><p class="mt-2 text-3xl font-extrabold">{{ ucfirst($planner->status) }}</p></div>
    </section>

    <section x-data="{ view: 'calendar' }" class="sms-panel">
        <div class="mb-5 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <h3 class="text-lg font-bold text-slate-950 dark:text-white">Planner Days</h3>
            <div class="inline-flex rounded-md border border-slate-200 p-1 dark:border-slate-700">
                <button type="button" @click="view = 'calendar'" :class="view === 'calendar' ? 'bg-slate-900 text-white dark:bg-cyan-500 dark:text-slate-950' : 'text-slate-600 dark:text-slate-300'" class="rounded px-3 py-1.5 text-sm font-semibold">Calendar</button>
                <button type="button" @click="view = 'list'" :class="view === 'list' ? 'bg-slate-900 text-white dark:bg-cyan-500 dark:text-slate-950' : 'text-slate-600 dark:text-slate-300'" class="rounded px-3 py-1.5 text-sm font-semibold">List</button>
            </div>
        </div>

        <div x-show="view === 'calendar'" class="grid grid-cols-1 gap-3 sm:grid-cols-2 xl:grid-cols-4">
            @foreach($planner->days as $day)
                <article class="rounded-lg border border-slate-200 p-4 dark:border-slate-800">
                    <div class="mb-3 flex items-start justify-between gap-3">
                        <div>
                            <p class="text-xs font-bold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Day {{ $day->day_number }}</p>
                            <h4 class="font-bold text-slate-950 dark:text-white">{{ $day->plan_date->format('M d') }}</h4>
                        </div>
                        <span class="text-xs text-slate-500">{{ $day->plan_date->format('D') }}</span>
                    </div>
                    <p class="text-sm font-semibold">{{ $day->topic ?: 'No topic added' }}</p>
                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">{{ $day->chapter }}</p>
                    @if($day->homework)
                        <p class="mt-3 rounded-md bg-cyan-50 p-2 text-xs font-medium text-cyan-800 dark:bg-cyan-950 dark:text-cyan-100">{{ $day->homework }}</p>
                    @endif
                </article>
            @endforeach
        </div>

        <div x-show="view === 'list'" x-cloak class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Day</th>
                        <th>Topic</th>
                        <th>Chapter</th>
                        <th>Objective</th>
                        <th>Activity</th>
                        <th>Homework</th>
                        <th>Notes</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($planner->days as $day)
                        <tr>
                            <td class="font-semibold">Day {{ $day->day_number }}<br><span class="text-xs font-normal text-slate-500">{{ $day->plan_date->format('M d') }}</span></td>
                            <td>{{ $day->topic }}</td>
                            <td>{{ $day->chapter }}</td>
                            <td>{{ $day->learning_objective }}</td>
                            <td>{{ $day->class_activity }}</td>
                            <td>{{ $day->homework }}</td>
                            <td>{{ $day->notes }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </section>
</div>
