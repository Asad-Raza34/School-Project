<?php

namespace App\Jobs;

use App\Events\MonthlyPlannerTaskDue;
use App\Models\MonthlyPlannerDay;
use App\Models\Student;
use App\Notifications\MonthlyPlannerTaskNotification;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;

class SendMonthlyPlannerDayNotifications implements ShouldQueue
{
    use Queueable;

    public function __construct(public int $plannerDayId)
    {
    }

    public function handle(): void
    {
        $day = MonthlyPlannerDay::with(['planner.schoolClass', 'planner.subject'])->find($this->plannerDayId);

        if (!$day || $day->notified_at || !$day->hasContent() || $day->planner?->status !== 'submitted') {
            return;
        }

        $students = Student::with(['user', 'parent'])
            ->where(function ($query) use ($day) {
                $query->where('school_class_id', $day->planner->school_class_id)
                    ->orWhere('class', $day->planner->schoolClass?->name);
            })
            ->get();

        foreach ($students as $student) {
            $student->user?->notify(new MonthlyPlannerTaskNotification($day));
            $student->parent?->notify(new MonthlyPlannerTaskNotification($day));
        }

        event(new MonthlyPlannerTaskDue($day));

        $day->update(['notified_at' => now()]);
    }
}
