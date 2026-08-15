@extends('layouts.app')

@section('content')

<div class="text-center mt-20">

    <h1 class="text-5xl font-bold text-red-500">403</h1>

    <h2 class="text-2xl mt-4 font-semibold">Access Denied</h2>

    <p class="mt-2 text-gray-600">
        You are not authorized to access this page.
    </p>

    <a href="/dashboard" class="mt-6 inline-block bg-blue-500 text-white px-4 py-2 rounded">
        Go Back to Dashboard
    </a>

</div>

@endsection