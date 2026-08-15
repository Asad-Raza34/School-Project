@extends('layouts.app')

@section('page-title', 'Receipt Verification')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Receipt Verification
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Approve or reject parent payment receipts.
            </p>
        </div>

        <a href="/super-admin/dashboard" class="sms-btn">
            Dashboard
        </a>

    </div>

    {{-- Success Message --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Filters --}}
    <form method="GET"
          action="/super-admin/receipts"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-3">

        <select name="status" class="rounded-lg">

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

        <div class="md:col-span-2">

            <button class="sms-btn w-full md:w-auto">
                Filter
            </button>

        </div>

    </form>

    {{-- Table --}}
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

                                    <span class="sms-badge bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                                        Approved
                                    </span>

                                @elseif($receipt->status === 'rejected')

                                    <span class="sms-badge bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                                        Rejected
                                    </span>

                                @else

                                    <span class="sms-badge bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                        Pending
                                    </span>

                                @endif

                            </td>

                            <td>
                                {{ $receipt->uploaded_at?->format('Y-m-d H:i') }}
                            </td>

                            <td class="text-right">

                                <a href="/receipts/{{ $receipt->id }}"
                                   class="sms-btn text-sm px-3 py-2">

                                    View

                                </a>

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