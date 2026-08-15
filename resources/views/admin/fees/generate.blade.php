@extends('layouts.app')

@section('page-title', 'Generate Monthly Fees')

@section('content')
<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Generate Monthly Fees
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Generate invoices for all students or a selected class.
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
          action="/fees/generate"
          class="sms-panel space-y-5">

        @csrf

        {{-- Billing Month --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Billing Month
            </label>

            <input
                type="month"
                name="billing_month"
                value="{{ old('billing_month', now()->format('Y-m')) }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        {{-- Amount --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Amount
            </label>

            <input
                type="number"
                name="amount"
                min="0"
                step="0.01"
                value="{{ old('amount') }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white"
                required>
        </div>

        {{-- Due Date --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Due Date
            </label>

            <input
                type="date"
                name="due_date"
                value="{{ old('due_date') }}"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">
        </div>

        {{-- Class --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Class
            </label>

            <select
                name="class"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

                <option value="">All classes</option>

                @foreach($classes as $class)
                    <option value="{{ $class }}"
                        @selected(old('class') === $class)>
                        {{ $class }}
                    </option>
                @endforeach

            </select>
        </div>

        {{-- Notes --}}
        <div>
            <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">
                Notes
            </label>

            <textarea
                name="notes"
                rows="3"
                class="w-full rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">{{ old('notes') }}</textarea>
        </div>

        {{-- Buttons --}}
        <div class="flex flex-wrap gap-3 pt-2">

            <button type="submit" class="sms-btn">
                Generate Fees
            </button>

            <a href="/fees"
               class="inline-flex items-center rounded-lg border border-slate-300 px-5 py-2 font-medium text-slate-700 transition hover:bg-slate-100 dark:border-slate-700 dark:text-slate-300 dark:hover:bg-slate-800">
                Cancel
            </a>

        </div>

    </form>

</div>
@endsection