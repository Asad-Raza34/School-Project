<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Student;
use App\Models\Attendance;
use App\Models\SubstituteAssignment;
use App\Models\TimetableEntry;

class DashboardController extends Controller
{
    public function index()
    {
        $totalStudents = Student::count();

        $today = date('Y-m-d');

        $todayPresent = Attendance::where('date', $today)
            ->where('status', 'present')
            ->count();

        $todayAbsent = Attendance::where('date', $today)
            ->where('status', 'absent')
            ->count();

        $overallPercentage = 0;
        $masterTimetableCount = TimetableEntry::count();
        $substituteCount = SubstituteAssignment::whereDate('assignment_date', today())->count();
        $timetableConflictCount = TimetableEntry::query()
            ->whereNotNull('teacher_id')
            ->select('teacher_id', 'day_of_week', 'starts_at', 'ends_at')
            ->groupBy('teacher_id', 'day_of_week', 'starts_at', 'ends_at')
            ->havingRaw('COUNT(*) > 1')
            ->count();

        return view('admin.dashboard', compact(
            'totalStudents',
            'todayPresent',
            'todayAbsent',
            'overallPercentage',
            'masterTimetableCount',
            'substituteCount',
            'timetableConflictCount'
        ));
    }
}
