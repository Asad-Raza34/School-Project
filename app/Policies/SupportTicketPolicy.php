<?php

namespace App\Policies;

use App\Models\SupportTicket;
use App\Models\User;

class SupportTicketPolicy
{
    public function viewAny(User $user): bool
    {
        return $user->hasAnyRole(['super_admin', 'admin', 'teacher']);
    }

    public function view(User $user, SupportTicket $ticket): bool
    {
        return $user->hasAnyRole(['super_admin', 'admin', 'teacher']);
    }

    public function update(User $user, SupportTicket $ticket): bool
    {
        return $user->hasAnyRole(['super_admin', 'admin', 'teacher']);
    }
}
