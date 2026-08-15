@extends('layouts.app')

@section('page-title', 'Create Monthly Planner')

@section('content')
<div class="space-y-6">
    <section class="sms-panel">
        <div class="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
            <div>
                <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Monthly Planner</p>
                <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">Create Planner</h2>
                <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Choose the class, subject, session, and month. The system will generate every day automatically.</p>
            </div>
            <a href="/teacher/monthly-planners" class="sms-btn-secondary">Back</a>
        </div>
    </section>

    <form method="POST" action="/teacher/monthly-planners" class="sms-panel space-y-5">
        @csrf
        @include('teacher.monthly-planners._form')
        <div class="flex justify-end">
            <button class="sms-btn">Generate Month</button>
        </div>
    </form>
</div>
@endsection
