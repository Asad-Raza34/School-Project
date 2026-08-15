<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\Attendance;
use Illuminate\Http\Request;

class AttendanceController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index(Request $request)
    {
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);
        $selectedClass = $request->input('class', $classNames->first());
        $date = $request->input('date', now()->toDateString());

        if ($selectedClass) {
            $this->abortUnlessClassAssigned($selectedClass, $teacherProfile);
        }

        $students = $selectedClass
            ? $this->assignedStudentsQuery($teacherProfile)->where('class', $selectedClass)->orderBy('name')->get()
            : collect();

        $existingAttendance = Attendance::where('date', $date)
            ->whereIn('student_id', $students->pluck('id'))
            ->get()
            ->keyBy('student_id');

        $records = Attendance::with('student')
            ->whereHas('student', fn ($query) => $query->whereIn('class', $classNames))
            ->latest()
            ->paginate(20);

        return view('teacher.attendance', compact(
            'classNames',
            'selectedClass',
            'date',
            'students',
            'existingAttendance',
            'records'
        ));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'class' => ['required', 'string'],
            'date' => ['required', 'date'],
            'attendance' => ['required', 'array'],
            'attendance.*' => ['required', 'in:present,absent'],
        ]);

        $teacherProfile = $this->teacherProfile();
        $this->abortUnlessClassAssigned($validated['class'], $teacherProfile);

        $students = $this->assignedStudentsQuery($teacherProfile)
            ->where('class', $validated['class'])
            ->pluck('id');

        foreach ($validated['attendance'] as $studentId => $status) {
            abort_unless($students->contains((int) $studentId), 403, 'Invalid student for this class.');

            Attendance::updateOrCreate(
                [
                    'student_id' => $studentId,
                    'date' => $validated['date'],
                ],
                [
                    'teacher_id' => $teacherProfile?->id,
                    'marked_by' => auth()->id(),
                    'status' => $status,
                ]
            );
        }

        return back()->with('success', 'Attendance saved for assigned class.');
    }
}
