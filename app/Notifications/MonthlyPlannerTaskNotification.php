<?php

namespace App\Notifications;

use App\Models\MonthlyPlannerDay;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class MonthlyPlannerTaskNotification extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(public MonthlyPlannerDay $plannerDay)
    {
    }

    public function via(object $notifiable): array
    {
        return ['database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject('Today\'s Planner Task')
            ->line($this->plannerDay->topic ?: 'Your planner task is ready.')
            ->action('View Planner', url('/student/monthly-planners'));
    }

    public function toArray(object $notifiable): array
    {
        $planner = $this->plannerDay->planner;

        return [
            'title' => 'Today\'s Planner Task',
            'description' => trim(($this->plannerDay->topic ?: 'Review today\'s lesson plan').' '.($this->plannerDay->homework ?: '')),
            'related_module' => 'monthly_planner',
            'notification_type' => 'planner_task',
            'monthly_planner_id' => $planner?->id,
            'monthly_planner_day_id' => $this->plannerDay->id,
            'subject' => $planner?->subject?->name,
            'plan_date' => optional($this->plannerDay->plan_date)->toDateString(),
        ];
    }
}
