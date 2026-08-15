@extends('layouts.app')

@section('page-title', 'Monthly Planner')

@section('content')
@include('monthly-planners.readonly', ['planner' => $planner, 'backUrl' => '/teacher/monthly-planners', 'canManage' => true])
@endsection
