@extends('layouts.app')

@section('page-title', 'Class Timetable')

@section('content')

<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Class Timetable
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Create and manage weekly class schedules.
            </p>
        </div>

        <div class="flex flex-wrap gap-2">
            <a href="/admin/timetable/substitute" class="sms-btn-secondary">Assign Substitute</a>
            <a href="/admin/timetable/create" class="sms-btn">Add Entry</a>
        </div>

    </div>

    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    <form method="GET"
          action="/admin/timetable"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-2">

        <select name="school_class_id" class="rounded-lg">
            @foreach($classes as $class)
                <option value="{{ $class->id }}"
                    @selected((int) $selectedClass === $class->id)>
                    {{ $class->name }}
                </option>
            @endforeach
        </select>

        <button class="sms-btn">
            Load
        </button>

    </form>

    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>
                    <tr>
                        <th>Day</th>
                        <th>Period</th>
                        <th>Time</th>
                        <th>Subject</th>
                        <th>Teacher</th>
                        <th>Room</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse($entries as $entry)

                        <tr>

                            <td class="font-semibold">
                                {{ $entry->day_of_week }}
                            </td>

                            <td>
                                {{ $entry->period_number ?: '-' }}
                            </td>

                            <td>
                                {{ substr($entry->starts_at, 0, 5) }} - {{ substr($entry->ends_at, 0, 5) }}
                            </td>

                            <td>
                                {{ $entry->subject?->name }}
                            </td>

                            <td>
                                {{ $entry->teacher?->name ?: '-' }}
                            </td>

                            <td>
                                {{ $entry->room_number ?: $entry->room ?: '-' }}
                            </td>

                            <td>

                                <div class="flex justify-end gap-2">

                                    <a href="/admin/timetable/{{ $entry->id }}/edit"
                                       class="sms-btn-secondary px-3 py-1.5">
                                        Edit
                                    </a>

                                    <form method="POST"
                                          action="/admin/timetable/{{ $entry->id }}"
                                          onsubmit="return confirm('Delete timetable entry?')">

                                        @csrf
                                        @method('DELETE')

                                        <button class="rounded-lg bg-rose-600 px-3 py-1.5 text-sm font-semibold text-white transition hover:bg-rose-700">
                                            Delete
                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    @empty

                        <tr>
                            <td colspan="6">
                                <div class="sms-empty">
                                    No timetable entries found.
                                </div>
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

    </div>

    <section class="grid grid-cols-1 gap-5 xl:grid-cols-3">
        <div class="sms-panel">
            <h2 class="text-lg font-bold text-slate-950 dark:text-white">Conflict Checker</h2>
            <div class="mt-4 space-y-3">
                @forelse($conflicts as $item)
                    <div class="rounded-lg border border-rose-200 bg-rose-50 p-3 text-sm text-rose-800 dark:border-rose-900 dark:bg-rose-950/40 dark:text-rose-200">
                        {{ $item['entry']->day_of_week }} {{ substr($item['entry']->starts_at, 0, 5) }}:
                        {{ $item['entry']->schoolClass?->name }} conflicts with {{ $item['conflict']->schoolClass?->name }}.
                    </div>
                @empty
                    <div class="sms-empty">No timetable conflicts detected.</div>
                @endforelse
            </div>
        </div>

        <div class="sms-panel">
            <h2 class="text-lg font-bold text-slate-950 dark:text-white">Teacher Availability</h2>
            <div class="mt-4 max-h-80 space-y-2 overflow-y-auto">
                @foreach($teacherAvailability as $teacher)
                    <div class="flex items-center justify-between rounded-lg border border-slate-200 p-3 text-sm dark:border-slate-800">
                        <span class="font-semibold">{{ $teacher->name }}</span>
                        <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $teacher->assignments_count }} assignments</span>
                    </div>
                @endforeach
            </div>
        </div>

        <div class="sms-panel">
            <h2 class="text-lg font-bold text-slate-950 dark:text-white">Class Availability</h2>
            <div class="mt-4 max-h-80 space-y-2 overflow-y-auto">
                @foreach($classAvailability as $class)
                    <div class="flex items-center justify-between rounded-lg border border-slate-200 p-3 text-sm dark:border-slate-800">
                        <span class="font-semibold">{{ $class->name }}{{ $class->section ? ' - '.$class->section : '' }}</span>
                        <span class="sms-badge bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-200">{{ $class->timetable_entries_count }} periods</span>
                    </div>
                @endforeach
            </div>
        </div>
    </section>

    <section class="sms-panel">
        <div class="mb-4 flex items-center justify-between">
            <h2 class="text-lg font-bold text-slate-950 dark:text-white">Substitute Assignments</h2>
            <a href="/admin/timetable/substitute" class="text-sm font-semibold text-cyan-700 dark:text-cyan-300">Assign</a>
        </div>
        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Class</th>
                        <th>Subject</th>
                        <th>Absent Teacher</th>
                        <th>Substitute</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($substitutions as $substitution)
                        <tr>
                            <td>{{ $substitution->assignment_date->format('M d, Y') }}</td>
                            <td>{{ $substitution->timetableEntry?->schoolClass?->name }}</td>
                            <td>{{ $substitution->timetableEntry?->subject?->name }}</td>
                            <td>{{ $substitution->absentTeacher?->name }}</td>
                            <td class="font-semibold">{{ $substitution->substituteTeacher?->name }}</td>
                        </tr>
                    @empty
                        <tr><td colspan="5"><div class="sms-empty">No substitute assignments yet.</div></td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </section>

</div>

@endsection
