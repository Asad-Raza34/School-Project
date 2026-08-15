@extends('layouts.app')

@section('page-title', 'Add Test Marks')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Add Test Marks
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Record student test results and academic performance.
        </p>
    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Validation Errors --}}
    @if($errors->any())
        <div class="sms-alert-error">
            <ul class="space-y-1 list-disc pl-5">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form action="/add-test-mark" method="POST" class="sms-panel space-y-5">
        @csrf

        {{-- Student --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Select Student
            </label>

            <select
                name="student_id"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="">Choose Student</option>

                @foreach($students as $student)
                    <option value="{{ $student->id }}">
                        {{ $student->name }} - Class {{ $student->class }}
                    </option>
                @endforeach

            </select>
        </div>

        {{-- Subject --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Subject
            </label>

            <input
                type="text"
                name="subject"
                placeholder="Enter Subject"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Marks --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Marks Obtained
            </label>

            <input
                type="number"
                name="marks"
                placeholder="Enter Marks"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Total Marks --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Total Marks
            </label>

            <input
                type="number"
                name="total_marks"
                placeholder="Enter Total Marks"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Test Date --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Test Date
            </label>

            <input
                type="date"
                name="date"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Submit Button --}}
        <div class="pt-2">
            <button type="submit" class="sms-btn">
                Save Test Marks
            </button>
        </div>

    </form>

</div>
@endsection