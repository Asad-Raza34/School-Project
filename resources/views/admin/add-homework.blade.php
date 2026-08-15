@extends('layouts.app')

@section('page-title', 'Add Homework')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Add Homework
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Upload homework assignments for students class-wise.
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
            <ul class="list-disc pl-5 space-y-1">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form method="POST" action="/add-homework" class="sms-panel space-y-5">
        @csrf

        {{-- Class --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Class
            </label>

            <input
                type="text"
                name="class"
                placeholder="Enter Class"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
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

        {{-- Homework Description --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Homework Description
            </label>

            <textarea
                name="description"
                rows="5"
                placeholder="Write homework details..."
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"></textarea>
        </div>

        {{-- Homework Date --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Homework Date
            </label>

            <input
                type="date"
                name="date"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Submit --}}
        <div class="pt-2">
            <button type="submit" class="sms-btn">
                Add Homework
            </button>
        </div>

    </form>

</div>
@endsection