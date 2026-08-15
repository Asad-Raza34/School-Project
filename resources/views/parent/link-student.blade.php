@extends('layouts.app')

@section('page-title', 'Link Student')

@section('content')

<div class="space-y-6">

    {{-- Header --}}
    <div class="sms-panel flex flex-col gap-4 md:flex-row md:items-center md:justify-between">

        <div>

            <h1 class="text-2xl font-extrabold text-slate-950 dark:text-white">
                Link Your Child
            </h1>

            <p class="text-sm text-slate-500 dark:text-slate-400">
                Connect your child account using the secure student link code provided by the school.
            </p>

        </div>

    </div>

    {{-- Success Message --}}
    @if(session('success'))

        <div class="rounded-xl border border-emerald-200 bg-emerald-50 p-4 text-emerald-700 dark:border-emerald-900 dark:bg-emerald-950/40 dark:text-emerald-300">

            {{ session('success') }}

        </div>

    @endif

    {{-- Error Message --}}
    @if(session('error'))

        <div class="rounded-xl border border-red-200 bg-red-50 p-4 text-red-700 dark:border-red-900 dark:bg-red-950/40 dark:text-red-300">

            {{ session('error') }}

        </div>

    @endif

    {{-- Validation Error --}}
    @error('link_code')

        <div class="rounded-xl border border-red-200 bg-red-50 p-4 text-red-700 dark:border-red-900 dark:bg-red-950/40 dark:text-red-300">

            {{ $message }}

        </div>

    @enderror

    {{-- Form Card --}}
    <div class="sms-panel max-w-2xl mx-auto">

        <div class="mb-6">

            <div class="inline-flex h-14 w-14 items-center justify-center rounded-2xl bg-cyan-100 text-cyan-700 dark:bg-cyan-900/40 dark:text-cyan-300">

                <svg xmlns="http://www.w3.org/2000/svg"
                     class="h-7 w-7"
                     fill="none"
                     viewBox="0 0 24 24"
                     stroke="currentColor">

                    <path stroke-linecap="round"
                          stroke-linejoin="round"
                          stroke-width="2"
                          d="M17 20h5V4H2v16h5m10 0v-4a3 3 0 00-3-3H10a3 3 0 00-3 3v4m10 0H7m10-10a4 4 0 11-8 0 4 4 0 018 0z"/>

                </svg>

            </div>

            <h2 class="mt-4 text-xl font-bold text-slate-900 dark:text-white">
                Student Verification
            </h2>

            <p class="mt-1 text-sm text-slate-500 dark:text-slate-400">
                Enter the unique student link code to securely connect your child's account.
            </p>

        </div>

        <form method="POST"
              action="/parent/link-student"
              class="space-y-6">

            @csrf

            <div>

                <label class="mb-2 block text-sm font-semibold text-slate-700 dark:text-slate-300">

                    Student Link Code

                </label>

                <input
                    type="text"
                    name="link_code"
                    value="{{ old('link_code') }}"
                    placeholder="Example: SCH-AB12CD"
                    class="w-full rounded-xl border-slate-300 dark:border-slate-700 dark:bg-slate-900 dark:text-white focus:border-cyan-500 focus:ring-cyan-500">

            </div>

            <div class="flex items-center justify-end gap-3">

                <button type="submit"
                        class="sms-btn">

                    Link Student

                </button>

            </div>

        </form>

    </div>

</div>

@endsection