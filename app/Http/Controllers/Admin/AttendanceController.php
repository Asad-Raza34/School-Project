<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Student;
use App\Models\Attendance;
use App\Notifications\SystemModuleNotification;

class AttendanceController extends Controller
{
    // ✅ Show Attendance Page
    public function create()
    {
        $students = Student::all();
        $today = date('Y-m-d');

        // Already marked attendance (for UI control)
        $existingAttendance = Attendance::where('date', $today)->pluck('student_id')->toArray();

        return view('admin.attendance', compact('students', 'existingAttendance'));
    }

    // ✅ Store Attendance
    public function store(Request $request)
    {
        $today = date('Y-m-d');

        foreach ($request->attendance as $student_id => $status) {

            // 🔒 Check: already marked today?
            $exists = Attendance::where('student_id', $student_id)
                ->where('date', $today)
                ->exists();

            if (!$exists) {
                $attendance = Attendance::create([
                    'student_id' => $student_id,
                    'date' => $today,
                    'status' => $status,
                ]);

                $student = Student::with('parent')->find($student_id);
                $student?->parent?->notify(new SystemModuleNotification(
                    $status === 'absent' ? 'Child Absent' : 'Attendance Updated',
                    $student->name.' was marked '.$status.' on '.$today.'.',
                    'attendance',
                    $status === 'absent' ? 'child_absent' : 'attendance_updated',
                    ['attendance_id' => $attendance->id, 'student_id' => $student->id]
                ));
            }
        }

        return back()->with('success', 'Attendance Saved Successfully');
    }
}
