<?php

namespace App\Providers;

use App\Models\FeePaymentReceipt;
use App\Models\SupportTicket;
use App\Policies\FeePaymentReceiptPolicy;
use App\Policies\SupportTicketPolicy;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Gate::policy(FeePaymentReceipt::class, FeePaymentReceiptPolicy::class);
        Gate::policy(SupportTicket::class, SupportTicketPolicy::class);
    }
}
