<x-guest-layout>
    {{-- Animated Background Elements --}}
    <div class="relative">
        <div class="absolute -top-20 -right-20 h-64 w-64 rounded-full bg-cyan-200 opacity-30 blur-3xl animate-pulse"></div>
        <div class="absolute -bottom-20 -left-20 h-64 w-64 rounded-full bg-blue-200 opacity-30 blur-3xl animate-pulse" style="animation-delay: 1s;"></div>
        
        <div class="relative">
            {{-- Header with Stagger Animation --}}
            <div class="mb-8 space-y-1">
                <p class="animate-fadeInUp text-sm font-semibold uppercase tracking-wide text-cyan-700" style="animation-delay: 0.1s">
                    Create account
                </p>
                <h1 class="animate-fadeInUp text-3xl font-extrabold text-slate-950" style="animation-delay: 0.2s">
                    Join the school portal
                </h1>
                <p class="animate-fadeInUp text-sm text-slate-500" style="animation-delay: 0.3s">
                    Student and parent accounts can register here.
                </p>
            </div>

            {{-- Register Form - Enhanced UI --}}
            <form 
                method="POST" 
                action="{{ route('register') }}" 
                class="animate-fadeInUp space-y-5" 
                style="animation-delay: 0.4s"
                id="registerForm"
            >
                @csrf

                {{-- Name Field --}}
                <div class="group">
                    <x-input-label for="name" :value="__('Name')" class="text-sm font-medium text-slate-700" />
                    <div class="relative mt-2">
                        <x-text-input 
                            id="name" 
                            class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-10 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md" 
                            type="text" 
                            name="name" 
                            :value="old('name')" 
                            required 
                            autofocus 
                            autocomplete="name" 
                            placeholder="Full name" 
                        />
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-colors duration-300 group-focus-within:text-cyan-600">
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-5 w-5">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M15.75 6a3.75 3.75 0 11-7.5 0 3.75 3.75 0 017.5 0zM4.501 20.118a7.5 7.5 0 0114.998 0A17.933 17.933 0 0112 21.75c-2.676 0-5.216-.584-7.499-1.632z" />
                            </svg>
                        </div>
                    </div>
                    <x-input-error :messages="$errors->get('name')" class="mt-2 animate-slideDown text-sm" />
                </div>

                {{-- Email Field --}}
                <div class="group">
                    <x-input-label for="email" :value="__('Email')" class="text-sm font-medium text-slate-700" />
                    <div class="relative mt-2">
                        <x-text-input 
                            id="email" 
                            class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-10 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md" 
                            type="email" 
                            name="email" 
                            :value="old('email')" 
                            required 
                            autocomplete="username" 
                            placeholder="name@school.edu" 
                        />
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-colors duration-300 group-focus-within:text-cyan-600">
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-5 w-5">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75" />
                            </svg>
                        </div>
                    </div>
                    <x-input-error :messages="$errors->get('email')" class="mt-2 animate-slideDown text-sm" />
                </div>

                {{-- Password and Confirm Password - Grid Layout --}}
                <div class="grid gap-5 sm:grid-cols-2">
                    {{-- Password Field with Show/Hide --}}
                    <div class="group">
                        <x-input-label for="password" :value="__('Password')" class="text-sm font-medium text-slate-700" />
                        <div class="relative mt-2">
                            <x-text-input 
                                id="password" 
                                class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-12 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md" 
                                type="password" 
                                name="password" 
                                required 
                                autocomplete="new-password" 
                                placeholder="Password" 
                            />
                            <button 
                                type="button"
                                class="togglePassword absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-all duration-300 hover:text-cyan-600 focus:outline-none"
                                data-target="password"
                            >
                                <svg class="eyeIcon h-5 w-5 transition-transform duration-300 hover:scale-110" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                                </svg>
                                <svg class="eyeSlashIcon hidden h-5 w-5 transition-transform duration-300 hover:scale-110" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.223A10.477 10.477 0 001.934 12C3.226 16.338 7.244 19.5 12 19.5c.993 0 1.953-.138 2.863-.395M6.228 6.228A10.45 10.45 0 0112 4.5c4.756 0 8.773 3.162 10.065 7.498a10.523 10.523 0 01-4.293 5.774M6.228 6.228L3 3m3.228 3.228l3.65 3.65m7.894 7.894L21 21m-3.228-3.228l-3.65-3.65m0 0a3 3 0 10-4.243-4.243m4.242 4.242L9.88 9.88" />
                                </svg>
                            </button>
                        </div>
                        <x-input-error :messages="$errors->get('password')" class="mt-2 animate-slideDown text-sm" />
                    </div>

                    {{-- Confirm Password Field with Show/Hide --}}
                    <div class="group">
                        <x-input-label for="password_confirmation" :value="__('Confirm')" class="text-sm font-medium text-slate-700" />
                        <div class="relative mt-2">
                            <x-text-input 
                                id="password_confirmation" 
                                class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-12 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md" 
                                type="password" 
                                name="password_confirmation" 
                                required 
                                autocomplete="new-password" 
                                placeholder="Repeat password" 
                            />
                            <button 
                                type="button"
                                class="togglePassword absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-all duration-300 hover:text-cyan-600 focus:outline-none"
                                data-target="password_confirmation"
                            >
                                <svg class="eyeIcon h-5 w-5 transition-transform duration-300 hover:scale-110" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                                </svg>
                                <svg class="eyeSlashIcon hidden h-5 w-5 transition-transform duration-300 hover:scale-110" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.223A10.477 10.477 0 001.934 12C3.226 16.338 7.244 19.5 12 19.5c.993 0 1.953-.138 2.863-.395M6.228 6.228A10.45 10.45 0 0112 4.5c4.756 0 8.773 3.162 10.065 7.498a10.523 10.523 0 01-4.293 5.774M6.228 6.228L3 3m3.228 3.228l3.65 3.65m7.894 7.894L21 21m-3.228-3.228l-3.65-3.65m0 0a3 3 0 10-4.243-4.243m4.242 4.242L9.88 9.88" />
                                </svg>
                            </button>
                        </div>
                        <x-input-error :messages="$errors->get('password_confirmation')" class="mt-2 animate-slideDown text-sm" />
                    </div>
                </div>

                {{-- Role Selection - Enhanced --}}
                <div class="group">
                    <x-input-label for="role" :value="__('Account type')" class="text-sm font-medium text-slate-700" />
                    <div class="relative mt-2">
                        <select 
                            id="role" 
                            name="role" 
                            class="block w-full appearance-none rounded-xl border-slate-200 bg-white/80 px-4 py-2.5 pr-10 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md"
                        >
                            <option value="student" {{ old('role') == 'student' ? 'selected' : '' }}>Student</option>
                            <option value="parent" {{ old('role') == 'parent' ? 'selected' : '' }}>Parent</option>
                        </select>
                        <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400">
                            <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-5 w-5">
                                <path stroke-linecap="round" stroke-linejoin="round" d="M8.25 15L12 18.75 15.75 15m-7.5-6L12 5.25 15.75 9" />
                            </svg>
                        </div>
                    </div>
                    <x-input-error :messages="$errors->get('role')" class="mt-2 animate-slideDown text-sm" />
                </div>

                {{-- Register Button with Loading State --}}
                <button 
                    class="sms-btn relative w-full overflow-hidden rounded-xl bg-gradient-to-r from-cyan-600 to-blue-600 px-4 py-3 text-sm font-semibold text-white shadow-lg shadow-cyan-500/30 transition-all duration-300 hover:scale-[1.02] hover:shadow-xl hover:shadow-cyan-500/40 active:scale-[0.98]" 
                    type="submit"
                    id="registerButton"
                >
                    <span id="buttonText" class="inline-flex items-center justify-center gap-2">
                        {{ __('Register') }}
                    </span>
                    <span id="buttonLoading" class="hidden inline-flex items-center justify-center gap-2">
                        <svg class="h-5 w-5 animate-spin" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                        </svg>
                        Registering...
                    </span>
                </button>

                {{-- Login Link --}}
                <p class="text-center text-sm text-slate-500">
                    Already registered?
                    <a 
                        href="{{ route('login') }}" 
                        class="font-semibold text-cyan-700 transition-all duration-300 hover:text-cyan-900 hover:underline hover:underline-offset-2"
                    >
                        {{ __('Log in') }}
                    </a>
                </p>
            </form>
        </div>
    </div>

    {{-- Vanilla JavaScript - Sirf UI Effects ke liye --}}
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // ===== PASSWORD SHOW/HIDE FOR ALL FIELDS =====
            const toggleButtons = document.querySelectorAll('.togglePassword');
            
            toggleButtons.forEach(button => {
                button.addEventListener('click', function() {
                    const targetId = this.getAttribute('data-target');
                    const input = document.getElementById(targetId);
                    const eyeIcon = this.querySelector('.eyeIcon');
                    const eyeSlashIcon = this.querySelector('.eyeSlashIcon');
                    
                    if (input) {
                        const isPassword = input.getAttribute('type') === 'password';
                        input.setAttribute('type', isPassword ? 'text' : 'password');
                        
                        // Toggle icons
                        eyeIcon.classList.toggle('hidden');
                        eyeSlashIcon.classList.toggle('hidden');
                        
                        // Toggle button color
                        this.classList.toggle('text-cyan-600');
                    }
                });
            });

            // ===== LOADING STATE ON FORM SUBMIT =====
            const form = document.getElementById('registerForm');
            const button = document.getElementById('registerButton');
            const buttonText = document.getElementById('buttonText');
            const buttonLoading = document.getElementById('buttonLoading');

            if (form && button) {
                form.addEventListener('submit', function(e) {
                    // Show loading state
                    buttonText.classList.add('hidden');
                    buttonLoading.classList.remove('hidden');
                    
                    // Disable button to prevent double submit
                    button.disabled = true;
                    button.style.opacity = '0.8';
                    button.style.cursor = 'not-allowed';
                    
                    // Form submit normally - No e.preventDefault()
                });
            }
        });
    </script>

    {{-- Custom Animations --}}
    <style>
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-8px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes spin {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }
        
        .animate-fadeInUp {
            opacity: 0;
            animation: fadeInUp 0.6s ease-out forwards;
        }
        
        .animate-slideDown {
            animation: slideDown 0.3s ease-out forwards;
        }

        .animate-spin {
            animation: spin 1s linear infinite;
        }

        /* Smooth transitions */
        #password, #password_confirmation, #name, #email, #role {
            transition: all 0.3s ease;
        }

        #registerButton {
            transition: all 0.3s ease;
        }

        /* Custom select styling */
        select {
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
        }
    </style>
</x-guest-layout>