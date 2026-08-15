<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('timetable_entries', function (Blueprint $table) {
            if (!Schema::hasColumn('timetable_entries', 'period_number')) {
                $table->unsignedTinyInteger('period_number')->nullable()->after('day_of_week');
            }

            if (!Schema::hasColumn('timetable_entries', 'room_number')) {
                $table->string('room_number')->nullable()->after('room');
            }

            if (!Schema::hasColumn('timetable_entries', 'effective_from')) {
                $table->date('effective_from')->nullable()->after('room_number');
            }

            if (!Schema::hasColumn('timetable_entries', 'effective_until')) {
                $table->date('effective_until')->nullable()->after('effective_from');
            }
        });

        Schema::create('teacher_absences', function (Blueprint $table) {
            $table->id();
            $table->foreignId('teacher_id')->constrained()->cascadeOnDelete();
            $table->date('absence_date');
            $table->string('reason')->nullable();
            $table->foreignId('reported_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();

            $table->unique(['teacher_id', 'absence_date']);
        });

        Schema::create('substitute_assignments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('timetable_entry_id')->constrained()->cascadeOnDelete();
            $table->foreignId('absent_teacher_id')->constrained('teachers')->cascadeOnDelete();
            $table->foreignId('substitute_teacher_id')->constrained('teachers')->cascadeOnDelete();
            $table->date('assignment_date');
            $table->text('notes')->nullable();
            $table->foreignId('assigned_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamp('notified_at')->nullable();
            $table->timestamps();

            $table->unique(['timetable_entry_id', 'assignment_date'], 'substitute_entry_date_unique');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('substitute_assignments');
        Schema::dropIfExists('teacher_absences');

        Schema::table('timetable_entries', function (Blueprint $table) {
            foreach (['effective_until', 'effective_from', 'room_number', 'period_number'] as $column) {
                if (Schema::hasColumn('timetable_entries', $column)) {
                    $table->dropColumn($column);
                }
            }
        });
    }
};
