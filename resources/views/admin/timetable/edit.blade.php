@extends('layouts.app')

@section('page-title', 'Edit Timetable Entry')

@section('content')

<div class="space-y-6">

    <div class="sms-panel">
        <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
            Edit Timetable Entry
        </h1>

        <p class="text-sm text-slate-500 dark:text-slate-400">
            Update the timetable entry details.
        </p>
    </div>

    <div class="sms-panel">

        @include('admin.timetable.partials.form', [
            'action' => '/admin/timetable/' . $entry->id,
            'method' => 'PUT',
            'entry' => $entry,
        ])

    </div>

</div>

@endsection