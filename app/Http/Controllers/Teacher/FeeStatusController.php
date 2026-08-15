<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\FeeInvoice;

class FeeStatusController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index()
    {
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);

        $fees = FeeInvoice::with('student')
            ->whereHas('student', fn ($query) => $query->whereIn('class', $classNames))
            ->latest()
            ->paginate(20);

        return view('teacher.fees', compact('fees', 'classNames'));
    }
}
