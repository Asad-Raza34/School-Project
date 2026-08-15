@extends('layouts.app')

@section('page-title', 'Teacher Homework')

@section('content')
<div class="grid grid-cols-1 gap-5 lg:grid-cols-3">
    <div class="sms-panel">
        <h1 class="text-xl font-bold text-slate-950 dark:text-white">Upload Homework</h1>

        @if($errors->any())
            <div class="sms-alert-error mt-4">
                @foreach($errors->all() as $error)<p>{{ $error }}</p>@endforeach
            </div>
        @endif

        <form method="POST" action="/teacher/homework" class="mt-5 space-y-3">
            @csrf
            <select name="class" class="w-full rounded-lg" required>
                <option value="">Select class</option>
                @foreach($classNames as $className)<option value="{{ $className }}">{{ $className }}</option>@endforeach
            </select>
            <select name="subject" class="w-full rounded-lg" required>
                <option value="">Select subject</option>
                @foreach($subjectNames as $subjectName)<option value="{{ $subjectName }}">{{ $subjectName }}</option>@endforeach
            </select>
            <input type="date" name="date" value="{{ now()->toDateString() }}" class="w-full rounded-lg" required>
            <textarea name="description" rows="5" class="w-full rounded-lg" placeholder="Homework details" required></textarea>
            <button class="sms-btn w-full">Upload</button>
        </form>
    </div>

    <div class="sms-panel lg:col-span-2">
        <div class="mb-4 flex items-center justify-between">
            <h2 class="text-xl font-bold text-slate-950 dark:text-white">Homework History</h2>
            <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $homeworks->total() }} total</span>
        </div>
        <div class="space-y-3">
            @forelse($homeworks as $homework)
                <article class="rounded-lg border border-slate-200 p-4 dark:border-slate-800">
                    <div class="flex flex-wrap items-center gap-2">
                        <span class="sms-badge bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-200">{{ $homework->class }}</span>
                        <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $homework->subject }}</span>
                        <span class="text-xs font-semibold text-slate-500">{{ $homework->date }}</span>
                    </div>
                    <p class="mt-3 text-sm leading-6 text-slate-700 dark:text-slate-300">{{ $homework->description }}</p>
                </article>
            @empty
                <div class="sms-empty">No homework uploaded yet.</div>
            @endforelse
        </div>
        <div class="mt-4">{{ $homeworks->links() }}</div>
    </div>
</div>
@endsection
