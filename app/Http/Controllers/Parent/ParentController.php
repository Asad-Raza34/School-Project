<?php

namespace App\Http\Controllers\Parent;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Student;
use Illuminate\Support\Facades\Auth;
use App\Models\Homework;
use App\Models\MonthlyPlanner;
use Carbon\Carbon;


class ParentController extends Controller
{
    // ✅ Dashboard (WITH ATTENDANCE)
    public function dashboard()
    {
        $children = Auth::user()
            ->children()
            ->with('attendances') // 🔥 IMPORTANT
            ->get();

        $classIds = $children->pluck('school_class_id')->filter()->unique();
        $classNames = $children->pluck('class')->filter()->unique();

        $currentMonthPlanners = MonthlyPlanner::with(['subject', 'schoolClass', 'days'])
            ->where('status', 'submitted')
            ->whereDate('month', Carbon::now()->startOfMonth())
            ->where(function ($query) use ($classIds, $classNames) {
                if ($classIds->isEmpty() && $classNames->isEmpty()) {
                    $query->whereRaw('1 = 0');
                    return;
                }

                $query->when($classIds->isNotEmpty(), fn ($inner) => $inner->whereIn('school_class_id', $classIds))
                    ->when($classNames->isNotEmpty(), fn ($inner) => $inner->orWhereHas('schoolClass', fn ($classQuery) => $classQuery->whereIn('name', $classNames)));
            })
            ->get();

        $todayPlannerTasks = $currentMonthPlanners
            ->flatMap->days
            ->filter(fn ($day) => $day->plan_date->isSameDay(Carbon::today()))
            ->filter(fn ($day) => $day->hasContent());

        return view('parent.dashboard', compact('children', 'currentMonthPlanners', 'todayPlannerTasks'));
    }

    // ✅ Link Student
    public function linkStudent(Request $request)
{
    $request->validate([
        'link_code' => 'required'
    ]);

    // 🔍 Student find
    $student = Student::where('link_code', $request->link_code)->first();

    // ❌ Invalid code
    if (!$student) {
        return back()->with('error', 'Invalid Code');
    }

    // 🔥 YAHAN ADD KARNA HAI (IMPORTANT)
    if ($student->parent_id) {
        return back()->with('error', 'Already linked');
    }

    // ✅ LINK
    $student->parent_id = Auth::id();
    $student->save();

    return redirect('/parent/dashboard')
    ->with('success', 'Student successfully linked!');
}
    // ✅ Separate Attendance Page
    public function attendance($id)
    {
        $student = Student::where('id', $id)
            ->where('parent_id', Auth::id()) // 🔒 Security
            ->firstOrFail();

        $attendances = $student->attendances;

        return view('parent.attendance', compact('student', 'attendances'));
    }
    public function myAttendance()
{
    // 🔥 Parent ka pehla child
    $student = Auth::user()->children()->first();

    if (!$student) {
        return back()->with('error', 'No child linked');
    }

    $attendances = $student->attendances;

    return view('parent.attendance', compact('student', 'attendances'));
}

public function homework($id)
{
    // ✅ Sirf linked child access ho
    $student = Student::where('id', $id)
        ->where('parent_id', auth()->id())
        ->firstOrFail();

    // ✅ Student class ka homework fetch
    $homeworks = Homework::where('class', $student->class)
        ->latest()
        ->get();

    return view('parent.homework', compact(
        'student',
        'homeworks'
    ));
}

public function childHomework()
{
    $child = Auth::user()->children()->first();

    if (!$child) {
        return redirect('/parent/dashboard')
            ->with('error', 'No child linked');
    }

    $homeworks = \App\Models\Homework::where('class', $child->class)
        ->latest()
        ->get();

    return view('parent.homework', compact(
        'child',
        'homeworks'
    ));
}

public function childResults()
{
    $student = Student::where('parent_id', Auth::id())->first();

    if (!$student) {

        return view('parent.results', [
            'results' => collect(),
            'student' => null
        ]);
    }

    $results = \App\Models\TestMark::where('student_id', $student->id)
        ->latest()
        ->get();

    return view('parent.results', compact('results', 'student'));
}

}
