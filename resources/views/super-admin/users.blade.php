@extends('layouts.app')

@section('page-title', 'Users')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>
            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Users
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Block, unblock, suspend, or delete accounts.
            </p>
        </div>

        <a href="/super-admin/dashboard" class="sms-btn">
            Dashboard
        </a>

    </div>

    {{-- Success --}}
    @if(session('success'))
        <div class="rounded-xl border border-green-200 bg-green-50 p-4 text-green-700 dark:border-green-900 dark:bg-green-950/40 dark:text-green-300">
            {{ session('success') }}
        </div>
    @endif

    {{-- Validation --}}
    @if($errors->any())
        <div class="rounded-xl border border-red-200 bg-red-50 p-4 text-red-700 dark:border-red-900 dark:bg-red-950/40 dark:text-red-300">
            <ul class="list-disc pl-5 space-y-1">
                @foreach($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    {{-- Filters --}}
    <form method="GET"
          action="/super-admin/users"
          class="sms-panel grid grid-cols-1 gap-3 md:grid-cols-3">

        <select name="role" class="rounded-lg">

            <option value="">All roles</option>

            @foreach(['admin', 'student', 'parent', 'teacher', 'super_admin'] as $role)

                <option value="{{ $role }}"
                        @selected(request('role') === $role)>

                    {{ ucfirst(str_replace('_',' ',$role)) }}

                </option>

            @endforeach

        </select>

        <select name="status" class="rounded-lg">

            <option value="">All statuses</option>

            @foreach(['active', 'blocked', 'suspended'] as $status)

                <option value="{{ $status }}"
                        @selected(request('status') === $status)>

                    {{ ucfirst($status) }}

                </option>

            @endforeach

        </select>

        <button class="sms-btn w-full md:w-auto">
            Filter
        </button>

    </form>

    {{-- Users Table --}}
    <div class="sms-panel">

        <div class="overflow-x-auto">

            <table class="sms-table">

                <thead>

                    <tr>

                        <th>Name</th>
                        <th>Email</th>
                        <th>Roles</th>
                        <th>Status</th>
                        <th>Suspend Until</th>
                        <th class="text-right">Actions</th>

                    </tr>

                </thead>

                <tbody>

                    @forelse($users as $user)

                        <tr>

                            <td class="font-semibold">
                                {{ $user->name }}
                            </td>

                            <td>
                                {{ $user->email }}
                            </td>

                            <td>
                                <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-300">
                                    {{ $user->roles->pluck('name')->implode(', ') }}
                                </span>
                            </td>

                            <td>

                                @php
                                    $status = $user->status ?? 'active';
                                @endphp

                                @if($status == 'active')

                                    <span class="sms-badge bg-emerald-50 text-emerald-700 dark:bg-emerald-950 dark:text-emerald-300">
                                        Active
                                    </span>

                                @elseif($status == 'blocked')

                                    <span class="sms-badge bg-red-50 text-red-700 dark:bg-red-950 dark:text-red-300">
                                        Blocked
                                    </span>

                                @else

                                    <span class="sms-badge bg-amber-50 text-amber-700 dark:bg-amber-950 dark:text-amber-300">
                                        Suspended
                                    </span>

                                @endif

                            </td>

                            <td>

                                {{ $user->suspended_until?->format('Y-m-d H:i') ?: '-' }}

                            </td>

                            <td>

                                <div class="flex flex-wrap justify-end gap-2">

                                    @if($user->isBlocked())

                                        <form method="POST"
                                              action="/super-admin/users/{{ $user->id }}/unblock">

                                            @csrf
                                            @method('PATCH')

                                            <button class="rounded-lg bg-emerald-600 px-3 py-2 text-sm font-medium text-white hover:bg-emerald-700 transition">

                                                Unblock

                                            </button>

                                        </form>

                                    @else

                                        <form method="POST"
                                              action="/super-admin/users/{{ $user->id }}/block">

                                            @csrf
                                            @method('PATCH')

                                            <button class="rounded-lg bg-red-600 px-3 py-2 text-sm font-medium text-white hover:bg-red-700 transition">

                                                Block

                                            </button>

                                        </form>

                                    @endif

                                    <form method="POST"
                                          action="/super-admin/users/{{ $user->id }}/suspend"
                                          class="flex flex-wrap gap-2">

                                        @csrf
                                        @method('PATCH')

                                        <input type="datetime-local"
                                               name="suspended_until"
                                               class="rounded-lg"
                                               required>

                                        <button class="rounded-lg bg-amber-500 px-3 py-2 text-sm font-medium text-white hover:bg-amber-600 transition">

                                            Suspend

                                        </button>

                                    </form>

                                    <form method="POST"
                                          action="/super-admin/users/{{ $user->id }}"
                                          onsubmit="return confirm('Delete this account?')">

                                        @csrf
                                        @method('DELETE')

                                        <button class="rounded-lg bg-slate-800 px-3 py-2 text-sm font-medium text-white hover:bg-slate-900 transition">

                                            Delete

                                        </button>

                                    </form>

                                </div>

                            </td>

                        </tr>

                    @empty

                        <tr>

                            <td colspan="6">

                                <div class="sms-empty">

                                    No users found.

                                </div>

                            </td>

                        </tr>

                    @endforelse

                </tbody>

            </table>

        </div>

        <div class="mt-6">

            {{ $users->links() }}

        </div>

    </div>

</div>

@endsection