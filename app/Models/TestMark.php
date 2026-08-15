<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TestMark extends Model
{
    protected $fillable = [
        'student_id',
        'teacher_id',
        'subject',
        'marks',
        'total_marks',
        'date'
    ];

    // =========================
    // RELATIONSHIP
    // =========================

    public function student()
    {
        return $this->belongsTo(Student::class);
    }

    public function teacher()
    {
        return $this->belongsTo(Teacher::class);
    }
}
