<?php

namespace App\Services;

use App\Models\Attendance;
use App\Models\ChatbotConversation;
use App\Models\FeeInvoice;
use App\Models\FeePaymentReceipt;
use App\Models\Homework;
use App\Models\Notice;
use App\Models\SchoolClass;
use App\Models\Student;
use App\Models\SupportTicket;
use App\Models\Teacher;
use App\Models\TestMark;
use App\Models\TimetableEntry;
use App\Models\User;
use Illuminate\Http\Client\RequestException;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;

class ChatbotService
{
    public function reply(
        User $user,
        ChatbotConversation $conversation,
        string $message
    ): array {
        $lower = Str::lower(trim($message));

        if (
            $user->hasRole('student')
            && $this->isAffirmativeHomeworkHelp(
                $conversation,
                $lower
            )
        ) {
            return [
                'message' => $this->aiSmartReply(
                    $user,
                    $conversation,
                    $message,
                    true
                ),
                'source' => 'ai_tutor',
                'mode' => 'ai',
            ];
        }

        if (
            $user->hasRole('student')
            && $this->isDirectHomeworkSolvingRequest($lower)
        ) {
            return [
                'message' => $this->aiSmartReply(
                    $user,
                    $conversation,
                    $message,
                    true
                ),
                'source' => 'ai_tutor',
                'mode' => 'ai',
            ];
        }

        if ($user->hasRole('student')) {
            $schoolReply = $this->studentReply(
                $user,
                $lower
            );
        } elseif ($user->hasRole('parent')) {
            $schoolReply = $this->parentReply(
                $user,
                $conversation,
                $message,
                $lower
            );
        } else {
            $schoolReply = $this->staffReply(
                $user,
                $lower
            );
        }

        if (!empty($schoolReply)) {
            return [
                'message' => $schoolReply,
                'source' => 'database',
                'mode' => 'structured',
            ];
        }

        return [
            'message' => $this->aiSmartReply(
                $user,
                $conversation,
                $message
            ),
            'source' => 'ai_fallback',
            'mode' => 'ai',
        ];
    }

    /*
    |--------------------------------------------------------------------------
    | STUDENT REPLIES
    |--------------------------------------------------------------------------
    */

    private function studentReply(
        User $user,
        string $message
    ): ?string {
        $student = Student::with('schoolClass')
            ->where('user_id', $user->id)
            ->first();

        if (!$student) {
            return 'Your student profile is not linked yet. Please contact the admin office.';
        }

        if ($this->isProfileRequest($message)) {
            return $this->studentProfileReply($student);
        }

        if ($this->isAttendanceRequest($message)) {
            return $this->attendanceReply($student);
        }

        if ($this->isFeeRequest($message)) {
            return $this->feeReply($student);
        }

        if ($this->isReceiptRequest($message)) {
            return $this->receiptReply($student);
        }

        if ($this->isHomeworkRequest($message)) {
            $homeworks = $this->homeworkQueryForStudent(
                $student,
                $message
            )
                ->limit(8)
                ->get();

            if ($homeworks->isEmpty()) {
                return $this->isPreviousHomeworkRequest($message)
                    ? 'No previous homework is available for your class.'
                    : 'No homework has been assigned for today.';
            }

            $heading = $this->isPreviousHomeworkRequest($message)
                ? "Previous homework for {$student->class}:"
                : "Today's homework for {$student->class}:";

            return "{$heading}\n"
                . $homeworks
                    ->map(fn ($item) =>
                        "- {$item->subject} "
                        . "({$item->date}): "
                        . "{$item->description}"
                    )
                    ->implode("\n")
                . "\n\nI found your homework. Would you like me to explain or solve it step-by-step?";
        }

        if ($this->isMarksRequest($message)) {
            return $this->marksReply($student);
        }

        if ($this->isNoticeRequest($message)) {
            return $this->noticeReply(
                collect([
                    $student->school_class_id,
                ])->filter()
            );
        }

        if ($this->isTimetableRequest($message)) {
            return $this->timetableReply($student);
        }

        return null;
    }

    /*
    |--------------------------------------------------------------------------
    | PARENT REPLIES
    |--------------------------------------------------------------------------
    */

