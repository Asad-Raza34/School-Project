@extends('layouts.app')

@section('page-title', 'Profile')

@section('content')
<div class="mx-auto max-w-5xl space-y-6">
    <section class="sms-panel">
        <p class="text-sm font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">Account settings</p>
        <h2 class="mt-1 text-2xl font-extrabold text-slate-950 dark:text-white">{{ auth()->user()->name }}</h2>
        <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">Update your profile information, password, and account controls.</p>
    </section>

    <section class="grid grid-cols-1 gap-6 lg:grid-cols-2">
        <div class="sms-panel">
            @include('profile.partials.update-profile-information-form')
        </div>

        <div class="sms-panel">
            @include('profile.partials.update-password-form')
        </div>
    </section>

    <section class="sms-panel border-rose-200 dark:border-rose-900/60">
        @include('profile.partials.delete-user-form')
    </section>
</div>
@endsection
