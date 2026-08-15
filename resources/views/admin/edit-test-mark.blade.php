@extends('layouts.app')

@section('page-title', 'Edit Result')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Edit Result
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Update student test result information.
        </p>
    </div>

    {{-- Form --}}
    <form method="POST"
          action="/test-marks/{{ $mark->id }}"
          class="sms-panel space-y-5">

        @csrf
        @method('PUT')

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Student
            </label>

            <select name="student_id"
                    class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                @foreach($students as $student)

                    <option
                        value="{{ $student->id }}"
                        {{ $mark->student_id == $student->id ? 'selected' : '' }}>

                        {{ $student->name }}

                    </option>

                @endforeach

            </select>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Subject
            </label>

            <input
                type="text"
                name="subject"
                value="{{ $mark->subject }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Marks
            </label>

            <input
                type="number"
                name="marks"
                value="{{ $mark->marks }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Total Marks
            </label>

            <input
                type="number"
                name="total_marks"
                value="{{ $mark->total_marks }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Test Date
            </label>

            <input
                type="date"
                name="date"
                value="{{ $mark->date }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div>
            <button class="sms-btn">
                Update Result
            </button>
        </div>

    </form>

</div>

@endsection