    private function parentReply(
        User $user,
        ChatbotConversation $conversation,
        string $originalMessage,
        string $message
    ): ?string {
        $children = $user->children()
            ->with('schoolClass')
            ->get();

        if ($children->isEmpty()) {
            return 'No child is linked to your parent account yet. Use the Link Child page first.';
        }

        if (
            Str::contains(
                $message,
                [
                    'complaint',
                    'issue',
                    'problem',
                    'unresolved',
                    'angry',
                    'concern',
                ]
            )
        ) {
            $ticket = SupportTicket::create([
                'requester_id' => $user->id,
                'student_id' => $children->first()->id,
                'chatbot_conversation_id' => $conversation->id,
                'type' => 'complaint',
                'priority' => 'high',
                'subject' => Str::limit(
                    $originalMessage,
                    120
                ),
                'description' => $originalMessage,
            ]);

            return "I have created complaint ticket #{$ticket->id}. The admin team can review the full conversation history.";
        }

        if ($this->isProfileRequest($message)) {
            return $this->parentChildrenProfileReply(
                $children
            );
        }

        if ($this->isAttendanceRequest($message)) {
            return $this->parentAttendanceReply(
                $children
            );
        }

        if ($this->isFeeRequest($message)) {
            return $this->parentFeeReply(
                $children
            );
        }

        if ($this->isReceiptRequest($message)) {
            return $this->parentReceiptReply(
                $children
            );
        }

        if ($this->isHomeworkRequest($message)) {
            return $this->parentHomeworkReply(
                $children,
                $message
            );
        }

        if ($this->isMarksRequest($message)) {
            return $this->parentMarksReply(
                $children
            );
        }

        if ($this->isNoticeRequest($message)) {
            $classIds = $children
                ->pluck('school_class_id')
                ->filter()
                ->unique();

            return $this->noticeReply($classIds);
        }

        if ($this->isTimetableRequest($message)) {
            return $this->parentTimetableReply(
                $children
            );
        }

        return null;
    }

    /*
    |--------------------------------------------------------------------------
    | STUDENT DATABASE INFORMATION
    |--------------------------------------------------------------------------
    */

    private function studentProfileReply(
        Student $student
    ): string {
        return "Your student profile:\n"
            . "- Name: {$student->name}\n"
            . "- Email: " . ($student->email ?: 'Not available') . "\n"
            . "- Class: " . (
                $student->schoolClass?->name
                ?: $student->class
                ?: 'Not available'
            ) . "\n"
            . "- Roll Number: "
            . ($student->roll_number ?: 'Not available');
    }

    private function attendanceReply(
        Student $student
    ): string {
        $records = $student->attendances()
            ->latest('date')
            ->get();

        if ($records->isEmpty()) {
            return 'No attendance records are available yet.';
        }

        $total = $records->count();

        $present = $records
            ->where('status', 'present')
            ->count();

        $absent = $records
            ->where('status', 'absent')
            ->count();

        $percentage = round(
            ($present / $total) * 100,
            2
        );

        return "Your attendance summary:\n"
            . "- Total Records: {$total}\n"
            . "- Present: {$present}\n"
            . "- Absent: {$absent}\n"
            . "- Attendance Percentage: {$percentage}%\n\n"
            . "Recent records:\n"
            . $records
                ->take(10)
                ->map(fn ($item) =>
                    "- {$item->date}: "
                    . ucfirst($item->status)
                )
                ->implode("\n");
    }

    private function feeReply(
        Student $student
    ): string {
        $invoices = $student->feeInvoices()
            ->latest('billing_month')
            ->get();

        if ($invoices->isEmpty()) {
            return 'No fee invoices are available for you.';
        }

        $totalAmount = $invoices->sum(
            fn ($invoice) => (float) $invoice->amount
        );

        $paidInvoices = $invoices
            ->whereIn(
                'status',
                ['paid', 'completed', 'verified']
            );

        $pendingInvoices = $invoices
            ->whereNotIn(
                'status',
                ['paid', 'completed', 'verified']
            );

        $paidAmount = $paidInvoices->sum(
            fn ($invoice) => (float) $invoice->amount
        );

        $pendingAmount = $pendingInvoices->sum(
            fn ($invoice) => (float) $invoice->amount
        );

        $details = $invoices
            ->take(10)
            ->map(function ($invoice) {
                $month = $invoice->billing_month
                    ? $invoice->billing_month->format('M Y')
                    : 'Unknown Month';

                $dueDate = $invoice->due_date
                    ? $invoice->due_date->format('d M Y')
                    : 'N/A';

                $paidAt = $invoice->paid_at
                    ? $invoice->paid_at->format('d M Y')
                    : 'Not paid';

                return "- {$month}: "
                    . "Rs. {$invoice->amount} | "
                    . "Status: " . ucfirst($invoice->status)
                    . " | Due: {$dueDate}"
                    . " | Paid: {$paidAt}";
            })
            ->implode("\n");

        return "Your fee summary:\n"
            . "- Total Invoices: {$invoices->count()}\n"
            . "- Total Amount: Rs. {$totalAmount}\n"
            . "- Paid Amount: Rs. {$paidAmount}\n"
            . "- Pending Amount: Rs. {$pendingAmount}\n\n"
            . "Fee Details:\n{$details}";
    }

