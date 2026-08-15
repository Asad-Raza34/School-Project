@extends('layouts.app')
@section('page-title', 'Fee Status')
@section('content')
@php
    // UI-only aggregation of the already-loaded $fees page — no new queries, no new routes.
    $feeItems = collect($fees->items());
    $paidCount = $feeItems->where('status', 'paid')->count();
    $pendingCount = $feeItems->where('status', 'pending')->count();
    $unpaidCount = $feeItems->where('status', 'unpaid')->count();
@endphp
<div class="space-y-6">

    {{-- ============ HEADER ============ --}}
    <div class="sms-panel">
        <div class="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
            <div class="flex items-center gap-4">
                <div class="flex h-14 w-14 shrink-0 items-center justify-center rounded-xl bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                    <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <rect x="2" y="5" width="20" height="14" rx="2"/>
                        <path d="M2 10h20"/>
                        <path d="M6 15h4"/>
                    </svg>
                </div>
                <div>
                    <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                        Fee Status
                    </h1>
                    <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                        View fee invoices and upload payment receipts.
                    </p>
                </div>
            </div>

            {{-- Subtle summary — built only from the already-loaded $fees page, no new data --}}
            @if($feeItems->count() > 0)
                <div class="flex flex-wrap items-center gap-2 text-xs font-semibold">
                    <span class="sms-badge bg-slate-100 text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                        {{ $fees->total() }} total {{ Str::plural('invoice', $fees->total()) }}
                    </span>
                    @if($paidCount > 0)
                        <span class="sms-badge bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">{{ $paidCount }} paid</span>
                    @endif
                    @if($pendingCount > 0)
                        <span class="sms-badge bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">{{ $pendingCount }} pending</span>
                    @endif
                    @if($unpaidCount > 0)
                        <span class="sms-badge bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">{{ $unpaidCount }} unpaid</span>
                    @endif
                </div>
            @endif
        </div>
    </div>

    {{-- ============ SUCCESS ALERT ============ --}}
    @if(session('success'))
        <div x-data="{ show: true }" x-show="show" x-transition
             class="flex items-start gap-3 rounded-xl border border-emerald-200 bg-emerald-50 p-4 text-emerald-700 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-300">
            <svg xmlns="http://www.w3.org/2000/svg" class="mt-0.5 h-5 w-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/>
            </svg>
            <p class="flex-1 text-sm font-medium">{{ session('success') }}</p>
            <button type="button" @click="show = false" aria-label="Dismiss success message" class="shrink-0 rounded-md p-1 text-emerald-600 transition hover:bg-emerald-100 dark:text-emerald-300 dark:hover:bg-emerald-900/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12"/></svg>
            </button>
        </div>
    @endif

    {{-- ============ ERROR ALERT ============ --}}
    @if(session('error'))
        <div x-data="{ show: true }" x-show="show" x-transition
             class="flex items-start gap-3 rounded-xl border border-red-200 bg-red-50 p-4 text-red-700 dark:border-red-900 dark:bg-red-950/40 dark:text-red-300">
            <svg xmlns="http://www.w3.org/2000/svg" class="mt-0.5 h-5 w-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M12 9v4M12 17h.01"/><path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z"/>
            </svg>
            <p class="flex-1 text-sm font-medium">{{ session('error') }}</p>
            <button type="button" @click="show = false" aria-label="Dismiss error message" class="shrink-0 rounded-md p-1 text-red-600 transition hover:bg-red-100 dark:text-red-300 dark:hover:bg-red-900/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12"/></svg>
            </button>
        </div>
    @endif

    {{-- ============ VALIDATION ALERT ============ --}}
    @if($errors->any())
        <div x-data="{ show: true }" x-show="show" x-transition
             class="flex items-start gap-3 rounded-xl border border-red-200 bg-red-50 p-4 text-red-700 dark:border-red-900 dark:bg-red-950/40 dark:text-red-300">
            <svg xmlns="http://www.w3.org/2000/svg" class="mt-0.5 h-5 w-5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <path d="M12 9v4M12 17h.01"/><path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z"/>
            </svg>
            <p class="flex-1 text-sm font-medium">{{ $errors->first() }}</p>
            <button type="button" @click="show = false" aria-label="Dismiss validation message" class="shrink-0 rounded-md p-1 text-red-600 transition hover:bg-red-100 dark:text-red-300 dark:hover:bg-red-900/40">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12"/></svg>
            </button>
        </div>
    @endif

    {{-- ============ FEES TABLE ============ --}}
    <div class="sms-panel">
        <div class="-mx-4 overflow-x-auto px-4 sm:mx-0 sm:px-0">
            <table class="sms-table min-w-[880px] sm:min-w-full">
                <thead>
                    <tr>
                        <th>Student</th>
                        <th>Month</th>
                        <th>Amount</th>
                        <th>Due Date</th>
                        <th>Status</th>
                        <th>Paid At</th>
                        <th>Receipt</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($fees as $fee)
                        @php
                            $latestReceipt = $fee->latestReceipt;
                            $needsAction = $fee->status === 'unpaid' || ($latestReceipt && $latestReceipt->status === 'rejected');
                        @endphp
                        <tr class="transition hover:bg-slate-50 dark:hover:bg-slate-800/60 {{ $needsAction ? 'border-l-2 border-l-red-300 dark:border-l-red-800' : '' }}">
                            <td class="align-top">
                                <div class="flex items-center gap-2">
                                    <span class="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-slate-100 text-xs font-bold text-slate-600 dark:bg-slate-800 dark:text-slate-300">
                                        {{ strtoupper(mb_substr($fee->student?->name ?? '?', 0, 1)) }}
                                    </span>
                                    <span class="font-semibold text-slate-800 dark:text-slate-100">
                                        {{ $fee->student?->name }}
                                    </span>
                                </div>
                            </td>
                            <td class="align-top text-slate-600 dark:text-slate-300">
                                {{ $fee->billing_month?->format('M Y') }}
                            </td>
                            <td class="align-top">
                                <span class="text-base font-extrabold tabular-nums text-slate-950 dark:text-white">
                                    Rs. {{ number_format($fee->amount, 2) }}
                                </span>
                            </td>
                            <td class="align-top">
                                <span class="inline-flex items-center gap-1.5 text-slate-600 dark:text-slate-300">
                                    <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5 shrink-0 text-slate-400" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
                                    {{ $fee->due_date?->format('Y-m-d') ?: '-' }}
                                </span>
                            </td>
                            <td class="align-top">
                                @if($fee->status === 'paid')
                                    <span class="sms-badge inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6 9 17l-5-5"/></svg>
                                        Paid
                                    </span>
                                @elseif($fee->status === 'pending')
                                    <span class="sms-badge inline-flex items-center gap-1 bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>
                                        Pending
                                    </span>
                                @else
                                    <span class="sms-badge inline-flex items-center gap-1 bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 9v4M12 17h.01"/><path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z"/></svg>
                                        Unpaid
                                    </span>
                                @endif
                            </td>
                            <td class="align-top text-slate-600 dark:text-slate-300">
                                {{ $fee->paid_at?->format('Y-m-d H:i') ?: '-' }}
                            </td>
                            <td class="align-top">
                                @if($latestReceipt)
                                    <div class="mb-3">
                                        @if($latestReceipt->status === 'approved')
                                            <span class="sms-badge inline-flex items-center gap-1 bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                                                <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20 6 9 17l-5-5"/></svg>
                                                Approved
                                            </span>
                                        @elseif($latestReceipt->status === 'rejected')
                                            <span class="sms-badge inline-flex items-center gap-1 bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                                                <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12"/></svg>
                                                Rejected
                                            </span>
                                        @else
                                            <span class="sms-badge inline-flex items-center gap-1 bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                                <svg xmlns="http://www.w3.org/2000/svg" class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>
                                                Under Review
                                            </span>
                                        @endif
                                    </div>
                                    @if($latestReceipt->status === 'rejected' && $latestReceipt->rejection_remarks)
                                        <div class="mb-3 flex items-start gap-2 rounded-lg border border-red-200 bg-red-50 p-2.5 text-xs text-red-700 dark:border-red-900 dark:bg-red-950/30 dark:text-red-300">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="mt-0.5 h-3.5 w-3.5 shrink-0" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 9v4M12 17h.01"/><path d="M10.29 3.86 1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0Z"/></svg>
                                            <span><span class="font-semibold">Reason: </span>{{ $latestReceipt->rejection_remarks }}</span>
                                        </div>
                                    @endif
                                @endif

                                @if($fee->status === 'unpaid' && (!$latestReceipt || $latestReceipt->status !== 'pending'))
                                    <form method="POST"
                                          action="/parent/fees/{{ $fee->id }}/receipts"
                                          enctype="multipart/form-data"
                                          class="space-y-2"
                                          x-data="{ fileName: '' }">
                                        @csrf

                                        @if($latestReceipt && $latestReceipt->status === 'rejected')
                                            <p class="text-xs font-semibold text-red-700 dark:text-red-300">Action required: please upload a new receipt.</p>
                                        @endif

                                        <label class="group flex cursor-pointer flex-col items-center gap-1.5 rounded-lg border-2 border-dashed border-slate-300 bg-slate-50 px-3 py-4 text-center transition hover:border-cyan-400 hover:bg-cyan-50 dark:border-slate-700 dark:bg-slate-900/50 dark:hover:border-cyan-700 dark:hover:bg-cyan-950/20">
                                            <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-slate-400 transition group-hover:text-cyan-600 dark:group-hover:text-cyan-300" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><path d="M17 8l-5-5-5 5"/><path d="M12 3v12"/>
                                            </svg>
                                            <span class="text-xs font-semibold text-slate-600 dark:text-slate-300" x-text="fileName || 'Click to select receipt'"></span>
                                            <span class="text-[11px] text-slate-400 dark:text-slate-500">JPG, PNG or PDF</span>
                                            <input
                                                type="file"
                                                name="receipt"
                                                accept=".jpg,.jpeg,.png,.pdf"
                                                @change="fileName = $event.target.files[0]?.name || ''"
                                                aria-label="Select receipt file to upload"
                                                class="sr-only">
                                        </label>

                                        <button class="sms-btn w-full text-sm sm:w-auto">
                                            Upload Receipt
                                        </button>
                                    </form>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7">
                                <div class="sms-empty flex flex-col items-center gap-3 py-10 text-center">
                                    <div class="flex h-14 w-14 items-center justify-center rounded-full bg-slate-100 text-slate-400 dark:bg-slate-800 dark:text-slate-500">
                                        <svg xmlns="http://www.w3.org/2000/svg" class="h-7 w-7" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                            <rect x="2" y="5" width="20" height="14" rx="2"/><path d="M2 10h20"/><path d="M6 15h4"/>
                                        </svg>
                                    </div>
                                    <div>
                                        <p class="text-base font-bold text-slate-950 dark:text-white">No fee records found</p>
                                        <p class="mt-1 max-w-xs text-sm text-slate-500 dark:text-slate-400">Fee invoices for this student will appear here once they are generated.</p>
                                    </div>
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        {{-- ============ PAGINATION ============ --}}
        <div class="mt-6 border-t border-slate-100 pt-4 dark:border-slate-800">
            {{ $fees->links() }}
        </div>
    </div>
</div>
@endsection