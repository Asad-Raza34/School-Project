<?php

namespace App\Http\Controllers\Parent;

use App\Http\Controllers\Controller;
use App\Models\FeeInvoice;
use Illuminate\Support\Facades\Auth;

class FeeController extends Controller
{
    public function index()
    {
        $children = Auth::user()->children()->pluck('id');

        $fees = FeeInvoice::with(['student', 'latestReceipt'])
            ->whereIn('student_id', $children)
            ->latest()
            ->paginate(20);

        return view('parent.fees', compact('fees'));
    }
}
