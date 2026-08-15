<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\FeePaymentReceipt;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Storage;

class ReceiptController extends Controller
{
    public function index(Request $request)
    {
        Gate::authorize('viewAny', FeePaymentReceipt::class);

        $receipts = FeePaymentReceipt::with(['invoice', 'student', 'parent', 'verifier'])
            ->when($request->filled('status'), fn ($query) => $query->where('status', $request->status))
            ->latest('uploaded_at')
            ->paginate(20)
            ->withQueryString();

        return view('admin.receipts.index', compact('receipts'));
    }

    public function show(FeePaymentReceipt $receipt)
    {
        Gate::authorize('view', $receipt);

        $receipt->load(['invoice', 'student', 'parent', 'verifier']);

        return view('admin.receipts.show', compact('receipt'));
    }

    public function download(FeePaymentReceipt $receipt)
    {
        Gate::authorize('view', $receipt);

        abort_unless(Storage::disk('public')->exists($receipt->receipt_file), 404);

        return Storage::disk('public')->download($receipt->receipt_file);
    }
}
