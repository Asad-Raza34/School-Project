<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('school_classes', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('section')->nullable();
            $table->text('description')->nullable();
            $table->timestamps();
            $table->unique(['name', 'section']);
        });

        Schema::create('subjects', function (Blueprint $table) {
            $table->id();
            $table->string('name')->unique();
            $table->string('code')->nullable()->unique();
            $table->text('description')->nullable();
            $table->timestamps();
        });

        Schema::create('class_subject', function (Blueprint $table) {
            $table->id();
            $table->foreignId('school_class_id')->constrained()->cascadeOnDelete();
            $table->foreignId('subject_id')->constrained()->cascadeOnDelete();
            $table->timestamps();
            $table->unique(['school_class_id', 'subject_id']);
        });

        Schema::create('teacher_assignments', function (Blueprint $table) {
            $table->id();
            $table->foreignId('teacher_id')->constrained()->cascadeOnDelete();
            $table->foreignId('school_class_id')->constrained()->cascadeOnDelete();
            $table->foreignId('subject_id')->nullable()->constrained()->nullOnDelete();
            $table->timestamps();
            $table->unique(['teacher_id', 'school_class_id', 'subject_id'], 'teacher_class_subject_unique');
        });

        if (Schema::hasTable('teachers')) {
            Schema::table('teachers', function (Blueprint $table) {
                if (!Schema::hasColumn('teachers', 'school_class_id')) {
                    $table->foreignId('school_class_id')->nullable()->after('user_id')->constrained('school_classes')->nullOnDelete();
                }

                if (!Schema::hasColumn('teachers', 'subject_id')) {
                    $table->foreignId('subject_id')->nullable()->after('school_class_id')->constrained('subjects')->nullOnDelete();
                }
            });
        }

        if (Schema::hasTable('students') && !Schema::hasColumn('students', 'school_class_id')) {
            Schema::table('students', function (Blueprint $table) {
                $table->foreignId('school_class_id')->nullable()->after('class')->constrained('school_classes')->nullOnDelete();
            });
        }

        if (Schema::hasTable('homeworks') && !Schema::hasColumn('homeworks', 'teacher_id')) {
            Schema::table('homeworks', function (Blueprint $table) {
                $table->foreignId('teacher_id')->nullable()->after('id')->constrained('teachers')->nullOnDelete();
            });
        }

        if (Schema::hasTable('test_marks') && !Schema::hasColumn('test_marks', 'teacher_id')) {
            Schema::table('test_marks', function (Blueprint $table) {
                $table->foreignId('teacher_id')->nullable()->after('student_id')->constrained('teachers')->nullOnDelete();
            });
        }

        if (Schema::hasTable('attendances')) {
            Schema::table('attendances', function (Blueprint $table) {
                if (!Schema::hasColumn('attendances', 'teacher_id')) {
                    $table->foreignId('teacher_id')->nullable()->after('student_id')->constrained('teachers')->nullOnDelete();
                }

                if (!Schema::hasColumn('attendances', 'marked_by')) {
                    $table->foreignId('marked_by')->nullable()->after('teacher_id')->constrained('users')->nullOnDelete();
                }
            });
        }

        if (Schema::hasTable('students')) {
            DB::table('students')
                ->select('class')
                ->whereNotNull('class')
                ->distinct()
                ->orderBy('class')
                ->get()
                ->each(function ($studentClass) {
                    $classId = DB::table('school_classes')->insertGetId([
                        'name' => $studentClass->class,
                        'created_at' => now(),
                        'updated_at' => now(),
                    ]);

                    DB::table('students')
                        ->where('class', $studentClass->class)
                        ->whereNull('school_class_id')
                        ->update(['school_class_id' => $classId]);
                });
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('attendances')) {
            Schema::table('attendances', function (Blueprint $table) {
                if (Schema::hasColumn('attendances', 'marked_by')) {
                    $table->dropConstrainedForeignId('marked_by');
                }

                if (Schema::hasColumn('attendances', 'teacher_id')) {
                    $table->dropConstrainedForeignId('teacher_id');
                }
            });
        }

        if (Schema::hasTable('test_marks') && Schema::hasColumn('test_marks', 'teacher_id')) {
            Schema::table('test_marks', function (Blueprint $table) {
                $table->dropConstrainedForeignId('teacher_id');
            });
        }

        if (Schema::hasTable('homeworks') && Schema::hasColumn('homeworks', 'teacher_id')) {
            Schema::table('homeworks', function (Blueprint $table) {
                $table->dropConstrainedForeignId('teacher_id');
            });
        }

        if (Schema::hasTable('students') && Schema::hasColumn('students', 'school_class_id')) {
            Schema::table('students', function (Blueprint $table) {
                $table->dropConstrainedForeignId('school_class_id');
            });
        }

        if (Schema::hasTable('teachers')) {
            Schema::table('teachers', function (Blueprint $table) {
                if (Schema::hasColumn('teachers', 'subject_id')) {
                    $table->dropConstrainedForeignId('subject_id');
                }

                if (Schema::hasColumn('teachers', 'school_class_id')) {
                    $table->dropConstrainedForeignId('school_class_id');
                }
            });
        }

        Schema::dropIfExists('teacher_assignments');
        Schema::dropIfExists('class_subject');
        Schema::dropIfExists('subjects');
        Schema::dropIfExists('school_classes');
    }
};
