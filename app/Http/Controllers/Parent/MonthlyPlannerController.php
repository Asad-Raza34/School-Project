<?php

namespace App\Http\Controllers\Parent;

use App\Http\Controllers\Controller;
use App\Models\MonthlyPlanner;
use App\Models\Student;
use Carbon\Carbon;
use Illuminate\Support\Facades\Auth;

class MonthlyPlannerController extends Controller
{
    public function index()
    {
        $children = Auth::user()->children()->get();
        $classIds = $children->pluck('school_class_id')->filter()->unique();
        $classNames = $children->pluck('class')->filter()->unique();

        $planners = MonthlyPlanner::with(['schoolClass', 'subject', 'days'])
            ->where('status', 'submitted')
            ->where(function ($query) use ($classIds, $classNames) {
                if ($classIds->isEmpty() && $classNames->isEmpty()) {
                    $query->whereRaw('1 = 0');
                    return;
                }

                $query->when($classIds->isNotEmpty(), fn ($inner) => $inner->whereIn('school_class_id', $classIds))
                    ->when($classNames->isNotEmpty(), fn ($inner) => $inner->orWhereHas('schoolClass', fn ($classQuery) => $classQuery->whereIn('name', $classNames)));
            })
            ->latest('month')
            ->get();

        $todayTasks = $planners
            ->flatMap->days
            ->filter(fn ($day) => $day->plan_date->isSameDay(Carbon::today()))
            ->filter(fn ($day) => $day->hasContent());

        return view('parent.monthly-planners.index', compact('children', 'planners', 'todayTasks'));
    }

    public function show(MonthlyPlanner $monthlyPlanner)
    {
        $children = Auth::user()->children()->get();

        abort_unless(
            $monthlyPlanner->status === 'submitted'
                && $children->contains(fn (Student $child) => $child->school_class_id === $monthlyPlanner->school_class_id
                    || $child->class === $monthlyPlanner->schoolClass?->name),
            403
        );

        $monthlyPlanner->load(['schoolClass', 'subject', 'days']);

        return view('parent.monthly-planners.show', ['planner' => $monthlyPlanner]);
    }
}
