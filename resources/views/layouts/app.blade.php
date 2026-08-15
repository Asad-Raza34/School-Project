@php
    use App\Models\Attendance;
    use App\Models\Conversation;
    use App\Models\Homework;
    use App\Models\Student;
    use App\Models\TestMark;
    use Illuminate\Support\Facades\DB;
    use Illuminate\Support\Facades\Schema;
    $user = auth()->user();
    $roleLabel = $user?->roles?->pluck('name')->map(fn ($role) => str($role)->headline())->implode(', ') ?: 'User';
    $currentPath = '/' . trim(request()->path(), '/');
    $unreadMessages = 0;
    if ($user && $user->hasAnyRole(['student', 'teacher', 'parent'])) {
        $unreadMessages = DB::table('conversation_user')
            ->join('conversations', 'conversation_user.conversation_id', '=', 'conversations.id')
            ->where('conversation_user.user_id', $user->id)
            ->where(function ($query) {
                $query->whereNull('conversation_user.last_read_at')
                    ->orWhereColumn('conversations.last_message_at', '>', 'conversation_user.last_read_at');
            })
            ->count();
    }
    $student = $user?->hasRole('student') ? Student::where('user_id', $user->id)->first() : null;
    $child = $user?->hasRole('parent') ? $user->children()->first() : null;
    $learner = $student ?: $child;
    $homeworkQuery = $learner ? Homework::where('class', $learner->class) : Homework::query()->whereRaw('1 = 0');
    $resultsQuery = $learner ? TestMark::where('student_id', $learner->id) : TestMark::query()->whereRaw('1 = 0');
    $attendanceQuery = $learner ? Attendance::where('student_id', $learner->id) : Attendance::query()->whereRaw('1 = 0');
    $plannerNotificationCount = 0;
    $plannerNotificationLatest = 0;
    $databaseNotificationCount = 0;
    $databaseNotificationLatest = 0;
    if ($user && Schema::hasTable('notifications')) {
        $plannerNotifications = $user->unreadNotifications()
            ->where('data->related_module', 'monthly_planner');
        $plannerNotificationCount = $plannerNotifications->count();
        $plannerNotificationLatest = optional((clone $plannerNotifications)->latest()->first()?->created_at)->timestamp ?? 0;
        $databaseNotificationCount = $user->unreadNotifications()->count();
        $databaseNotificationLatest = optional($user->unreadNotifications()->latest()->first()?->created_at)->timestamp ?? 0;
    }
    $notificationMeta = [
        'messages' => [
            'count' => $unreadMessages,
            'latest' => optional(Conversation::whereHas('users', fn ($query) => $query->where('users.id', $user?->id))->latest('last_message_at')->first()?->last_message_at)->timestamp ?? 0,
        ],
        'homework' => [
            'count' => $homeworkQuery->count(),
            'latest' => optional((clone $homeworkQuery)->latest()->first()?->created_at)->timestamp ?? 0,
        ],
        'results' => [
            'count' => $resultsQuery->count(),
            'latest' => optional((clone $resultsQuery)->latest()->first()?->created_at)->timestamp ?? 0,
        ],
        'attendance' => [
            'count' => $attendanceQuery->count(),
            'latest' => optional((clone $attendanceQuery)->latest()->first()?->created_at)->timestamp ?? 0,
        ],
        'planner' => [
            'count' => $plannerNotificationCount,
            'latest' => $plannerNotificationLatest,
        ],
        'system' => [
            'count' => $databaseNotificationCount,
            'latest' => $databaseNotificationLatest,
        ],
    ];
    $menuItems = [];
    if ($user?->hasRole('student')) {
        $menuItems = [
            ['label' => 'Dashboard', 'url' => '/dashboard', 'section' => 'dashboard'],
            ['label' => 'My Attendance', 'url' => '/student/attendance', 'section' => 'attendance'],
            ['label' => 'Homework', 'url' => '/student/homework', 'section' => 'homework'],
            ['label' => 'My Marks', 'url' => '/student/results', 'section' => 'results'],
            ['label' => 'Timetable', 'url' => '/student/timetable', 'section' => 'timetable'],
            ['label' => 'Monthly Planner', 'url' => '/student/monthly-planners', 'section' => 'planner'],
            ['label' => 'Notices', 'url' => '/notices', 'section' => 'notices'],
            ['label' => 'AI Assistant', 'url' => '/chatbot', 'section' => 'assistant'],
            ['label' => 'Chat', 'url' => '/chat', 'section' => 'messages'],
            ['label' => 'Notifications', 'url' => '/notifications', 'section' => 'notifications'],
        ];
    } elseif ($user?->hasRole('parent')) {
        $menuItems = [
            ['label' => 'Dashboard', 'url' => '/dashboard', 'section' => 'dashboard'],
            ['label' => 'Link Child', 'url' => '/parent/link-student', 'section' => 'child'],
            ['label' => 'Child Attendance', 'url' => '/parent/attendance', 'section' => 'attendance'],
            ['label' => 'Child Homework', 'url' => '/parent/homework', 'section' => 'homework'],
            ['label' => 'Child Marks', 'url' => '/parent/results', 'section' => 'results'],
            ['label' => 'Fee Vouchers', 'url' => '/parent/fees', 'section' => 'fees'],
            ['label' => 'Monthly Planner', 'url' => '/parent/monthly-planners', 'section' => 'planner'],
            ['label' => 'Notices', 'url' => '/notices', 'section' => 'notices'],
            ['label' => 'AI Assistant', 'url' => '/chatbot', 'section' => 'assistant'],
            ['label' => 'Chat', 'url' => '/chat', 'section' => 'messages'],
            ['label' => 'Notifications', 'url' => '/notifications', 'section' => 'notifications'],
        ];
    } elseif ($user?->hasAnyRole(['admin', 'super_admin'])) {
        $menuItems = [
            ['label' => 'Dashboard', 'url' => '/dashboard', 'section' => 'dashboard'],
            ['label' => 'Add Student', 'url' => '/add-student', 'section' => 'students'],
            ['label' => 'Manage Students', 'url' => '/students', 'section' => 'students'],
            ['label' => 'Attendance', 'url' => '/attendance', 'section' => 'attendance'],
            ['label' => 'Add Test Marks', 'url' => '/add-test-mark', 'section' => 'results'],
            ['label' => 'Manage Test Marks', 'url' => '/test-marks', 'section' => 'results'],
            ['label' => 'Homework', 'url' => '/add-homework', 'section' => 'homework'],
            ['label' => 'Teachers', 'url' => '/teachers', 'section' => 'teachers'],
            ['label' => 'Fees', 'url' => '/fees', 'section' => 'fees'],
            ['label' => 'Receipts', 'url' => '/receipts', 'section' => 'receipts'],
            ['label' => 'Tickets', 'url' => '/tickets', 'section' => 'tickets'],
            ['label' => 'Notices', 'url' => '/notices', 'section' => 'notices'],
            ['label' => 'Timetable', 'url' => '/admin/timetable', 'section' => 'timetable'],
            ['label' => 'AI Assistant', 'url' => '/chatbot', 'section' => 'assistant'],
            ['label' => 'Notifications', 'url' => '/notifications', 'section' => 'notifications'],
        ];
        if ($user->hasRole('super_admin')) {
            $menuItems = array_merge($menuItems, [
                ['label' => 'Global Users', 'url' => '/super-admin/users', 'section' => 'users'],
                ['label' => 'Activity Logs', 'url' => '/super-admin/activity-logs', 'section' => 'activity'],
                ['label' => 'Bot History', 'url' => '/super-admin/chatbot-conversations', 'section' => 'assistant'],
                ['label' => 'Receipt Review', 'url' => '/super-admin/receipts', 'section' => 'receipts'],
            ]);
        }
    } elseif ($user?->hasRole('teacher')) {
        $menuItems = [
            ['label' => 'Dashboard', 'url' => '/teacher/dashboard', 'section' => 'dashboard'],
            ['label' => 'My Students', 'url' => '/teacher/students', 'section' => 'students'],
            ['label' => 'Attendance', 'url' => '/teacher/attendance', 'section' => 'attendance'],
            ['label' => 'Homework', 'url' => '/teacher/homework', 'section' => 'homework'],
            ['label' => 'Student Results', 'url' => '/teacher/marks', 'section' => 'results'],
            ['label' => 'Timetable', 'url' => '/teacher/timetable', 'section' => 'timetable'],
            ['label' => 'Monthly Planner', 'url' => '/teacher/monthly-planners', 'section' => 'planner'],
            ['label' => 'Payment Status', 'url' => '/teacher/fees', 'section' => 'fees'],
            ['label' => 'Complaint Tickets', 'url' => '/tickets', 'section' => 'tickets'],
            ['label' => 'Notices', 'url' => '/notices', 'section' => 'notices'],
            ['label' => 'AI Assistant', 'url' => '/chatbot', 'section' => 'assistant'],
            ['label' => 'Chat', 'url' => '/chat', 'section' => 'messages'],
            ['label' => 'Notifications', 'url' => '/notifications', 'section' => 'notifications'],
        ];
    }
    $pageTitle = trim($__env->yieldContent('page-title')) ?: str(request()->segment(count(request()->segments())) ?: 'Dashboard')->replace('-', ' ')->headline();

    /* ==== Presentation-only helpers below. These do NOT alter $menuItems, routes, or any business logic. ==== */
    $sectionIcons = [
        'dashboard'  => 'M3.75 6A2.25 2.25 0 016 3.75h2.25A2.25 2.25 0 0110.5 6v2.25A2.25 2.25 0 018.25 10.5H6A2.25 2.25 0 013.75 8.25V6zM3.75 15.75A2.25 2.25 0 016 13.5h2.25a2.25 2.25 0 012.25 2.25V18A2.25 2.25 0 018.25 20.25H6A2.25 2.25 0 013.75 18v-2.25zM13.5 6a2.25 2.25 0 012.25-2.25H18A2.25 2.25 0 0120.25 6v2.25A2.25 2.25 0 0118 10.5h-2.25a2.25 2.25 0 01-2.25-2.25V6zM13.5 15.75a2.25 2.25 0 012.25-2.25H18a2.25 2.25 0 012.25 2.25V18A2.25 2.25 0 0118 20.25h-2.25A2.25 2.25 0 0113.5 18v-2.25z',
        'students'   => 'M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0112.599-1.994M15 19.128a9.363 9.363 0 01-2.625-.373M12.375 15.75a3.375 3.375 0 100-6.75 3.375 3.375 0 000 6.75zM7.5 7.5a3 3 0 11-6 0 3 3 0 016 0zM19.5 7.5a3 3 0 11-6 0 3 3 0 016 0z',
        'users'      => 'M15 19.128a9.38 9.38 0 002.625.372 9.337 9.337 0 004.121-.952 4.125 4.125 0 00-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 018.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0112.599-1.994M15 19.128a9.363 9.363 0 01-2.625-.373M12.375 15.75a3.375 3.375 0 100-6.75 3.375 3.375 0 000 6.75zM7.5 7.5a3 3 0 11-6 0 3 3 0 016 0zM19.5 7.5a3 3 0 11-6 0 3 3 0 016 0z',
        'teachers'   => 'M4.26 10.147a60.436 60.436 0 00-.491 6.347A48.62 48.62 0 0112 20.904a48.62 48.62 0 018.232-4.41 60.46 60.46 0 00-.491-6.347M4.26 10.147a50.636 50.636 0 012.658-.813A59.906 59.906 0 0112 3.493a59.903 59.903 0 0110.399 5.84 50.717 50.717 0 01-2.658.814M4.26 10.147A50.717 50.717 0 0112 13.489a50.702 50.702 0 017.74-3.342M6.75 15a.75.75 0 100-1.5.75.75 0 000 1.5zm0 0v-3.675A55.378 55.378 0 0112 8.443',
        'child'      => 'M13.19 8.688a4.5 4.5 0 011.242 7.244l-4.5 4.5a4.5 4.5 0 01-6.364-6.364l1.757-1.757m13.35-.622l1.757-1.757a4.5 4.5 0 00-6.364-6.364l-4.5 4.5a4.5 4.5 0 001.242 7.244',
        'attendance' => 'M6.75 3v2.25M17.25 3v2.25M3 18.75V7.5a2.25 2.25 0 012.25-2.25h13.5A2.25 2.25 0 0121 7.5v11.25m-18 0A2.25 2.25 0 005.25 21h13.5A2.25 2.25 0 0021 18.75m-18 0v-7.5A2.25 2.25 0 015.25 9h13.5A2.25 2.25 0 0121 11.25v7.5m-13.5-3.75l2.25 2.25 4.5-4.5',
        'homework'   => 'M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 016-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292m0-14.25v14.25',
        'results'    => 'M3 13.125C3 12.504 3.504 12 4.125 12h2.25c.621 0 1.125.504 1.125 1.125v6.75C7.5 20.496 6.996 21 6.375 21h-2.25A1.125 1.125 0 013 19.875v-6.75zM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V8.625zM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25C20.496 3 21 3.504 21 4.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V4.125z',
        'timetable'  => 'M6.75 3v2.25M17.25 3v2.25M3 18.75V7.5a2.25 2.25 0 012.25-2.25h13.5A2.25 2.25 0 0121 7.5v11.25m-18 0A2.25 2.25 0 005.25 21h13.5A2.25 2.25 0 0021 18.75m-18 0v-7.5A2.25 2.25 0 015.25 9h13.5A2.25 2.25 0 0121 11.25v7.5',
        'planner'    => 'M12 6.042A8.967 8.967 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.987 8.987 0 016 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 016-2.292c1.052 0 2.062.18 3 .512v14.25A8.987 8.987 0 0018 18a8.967 8.967 0 00-6 2.292m0-14.25v14.25',
        'fees'       => 'M21 12a2.25 2.25 0 00-2.25-2.25H15a3 3 0 11-6 0H5.25A2.25 2.25 0 003 12m18 0v6a2.25 2.25 0 01-2.25 2.25H5.25A2.25 2.25 0 013 18v-6m18 0V9a2.25 2.25 0 00-2.25-2.25H5.25A2.25 2.25 0 003 9v3',
        'receipts'   => 'M9 14.25l1.5 1.5 3-3.75M6.75 3.75h10.5c.621 0 1.125.504 1.125 1.125v15.375a.375.375 0 01-.564.324l-2.157-1.293a.375.375 0 00-.386 0l-1.928 1.157a.375.375 0 01-.386 0L11 19.128a.375.375 0 00-.386 0l-1.928 1.157a.375.375 0 01-.386 0L6.143 19.03a.375.375 0 00-.386 0l-2.157 1.293a.375.375 0 01-.564-.324V4.875c0-.621.504-1.125 1.125-1.125z',
        'tickets'    => 'M9.594 3.94c.09-.542.56-.94 1.11-.94h2.593c.55 0 1.02.398 1.11.94l.213 1.281c.063.374.313.686.645.87.074.04.147.083.22.127.324.196.72.257 1.075.124l1.217-.456a1.125 1.125 0 011.37.49l1.296 2.247a1.125 1.125 0 01-.26 1.431l-1.003.827c-.293.24-.438.613-.431.992a6.759 6.759 0 010 .255c-.007.378.138.75.43.99l1.005.828c.424.35.534.954.26 1.43l-1.298 2.247a1.125 1.125 0 01-1.369.491l-1.217-.456c-.355-.133-.75-.072-1.076.124a6.57 6.57 0 01-.22.128c-.331.183-.581.495-.644.869l-.213 1.28c-.09.543-.56.941-1.11.941h-2.594c-.55 0-1.019-.398-1.11-.94l-.213-1.281c-.062-.374-.312-.686-.644-.87a6.52 6.52 0 01-.22-.127c-.325-.196-.72-.257-1.076-.124l-1.217.456a1.125 1.125 0 01-1.369-.49l-1.297-2.247a1.125 1.125 0 01.26-1.431l1.004-.827c.292-.24.437-.613.43-.992a6.932 6.932 0 010-.255c.007-.378-.138-.75-.43-.99l-1.004-.828a1.125 1.125 0 01-.26-1.43l1.297-2.247a1.125 1.125 0 011.37-.491l1.216.456c.356.133.751.072 1.076-.124.072-.044.146-.087.22-.128.332-.183.582-.495.644-.869l.214-1.28zM15 12a3 3 0 11-6 0 3 3 0 016 0z',
        'notices'    => 'M14.857 17.082a23.848 23.848 0 005.454-1.31A8.967 8.967 0 0118 9.75v-.7V9A6 6 0 006 9v.75a8.967 8.967 0 01-2.312 6.022c1.733.64 3.56 1.085 5.455 1.31m5.714 0a24.255 24.255 0 01-5.714 0m5.714 0a3 3 0 11-5.714 0',
        'notifications' => 'M14.857 17.082a2 2 0 01-3.714 0M18 8a6 6 0 10-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9Z',
        'messages'   => 'M8.625 12a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H8.25m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0H12m4.125 0a.375.375 0 11-.75 0 .375.375 0 01.75 0zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 01-2.555-.337A5.972 5.972 0 015.41 20.97a5.969 5.969 0 01-.474-.065 4.48 4.48 0 00.978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z',
        'assistant'  => 'M9.813 15.904L9 18.75l-.813-2.846a4.5 4.5 0 00-3.09-3.09L2.25 12l2.846-.813a4.5 4.5 0 003.09-3.09L9 5.25l.813 2.846a4.5 4.5 0 003.09 3.09L15.75 12l-2.846.813a4.5 4.5 0 00-3.09 3.09zM18.259 8.715L18 9.75l-.259-1.035a3.375 3.375 0 00-2.455-2.456L14.25 6l1.036-.259a3.375 3.375 0 002.455-2.456L18 2.25l.259 1.035a3.375 3.375 0 002.456 2.456L21.75 6l-1.035.259a3.375 3.375 0 00-2.456 2.456z',
        'activity'   => 'M12 6v6h4.5m4.5 0a9 9 0 11-18 0 9 9 0 0118 0z',
    ];
    $defaultIconPath = 'M19.5 14.25v-2.625a3.375 3.375 0 00-3.375-3.375h-1.5A1.125 1.125 0 0113.5 7.125v-1.5a3.375 3.375 0 00-3.375-3.375H8.25m5.231 13.481L15 17.25m-1.5-9.75H8.25m10.5 8.25h-4.5a2.25 2.25 0 01-2.25-2.25V4.5';

    $sectionGroups = [
        'dashboard'  => 'Overview',
        'students'   => 'People',
        'teachers'   => 'People',
        'users'      => 'People',
        'child'      => 'People',
        'attendance' => 'Academics',
        'homework'   => 'Academics',
        'results'    => 'Academics',
        'timetable'  => 'Academics',
        'planner'    => 'Academics',
        'fees'       => 'Finance',
        'receipts'   => 'Finance',
        'notices'    => 'Communication',
        'notifications' => 'Communication',
        'messages'   => 'Communication',
        'assistant'  => 'Communication',
        'tickets'    => 'Support & Tools',
        'activity'   => 'Support & Tools',
    ];
    $lastGroup = null;
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}" x-data="schoolShell(@js($notificationMeta), @js($currentPath))" x-init="init()" :class="{ 'dark': darkMode }">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>{{ $pageTitle }} - {{ config('app.name', 'School System') }}</title>
    <link rel="preconnect" href="https://fonts.bunny.net">
    <link href="https://fonts.bunny.net/css?family=figtree:400,500,600,700,800&display=swap" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <style>
        @keyframes fadeInUpSms { from { opacity: 0; transform: translateY(6px); } to { opacity: 1; transform: translateY(0); } }
        .sms-page-in { animation: fadeInUpSms .35s ease-out; }
        [x-cloak] { display: none !important; }
        .sms-scrollbar::-webkit-scrollbar { width: 6px; }
        .sms-scrollbar::-webkit-scrollbar-thumb { background: rgba(148,163,184,.35); border-radius: 9999px; }
    </style>
