@extends('layouts.app')

@section('page-title', 'Edit Student')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Edit Student
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Update student information.
        </p>
    </div>

    {{-- Validation Errors --}}
    @if ($errors->any())
        <div class="sms-alert-error">
            <ul class="list-disc pl-5 space-y-1">
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    {{-- Form --}}
    <form method="POST"
          action="/students/{{ $student->id }}"
          class="sms-panel space-y-5">

        @csrf
        @method('PUT')

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Student Name
            </label>

            <input
                type="text"
                name="name"
                value="{{ old('name', $student->name) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Email Address
            </label>

            <input
                type="email"
                name="email"
                value="{{ old('email', $student->email) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Class
            </label>

            <input
                type="text"
                name="class"
                value="{{ old('class', $student->class) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Roll Number
            </label>

            <input
                type="text"
                name="roll_number"
                value="{{ old('roll_number', $student->roll_number) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <button class="sms-btn">
                Update Student
            </button>
        </div>

    </form>

</div>

@endsection