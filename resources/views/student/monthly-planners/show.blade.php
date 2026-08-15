@extends('layouts.app')

@section('page-title', 'Monthly Planner')

@section('content')
@include('monthly-planners.readonly', ['planner' => $planner, 'backUrl' => '/student/monthly-planners', 'canManage' => false])
@endsection
