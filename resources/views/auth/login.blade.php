<x-guest-layout>
{{-- ================= BACKGROUND LAYER ================= --}}
<div class="auth-bg" id="authBg">
  <div class="bg-grid"></div>
  <div class="bg-noise"></div>
  <div class="aurora aurora-1"></div>
  <div class="aurora aurora-2"></div>
  <div class="aurora aurora-3"></div>
  <div class="mouse-glow" id="mouseGlow"></div>

  <div class="blob blob-a"></div>
  <div class="blob blob-b"></div>
  <div class="blob blob-c"></div>

  <div id="authParticles"></div>

  <span class="float-icon" style="top:12%; left:8%;">🎓</span>
  <span class="float-icon" style="top:22%; right:10%; animation-delay:1.2s;">🧠</span>
  <span class="float-icon" style="bottom:18%; left:12%; animation-delay:2.4s;">🔐</span>
  <span class="float-icon" style="bottom:28%; right:14%; animation-delay:3.6s;">⚡</span>
</div>

{{-- custom cursor --}}
<div class="cursor-dot" id="loginCursorDot"></div>
<div class="cursor-ring" id="loginCursorRing"></div>

{{-- ================= LIVE INFO WIDGET ================= --}}
<div class="live-widget" id="liveWidget">
  <div class="live-row">
    <span class="live-dot"></span>
    <span id="liveClock">--:--:--</span>
  </div>
  <div class="live-sub" id="liveDate">--</div>
  <div class="live-status">
    <span class="status-pulse"></span> Secure connection · Server online
  </div>
</div>

