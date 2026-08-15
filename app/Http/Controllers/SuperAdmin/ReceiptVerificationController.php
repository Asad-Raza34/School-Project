<?php

namespace App\Http\Controllers\SuperAdmin;

use App\Http\Controllers\Controller;
use App\Models\FeePaymentReceipt;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;

class ReceiptVerificationController extends Controller
{
    public function index(Request $request)
    {
        Gate::authorize('viewAny', FeePaymentReceipt::class);

        $receipts = FeePaymentReceipt::with(['invoice', 'student', 'parent', 'verifier'])
            ->when($request->filled('status'), fn ($query) => $query->where('status', $request->status))
            ->latest('uploaded_at')
            ->paginate(20)
            ->withQueryString();

        return view('super-admin.receipts.index', compact('receipts'));
    }

    public function approve(FeePaymentReceipt $receipt)
    {
        Gate::authorize('approve', $receipt);

        $receipt->update([
            'status' => 'approved',
            'verified_by' => auth()->id(),
            'verified_at' => now(),
            'rejection_remarks' => null,
        ]);

        $receipt->invoice->update([
            'status' => 'paid',
            'paid_at' => now(),
        ]);

        return back()->with('success', 'Receipt approved and invoice marked as paid.');
    }

    public function reject(Request $request, FeePaymentReceipt $receipt)
    {
        Gate::authorize('reject', $receipt);

        $validated = $request->validate([
            'rejection_remarks' => ['nullable', 'string', 'max:1000'],
        ]);

        $receipt->update([
            'status' => 'rejected',
            'verified_by' => auth()->id(),
            'verified_at' => now(),
            'rejection_remarks' => $validated['rejection_remarks'] ?? null,
        ]);

        $receipt->invoice->update([
            'status' => 'unpaid',
            'paid_at' => null,
        ]);

        return back()->with('success', 'Receipt rejected and invoice remains unpaid.');
    }
}
