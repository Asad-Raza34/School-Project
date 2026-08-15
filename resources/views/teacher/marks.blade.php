@extends('layouts.app')

@section('page-title', 'Student Results')

@section('content')
<div class="grid grid-cols-1 gap-5 lg:grid-cols-3">
    <div class="sms-panel">
        <h1 class="text-xl font-bold text-slate-950 dark:text-white">Upload Marks</h1>

        @if($errors->any())
            <div class="sms-alert-error mt-4">@foreach($errors->all() as $error)<p>{{ $error }}</p>@endforeach</div>
        @endif

        <form method="POST" action="/teacher/marks" class="mt-5 space-y-3">
            @csrf
            <select name="student_id" class="w-full rounded-lg" required>
                <option value="">Select student</option>
                @foreach($students as $student)<option value="{{ $student->id }}">{{ $student->name }} - {{ $student->class }}</option>@endforeach
            </select>
            <select name="subject" class="w-full rounded-lg" required>
                <option value="">Select subject</option>
                @foreach($subjectNames as $subjectName)<option value="{{ $subjectName }}">{{ $subjectName }}</option>@endforeach
            </select>
            <input type="number" name="marks" min="0" step="0.01" class="w-full rounded-lg" placeholder="Marks" required>
            <input type="number" name="total_marks" min="1" step="0.01" class="w-full rounded-lg" placeholder="Total marks" required>
            <input type="date" name="date" value="{{ now()->toDateString() }}" class="w-full rounded-lg" required>
            <button class="sms-btn w-full">Save Marks</button>
        </form>
    </div>

    <div class="sms-panel lg:col-span-2">
        <h2 class="mb-4 text-xl font-bold text-slate-950 dark:text-white">Result History</h2>
        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead><tr><th>Student</th><th>Subject</th><th>Marks</th><th>Date</th></tr></thead>
                <tbody>
                    @forelse($marks as $mark)
                        <tr>
                            <td class="font-semibold">{{ $mark->student?->name }}</td>
                            <td>{{ $mark->subject }}</td>
                            <td>{{ $mark->marks }}/{{ $mark->total_marks }}</td>
                            <td>{{ $mark->date }}</td>
                        </tr>
                    @empty
                        <tr><td colspan="4" class="text-center text-slate-500">No marks uploaded yet.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="mt-4">{{ $marks->links() }}</div>
    </div>
</div>
@endsection
