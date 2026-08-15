@extends('layouts.app')

@section('content')

<div class="max-w-4xl mx-auto bg-white border rounded p-6">
    <h1 class="text-2xl font-bold mb-1">Add Teacher</h1>
    <p class="text-sm text-gray-500 mb-6">Create login credentials and assign one class-subject pair.</p>

    @if($errors->any())
        <div class="bg-red-100 text-red-700 p-3 mb-4 rounded">
            <ul class="list-disc pl-5">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <form method="POST" action="/add-teacher" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        @csrf

        <input type="text" name="name" value="{{ old('name') }}" placeholder="Teacher name" class="border p-3 rounded" required>
        <input type="email" name="email" value="{{ old('email') }}" placeholder="Email" class="border p-3 rounded" required>
        <input type="text" name="phone" value="{{ old('phone') }}" placeholder="Phone" class="border p-3 rounded">
        <input type="password" name="password" placeholder="Password" class="border p-3 rounded" required>

        <div>
            <label class="block text-sm font-semibold mb-1">Assigned Class</label>
            <select name="school_class_id" class="border p-3 rounded w-full">
                <option value="">Create new class below</option>
                @foreach($classes as $class)
                    <option value="{{ $class->id }}" @selected(old('school_class_id') == $class->id)>
                        {{ $class->name }}
                    </option>
                @endforeach
            </select>
            <input type="text" name="new_class_name" value="{{ old('new_class_name') }}" placeholder="New class name" class="border p-3 rounded w-full mt-2">
        </div>

        <div>
            <label class="block text-sm font-semibold mb-1">Subject</label>
            <select name="subject_id" class="border p-3 rounded w-full">
                <option value="">Create new subject below</option>
                @foreach($subjects as $subject)
                    <option value="{{ $subject->id }}" @selected(old('subject_id') == $subject->id)>
                        {{ $subject->name }}
                    </option>
                @endforeach
            </select>
            <input type="text" name="new_subject_name" value="{{ old('new_subject_name') }}" placeholder="New subject name" class="border p-3 rounded w-full mt-2">
        </div>

        <div class="md:col-span-2 flex gap-3">
            <button class="bg-blue-600 text-white px-5 py-2 rounded">
                Save Teacher
            </button>
            <a href="/teachers" class="bg-gray-200 text-gray-800 px-5 py-2 rounded">
                Cancel
            </a>
        </div>
    </form>
</div>

@endsection
