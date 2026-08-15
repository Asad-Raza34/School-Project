@extends('layouts.app')

@section('page-title', 'Assigned Students')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Assigned Students
        </h1>
        <p class="text-sm text-slate-500 dark:text-slate-400">
            View students assigned to your classes along with their academic records.
        </p>
    </div>

    <div class="sms-panel">
        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Class</th>
                        <th>Roll Number</th>
                        <th>Marks Count</th>
                    </tr>
                </thead>

                <tbody>
                    @forelse($students as $student)
                        <tr>
                            <td class="font-semibold">
                                {{ $student->name }}
                            </td>

                            <td>
                                {{ $student->email }}
                            </td>

                            <td>
                                {{ $student->class }}
                            </td>

                            <td>
                                {{ $student->roll_number }}
                            </td>

                            <td>
                                {{ $student->testMarks->count() }}
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="5">
                                <div class="sms-empty">
                                    No students found for your assigned classes.
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="mt-6">
            {{ $students->links() }}
        </div>
    </div>

</div>
@endsection