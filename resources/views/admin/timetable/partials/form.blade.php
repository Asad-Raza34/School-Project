@if($errors->any())
    <div class="bg-red-100 text-red-700 p-3 rounded mb-4">
        <ul class="list-disc pl-5">
            @foreach($errors->all() as $error)
                <li>{{ $error }}</li>
            @endforeach
        </ul>
    </div>
@endif

<form method="POST" action="{{ $action }}" class="space-y-4">
    @csrf
    @if($method !== 'POST')
        @method($method)
    @endif

    <div>
        <label class="block font-semibold mb-1">Class</label>
        <select name="school_class_id" class="border rounded p-2 w-full" required>
            @foreach($classes as $class)
                <option value="{{ $class->id }}" @selected(old('school_class_id', $entry?->school_class_id) == $class->id)>{{ $class->name }}</option>
            @endforeach
        </select>
    </div>

    <div>
        <label class="block font-semibold mb-1">Subject</label>
        <select name="subject_id" class="border rounded p-2 w-full" required>
            @foreach($subjects as $subject)
                <option value="{{ $subject->id }}" @selected(old('subject_id', $entry?->subject_id) == $subject->id)>{{ $subject->name }}</option>
            @endforeach
        </select>
    </div>

    <div>
        <label class="block font-semibold mb-1">Teacher</label>
        <select name="teacher_id" class="border rounded p-2 w-full">
            <option value="">No teacher selected</option>
            @foreach($teachers as $teacher)
                <option value="{{ $teacher->id }}" @selected(old('teacher_id', $entry?->teacher_id) == $teacher->id)>{{ $teacher->name }}</option>
            @endforeach
        </select>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-4 gap-3">
        <div>
            <label class="block font-semibold mb-1">Day</label>
            <select name="day_of_week" class="border rounded p-2 w-full" required>
                @foreach($days as $day)
                    <option value="{{ $day }}" @selected(old('day_of_week', $entry?->day_of_week) === $day)>{{ $day }}</option>
                @endforeach
            </select>
        </div>
        <div>
            <label class="block font-semibold mb-1">Period Number</label>
            <input type="number" min="1" max="12" name="period_number" value="{{ old('period_number', $entry?->period_number ?? 1) }}" class="border rounded p-2 w-full" required>
        </div>
        <div>
            <label class="block font-semibold mb-1">Start</label>
            <input type="time" name="starts_at" value="{{ old('starts_at', $entry?->starts_at ? substr($entry->starts_at, 0, 5) : '') }}" class="border rounded p-2 w-full" required>
        </div>
        <div>
            <label class="block font-semibold mb-1">End</label>
            <input type="time" name="ends_at" value="{{ old('ends_at', $entry?->ends_at ? substr($entry->ends_at, 0, 5) : '') }}" class="border rounded p-2 w-full" required>
        </div>
    </div>

    <div>
        <label class="block font-semibold mb-1">Room Number</label>
        <input type="text" name="room_number" value="{{ old('room_number', $entry?->room_number ?? $entry?->room) }}" class="border rounded p-2 w-full">
        <input type="hidden" name="room" value="{{ old('room', $entry?->room) }}">
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
        <div>
            <label class="block font-semibold mb-1">Effective From</label>
            <input type="date" name="effective_from" value="{{ old('effective_from', $entry?->effective_from?->format('Y-m-d')) }}" class="border rounded p-2 w-full">
        </div>
        <div>
            <label class="block font-semibold mb-1">Effective Until</label>
            <input type="date" name="effective_until" value="{{ old('effective_until', $entry?->effective_until?->format('Y-m-d')) }}" class="border rounded p-2 w-full">
        </div>
    </div>

    <div class="flex gap-2">
        <button class="sms-btn">Save</button>
        <a href="/admin/timetable" class="sms-btn-secondary">Cancel</a>
    </div>
</form>
