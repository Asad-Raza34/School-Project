<?php

namespace App\Events;

use App\Models\MonthlyPlannerDay;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;

class MonthlyPlannerTaskDue
{
    use Dispatchable, SerializesModels;

    public function __construct(public MonthlyPlannerDay $plannerDay)
    {
    }
}
