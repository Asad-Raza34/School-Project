<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Models\Notice;
use App\Models\SchoolClass;
use App\Models\Student;
use App\Models\User;
use App\Notifications\SystemModuleNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class NoticeController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index()
    {
        $user = Auth::user();
        $canManage = $user->hasAnyRole(['admin', 'super_admin', 'teacher']);

        $notices = Notice::with(['author', 'schoolClass'])
            ->when(!$canManage, function ($query) use ($user) {
                $query->current();

                if ($user->hasRole('student')) {
                    $student = Student::where('user_id', $user->id)->first();
                    $classId = $student?->school_class_id ?: SchoolClass::where('name', $student?->class)->value('id');

                    $query->where(function ($query) use ($classId) {
                        $query->where('target_type', 'school')
                            ->orWhere('school_class_id', $classId);
                    });
                } elseif ($user->hasRole('parent')) {
                    $classIds = $user->children()
                        ->pluck('school_class_id')
                        ->filter()
                        ->values();

                    $classNames = $user->children()->pluck('class')->filter();
                    $legacyClassIds = SchoolClass::whereIn('name', $classNames)->pluck('id');

                    $query->where(function ($query) use ($classIds, $legacyClassIds) {
                        $query->where('target_type', 'school')
                            ->orWhereIn('school_class_id', $classIds->merge($legacyClassIds)->unique());
                    });
                }
            })
            ->when($user->hasRole('teacher'), function ($query) {
                $classIds = SchoolClass::whereIn('name', $this->assignedClassNames())->pluck('id');

                $query->where(function ($query) use ($classIds) {
                    $query->where('target_type', 'school')
                        ->orWhere('user_id', Auth::id())
                        ->orWhereIn('school_class_id', $classIds);
                });
            })
            ->latest()
            ->paginate(15);

        return view('notices.index', compact('notices', 'canManage'));
    }

    public function create()
    {
        $user = Auth::user();
        $classes = $user->hasRole('teacher')
            ? SchoolClass::whereIn('name', $this->assignedClassNames())->orderBy('name')->get()
            : SchoolClass::orderBy('name')->get();

        return view('notices.create', compact('classes'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'target_type' => ['required', 'in:school,class'],
            'school_class_id' => ['nullable', 'required_if:target_type,class', 'exists:school_classes,id'],
            'title' => ['required', 'string', 'max:255'],
            'body' => ['required', 'string'],
            'starts_at' => ['nullable', 'date'],
            'ends_at' => ['nullable', 'date', 'after_or_equal:starts_at'],
        ]);

        if (Auth::user()->hasRole('teacher') && $validated['target_type'] === 'class') {
            $class = SchoolClass::findOrFail($validated['school_class_id']);
            $this->abortUnlessClassAssigned($class->name);
        }

        $notice = Notice::create([
            'user_id' => Auth::id(),
            'target_type' => $validated['target_type'],
            'school_class_id' => $validated['target_type'] === 'class' ? $validated['school_class_id'] : null,
            'title' => $validated['title'],
            'body' => $validated['body'],
            'starts_at' => $validated['starts_at'] ?? now(),
            'ends_at' => $validated['ends_at'] ?? null,
        ]);

        $this->notifyNoticeAudience($notice);

        return redirect('/notices')->with('success', 'Notice published.');
    }

    public function destroy(Notice $notice)
    {
        abort_unless(
            Auth::user()->hasAnyRole(['admin', 'super_admin']) || $notice->user_id === Auth::id(),
            403
        );

        $notice->delete();

        return back()->with('success', 'Notice deleted.');
    }

    private function notifyNoticeAudience(Notice $notice): void
    {
        $students = Student::with(['user', 'parent'])
            ->when($notice->target_type === 'class', function ($query) use ($notice) {
                $query->where('school_class_id', $notice->school_class_id)
                    ->orWhere('class', $notice->schoolClass?->name);
            })
            ->get();

        $students->each(function (Student $student) use ($notice) {
            $payload = [
                'notice_id' => $notice->id,
            ];

            $student->user?->notify(new SystemModuleNotification(
                'New Notice',
                $notice->title,
                'notices',
                'new_notice',
                $payload
            ));

            $student->parent?->notify(new SystemModuleNotification(
                'New Notice',
                $notice->title,
                'notices',
                'parent_new_notice',
                $payload + ['student_id' => $student->id]
            ));
        });

        if ($notice->target_type === 'school') {
            User::role(['teacher', 'admin', 'super_admin'])->get()->each->notify(new SystemModuleNotification(
                'New Notice',
                $notice->title,
                'notices',
                'new_notice',
                ['notice_id' => $notice->id]
            ));
        }
    }
}
