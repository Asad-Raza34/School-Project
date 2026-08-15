@extends('layouts.app')

@section('page-title', 'Fee Defaulters')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Fee Defaulters
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Unpaid invoices past due or without a due date.
            </p>
        </div>

        <a href="/fees"
           class="inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-white transition hover:bg-slate-800">
            All Fees
        </a>

    </div>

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

                        </tr>

                    @empty

                        <tr>
                            <td colspan="5">
                                <div class="sms-empty">
                                    No defaulters found.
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