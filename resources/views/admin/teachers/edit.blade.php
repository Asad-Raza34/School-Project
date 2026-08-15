@extends('layouts.app')

@section('page-title', 'Edit Teacher')

@section('content')

<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Edit Teacher
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Update profile information and the current assignment.
        </p>
    </div>

    @if($errors->any())
        <div class="sms-alert-error">
            <ul class="list-disc pl-5 space-y-1">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form method="POST"
          action="/teachers/{{ $teacher->id }}"
          class="sms-panel grid grid-cols-1 gap-5 md:grid-cols-2">

        @csrf
        @method('PUT')

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Teacher Name
            </label>

            <input
                type="text"
                name="name"
                value="{{ old('name', $teacher->name) }}"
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
                value="{{ old('email', $teacher->email) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Phone Number
            </label>

            <input
                type="text"
                name="phone"
                value="{{ old('phone', $teacher->phone) }}"
                placeholder="Phone"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div></div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Assigned Class
            </label>

            <select
                name="school_class_id"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="">Create new class below</option>

                @foreach($classes as $class)
                    <option value="{{ $class->id }}"
                        @selected(old('school_class_id', $teacher->school_class_id) == $class->id)>
                        {{ $class->name }}
                    </option>
                @endforeach

            </select>

            <input
                type="text"
                name="new_class_name"
                value="{{ old('new_class_name') }}"
                placeholder="New class name"
                class="mt-3 w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Subject
            </label>

            <select
                name="subject_id"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="">Create new subject below</option>

                @foreach($subjects as $subject)
                    <option value="{{ $subject->id }}"
                        @selected(old('subject_id', $teacher->subject_id) == $subject->id)>
                        {{ $subject->name }}
                    </option>
                @endforeach

            </select>

            <input
                type="text"
                name="new_subject_name"
                value="{{ old('new_subject_name') }}"
                placeholder="New subject name"
                class="mt-3 w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        <div class="md:col-span-2 flex flex-wrap gap-3 pt-2">

            <button class="sms-btn">
                Update Teacher
            </button>

            <a href="/teachers" class="sms-btn-secondary">
                Cancel
            </a>

        </div>

    </form>

</div>

@endsection