<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\Attendance;
use App\Models\Homework;
use App\Models\MonthlyPlanner;
use App\Models\TestMark;
use Carbon\Carbon;

class DashboardController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index()
    {
        $teacher = auth()->user();
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);
        $subjectNames = $this->assignedSubjectNames($teacherProfile);

        $students = $this->assignedStudentsQuery($teacherProfile)
            ->orderBy('class')
            ->orderBy('name')
            ->get();

        $recentAttendance = Attendance::with('student')
            ->whereHas('student', fn ($query) => $query->whereIn('class', $classNames))
            ->latest()
            ->limit(10)
            ->get();

        $recentHomework = Homework::whereIn('class', $classNames)
            ->latest()
            ->limit(8)
            ->get();

        $recentResults = TestMark::with('student')
            ->whereHas('student', fn ($query) => $query->whereIn('class', $classNames))
            ->latest()
            ->limit(8)
            ->get();

        $plannerQuery = MonthlyPlanner::with(['schoolClass', 'subject', 'days'])
            ->where('teacher_id', $teacherProfile?->id);

        $currentMonthPlanners = (clone $plannerQuery)
            ->whereDate('month', Carbon::now()->startOfMonth())
            ->get();

        $plannerProgress = (int) round($currentMonthPlanners->avg('completion_percent') ?: 0);
        $pendingPlannerCount = (clone $plannerQuery)->where('status', 'draft')->count();

        return view('teacher.dashboard', compact(
            'teacher',
            'teacherProfile',
            'classNames',
            'subjectNames',
            'students',
            'recentAttendance',
            'recentHomework',
            'recentResults',
            'currentMonthPlanners',
            'plannerProgress',
            'pendingPlannerCount'
        ));
    }

    public function students()
    {
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);
        $students = $this->assignedStudentsQuery($teacherProfile)
            ->with(['attendances' => fn ($query) => $query->latest()->limit(3), 'testMarks'])
            ->orderBy('class')
            ->orderBy('name')
            ->paginate(20);

        return view('teacher.students', compact('students', 'classNames'));
    }
}
