@extends('layouts.app')

@section('page-title', 'Class Attendance')

@section('content')
<div class="space-y-6">
    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">Class Attendance</h1>
        <p class="text-sm text-slate-500 dark:text-slate-400">Mark or update attendance for assigned classes only.</p>
    </div>

    @if($errors->any())
        <div class="sms-alert-error">@foreach($errors->all() as $error)<p>{{ $error }}</p>@endforeach</div>
    @endif

    <form method="GET" action="/teacher/attendance" class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-3">
        <select name="class" class="rounded-lg">
            @foreach($classNames as $className)<option value="{{ $className }}" @selected($selectedClass === $className)>{{ $className }}</option>@endforeach
        </select>
        <input type="date" name="date" value="{{ $date }}" class="rounded-lg">
        <button class="sms-btn">Load Class</button>
    </form>

    <form method="POST" action="/teacher/attendance" class="sms-panel">
        @csrf
        <input type="hidden" name="class" value="{{ $selectedClass }}">
        <input type="hidden" name="date" value="{{ $date }}">

        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead><tr><th>Student</th><th>Present</th><th>Absent</th><th>Current</th></tr></thead>
                <tbody>
                    @forelse($students as $student)
                        @php($current = $existingAttendance->get($student->id)?->status)
                        <tr>
                            <td class="font-semibold">{{ $student->name }}</td>
                            <td><input type="radio" name="attendance[{{ $student->id }}]" value="present" @checked($current === 'present') required></td>
                            <td><input type="radio" name="attendance[{{ $student->id }}]" value="absent" @checked($current === 'absent') required></td>
                            <td>{{ $current ? ucfirst($current) : 'Not marked' }}</td>
                        </tr>
                    @empty
                        <tr><td colspan="4" class="text-center text-slate-500">No students in this class.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="mt-4">
            <button class="sms-btn">Save Attendance</button>
        </div>
    </form>

    <div class="sms-panel">
        <h2 class="mb-3 font-bold text-slate-950 dark:text-white">Recent Records</h2>
        <div class="space-y-2">
            @forelse($records as $record)
                <div class="rounded-lg border border-slate-100 p-3 text-sm dark:border-slate-800">
                    {{ $record->student?->name }} - {{ ucfirst($record->status) }} - {{ $record->date }}
                </div>
            @empty
                <div class="sms-empty">No attendance records yet.</div>
            @endforelse
        </div>
        <div class="mt-4">{{ $records->links() }}</div>
    </div>
</div>
@endsection
