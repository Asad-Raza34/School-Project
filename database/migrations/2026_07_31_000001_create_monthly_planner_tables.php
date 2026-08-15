<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('monthly_planners', function (Blueprint $table) {
            $table->id();
            $table->foreignId('teacher_id')->constrained()->cascadeOnDelete();
            $table->foreignId('school_class_id')->constrained()->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained()->cascadeOnDelete();
            $table->string('academic_session');
            $table->date('month');
            $table->enum('status', ['draft', 'submitted'])->default('draft');
            $table->timestamp('submitted_at')->nullable();
            $table->timestamps();

            $table->unique(
                ['teacher_id', 'school_class_id', 'subject_id', 'academic_session', 'month'],
                'monthly_planner_unique_scope'
            );
        });

        Schema::create('monthly_planner_days', function (Blueprint $table) {
            $table->id();
            $table->foreignId('monthly_planner_id')->constrained()->cascadeOnDelete();
            $table->date('plan_date');
            $table->unsignedTinyInteger('day_number');
            $table->string('topic')->nullable();
            $table->string('chapter')->nullable();
            $table->text('learning_objective')->nullable();
            $table->text('class_activity')->nullable();
            $table->text('homework')->nullable();
            $table->text('notes')->nullable();
            $table->timestamp('notified_at')->nullable();
            $table->timestamps();

            $table->unique(['monthly_planner_id', 'plan_date']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('monthly_planner_days');
        Schema::dropIfExists('monthly_planners');
    }
};
