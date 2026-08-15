<?php

namespace App\Http\Controllers\Teacher;

use App\Http\Controllers\Concerns\ResolvesTeacherAssignments;
use App\Http\Controllers\Controller;
use App\Models\MonthlyPlanner;
use App\Models\SchoolClass;
use App\Models\Subject;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class MonthlyPlannerController extends Controller
{
    use ResolvesTeacherAssignments;

    public function index(Request $request)
    {
        $teacher = $this->teacherProfile();

        $planners = MonthlyPlanner::with(['schoolClass', 'subject', 'days'])
            ->where('teacher_id', $teacher?->id)
            ->when($request->filled('month'), fn ($query) => $query->whereDate('month', Carbon::parse($request->month)->startOfMonth()))
            ->latest('month')
            ->paginate(10)
            ->withQueryString();

        return view('teacher.monthly-planners.index', compact('planners'));
    }

    public function create()
    {
        return view('teacher.monthly-planners.create', $this->formData());
    }

    public function store(Request $request)
    {
        $teacher = $this->teacherProfile();
        abort_unless($teacher, 403, 'No teacher profile is linked to this account.');

        $data = $this->validatedHeader($request);
        $month = Carbon::createFromFormat('Y-m', $data['month'])->startOfMonth();
        $this->abortUnlessAssigned($data['school_class_id'], $data['subject_id']);

        $planner = MonthlyPlanner::create([
            'teacher_id' => $teacher->id,
            'school_class_id' => $data['school_class_id'],
            'subject_id' => $data['subject_id'],
            'academic_session' => $data['academic_session'],
            'month' => $month,
        ]);

        $this->generateDays($planner, $month);

        return redirect("/teacher/monthly-planners/{$planner->id}/edit")
            ->with('success', 'Monthly planner created. Every day of the month is ready to edit.');
    }

    public function show(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);

        $monthlyPlanner->load(['schoolClass', 'subject', 'days']);

        return view('teacher.monthly-planners.show', ['planner' => $monthlyPlanner]);
    }

    public function edit(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);
        $monthlyPlanner->load(['schoolClass', 'subject', 'days']);

        return view('teacher.monthly-planners.edit', ['planner' => $monthlyPlanner] + $this->formData());
    }

    public function update(Request $request, MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);

        $monthlyPlanner->days()->get()->each(function ($day) use ($request) {
            $payload = $request->input("days.{$day->id}", []);

            $day->update([
                'topic' => $payload['topic'] ?? null,
                'chapter' => $payload['chapter'] ?? null,
                'learning_objective' => $payload['learning_objective'] ?? null,
                'class_activity' => $payload['class_activity'] ?? null,
                'homework' => $payload['homework'] ?? null,
                'notes' => $payload['notes'] ?? null,
            ]);
        });

        if ($request->input('action') === 'submit') {
            $monthlyPlanner->update([
                'status' => 'submitted',
                'submitted_at' => now(),
            ]);
        }

        return redirect("/teacher/monthly-planners/{$monthlyPlanner->id}")
            ->with('success', 'Monthly planner updated successfully.');
    }

    public function destroy(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);
        $monthlyPlanner->delete();

        return redirect('/teacher/monthly-planners')->with('success', 'Monthly planner deleted.');
    }

    public function copyPrevious(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);

        $previous = MonthlyPlanner::with('days')
            ->where('teacher_id', $monthlyPlanner->teacher_id)
            ->where('school_class_id', $monthlyPlanner->school_class_id)
            ->where('subject_id', $monthlyPlanner->subject_id)
            ->where('academic_session', $monthlyPlanner->academic_session)
            ->whereDate('month', Carbon::parse($monthlyPlanner->month)->subMonthNoOverflow()->startOfMonth())
            ->first();

        if (!$previous) {
            return back()->with('error', 'No previous month planner was found for this class and subject.');
        }

        $sourceDays = $previous->days->values();
        $monthlyPlanner->days()->orderBy('plan_date')->get()->values()->each(function ($day, $index) use ($sourceDays) {
            $source = $sourceDays->get($index);

            if (!$source) {
                return;
            }

            $day->update($source->only([
                'topic',
                'chapter',
                'learning_objective',
                'class_activity',
                'homework',
                'notes',
            ]));
        });

        return back()->with('success', 'Previous month planner copied into this month.');
    }

    public function print(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);
        $monthlyPlanner->load(['schoolClass', 'subject', 'teacher', 'days']);

        return view('monthly-planners.print', ['planner' => $monthlyPlanner, 'autoPrint' => true]);
    }

    public function export(MonthlyPlanner $monthlyPlanner)
    {
        $this->authorizeTeacherPlanner($monthlyPlanner);
        $monthlyPlanner->load(['schoolClass', 'subject', 'teacher', 'days']);

        return response($this->buildPlannerPdf($monthlyPlanner))
            ->header('Content-Type', 'application/pdf')
            ->header('Content-Disposition', 'attachment; filename="monthly-planner-'.$monthlyPlanner->id.'.pdf"');
    }

    private function formData(): array
    {
        $teacher = $this->teacherProfile();
        $assignedClassIds = $teacher?->assignments->pluck('school_class_id')->filter()->unique() ?? collect();
        $assignedSubjectIds = $teacher?->assignments->pluck('subject_id')->filter()->unique() ?? collect();

        return [
            'classes' => SchoolClass::query()
                ->when($assignedClassIds->isNotEmpty(), fn ($query) => $query->whereIn('id', $assignedClassIds))
                ->orderBy('name')
                ->orderBy('section')
                ->get(),
            'subjects' => Subject::query()
                ->when($assignedSubjectIds->isNotEmpty(), fn ($query) => $query->whereIn('id', $assignedSubjectIds))
                ->orderBy('name')
                ->get(),
        ];
    }

    private function validatedHeader(Request $request): array
    {
        return $request->validate([
            'academic_session' => ['required', 'string', 'max:30'],
            'school_class_id' => ['required', Rule::exists('school_classes', 'id')],
            'subject_id' => ['required', Rule::exists('subjects', 'id')],
            'month' => ['required', 'date_format:Y-m'],
        ]);
    }

    private function generateDays(MonthlyPlanner $planner, Carbon $month): void
    {
        foreach (range(1, $month->daysInMonth) as $day) {
            $planner->days()->create([
                'plan_date' => $month->copy()->day($day),
                'day_number' => $day,
            ]);
        }
    }

    private function authorizeTeacherPlanner(MonthlyPlanner $planner): void
    {
        $teacher = $this->teacherProfile();
        abort_unless($teacher && $planner->teacher_id === $teacher->id, 403);
    }

    private function abortUnlessAssigned(int $classId, int $subjectId): void
    {
        $teacher = $this->teacherProfile();

        $assigned = $teacher?->assignments()
            ->where('school_class_id', $classId)
            ->where(function ($query) use ($subjectId) {
                $query->where('subject_id', $subjectId)->orWhereNull('subject_id');
            })
            ->exists();

        $directAssignment = $teacher
            && (int) $teacher->school_class_id === $classId
            && (!$teacher->subject_id || (int) $teacher->subject_id === $subjectId);

        abort_unless($assigned || $directAssignment, 403, 'You can only create planners for assigned classes and subjects.');
    }

    private function buildPlannerPdf(MonthlyPlanner $planner): string
    {
        $lines = [
            $planner->subject?->name.' Monthly Planner',
            $planner->month_label.' | '.$planner->schoolClass?->name.($planner->schoolClass?->section ? ' - '.$planner->schoolClass->section : '').' | '.$planner->academic_session,
            '',
        ];

        foreach ($planner->days as $day) {
            $lines[] = 'Day '.$day->day_number.' - '.$day->plan_date->format('M d, Y');
            foreach ([
                'Topic' => $day->topic,
                'Chapter' => $day->chapter,
                'Learning Objective' => $day->learning_objective,
                'Class Activity' => $day->class_activity,
                'Homework' => $day->homework,
                'Notes' => $day->notes,
            ] as $label => $value) {
                if (filled($value)) {
                    array_push($lines, ...$this->wrapPdfLine($label.': '.$value, 96));
                }
            }
            $lines[] = '';
        }

        $pages = array_chunk($lines, 45);
        $objects = [];
        $pageObjectNumbers = [];

        foreach ($pages as $index => $pageLines) {
            $content = "BT\n/F1 10 Tf\n50 800 Td\n14 TL\n";
            foreach ($pageLines as $line) {
                $content .= '('.$this->pdfText($line).") Tj\nT*\n";
            }
            $content .= "ET\n";

            $contentObject = 4 + ($index * 2);
            $pageObject = $contentObject + 1;
            $objects[$contentObject] = "<< /Length ".strlen($content)." >>\nstream\n".$content."endstream";
            $objects[$pageObject] = "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 3 0 R >> >> /Contents {$contentObject} 0 R >>";
            $pageObjectNumbers[] = $pageObject.' 0 R';
        }

        $objects[1] = '<< /Type /Catalog /Pages 2 0 R >>';
        $objects[2] = '<< /Type /Pages /Kids ['.implode(' ', $pageObjectNumbers).'] /Count '.count($pageObjectNumbers).' >>';
        $objects[3] = '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>';
        ksort($objects);

        $pdf = "%PDF-1.4\n";
        $offsets = [0];
        foreach ($objects as $number => $object) {
            $offsets[$number] = strlen($pdf);
            $pdf .= "{$number} 0 obj\n{$object}\nendobj\n";
        }

        $xref = strlen($pdf);
        $pdf .= "xref\n0 ".(count($objects) + 1)."\n0000000000 65535 f \n";
        for ($i = 1; $i <= count($objects); $i++) {
            $pdf .= sprintf("%010d 00000 n \n", $offsets[$i]);
        }

        return $pdf."trailer\n<< /Size ".(count($objects) + 1)." /Root 1 0 R >>\nstartxref\n{$xref}\n%%EOF";
    }

    private function wrapPdfLine(string $line, int $limit): array
    {
        return str($line)->wordWrap($limit, "\n", true)->explode("\n")->all();
    }

    private function pdfText(?string $text): string
    {
        return str_replace(['\\', '(', ')', "\r", "\n"], ['\\\\', '\(', '\)', ' ', ' '], (string) $text);
    }
}