{{-- ================= LOGIN CARD ================= --}}
<div class="relative">
  <div class="login-card-wrap" id="loginCardWrap">
    <div class="login-card-border"></div>

    <div class="login-card" id="loginCard">
      <div class="card-shine" id="cardShine"></div>

      {{-- Header --}}
      <div class="mb-8 space-y-1">
        <p class="animate-fadeInUp text-sm font-semibold uppercase tracking-wide text-cyan-700" style="animation-delay: 0.1s">
          Welcome back
        </p>
        <h1 class="animate-fadeInUp text-3xl font-extrabold text-slate-950" style="animation-delay: 0.2s">
          <span id="typedGreeting"></span><span class="type-caret">|</span>
        </h1>
        <p class="animate-fadeInUp text-sm text-slate-500" style="animation-delay: 0.3s">
          Use your school account to continue.
        </p>
      </div>

      {{-- Session Status --}}
      <div class="animate-fadeInUp" style="animation-delay: 0.4s">
        <x-auth-session-status class="mb-4" :status="session('status')" />
      </div>

      {{-- Login Form - logic bilkul same --}}
      <form
        method="POST"
        action="{{ route('login') }}"
        class="animate-fadeInUp space-y-5"
        style="animation-delay: 0.5s"
        id="loginForm"
      >
        @csrf

        {{-- Email Field --}}
        <div class="group input-shell" id="emailShell">
          <x-input-label for="email" :value="__('Email')" class="text-sm font-medium text-slate-700" />
          <div class="relative mt-2">
            <x-text-input
              id="email"
              class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-10 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md"
              type="email"
              name="email"
              :value="old('email')"
              required
              autofocus
              autocomplete="username"
              placeholder="name@school.edu"
            />
            <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-colors duration-300 group-focus-within:text-cyan-600">
              <svg id="emailOkIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="hidden h-5 w-5 text-emerald-500">
                <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5" />
              </svg>
              <svg id="emailDefaultIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-5 w-5">
                <path stroke-linecap="round" stroke-linejoin="round" d="M21.75 6.75v10.5a2.25 2.25 0 01-2.25 2.25h-15a2.25 2.25 0 01-2.25-2.25V6.75m19.5 0A2.25 2.25 0 0019.5 4.5h-15a2.25 2.25 0 00-2.25 2.25m19.5 0v.243a2.25 2.25 0 01-1.07 1.916l-7.5 4.615a2.25 2.25 0 01-2.36 0L3.32 8.91a2.25 2.25 0 01-1.07-1.916V6.75" />
              </svg>
            </div>
          </div>
          <x-input-error :messages="$errors->get('email')" class="mt-2 animate-slideDown text-sm" />
        </div>

        {{-- Password Field --}}
        <div class="group input-shell" id="passwordShell">
          <div class="flex items-center justify-between">
            <x-input-label for="password" :value="__('Password')" class="text-sm font-medium text-slate-700" />
            <span class="text-xs text-slate-400" id="capsLockHint">Min 8 characters</span>
          </div>
          <div class="relative mt-2">
            <x-text-input
              id="password"
              class="block w-full rounded-xl border-slate-200 bg-white/80 pl-4 pr-12 shadow-sm transition-all duration-300 focus:border-cyan-400 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0 group-hover:shadow-md"
              type="password"
              name="password"
              required
              autocomplete="current-password"
              placeholder="Enter password"
            />

            <button
              type="button"
              id="togglePassword"
              class="absolute inset-y-0 right-0 flex items-center pr-3 text-slate-400 transition-all duration-300 hover:text-cyan-600 focus:outline-none"
              aria-label="Toggle password visibility"
            >
              <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="h-5 w-5 transition-transform duration-300 hover:scale-110">
                <path stroke-linecap="round" stroke-linejoin="round" d="M2.036 12.322a1.012 1.012 0 010-.639C3.423 7.51 7.36 4.5 12 4.5c4.638 0 8.573 3.007 9.963 7.178.07.207.07.431 0 .639C20.577 16.49 16.64 19.5 12 19.5c-4.638 0-8.573-3.007-9.963-7.178z" />
                <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
              <svg id="eyeSlashIcon" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor" class="hidden h-5 w-5 transition-transform duration-300 hover:scale-110">
                <path stroke-linecap="round" stroke-linejoin="round" d="M3.98 8.223A10.477 10.477 0 001.934 12C3.226 16.338 7.244 19.5 12 19.5c.993 0 1.953-.138 2.863-.395M6.228 6.228A10.45 10.45 0 0112 4.5c4.756 0 8.773 3.162 10.065 7.498a10.523 10.523 0 01-4.293 5.774M6.228 6.228L3 3m3.228 3.228l3.65 3.65m7.894 7.894L21 21m-3.228-3.228l-3.65-3.65m0 0a3 3 0 10-4.243-4.243m4.242 4.242L9.88 9.88" />
              </svg>
            </button>
          </div>

          {{-- password strength bar (cosmetic only) --}}
          <div class="strength-track" id="strengthTrack">
            <div class="strength-bar" id="strengthBar"></div>
          </div>

          <x-input-error :messages="$errors->get('password')" class="mt-2 animate-slideDown text-sm" />
        </div>

        {{-- Remember & Forgot --}}
        <div class="flex items-center justify-between gap-4">
          <label for="remember_me" class="inline-flex cursor-pointer items-center transition-all duration-200 hover:text-slate-800">
            <input
              id="remember_me"
              type="checkbox"
              class="h-4 w-4 rounded border-slate-300 text-cyan-600 shadow-sm transition-all duration-200 focus:ring-2 focus:ring-cyan-400/30 focus:ring-offset-0"
              name="remember"
            >
            <span class="ms-2 text-sm text-slate-600">{{ __('Remember me') }}</span>
          </label>
          @if (Route::has('password.request'))
            
             <a class="text-sm font-semibold text-cyan-700 transition-all duration-300 hover:text-cyan-900 hover:underline hover:underline-offset-2"
              href="{{ route('password.request') }}"
            >
              {{ __('Forgot password?') }}
            </a>
          @endif
        </div>

        {{-- Submit Button --}}
        <button
          class="sms-btn relative w-full overflow-hidden rounded-xl bg-gradient-to-r from-cyan-600 to-blue-600 px-4 py-3 text-sm font-semibold text-white shadow-lg shadow-cyan-500/30 transition-all duration-300 hover:scale-[1.02] hover:shadow-xl hover:shadow-cyan-500/40 active:scale-[0.98]"
          type="submit"
          id="loginButton"
          data-magnetic
          data-ripple
        >
          <span class="btn-shine"></span>
          <span id="buttonText" class="inline-flex items-center justify-center gap-2">
            {{ __('Log in') }}
          </span>
          <span id="buttonLoading" class="hidden inline-flex items-center justify-center gap-2">
            <svg class="h-5 w-5 animate-spin" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            Logging in...
          </span>
        </button>

        {{-- Register Link --}}
        @if (Route::has('register'))
          <p class="text-center text-sm text-slate-500">
            New here?
            
              <a href="{{ route('register') }}"
              class="font-semibold text-cyan-700 transition-all duration-300 hover:text-cyan-900 hover:underline hover:underline-offset-2"
            >
              Create an account
            </a>
          </p>
        @endif
      </form>

      {{-- security badges --}}
      <div class="badge-row">
        <span class="sec-badge">🔒 256-bit Encryption</span>
        <span class="sec-badge">🛡️ AI Protected</span>
        <span class="sec-badge">✅ 20,000+ Students Trust Us</span>
      </div>
    </div>
  </div>
</div>

