@extends('layouts.app')

@section('page-title', 'Child Monthly Planner')

@section('content')
@include('monthly-planners.readonly', ['planner' => $planner, 'backUrl' => '/parent/monthly-planners', 'canManage' => false])
@endsection
