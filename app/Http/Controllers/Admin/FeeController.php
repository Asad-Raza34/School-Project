<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\FeeInvoice;
use App\Models\Student;
use App\Notifications\SystemModuleNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Carbon;

class FeeController extends Controller
{
    public function index(Request $request)
    {
        $fees = FeeInvoice::with(['student', 'latestReceipt'])
            ->when($request->filled('status'), fn ($query) => $query->where('status', $request->status))
            ->when($request->filled('month'), function ($query) use ($request) {
                $query->whereDate('billing_month', Carbon::parse($request->month . '-01')->toDateString());
            })
            ->latest()
            ->paginate(20)
            ->withQueryString();

        return view('admin.fees.index', compact('fees'));
    }

    public function create()
    {
        $classes = Student::query()
            ->select('class')
            ->whereNotNull('class')
            ->distinct()
            ->orderBy('class')
            ->pluck('class');

        return view('admin.fees.generate', compact('classes'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'billing_month' => ['required', 'date_format:Y-m'],
            'amount' => ['required', 'numeric', 'min:0'],
            'due_date' => ['nullable', 'date'],
            'class' => ['nullable', 'string'],
            'notes' => ['nullable', 'string'],
        ]);

        $billingMonth = Carbon::parse($validated['billing_month'] . '-01')->startOfMonth()->toDateString();

        $students = Student::query()
            ->when(!empty($validated['class']), fn ($query) => $query->where('class', $validated['class']))
            ->get();

        foreach ($students as $student) {
            $invoice = FeeInvoice::updateOrCreate(
                [
                    'student_id' => $student->id,
                    'billing_month' => $billingMonth,
                ],
                [
                    'amount' => $validated['amount'],
                    'status' => 'unpaid',
                    'due_date' => $validated['due_date'] ?? null,
                    'notes' => $validated['notes'] ?? null,
                    'generated_by' => auth()->id(),
                ]
            );

            $student->loadMissing('parent');
            $student->parent?->notify(new SystemModuleNotification(
                'Fee Reminder',
                'Fee invoice generated for '.$student->name.' amount Rs. '.$invoice->amount.'.',
                'fees',
                'fee_reminder',
                ['fee_invoice_id' => $invoice->id, 'student_id' => $student->id]
            ));
        }

        return redirect('/fees')->with('success', 'Monthly fee invoices generated.');
    }

    public function markPaid(FeeInvoice $fee)
    {
        $fee->update([
            'status' => 'paid',
            'paid_at' => now(),
        ]);

        return back()->with('success', 'Fee marked as paid.');
    }

    public function markUnpaid(FeeInvoice $fee)
    {
        $fee->update([
            'status' => 'unpaid',
            'paid_at' => null,
        ]);

        return back()->with('success', 'Fee marked as unpaid.');
    }

    public function defaulters()
    {
        $fees = FeeInvoice::with('student')
            ->where('status', 'unpaid')
            ->where(function ($query) {
                $query->whereNull('due_date')->orWhere('due_date', '<', now()->toDateString());
            })
            ->latest()
            ->paginate(20);

        return view('admin.fees.defaulters', compact('fees'));
    }

    public function summary()
    {
        $paidTotal = FeeInvoice::where('status', 'paid')->sum('amount');
        $unpaidTotal = FeeInvoice::where('status', 'unpaid')->sum('amount');
        $paidCount = FeeInvoice::where('status', 'paid')->count();
        $unpaidCount = FeeInvoice::where('status', 'unpaid')->count();

        return view('admin.fees.summary', compact('paidTotal', 'unpaidTotal', 'paidCount', 'unpaidCount'));
    }
}
