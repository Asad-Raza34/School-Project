@extends('layouts.app')

@section('page-title', 'Fee Management')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 lg:flex-row lg:items-center lg:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Fee Management
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Track monthly paid and unpaid fee invoices.
            </p>
        </div>

        <div class="flex flex-wrap gap-2">

            <a href="/fees/generate" class="sms-btn">
                Generate Fees
            </a>

            <a href="/fees/defaulters"
               class="rounded-lg bg-red-600 px-4 py-2 text-white transition hover:bg-red-700">
                Defaulters
            </a>

            <a href="/fees/summary"
               class="rounded-lg bg-slate-900 px-4 py-2 text-white transition hover:bg-slate-800">
                Summary
            </a>

            <a href="/receipts"
               class="rounded-lg bg-slate-700 px-4 py-2 text-white transition hover:bg-slate-600">
                Receipts
            </a>

        </div>

    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Filters --}}
    <form method="GET"
          action="/fees"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-3">

        <input
            type="month"
            name="month"
            value="{{ request('month') }}"
            class="rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

        <select
            name="status"
            class="rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

            <option value="">All statuses</option>

            <option value="paid"
                @selected(request('status') === 'paid')>
                Paid
            </option>

            <option value="unpaid"
                @selected(request('status') === 'unpaid')>
                Unpaid
            </option>

            <option value="waived"
                @selected(request('status') === 'waived')>
                Waived
            </option>

        </select>

        <button class="sms-btn">
            Filter
        </button>

    </form>

    {{-- Fee Table --}}
    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>
                    <tr>
                        <th>Student</th>
                        <th>Class</th>
                        <th>Month</th>
                        <th>Amount</th>
                        <th>Due Date</th>
                        <th>Status</th>
                        <th>Receipt</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse($fees as $fee)

                        <tr>

                            <td class="font-semibold">
                                {{ $fee->student?->name }}
                            </td>

                            <td>
                                {{ $fee->student?->class }}
                            </td>

                            <td>
                                {{ $fee->billing_month?->format('M Y') }}
                            </td>

                            <td>
                                {{ number_format($fee->amount, 2) }}
                            </td>

                            <td>
                                {{ $fee->due_date?->format('Y-m-d') ?: '-' }}
                            </td>

                            <td>
                                @if($fee->status === 'paid')
                                    <span class="inline-flex rounded-full bg-green-100 px-3 py-1 text-xs font-semibold text-green-700 dark:bg-green-900/30 dark:text-green-300">
                                        Paid
                                    </span>
                                @else
                                    <span class="inline-flex rounded-full bg-yellow-100 px-3 py-1 text-xs font-semibold text-yellow-800 dark:bg-yellow-900/30 dark:text-yellow-300">
                                        {{ ucfirst($fee->status) }}
                                    </span>
                                @endif
                            </td>

                            <td>

                                @if($fee->latestReceipt)

                                    <a href="/receipts/{{ $fee->latestReceipt->id }}"
                                       class="font-medium text-blue-600 hover:underline dark:text-blue-400">

                                        {{ ucfirst($fee->latestReceipt->status) }}

                                    </a>

                                @else

                                    -

                                @endif

                            </td>

                            <td>

                                <div class="flex justify-end gap-2">

                                    @if($fee->status === 'paid')

                                        <form method="POST"
                                              action="/fees/{{ $fee->id }}/unpaid">

                                            @csrf
                                            @method('PATCH')

                                            <button
                                                class="rounded-lg bg-yellow-500 px-3 py-2 text-sm font-medium text-white transition hover:bg-yellow-600">

                                                Mark Unpaid

                                            </button>

                                        </form>

                                    @else

                                        <form method="POST"
                                              action="/fees/{{ $fee->id }}/paid">

                                            @csrf
                                            @method('PATCH')

                                            <button
                                                class="rounded-lg bg-green-600 px-3 py-2 text-sm font-medium text-white transition hover:bg-green-700">

                                                Mark Paid

                                            </button>

                                        </form>

                                    @endif

                                </div>

                            </td>

                        </tr>

                    @empty

                        <tr>
                            <td colspan="8">
                                <div class="sms-empty">
                                    No fee invoices found.
                                </div>
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-6">
            {{ $fees->links() }}
        </div>

    </div>

</div>
@endsection