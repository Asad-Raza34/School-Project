@extends('layouts.app')

@section('page-title', 'Payment Status')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Payment Status
            </h1>
            <p class="text-sm text-slate-500 dark:text-slate-400">
                Read-only invoice status for assigned classes.
            </p>
        </div>

        <a href="/teacher/dashboard" class="sms-btn">
            Dashboard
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
                        <th>Status</th>
                        <th>Paid At</th>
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
                                {{ ucfirst($fee->status) }}
                            </td>

                            <td>
                                {{ $fee->paid_at?->format('Y-m-d H:i') ?: '-' }}
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7">
                                <div class="sms-empty">
                                    No payment records found for your assigned classes.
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