    private function receiptReply(
        Student $student
    ): string {
        $receipts = $student->paymentReceipts()
            ->with('invoice')
            ->latest('uploaded_at')
            ->limit(10)
            ->get();

        if ($receipts->isEmpty()) {
            return 'No payment receipts have been uploaded yet.';
        }

        return "Your payment receipts:\n"
            . $receipts
                ->map(function ($receipt) {
                    $status = ucfirst(
                        $receipt->status
                    );

                    $uploadedAt = $receipt->uploaded_at
                        ? $receipt->uploaded_at->format(
                            'd M Y'
                        )
                        : 'N/A';

                    $remarks = $receipt->rejection_remarks
                        ? " | Remarks: "
                        . $receipt->rejection_remarks
                        : '';

                    return "- Receipt #{$receipt->id}: "
                        . "{$status} | Uploaded: "
                        . "{$uploadedAt}{$remarks}";
                })
                ->implode("\n");
    }

    private function marksReply(
        Student $student
    ): string {
        $results = $student->testMarks()
            ->latest('date')
            ->limit(10)
            ->get();

        if ($results->isEmpty()) {
            return 'No marks or results are available yet.';
        }

        return "Your latest marks:\n"
            . $results
                ->map(fn ($item) =>
                    "- {$item->subject}: "
                    . "{$item->marks}/{$item->total_marks}"
                    . " ({$item->date})"
                )
                ->implode("\n");
    }

    private function timetableReply(
        Student $student
    ): string {
        if (!$student->school_class_id) {
            return 'Your class is not linked to the timetable yet.';
        }

        $entries = TimetableEntry::with([
            'subject',
            'teacher',
        ])
            ->where(
                'school_class_id',
                $student->school_class_id
            )
            ->orderBy('day_of_week')
            ->orderBy('starts_at')
            ->get();

        if ($entries->isEmpty()) {
            return 'No timetable is available for your class yet.';
        }

        return "Your class timetable:\n"
            . $entries
                ->map(function ($entry) {
                    $subject = $entry->subject?->name
                        ?: 'Unknown Subject';

                    $teacher = $entry->teacher?->name
                        ?: 'Not assigned';

                    $room = $entry->room
                        ?: 'Not assigned';

                    return "- {$entry->day_of_week}: "
                        . "{$subject} | "
                        . "{$entry->starts_at} - "
                        . "{$entry->ends_at} | "
                        . "Teacher: {$teacher} | "
                        . "Room: {$room}";
                })
                ->implode("\n");
    }

    /*
    |--------------------------------------------------------------------------
    | PARENT DATABASE INFORMATION
    |--------------------------------------------------------------------------
    */

    private function parentChildrenProfileReply(
        $children
    ): string {
        return "Your linked children:\n"
            . $children
                ->map(fn ($child) =>
                    "- {$child->name} | "
                    . "Class: "
                    . (
                        $child->schoolClass?->name
                        ?: $child->class
                        ?: 'N/A'
                    )
                    . " | Roll Number: "
                    . ($child->roll_number ?: 'N/A')
                )
                ->implode("\n");
    }

    private function parentAttendanceReply(
        $children
    ): string {
        $lines = [];

        foreach ($children as $child) {
            $records = $child->attendances()
                ->get();

            if ($records->isEmpty()) {
                $lines[] = "- {$child->name}: No attendance records";
                continue;
            }

            $total = $records->count();

            $present = $records
                ->where('status', 'present')
                ->count();

            $absent = $records
                ->where('status', 'absent')
                ->count();

            $percentage = round(
                ($present / $total) * 100,
                2
            );

            $lines[] = "- {$child->name}: "
                . "{$percentage}% attendance | "
                . "Present: {$present} | "
                . "Absent: {$absent}";
        }

        return "Children attendance summary:\n"
            . implode("\n", $lines);
    }

    private function parentFeeReply(
        $children
    ): string {
        $lines = [];

        foreach ($children as $child) {
            $invoices = $child->feeInvoices()
                ->latest('billing_month')
                ->get();

            if ($invoices->isEmpty()) {
                $lines[] = "- {$child->name}: No fee records";
                continue;
            }

            $pending = $invoices
                ->whereNotIn(
                    'status',
                    ['paid', 'completed', 'verified']
                );

            $pendingAmount = $pending->sum(
                fn ($invoice) => (float) $invoice->amount
            );

            $lines[] = "- {$child->name}: "
                . "Total invoices {$invoices->count()} | "
                . "Pending invoices {$pending->count()} | "
                . "Pending amount Rs. {$pendingAmount}";
        }

        return "Children fee summary:\n"
            . implode("\n", $lines);
    }

