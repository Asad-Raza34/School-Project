<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Attendance extends Model
{
    //
    protected $fillable = ['student_id', 'teacher_id', 'marked_by', 'date', 'status'];

    public function student()
{
    return $this->belongsTo(\App\Models\Student::class);
}

    public function teacher()
    {
        return $this->belongsTo(Teacher::class);
    }
}
