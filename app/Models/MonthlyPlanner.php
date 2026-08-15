<?php

namespace App\Models;

use Carbon\Carbon;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class MonthlyPlanner extends Model
{
    protected $fillable = [
        'teacher_id',
        'school_class_id',
        'subject_id',
        'academic_session',
        'month',
        'status',
        'submitted_at',
    ];

    protected function casts(): array
    {
        return [
            'month' => 'date',
            'submitted_at' => 'datetime',
        ];
    }

    public function teacher(): BelongsTo
    {
        return $this->belongsTo(Teacher::class);
    }

    public function schoolClass(): BelongsTo
    {
        return $this->belongsTo(SchoolClass::class);
    }

    public function subject(): BelongsTo
    {
        return $this->belongsTo(Subject::class);
    }

    public function days(): HasMany
    {
        return $this->hasMany(MonthlyPlannerDay::class)->orderBy('plan_date');
    }

    public function getCompletionPercentAttribute(): int
    {
        $days = $this->relationLoaded('days') ? $this->days : $this->days()->get();

        if ($days->isEmpty()) {
            return 0;
        }

        $completed = $days->filter(fn (MonthlyPlannerDay $day) => $day->hasContent())->count();

        return (int) round(($completed / $days->count()) * 100);
    }

    public function getMonthLabelAttribute(): string
    {
        return Carbon::parse($this->month)->format('F Y');
    }
}
