<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\Homework;
use App\Models\Student;
use App\Notifications\SystemModuleNotification;
use Illuminate\Http\Request;

class HomeworkController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index()
    {
        $teacherProfile = $this->teacherProfile();
        $classNames = $this->assignedClassNames($teacherProfile);
        $subjectNames = $this->assignedSubjectNames($teacherProfile);
        $homeworks = Homework::whereIn('class', $classNames)->latest()->paginate(15);

        return view('teacher.homework', compact('classNames', 'subjectNames', 'homeworks'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'class' => ['required', 'string'],
            'subject' => ['required', 'string', 'max:255'],
            'description' => ['required', 'string'],
            'date' => ['required', 'date'],
        ]);

        $teacherProfile = $this->teacherProfile();
        $this->abortUnlessClassAssigned($validated['class'], $teacherProfile);
        $this->abortUnlessSubjectAssigned($validated['subject'], $teacherProfile);

        $homework = Homework::create([
            'teacher_id' => $teacherProfile?->id,
            'class' => $validated['class'],
            'subject' => $validated['subject'],
            'description' => $validated['description'],
            'date' => $validated['date'],
        ]);

        Student::with(['user', 'parent'])
            ->where('class', $homework->class)
            ->get()
            ->each(function (Student $student) use ($homework) {
                $student->user?->notify(new SystemModuleNotification(
                    'Homework Assigned',
                    $homework->subject.': '.$homework->description,
                    'homework',
                    'homework_assigned',
                    ['homework_id' => $homework->id]
                ));

                $student->parent?->notify(new SystemModuleNotification(
                    'Homework Assigned',
                    $student->name.' received homework for '.$homework->subject.'.',
                    'homework',
                    'parent_homework_assigned',
                    ['homework_id' => $homework->id, 'student_id' => $student->id]
                ));
            });

        return back()->with('success', 'Homework uploaded for assigned class.');
    }
}
