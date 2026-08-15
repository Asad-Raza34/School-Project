<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\Subject;
use App\Models\Teacher;
use App\Models\TeacherAssignment;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class TeacherController extends Controller
{
    public function index(Request $request)
    {
        $teachers = Teacher::with(['schoolClass', 'subjectModel', 'assignments.schoolClass', 'assignments.subject'])
            ->when($request->filled('search'), function ($query) use ($request) {
                $search = $request->string('search');

                $query->where(function ($query) use ($search) {
                    $query->where('name', 'like', "%{$search}%")
                        ->orWhere('email', 'like', "%{$search}%")
                        ->orWhere('phone', 'like', "%{$search}%");
                });
            })
            ->when($request->filled('class'), fn ($query) => $query->where('class_assigned', $request->class))
            ->when($request->filled('subject'), fn ($query) => $query->where('subject', $request->subject))
            ->latest()
            ->paginate(15)
            ->withQueryString();

        $classes = SchoolClass::orderBy('name')->get();
        $subjects = Subject::orderBy('name')->get();

        return view('admin.teachers.index', compact('teachers', 'classes', 'subjects'));
    }

    public function create()
    {
        $classes = SchoolClass::orderBy('name')->get();
        $subjects = Subject::orderBy('name')->get();

        return view('admin.teachers.create', compact('classes', 'subjects'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'max:255', 'unique:users,email', 'unique:teachers,email'],
            'phone' => ['nullable', 'string', 'max:50'],
            'school_class_id' => ['nullable', 'exists:school_classes,id'],
            'new_class_name' => ['nullable', 'string', 'max:255', 'required_without:school_class_id'],
            'subject_id' => ['nullable', 'exists:subjects,id'],
            'new_subject_name' => ['nullable', 'string', 'max:255', 'required_without:subject_id'],
            'password' => ['required', 'string', 'min:6'],
        ]);

        $schoolClass = $this->resolveSchoolClass($validated);
        $subject = $this->resolveSubject($validated);

        $user = User::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'password' => Hash::make($validated['password']),
        ]);

        $user->assignRole('teacher');

        $teacher = Teacher::create([
            'user_id' => $user->id,
            'school_class_id' => $schoolClass->id,
            'subject_id' => $subject->id,
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'] ?? null,
            'subject' => $subject->name,
            'class_assigned' => $schoolClass->name,
        ]);

        $this->syncAssignment($teacher, $schoolClass->id, $subject->id);

        return redirect('/teachers')->with('success', 'Teacher added successfully.');
    }

    public function edit($id)
    {
        $teacher = Teacher::with(['schoolClass', 'subjectModel'])->findOrFail($id);
        $classes = SchoolClass::orderBy('name')->get();
        $subjects = Subject::orderBy('name')->get();

        return view('admin.teachers.edit', compact('teacher', 'classes', 'subjects'));
    }

    public function update(Request $request, $id)
    {
        $teacher = Teacher::findOrFail($id);

        $validated = $request->validate([
            'name' => ['required', 'string', 'max:255'],
            'email' => [
                'required',
                'email',
                'max:255',
                Rule::unique('users', 'email')->ignore($teacher->user_id),
                Rule::unique('teachers', 'email')->ignore($teacher->id),
            ],
            'phone' => ['nullable', 'string', 'max:50'],
            'school_class_id' => ['nullable', 'exists:school_classes,id'],
            'new_class_name' => ['nullable', 'string', 'max:255', 'required_without:school_class_id'],
            'subject_id' => ['nullable', 'exists:subjects,id'],
            'new_subject_name' => ['nullable', 'string', 'max:255', 'required_without:subject_id'],
        ]);

        $schoolClass = $this->resolveSchoolClass($validated);
        $subject = $this->resolveSubject($validated);

        $teacher->update([
            'school_class_id' => $schoolClass->id,
            'subject_id' => $subject->id,
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'] ?? null,
            'subject' => $subject->name,
            'class_assigned' => $schoolClass->name,
        ]);

        $teacher->user?->update([
            'name' => $validated['name'],
            'email' => $validated['email'],
        ]);

        $this->syncAssignment($teacher, $schoolClass->id, $subject->id);

        return redirect('/teachers')->with('success', 'Teacher updated successfully.');
    }

    public function destroy($id)
    {
        $teacher = Teacher::with('user')->findOrFail($id);
        $user = $teacher->user;

        $teacher->delete();
        $user?->delete();

        return back()->with('success', 'Teacher deleted successfully.');
    }

    private function resolveSchoolClass(array $data): SchoolClass
    {
        if (!empty($data['school_class_id'])) {
            return SchoolClass::findOrFail($data['school_class_id']);
        }

        return SchoolClass::firstOrCreate([
            'name' => trim($data['new_class_name']),
        ]);
    }

    private function resolveSubject(array $data): Subject
    {
        if (!empty($data['subject_id'])) {
            return Subject::findOrFail($data['subject_id']);
        }

        return Subject::firstOrCreate([
            'name' => trim($data['new_subject_name']),
        ]);
    }

    private function syncAssignment(Teacher $teacher, int $classId, int $subjectId): void
    {
        TeacherAssignment::updateOrCreate(
            [
                'teacher_id' => $teacher->id,
                'school_class_id' => $classId,
                'subject_id' => $subjectId,
            ],
            []
        );

        $teacher->assignments()
            ->where(function ($query) use ($classId, $subjectId) {
                $query->where('school_class_id', '!=', $classId)
                    ->orWhere('subject_id', '!=', $subjectId);
            })
            ->delete();
    }
}
