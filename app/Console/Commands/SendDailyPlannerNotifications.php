<?php

namespace App\Console\Commands;

use App\Jobs\SendMonthlyPlannerDayNotifications;
use App\Models\MonthlyPlannerDay;
use Illuminate\Console\Command;

class SendDailyPlannerNotifications extends Command
{
    protected $signature = 'planner:notify-today';

    protected $description = 'Send today\'s monthly planner tasks to students and parents.';

    public function handle(): int
    {
        $days = MonthlyPlannerDay::query()
            ->whereDate('plan_date', today())
            ->whereNull('notified_at')
            ->whereHas('planner', fn ($query) => $query->where('status', 'submitted'))
            ->get();

        $days->each(fn (MonthlyPlannerDay $day) => SendMonthlyPlannerDayNotifications::dispatch($day->id));

        $this->info("Queued {$days->count()} planner notification job(s).");

        return self::SUCCESS;
    }
}
