<?php

namespace App\Jobs;

use App\Events\SystemNotificationCreated;
use App\Models\Student;
use App\Models\TimetableEntry;
use App\Notifications\SystemModuleNotification;
use Carbon\Carbon;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Queue\Queueable;
use Illuminate\Support\Facades\Cache;

class SendUpcomingPeriodNotifications implements ShouldQueue
{
    use Queueable;

    public function handle(): void
    {
        $now = Carbon::now();
        $target = $now->copy()->addMinutes(10);
        $day = $target->format('l');

        TimetableEntry::with(['teacher.user', 'subject', 'schoolClass'])
            ->where('day_of_week', $day)
            ->whereTime('starts_at', '>=', $target->copy()->subMinute()->format('H:i:s'))
            ->whereTime('starts_at', '<=', $target->copy()->addMinute()->format('H:i:s'))
            ->get()
            ->each(function (TimetableEntry $entry) {
                if (!Cache::add('period:upcoming:'.$entry->id.':'.today()->toDateString(), true, now()->addHours(2))) {
                    return;
                }

                $teacherUser = $entry->teacher?->user;

                if ($teacherUser) {
                    $payload = [
                        'timetable_entry_id' => $entry->id,
                        'class' => $entry->schoolClass?->name,
                        'subject' => $entry->subject?->name,
                    ];

                    $teacherUser->notify(new SystemModuleNotification(
                        'Upcoming Period',
                        ($entry->subject?->name ?: 'Class').' starts in 10 minutes.',
                        'timetable',
                        'upcoming_period',
                        $payload
                    ));

                    event(new SystemNotificationCreated($teacherUser->id, $payload));
                }
            });

        TimetableEntry::with(['teacher.user', 'subject', 'schoolClass'])
            ->where('day_of_week', $now->format('l'))
            ->whereTime('starts_at', '>=', $now->copy()->subMinute()->format('H:i:s'))
            ->whereTime('starts_at', '<=', $now->copy()->addMinute()->format('H:i:s'))
            ->get()
            ->each(function (TimetableEntry $entry) {
                if (!Cache::add('period:started:'.$entry->id.':'.today()->toDateString(), true, now()->addHours(2))) {
                    return;
                }

                $entry->teacher?->user?->notify(new SystemModuleNotification(
                    'Period Started',
                    ($entry->subject?->name ?: 'Class').' has started for '.$entry->schoolClass?->name.'.',
                    'timetable',
                    'period_started',
                    ['timetable_entry_id' => $entry->id]
                ));
            });
    }
}
