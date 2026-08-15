@extends('layouts.app')

@section('content')

<div class="max-w-5xl mx-auto">
    <div class="flex justify-between items-center mb-5">
        <h1 class="text-2xl font-bold">Receipt #{{ $receipt->id }}</h1>
        <a href="{{ url()->previous() }}" class="bg-gray-900 text-white px-4 py-2 rounded">Back</a>
    </div>

    @if(session('success'))
        <div class="bg-green-100 text-green-700 p-3 rounded mb-4">{{ session('success') }}</div>
    @endif

    <div class="bg-white border rounded p-5 mb-5">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
            <div><span class="font-semibold">Student:</span> {{ $receipt->student?->name }}</div>
            <div><span class="font-semibold">Parent:</span> {{ $receipt->parent?->name }}</div>
            <div><span class="font-semibold">Invoice:</span> #{{ $receipt->invoice?->id }} - {{ $receipt->invoice?->billing_month?->format('M Y') }}</div>
            <div><span class="font-semibold">Amount:</span> {{ number_format($receipt->invoice?->amount ?? 0, 2) }}</div>
            <div><span class="font-semibold">Receipt Status:</span> {{ ucfirst($receipt->status) }}</div>
            <div><span class="font-semibold">Invoice Status:</span> {{ ucfirst($receipt->invoice?->status) }}</div>
            <div><span class="font-semibold">Uploaded:</span> {{ $receipt->uploaded_at?->format('Y-m-d H:i') }}</div>
            <div><span class="font-semibold">Verified By:</span> {{ $receipt->verifier?->name ?: '-' }}</div>
        </div>

        @if($receipt->rejection_remarks)
            <div class="mt-4 bg-red-50 text-red-700 p-3 rounded text-sm">{{ $receipt->rejection_remarks }}</div>
        @endif
    </div>

    <div class="bg-white border rounded p-5 mb-5">
        <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-semibold">Uploaded Receipt</h2>
            <a href="/receipts/{{ $receipt->id }}/download" class="bg-blue-600 text-white px-4 py-2 rounded">Download</a>
        </div>

        @if(\Illuminate\Support\Str::endsWith($receipt->receipt_file, ['.jpg', '.jpeg', '.png']))
            <img src="{{ asset('storage/' . $receipt->receipt_file) }}" alt="Payment receipt" class="max-h-[600px] border rounded">
        @else
            <iframe src="{{ asset('storage/' . $receipt->receipt_file) }}" class="w-full h-[600px] border rounded"></iframe>
        @endif
    </div>

    @role('super_admin')
        @if($receipt->status === 'pending')
            <div class="bg-white border rounded p-5">
                <h2 class="text-lg font-semibold mb-4">Verification</h2>
                <div class="flex flex-col md:flex-row gap-3">
                    <form method="POST" action="/super-admin/receipts/{{ $receipt->id }}/approve">
                        @csrf
                        @method('PATCH')
                        <button class="bg-green-600 text-white px-4 py-2 rounded">Approve Payment</button>
                    </form>

                    <form method="POST" action="/super-admin/receipts/{{ $receipt->id }}/reject" class="flex-1 flex flex-col md:flex-row gap-3">
                        @csrf
                        @method('PATCH')
                        <input type="text" name="rejection_remarks" placeholder="Optional rejection remarks" class="border rounded p-2 flex-1">
                        <button class="bg-red-600 text-white px-4 py-2 rounded">Reject Payment</button>
                    </form>
                </div>
            </div>
        @endif
    @endrole
</div>

@endsection
