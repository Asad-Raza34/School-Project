@extends('layouts.app')

@section('page-title', 'Mark Attendance')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Mark Attendance
        </h1>
        <p class="text-sm text-slate-500 dark:text-slate-400">
            Record student attendance for today.
        </p>
    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Error Message --}}
    @if(session('error'))
        <div class="sms-alert-error">
            {{ session('error') }}
        </div>
    @endif

    <form method="POST" action="/attendance">
        @csrf

        <div class="sms-panel">
            <div class="overflow-x-auto">

                <table class="sms-table">
                    <thead>
                        <tr>
                            <th>Student Name</th>
                            <th>Present</th>
                            <th>Absent</th>
                            <th>Status</th>
                        </tr>
                    </thead>

                    <tbody>
                        @foreach($students as $student)
                            <tr>

                                {{-- Student Name --}}
                                <td class="font-semibold">
                                    {{ $student->name }}
                                </td>

                                {{-- Already Marked --}}
                                @if(in_array($student->id, $existingAttendance))

                                    <td>
                                        <input type="radio" disabled>
                                    </td>

                                    <td>
                                        <input type="radio" disabled>
                                    </td>

                                    <td>
                                        <span class="inline-flex rounded-full bg-green-100 px-3 py-1 text-xs font-semibold text-green-700 dark:bg-green-900/30 dark:text-green-300">
                                            Already Marked
                                        </span>
                                    </td>

                                @else

                                    {{-- Present --}}
                                    <td>
                                        <input
                                            type="radio"
                                            name="attendance[{{ $student->id }}]"
                                            value="present"
                                            required>
                                    </td>

                                    {{-- Absent --}}
                                    <td>
                                        <input
                                            type="radio"
                                            name="attendance[{{ $student->id }}]"
                                            value="absent"
                                            required>
                                    </td>

                                    <td>
                                        <span class="inline-flex rounded-full bg-slate-100 px-3 py-1 text-xs font-semibold text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                                            Not Marked
                                        </span>
                                    </td>

                                @endif

                            </tr>
                        @endforeach
                    </tbody>
                </table>

            </div>

            <div class="mt-6">
                <button type="submit" class="sms-btn">
                    Save Attendance
                </button>
            </div>

        </div>

    </form>

</div>
@endsection