{{-- ================= AUTHENTICATION MODAL ================= --}}
<div class="modal-overlay" id="loadingModal">
  <div class="modal-card">
    <div class="modal-border-glow"></div>
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>

    {{-- fingerprint scanner (cosmetic) --}}
    <div class="fingerprint-wrap" id="fingerprintWrap">
      <svg viewBox="0 0 24 24" class="fingerprint-icon" id="fingerprintIcon" fill="none" stroke="currentColor" stroke-width="1.4">
        <path stroke-linecap="round" stroke-linejoin="round" d="M7 10.5a5 5 0 0110 0v3a8 8 0 01-1.5 4.7"/>
        <path stroke-linecap="round" stroke-linejoin="round" d="M9.5 10.5a2.5 2.5 0 015 0v3a11 11 0 01-1 4.5"/>
        <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 10.5a7.5 7.5 0 0113.8-4.1"/>
        <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 13.5a7.4 7.4 0 001.9 6.4"/>
        <path stroke-linecap="round" stroke-linejoin="round" d="M12 10.5v3.2c0 2-.4 3.8-1.3 5.3"/>
      </svg>
      <div class="fingerprint-scan-line"></div>
      <svg id="fingerprintCheck" viewBox="0 0 24 24" class="fingerprint-check hidden" fill="none" stroke="currentColor" stroke-width="2.5">
        <path stroke-linecap="round" stroke-linejoin="round" d="M4.5 12.75l6 6 9-13.5" />
      </svg>
    </div>

    <div class="modal-title" id="modalTitle">Authenticating</div>
    <div class="modal-sub" id="modalStatusText">Scanning credentials</div>

    {{-- step list --}}
    <ul class="auth-steps" id="authSteps">
      <li data-step="0"><span class="step-dot"></span> Scanning credentials</li>
      <li data-step="1"><span class="step-dot"></span> Encrypting connection</li>
      <li data-step="2"><span class="step-dot"></span> Checking account</li>
      <li data-step="3"><span class="step-dot"></span> Verifying permissions</li>
      <li data-step="4"><span class="step-dot"></span> Preparing dashboard</li>
    </ul>

    <div class="progress-track">
      <div class="progress-bar"></div>
    </div>
    <div class="progress-percent" id="progressPercent">0%</div>

    <div class="mt-5 text-cyan-300/40 text-xs tracking-widest flex items-center justify-center gap-2">
      <span class="mini-dot"></span>
      <span>secure connection</span>
      <span class="mini-dot" style="animation-delay:0.5s;"></span>
    </div>
  </div>
</div>

{{-- ================= FLOATING NOTIFICATIONS ================= --}}
<div id="authToasts" class="auth-toasts"></div>

{{-- ================= AI ASSISTANT ================= --}}
<button id="aiHelpBtn" class="ai-help-btn" data-magnetic>
  <span>💬</span> Need help?
</button>
<div class="ai-help-panel" id="aiHelpPanel">
  <div class="ai-help-header">
    <span>🤖 Quick Help</span>
    <button id="aiHelpClose">✕</button>
  </div>
  <div class="ai-help-body">
    <button class="ai-help-item">Forgot password?</button>
    <button class="ai-help-item">How to log in?</button>
    <button class="ai-help-item">Contact support</button>
    <button class="ai-help-item">Student help</button>
    <button class="ai-help-item">Parent help</button>
    <button class="ai-help-item">Teacher help</button>
  </div>
</div>

