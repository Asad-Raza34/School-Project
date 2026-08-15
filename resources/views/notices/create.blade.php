@extends('layouts.app')

@section('page-title', 'Create Notice')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Create Notice
        </h1>
        <p class="text-sm text-slate-500 dark:text-slate-400">
            Publish announcements for the entire school or specific classes.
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

    <form method="POST" action="/notices" class="sms-panel space-y-5">
        @csrf

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Target
            </label>

            <select
                name="target_type"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
                <option value="school">Whole school</option>
                <option value="class">Specific class</option>
            </select>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Class
            </label>

            <select
                name="school_class_id"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="">Select class for class notice</option>

                @foreach($classes as $class)
                    <option value="{{ $class->id }}">
                        {{ $class->name }}
                    </option>
                @endforeach

            </select>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Notice Title
            </label>

            <input
                type="text"
                name="title"
                value="{{ old('title') }}"
                placeholder="Enter notice title"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Notice Details
            </label>

            <textarea
                name="body"
                rows="6"
                placeholder="Write notice details here..."
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>{{ old('body') }}</textarea>
        </div>

        <div class="grid grid-cols-1 gap-4 md:grid-cols-2">

            <div>
                <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                    Starts At
                </label>

                <input
                    type="datetime-local"
                    name="starts_at"
                    class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
            </div>

            <div>
                <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                    Ends At
                </label>

                <input
                    type="datetime-local"
                    name="ends_at"
                    class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
            </div>

        </div>

        <div class="flex flex-wrap gap-3 pt-2">

            <button type="submit" class="sms-btn">
                Publish Notice
            </button>

            <a href="/notices"
               class="inline-flex items-center rounded-lg border border-slate-300 px-5 py-2 font-medium text-slate-700 transition hover:bg-slate-100 dark:border-slate-700 dark:text-slate-300 dark:hover:bg-slate-800">
                Cancel
            </a>

        </div>

    </form>

</div>
@endsection