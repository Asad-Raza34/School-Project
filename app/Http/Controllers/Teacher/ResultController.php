<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\TestMark;
use App\Notifications\SystemModuleNotification;
use Illuminate\Http\Request;

class ResultController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index()
    {
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);
        $subjectNames = $this->assignedSubjectNames($teacherProfile);
        $students = $this->assignedStudentsQuery($teacherProfile)->orderBy('class')->orderBy('name')->get();

        $marks = TestMark::with('student')
            ->whereHas('student', fn ($query) => $query->whereIn('class', $classNames))
            ->latest()
            ->paginate(15);

        return view('teacher.marks', compact('classNames', 'subjectNames', 'students', 'marks'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'student_id' => ['required', 'exists:students,id'],
            'subject' => ['required', 'string', 'max:255'],
            'marks' => ['required', 'numeric', 'min:0'],
            'total_marks' => ['required', 'numeric', 'min:1'],
            'date' => ['required', 'date'],
        ]);

        $teacherProfile = $this->teacherProfile();
        $student = $this->assignedStudentsQuery($teacherProfile)->findOrFail($validated['student_id']);
        $this->abortUnlessClassAssigned($student->class, $teacherProfile);
        $this->abortUnlessSubjectAssigned($validated['subject'], $teacherProfile);

        abort_if($validated['marks'] > $validated['total_marks'], 422, 'Marks cannot be greater than total marks.');

        $mark = TestMark::create([
            'student_id' => $student->id,
            'teacher_id' => $teacherProfile?->id,
            'subject' => $validated['subject'],
            'marks' => $validated['marks'],
            'total_marks' => $validated['total_marks'],
            'date' => $validated['date'],
        ]);

        $student->user?->notify(new SystemModuleNotification(
            'New Result',
            $mark->subject.': '.$mark->marks.'/'.$mark->total_marks,
            'results',
            'new_result',
            ['test_mark_id' => $mark->id]
        ));

        $student->parent?->notify(new SystemModuleNotification(
            'New Result',
            $student->name.' received a new result for '.$mark->subject.'.',
            'results',
            'parent_new_result',
            ['test_mark_id' => $mark->id, 'student_id' => $student->id]
        ));

        return back()->with('success', 'Result uploaded for assigned student.');
    }
}