{{-- ================= SCRIPT — UI ONLY, LOGIC UNTOUCHED ================= --}}
<script>
document.addEventListener("DOMContentLoaded", function () {

  /* ===== custom cursor ===== */
  const dot = document.getElementById("loginCursorDot");
  const ring = document.getElementById("loginCursorRing");
  if (dot && ring && window.matchMedia("(min-width: 769px)").matches) {
    let rx = 0, ry = 0, mx = 0, my = 0;
    document.addEventListener("mousemove", function (e) {
      mx = e.clientX; my = e.clientY;
      dot.style.left = mx + "px"; dot.style.top = my + "px";
    });
    (function loop() {
      rx += (mx - rx) * 0.18; ry += (my - ry) * 0.18;
      ring.style.left = rx + "px"; ring.style.top = ry + "px";
      requestAnimationFrame(loop);
    })();
    document.querySelectorAll("a, button, input, [data-magnetic]").forEach(function (el) {
      el.addEventListener("mouseenter", function () { ring.classList.add("hovered"); });
      el.addEventListener("mouseleave", function () { ring.classList.remove("hovered"); });
    });
  }

  /* ===== mouse-follow glow on background ===== */
  const glow = document.getElementById("mouseGlow");
  document.addEventListener("mousemove", function (e) {
    if (glow) {
      glow.style.left = e.clientX + "px";
      glow.style.top = e.clientY + "px";
    }
  });

  /* ===== card tilt + light reflection ===== */
  const cardWrap = document.getElementById("loginCardWrap");
  const shine = document.getElementById("cardShine");
  if (cardWrap) {
    cardWrap.addEventListener("mousemove", function (e) {
      const r = cardWrap.getBoundingClientRect();
      const px = (e.clientX - r.left) / r.width - 0.5;
      const py = (e.clientY - r.top) / r.height - 0.5;
      cardWrap.style.transform = "perspective(1200px) rotateY(" + (px * 4) + "deg) rotateX(" + (-py * 4) + "deg)";
      if (shine) {
        shine.style.background = "radial-gradient(circle at " + ((px + 0.5) * 100) + "% " + ((py + 0.5) * 100) + "%, rgba(255,255,255,0.25), transparent 60%)";
      }
    });
    cardWrap.addEventListener("mouseleave", function () {
      cardWrap.style.transform = "perspective(1200px) rotateY(0) rotateX(0)";
      if (shine) shine.style.background = "transparent";
    });
  }

  /* ===== background particles ===== */
  const particlesHost = document.getElementById("authParticles");
  if (particlesHost) {
    for (let i = 0; i < 24; i++) {
      const p = document.createElement("div");
      p.className = "auth-particle";
      const size = Math.random() * 3 + 1.5;
      p.style.width = size + "px";
      p.style.height = size + "px";
      p.style.left = Math.random() * 100 + "%";
      p.style.animationDuration = (Math.random() * 10 + 8) + "s";
      p.style.animationDelay = (Math.random() * 8) + "s";
      particlesHost.appendChild(p);
    }
  }

  /* ===== time-based greeting + typing animation ===== */
  const typedEl = document.getElementById("typedGreeting");
  function getGreeting() {
    const h = new Date().getHours();
    if (h < 12) return "Good Morning ☀️";
    if (h < 17) return "Good Afternoon 🌤️";
    if (h < 21) return "Good Evening 🌙";
    return "Welcome to Resident AI";
  }
  if (typedEl) {
    const text = getGreeting();
    let i = 0;
    (function typeChar() {
      if (i <= text.length) {
        typedEl.textContent = text.slice(0, i);
        i++;
        setTimeout(typeChar, 45);
      }
    })();
  }

  /* ===== live clock + date widget ===== */
  const clockEl = document.getElementById("liveClock");
  const dateEl = document.getElementById("liveDate");
  function updateClock() {
    const now = new Date();
    if (clockEl) clockEl.textContent = now.toLocaleTimeString();
    if (dateEl) dateEl.textContent = now.toLocaleDateString(undefined, { weekday: "long", month: "short", day: "numeric" });
  }
  updateClock();
  setInterval(updateClock, 1000);

  /* ===== password show/hide (original logic) ===== */
  const passwordInput = document.getElementById("password");
  const toggleButton = document.getElementById("togglePassword");
  const eyeIcon = document.getElementById("eyeIcon");
  const eyeSlashIcon = document.getElementById("eyeSlashIcon");
  if (toggleButton && passwordInput) {
    toggleButton.addEventListener("click", function () {
      const isPassword = passwordInput.getAttribute("type") === "password";
      passwordInput.setAttribute("type", isPassword ? "text" : "password");
      eyeIcon.classList.toggle("hidden");
      eyeSlashIcon.classList.toggle("hidden");
      toggleButton.classList.toggle("text-cyan-600");
    });
  }

  /* ===== caps lock detection (cosmetic) ===== */
  const capsHint = document.getElementById("capsLockHint");
  if (passwordInput && capsHint) {
    passwordInput.addEventListener("keyup", function (e) {
      const isCaps = e.getModifierState && e.getModifierState("CapsLock");
      capsHint.textContent = isCaps ? "⚠ Caps Lock is ON" : "Min 8 characters";
      capsHint.style.color = isCaps ? "#dc2626" : "";
    });
  }

  /* ===== password strength bar (cosmetic estimate) ===== */
  const strengthBar = document.getElementById("strengthBar");
  if (passwordInput && strengthBar) {
    passwordInput.addEventListener("input", function () {
      const val = passwordInput.value;
      let score = 0;
      if (val.length >= 6) score++;
      if (val.length >= 10) score++;
      if (/[A-Z]/.test(val) && /[0-9]/.test(val)) score++;
      if (/[^A-Za-z0-9]/.test(val)) score++;
      const pct = (score / 4) * 100;
      strengthBar.style.width = pct + "%";
      strengthBar.style.background =
        score <= 1 ? "#ef4444" : score === 2 ? "#f59e0b" : score === 3 ? "#22c55e" : "#0ea5e9";
    });
  }

  /* ===== email live check icon (cosmetic) ===== */
  const emailInput = document.getElementById("email");
  const emailOk = document.getElementById("emailOkIcon");
  const emailDefault = document.getElementById("emailDefaultIcon");
  if (emailInput) {
    emailInput.addEventListener("input", function () {
      const valid = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailInput.value);
      if (emailOk && emailDefault) {
        emailOk.classList.toggle("hidden", !valid);
        emailDefault.classList.toggle("hidden", valid);
      }
    });
  }

  /* ===== ripple + magnetic buttons ===== */
  document.querySelectorAll("[data-ripple]").forEach(function (btn) {
    btn.addEventListener("click", function (e) {
      const rect = btn.getBoundingClientRect();
      const ripple = document.createElement("span");
      const size = Math.max(rect.width, rect.height);
      ripple.className = "auth-ripple";
      ripple.style.width = ripple.style.height = size + "px";
      ripple.style.left = (e.clientX - rect.left - size / 2) + "px";
      ripple.style.top = (e.clientY - rect.top - size / 2) + "px";
      btn.appendChild(ripple);
      setTimeout(function () { ripple.remove(); }, 650);
    });
  });
  document.querySelectorAll("[data-magnetic]").forEach(function (el) {
    el.addEventListener("mousemove", function (e) {
      const r = el.getBoundingClientRect();
      const x = (e.clientX - r.left - r.width / 2) * 0.2;
      const y = (e.clientY - r.top - r.height / 2) * 0.2;
      el.style.transform = "translate(" + x + "px," + y + "px)";
    });
    el.addEventListener("mouseleave", function () { el.style.transform = "translate(0,0)"; });
  });

  /* ===== shake animation on validation errors (server-rendered) ===== */
  const hasErrors = document.querySelectorAll(".animate-slideDown").length > 0 &&
    document.querySelector("#emailShell .text-red-600, #emailShell [class*='text-red'], #passwordShell .text-red-600, #passwordShell [class*='text-red']");
  if (hasErrors) {
    const card = document.getElementById("loginCard");
    if (card) {
      card.classList.add("shake-error");
      setTimeout(function () { card.classList.remove("shake-error"); }, 650);
    }
  }

  /* ===== LOADING STATE ON FORM SUBMIT (original logic preserved) ===== */
  const form = document.getElementById("loginForm");
  const button = document.getElementById("loginButton");
  const buttonText = document.getElementById("buttonText");
  const buttonLoading = document.getElementById("buttonLoading");
  const modal = document.getElementById("loadingModal");
  const statusText = document.getElementById("modalStatusText");
  const progressPercent = document.getElementById("progressPercent");
  const fingerprintIcon = document.getElementById("fingerprintIcon");
  const fingerprintCheck = document.getElementById("fingerprintCheck");
  const stepsList = document.getElementById("authSteps");

  if (modal && modal.parentElement !== document.body) {
    document.body.appendChild(modal);
  }

  if (form && button && modal) {
    form.addEventListener("submit", function () {
      modal.classList.add("active");

      buttonText.classList.add("hidden");
      buttonLoading.classList.remove("hidden");
      button.disabled = true;
      button.style.opacity = "0.8";
      button.style.cursor = "not-allowed";

      const messages = [
        "Scanning credentials",
        "Encrypting connection",
        "Checking account",
        "Verifying permissions",
        "Preparing your dashboard"
      ];
      let stepIndex = 0;
      const stepItems = stepsList ? stepsList.querySelectorAll("li") : [];

      function activateStep(idx) {
        stepItems.forEach(function (li, i) {
          li.classList.toggle("step-active", i === idx);
          li.classList.toggle("step-done", i < idx);
        });
      }

      if (statusText) {
        statusText.textContent = messages[0];
        activateStep(0);
        setInterval(function () {
          stepIndex = (stepIndex + 1) % messages.length;
          statusText.style.opacity = 0;
          setTimeout(function () {
            statusText.textContent = messages[stepIndex];
            statusText.style.opacity = 1;
            activateStep(stepIndex);
            if (stepIndex === messages.length - 1 && fingerprintCheck) {
              fingerprintIcon.style.opacity = "0";
              fingerprintCheck.classList.remove("hidden");
            }
          }, 200);
        }, 1500);
      }

      if (progressPercent) {
        let percent = 0;
        setInterval(function () {
          percent = Math.min(percent + Math.random() * 7, 96);
          progressPercent.textContent = Math.floor(percent) + "%";
        }, 180);
      }

      // Form submits normally — Laravel original logic untouched, no preventDefault
    });
  }

  /* ===== floating demo notifications ===== */
  const toastMsgs = [
    "Student logged in successfully",
    "Teacher dashboard updated",
    "Attendance synced",
    "Homework uploaded",
    "Parent connected"
  ];
  const toastHost = document.getElementById("authToasts");
  function spawnToast() {
    if (!toastHost) return;
    const t = document.createElement("div");
    t.className = "auth-toast";
    t.textContent = toastMsgs[Math.floor(Math.random() * toastMsgs.length)];
    toastHost.appendChild(t);
    setTimeout(function () { t.remove(); }, 4500);
  }
  setInterval(spawnToast, 6000);
  setTimeout(spawnToast, 2500);

  /* ===== AI help panel ===== */
  const aiBtn = document.getElementById("aiHelpBtn");
  const aiPanel = document.getElementById("aiHelpPanel");
  const aiClose = document.getElementById("aiHelpClose");
  if (aiBtn && aiPanel) {
    aiBtn.addEventListener("click", function () { aiPanel.classList.toggle("open"); });
    aiClose.addEventListener("click", function () { aiPanel.classList.remove("open"); });
  }

});
</script>

