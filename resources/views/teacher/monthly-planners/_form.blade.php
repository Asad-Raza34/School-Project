<div class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">
    <div>
        <label class="mb-1 block text-sm font-semibold text-slate-700 dark:text-slate-200">Academic Session</label>
        <input name="academic_session" value="{{ old('academic_session', now()->format('Y').'-'.now()->addYear()->format('Y')) }}" class="w-full rounded-md" required>
    </div>
    <div>
        <label class="mb-1 block text-sm font-semibold text-slate-700 dark:text-slate-200">Class / Section</label>
        <select name="school_class_id" class="w-full rounded-md" required>
            <option value="">Select class</option>
            @foreach($classes as $class)
                <option value="{{ $class->id }}" @selected(old('school_class_id') == $class->id)>{{ $class->name }}{{ $class->section ? ' - '.$class->section : '' }}</option>
            @endforeach
        </select>
    </div>
    <div>
        <label class="mb-1 block text-sm font-semibold text-slate-700 dark:text-slate-200">Subject</label>
        <select name="subject_id" class="w-full rounded-md" required>
            <option value="">Select subject</option>
            @foreach($subjects as $subject)
                <option value="{{ $subject->id }}" @selected(old('subject_id') == $subject->id)>{{ $subject->name }}</option>
            @endforeach
        </select>
    </div>
    <div>
        <label class="mb-1 block text-sm font-semibold text-slate-700 dark:text-slate-200">Month</label>
        <input type="month" name="month" value="{{ old('month', now()->format('Y-m')) }}" class="w-full rounded-md" required>
    </div>
</div>
