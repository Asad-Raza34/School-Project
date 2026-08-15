@extends('layouts.app')

@section('content')

<h1 class="text-3xl font-bold mb-6">
    Welcome {{ $teacher->name }}
</h1>

<div class="grid grid-cols-1 md:grid-cols-2 gap-6">

    <!-- HOMEWORK CARD -->

    <div class="bg-white shadow-lg rounded-xl p-6">

        <h2 class="text-xl font-bold text-blue-700">
            Total Homework
        </h2>

        <p class="text-4xl mt-4 font-bold">
            {{ $totalHomework }}
        </p>

    </div>

    <!-- RESULTS CARD -->

    <div class="bg-white shadow-lg rounded-xl p-6">

        <h2 class="text-xl font-bold text-green-700">
            Total Results
        </h2>

        <p class="text-4xl mt-4 font-bold">
            {{ $totalResults }}
        </p>

    </div>

</div>

@endsection