    private function parentReceiptReply(
        $children
    ): string {
        $lines = [];

        foreach ($children as $child) {
            $receipts = $child->paymentReceipts()
                ->latest('uploaded_at')
                ->limit(5)
                ->get();

            if ($receipts->isEmpty()) {
                $lines[] = "- {$child->name}: No payment receipts";
                continue;
            }

            $lines[] = "- {$child->name}:\n"
                . $receipts
                    ->map(fn ($receipt) =>
                        "  Receipt #{$receipt->id}: "
                        . ucfirst($receipt->status)
                    )
                    ->implode("\n");
        }

        return "Children payment receipt status:\n"
            . implode("\n", $lines);
    }

    private function parentHomeworkReply(
        $children,
        string $message
    ): string {
        $lines = [];

        foreach ($children as $child) {
            $homeworks = $this->homeworkQueryForStudent(
                $child,
                $message
            )
                ->limit(8)
                ->get();

            if ($homeworks->isEmpty()) {
                $lines[] = "- {$child->name}: No homework found";
                continue;
            }

            $lines[] = "- {$child->name}:\n"
                . $homeworks
                    ->map(fn ($homework) =>
                        "  {$homework->subject} "
                        . "({$homework->date}): "
                        . $homework->description
                    )
                    ->implode("\n");
        }

        return "Children homework:\n"
            . implode("\n", $lines);
    }

    private function parentMarksReply(
        $children
    ): string {
        $lines = [];

        foreach ($children as $child) {
            $marks = $child->testMarks()
                ->latest('date')
                ->limit(5)
                ->get();

            if ($marks->isEmpty()) {
                $lines[] = "- {$child->name}: No marks available";
                continue;
            }

            $lines[] = "- {$child->name}:\n"
                . $marks
                    ->map(fn ($mark) =>
                        "  {$mark->subject}: "
                        . "{$mark->marks}/{$mark->total_marks}"
                    )
                    ->implode("\n");
        }

        return "Children latest marks:\n"
            . implode("\n", $lines);
    }

    private function parentTimetableReply(
        $children
    ): string {
        $lines = [];

        foreach ($children as $child) {
            if (!$child->school_class_id) {
                $lines[] = "- {$child->name}: Class not linked";
                continue;
            }

            $entries = TimetableEntry::with([
                'subject',
                'teacher',
            ])
                ->where(
                    'school_class_id',
                    $child->school_class_id
                )
                ->orderBy('day_of_week')
                ->orderBy('starts_at')
                ->get();

            if ($entries->isEmpty()) {
                $lines[] = "- {$child->name}: No timetable available";
                continue;
            }

            $lines[] = "- {$child->name}:\n"
                . $entries
                    ->map(fn ($entry) =>
                        "  {$entry->day_of_week}: "
                        . (
                            $entry->subject?->name
                            ?: 'Unknown Subject'
                        )
                        . " | "
                        . "{$entry->starts_at}-{$entry->ends_at}"
                    )
                    ->implode("\n");
        }

        return "Children timetable:\n"
            . implode("\n", $lines);
    }

    /*
    |--------------------------------------------------------------------------
    | STAFF
    |--------------------------------------------------------------------------
    */

    private function staffReply(
        User $user,
        string $message
    ): ?string {
        if (
            $user->hasRole('teacher')
            && Str::contains(
                $message,
                [
                    'student',
                    'students',
                    'class',
                    'kitne',
                    'count',
                    'how many',
                ]
            )
        ) {
            $teacher = Teacher::with([
                'assignments.schoolClass',
                'schoolClass',
            ])
                ->where('user_id', $user->id)
                ->first();

            $classNames = $this->assignedClassNamesForTeacher(
                $teacher
            );

            if ($classNames->isEmpty()) {
                return 'Your teacher profile is not assigned to any class yet.';
            }

            $students = Student::whereIn(
                'class',
                $classNames
            )
                ->orderBy('class')
                ->orderBy('name')
                ->get();

            if ($students->isEmpty()) {
                return 'No students are currently registered in your assigned class.';
            }

            $summary = $students
                ->groupBy('class')
                ->map(fn ($items, $className) =>
                    "- Class {$className}: "
                    . "{$items->count()} students"
                )
                ->implode("\n");

            return "You have {$students->count()} students:\n"
                . $summary;
        }

        if (
            $user->hasAnyRole([
                'admin',
                'super_admin',
            ])
            && Str::contains(
                $message,
                [
                    'student',
                    'students',
                    'class',
                    'kitne',
                    'count',
                    'how many',
                ]
            )
        ) {
            $total = Student::count();

            $summary = Student::query()
                ->selectRaw(
                    'class, COUNT(*) as total'
                )
                ->groupBy('class')
                ->orderBy('class')
                ->get()
                ->map(fn ($row) =>
                    "- Class {$row->class}: "
                    . "{$row->total} students"
                )
                ->implode("\n");

            return $summary
                ? "There are {$total} students:\n{$summary}"
                : 'No students are currently registered.';
        }

        if (
            Str::contains(
                $message,
                [
                    'ticket',
                    'complaint',
                ]
            )
        ) {
            $open = SupportTicket::whereIn(
                'status',
                [
                    'open',
                    'in_progress',
                ]
            )->count();

            return "There are {$open} open or in-progress support tickets.";
        }

        return null;
    }

