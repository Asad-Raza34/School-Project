<?php

namespace App\Console\Commands;

use App\Jobs\SendMonthlyPlannerDayNotifications;
use App\Jobs\SendUpcomingPeriodNotifications;
use App\Models\Attendance;
use App\Models\FeeInvoice;
use App\Models\Homework;
use App\Models\MonthlyPlannerDay;
use App\Models\Student;
use App\Models\TimetableEntry;
use App\Models\User;
use App\Notifications\SystemModuleNotification;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\Cache;

class RunSchoolAutomationChecks extends Command
{
    protected $signature = 'school:automation-checks';

    protected $description = 'Check timetable, planner, homework, attendance, and reminder automation.';

    public function handle(): int
    {
        SendUpcomingPeriodNotifications::dispatch();

        MonthlyPlannerDay::whereDate('plan_date', today())
            ->whereNull('notified_at')
            ->whereHas('planner', fn ($query) => $query->where('status', 'submitted'))
            ->get()
            ->each(fn (MonthlyPlannerDay $day) => SendMonthlyPlannerDayNotifications::dispatch($day->id));

        $conflictCount = TimetableEntry::query()
            ->whereNotNull('teacher_id')
            ->select('teacher_id', 'day_of_week', 'starts_at', 'ends_at')
            ->groupBy('teacher_id', 'day_of_week', 'starts_at', 'ends_at')
            ->havingRaw('COUNT(*) > 1')
            ->count();

        if ($conflictCount > 0) {
            User::role(['admin', 'super_admin'])->get()->each->notify(new SystemModuleNotification(
                'Timetable Conflict',
                $conflictCount.' timetable conflict(s) need review.',
                'timetable',
                'timetable_conflict'
            ));
        }

        if (now()->hour >= 10 && Cache::add('automation:attendance-pending:'.today()->toDateString(), true, now()->endOfDay())) {
            $markedToday = Attendance::whereDate('date', today())->exists();

            if (!$markedToday) {
                User::role(['admin', 'super_admin'])->get()->each->notify(new SystemModuleNotification(
                    'Attendance Pending',
                    'Attendance has not been submitted for today.',
                    'attendance',
                    'attendance_pending'
                ));
            }
        }

        if (Cache::add('automation:homework-reminders:'.today()->toDateString(), true, now()->endOfDay())) {
            Homework::whereDate('date', today())->get()->each(function (Homework $homework) {
                Student::with(['user', 'parent'])
                    ->where('class', $homework->class)
                    ->get()
                    ->each(function (Student $student) use ($homework) {
                        $description = ($homework->subject ?: 'Homework').' is due today.';

                        $student->user?->notify(new SystemModuleNotification(
                            'Homework Reminder',
                            $description,
                            'homework',
                            'homework_reminder',
                            ['homework_id' => $homework->id]
                        ));

                        $student->parent?->notify(new SystemModuleNotification(
                            'Homework Reminder',
                            $student->name.' has homework due today: '.$description,
                            'homework',
                            'parent_homework_reminder',
                            ['homework_id' => $homework->id, 'student_id' => $student->id]
                        ));
                    });
            });
        }

        if (Cache::add('automation:planner-not-submitted:'.today()->toDateString(), true, now()->endOfDay()) && today()->day >= 25) {
            User::role(['admin', 'super_admin'])->get()->each->notify(new SystemModuleNotification(
                'Planner Not Submitted',
                'Some teachers may still need to submit next month planners.',
                'monthly_planner',
                'planner_not_submitted'
            ));
        }

        if (Cache::add('automation:fee-reminders:'.today()->toDateString(), true, now()->endOfDay())) {
            FeeInvoice::with('student.parent')
                ->where('status', 'unpaid')
                ->where(function ($query) {
                    $query->whereNull('due_date')
                        ->orWhereDate('due_date', '<=', today()->addDays(3));
                })
                ->get()
                ->each(function (FeeInvoice $invoice) {
                    $student = $invoice->student;

                    $student?->parent?->notify(new SystemModuleNotification(
                        'Fee Reminder',
                        'Fee for '.$student->name.' is pending. Amount: Rs. '.$invoice->amount.'.',
                        'fees',
                        'fee_reminder',
                        ['fee_invoice_id' => $invoice->id, 'student_id' => $student->id]
                    ));
                });
        }

        $this->info('School automation checks queued.');

        return self::SUCCESS;
    }
}
