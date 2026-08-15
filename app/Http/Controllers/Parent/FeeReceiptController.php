<?php

namespace App\Http\Controllers\Parent;

use App\Http\Controllers\Controller;
use App\Models\FeeInvoice;
use App\Models\FeePaymentReceipt;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class FeeReceiptController extends Controller
{
    public function store(Request $request, FeeInvoice $fee)
    {
        $children = Auth::user()->children()->pluck('id');

        abort_unless($children->contains($fee->student_id), 403);
        abort_unless($fee->status === 'unpaid', 422, 'Receipts can only be uploaded for unpaid invoices.');

        $validated = $request->validate([
            'receipt' => ['required', 'file', 'mimes:jpg,jpeg,png,pdf', 'max:5120'],
        ]);

        $hasPendingReceipt = $fee->paymentReceipts()->where('status', 'pending')->exists();

        if ($hasPendingReceipt) {
            return back()->with('error', 'A receipt is already pending verification for this invoice.');
        }

        $path = $validated['receipt']->store('fee-receipts', 'public');

        FeePaymentReceipt::create([
            'fee_invoice_id' => $fee->id,
            'student_id' => $fee->student_id,
            'parent_id' => Auth::id(),
            'receipt_file' => $path,
            'uploaded_at' => now(),
            'status' => 'pending',
        ]);

        return back()->with('success', 'Receipt uploaded and sent for verification.');
    }
}
