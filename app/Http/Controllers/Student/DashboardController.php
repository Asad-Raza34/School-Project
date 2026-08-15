<?php

namespace App\Http\Controllers\Student;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use App\Models\Student;
use App\Models\Homework;
use App\Models\MonthlyPlanner;
use Carbon\Carbon;

class DashboardController extends Controller
{
    // ✅ Student Dashboard
    public function index()
    {
        $student = Student::where('user_id', Auth::id())->first();

        // ✅ Agar student exist nahi karta
        if (!$student) {

            return view('student.dashboard', [
                'attendances' => collect(),
                'homeworks'   => collect(),
                'currentMonthPlanners' => collect(),
                'todayPlannerTasks' => collect(),
            ]);
        }

        // ✅ Attendance Fetch
        $attendances = $student->attendances()
            ->latest()
            ->get();

        // ✅ Homework Fetch (Class Wise)
    $homeworks = Homework::where('class', $student->class)
        ->latest()
        ->get();

    $currentMonthPlanners = MonthlyPlanner::with(['subject', 'schoolClass', 'days'])
        ->where('status', 'submitted')
        ->whereDate('month', Carbon::now()->startOfMonth())
        ->where(function ($query) use ($student) {
            $query->where('school_class_id', $student->school_class_id)
                ->orWhereHas('schoolClass', fn ($classQuery) => $classQuery->where('name', $student->class));
        })
        ->get();

    $todayPlannerTasks = $currentMonthPlanners
        ->flatMap->days
        ->filter(fn ($day) => $day->plan_date->isSameDay(Carbon::today()))
        ->filter(fn ($day) => $day->hasContent());

    return view('student.dashboard', compact(
        'attendances',
        'homeworks',
        'currentMonthPlanners',
        'todayPlannerTasks'
    ));
}

    // ✅ Separate Attendance Page
    public function attendance()
    {
        $student = Student::where('user_id', Auth::id())->first();

        if (!$student) {

            return view('student.attendance', [
                'attendances' => collect()
            ]);
        }

        $attendances = $student->attendances()
            ->latest()
            ->get();

        return view('student.attendance', compact('attendances'));
    }

    public function homework()
{
    $student = Student::where('user_id', Auth::id())->first();

    if (!$student) {

        return view('student.homework', [
            'homeworks' => collect()
        ]);
    }

    $homeworks = Homework::where('class', $student->class)
        ->latest()
        ->get();

    return view('student.homework', compact('homeworks'));
}

    public function results()
{
        $student = \App\Models\Student::where('user_id', \Auth::id())->first();

        if (!$student) {
            return view('student.results', [
                'results' => collect()
            ]);
        }

        $results = \App\Models\TestMark::where('student_id', $student->id)
            ->latest()
            ->get();

        return view('student.results', compact('results', 'student'));
}
}