</head>
<body class="font-sans">
    <div class="min-h-screen bg-[radial-gradient(circle_at_top_left,_rgba(6,182,212,0.12),_transparent_32rem),linear-gradient(180deg,#f8fafc_0%,#e2e8f0_100%)] dark:bg-[radial-gradient(circle_at_top_left,_rgba(6,182,212,0.16),_transparent_30rem),linear-gradient(180deg,#020617_0%,#0f172a_100%)]"
         x-data="{ sidebarCollapsed: false }">

        {{-- Mobile overlay: click outside to close, does not touch sidebarOpen logic --}}
        <div
            x-cloak
            x-show="sidebarOpen"
            x-transition:enter="transition-opacity ease-out duration-300"
            x-transition:enter-start="opacity-0"
            x-transition:enter-end="opacity-100"
            x-transition:leave="transition-opacity ease-in duration-200"
            x-transition:leave-start="opacity-100"
            x-transition:leave-end="opacity-0"
            @click="sidebarOpen = false"
            class="fixed inset-0 z-30 bg-slate-950/60 backdrop-blur-sm lg:hidden"
            aria-hidden="true"
        ></div>

        <aside
            class="fixed inset-y-0 left-0 z-40 flex w-72 flex-col border-r border-white/60 bg-slate-950 text-white shadow-2xl transition-all duration-300 lg:translate-x-0"
            :class="[sidebarOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0', sidebarCollapsed ? 'lg:w-20' : 'lg:w-72']"
        >
            <div class="flex h-20 items-center justify-between border-b border-white/10 px-5">
                <a href="/dashboard" class="flex min-w-0 items-center gap-3">
                    <span class="grid h-11 w-11 shrink-0 place-items-center rounded-lg bg-cyan-400 text-lg font-black text-slate-950 shadow-glow">S</span>
                    <span x-show="!sidebarCollapsed" x-transition:enter="transition-opacity duration-200" x-transition:enter-start="opacity-0" x-transition:enter-end="opacity-100" class="min-w-0">
                        <span class="block truncate text-base font-bold tracking-wide">School Panel</span>
                        <span class="block truncate text-xs text-cyan-100/80">{{ $roleLabel }}</span>
                    </span>
                </a>
                <button type="button" class="rounded-md p-2 text-slate-300 transition hover:bg-white/10 hover:text-white focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 lg:hidden" @click="sidebarOpen = false" aria-label="Close sidebar">
                    <svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18 18 6M6 6l12 12"/></svg>
                </button>
            </div>

            <nav class="sms-scrollbar flex-1 space-y-1 overflow-y-auto px-3 py-5">
                @foreach($menuItems as $item)
                    @php
                        $active = $item['url'] === '/dashboard'
                            ? request()->is('dashboard') || request()->is('admin/dashboard') || request()->is('student/dashboard') || request()->is('parent/dashboard') || request()->is('teacher/dashboard') || request()->is('super-admin/dashboard')
                            : request()->is(trim($item['url'], '/') . '*');
                        $iconPath = $sectionIcons[$item['section']] ?? $defaultIconPath;
                        $group = $sectionGroups[$item['section']] ?? 'General';
                        $showGroupHeading = $group !== $lastGroup;
                        $lastGroup = $group;
                    @endphp

                    @if($showGroupHeading)
                        <p
                            x-show="!sidebarCollapsed"
                            x-transition:enter="transition-opacity duration-200"
                            x-transition:enter-start="opacity-0"
                            x-transition:enter-end="opacity-100"
                            class="{{ $loop->first ? '' : 'mt-4' }} px-3 pb-1 pt-1 text-[11px] font-bold uppercase tracking-widest text-slate-500"
                        >{{ $group }}</p>
                    @endif

                    
                    <a    href="{{ $item['url'] }}"
                        data-section="{{ $item['section'] }}"
                        title="{{ $item['label'] }}"
                        class="group relative flex items-center gap-3 rounded-lg px-3 py-2.5 text-sm font-semibold transition-all duration-200 {{ $active ? 'bg-[rgb(47,194,219)] text-white shadow-glow' : 'text-slate-300 hover:translate-x-0.5 hover:bg-white/10 hover:text-[rgb(47,194,219)]' }}"
                        :class="[sectionCount('{{ $item['section'] }}') > 0 && !isSectionActive('{{ $item['section'] }}') ? 'animate-pulse-glow ring-1 ring-rose-400/40' : '', sidebarCollapsed ? 'lg:justify-center lg:px-2' : '']"
                    >
                        {{-- Active left indicator --}}
                        <span
                            class="absolute left-0 top-1/2 h-6 w-1 -translate-y-1/2 rounded-r-full bg-cyan-300 shadow-[0_0_8px_2px_rgba(34,211,238,0.6)] transition-opacity duration-200 {{ $active ? 'opacity-100' : 'opacity-0' }}"
                        ></span>

                        <span class="relative grid h-8 w-8 shrink-0 place-items-center rounded-md transition-colors duration-200 {{ $active ? 'bg-cyan-100 text-cyan-700' : 'bg-white/10 text-cyan-200 group-hover:bg-cyan-400/20' }}">
                            <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="{{ $iconPath }}"/>
                            </svg>
                            {{-- Collapsed-mode notification dot --}}
                            <span
                                x-cloak
                                x-show="sidebarCollapsed && sectionCount('{{ $item['section'] }}') > 0 && !isSectionActive('{{ $item['section'] }}')"
                                class="absolute -right-1 -top-1 h-2.5 w-2.5 rounded-full bg-rose-500 ring-2 ring-slate-950"
                            ></span>
                        </span>

                        <span x-show="!sidebarCollapsed" x-transition:enter="transition-opacity duration-200" x-transition:enter-start="opacity-0" x-transition:enter-end="opacity-100" class="min-w-0 flex-1 truncate">{{ $item['label'] }}</span>

                        <span
                            x-cloak
                            x-show="!sidebarCollapsed && sectionCount('{{ $item['section'] }}') > 0 && !isSectionActive('{{ $item['section'] }}')"
                            x-text="sectionCount('{{ $item['section'] }}')"
                            class="grid min-h-5 min-w-5 shrink-0 place-items-center rounded-full bg-rose-500 px-1.5 text-[11px] font-bold text-white shadow-lg"
                        ></span>
                    </a>
                @endforeach
            </nav>

            {{-- Desktop collapse toggle --}}
            <button
                type="button"
                class="hidden items-center justify-center gap-2 border-t border-white/10 px-4 py-3 text-xs font-semibold text-slate-300 transition hover:bg-white/10 hover:text-white focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 lg:flex"
                @click="sidebarCollapsed = !sidebarCollapsed"
                :aria-label="sidebarCollapsed ? 'Expand sidebar' : 'Collapse sidebar'"
            >
                <svg class="h-4 w-4 transition-transform duration-300" :class="sidebarCollapsed ? 'rotate-180' : ''" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7"/>
                </svg>
                <span x-show="!sidebarCollapsed">Collapse</span>
            </button>

            <div class="border-t border-white/10 p-4">
                <div class="flex items-center gap-3 rounded-lg bg-white/10 p-3">
                    <span class="grid h-9 w-9 shrink-0 place-items-center rounded-full bg-cyan-400 text-sm font-bold text-slate-950">{{ str($user?->name)->substr(0, 1)->upper() }}</span>
                    <div x-show="!sidebarCollapsed" x-transition:enter="transition-opacity duration-200" x-transition:enter-start="opacity-0" x-transition:enter-end="opacity-100" class="min-w-0">
                        <p class="text-[11px] uppercase tracking-wide text-cyan-100/70">Signed in as</p>
                        <p class="truncate text-sm font-semibold">{{ $user?->email }}</p>
                    </div>
                </div>
            </div>
        </aside>

        <div class="transition-all duration-300" :class="sidebarCollapsed ? 'lg:pl-20' : 'lg:pl-72'">
            <header class="sticky top-0 z-30 border-b border-white/70 bg-white/86 backdrop-blur-xl dark:border-slate-800 dark:bg-slate-950/82">
                <div class="flex h-20 items-center justify-between gap-3 px-4 sm:px-6 lg:px-8">
                    <div class="flex min-w-0 items-center gap-3">
                        <button type="button" class="rounded-md border border-slate-200 bg-white p-2 text-slate-700 shadow-sm transition hover:border-cyan-300 hover:text-cyan-700 focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 lg:hidden dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200" @click="sidebarOpen = true" aria-label="Open sidebar">
                            <svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 7h16M4 12h16M4 17h16"/></svg>
                        </button>
                        <div class="min-w-0">
                            <p class="text-xs font-semibold uppercase tracking-wide text-cyan-700 dark:text-cyan-300">{{ now()->format('l, M d') }}</p>
                            <h1 class="truncate text-xl font-bold text-slate-950 dark:text-white">{{ $pageTitle }}</h1>
                        </div>
                    </div>

                    {{-- Global search — visual only, no backend wired --}}
                    <div class="relative hidden flex-1 max-w-md md:block" x-data="{ searchOpen: false }" @keydown.escape="searchOpen = false">
                        <div class="relative">
                            <svg class="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-4.35-4.35M17 10a7 7 0 11-14 0 7 7 0 0114 0z"/>
                            </svg>
                            <input
                                type="text"
                                placeholder="Search students, homework, results..."
                                @focus="searchOpen = true"
                                class="w-full rounded-full border border-slate-200 bg-white py-2 pl-9 pr-14 text-sm text-slate-700 shadow-sm transition placeholder:text-slate-400 focus:border-cyan-300 focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200"
                                aria-label="Global search"
                            />
                            <span class="pointer-events-none absolute right-2 top-1/2 -translate-y-1/2 rounded-md border border-slate-200 bg-slate-50 px-1.5 py-0.5 text-[10px] font-semibold text-slate-400 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-500">Ctrl K</span>
                        </div>
                        <div
                            x-cloak
                            x-show="searchOpen"
                            @click.outside="searchOpen = false"
                            x-transition
                            class="absolute left-0 right-0 top-12 rounded-lg border border-slate-200 bg-white p-4 text-center shadow-soft dark:border-slate-800 dark:bg-slate-900"
                        >
                            <svg class="mx-auto h-8 w-8 text-slate-300 dark:text-slate-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21 21l-4.35-4.35M17 10a7 7 0 11-14 0 7 7 0 0114 0z"/>
                            </svg>
                            <p class="mt-2 text-sm font-semibold text-slate-700 dark:text-slate-200">Start typing to search</p>
                            <p class="mt-0.5 text-xs text-slate-400 dark:text-slate-500">Search across students, homework, and results.</p>
                        </div>
                    </div>

                    <div class="flex shrink-0 items-center gap-2 sm:gap-3">
                        <button type="button" class="relative rounded-full border border-slate-200 bg-white p-2 text-slate-700 shadow-sm transition hover:border-cyan-300 hover:text-cyan-700 focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200" @click="showNotifications = !showNotifications" :aria-expanded="showNotifications" aria-label="Notifications">
                            <svg class="h-5 w-5" :class="totalUnread() > 0 ? 'animate-bell' : ''" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.857 17.082a2 2 0 0 1-3.714 0M18 8a6 6 0 1 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9Z"/>
                            </svg>
                            <span x-cloak x-show="totalUnread() > 0" x-text="totalUnread()" class="absolute -right-1 -top-1 grid min-h-5 min-w-5 place-items-center rounded-full bg-rose-500 px-1 text-[11px] font-bold text-white ring-2 ring-white dark:ring-slate-950"></span>
                        </button>
                        <button type="button" class="rounded-full border border-slate-200 bg-white p-2 text-slate-700 shadow-sm transition hover:border-cyan-300 hover:text-cyan-700 focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900 dark:text-slate-200" @click="toggleDark()" aria-label="Toggle dark mode">
                            <svg x-show="!darkMode" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 3v2m0 14v2m9-9h-2M5 12H3m15.364-6.364-1.414 1.414M7.05 16.95l-1.414 1.414m12.728 0-1.414-1.414M7.05 7.05 5.636 5.636M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8Z"/></svg>
                            <svg x-show="darkMode" x-cloak class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79Z"/></svg>
                        </button>
                        <div class="relative" x-data="{ open: false }">
                            <button type="button" class="flex items-center gap-3 rounded-full border border-slate-200 bg-white py-1.5 pl-1.5 pr-3 shadow-sm transition hover:border-cyan-200 focus:outline-none focus-visible:ring-2 focus-visible:ring-cyan-400 dark:border-slate-700 dark:bg-slate-900" @click="open = !open" :aria-expanded="open" aria-label="User menu">
                                <span class="grid h-9 w-9 place-items-center rounded-full bg-slate-950 text-sm font-bold text-white ring-2 ring-cyan-400/40 dark:bg-cyan-400 dark:text-slate-950">{{ str($user?->name)->substr(0, 1)->upper() }}</span>
                                <span class="hidden text-left sm:block">
                                    <span class="block max-w-36 truncate text-sm font-semibold text-slate-900 dark:text-white">{{ $user?->name }}</span>
                                    <span class="block text-xs text-slate-500 dark:text-slate-400">{{ $roleLabel }}</span>
                                </span>
                                <svg class="hidden h-4 w-4 text-slate-400 transition-transform duration-200 sm:block" :class="open ? 'rotate-180' : ''" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/></svg>
                            </button>
                            <div x-cloak x-show="open" @click.outside="open = false" x-transition class="absolute right-0 mt-3 w-64 overflow-hidden rounded-lg border border-slate-200 bg-white shadow-soft dark:border-slate-800 dark:bg-slate-900">
                                <div class="flex items-center gap-3 border-b border-slate-100 bg-slate-50 p-4 dark:border-slate-800 dark:bg-slate-800/40">
                                    <span class="grid h-11 w-11 place-items-center rounded-full bg-slate-950 text-base font-bold text-white dark:bg-cyan-400 dark:text-slate-950">{{ str($user?->name)->substr(0, 1)->upper() }}</span>
                                    <div class="min-w-0">
                                        <p class="truncate text-sm font-semibold text-slate-900 dark:text-white">{{ $user?->name }}</p>
                                        <p class="truncate text-xs text-slate-500 dark:text-slate-400">{{ $user?->email }}</p>
                                        <span class="mt-1 inline-flex items-center rounded-full bg-cyan-50 px-2 py-0.5 text-[10px] font-bold uppercase tracking-wide text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">{{ $roleLabel }}</span>
                                    </div>
                                </div>
                                <div class="p-2">
                                    <a href="{{ route('profile.edit') }}" class="flex items-center gap-2.5 rounded-md px-3 py-2 text-sm font-medium text-slate-700 transition hover:bg-slate-100 dark:text-slate-200 dark:hover:bg-slate-800">
                                        <svg class="h-4 w-4 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15.75 6a3.75 3.75 0 11-7.5 0 3.75 3.75 0 017.5 0zM4.501 20.118a7.5 7.5 0 0114.998 0A17.933 17.933 0 0112 21.75c-2.676 0-5.216-.584-7.499-1.632z"/></svg>
                                        Profile
                                    </a>
                                    <form method="POST" action="{{ route('logout') }}">
                                        @csrf
                                        <button class="mt-1 flex w-full items-center gap-2.5 rounded-md px-3 py-2 text-left text-sm font-semibold text-rose-600 transition hover:bg-rose-50 dark:hover:bg-rose-950/40">
                                            <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15.75 9V5.25A2.25 2.25 0 0013.5 3h-6a2.25 2.25 0 00-2.25 2.25v13.5A2.25 2.25 0 007.5 21h6a2.25 2.25 0 002.25-2.25V15M12 9l3 3m0 0l-3 3m3-3H3"/></svg>
                                            Log Out
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div
                    x-cloak
                    x-show="showNotifications"
                    @click.outside="showNotifications = false"
                    x-transition
                    class="absolute right-4 top-20 w-[min(24rem,calc(100vw-2rem))] overflow-hidden rounded-lg border border-slate-200 bg-white shadow-soft dark:border-slate-800 dark:bg-slate-900"
                >
                    <div class="flex items-center justify-between border-b border-slate-100 px-4 py-3 dark:border-slate-800">
                        <p class="font-bold text-slate-900 dark:text-white">Notifications</p>
                        <span class="sms-badge bg-cyan-50 text-cyan-700 dark:bg-cyan-950 dark:text-cyan-200">Live</span>
                    </div>

                    <div class="sms-scrollbar max-h-80 overflow-y-auto p-2">
                        <template x-if="notificationList().length === 0">
                            <div class="flex flex-col items-center gap-2 px-4 py-8 text-center">
                                <svg class="h-8 w-8 text-slate-300 dark:text-slate-600" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M14.857 17.082a2 2 0 0 1-3.714 0M18 8a6 6 0 1 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9Z"/></svg>
                                <p class="text-sm font-semibold text-slate-600 dark:text-slate-300">You're all caught up</p>
                                <p class="text-xs text-slate-400 dark:text-slate-500">No new notifications right now.</p>
                            </div>
                        </template>
                        <template x-for="item in notificationList()" :key="item.key">
                            <a :href="item.href" class="group flex items-center gap-3 rounded-lg px-3 py-2.5 transition hover:bg-slate-50 dark:hover:bg-slate-800">
                                <span class="grid h-9 w-9 shrink-0 place-items-center rounded-lg bg-cyan-50 text-cyan-700 transition group-hover:bg-cyan-100 dark:bg-cyan-950/60 dark:text-cyan-300">
                                    <template x-if="item.key === 'messages'">
                                        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M21 12c0 4.556-4.03 8.25-9 8.25a9.76 9.76 0 01-2.555-.337A5.97 5.97 0 015.41 20.97 4.48 4.48 0 006.4 18.9c.09-.457-.133-.9-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25z"/></svg>
                                    </template>
                                    <template x-if="item.key === 'homework'">
                                        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M12 6.042A8.97 8.97 0 006 3.75c-1.052 0-2.062.18-3 .512v14.25A8.99 8.99 0 016 18c2.305 0 4.408.867 6 2.292m0-14.25a8.966 8.966 0 016-2.292c1.052 0 2.062.18 3 .512v14.25A8.99 8.99 0 0018 18a8.97 8.97 0 00-6 2.292m0-14.25v14.25"/></svg>
                                    </template>
                                    <template x-if="item.key === 'results'">
                                        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M3 13.125c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v6.75c0 .621-.504 1.125-1.125 1.125h-2.25A1.125 1.125 0 013 19.875v-6.75zM9.75 8.625c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v11.25c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V8.625zM16.5 4.125c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125v15.75c0 .621-.504 1.125-1.125 1.125h-2.25a1.125 1.125 0 01-1.125-1.125V4.125z"/></svg>
                                    </template>
                                    <template x-if="item.key === 'attendance'">
                                        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M6.75 3v2.25M17.25 3v2.25M3 18.75V7.5a2.25 2.25 0 012.25-2.25h13.5A2.25 2.25 0 0121 7.5v11.25m-18 0A2.25 2.25 0 005.25 21h13.5A2.25 2.25 0 0021 18.75m-18 0v-7.5A2.25 2.25 0 015.25 9h13.5A2.25 2.25 0 0121 11.25v7.5m-13.5-3.75l2.25 2.25 4.5-4.5"/></svg>
                                    </template>
                                    <template x-if="!['messages','homework','results','attendance'].includes(item.key)">
                                        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M14.857 17.082a2 2 0 0 1-3.714 0M18 8a6 6 0 1 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9Z"/></svg>
                                    </template>
                                </span>
                                <span class="min-w-0 flex-1">
                                    <span class="block text-sm font-semibold text-slate-800 dark:text-slate-100" x-text="item.label"></span>
                                    <span class="block text-xs text-slate-500 dark:text-slate-400" x-text="item.count > 0 ? 'New activity waiting' : 'All caught up'"></span>
                                </span>
                                <span x-show="item.count > 0" x-text="item.count" class="grid min-h-6 min-w-6 shrink-0 place-items-center rounded-full bg-rose-500 px-2 text-xs font-bold text-white"></span>
                            </a>
                        </template>
                    </div>
                </div>
            </header>

            <main class="sms-page-in px-4 py-6 sm:px-6 lg:px-8">
                @if(session('success'))
                    <div x-data="{ show: true }" x-show="show" x-init="setTimeout(() => show = false, 6000)" x-transition class="sms-alert-success mb-5 flex items-center justify-between gap-4">
                        <span class="flex items-center gap-2">
                            <svg class="h-5 w-5 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12.75l1.75 1.75L15 10.5m5.25 1.5a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                            <span>{{ session('success') }}</span>
                        </span>
                        <button type="button" class="rounded-md p-1 text-emerald-700 transition hover:bg-emerald-100 focus:outline-none focus-visible:ring-2 focus-visible:ring-emerald-400 dark:text-emerald-200 dark:hover:bg-emerald-900/40" @click="show = false" aria-label="Dismiss success message">
                            <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18 18 6M6 6l12 12"/></svg>
                        </button>
                    </div>
                @endif
                @if(session('error'))
                    <div x-data="{ show: true }" x-show="show" x-transition class="sms-alert-error mb-5 flex items-center justify-between gap-4">
                        <span class="flex items-center gap-2">
                            <svg class="h-5 w-5 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v3.75m0 3.75h.008v.008H12v-.008zM21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                            <span>{{ session('error') }}</span>
                        </span>
                        <button type="button" class="rounded-md p-1 text-rose-700 transition hover:bg-rose-100 focus:outline-none focus-visible:ring-2 focus-visible:ring-rose-400 dark:text-rose-200 dark:hover:bg-rose-900/40" @click="show = false" aria-label="Dismiss error message">
                            <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18 18 6M6 6l12 12"/></svg>
                        </button>
                    </div>
                @endif
                @if($errors->any())
                    <div class="sms-alert-error mb-5">
                        <div class="flex items-center gap-2 font-semibold">
                            <svg class="h-5 w-5 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v3.75m0 3.75h.008v.008H12v-.008zM21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                            <span>Please fix the following:</span>
                        </div>
                        <ul class="mt-2 list-disc space-y-1 pl-9 text-sm">
                            @foreach($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                @endif
                @yield('content')
            </main>
        </div>
    </div>
</body>
</html>
