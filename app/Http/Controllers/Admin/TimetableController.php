<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\SchoolClass;
use App\Models\Student;
use App\Models\SubstituteAssignment;
use App\Models\Subject;
use App\Models\Teacher;
use App\Models\TeacherAbsence;
use App\Models\TimetableEntry;
use App\Notifications\SystemModuleNotification;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class TimetableController extends Controller
{
    public function index(Request $request)
    {
        $classes = SchoolClass::orderBy('name')->get();
        $selectedClass = $request->input('school_class_id', $classes->first()?->id);

        $entries = TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
            ->when($selectedClass, fn ($query) => $query->where('school_class_id', $selectedClass))
            ->orderByRaw("FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')")
            ->orderBy('starts_at')
            ->get();

        $masterEntries = TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
            ->orderByRaw("FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')")
            ->orderBy('starts_at')
            ->get();

        $teacherAvailability = Teacher::withCount('assignments')->orderBy('name')->get();
        $classAvailability = SchoolClass::withCount('timetableEntries')->orderBy('name')->get();
        $conflicts = $this->conflicts();
        $substitutions = SubstituteAssignment::with(['timetableEntry.subject', 'timetableEntry.schoolClass', 'absentTeacher', 'substituteTeacher'])
            ->latest('assignment_date')
            ->limit(10)
            ->get();

        return view('admin.timetable.index', compact(
            'classes',
            'selectedClass',
            'entries',
            'masterEntries',
            'teacherAvailability',
            'classAvailability',
            'conflicts',
            'substitutions'
        ));
    }

    public function create()
    {
        return view('admin.timetable.create', [
            'classes' => SchoolClass::orderBy('name')->get(),
            'subjects' => Subject::orderBy('name')->get(),
            'teachers' => Teacher::orderBy('name')->get(),
            'days' => $this->days(),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $this->validateEntry($request);

        $this->ensureNoConflicts($validated);
        $entry = TimetableEntry::create($this->normalizeEntry($validated));
        $this->notifyTimetableAudience($entry, 'Timetable Updated', 'A new timetable period was added.');

        return redirect('/admin/timetable')->with('success', 'Timetable entry added.');
    }

    public function edit(TimetableEntry $entry)
    {
        return view('admin.timetable.edit', [
            'entry' => $entry,
            'classes' => SchoolClass::orderBy('name')->get(),
            'subjects' => Subject::orderBy('name')->get(),
            'teachers' => Teacher::orderBy('name')->get(),
            'days' => $this->days(),
        ]);
    }

    public function update(Request $request, TimetableEntry $entry)
    {
        $validated = $this->validateEntry($request);
        $this->ensureNoConflicts($validated, $entry);
        $entry->update($this->normalizeEntry($validated));
        $this->notifyTimetableAudience($entry, 'Timetable Updated', 'A timetable period was updated.');

        return redirect('/admin/timetable')->with('success', 'Timetable entry updated.');
    }

    public function destroy(TimetableEntry $entry)
    {
        $this->notifyTimetableAudience($entry, 'Timetable Updated', 'A timetable period was removed.');
        $entry->delete();

        return back()->with('success', 'Timetable entry deleted.');
    }

    public function substituteForm()
    {
        return view('admin.timetable.substitute', [
            'teachers' => Teacher::orderBy('name')->get(),
            'entries' => TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
                ->orderByRaw("FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')")
                ->orderBy('starts_at')
                ->get(),
        ]);
    }

    public function storeSubstitute(Request $request)
    {
        $data = $request->validate([
            'timetable_entry_id' => ['required', 'exists:timetable_entries,id'],
            'absent_teacher_id' => ['required', 'exists:teachers,id'],
            'substitute_teacher_id' => ['required', 'exists:teachers,id', 'different:absent_teacher_id'],
            'assignment_date' => ['required', 'date'],
            'reason' => ['nullable', 'string', 'max:255'],
            'notes' => ['nullable', 'string'],
        ]);

        $entry = TimetableEntry::with(['schoolClass.students.user', 'subject', 'teacher'])->findOrFail($data['timetable_entry_id']);
        $date = Carbon::parse($data['assignment_date']);

        abort_unless($entry->day_of_week === $date->format('l'), 422, 'Assignment date must match the timetable day.');

        $conflict = TimetableEntry::where('teacher_id', $data['substitute_teacher_id'])
            ->where('day_of_week', $entry->day_of_week)
            ->where('id', '!=', $entry->id)
            ->where('starts_at', '<', $entry->ends_at)
            ->where('ends_at', '>', $entry->starts_at)
            ->exists();

        if ($conflict) {
            throw ValidationException::withMessages([
                'substitute_teacher_id' => 'The substitute teacher already has a class during this period.',
            ]);
        }

        TeacherAbsence::updateOrCreate(
            ['teacher_id' => $data['absent_teacher_id'], 'absence_date' => $date->toDateString()],
            ['reason' => $data['reason'] ?? null, 'reported_by' => auth()->id()]
        );

        $assignment = SubstituteAssignment::updateOrCreate(
            ['timetable_entry_id' => $entry->id, 'assignment_date' => $date->toDateString()],
            [
                'absent_teacher_id' => $data['absent_teacher_id'],
                'substitute_teacher_id' => $data['substitute_teacher_id'],
                'notes' => $data['notes'] ?? null,
                'assigned_by' => auth()->id(),
                'notified_at' => now(),
            ]
        );

        $substitute = Teacher::with('user')->find($data['substitute_teacher_id']);
        $absent = Teacher::find($data['absent_teacher_id']);
        $description = 'Substitute class assigned for '.$entry->schoolClass?->name.' '.$entry->subject?->name.' on '.$date->format('M d').'.';

        $substitute?->user?->notify(new SystemModuleNotification(
            'Substitute Class Assigned',
            $description,
            'timetable',
            'substitute_class_assigned',
            ['substitute_assignment_id' => $assignment->id, 'timetable_entry_id' => $entry->id]
        ));

        Student::with('user')
            ->where('school_class_id', $entry->school_class_id)
            ->orWhere('class', $entry->schoolClass?->name)
            ->get()
            ->each(fn (Student $student) => $student->user?->notify(new SystemModuleNotification(
                'Teacher Substitution',
                ($substitute?->name ?: 'A substitute teacher').' will take '.$entry->subject?->name.' instead of '.($absent?->name ?: 'your teacher').'.',
                'timetable',
                'teacher_substitution',
                ['substitute_assignment_id' => $assignment->id, 'timetable_entry_id' => $entry->id]
            )));

        return redirect('/admin/timetable')->with('success', 'Substitute teacher assigned and notifications sent.');
    }

    private function validateEntry(Request $request): array
    {
        return $request->validate([
            'school_class_id' => ['required', 'exists:school_classes,id'],
            'subject_id' => ['required', 'exists:subjects,id'],
            'teacher_id' => ['nullable', 'exists:teachers,id'],
            'day_of_week' => ['required', 'in:' . implode(',', $this->days())],
            'period_number' => ['required', 'integer', 'min:1', 'max:12'],
            'starts_at' => ['required', 'date_format:H:i'],
            'ends_at' => ['required', 'date_format:H:i', 'after:starts_at'],
            'room' => ['nullable', 'string', 'max:100'],
            'room_number' => ['nullable', 'string', 'max:100'],
            'effective_from' => ['nullable', 'date'],
            'effective_until' => ['nullable', 'date', 'after_or_equal:effective_from'],
        ]);
    }

    private function ensureNoConflicts(array $data, ?TimetableEntry $ignore = null): void
    {
        $teacherConflict = TimetableEntry::where('day_of_week', $data['day_of_week'])
            ->where('starts_at', '<', $data['ends_at'])
            ->where('ends_at', '>', $data['starts_at'])
            ->when($ignore, fn ($query) => $query->where('id', '!=', $ignore->id))
            ->when($data['teacher_id'] ?? null, fn ($query) => $query->where('teacher_id', $data['teacher_id']))
            ->when(!($data['teacher_id'] ?? null), fn ($query) => $query->whereRaw('1 = 0'))
            ->exists();

        $classConflict = TimetableEntry::where('day_of_week', $data['day_of_week'])
            ->where('school_class_id', $data['school_class_id'])
            ->where('starts_at', '<', $data['ends_at'])
            ->where('ends_at', '>', $data['starts_at'])
            ->when($ignore, fn ($query) => $query->where('id', '!=', $ignore->id))
            ->exists();

        $periodConflict = TimetableEntry::where('day_of_week', $data['day_of_week'])
            ->where('school_class_id', $data['school_class_id'])
            ->where('period_number', $data['period_number'])
            ->when($ignore, fn ($query) => $query->where('id', '!=', $ignore->id))
            ->exists();

        $messages = [];

        if ($teacherConflict) {
            $messages['teacher_id'] = 'This teacher is already assigned to another class during this time.';
        }

        if ($classConflict || $periodConflict) {
            $messages['school_class_id'] = 'This class already has a teacher assigned during this period.';
        }

        if ($messages) {
            throw ValidationException::withMessages($messages);
        }
    }

    private function normalizeEntry(array $data): array
    {
        if (blank($data['room_number'] ?? null) && filled($data['room'] ?? null)) {
            $data['room_number'] = $data['room'];
        }

        if (blank($data['room'] ?? null) && filled($data['room_number'] ?? null)) {
            $data['room'] = $data['room_number'];
        }

        return $data;
    }

    private function conflicts()
    {
        return TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
            ->get()
            ->flatMap(function (TimetableEntry $entry) {
                $sameTime = TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
                    ->where('id', '!=', $entry->id)
                    ->where('day_of_week', $entry->day_of_week)
                    ->where('starts_at', '<', $entry->ends_at)
                    ->where('ends_at', '>', $entry->starts_at)
                    ->where(function ($query) use ($entry) {
                        $query->where('school_class_id', $entry->school_class_id)
                            ->when($entry->teacher_id, fn ($inner) => $inner->orWhere('teacher_id', $entry->teacher_id));
                    })
                    ->get();

                return $sameTime->map(fn ($conflict) => compact('entry', 'conflict'));
            })
            ->take(10);
    }

    private function notifyTimetableAudience(TimetableEntry $entry, string $title, string $description): void
    {
        $entry->loadMissing(['schoolClass', 'subject']);

        Student::with('user')
            ->where('school_class_id', $entry->school_class_id)
            ->orWhere('class', $entry->schoolClass?->name)
            ->get()
            ->each(fn (Student $student) => $student->user?->notify(new SystemModuleNotification(
                $title,
                $description.' '.$entry->day_of_week.' '.substr($entry->starts_at, 0, 5).' '.$entry->subject?->name.'.',
                'timetable',
                'timetable_updated',
                ['timetable_entry_id' => $entry->id]
            )));
    }

    private function days(): array
    {
        return ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    }
}