    /*
    |--------------------------------------------------------------------------
    | NOTICES
    |--------------------------------------------------------------------------
    */

    private function noticeReply(
        $classIds
    ): string {
        $notices = Notice::current()
            ->where(function ($query) use ($classIds) {
                $query
                    ->where(
                        'target_type',
                        'school'
                    )
                    ->orWhereIn(
                        'school_class_id',
                        $classIds
                    );
            })
            ->latest()
            ->limit(5)
            ->get();

        if ($notices->isEmpty()) {
            return 'No current notices are available.';
        }

        return "Latest notices:\n"
            . $notices
                ->map(fn ($notice) =>
                    "- {$notice->title}: "
                    . $notice->body
                )
                ->implode("\n");
    }

    /*
    |--------------------------------------------------------------------------
    | AI CONTEXT
    |--------------------------------------------------------------------------
    */

    private function aiSmartReply(
        User $user,
        ChatbotConversation $conversation,
        string $message,
        bool $forceHomeworkTutor = false
    ): string {
        $history = $conversation->messages()
            ->latest()
            ->limit(12)
            ->get()
            ->reverse()
            ->map(fn ($item) => [
                'role' => $item->sender === 'user'
                    ? 'user'
                    : 'assistant',
                'content' => $item->message,
            ])
            ->values()
            ->all();

        $systemPrompt = $this->rolePrompt($user)
            . "\n\nDATABASE-FIRST RULES:\n"
            . "- Always use the supplied school database context first.\n"
            . "- Never invent school-specific facts.\n"
            . "- If the database context contains attendance, fees, marks, homework, notices, or timetable data, use it directly.\n"
            . "- Never say data is unavailable when it exists in the supplied context.\n"
            . "- If requested school information is genuinely not available, clearly say it is unavailable.\n"
            . "- Keep answers concise and easy to understand.";

        if (
            !empty($history)
            && $history[array_key_last($history)]['role']
                === 'user'
            && $history[array_key_last($history)]['content']
                === $message
        ) {
            array_pop($history);
        }

        return $this->callAiFallbackChain(
            $systemPrompt
            . ($forceHomeworkTutor ? "\n- When solving homework, solve homework step by step using the database homework context." : '')
            . "\n\n"
            . $this->schoolContext(
                $user,
                $forceHomeworkTutor,
                $message
            ),
            $history,
            $message
        );
    }

