@extends('layouts.app')

@section('page-title', 'Receipt Submissions')

@section('content')
<div class="space-y-6">

    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Receipt Submissions
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Parent uploaded payment receipts.
            </p>
        </div>

        <a href="/fees"
           class="inline-flex items-center rounded-lg bg-slate-900 px-4 py-2 text-white transition hover:bg-slate-800">
            Fees
        </a>

    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Filter --}}
    <form method="GET"
          action="{{ url()->current() }}"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-3">

        <select
            name="status"
            class="rounded-lg border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white">

            <option value="">All statuses</option>

            <option value="pending"
                @selected(request('status') === 'pending')>
                Pending
            </option>

            <option value="approved"
                @selected(request('status') === 'approved')>
                Approved
            </option>

            <option value="rejected"
                @selected(request('status') === 'rejected')>
                Rejected
            </option>

        </select>

        <button class="sms-btn">
            Filter
        </button>

    </form>

    {{-- Receipts Table --}}
    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Parent</th>
                        <th>Month</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Uploaded</th>
                        <th class="text-right">Actions</th>
                    </tr>
                </thead>

                <tbody>

                    @forelse($receipts as $receipt)

                        <tr>

                            <td class="font-semibold">
                                #{{ $receipt->id }}
                            </td>

                            <td>
                                {{ $receipt->student?->name }}
                            </td>

                            <td>
                                {{ $receipt->parent?->name }}
                            </td>

                            <td>
                                {{ $receipt->invoice?->billing_month?->format('M Y') }}
                            </td>

                            <td>
                                {{ number_format($receipt->invoice?->amount ?? 0, 2) }}
                            </td>

                            <td>

                                @if($receipt->status === 'approved')

                                    <span class="inline-flex rounded-full bg-green-100 px-3 py-1 text-xs font-semibold text-green-700 dark:bg-green-900/30 dark:text-green-300">
                                        Approved
                                    </span>

                                @elseif($receipt->status === 'rejected')

                                    <span class="inline-flex rounded-full bg-red-100 px-3 py-1 text-xs font-semibold text-red-700 dark:bg-red-900/30 dark:text-red-300">
                                        Rejected
                                    </span>

                                @else

                                    <span class="inline-flex rounded-full bg-yellow-100 px-3 py-1 text-xs font-semibold text-yellow-800 dark:bg-yellow-900/30 dark:text-yellow-300">
                                        Pending
                                    </span>

                                @endif

                            </td>

                            <td>
                                {{ $receipt->uploaded_at?->format('Y-m-d H:i') }}
                            </td>

                            <td>

                                <div class="flex justify-end">

                                    <a href="/receipts/{{ $receipt->id }}"
                                       class="rounded-lg bg-slate-900 px-3 py-2 text-sm font-medium text-white transition hover:bg-slate-800">

                                        View

                                    </a>

                                </div>

                            </td>

                        </tr>

                    @empty

                        <tr>
                            <td colspan="8">
                                <div class="sms-empty">
                                    No receipt submissions found.
                                </div>
                            </td>
                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-6">
            {{ $receipts->links() }}
        </div>

    </div>

</div>
@endsection