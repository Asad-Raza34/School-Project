<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Models\SchoolClass;
use App\Models\Student;
use App\Models\TimetableEntry;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;

class TimetableController extends Controller
{
    use ResolvesTeacherAssignments;

    public function assigned()
    {
        $user = Auth::user();

        if ($user->hasRole('teacher')) {
            $classIds = SchoolClass::whereIn('name', $this->assignedClassNames())->pluck('id');
        } else {
            $student = Student::where('user_id', $user->id)->first();
            $classIds = collect([$student?->school_class_id ?: SchoolClass::where('name', $student?->class)->value('id')])->filter();
        }

        $allEntries = TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
            ->whereIn('school_class_id', $classIds)
            ->orderByRaw("FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')")
            ->orderBy('starts_at')
            ->get();

        if ($user->hasRole('teacher')) {
            $teacherId = $this->teacherProfile()?->id;
            $allEntries = $teacherId
                ? TimetableEntry::with(['schoolClass', 'subject', 'teacher'])
                    ->where('teacher_id', $teacherId)
                    ->orderByRaw("FIELD(day_of_week, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')")
                    ->orderBy('starts_at')
                    ->get()
                : collect();
        }

        $entries = $allEntries->groupBy('day_of_week');
        $todayEntries = $allEntries->where('day_of_week', Carbon::now()->format('l'))->values();
        $now = Carbon::now()->format('H:i:s');
        $currentPeriod = $todayEntries->first(fn ($entry) => $entry->starts_at <= $now && $entry->ends_at >= $now);
        $nextPeriod = $todayEntries->first(fn ($entry) => $entry->starts_at > $now);
        $remainingPeriods = $todayEntries->filter(fn ($entry) => $entry->starts_at > $now);

        return view('timetable.assigned', compact('entries', 'todayEntries', 'currentPeriod', 'nextPeriod', 'remainingPeriods'));
    }
}
