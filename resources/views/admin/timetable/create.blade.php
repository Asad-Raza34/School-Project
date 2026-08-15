@extends('layouts.app')

@section('page-title', 'Add Timetable Entry')

@section('content')

<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Add Timetable Entry
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Create a new timetable entry for a class schedule.
        </p>
    </div>

    <div class="sms-panel">

        @include('admin.timetable.partials.form', [
            'action' => '/admin/timetable',
            'method' => 'POST',
            'entry' => null,
        ])

    </div>

</div>

@endsection