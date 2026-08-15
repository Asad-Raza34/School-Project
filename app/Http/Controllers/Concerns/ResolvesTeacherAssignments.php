<?php

namespace App\Http\Controllers\Concerns;

use App\Models\Student;
use App\Models\Teacher;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Auth;

trait ResolvesTeacherAssignments
{
    protected function teacherProfile(): ?Teacher
    {
        return Teacher::with(['assignments.schoolClass', 'assignments.subject'])
            ->where('user_id', Auth::id())
            ->first();
    }

    protected function assignedClassNames(?Teacher $teacher = null): Collection
    {
        $teacher ??= $this->teacherProfile();

        if (!$teacher) {
            return collect();
        }

        return $teacher->assignments
            ->pluck('schoolClass.name')
            ->push($teacher->class_assigned)
            ->filter()
            ->map(fn ($className) => trim((string) $className))
            ->unique()
            ->values();
    }

    protected function assignedSubjectNames(?Teacher $teacher = null): Collection
    {
        $teacher ??= $this->teacherProfile();

        if (!$teacher) {
            return collect();
        }

        return $teacher->assignments
            ->pluck('subject.name')
            ->push($teacher->subject)
            ->filter()
            ->map(fn ($subjectName) => trim((string) $subjectName))
            ->unique()
            ->values();
    }

    protected function assignedStudentsQuery(?Teacher $teacher = null): Builder
    {
        $classNames = $this->assignedClassNames($teacher);

        return Student::query()
            ->when($classNames->isNotEmpty(), fn (Builder $query) => $query->whereIn('class', $classNames))
            ->when($classNames->isEmpty(), fn (Builder $query) => $query->whereRaw('1 = 0'));
    }

    protected function abortUnlessClassAssigned(string $className, ?Teacher $teacher = null): void
    {
        abort_unless(
            $this->assignedClassNames($teacher)->contains($className),
            403,
            'You can only manage your assigned class.'
        );
    }

    protected function abortUnlessSubjectAssigned(string $subjectName, ?Teacher $teacher = null): void
    {
        $subjects = $this->assignedSubjectNames($teacher);

        if ($subjects->isEmpty()) {
            return;
        }

        abort_unless(
            $subjects->contains($subjectName),
            403,
            'You can only manage your assigned subject.'
        );
    }
}
