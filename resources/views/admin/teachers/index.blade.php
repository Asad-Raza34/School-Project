@extends('layouts.app')

@section('page-title', 'Teachers')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Teachers
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Manage teacher profiles and class-subject assignments.
            </p>
        </div>

        <a href="/add-teacher" class="sms-btn">
            Add Teacher
        </a>
    </div>

    <form method="GET"
          action="/teachers"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-4">

        <input
            type="text"
            name="search"
            value="{{ request('search') }}"
            placeholder="Search name, email, phone"
            class="rounded-lg">

        <select name="class" class="rounded-lg">
            <option value="">All classes</option>

            @foreach($classes as $class)
                <option value="{{ $class->name }}"
                    @selected(request('class') === $class->name)>
                    {{ $class->name }}
                </option>
            @endforeach
        </select>

        <select name="subject" class="rounded-lg">
            <option value="">All subjects</option>

            @foreach($subjects as $subject)
                <option value="{{ $subject->name }}"
                    @selected(request('subject') === $subject->name)>
                    {{ $subject->name }}
                </option>
            @endforeach
        </select>

        <button class="sms-btn">
            Filter
        </button>

    </form>

    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Subject</th>
                        <th>Class</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse($teachers as $teacher)

                        <tr>

                            <td class="font-semibold">
                                {{ $teacher->name }}
                            </td>

                            <td>
                                {{ $teacher->email }}
                            </td>

                            <td>
                                {{ $teacher->phone ?: '-' }}
                            </td>

                            <td>
                                <span class="sms-badge bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-200">
                                    {{ $teacher->subject }}
                                </span>
                            </td>

                            <td>
                                <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">
                                    {{ $teacher->class_assigned }}
                                </span>
                            </td>

                            <td>
                                <div class="flex justify-end gap-2">

                                    <a href="/teachers/{{ $teacher->id }}/edit"
                                       class="sms-btn-secondary px-3 py-1.5">
                                        Edit
                                    </a>

                                    <form method="POST"
                                          action="/teachers/{{ $teacher->id }}"
                                          onsubmit="return confirm('Delete this teacher?')">

                                        @csrf
                                        @method('DELETE')

                                        <button
                                            class="rounded-lg bg-rose-600 px-3 py-1.5 text-sm font-semibold text-white transition hover:bg-rose-700">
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
                                    No teachers found.
                                </div>
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-4">
            {{ $teachers->links() }}
        </div>

    </div>

</div>
@endsection