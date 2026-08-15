<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class FeeInvoice extends Model
{
    protected $fillable = [
        'student_id',
        'billing_month',
        'amount',
        'status',
        'due_date',
        'paid_at',
        'notes',
        'generated_by',
    ];

    protected $casts = [
        'billing_month' => 'date',
        'due_date' => 'date',
        'paid_at' => 'datetime',
        'amount' => 'decimal:2',
    ];

    public function student(): BelongsTo
    {
        return $this->belongsTo(Student::class);
    }

    public function generator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'generated_by');
    }

    public function paymentReceipts(): HasMany
    {
        return $this->hasMany(FeePaymentReceipt::class);
    }

    public function latestReceipt()
    {
        return $this->hasOne(FeePaymentReceipt::class)->latestOfMany();
    }
}