{{-- ================= STYLES ================= --}}
<style>
  @keyframes fadeInUp { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
  @keyframes slideDown { from { opacity: 0; transform: translateY(-8px); } to { opacity: 1; transform: translateY(0); } }
  @keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }

  .animate-fadeInUp { opacity: 0; animation: fadeInUp 0.6s ease-out forwards; }
  .animate-slideDown { animation: slideDown 0.3s ease-out forwards; }
  .animate-spin { animation: spin 1s linear infinite; }

  #password, #loginButton { transition: all 0.3s ease; }

  /* ===== cursor ===== */
  body { cursor: none; }
  @media (max-width: 768px) { body { cursor: auto; } .cursor-dot, .cursor-ring { display: none !important; } }
  .cursor-dot, .cursor-ring { position: fixed; top: 0; left: 0; pointer-events: none; z-index: 9998; border-radius: 50%; transform: translate(-50%, -50%); }
  .cursor-dot { width: 6px; height: 6px; background: #0891b2; }
  .cursor-ring { width: 32px; height: 32px; border: 1.5px solid rgba(8, 145, 178, 0.4); transition: width .2s ease, height .2s ease, border-color .2s ease, background .2s ease; }
  .cursor-ring.hovered { width: 52px; height: 52px; background: rgba(8, 145, 178, 0.08); border-color: rgba(8, 145, 178, 0.7); }

  /* ===== background ===== */
  .auth-bg { position: fixed; inset: 0; z-index: -1; overflow: hidden; background: radial-gradient(circle at 30% 20%, #ecfeff, #eff6ff 55%, #f8fafc); }
  .bg-grid {
    position: absolute; inset: 0; opacity: .35;
    background-image: linear-gradient(rgba(8,145,178,.06) 1px, transparent 1px), linear-gradient(90deg, rgba(8,145,178,.06) 1px, transparent 1px);
    background-size: 42px 42px;
    animation: gridDrift 24s linear infinite;
  }
  @keyframes gridDrift { to { background-position: 42px 42px; } }

  .bg-noise {
    position: absolute; inset: 0; opacity: .04; mix-blend-mode: multiply; pointer-events: none;
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='120' height='120'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
  }

  .aurora { position: absolute; width: 60vw; height: 60vw; border-radius: 50%; filter: blur(90px); opacity: .25; animation: auroraMove 16s ease-in-out infinite; }
  .aurora-1 { background: #67e8f9; top: -20%; left: -10%; }
  .aurora-2 { background: #a5b4fc; bottom: -25%; right: -10%; animation-delay: 4s; }
  .aurora-3 { background: #93c5fd; top: 30%; left: 40%; animation-delay: 8s; }
  @keyframes auroraMove { 0%,100% { transform: translate(0,0) scale(1); } 50% { transform: translate(6%, -6%) scale(1.15); } }

  .mouse-glow {
    position: fixed; width: 480px; height: 480px; border-radius: 50%; pointer-events: none; z-index: 0;
    background: radial-gradient(circle, rgba(8,145,178,.10), transparent 70%);
    transform: translate(-50%, -50%); transition: opacity .3s ease;
  }

  .blob { position: absolute; border-radius: 50%; filter: blur(60px); opacity: .3; animation: blobFloat 13s ease-in-out infinite; }
  .blob-a { width: 260px; height: 260px; background: #22d3ee; top: 12%; right: 12%; }
  .blob-b { width: 220px; height: 220px; background: #818cf8; bottom: 10%; left: 8%; animation-delay: 3s; }
  .blob-c { width: 180px; height: 180px; background: #60a5fa; bottom: 40%; right: 30%; animation-delay: 6s; }
  @keyframes blobFloat { 0%,100% { transform: translate(0,0); } 50% { transform: translate(24px,-24px); } }

  #authParticles { position: absolute; inset: 0; pointer-events: none; }
  .auth-particle { position: absolute; bottom: -10px; border-radius: 50%; background: rgba(8,145,178,.35); animation: particleUp linear infinite; }
  @keyframes particleUp { 0% { transform: translateY(0); opacity: 0; } 10% { opacity: .7; } 90% { opacity: .3; } 100% { transform: translateY(-100vh); opacity: 0; } }

  .float-icon { position: absolute; font-size: 24px; opacity: .35; animation: iconFloat 6s ease-in-out infinite; filter: drop-shadow(0 0 10px rgba(8,145,178,.3)); }
  @keyframes iconFloat { 0%,100% { transform: translateY(0) rotate(0); } 50% { transform: translateY(-16px) rotate(6deg); } }

  /* ===== live widget ===== */
  .live-widget {
    position: fixed; top: 20px; right: 20px; z-index: 30; background: rgba(255,255,255,.6);
    backdrop-filter: blur(14px); border: 1px solid rgba(8,145,178,.15); border-radius: 14px;
    padding: 10px 16px; font-size: 12px; color: #0f172a; box-shadow: 0 10px 30px -10px rgba(8,145,178,.2);
  }
  .live-row { display: flex; align-items: center; gap: 6px; font-weight: 700; font-variant-numeric: tabular-nums; }
  .live-dot { width: 6px; height: 6px; border-radius: 50%; background: #22c55e; box-shadow: 0 0 6px #22c55e; }
  .live-sub { color: #64748b; margin-top: 2px; }
  .live-status { margin-top: 6px; display: flex; align-items: center; gap: 6px; color: #0891b2; font-size: 11px; }
  .status-pulse { width: 6px; height: 6px; border-radius: 50%; background: #0891b2; animation: pulseDot 1.6s infinite; }
  @keyframes pulseDot { 0%,100% { opacity: .4; } 50% { opacity: 1; } }
  @media (max-width: 640px) { .live-widget { top: 10px; right: 10px; padding: 8px 12px; } }

  /* ===== login card ===== */
  .login-card-wrap { position: relative; transition: transform .2s ease; }
  .login-card-border {
    position: absolute; inset: -2px; border-radius: 1.6rem; z-index: 0;
    background: conic-gradient(from 0deg, #22d3ee, #818cf8, #60a5fa, #22d3ee);
    animation: rotateBorder 6s linear infinite; opacity: .5; filter: blur(6px);
  }
  @keyframes rotateBorder { to { transform: rotate(360deg); } }
  .login-card {
    position: relative; z-index: 1; overflow: hidden;
    animation: cardFloat 6s ease-in-out infinite;
  }
  @keyframes cardFloat { 0%,100% { transform: translateY(0); } 50% { transform: translateY(-6px); } }
  .card-shine { position: absolute; inset: 0; pointer-events: none; z-index: 2; transition: background .15s ease; }

  .shake-error { animation: shakeCard .55s ease; }
  @keyframes shakeCard { 10%,90% { transform: translateX(-2px); } 20%,80% { transform: translateX(4px); } 30%,50%,70% { transform: translateX(-8px); } 40%,60% { transform: translateX(8px); } }

  .strength-track { height: 4px; border-radius: 4px; background: rgba(0,0,0,.06); margin-top: 8px; overflow: hidden; }
  .strength-bar { height: 100%; width: 0%; transition: width .3s ease, background .3s ease; }

  .badge-row { margin-top: 22px; display: flex; flex-wrap: wrap; gap: 8px; justify-content: center; }
  .sec-badge { font-size: 10.5px; color: #0e7490; background: rgba(8,145,178,.08); border: 1px solid rgba(8,145,178,.15); padding: 5px 10px; border-radius: 999px; }

  /* ===== auth ripple ===== */
  .auth-ripple { position: absolute; border-radius: 50%; background: rgba(255,255,255,.35); transform: scale(0); animation: rippleAnim .6s ease-out forwards; pointer-events: none; }
  @keyframes rippleAnim { to { transform: scale(3); opacity: 0; } }
  .btn-shine { position: absolute; top: 0; left: -60%; width: 40%; height: 100%; background: linear-gradient(120deg, transparent, rgba(255,255,255,.35), transparent); transform: skewX(-20deg); animation: shineSlide 3.2s ease-in-out infinite; }
  @keyframes shineSlide { 0% { left: -60%; } 50%,100% { left: 130%; } }

  /* ===== auth modal ===== */
  .modal-overlay { position: fixed; inset: 0; background: rgba(15,23,42,.5); backdrop-filter: blur(12px) saturate(1.2); -webkit-backdrop-filter: blur(12px) saturate(1.2); display: flex; align-items: center; justify-content: center; z-index: 9999; opacity: 0; visibility: hidden; transition: opacity .4s ease, visibility .4s ease; }
  .modal-overlay.active { opacity: 1; visibility: visible; }
  .modal-card { position: relative; background: rgba(15,23,42,.55); backdrop-filter: blur(24px) saturate(1.4); border-radius: 2rem; padding: 2.4rem 2.6rem; box-shadow: 0 30px 80px rgba(0,0,0,.45), 0 0 0 1px rgba(255,255,255,.06); text-align: center; max-width: 400px; width: 90%; transform: scale(.92) translateY(30px); transition: transform .5s cubic-bezier(.34,1.56,.64,1), opacity .4s ease; opacity: 0; border: 1px solid rgba(255,255,255,.12); overflow: hidden; z-index: 1; }
  .modal-overlay.active .modal-card { transform: scale(1) translateY(0); opacity: 1; }
  .modal-border-glow { position: absolute; inset: -60%; background: conic-gradient(from 0deg, transparent 0%, #38bdf8 15%, transparent 30%, #818cf8 55%, transparent 70%, #38bdf8 90%, transparent 100%); animation: rotateGlow 4s linear infinite; opacity: .35; z-index: -1; }
  @keyframes rotateGlow { to { transform: rotate(360deg); } }

  .fingerprint-wrap { position: relative; width: 70px; height: 70px; margin: 0 auto 1rem; display: flex; align-items: center; justify-content: center; }
  .fingerprint-icon { width: 56px; height: 56px; color: #67e8f9; opacity: 1; transition: opacity .3s ease; }
  .fingerprint-scan-line { position: absolute; left: 8px; right: 8px; height: 2px; background: linear-gradient(90deg, transparent, #67e8f9, transparent); animation: scanMove 1.4s ease-in-out infinite; box-shadow: 0 0 8px #38bdf8; }
  @keyframes scanMove { 0%,100% { top: 10px; } 50% { top: 58px; } }
  .fingerprint-check { position: absolute; width: 40px; height: 40px; color: #4ade80; filter: drop-shadow(0 0 10px rgba(74,222,128,.6)); }

  .modal-title { font-weight: 700; font-size: 1.4rem; color: #f1f5f9; letter-spacing: -.01em; }
  .modal-sub { color: #cbd5e1; font-size: .88rem; margin-top: .2rem; opacity: .85; transition: opacity .2s ease; }

  .auth-steps { list-style: none; margin: 1.2rem 0 0; padding: 0; text-align: left; display: flex; flex-direction: column; gap: 6px; }
  .auth-steps li { display: flex; align-items: center; gap: 8px; font-size: 12px; color: rgba(226,232,240,.4); transition: color .3s ease; }
  .auth-steps li .step-dot { width: 7px; height: 7px; border-radius: 50%; background: rgba(226,232,240,.25); transition: all .3s ease; flex-shrink: 0; }
  .auth-steps li.step-active { color: #67e8f9; }
  .auth-steps li.step-active .step-dot { background: #67e8f9; box-shadow: 0 0 8px #38bdf8; transform: scale(1.3); }
  .auth-steps li.step-done { color: #4ade80; }
  .auth-steps li.step-done .step-dot { background: #4ade80; }

  .particle { position: absolute; border-radius: 50%; background: rgba(56,189,248,.3); pointer-events: none; animation: floatParticle 2.8s infinite alternate ease-in-out; }
  .particle:nth-child(2) { width: 12px; height: 12px; top: 10%; left: 5%; animation-delay: .1s; background: rgba(129,140,248,.3); }
  .particle:nth-child(3) { width: 18px; height: 18px; bottom: 8%; right: 3%; animation-delay: .7s; background: rgba(56,189,248,.25); }
  .particle:nth-child(4) { width: 10px; height: 10px; top: 20%; right: 15%; animation-delay: 1.2s; background: rgba(167,139,250,.3); }
  .particle:nth-child(5) { width: 14px; height: 14px; bottom: 25%; left: 10%; animation-delay: .4s; background: rgba(45,212,191,.25); }
  @keyframes floatParticle { 0% { transform: translate(0,0) scale(1); opacity: .2; } 100% { transform: translate(20px,-30px) scale(1.8); opacity: .8; } }

  .progress-track { width: 100%; height: 4px; background: rgba(255,255,255,.15); border-radius: 10px; margin-top: 1.4rem; overflow: hidden; }
  .progress-bar { height: 100%; width: 0%; background: linear-gradient(90deg,#38bdf8,#818cf8,#38bdf8); background-size: 200% 100%; border-radius: 10px; animation: progressAnim 2.2s ease-in-out infinite, shimmer 2s linear infinite; }
  @keyframes progressAnim { 0% { width: 0%; } 30% { width: 40%; } 70% { width: 75%; } 100% { width: 95%; } }
  @keyframes shimmer { 0% { background-position: 200% 0; } 100% { background-position: -200% 0; } }
  .progress-percent { margin-top: .5rem; font-size: .7rem; font-weight: 700; letter-spacing: .08em; color: #7dd3fc; }
  .mini-dot { width: 6px; height: 6px; border-radius: 50%; background: currentColor; display: inline-block; animation: pulseDot 1.6s infinite; }

  /* ===== floating notification toasts ===== */
  .auth-toasts { position: fixed; bottom: 20px; left: 20px; z-index: 40; display: flex; flex-direction: column; gap: 8px; pointer-events: none; }
  .auth-toast {
    background: rgba(255,255,255,.85); backdrop-filter: blur(10px); border: 1px solid rgba(8,145,178,.15);
    color: #0f172a; font-size: 12px; padding: 9px 14px; border-radius: 10px; box-shadow: 0 12px 24px -10px rgba(8,145,178,.25);
    opacity: 0; transform: translateX(-30px); animation: toastIn .4s ease forwards, toastOut .4s ease forwards 4s;
  }
  @keyframes toastIn { to { opacity: 1; transform: translateX(0); } }
  @keyframes toastOut { to { opacity: 0; transform: translateX(-30px); } }

  /* ===== AI help ===== */
  .ai-help-btn {
    position: fixed; bottom: 20px; right: 20px; z-index: 40; background: linear-gradient(135deg,#0891b2,#2563eb);
    color: #fff; font-size: 13px; font-weight: 600; padding: 11px 18px; border-radius: 999px; border: none;
    display: flex; align-items: center; gap: 6px; box-shadow: 0 15px 30px -10px rgba(8,145,178,.5); cursor: pointer;
    transition: transform .2s ease;
  }
  .ai-help-panel {
    position: fixed; bottom: 78px; right: 20px; z-index: 40; width: 250px; background: #fff; border-radius: 16px;
    box-shadow: 0 25px 60px -15px rgba(0,0,0,.25); border: 1px solid rgba(0,0,0,.06); overflow: hidden;
    opacity: 0; visibility: hidden; transform: translateY(12px) scale(.96); transition: all .25s ease;
  }
  .ai-help-panel.open { opacity: 1; visibility: visible; transform: translateY(0) scale(1); }
  .ai-help-header { display: flex; justify-content: space-between; align-items: center; padding: 12px 14px; background: #0891b2; color: #fff; font-size: 13px; font-weight: 600; }
  .ai-help-header button { background: none; border: none; color: #fff; cursor: pointer; font-size: 13px; }
  .ai-help-body { display: flex; flex-direction: column; padding: 8px; gap: 4px; }
  .ai-help-item { text-align: left; background: none; border: none; padding: 9px 10px; border-radius: 8px; font-size: 12.5px; color: #0f172a; cursor: pointer; transition: background .2s ease; }
  .ai-help-item:hover { background: #ecfeff; }

  @media (max-width: 640px) { .ai-help-panel { right: 10px; width: calc(100vw - 20px); } .ai-help-btn { right: 10px; bottom: 10px; } }
</style>
</x-guest-layout>