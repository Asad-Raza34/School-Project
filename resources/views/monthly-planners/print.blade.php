<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Monthly Planner - {{ $planner->month_label }}</title>
    <style>
        body { color: #0f172a; font-family: Arial, sans-serif; margin: 24px; }
        h1 { margin-bottom: 4px; }
        .meta { color: #475569; margin-bottom: 20px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #cbd5e1; font-size: 12px; padding: 8px; vertical-align: top; }
        th { background: #0f172a; color: white; text-align: left; }
        @media print { .no-print { display: none; } body { margin: 12mm; } }
    </style>
</head>
<body>
    <button class="no-print" onclick="window.print()">Print / Save as PDF</button>
    <h1>{{ $planner->subject?->name }} Monthly Planner</h1>
    <div class="meta">
        {{ $planner->month_label }} | {{ $planner->schoolClass?->name }}{{ $planner->schoolClass?->section ? ' - '.$planner->schoolClass->section : '' }} | {{ $planner->academic_session }}
    </div>
    <table>
        <thead>
            <tr>
                <th>Day</th>
                <th>Topic</th>
                <th>Chapter</th>
                <th>Learning Objective</th>
                <th>Class Activity</th>
                <th>Homework</th>
                <th>Notes</th>
            </tr>
        </thead>
        <tbody>
            @foreach($planner->days as $day)
                <tr>
                    <td>Day {{ $day->day_number }}<br>{{ $day->plan_date->format('M d') }}</td>
                    <td>{{ $day->topic }}</td>
                    <td>{{ $day->chapter }}</td>
                    <td>{{ $day->learning_objective }}</td>
                    <td>{{ $day->class_activity }}</td>
                    <td>{{ $day->homework }}</td>
                    <td>{{ $day->notes }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>
    @if($autoPrint)
        <script>window.addEventListener('load', () => window.print());</script>
    @endif
</body>
</html>
