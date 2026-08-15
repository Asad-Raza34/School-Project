<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\TestMark;
use App\Models\Student;
use App\Notifications\SystemModuleNotification;

class TestMarkController extends Controller
{
    // =========================
    // SHOW FORM
    // =========================

    public function create()
    {
        $students = Student::all();

        return view('admin.add-test-mark', compact('students'));
    }

    // =========================
    // STORE DATA
    // =========================

    public function store(Request $request)
    {
        $request->validate([
            'student_id' => 'required',
            'subject' => 'required',
            'marks' => 'required|numeric',
            'total_marks' => 'required|numeric',
            'date' => 'required',
        ]);

        $mark = TestMark::create([
            'student_id' => $request->student_id,
            'subject' => $request->subject,
            'marks' => $request->marks,
            'total_marks' => $request->total_marks,
            'date' => $request->date,
        ]);

        $student = Student::with(['user', 'parent'])->find($request->student_id);
        $student?->user?->notify(new SystemModuleNotification(
            'New Result',
            $mark->subject.': '.$mark->marks.'/'.$mark->total_marks,
            'results',
            'new_result',
            ['test_mark_id' => $mark->id]
        ));
        $student?->parent?->notify(new SystemModuleNotification(
            'New Result',
            $student->name.' received a new result for '.$mark->subject.'.',
            'results',
            'parent_new_result',
            ['test_mark_id' => $mark->id, 'student_id' => $student->id]
        ));

        return redirect('/test-marks')
            ->with('success', 'Test marks added successfully');
    }

    // =========================
    // VIEW ALL RESULTS
    // =========================

    public function index()
    {
        $marks = TestMark::with('student')
            ->latest()
            ->get();

        return view('admin.test-marks', compact('marks'));
    }

    // =========================
    // EDIT FORM
    // =========================

    public function edit($id)
    {
        $mark = TestMark::findOrFail($id);

        $students = Student::all();

        return view('admin.edit-test-mark', compact('mark', 'students'));
    }

    // =========================
    // UPDATE RESULT
    // =========================

public function update(Request $request, $id)
{
    $request->validate([
        'student_id' => 'required',
        'subject' => 'required',
        'marks' => 'required',
        'total_marks' => 'required',
        'date' => 'required|date',
    ]);

    $mark = TestMark::findOrFail($id);

    $mark->update([
        'student_id' => $request->student_id,
        'subject' => $request->subject,
        'marks' => $request->marks,
        'total_marks' => $request->total_marks,
        'date' => $request->date,
    ]);

    return redirect('/test-marks')
        ->with('success', 'Result Updated Successfully');
}

    // =========================
    // DELETE RESULT
    // =========================

    public function destroy($id)
    {
        $mark = TestMark::findOrFail($id);

        $mark->delete();

        return back()->with('success', 'Result deleted successfully');
    }
}
