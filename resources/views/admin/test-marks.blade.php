@extends('layouts.app')

@section('page-title', 'All Test Results')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                All Test Results
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                View, manage and update student test results.
            </p>
        </div>

        <a href="/add-test-mark" class="sms-btn">
            Add Result
        </a>

    </div>

    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>
                    <tr>
                        <th>Student</th>
                        <th>Subject</th>
                        <th>Marks</th>
                        <th>Total</th>
                        <th>Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse($marks as $mark)

                        <tr>

                            <td class="font-semibold">
                                {{ $mark->student->name }}
                            </td>

                            <td>
                                {{ $mark->subject }}
                            </td>

                            <td>
                                {{ $mark->marks }}
                            </td>

                            <td>
                                {{ $mark->total_marks }}
                            </td>

                            <td>
                                {{ $mark->date }}
                            </td>

                            <td>
                                <div class="flex flex-wrap gap-2">

                                    <a href="/test-marks/{{ $mark->id }}/edit"
                                       class="inline-flex items-center rounded-lg bg-amber-500 px-3 py-2 text-sm font-medium text-white transition hover:bg-amber-600">
                                        Edit
                                    </a>

                                    <form method="POST"
                                          action="/test-marks/{{ $mark->id }}">

                                        @csrf
                                        @method('DELETE')

                                        <button
                                            type="submit"
                                            onclick="return confirm('Delete this result?')"
                                            class="inline-flex items-center rounded-lg bg-red-600 px-3 py-2 text-sm font-medium text-white transition hover:bg-red-700">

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
                                    No test results found.
                                </div>
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

    </div>

</div>
@endsection