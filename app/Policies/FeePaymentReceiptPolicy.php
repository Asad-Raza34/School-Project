<?php

namespace App\Policies;

use App\Models\FeePaymentReceipt;
use App\Models\User;

class FeePaymentReceiptPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasAnyRole(['super_admin', 'admin']);
    }

    public function view(User $user, FeePaymentReceipt $receipt): bool
    {
        return $user->hasAnyRole(['super_admin', 'admin'])
            || $receipt->parent_id === $user->id;
    }

    public function approve(User $user, FeePaymentReceipt $receipt): bool
    {
        return $user->hasRole('super_admin') && $receipt->status === 'pending';
    }

    public function reject(User $user, FeePaymentReceipt $receipt): bool
    {
        return $user->hasRole('super_admin') && $receipt->status === 'pending';
    }
}
