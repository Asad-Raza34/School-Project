<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="description" content="Smart dashboards, live attendance, and role-based access — all in one powerful AI-driven school management platform.">
  <title>School Management System</title>

  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">

  <style>
    :root{
      --scrim-top: rgba(11,17,32,.35);
      --scrim-bottom: rgba(11,17,32,1);
      --mx: 50%;
      --my: 50%;
    }
    *{ font-family:'Inter',system-ui,-apple-system,sans-serif; box-sizing:border-box; }
    html{ scroll-behavior:smooth; }
    body{
      background:radial-gradient(circle at 20% 30%,#1e293b,#0b1120);
      overflow-x:hidden;
      cursor:none;
    }
    @media (max-width: 768px){ body{ cursor:auto; } .cursor-dot,.cursor-ring{ display:none!important; } }

    /* ===== noise texture overlay ===== */
    .noise{
      position:fixed; inset:0; z-index:1; pointer-events:none; opacity:.035; mix-blend-mode:overlay;
      background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='120' height='120'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
    }

    /* ===== loading screen ===== */
    #loader{
      position:fixed; inset:0; z-index:9999; background:#0b1120;
      display:flex; align-items:center; justify-content:center; flex-direction:column; gap:16px;
      transition:opacity .6s ease, visibility .6s ease;
    }
    #loader.hide{ opacity:0; visibility:hidden; }
    .loader-ring{
      width:56px; height:56px; border-radius:50%;
      border:3px solid rgba(99,102,241,.15); border-top-color:#6366f1;
      animation:spin 0.9s linear infinite;
    }
    @keyframes spin{ to{ transform:rotate(360deg);} }
    .loader-text{ font-size:13px; letter-spacing:.25em; text-transform:uppercase; color:#94a3b8; }

    /* ===== custom cursor ===== */
    .cursor-dot, .cursor-ring{
      position:fixed; top:0; left:0; pointer-events:none; z-index:9998; border-radius:50%;
      transform:translate(-50%,-50%);
    }
    .cursor-dot{ width:6px; height:6px; background:#818cf8; transition:transform .1s ease; }
    .cursor-ring{
      width:34px; height:34px; border:1.5px solid rgba(129,140,248,.5);
      transition:transform .15s ease, width .2s ease, height .2s ease, border-color .2s ease, background .2s ease;
    }
    .cursor-ring.hovered{ width:56px; height:56px; background:rgba(99,102,241,.1); border-color:rgba(129,140,248,.9); }

    /* ===== glass ===== */
    .glass{
      background:rgba(255,255,255,.04);
      backdrop-filter:blur(16px) saturate(180%);
      -webkit-backdrop-filter:blur(16px) saturate(180%);
      border:1px solid rgba(255,255,255,.06);
      box-shadow:0 20px 40px -12px rgba(0,0,0,.6);
      transition:all .25s ease;
    }
    .glass:hover{
      background:rgba(255,255,255,.08); border-color:rgba(255,255,255,.15);
      transform:translateY(-4px); box-shadow:0 30px 50px -16px rgba(0,0,0,.8);
    }

    /* ===== reveal on scroll ===== */
    .reveal{ opacity:0; transform:translateY(32px); transition:opacity .8s cubic-bezier(.16,1,.3,1), transform .8s cubic-bezier(.16,1,.3,1); }
    .reveal.in-view{ opacity:1; transform:translateY(0); }
    .reveal-d1{ transition-delay:.05s; } .reveal-d2{ transition-delay:.15s; } .reveal-d3{ transition-delay:.25s; } .reveal-d4{ transition-delay:.35s; }

    .hero-in{ opacity:0; animation:fadeUp 1s cubic-bezier(.16,1,.3,1) forwards; }
    .hero-in-d1{ animation-delay:.1s; } .hero-in-d2{ animation-delay:.25s; } .hero-in-d3{ animation-delay:.4s; } .hero-in-d4{ animation-delay:.55s; }
    @keyframes fadeUp{ 0%{opacity:0; transform:translateY(28px);} 100%{opacity:1; transform:translateY(0);} }

    /* ===== buttons: glow + ripple + magnetic ===== */
    .btn-fx{ position:relative; overflow:hidden; transition:transform .2s ease, box-shadow .2s ease; will-change:transform; }
    .btn-fx:hover{ transform:scale(1.03) translateY(-1px); }
    .btn-fx .ripple{
      position:absolute; border-radius:50%; background:rgba(255,255,255,.35);
      transform:scale(0); animation:rippleAnim .6s ease-out forwards; pointer-events:none;
    }
    @keyframes rippleAnim{ to{ transform:scale(3); opacity:0; } }
    .btn-glow:hover{ box-shadow:0 0 28px 8px rgba(59,130,246,.25); }
    .btn-green-glow:hover{ box-shadow:0 0 28px 8px rgba(34,197,94,.25); }

    .badge-pulse{ animation:pulseRing 2.4s infinite; }
    @keyframes pulseRing{ 0%{box-shadow:0 0 0 0 rgba(99,102,241,.2);} 70%{box-shadow:0 0 0 14px rgba(99,102,241,0);} 100%{box-shadow:0 0 0 0 rgba(99,102,241,0);} }

    ::-webkit-scrollbar{ width:6px; } ::-webkit-scrollbar-track{ background:#0f172a; } ::-webkit-scrollbar-thumb{ background:#334155; border-radius:8px; }

    /* ===== navbar ===== */
    #mainNav{ transition:background-color .3s ease, border-color .3s ease, backdrop-filter .3s ease; }
    #mainNav.scrolled{ background:rgba(11,17,32,.7); backdrop-filter:blur(16px) saturate(180%); -webkit-backdrop-filter:blur(16px) saturate(180%); border-bottom:1px solid rgba(255,255,255,.06); }
    #scrollProgress{ position:fixed; top:0; left:0; height:2.5px; width:0%; z-index:60; background:linear-gradient(90deg,#6366f1,#818cf8,#22d3ee); transition:width .1s linear; }
    .nav-link{ position:relative; }
    .nav-link::after{ content:''; position:absolute; left:0; bottom:-2px; height:2px; width:0; background:linear-gradient(90deg,#818cf8,#22d3ee); transition:width .25s ease; }
    .nav-link:hover::after{ width:100%; }

    /* mobile menu */
    #mobileMenu{ max-height:0; overflow:hidden; transition:max-height .35s ease; }
    #mobileMenu.open{ max-height:260px; }

    /* ===== HERO ===== */
    .hero-banner{ position:relative; min-height:100svh; display:flex; align-items:center; justify-content:center; overflow:hidden; }
    .hero-video{ position:absolute; inset:0; width:100%; height:100%; object-fit:cover; z-index:0; filter:saturate(.9) brightness(.6); transform:scale(1.05); }
    .hero-scrim{
      position:absolute; inset:0; z-index:1;
      background:
        radial-gradient(600px circle at var(--mx) var(--my), rgba(99,102,241,.18), transparent 55%),
        linear-gradient(180deg, var(--scrim-top) 0%, rgba(11,17,32,.55) 45%, var(--scrim-bottom) 100%);
      transition:background .1s ease;
    }
    .hero-content{ position:relative; z-index:3; }

    /* floating blobs */
    .blob{ position:absolute; border-radius:50%; filter:blur(70px); opacity:.35; z-index:1; animation:blobFloat 12s ease-in-out infinite; }
    .blob1{ width:340px; height:340px; background:#6366f1; top:8%; left:6%; animation-delay:0s; }
    .blob2{ width:260px; height:260px; background:#22d3ee; bottom:10%; right:8%; animation-delay:2.5s; }
    .blob3{ width:200px; height:200px; background:#a855f7; top:45%; right:20%; animation-delay:5s; }
    @keyframes blobFloat{ 0%,100%{ transform:translate(0,0) scale(1);} 50%{ transform:translate(30px,-30px) scale(1.15);} }

    /* particles */
    #particles{ position:absolute; inset:0; z-index:2; pointer-events:none; }
    .particle{ position:absolute; border-radius:50%; background:rgba(255,255,255,.5); animation:floatUp linear infinite; }
    @keyframes floatUp{ 0%{ transform:translateY(0) translateX(0); opacity:0; } 10%{opacity:.8;} 90%{opacity:.4;} 100%{ transform:translateY(-100vh) translateX(20px); opacity:0; } }

    /* floating AI icons */
    .float-icon{ position:absolute; z-index:2; font-size:26px; opacity:.5; animation:iconFloat 6s ease-in-out infinite; filter:drop-shadow(0 0 12px rgba(99,102,241,.5)); }
    @keyframes iconFloat{ 0%,100%{ transform:translateY(0) rotate(0deg);} 50%{ transform:translateY(-18px) rotate(8deg);} }

    /* mute toggle */
    .mute-toggle{
      position:absolute; bottom:28px; right:28px; z-index:4; width:46px; height:46px; border-radius:50%;
      display:flex; align-items:center; justify-content:center; background:rgba(255,255,255,.08);
      backdrop-filter:blur(10px); border:1px solid rgba(255,255,255,.12); color:#e2e8f0; cursor:pointer; transition:all .2s ease;
    }
    .mute-toggle:hover{ background:rgba(255,255,255,.15); transform:scale(1.08); }

    .scroll-cue{
      position:absolute; bottom:28px; left:50%; transform:translateX(-50%); z-index:4;
      display:flex; flex-direction:column; align-items:center; gap:6px; color:rgba(226,232,240,.6);
      font-size:11px; letter-spacing:.15em; text-transform:uppercase; animation:bounce 2.4s infinite;
    }
    @keyframes bounce{ 0%,100%{ transform:translate(-50%,0); opacity:.5;} 50%{ transform:translate(-50%,8px); opacity:1;} }

    /* ===== animated counters ===== */
    .counter{ font-variant-numeric:tabular-nums; }

    /* ===== dashboard preview mockup ===== */
    .device-frame{
      position:relative; border-radius:20px; padding:14px; background:linear-gradient(160deg,#1e293b,#0f172a);
      border:1px solid rgba(255,255,255,.08); box-shadow:0 40px 80px -20px rgba(0,0,0,.7);
    }
    .device-topbar{ display:flex; gap:6px; padding:0 4px 10px; }
    .device-dot{ width:9px; height:9px; border-radius:50%; }
    .device-screen{ position:relative; border-radius:12px; overflow:hidden; background:#0b1120; aspect-ratio:16/10; }
    .screen-slide{
      position:absolute; inset:0; padding:22px; opacity:0; transform:translateX(24px) scale(.98);
      transition:opacity .5s ease, transform .5s ease; display:flex; flex-direction:column; gap:12px;
    }
    .screen-slide.active{ opacity:1; transform:translateX(0) scale(1); }
    .screen-bar{ height:10px; border-radius:6px; background:linear-gradient(90deg,#334155,#1e293b); }
    .screen-card{ height:56px; border-radius:10px; background:rgba(255,255,255,.05); border:1px solid rgba(255,255,255,.06); }

    /* ===== feature card tilt ===== */
    .tilt-card{ transition:transform .15s ease, box-shadow .15s ease; transform-style:preserve-3d; will-change:transform; position:relative; overflow:hidden; }
    .tilt-card::before{
      content:''; position:absolute; inset:-1px; border-radius:inherit; padding:1px;
      background:linear-gradient(135deg, rgba(99,102,241,.5), transparent 40%, rgba(34,211,238,.4));
      -webkit-mask:linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0);
      -webkit-mask-composite:xor; mask-composite:exclude; opacity:0; transition:opacity .3s ease; pointer-events:none;
    }
    .tilt-card:hover::before{ opacity:1; }
    .learn-more{ max-height:0; overflow:hidden; opacity:0; transition:max-height .3s ease, opacity .3s ease, margin .3s ease; }
    .tilt-card:hover .learn-more{ max-height:40px; opacity:1; margin-top:10px; }

    /* ===== carousel ===== */
    .carousel-track{ display:flex; transition:transform .6s cubic-bezier(.16,1,.3,1); }
    .carousel-slide{ flex:0 0 100%; }
    @media(min-width:768px){ .carousel-slide{ flex:0 0 33.333%; padding:0 10px; } }
    .carousel-dot{ width:8px; height:8px; border-radius:50%; background:rgba(255,255,255,.2); transition:all .3s ease; cursor:pointer; }
    .carousel-dot.active{ width:22px; border-radius:6px; background:#818cf8; }

    /* ===== AI chatbot widget ===== */
    #aiWidget{
      position:fixed; bottom:24px; left:24px; z-index:45; width:300px; max-width:calc(100vw - 48px);
      transform:translateY(12px) scale(.96); opacity:0; visibility:hidden; transition:all .3s ease;
    }
    #aiWidget.show{ opacity:1; visibility:visible; transform:translateY(0) scale(1); }
    .chat-bubble{ padding:10px 14px; border-radius:14px; font-size:13px; line-height:1.4; max-width:85%; opacity:0; transform:translateY(8px); animation:bubbleIn .4s ease forwards; }
    @keyframes bubbleIn{ to{ opacity:1; transform:translateY(0); } }
    .chat-bubble.user{ background:#6366f1; color:#fff; align-self:flex-end; border-bottom-right-radius:4px; }
    .chat-bubble.ai{ background:rgba(255,255,255,.08); color:#e2e8f0; align-self:flex-start; border-bottom-left-radius:4px; border:1px solid rgba(255,255,255,.08); }
    .typing-dot{ width:5px; height:5px; border-radius:50%; background:#94a3b8; animation:typingBounce 1.2s infinite; }
    .typing-dot:nth-child(2){ animation-delay:.15s; } .typing-dot:nth-child(3){ animation-delay:.3s; }
    @keyframes typingBounce{ 0%,60%,100%{ transform:translateY(0); opacity:.4; } 30%{ transform:translateY(-4px); opacity:1; } }

    /* ===== live activity toast ===== */
    #toastContainer{ position:fixed; top:90px; right:20px; z-index:44; display:flex; flex-direction:column; gap:10px; pointer-events:none; }
    .toast{
      pointer-events:auto; display:flex; align-items:center; gap:10px; padding:11px 16px; border-radius:12px;
      background:rgba(15,23,42,.85); backdrop-filter:blur(12px); border:1px solid rgba(255,255,255,.08);
      box-shadow:0 15px 30px -10px rgba(0,0,0,.6); font-size:12.5px; color:#e2e8f0;
      opacity:0; transform:translateX(40px); animation:toastIn .4s ease forwards, toastOut .4s ease forwards 4.2s;
      max-width:280px;
    }
    @keyframes toastIn{ to{ opacity:1; transform:translateX(0); } }
    @keyframes toastOut{ to{ opacity:0; transform:translateX(40px); } }

    /* ===== timeline ===== */
    .timeline-line{ position:absolute; left:20px; top:0; bottom:0; width:2px; background:linear-gradient(180deg, rgba(99,102,241,.5), rgba(34,211,238,.2)); }
    @media(min-width:768px){ .timeline-line{ left:50%; transform:translateX(-50%); } }
    .timeline-dot{ width:14px; height:14px; border-radius:50%; background:#0b1120; border:2px solid #818cf8; box-shadow:0 0 0 4px rgba(99,102,241,.15); }

    /* ===== FAQ accordion ===== */
    .faq-item{ border-bottom:1px solid rgba(255,255,255,.06); }
    .faq-answer{ max-height:0; overflow:hidden; transition:max-height .35s ease, padding .35s ease; }
    .faq-item.open .faq-answer{ max-height:200px; padding-bottom:18px; }
    .faq-chevron{ transition:transform .3s ease; }
    .faq-item.open .faq-chevron{ transform:rotate(45deg); }

    /* ===== section divider ===== */
    .section-divider{ height:1px; background:linear-gradient(90deg, transparent, rgba(255,255,255,.08), transparent); }

    /* ===== back to top ===== */
    #backToTop{
      position:fixed; bottom:24px; right:24px; z-index:50; width:48px; height:48px; border-radius:50%;
      display:flex; align-items:center; justify-content:center; background:rgba(99,102,241,.9); color:#fff;
      box-shadow:0 10px 30px -8px rgba(99,102,241,.6); opacity:0; visibility:hidden; transform:translateY(12px);
      transition:all .3s ease; cursor:pointer; border:none;
    }
    #backToTop.show{ opacity:1; visibility:visible; transform:translateY(0); }
    #backToTop:hover{ background:rgba(99,102,241,1); transform:translateY(-3px); }

    /* ===== video modal ===== */
    .video-overlay{ position:fixed; inset:0; background:rgba(0,0,0,.85); backdrop-filter:blur(10px); display:flex; align-items:center; justify-content:center; z-index:1000; opacity:0; visibility:hidden; transition:opacity .3s ease, visibility .3s ease; }
    .video-overlay.active{ opacity:1; visibility:visible; }
    .video-modal{ position:relative; width:92%; max-width:900px; background:#0f172a; border-radius:24px; padding:20px; box-shadow:0 40px 80px rgba(0,0,0,.8); transform:scale(.94); transition:transform .3s ease; }
    .video-overlay.active .video-modal{ transform:scale(1); }
    .video-modal video{ width:100%; max-height:78vh; aspect-ratio:16/9; border-radius:16px; background:#000; display:block; }
    .close-video{ position:absolute; top:-14px; right:-14px; font-size:22px; color:#e2e8f0; cursor:pointer; background:#1e293b; width:42px; height:42px; border-radius:50%; display:flex; align-items:center; justify-content:center; border:1px solid rgba(255,255,255,.12); transition:all .2s ease; }
    .close-video:hover{ color:#fff; background:#334155; transform:rotate(90deg); }

    /* fab */
    #fab{
      position:fixed; bottom:84px; right:24px; z-index:49; width:0; height:48px; border-radius:24px; overflow:hidden;
      background:linear-gradient(135deg,#6366f1,#22d3ee); display:flex; align-items:center; color:#fff; font-size:13px;
      font-weight:600; box-shadow:0 10px 30px -8px rgba(99,102,241,.6); opacity:0; transition:all .3s ease; white-space:nowrap;
    }
    #fab.show{ opacity:1; width:150px; padding:0 16px; }
  </style>
</head>

<body class="text-gray-100 antialiased">

<div class="noise"></div>

<!-- loading screen -->
<div id="loader">
  <div class="loader-ring"></div>
  <div class="loader-text">Loading experience</div>
</div>

<!-- custom cursor -->
<div class="cursor-dot" id="cursorDot"></div>
<div class="cursor-ring" id="cursorRing"></div>

<!-- scroll progress -->
<div id="scrollProgress"></div>

<!-- ✅ Navbar — logic untouched -->
<nav id="mainNav" class="fixed top-0 left-0 right-0 z-40 px-6 py-4">
  <div class="flex flex-wrap justify-between items-center max-w-7xl mx-auto">
    <h1 class="text-2xl font-bold tracking-tight flex items-center gap-2">
      <span class="text-3xl">🎓</span>
      <span class="bg-gradient-to-r from-blue-200 to-indigo-300 bg-clip-text text-transparent">Resident Ai</span>
    </h1>

    <div class="hidden sm:flex items-center gap-4 text-sm font-medium">
      @auth
        <a href="/dashboard" class="nav-link text-gray-300 hover:text-white transition px-3 py-1.5 rounded-md hover:bg-white/5">Dashboard</a>
      @else
        <a href="/login" class="nav-link text-gray-300 hover:text-white transition px-3 py-1.5 rounded-md hover:bg-white/5">Login</a>
        <a href="/register" class="btn-fx bg-indigo-500/20 text-indigo-200 px-5 py-2 rounded-full border border-indigo-400/20 hover:bg-indigo-500/30 transition" data-magnetic>Register</a>
      @endauth
    </div>

    <button id="mobileMenuBtn" class="sm:hidden w-10 h-10 flex items-center justify-center rounded-lg glass" aria-label="Toggle menu">
      <span id="menuIcon">☰</span>
    </button>
  </div>

  <div id="mobileMenu" class="sm:hidden max-w-7xl mx-auto">
    <div class="flex flex-col gap-2 mt-4 px-1 text-sm font-medium">
      @auth
        <a href="/dashboard" class="glass px-4 py-3 rounded-lg text-gray-200">Dashboard</a>
      @else
        <a href="/login" class="glass px-4 py-3 rounded-lg text-gray-200">Login</a>
        <a href="/register" class="bg-indigo-500/20 text-indigo-200 px-4 py-3 rounded-lg border border-indigo-400/20 text-center">Register</a>
      @endauth
    </div>
  </div>
</nav>

<!-- ✅ HERO -->
<section class="hero-banner" id="heroSection">
  <video class="hero-video" src="{{ asset('videos/school-video.mp4') }}" autoplay muted loop playsinline preload="auto"></video>
  <div class="hero-scrim" id="heroScrim"></div>

  <div class="blob blob1"></div>
  <div class="blob blob2"></div>
  <div class="blob blob3"></div>
  <div id="particles"></div>

  <span class="float-icon" style="top:18%; left:12%;">🧠</span>
  <span class="float-icon" style="top:30%; right:14%; animation-delay:1.5s;">📊</span>
  <span class="float-icon" style="bottom:32%; left:18%; animation-delay:3s;">⚡</span>
  <span class="float-icon" style="bottom:22%; right:22%; animation-delay:4.2s;">🎓</span>

  <div class="hero-content max-w-5xl mx-auto px-6 text-center">
    <div class="hero-in hero-in-d1 inline-flex items-center gap-2 bg-white/5 backdrop-blur-sm px-4 py-1.5 rounded-full border border-white/10 text-sm text-indigo-200 mb-6 badge-pulse">
      <span class="w-2 h-2 rounded-full bg-emerald-400 inline-block"></span>
      v3.0 — smarter together
    </div>

    <h2 class="hero-in hero-in-d2 text-5xl md:text-7xl font-extrabold leading-tight tracking-tight">
      <span class="bg-gradient-to-r from-blue-300 via-indigo-200 to-purple-200 bg-clip-text text-transparent">Future of</span><br />
      <span class="text-white">School Management</span>
    </h2>

    <p class="hero-in hero-in-d2 max-w-2xl mx-auto text-gray-200 text-lg md:text-xl mt-6 leading-relaxed">
      Smart dashboards, live attendance, and role‑based access — powered by AI, built for the next generation of schools.
    </p>

    <div class="hero-in hero-in-d3 mt-10 flex flex-wrap justify-center gap-4">
      @auth
        <a href="/dashboard" class="btn-fx btn-glow bg-indigo-500 hover:bg-indigo-400 px-8 py-3.5 rounded-xl font-semibold text-white transition flex items-center gap-2" data-magnetic data-ripple>
          <span>Go to Dashboard</span><span>→</span>
        </a>
      @else
        <a href="/register" class="btn-fx btn-glow bg-indigo-500 hover:bg-indigo-400 px-8 py-3.5 rounded-xl font-semibold text-white transition flex items-center gap-2" data-magnetic data-ripple>
          <span>Get Started</span><span>→</span>
        </a>
      @endauth

      <button id="watchDemoBtn" class="btn-fx glass px-8 py-3.5 rounded-xl font-medium text-gray-200 hover:text-white transition border border-white/10 flex items-center gap-2 cursor-pointer" data-magnetic data-ripple>
        <span>📹</span> Watch demo
      </button>

      <a href="{{ route('games.index') }}" class="btn-fx btn-glow bg-indigo-500 hover:bg-indigo-400 px-8 py-3.5 rounded-xl font-semibold text-white transition flex items-center gap-2" data-magnetic data-ripple>
        <span>Games</span><span>→</span>
      </a>
    </div>

    <div class="hero-in hero-in-d4 mt-12 flex flex-wrap justify-center gap-8 text-sm text-gray-300">
      <div><span class="counter text-white font-semibold" data-target="12" data-suffix="k+">0</span> students</div>
      <div><span class="counter text-white font-semibold" data-target="98" data-suffix="%">0</span> attendance</div>
      <div><span class="counter text-white font-semibold" data-target="4.9" data-decimal="1">0</span> ⭐ rating</div>
    </div>
  </div>

  <button id="muteToggle" class="mute-toggle" aria-label="Toggle video sound" data-magnetic>
    <svg id="muteIcon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <path d="M11 5 6 9H2v6h4l5 4V5Z"></path>
      <line x1="23" y1="9" x2="17" y2="15"></line>
      <line x1="17" y1="9" x2="23" y2="15"></line>
    </svg>
  </button>

  <div class="scroll-cue"><span>Scroll</span><span>↓</span></div>
</section>

<!-- ✅ Interactive Dashboard Preview -->
<section class="max-w-6xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-12">
    <span class="text-indigo-300 text-sm font-medium tracking-widest uppercase bg-white/5 px-4 py-1.5 rounded-full">live preview</span>
    <h2 class="text-3xl md:text-4xl font-bold mt-4">Everything in one dashboard</h2>
    <p class="text-gray-400 max-w-xl mx-auto mt-2">Watch the platform switch between every module — automatically.</p>
  </div>

  <div class="max-w-3xl mx-auto device-frame">
    <div class="device-topbar">
      <span class="device-dot bg-red-400/70"></span><span class="device-dot bg-yellow-400/70"></span><span class="device-dot bg-green-400/70"></span>
    </div>
    <div class="device-screen" id="deviceScreen">
      <!-- slides injected by JS -->
    </div>
  </div>
  <div class="flex justify-center gap-2 mt-6" id="deviceDots"></div>
</section>

<!-- ✅ Features Section — tilt cards -->
<section class="max-w-6xl mx-auto px-6 mt-28 grid md:grid-cols-3 gap-8 reveal" id="featuresGrid">
  <div class="glass tilt-card p-7 rounded-2xl text-left reveal-d1">
    <div class="text-4xl mb-4">📚</div>
    <h3 class="text-xl font-bold text-white mb-2">Student Management</h3>
    <p class="text-gray-300 text-sm leading-relaxed">Add, edit and manage all students with ease. Complete class lists and progress tracking.</p>
    <div class="learn-more"><a href="#" class="text-indigo-300 text-sm font-medium">Learn more →</a></div>
  </div>

  <div class="glass tilt-card p-7 rounded-2xl text-left reveal-d2">
    <div class="text-4xl mb-4">📊</div>
    <h3 class="text-xl font-bold text-white mb-2">Attendance Tracking</h3>
    <p class="text-gray-300 text-sm leading-relaxed">Real‑time attendance with daily tracking system, reports, and absence alerts.</p>
    <div class="learn-more"><a href="#" class="text-indigo-300 text-sm font-medium">Learn more →</a></div>
  </div>

  <div class="glass tilt-card p-7 rounded-2xl text-left reveal-d3">
    <div class="text-4xl mb-4">🔐</div>
    <h3 class="text-xl font-bold text-white mb-2">Role System</h3>
    <p class="text-gray-300 text-sm leading-relaxed">Admin, Student, Parent dashboards with granular access control and tailored views.</p>
    <div class="learn-more"><a href="#" class="text-indigo-300 text-sm font-medium">Learn more →</a></div>
  </div>
</section>

<!-- ✅ Stats Section -->
<section class="max-w-6xl mx-auto px-6 mt-28 reveal">
  <div class="glass rounded-3xl p-10 grid grid-cols-2 md:grid-cols-4 gap-8 text-center">
    <div><div class="counter text-3xl md:text-4xl font-extrabold text-white" data-target="250" data-suffix="+">0</div><p class="text-gray-400 text-sm mt-1">Schools</p></div>
    <div><div class="counter text-3xl md:text-4xl font-extrabold text-white" data-target="800" data-suffix="+">0</div><p class="text-gray-400 text-sm mt-1">Teachers</p></div>
    <div><div class="counter text-3xl md:text-4xl font-extrabold text-white" data-target="20" data-suffix="k+">0</div><p class="text-gray-400 text-sm mt-1">Students</p></div>
    <div><div class="counter text-3xl md:text-4xl font-extrabold text-white" data-target="98" data-suffix="%">0</div><p class="text-gray-400 text-sm mt-1">Satisfaction</p></div>
  </div>
</section>

<!-- ✅ Screenshots Carousel -->
<section class="max-w-6xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-10">
    <span class="text-indigo-300 text-sm font-medium tracking-widest uppercase bg-white/5 px-4 py-1.5 rounded-full">explore</span>
    <h2 class="text-3xl md:text-4xl font-bold mt-4">See it in action</h2>
  </div>
  <div class="overflow-hidden">
    <div class="carousel-track" id="carouselTrack">
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">📋</span><p class="font-semibold">Dashboard</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">✅</span><p class="font-semibold">Attendance</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">📝</span><p class="font-semibold">Homework</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">💳</span><p class="font-semibold">Fees</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">🏆</span><p class="font-semibold">Results</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">📖</span><p class="font-semibold">Library</p></div></div>
      <div class="carousel-slide"><div class="glass rounded-2xl p-8 h-44 flex flex-col justify-center items-center gap-2"><span class="text-3xl">🤖</span><p class="font-semibold">AI Chatbot</p></div></div>
    </div>
  </div>
  <div class="flex justify-center gap-2 mt-6" id="carouselDots"></div>
</section>

<!-- ✅ Role Cards -->
<section class="max-w-6xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-14">
    <span class="text-indigo-300 text-sm font-medium tracking-widest uppercase bg-white/5 px-4 py-1.5 rounded-full">dashboards</span>
    <h2 class="text-3xl md:text-4xl font-bold mt-4">User Dashboards</h2>
    <p class="text-gray-400 max-w-xl mx-auto mt-2">Tailored views for every role — admin, student, and parent.</p>
  </div>

  <div class="grid md:grid-cols-3 gap-8">
    <div class="glass tilt-card p-7 rounded-2xl border-t-4 border-t-blue-400 reveal-d1">
      <h3 class="text-blue-400 font-bold text-xl mb-3 flex items-center gap-2"><span>🛡️</span> Admin</h3>
      <ul class="text-gray-300 space-y-2 text-sm">
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Manage Students</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Mark Attendance</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Full Control Panel</li>
      </ul>
    </div>

    <div class="glass tilt-card p-7 rounded-2xl border-t-4 border-t-emerald-400 reveal-d2">
      <h3 class="text-green-400 font-bold text-xl mb-3 flex items-center gap-2"><span>🧑‍🎓</span> Student</h3>
      <ul class="text-gray-300 space-y-2 text-sm">
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> View Attendance</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Dashboard Stats</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Track Progress</li>
      </ul>
    </div>

    <div class="glass tilt-card p-7 rounded-2xl border-t-4 border-t-purple-400 reveal-d3">
      <h3 class="text-purple-400 font-bold text-xl mb-3 flex items-center gap-2"><span>👪</span> Parent</h3>
      <ul class="text-gray-300 space-y-2 text-sm">
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Monitor Child</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Attendance Reports</li>
        <li class="flex items-center gap-2"><span class="text-emerald-400">✔</span> Notifications</li>
      </ul>
    </div>
  </div>
</section>

<!-- ✅ Highlight Section -->
<section class="max-w-5xl mx-auto px-6 mt-28 reveal">
  <div class="glass p-8 md:p-12 rounded-3xl text-center relative overflow-hidden">
    <div class="absolute -top-20 -right-20 w-64 h-64 bg-indigo-500/10 rounded-full blur-3xl"></div>
    <div class="relative">
      <span class="inline-block text-4xl mb-4">📅</span>
      <h2 class="text-2xl md:text-3xl font-bold mb-4">Smart Attendance System</h2>
      <p class="text-gray-300 max-w-2xl mx-auto mb-6">Track daily attendance, monitor performance, and improve student engagement — all in real time.</p>
      <div class="flex flex-wrap justify-center gap-6 text-sm">
        <div class="bg-white/5 backdrop-blur-sm px-5 py-2.5 rounded-full flex items-center gap-2 border border-white/5"><span>📋</span> Daily Tracking</div>
        <div class="bg-white/5 backdrop-blur-sm px-5 py-2.5 rounded-full flex items-center gap-2 border border-white/5"><span>📈</span> Performance Insights</div>
        <div class="bg-white/5 backdrop-blur-sm px-5 py-2.5 rounded-full flex items-center gap-2 border border-white/5"><span>⚡</span> Real-Time Updates</div>
      </div>
    </div>
  </div>
</section>

<!-- ✅ Testimonials -->
<section class="max-w-4xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-10">
    <span class="text-indigo-300 text-sm font-medium tracking-widest uppercase bg-white/5 px-4 py-1.5 rounded-full">loved by educators</span>
    <h2 class="text-3xl md:text-4xl font-bold mt-4">What schools say</h2>
  </div>
  <div class="glass rounded-3xl p-10 text-center relative min-h-[220px]" id="testimonialBox"></div>
  <div class="flex justify-center gap-2 mt-6" id="testimonialDots"></div>
</section>

<!-- ✅ Timeline -->
<section class="max-w-3xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-14">
    <span class="text-indigo-300 text-sm font-medium tracking-widest uppercase bg-white/5 px-4 py-1.5 rounded-full">how it works</span>
    <h2 class="text-3xl md:text-4xl font-bold mt-4">Get started in minutes</h2>
  </div>
  <div class="relative pl-12 md:pl-0">
    <div class="timeline-line"></div>
    <div class="space-y-10" id="timelineList"></div>
  </div>
</section>

<!-- ✅ FAQ -->
<section class="max-w-3xl mx-auto px-6 mt-28 reveal">
  <div class="text-center mb-10">
    <h2 class="text-3xl md:text-4xl font-bold">Frequently asked questions</h2>
  </div>
  <div class="glass rounded-2xl px-6" id="faqList"></div>
</section>

<!-- ✅ CTA -->
<section class="max-w-4xl mx-auto px-6 mt-28 text-center reveal">
  <div class="bg-gradient-to-br from-indigo-500/10 to-blue-500/5 p-10 rounded-3xl border border-white/5 backdrop-blur-sm">
    <h2 class="text-3xl md:text-4xl font-bold mb-4">Ready to Transform Your School?</h2>
    <p class="text-gray-300 mb-8 max-w-lg mx-auto">Join thousands of educators who trust SchoolPro for seamless management.</p>
    <div class="flex flex-wrap justify-center gap-4">
      @auth
        <a href="/dashboard" class="btn-fx btn-glow btn-green-glow bg-green-500 hover:bg-green-400 px-10 py-4 rounded-xl font-semibold text-white transition" data-magnetic data-ripple>Go to Dashboard</a>
      @else
        <a href="/register" class="btn-fx btn-glow btn-green-glow bg-green-500 hover:bg-green-400 px-10 py-4 rounded-xl font-semibold text-white transition" data-magnetic data-ripple>Create Account</a>
      @endauth
      <a href="#" class="btn-fx glass px-8 py-4 rounded-xl font-medium text-gray-200 hover:text-white transition border border-white/10" data-magnetic data-ripple>Contact sales</a>
    </div>
  </div>
</section>

<div class="section-divider max-w-6xl mx-auto mt-28"></div>

<!-- ✅ Footer -->
<footer class="max-w-7xl mx-auto px-6 pb-8 pt-16 text-gray-400 text-sm">
  <div class="grid md:grid-cols-5 gap-10 mb-12">
    <div class="md:col-span-2">
      <h1 class="text-2xl font-bold tracking-tight flex items-center gap-2 mb-3">
        <span class="text-3xl">🎓</span>
        <span class="bg-gradient-to-r from-blue-200 to-indigo-300 bg-clip-text text-transparent">Resident Ai</span>
      </h1>
      <p class="text-gray-500 max-w-xs mb-4">The AI-powered school management platform trusted by hundreds of institutions worldwide.</p>
      <div class="flex gap-3">
        <a href="#" class="btn-fx glass w-9 h-9 rounded-full flex items-center justify-center hover:text-white" data-magnetic>𝕏</a>
        <a href="#" class="btn-fx glass w-9 h-9 rounded-full flex items-center justify-center hover:text-white" data-magnetic>in</a>
        <a href="#" class="btn-fx glass w-9 h-9 rounded-full flex items-center justify-center hover:text-white" data-magnetic>ⓕ</a>
        <a href="#" class="btn-fx glass w-9 h-9 rounded-full flex items-center justify-center hover:text-white" data-magnetic>ⓘ</a>
      </div>
    </div>
    <div>
      <h4 class="text-white font-semibold mb-3">Company</h4>
      <ul class="space-y-2">
        <li><a href="#" class="hover:text-gray-200 transition">About</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">Features</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">Pricing</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">Blog</a></li>
      </ul>
    </div>
    <div>
      <h4 class="text-white font-semibold mb-3">Resources</h4>
      <ul class="space-y-2">
        <li><a href="#" class="hover:text-gray-200 transition">Documentation</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">Support</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">API</a></li>
        <li><a href="#" class="hover:text-gray-200 transition">Status</a></li>
      </ul>
    </div>
    <div>
      <h4 class="text-white font-semibold mb-3">Stay updated</h4>
      <p class="text-gray-500 mb-3">Product news, straight to your inbox.</p>
      <form onsubmit="return false;" class="flex gap-2">
        <input type="email" placeholder="Email address" class="glass rounded-lg px-3 py-2 text-xs w-full outline-none text-white placeholder:text-gray-500">
        <button class="btn-fx bg-indigo-500 hover:bg-indigo-400 px-3 py-2 rounded-lg text-white text-xs font-semibold" data-ripple>Join</button>
      </form>
    </div>
  </div>
  <div class="border-t border-white/5 pt-6 flex flex-wrap justify-between items-center gap-4 text-xs text-gray-500">
    <p>© 2026 SchoolPro — Built with Laravel 🚀</p>
    <p class="uppercase tracking-widest opacity-60">next‑gen school management</p>
  </div>
</footer>

<!-- 🎬 Video Modal -->
<div id="videoOverlay" class="video-overlay">
  <div class="video-modal">
    <button id="closeVideoBtn" class="close-video" aria-label="Close video">✕</button>
    <video id="demoVideo" src="{{ asset('videos/school-video.mp4') }}" controls playsinline></video>
  </div>
</div>

<!-- AI chatbot widget -->
<div id="aiWidget" class="glass rounded-2xl p-4">
  <div class="flex items-center justify-between mb-3">
    <div class="flex items-center gap-2 text-xs font-semibold text-gray-200"><span>🤖</span> AI Assistant</div>
    <span class="w-2 h-2 rounded-full bg-emerald-400"></span>
  </div>
  <div id="chatStream" class="flex flex-col gap-2 min-h-[80px]"></div>
</div>

<!-- toast container -->
<div id="toastContainer"></div>

<button id="fab" data-magnetic onclick="document.getElementById('watchDemoBtn').click()">📹 Watch demo</button>
<button id="backToTop" aria-label="Back to top" data-magnetic>↑</button>

<script>
(function(){

 /* ===== loading screen ===== */
function hideLoader(){
  const loader = document.getElementById('loader');
  if (loader) loader.classList.add('hide');
}
document.addEventListener('DOMContentLoaded', function(){
  setTimeout(hideLoader, 500);
});
setTimeout(hideLoader, 2500); // hard safety fallback
  /* ===== custom cursor ===== */
  const dot = document.getElementById('cursorDot');
  const ring = document.getElementById('cursorRing');
  let rx = 0, ry = 0, mx = 0, my = 0;
  document.addEventListener('mousemove', function(e){
    mx = e.clientX; my = e.clientY;
    dot.style.left = mx + 'px'; dot.style.top = my + 'px';
  });
  (function animateRing(){
    rx += (mx - rx) * 0.18; ry += (my - ry) * 0.18;
    ring.style.left = rx + 'px'; ring.style.top = ry + 'px';
    requestAnimationFrame(animateRing);
  })();
  document.querySelectorAll('a, button, .tilt-card, [data-magnetic]').forEach(function(el){
    el.addEventListener('mouseenter', function(){ ring.classList.add('hovered'); });
    el.addEventListener('mouseleave', function(){ ring.classList.remove('hovered'); });
  });

  /* ===== navbar scroll state + progress bar ===== */
  const nav = document.getElementById('mainNav');
  const backToTop = document.getElementById('backToTop');
  const fab = document.getElementById('fab');
  const progressBar = document.getElementById('scrollProgress');

  window.addEventListener('scroll', function(){
    const y = window.scrollY;
    nav.classList.toggle('scrolled', y > 40);
    backToTop.classList.toggle('show', y > 500);
    fab.classList.toggle('show', y > 900);
    const h = document.documentElement.scrollHeight - window.innerHeight;
    progressBar.style.width = (h > 0 ? (y / h) * 100 : 0) + '%';
  }, { passive:true });

  backToTop.addEventListener('click', function(){ window.scrollTo({ top:0, behavior:'smooth' }); });

  /* ===== mobile menu ===== */
  const menuBtn = document.getElementById('mobileMenuBtn');
  const menu = document.getElementById('mobileMenu');
  const menuIcon = document.getElementById('menuIcon');
  menuBtn.addEventListener('click', function(){
    const open = menu.classList.toggle('open');
    menuIcon.textContent = open ? '✕' : '☰';
  });

  /* ===== scroll reveal ===== */
  const revealEls = document.querySelectorAll('.reveal');
  const observer = new IntersectionObserver(function(entries){
    entries.forEach(function(entry){
      if (entry.isIntersecting) {
        entry.target.classList.add('in-view');
        observer.unobserve(entry.target);
      }
    });
  }, { threshold:.15 });
  revealEls.forEach(function(el){ observer.observe(el); });

  /* ===== hero mouse-follow gradient + parallax ===== */
  const heroSection = document.getElementById('heroSection');
  const heroScrim = document.getElementById('heroScrim');
  heroSection.addEventListener('mousemove', function(e){
    const rect = heroSection.getBoundingClientRect();
    const px = ((e.clientX - rect.left) / rect.width) * 100;
    const py = ((e.clientY - rect.top) / rect.height) * 100;
    heroScrim.style.setProperty('--mx', px + '%');
    heroScrim.style.setProperty('--my', py + '%');
  });
  window.addEventListener('scroll', function(){
    const y = window.scrollY;
    if (y < window.innerHeight) {
      document.querySelector('.hero-video').style.transform = 'scale(1.05) translateY(' + (y * .25) + 'px)';
    }
  }, { passive:true });

  /* ===== floating particles ===== */
  const particlesEl = document.getElementById('particles');
  for (let i = 0; i < 26; i++) {
    const p = document.createElement('div');
    p.className = 'particle';
    const size = Math.random() * 3 + 1.5;
    p.style.width = size + 'px'; p.style.height = size + 'px';
    p.style.left = Math.random() * 100 + '%';
    p.style.bottom = '-10px';
    p.style.animationDuration = (Math.random() * 8 + 8) + 's';
    p.style.animationDelay = (Math.random() * 8) + 's';
    particlesEl.appendChild(p);
  }

  /* ===== hero video mute toggle ===== */
  const heroVideo = document.querySelector('.hero-video');
  const muteBtn = document.getElementById('muteToggle');
  const muteIcon = document.getElementById('muteIcon');
  muteBtn.addEventListener('click', function(){
    heroVideo.muted = !heroVideo.muted;
    muteIcon.innerHTML = heroVideo.muted
      ? '<path d="M11 5 6 9H2v6h4l5 4V5Z"></path><line x1="23" y1="9" x2="17" y2="15"></line><line x1="17" y1="9" x2="23" y2="15"></line>'
      : '<path d="M11 5 6 9H2v6h4l5 4V5Z"></path><path d="M15.5 8.5a5 5 0 0 1 0 7"></path><path d="M18.5 5.5a9 9 0 0 1 0 13"></path>';
  });

  /* ===== video demo modal ===== */
  const overlay = document.getElementById('videoOverlay');
  const openBtn = document.getElementById('watchDemoBtn');
  const closeBtn = document.getElementById('closeVideoBtn');
  const demoVideo = document.getElementById('demoVideo');
  function openVideo(){ overlay.classList.add('active'); heroVideo.pause(); demoVideo.currentTime = 0; demoVideo.play().catch(function(){}); }
  function closeVideo(){ overlay.classList.remove('active'); demoVideo.pause(); heroVideo.play().catch(function(){}); }
  openBtn.addEventListener('click', openVideo);
  closeBtn.addEventListener('click', closeVideo);
  overlay.addEventListener('click', function(e){ if (e.target === overlay) closeVideo(); });
  document.addEventListener('keydown', function(e){ if (e.key === 'Escape' && overlay.classList.contains('active')) closeVideo(); });

  /* ===== ripple + magnetic buttons ===== */
  document.querySelectorAll('[data-ripple]').forEach(function(btn){
    btn.addEventListener('click', function(e){
      const rect = btn.getBoundingClientRect();
      const ripple = document.createElement('span');
      const size = Math.max(rect.width, rect.height);
      ripple.className = 'ripple';
      ripple.style.width = ripple.style.height = size + 'px';
      ripple.style.left = (e.clientX - rect.left - size/2) + 'px';
      ripple.style.top = (e.clientY - rect.top - size/2) + 'px';
      btn.appendChild(ripple);
      setTimeout(function(){ ripple.remove(); }, 650);
    });
  });
  document.querySelectorAll('[data-magnetic]').forEach(function(el){
    el.addEventListener('mousemove', function(e){
      const r = el.getBoundingClientRect();
      const x = (e.clientX - r.left - r.width/2) * 0.25;
      const y = (e.clientY - r.top - r.height/2) * 0.25;
      el.style.transform = 'translate(' + x + 'px,' + y + 'px)';
    });
    el.addEventListener('mouseleave', function(){ el.style.transform = 'translate(0,0)'; });
  });

  /* ===== tilt effect on cards ===== */
  document.querySelectorAll('.tilt-card').forEach(function(card){
    card.addEventListener('mousemove', function(e){
      const r = card.getBoundingClientRect();
      const px = (e.clientX - r.left) / r.width - .5;
      const py = (e.clientY - r.top) / r.height - .5;
      card.style.transform = 'perspective(700px) rotateY(' + (px*8) + 'deg) rotateX(' + (-py*8) + 'deg) translateY(-4px)';
    });
    card.addEventListener('mouseleave', function(){ card.style.transform = 'perspective(700px) rotateY(0) rotateX(0) translateY(0)'; });
  });

  /* ===== animated counters ===== */
  const counters = document.querySelectorAll('.counter');
  const counterObserver = new IntersectionObserver(function(entries){
    entries.forEach(function(entry){
      if (!entry.isIntersecting) return;
      const el = entry.target;
      const target = parseFloat(el.dataset.target);
      const suffix = el.dataset.suffix || '';
      const decimal = parseInt(el.dataset.decimal || '0');
      const duration = 1400;
      const start = performance.now();
      function tick(now){
        const p = Math.min((now - start) / duration, 1);
        const eased = 1 - Math.pow(1 - p, 3);
        const val = target * eased;
        el.textContent = (decimal ? val.toFixed(decimal) : Math.floor(val)) + suffix;
        if (p < 1) requestAnimationFrame(tick);
      }
      requestAnimationFrame(tick);
      counterObserver.unobserve(el);
    });
  }, { threshold:.5 });
  counters.forEach(function(el){ counterObserver.observe(el); });

  /* ===== dashboard preview slider ===== */
  const screens = [
    { title:'Student Dashboard', icon:'🎓' },
    { title:'Attendance', icon:'✅' },
    { title:'Homework', icon:'📝' },
    { title:'Results', icon:'🏆' },
    { title:'AI Chatbot', icon:'🤖' },
    { title:'Timetable', icon:'🗓️' },
    { title:'Fees', icon:'💳' },
    { title:'Parent Portal', icon:'👪' }
  ];
  const deviceScreen = document.getElementById('deviceScreen');
  const deviceDots = document.getElementById('deviceDots');
  screens.forEach(function(s, i){
    const slide = document.createElement('div');
    slide.className = 'screen-slide' + (i === 0 ? ' active' : '');
    slide.innerHTML =
      '<div class="flex items-center gap-2 text-sm font-semibold text-white"><span>' + s.icon + '</span> ' + s.title + '</div>' +
      '<div class="screen-bar w-2/3"></div><div class="screen-bar w-1/2"></div>' +
      '<div class="grid grid-cols-2 gap-3 mt-2"><div class="screen-card"></div><div class="screen-card"></div></div>';
    deviceScreen.appendChild(slide);
    const dot = document.createElement('span');
    dot.className = 'carousel-dot' + (i === 0 ? ' active' : '');
    deviceDots.appendChild(dot);
  });
  let deviceIndex = 0;
  const deviceSlides = deviceScreen.querySelectorAll('.screen-slide');
  const deviceDotEls = deviceDots.querySelectorAll('.carousel-dot');
  setInterval(function(){
    deviceSlides[deviceIndex].classList.remove('active');
    deviceDotEls[deviceIndex].classList.remove('active');
    deviceIndex = (deviceIndex + 1) % deviceSlides.length;
    deviceSlides[deviceIndex].classList.add('active');
    deviceDotEls[deviceIndex].classList.add('active');
  }, 2600);

  /* ===== screenshots carousel (auto) ===== */
  const track = document.getElementById('carouselTrack');
  const totalSlides = track.children.length;
  const carouselDots = document.getElementById('carouselDots');
  let perView = window.innerWidth >= 768 ? 3 : 1;
  let cIndex = 0;
  for (let i = 0; i < totalSlides; i++) {
    const d = document.createElement('span');
    d.className = 'carousel-dot' + (i === 0 ? ' active' : '');
    d.addEventListener('click', function(){ goTo(i); });
    carouselDots.appendChild(d);
  }
  function goTo(i){
    cIndex = i % totalSlides;
    track.style.transform = 'translateX(-' + (cIndex * (100/perView)) + '%)';
    carouselDots.querySelectorAll('.carousel-dot').forEach(function(d, idx){ d.classList.toggle('active', idx === cIndex); });
  }
  setInterval(function(){ goTo((cIndex + 1) % totalSlides); }, 3200);
  window.addEventListener('resize', function(){ perView = window.innerWidth >= 768 ? 3 : 1; goTo(cIndex); });

  /* ===== AI assistant widget ===== */
  const aiWidget = document.getElementById('aiWidget');
  const chatStream = document.getElementById('chatStream');
const demoConvos = [
  [ {who:'user', text:"Show today's attendance"}, {who:'ai', text:'Attendance today is 98% — 12 students absent.'} ],
  [ {who:'user', text:'Any pending fees?'}, {who:'ai', text:'3 payments are pending this week.'} ],
  [ {who:'user', text:'New homework uploaded?'}, {who:'ai', text:'Yes — Math homework due Friday.'} ]
];
  let convoIndex = 0;
  function playConvo(){
    chatStream.innerHTML = '';
    const convo = demoConvos[convoIndex % demoConvos.length];
    convo.forEach(function(msg, i){
      setTimeout(function(){
        if (msg.who === 'ai') {
          const typing = document.createElement('div');
          typing.className = 'chat-bubble ai flex gap-1 items-center';
          typing.innerHTML = '<span class="typing-dot"></span><span class="typing-dot"></span><span class="typing-dot"></span>';
          chatStream.appendChild(typing);
          setTimeout(function(){
            typing.remove();
            const bubble = document.createElement('div');
            bubble.className = 'chat-bubble ai';
            bubble.textContent = msg.text;
            chatStream.appendChild(bubble);
          }, 900);
        } else {
          const bubble = document.createElement('div');
          bubble.className = 'chat-bubble user';
          bubble.style.marginLeft = 'auto';
          bubble.textContent = msg.text;
          chatStream.appendChild(bubble);
        }
      }, i * 1300);
    });
    convoIndex++;
  }
  const aiObserver = new IntersectionObserver(function(entries){
    entries.forEach(function(entry){
      if (entry.isIntersecting) {
        aiWidget.classList.add('show');
        playConvo();
        setInterval(playConvo, 6500);
        aiObserver.disconnect();
      }
    });
  }, { threshold:.1 });
  aiObserver.observe(document.getElementById('featuresGrid'));

  /* ===== live activity toasts ===== */
  const toastMsgs = [
    'Ali marked attendance ✅',
    'Homework uploaded 📝',
    'Parent viewed report 👀',
    'Exam result published 🏆',
    'Fee payment received 💳',
    'New student registered 🎓'
  ];
  const toastContainer = document.getElementById('toastContainer');
  function spawnToast(){
    const t = document.createElement('div');
    t.className = 'toast';
    t.textContent = toastMsgs[Math.floor(Math.random() * toastMsgs.length)];
    toastContainer.appendChild(t);
    setTimeout(function(){ t.remove(); }, 4700);
  }
  setInterval(spawnToast, 5000);
  setTimeout(spawnToast, 2000);

  /* ===== testimonials ===== */
  const testimonials = [
    { name:'Sara Ahmed', school:'Greenfield Academy', rating:5, text:'The attendance system alone saved us hours every week. Parents love the transparency.' },
    { name:'Bilal Khan', school:'City Grammar School', rating:5, text:'Setup took a day. The AI assistant genuinely answers staff questions instantly.' },
    { name:'Mahnoor Iqbal', school:'Bright Future School', rating:4.5, text:'Clean dashboards, real-time reports — our admin team finally has one source of truth.' }
  ];
  const testimonialBox = document.getElementById('testimonialBox');
  const testimonialDots = document.getElementById('testimonialDots');
  let tIndex = 0;
  function renderTestimonial(){
    const t = testimonials[tIndex];
    testimonialBox.innerHTML =
      '<div class="text-2xl mb-4">' + '⭐'.repeat(Math.round(t.rating)) + '</div>' +
      '<p class="text-lg text-gray-200 leading-relaxed max-w-2xl mx-auto mb-6">"' + t.text + '"</p>' +
      '<div class="font-semibold text-white">' + t.name + '</div>' +
      '<div class="text-gray-400 text-sm">' + t.school + '</div>';
  }
  testimonials.forEach(function(_, i){
    const d = document.createElement('span');
    d.className = 'carousel-dot' + (i === 0 ? ' active' : '');
    d.addEventListener('click', function(){ tIndex = i; renderTestimonial(); updateTDots(); });
    testimonialDots.appendChild(d);
  });
  function updateTDots(){
    testimonialDots.querySelectorAll('.carousel-dot').forEach(function(d, idx){ d.classList.toggle('active', idx === tIndex); });
  }
  renderTestimonial();
  setInterval(function(){ tIndex = (tIndex + 1) % testimonials.length; renderTestimonial(); updateTDots(); }, 5000);

  /* ===== timeline ===== */
  const steps = ['Register', 'Create School', 'Add Teachers', 'Add Students', 'Manage Classes', 'Track Attendance', 'Generate Reports'];
  const timelineList = document.getElementById('timelineList');
  steps.forEach(function(step, i){
    const row = document.createElement('div');
    row.className = 'reveal flex items-center gap-6 relative md:justify-center' + (i % 2 === 0 ? '' : ' md:flex-row-reverse');
    row.innerHTML =
      '<div class="absolute md:relative left-[-30px] md:left-auto timeline-dot"></div>' +
      '<div class="glass rounded-xl px-5 py-3 md:w-64"><span class="text-white font-semibold">' + (i+1) + '. ' + step + '</span></div>';
    timelineList.appendChild(row);
    observer.observe(row);
  });

  /* ===== FAQ accordion ===== */
  const faqs = [
    { q:'Is my school data secure?', a:'Yes — role-based access control and encrypted storage protect every record.' },
    { q:'Can parents track attendance in real time?', a:'Absolutely, the Parent Portal updates instantly as attendance is marked.' },
    { q:'Do you offer support during setup?', a:'Yes, our team assists with onboarding, data import, and staff training.' },
    { q:'Can I export reports?', a:'All attendance, fee, and result reports can be exported anytime.' }
  ];
  const faqList = document.getElementById('faqList');
  faqs.forEach(function(f){
    const item = document.createElement('div');
    item.className = 'faq-item py-5';
    item.innerHTML =
      '<button class="w-full flex justify-between items-center text-left"><span class="font-medium text-gray-100">' + f.q + '</span><span class="faq-chevron text-indigo-300 text-xl">+</span></button>' +
      '<div class="faq-answer text-gray-400 text-sm leading-relaxed">' + f.a + '</div>';
    item.querySelector('button').addEventListener('click', function(){
      const wasOpen = item.classList.contains('open');
      faqList.querySelectorAll('.faq-item').forEach(function(el){ el.classList.remove('open'); });
      if (!wasOpen) item.classList.add('open');
    });
    faqList.appendChild(item);
  });

})();
</script>

</body>
</html>