<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class MonthlyPlannerDay extends Model
{
    protected $fillable = [
        'monthly_planner_id',
        'plan_date',
        'day_number',
        'topic',
        'chapter',
        'learning_objective',
        'class_activity',
        'homework',
        'notes',
        'notified_at',
    ];

    protected function casts(): array
    {
        return [
            'plan_date' => 'date',
            'notified_at' => 'datetime',
        ];
    }

    public function planner(): BelongsTo
    {
        return $this->belongsTo(MonthlyPlanner::class, 'monthly_planner_id');
    }

    public function hasContent(): bool
    {
        return collect([
            $this->topic,
            $this->chapter,
            $this->learning_objective,
            $this->class_activity,
            $this->homework,
            $this->notes,
        ])->filter(fn ($value) => filled($value))->isNotEmpty();
    }
}
