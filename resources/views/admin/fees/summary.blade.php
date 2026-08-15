@extends('layouts.app')

@section('page-title', 'Fee Summary')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Fee Summary
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Overview of paid and unpaid invoices.
            </p>
        </div>

        <a href="/fees"
           class="inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-white transition hover:bg-slate-800">
            All Fees
        </a>

    </div>

    <div class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">

        {{-- Paid Invoices --}}
        <div class="sms-panel">
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">
                Paid Invoices
            </p>

            <h2 class="mt-3 text-3xl font-extrabold text-green-600 dark:text-green-400">
                {{ $paidCount }}
            </h2>
        </div>

        {{-- Paid Amount --}}
        <div class="sms-panel">
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">
                Paid Amount
            </p>

            <h2 class="mt-3 text-3xl font-extrabold text-blue-600 dark:text-blue-400">
                {{ number_format($paidTotal, 2) }}
            </h2>
        </div>

        {{-- Unpaid Invoices --}}
        <div class="sms-panel">
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">
                Unpaid Invoices
            </p>

            <h2 class="mt-3 text-3xl font-extrabold text-amber-600 dark:text-amber-400">
                {{ $unpaidCount }}
            </h2>
        </div>

        {{-- Unpaid Amount --}}
        <div class="sms-panel">
            <p class="text-sm font-medium text-slate-500 dark:text-slate-400">
                Unpaid Amount
            </p>

            <h2 class="mt-3 text-3xl font-extrabold text-red-600 dark:text-red-400">
                {{ number_format($unpaidTotal, 2) }}
            </h2>
        </div>

    </div>

</div>
@endsection