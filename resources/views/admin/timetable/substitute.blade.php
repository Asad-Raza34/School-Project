@extends('layouts.app')

@section('page-title', 'Assign Substitute Teacher')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 md:flex-row md:items-center md:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Substitute Teacher</p>
                <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">Assign Substitute</h1>
                <p class="text-sm text-slate-500 dark:text-slate-400">Select the absent teacher, class period, and replacement teacher.</p>
            </div>
            <a href="/admin/timetable" class="sms-btn-secondary">Back</a>
        </div>
    </section>

    <form method="POST" action="/admin/timetable/substitute" class="sms-panel space-y-4">
        @csrf

        <div>
            <label class="mb-1 block text-sm font-semibold">Timetable Period</label>
            <select name="timetable_entry_id" class="w-full rounded-md" required>
                @foreach($entries as $entry)
                    <option value="{{ $entry->id }}" @selected(old('timetable_entry_id') == $entry->id)>
                        {{ $entry->day_of_week }} P{{ $entry->period_number }} {{ substr($entry->starts_at, 0, 5) }}-{{ substr($entry->ends_at, 0, 5) }} |
                        {{ $entry->schoolClass?->name }} | {{ $entry->subject?->name }} | {{ $entry->teacher?->name ?: 'No teacher' }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="grid grid-cols-1 gap-4 md:grid-cols-3">
            <div>
                <label class="mb-1 block text-sm font-semibold">Absent Teacher</label>
                <select name="absent_teacher_id" class="w-full rounded-md" required>
                    @foreach($teachers as $teacher)
                        <option value="{{ $teacher->id }}" @selected(old('absent_teacher_id') == $teacher->id)>{{ $teacher->name }}</option>
                    @endforeach
                </select>
            </div>
            <div>
                <label class="mb-1 block text-sm font-semibold">Substitute Teacher</label>
                <select name="substitute_teacher_id" class="w-full rounded-md" required>
                    @foreach($teachers as $teacher)
                        <option value="{{ $teacher->id }}" @selected(old('substitute_teacher_id') == $teacher->id)>{{ $teacher->name }}</option>
                    @endforeach
                </select>
            </div>
            <div>
                <label class="mb-1 block text-sm font-semibold">Assignment Date</label>
                <input type="date" name="assignment_date" value="{{ old('assignment_date', now()->format('Y-m-d')) }}" class="w-full rounded-md" required>
            </div>
        </div>

        <div>
            <label class="mb-1 block text-sm font-semibold">Reason</label>
            <input name="reason" value="{{ old('reason') }}" class="w-full rounded-md">
        </div>

        <div>
            <label class="mb-1 block text-sm font-semibold">Notes</label>
            <textarea name="notes" rows="4" class="w-full rounded-md">{{ old('notes') }}</textarea>
        </div>

        <div class="flex justify-end">
            <button class="sms-btn">Assign and Notify</button>
        </div>
    </form>
</div>
@endsection
