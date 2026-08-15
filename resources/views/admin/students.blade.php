@extends('layouts.app')

@section('page-title', 'Manage Students')

@section('content')
<div class="space-y-5">
    <div class="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
            <h2 class="text-2xl font-extrabold text-slate-950 dark:text-white">All Students</h2>
            <p class="text-sm text-slate-500 dark:text-slate-400">Manage student records, roll numbers, and parent link codes.</p>
        </div>
        <a href="/add-student" class="sms-btn">Add Student</a>
    </div>

    <div class="sms-panel">
        <div class="mb-4 flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <input type="search" class="w-full rounded-lg sm:max-w-sm" placeholder="Search students..." oninput="document.querySelectorAll('[data-student-row]').forEach(row => row.hidden = !row.dataset.search.includes(this.value.toLowerCase()))">
            <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $students->count() }} students</span>
        </div>

        <div class="overflow-x-auto">
            <table class="sms-table">
                <thead>
                    <tr>
                        <th>ID</th><th>Name</th><th>Email</th><th>Class</th><th>Roll No</th><th>Link Code</th><th class="text-right">Action</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($students as $student)
                        <tr data-student-row data-search="{{ strtolower($student->id.' '.$student->name.' '.$student->email.' '.$student->class.' '.$student->roll_number.' '.$student->link_code) }}">
                            <td>{{ $student->id }}</td>
                            <td class="font-semibold">{{ $student->name }}</td>
                            <td>{{ $student->email }}</td>
                            <td><span class="sms-badge bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-200">{{ $student->class }}</span></td>
                            <td>{{ $student->roll_number }}</td>
                            <td><code class="rounded bg-slate-100 px-2 py-1 text-xs dark:bg-slate-800">{{ $student->link_code }}</code></td>
                            <td>
                                <div class="flex justify-end gap-2">
                                    <a href="/students/{{ $student->id }}/edit" class="sms-btn-secondary px-3 py-1.5">Edit</a>
                                    <form method="POST" action="/students/{{ $student->id }}">
                                        @csrf
                                        @method('DELETE')
                                        <button class="rounded-md bg-rose-600 px-3 py-1.5 text-sm font-semibold text-white transition hover:bg-rose-700">Delete</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="7" class="text-center text-slate-500">No students found.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
</div>
@endsection
