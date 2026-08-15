@extends('layouts.app')

@section('page-title', 'My Timetable')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            My Timetable
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            View your weekly class schedule.
        </p>
    </div>

    <section class="grid grid-cols-1 gap-4 md:grid-cols-3">
        <div class="sms-stat-card">
            <p class="text-sm text-slate-500 dark:text-slate-400">Today's Schedule</p>
            <p class="mt-2 text-3xl font-extrabold">{{ $todayEntries->count() }}</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm text-slate-500 dark:text-slate-400">Current Period</p>
            <p class="mt-2 text-lg font-bold">{{ $currentPeriod?->subject?->name ?: 'No active period' }}</p>
            <p class="mt-1 text-xs text-slate-500">{{ $currentPeriod ? substr($currentPeriod->starts_at, 0, 5).' - '.substr($currentPeriod->ends_at, 0, 5) : '' }}</p>
        </div>
        <div class="sms-stat-card">
            <p class="text-sm text-slate-500 dark:text-slate-400">Next Period</p>
            <p class="mt-2 text-lg font-bold">{{ $nextPeriod?->subject?->name ?: 'No upcoming period' }}</p>
            <p class="mt-1 text-xs text-slate-500">{{ $nextPeriod ? substr($nextPeriod->starts_at, 0, 5).' - '.substr($nextPeriod->ends_at, 0, 5) : '' }}</p>
        </div>
    </section>

    <section class="sms-panel">
        <h2 class="mb-4 text-lg font-bold text-slate-950 dark:text-white">Remaining Periods</h2>
        <div class="grid grid-cols-1 gap-3 md:grid-cols-2 xl:grid-cols-3">
            @forelse($remainingPeriods as $period)
                <div class="rounded-lg border border-slate-200 p-3 dark:border-slate-800">
                    <p class="font-bold">{{ $period->subject?->name }}</p>
                    <p class="text-sm text-slate-500 dark:text-slate-400">{{ substr($period->starts_at, 0, 5) }} - {{ substr($period->ends_at, 0, 5) }} | Room {{ $period->room_number ?: $period->room ?: '-' }}</p>
                </div>
            @empty
                <div class="sms-empty md:col-span-2 xl:col-span-3">No remaining periods today.</div>
            @endforelse
        </div>
    </section>

    {{-- Timetable --}}
    <div class="grid grid-cols-1 gap-6 md:grid-cols-2">

        @forelse($entries as $day => $dayEntries)

            <div class="sms-panel">

                <h2 class="mb-5 border-b border-slate-200 pb-3 text-xl font-bold text-slate-900 dark:border-slate-700 dark:text-white">
                    {{ $day }}
                </h2>

                <div class="space-y-4">

                    @foreach($dayEntries as $entry)

                        <div class="rounded-xl border border-slate-200 p-4 transition hover:bg-slate-50 dark:border-slate-700 dark:hover:bg-slate-800">

                            <div class="flex items-center justify-between">

                                <h3 class="font-bold text-slate-900 dark:text-white">
                                    {{ substr($entry->starts_at, 0, 5) }}
                                    -
                                    {{ substr($entry->ends_at, 0, 5) }}
                                </h3>

                                <span class="rounded-full bg-blue-100 px-3 py-1 text-xs font-semibold text-blue-700 dark:bg-blue-900/30 dark:text-blue-300">
                                    P{{ $entry->period_number ?: '-' }} | {{ $entry->subject?->name }}
                                </span>

                            </div>

                            <p class="mt-2 font-medium text-slate-700 dark:text-slate-300">
                                {{ $entry->schoolClass?->name }}
                            </p>

                            <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                                {{ $entry->teacher?->name ?: 'Teacher not assigned' }}

                                @if($entry->room)
                                    | Room {{ $entry->room_number ?: $entry->room }}
                                @endif
                            </p>

                        </div>

                    @endforeach

                </div>

            </div>

        @empty

            <div class="sms-panel md:col-span-2">

                <div class="sms-empty">
                    No timetable entries found.
                </div>

            </div>

        @endforelse

    </div>

</div>

@endsection