    private function schoolContext(
        User $user,
        bool $includeRelevantHomework = false,
        string $message = ''
    ): string {
        $context = '';

        if ($user->hasRole('student')) {
            $student = Student::with('schoolClass')
                ->where('user_id', $user->id)
                ->first();

            if ($student) {
                $context .= "STUDENT PROFILE:\n";
                $context .= "Name: {$student->name}\n";
                $context .= "Class: "
                    . (
                        $student->schoolClass?->name
                        ?: $student->class
                    )
                    . "\n";
                $context .= "Roll Number: "
                    . (
                        $student->roll_number
                        ?: 'Not available'
                    )
                    . "\n\n";

                $attendance = $student->attendances()
                    ->latest('date')
                    ->limit(30)
                    ->get();

                if ($attendance->isNotEmpty()) {
                    $total = $attendance->count();

                    $present = $attendance
                        ->where(
                            'status',
                            'present'
                        )
                        ->count();

                    $absent = $attendance
                        ->where(
                            'status',
                            'absent'
                        )
                        ->count();

                    $percentage = round(
                        ($present / $total) * 100,
                        2
                    );

                    $context .= "ATTENDANCE FROM DATABASE:\n";
                    $context .= "Total: {$total}\n";
                    $context .= "Present: {$present}\n";
                    $context .= "Absent: {$absent}\n";
                    $context .= "Percentage: {$percentage}%\n\n";
                }

                $invoices = $student->feeInvoices()
                    ->latest('billing_month')
                    ->limit(12)
                    ->get();

                if ($invoices->isNotEmpty()) {
                    $context .= "FEES FROM DATABASE:\n";

                    foreach ($invoices as $invoice) {
                        $context .= "- "
                            . (
                                $invoice->billing_month
                                    ? $invoice->billing_month
                                        ->format('M Y')
                                    : 'Unknown Month'
                            )
                            . ": Rs. {$invoice->amount}"
                            . " | Status: "
                            . $invoice->status
                            . " | Due: "
                            . (
                                $invoice->due_date
                                    ? $invoice->due_date
                                        ->format('d M Y')
                                    : 'N/A'
                            )
                            . "\n";
                    }

                    $context .= "\n";
                }

                $homeworks = $includeRelevantHomework
                    ? $this->homeworkQueryForStudent(
                        $student,
                        $message
                    )->limit(8)->get()
                    : $this->homeworkQueryForStudent(
                        $student,
                        'recent homework'
                    )->limit(8)->get();

                if ($homeworks->isNotEmpty()) {
                    $context .= "HOMEWORK FROM DATABASE:\n";

                    foreach ($homeworks as $homework) {
                        $context .= "- {$homework->subject} "
                            . "({$homework->date}): "
                            . "{$homework->description}\n";
                    }

                    $context .= "\n";
                }

                $marks = $student->testMarks()
                    ->latest('date')
                    ->limit(8)
                    ->get();

                if ($marks->isNotEmpty()) {
                    $context .= "MARKS FROM DATABASE:\n";

                    foreach ($marks as $mark) {
                        $context .= "- {$mark->subject}: "
                            . "{$mark->marks}/"
                            . "{$mark->total_marks} "
                            . "({$mark->date})\n";
                    }

                    $context .= "\n";
                }

                if ($student->school_class_id) {
                    $timetable = TimetableEntry::with([
                        'subject',
                        'teacher',
                    ])
                        ->where(
                            'school_class_id',
                            $student->school_class_id
                        )
                        ->orderBy('day_of_week')
                        ->orderBy('starts_at')
                        ->limit(30)
                        ->get();

                    if ($timetable->isNotEmpty()) {
                        $context .= "TIMETABLE FROM DATABASE:\n";

                        foreach ($timetable as $entry) {
                            $context .= "- "
                                . $entry->day_of_week
                                . ": "
                                . (
                                    $entry->subject?->name
                                    ?: 'Unknown Subject'
                                )
                                . " | "
                                . $entry->starts_at
                                . "-"
                                . $entry->ends_at
                                . " | Teacher: "
                                . (
                                    $entry->teacher?->name
                                    ?: 'N/A'
                                )
                                . "\n";
                        }
                    }
                }
            }
        }

        if ($user->hasRole('parent')) {
            $children = $user->children()
                ->with('schoolClass')
                ->get();

            $context .= "PARENT CHILDREN DATA:\n";

            foreach ($children as $child) {
                $context .= "\nChild: {$child->name}\n";
                $context .= "Class: "
                    . (
                        $child->schoolClass?->name
                        ?: $child->class
                    )
                    . "\n";

                $attendance = $child->attendances()
                    ->latest('date')
                    ->limit(30)
                    ->get();

                if ($attendance->isNotEmpty()) {
                    $total = $attendance->count();

                    $present = $attendance
                        ->where(
                            'status',
                            'present'
                        )
                        ->count();

                    $percentage = round(
                        ($present / $total) * 100,
                        2
                    );

                    $context .= "Attendance: "
                        . "{$percentage}% | "
                        . "Present: {$present} | "
                        . "Total: {$total}\n";
                }

                $invoices = $child->feeInvoices()
                    ->latest('billing_month')
                    ->limit(12)
                    ->get();

                if ($invoices->isNotEmpty()) {
                    $context .= "Fees:\n";

                    foreach ($invoices as $invoice) {
                        $context .= "- "
                            . (
                                $invoice->billing_month
                                    ? $invoice->billing_month
                                        ->format('M Y')
                                    : 'Unknown'
                            )
                            . ": Rs. "
                            . $invoice->amount
                            . " | Status: "
                            . $invoice->status
                            . "\n";
                    }
                }

                $marks = $child->testMarks()
                    ->latest('date')
                    ->limit(5)
                    ->get();

                if ($marks->isNotEmpty()) {
                    $context .= "Recent Marks:\n";

                    foreach ($marks as $mark) {
                        $context .= "- {$mark->subject}: "
                            . "{$mark->marks}/"
                            . "{$mark->total_marks}\n";
                    }
                }
            }
        }

        return $context
            ?: 'No school-specific context is available.';
    }

    private function rolePrompt(
        User $user
    ): string {
        if ($user->hasRole('student')) {
            return 'You are an educational AI Tutor for a school student. Explain concepts clearly and simply.';
        }

        if ($user->hasRole('parent')) {
            return 'You are a Parent AI Assistant. Help parents understand school information and their children progress.';
        }

        return 'You are a Staff Administrative Assistant for a school management system.';
    }

    /*
    |--------------------------------------------------------------------------
    | INTENT DETECTION
    |--------------------------------------------------------------------------
    */

