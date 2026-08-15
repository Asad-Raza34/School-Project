<?php

namespace App\Http\Controllers\Student;

use App\Http\Controllers\Controller;
use App\Models\MonthlyPlanner;
use App\Models\Student;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;

class MonthlyPlannerController extends Controller
{
    public function index()
    {
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {
            return view('student.monthly-planners.index', [
                'student' => null,
                'planners' => collect(),
                'todayTasks' => collect(),
            ]);
        }

        $planners = MonthlyPlanner::with(['schoolClass', 'subject', 'days'])
            ->when($student->school_class_id, fn ($query) => $query->where('school_class_id', $student->school_class_id))
            ->when(!$student->school_class_id && $student->class, fn ($query) => $query->whereHas('schoolClass', fn ($classQuery) => $classQuery->where('name', $student->class)))
            ->when(!$student->school_class_id && !$student->class, fn ($query) => $query->whereRaw('1 = 0'))
            ->where('status', 'submitted')
            ->latest('month')
            ->get();

        $todayTasks = $planners
            ->flatMap->days
            ->filter(fn ($day) => $day->plan_date->isSameDay(Carbon::today()))
            ->filter(fn ($day) => $day->hasContent());

        return view('student.monthly-planners.index', compact('student', 'planners', 'todayTasks'));
    }

    public function show(MonthlyPlanner $monthlyPlanner)
    {
        $student = Student::where('user_id', Auth::id())->firstOrFail();

        abort_unless(
            $monthlyPlanner->status === 'submitted'
                && ($student->school_class_id === $monthlyPlanner->school_class_id
                    || $student->class === $monthlyPlanner->schoolClass?->name),
            403
        );

        $monthlyPlanner->load(['schoolClass', 'subject', 'days']);

        return view('student.monthly-planners.show', ['planner' => $monthlyPlanner]);
    }
}
