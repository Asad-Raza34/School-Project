@extends('layouts.app')

@section('page-title', 'Activity Logs')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Activity Logs
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Monitor user actions and system activities.
            </p>
        </div>

        <a href="/super-admin/dashboard" class="sms-btn">
            Dashboard
        </a>

    </div>

    {{-- Activity Logs Table --}}
    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>

                    <tr>

                        <th>Time</th>
                        <th>User</th>
                        <th>Action</th>
                        <th>Route</th>
                        <th>IP Address</th>

                    </tr>

                </thead>

                <tbody>

                    @forelse($logs as $log)

                        <tr>

                            <td>
                                {{ $log->created_at?->format('Y-m-d H:i:s') }}
                            </td>

                            <td class="font-semibold">
                                {{ $log->user?->name ?: 'System' }}
                            </td>

                            <td>
                                <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                    {{ $log->action }}
                                </span>
                            </td>

                            <td class="text-slate-600 dark:text-slate-300">
                                {{ $log->route }}
                            </td>

                            <td>
                                <span class="font-mono text-xs text-slate-500 dark:text-slate-400">
                                    {{ $log->ip_address }}
                                </span>
                            </td>

                        </tr>

                    @empty

                        <tr>

                            <td colspan="5">

                                <div class="sms-empty">

                                    No activity logs yet.

                                </div>

                            </td>

                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-6">

            {{ $logs->links() }}

        </div>

    </div>

</div>

@endsection