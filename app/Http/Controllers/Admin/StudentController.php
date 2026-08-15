<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\Student;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\Rule;

class StudentController extends Controller
{
    public function create()
    {
        return view('admin.add-student');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'unique:users,email'],
            'class' => ['required', 'string', 'max:255'],
            'roll_number' => ['required', 'string', 'unique:students,roll_number'],
        ]);

        $defaultPassword = '12345678';
        $schoolClass = SchoolClass::firstOrCreate(['name' => trim($validated['class'])]);

        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($defaultPassword),
        ]);

        $user->assignRole('student');

        Student::create([
            'user_id' => $user->id,
            'name' => $validated['name'],
            'email' => $validated['email'],
            'class' => $validated['class'],
            'school_class_id' => $schoolClass->id,
            'roll_number' => $validated['roll_number'],
            'link_code' => strtoupper(Str::random(6)),
        ]);

        return redirect('/students')->with('success', 'Student added. Default Password: 12345678');
    }

    public function index()
    {
        $students = Student::latest()->get();

        return view('admin.students', compact('students'));
    }

    public function destroy($id)
    {
        Student::findOrFail($id)->delete();

        return back()->with('success', 'Student deleted successfully');
    }

    public function edit($id)
    {
        $student = Student::findOrFail($id);

        return view('admin.edit-student', compact('student'));
    }

    public function update(Request $request, $id)
    {
        $student = Student::findOrFail($id);

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', Rule::unique('users', 'email')->ignore($student->user_id)],
            'class' => ['required', 'string', 'max:255'],
            'roll_number' => ['required', 'string', Rule::unique('students', 'roll_number')->ignore($student->id)],
        ]);

        $schoolClass = SchoolClass::firstOrCreate(['name' => trim($validated['class'])]);

        $student->update([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'class' => $validated['class'],
            'school_class_id' => $schoolClass->id,
            'roll_number' => $validated['roll_number'],
        ]);

        if ($student->user_id) {
            User::where('id', $student->user_id)->update([
                'name' => $validated['name'],
                'email' => $validated['email'],
            ]);
        }

        return redirect('/students')->with('success', 'Student updated successfully');
    }
}