    private function isProfileRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'profile',
                'my details',
                'my information',
                'student information',
                'roll number',
                'roll no',
                'class information',
                'mera profile',
                'meri information',
                'meri details',
            ]
        );
    }

    private function isAttendanceRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'attendance',
                'attendence',
                'present',
                'absent',
                'hazri',
                'hajri',
                'attendance percentage',
                'how many days present',
                'how many days absent',
                'meri attendance',
                'my attendance',
                'meri hazri',
            ]
        );
    }

    private function isFeeRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'fee',
                'fees',
                'fee status',
                'fee amount',
                'fee due',
                'pending fee',
                'paid fee',
                'unpaid fee',
                'voucher',
                'tuition',
                'school fee',
                'meri fees',
                'mere fees',
            ]
        );
    }

    private function isReceiptRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'receipt',
                'payment receipt',
                'fee receipt',
                'payment status',
                'receipt status',
                'payment proof',
            ]
        );
    }

    private function isHomeworkRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'homework',
                'assignment',
                'task',
                'hw',
                'home work',
            ]
        );
    }

    private function isMarksRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'marks',
                'mark',
                'result',
                'results',
                'score',
                'grade',
                'performance',
                'my result',
                'mera result',
            ]
        );
    }

    private function isNoticeRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'notice',
                'notices',
                'announcement',
                'announcements',
                'notification',
                'school news',
            ]
        );
    }

    private function isTimetableRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'timetable',
                'time table',
                'schedule',
                'class schedule',
                'period',
                'today class',
                'my classes',
            ]
        );
    }

    /*
    |--------------------------------------------------------------------------
    | HELPERS
    |--------------------------------------------------------------------------
    */

    private function homeworkQueryForStudent(
        Student $student,
        string $message
    ) {
        $classNames = $this->classNamesForStudent(
            $student
        );

        $query = Homework::whereIn(
            'class',
            $classNames
        )
            ->orderByDesc('date')
            ->orderByDesc('id');

        if (
            $this->isPreviousHomeworkRequest(
                $message
            )
        ) {
            return $query->whereDate(
                'date',
                '<',
                now()->toDateString()
            );
        }

        if (
            $this->isAllHomeworkRequest(
                $message
            )
        ) {
            return $query;
        }

        return $query->whereDate(
            'date',
            now()->toDateString()
        );
    }

    private function isPreviousHomeworkRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'previous',
                'old',
                'past',
                'last homework',
                'previous homework',
                'pichla',
                'pichle',
                'purana',
                'purane',
                'pehle',
            ]
        );
    }

    private function isAllHomeworkRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'all homework',
                'all assignments',
                'all recent',
                'recent homework',
                'homework list',
            ]
        );
    }

    private function classNamesForStudent(
        Student $student
    ) {
        return collect([
            $student->class,
            $student->schoolClass?->name,
            $student->school_class_id
                ? SchoolClass::whereKey(
                    $student->school_class_id
                )->value('name')
                : null,
        ])
            ->filter()
            ->map(fn ($className) =>
                trim((string) $className)
            )
            ->unique()
            ->values();
    }

    private function assignedClassNamesForTeacher(
        ?Teacher $teacher
    ) {
        if (!$teacher) {
            return collect();
        }

        return $teacher->assignments
            ->pluck('schoolClass.name')
            ->push($teacher->schoolClass?->name)
            ->push(
                $teacher->school_class_id
                    ? SchoolClass::whereKey(
                        $teacher->school_class_id
                    )->value('name')
                    : null
            )
            ->push($teacher->class_assigned)
            ->filter()
            ->map(fn ($className) =>
                trim((string) $className)
            )
            ->unique()
            ->values();
    }

    private function isAffirmativeHomeworkHelp(
        ChatbotConversation $conversation,
        string $message
    ): bool {
        if (!Str::contains(
            $message,
            [
                'yes',
                'yeah',
                'yep',
                'please',
                'explain',
                'solve',
                'step by step',
            ]
        )) {
            return false;
        }

        $lastBotMessage = $conversation->messages()
            ->where('sender', 'bot')
            ->latest()
            ->value('message');

        return $lastBotMessage
            && Str::contains(
                Str::lower($lastBotMessage),
                'would you like me to explain or solve it step-by-step'
            );
    }

    private function isDirectHomeworkSolvingRequest(
        string $message
    ): bool {
        return Str::contains(
            $message,
            [
                'solve homework',
                'solve my homework',
                'solve the homework',
                'solve assignment',
                'please solve my homework',
                'homework solution',
                'explain homework',
                'solve this homework',
                'help me with homework',
                'homework ka solution',
                'homework samjhao',
            ]
        );
    }

    /*
    |--------------------------------------------------------------------------
    | AI PROVIDERS
    |--------------------------------------------------------------------------
    */

    private function callAiFallbackChain(
        string $systemPrompt,
        array $history,
        string $message
    ): string {
        $reply = $this->callOpenRouter(
            $systemPrompt,
            $history,
            $message
        );

        if ($reply) {
            return $reply;
        }

        $reply = $this->callGroq(
            $systemPrompt,
            $history,
            $message
        );

        if ($reply) {
            return $reply;
        }

        $reply = $this->callGemini(
            $systemPrompt,
            $history,
            $message
        );

        if ($reply) {
            return $reply;
        }

        return 'I could not reach the AI service right now. Please try again shortly.';
    }

    private function callOpenRouter(
        string $systemPrompt,
        array $history,
        string $message
    ): ?string {
        if (!config('services.openrouter.key')) {
            return null;
        }

        try {
            $response = Http::withToken(
                config('services.openrouter.key')
            )
                ->withHeaders([
                    'HTTP-Referer' => config(
                        'services.openrouter.referer',
                        config('app.url')
                    ),
                    'X-OpenRouter-Title' => config(
                        'services.openrouter.title',
                        config('app.name')
                    ),
                ])
                ->timeout(30)
                ->retry(
                    1,
                    500,
                    throw: false
                )
                ->post(
                    'https://openrouter.ai/api/v1/chat/completions',
                    [
                        'model' => config(
                            'services.openrouter.model',
                            'openrouter/free'
                        ),
                        'messages' => array_merge(
                            [
                                [
                                    'role' => 'system',
                                    'content' => $systemPrompt,
                                ],
                            ],
                            $history,
                            [
                                [
                                    'role' => 'user',
                                    'content' => $message,
                                ],
                            ]
                        ),
                        'temperature' => 0.4,
                        'max_tokens' => 1000,
                    ]
                );
        } catch (\Throwable $exception) {
            $this->logAiFailure(
                'openrouter',
                null,
                $exception->getMessage()
            );

            return null;
        }

        if ($response->failed()) {
            $this->logAiFailure(
                'openrouter',
                $response->status(),
                $response->json('error.message')
                    ?? $response->body()
            );

            return null;
        }

        $reply = $response->json(
            'choices.0.message.content'
        );

        return is_string($reply)
            && trim($reply)
            ? trim($reply)
            : null;
    }

    private function callGroq(
        string $systemPrompt,
        array $history,
        string $message
    ): ?string {
        if (!config('services.groq.key')) {
            return null;
        }

        try {
            $response = Http::withToken(
                config('services.groq.key')
            )
                ->timeout(20)
                ->retry(
                    1,
                    300,
                    throw: false
                )
                ->post(
                    'https://api.groq.com/openai/v1/chat/completions',
                    [
                        'model' => config(
                            'services.groq.model',
                            'llama-3.3-70b-versatile'
                        ),
                        'messages' => array_merge(
                            [
                                [
                                    'role' => 'system',
                                    'content' => $systemPrompt,
                                ],
                            ],
                            $history,
                            [
                                [
                                    'role' => 'user',
                                    'content' => $message,
                                ],
                            ]
                        ),
                        'temperature' => 0.4,
                    ]
                );
        } catch (\Throwable $exception) {
            $this->logAiFailure(
                'groq',
                null,
                $exception->getMessage()
            );

            return null;
        }

        if ($response->failed()) {
            return null;
        }

        $reply = $response->json(
            'choices.0.message.content'
        );

        return is_string($reply)
            && trim($reply)
            ? trim($reply)
            : null;
    }

    private function callGemini(
        string $systemPrompt,
        array $history,
        string $message
    ): ?string {
        if (!config('services.gemini.key')) {
            return null;
        }

        $contents = collect($history)
            ->map(fn ($item) => [
                'role' => $item['role'] === 'assistant'
                    ? 'model'
                    : 'user',
                'parts' => [
                    [
                        'text' => $item['content'],
                    ],
                ],
            ])
            ->push([
                'role' => 'user',
                'parts' => [
                    [
                        'text' => $message,
                    ],
                ],
            ])
            ->values()
            ->all();

        try {
            $response = Http::timeout(20)
                ->retry(
                    1,
                    300,
                    throw: false
                )
                ->post(
                    'https://generativelanguage.googleapis.com/v1beta/models/'
                    . config(
                        'services.gemini.model',
                        'gemini-1.5-flash'
                    )
                    . ':generateContent?key='
                    . config('services.gemini.key'),
                    [
                        'systemInstruction' => [
                            'parts' => [
                                [
                                    'text' => $systemPrompt,
                                ],
                            ],
                        ],
                        'contents' => $contents,
                        'generationConfig' => [
                            'temperature' => 0.4,
                        ],
                    ]
                );
        } catch (\Throwable $exception) {
            return null;
        }

        if ($response->failed()) {
            return null;
        }

        $reply = $response->json(
            'candidates.0.content.parts.0.text'
        );

        return is_string($reply)
            && trim($reply)
            ? trim($reply)
            : null;
    }

    private function logAiFailure(
        string $provider,
        ?int $status,
        string $message
    ): void {
        Log::warning(
            'AI provider failed',
            [
                'provider' => $provider,
                'status' => $status,
                'message' => Str::limit(
                    $message,
                    300
                ),
            ]
        );
    }
}
