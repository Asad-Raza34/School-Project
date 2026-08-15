<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Homework;
use App\Models\Student;
use App\Notifications\SystemModuleNotification;

class HomeworkController extends Controller
{
    public function create()
    {
        return view('admin.add-homework');
    }

    public function store(Request $request)
    {
        $request->validate([
            'class' => 'required',
            'subject' => 'required',
            'description' => 'required',
            'date' => 'required'
        ]);

        $homework = Homework::create($request->only(['class', 'subject', 'description', 'date']));

        $this->notifyHomeworkAudience($homework);

        return back()->with('success', 'Homework Added');
    }

    private function notifyHomeworkAudience(Homework $homework): void
    {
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
    }
}
