<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SubstituteAssignment extends Model
{
    protected $fillable = [
        'timetable_entry_id',
        'absent_teacher_id',
        'substitute_teacher_id',
        'assignment_date',
        'notes',
        'assigned_by',
        'notified_at',
    ];

    protected function casts(): array
    {
        return [
            'assignment_date' => 'date',
            'notified_at' => 'datetime',
        ];
    }

    public function timetableEntry(): BelongsTo
    {
        return $this->belongsTo(TimetableEntry::class);
    }

    public function absentTeacher(): BelongsTo
    {
        return $this->belongsTo(Teacher::class, 'absent_teacher_id');
    }

    public function substituteTeacher(): BelongsTo
    {
        return $this->belongsTo(Teacher::class, 'substitute_teacher_id');
    }

    public function assignedBy(): BelongsTo
    {
        return $this->belongsTo(User::class, 'assigned_by');
    }
}
