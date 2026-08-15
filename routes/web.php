<?php

use App\Http\Controllers\Admin\AttendanceController as AdminAttendanceController;
use App\Http\Controllers\Admin\DashboardController as AdminDashboardController;
use App\Http\Controllers\Admin\FeeController as AdminFeeController;
use App\Http\Controllers\Admin\ReceiptController as AdminReceiptController;
use App\Http\Controllers\Admin\HomeworkController as AdminHomeworkController;
use App\Http\Controllers\Admin\StudentController;
use App\Http\Controllers\Admin\TeacherController;
use App\Http\Controllers\Admin\TestMarkController;
use App\Http\Controllers\Admin\TimetableController as AdminTimetableController;
use App\Http\Controllers\ChatbotController;
use App\Http\Controllers\ChatController;
use App\Http\Controllers\NoticeController;
use App\Http\Controllers\NotificationController;
use App\Http\Controllers\Parent\FeeController as ParentFeeController;
use App\Http\Controllers\Parent\FeeReceiptController as ParentFeeReceiptController;
use App\Http\Controllers\Parent\MonthlyPlannerController as ParentMonthlyPlannerController;
use App\Http\Controllers\Parent\ParentController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\Student\DashboardController as StudentDashboardController;
use App\Http\Controllers\Student\MonthlyPlannerController as StudentMonthlyPlannerController;
use App\Http\Controllers\SupportTicketController;
use App\Http\Controllers\SuperAdmin\DashboardController as SuperAdminDashboardController;
use App\Http\Controllers\SuperAdmin\ReceiptVerificationController;
use App\Http\Controllers\Teacher\AttendanceController as TeacherAttendanceController;
use App\Http\Controllers\Teacher\DashboardController as TeacherDashboardController;
use App\Http\Controllers\Teacher\FeeStatusController as TeacherFeeStatusController;
use App\Http\Controllers\Teacher\HomeworkController as TeacherHomeworkController;
use App\Http\Controllers\Teacher\MonthlyPlannerController as TeacherMonthlyPlannerController;
use App\Http\Controllers\Teacher\ResultController as TeacherResultController;
use App\Http\Controllers\TimetableController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;

Route::get('/', fn () => view('home'));

Route::get('/dashboard', function () {
    $user = Auth::user();

    if ($user->hasRole('super_admin')) {
        return redirect('/super-admin/dashboard');
    }

    if ($user->hasRole('admin')) {
        return redirect('/admin/dashboard');
    }

    if ($user->hasRole('teacher')) {
        return redirect('/teacher/dashboard');
    }

    if ($user->hasRole('parent')) {
        return redirect('/parent/dashboard');
    }

    if ($user->hasRole('student')) {
        return redirect('/student/dashboard');
    }

    return 'No role assigned';
})->middleware(['auth'])->name('dashboard');

Route::middleware(['auth', 'role:admin|super_admin'])->group(function () {
    Route::get('/admin/dashboard', [AdminDashboardController::class, 'index']);

    Route::get('/attendance', [AdminAttendanceController::class, 'create']);
    Route::post('/attendance', [AdminAttendanceController::class, 'store']);

    Route::get('/add-student', [StudentController::class, 'create']);
    Route::post('/add-student', [StudentController::class, 'store']);
    Route::get('/students', [StudentController::class, 'index']);
    Route::delete('/students/{id}', [StudentController::class, 'destroy']);
    Route::get('/students/{id}/edit', [StudentController::class, 'edit']);
    Route::put('/students/{id}', [StudentController::class, 'update']);

    Route::get('/add-homework', [AdminHomeworkController::class, 'create']);
    Route::post('/add-homework', [AdminHomeworkController::class, 'store']);

    Route::get('/add-test-mark', [TestMarkController::class, 'create']);
    Route::post('/add-test-mark', [TestMarkController::class, 'store']);
    Route::get('/test-marks', [TestMarkController::class, 'index']);
    Route::get('/test-marks/{id}/edit', [TestMarkController::class, 'edit']);
    Route::put('/test-marks/{id}', [TestMarkController::class, 'update']);
    Route::delete('/test-marks/{id}', [TestMarkController::class, 'destroy']);

    Route::get('/teachers', [TeacherController::class, 'index']);
    Route::get('/add-teacher', [TeacherController::class, 'create']);
    Route::post('/add-teacher', [TeacherController::class, 'store']);
    Route::get('/teachers/{id}/edit', [TeacherController::class, 'edit']);
    Route::put('/teachers/{id}', [TeacherController::class, 'update']);
    Route::delete('/teachers/{id}', [TeacherController::class, 'destroy']);

    Route::get('/fees', [AdminFeeController::class, 'index']);
    Route::get('/fees/generate', [AdminFeeController::class, 'create']);
    Route::post('/fees/generate', [AdminFeeController::class, 'store']);
    Route::patch('/fees/{fee}/paid', [AdminFeeController::class, 'markPaid']);
    Route::patch('/fees/{fee}/unpaid', [AdminFeeController::class, 'markUnpaid']);
    Route::get('/fees/defaulters', [AdminFeeController::class, 'defaulters']);
    Route::get('/fees/summary', [AdminFeeController::class, 'summary']);
    Route::get('/receipts', [AdminReceiptController::class, 'index']);

    Route::get('/admin/timetable', [AdminTimetableController::class, 'index']);
    Route::get('/admin/timetable/create', [AdminTimetableController::class, 'create']);
    Route::post('/admin/timetable', [AdminTimetableController::class, 'store']);
    Route::get('/admin/timetable/substitute', [AdminTimetableController::class, 'substituteForm']);
    Route::post('/admin/timetable/substitute', [AdminTimetableController::class, 'storeSubstitute']);
    Route::get('/admin/timetable/{entry}/edit', [AdminTimetableController::class, 'edit']);
    Route::put('/admin/timetable/{entry}', [AdminTimetableController::class, 'update']);
    Route::delete('/admin/timetable/{entry}', [AdminTimetableController::class, 'destroy']);
});

Route::middleware(['auth', 'role:teacher'])->group(function () {
    Route::get('/teacher/dashboard', [TeacherDashboardController::class, 'index'])->name('teacher.dashboard');
    Route::get('/teacher/students', [TeacherDashboardController::class, 'students']);
    Route::get('/teacher/attendance', [TeacherAttendanceController::class, 'index']);
    Route::post('/teacher/attendance', [TeacherAttendanceController::class, 'store']);
    Route::get('/teacher/homework', [TeacherHomeworkController::class, 'index']);
    Route::post('/teacher/homework', [TeacherHomeworkController::class, 'store']);
    Route::get('/teacher/marks', [TeacherResultController::class, 'index']);
    Route::post('/teacher/marks', [TeacherResultController::class, 'store']);
    Route::get('/teacher/timetable', [TimetableController::class, 'assigned']);
    Route::get('/teacher/fees', [TeacherFeeStatusController::class, 'index']);
    Route::get('/teacher/monthly-planners', [TeacherMonthlyPlannerController::class, 'index']);
    Route::get('/teacher/monthly-planners/create', [TeacherMonthlyPlannerController::class, 'create']);
    Route::post('/teacher/monthly-planners', [TeacherMonthlyPlannerController::class, 'store']);
    Route::get('/teacher/monthly-planners/{monthlyPlanner}', [TeacherMonthlyPlannerController::class, 'show']);
    Route::get('/teacher/monthly-planners/{monthlyPlanner}/edit', [TeacherMonthlyPlannerController::class, 'edit']);
    Route::put('/teacher/monthly-planners/{monthlyPlanner}', [TeacherMonthlyPlannerController::class, 'update']);
    Route::delete('/teacher/monthly-planners/{monthlyPlanner}', [TeacherMonthlyPlannerController::class, 'destroy']);
    Route::post('/teacher/monthly-planners/{monthlyPlanner}/copy-previous', [TeacherMonthlyPlannerController::class, 'copyPrevious']);
    Route::get('/teacher/monthly-planners/{monthlyPlanner}/print', [TeacherMonthlyPlannerController::class, 'print']);
    Route::get('/teacher/monthly-planners/{monthlyPlanner}/export', [TeacherMonthlyPlannerController::class, 'export']);
});

Route::middleware(['auth', 'role:student'])->group(function () {
    Route::get('/student/dashboard', [StudentDashboardController::class, 'index']);
    Route::get('/student/attendance', [StudentDashboardController::class, 'attendance']);
    Route::get('/student/homework', [StudentDashboardController::class, 'homework']);
    Route::get('/student/results', [StudentDashboardController::class, 'results']);
    Route::get('/student/timetable', [TimetableController::class, 'assigned']);
    Route::get('/student/monthly-planners', [StudentMonthlyPlannerController::class, 'index']);
    Route::get('/student/monthly-planners/{monthlyPlanner}', [StudentMonthlyPlannerController::class, 'show']);
});

Route::middleware(['auth', 'role:parent'])->group(function () {
    Route::get('/parent/dashboard', [ParentController::class, 'dashboard']);
    Route::get('/parent/link-student', fn () => view('parent.link-student'));
    Route::post('/parent/link-student', [ParentController::class, 'linkStudent']);
    Route::get('/parent/student/{id}/attendance', [ParentController::class, 'attendance']);
    Route::get('/parent/attendance', [ParentController::class, 'myAttendance']);
    Route::get('/parent/student/{id}/homework', [ParentController::class, 'homework']);
    Route::get('/parent/homework', [ParentController::class, 'childHomework']);
    Route::get('/parent/results', [ParentController::class, 'childResults']);
    Route::get('/parent/fees', [ParentFeeController::class, 'index']);
    Route::post('/parent/fees/{fee}/receipts', [ParentFeeReceiptController::class, 'store']);
    Route::get('/parent/monthly-planners', [ParentMonthlyPlannerController::class, 'index']);
    Route::get('/parent/monthly-planners/{monthlyPlanner}', [ParentMonthlyPlannerController::class, 'show']);
});

Route::middleware(['auth', 'role:admin|super_admin|teacher'])->group(function () {
    Route::get('/notices/create', [NoticeController::class, 'create']);
    Route::post('/notices', [NoticeController::class, 'store']);
    Route::delete('/notices/{notice}', [NoticeController::class, 'destroy']);
});

Route::middleware(['auth'])->group(function () {
    Route::get('/notices', [NoticeController::class, 'index']);
    Route::get('/chatbot', [ChatbotController::class, 'index']);
    Route::get('/chatbot/ask', fn () => redirect('/chatbot'));
    Route::post('/chatbot/ask', [ChatbotController::class, 'ask']);
    Route::get('/receipts/{receipt}', [AdminReceiptController::class, 'show']);
    Route::get('/receipts/{receipt}/download', [AdminReceiptController::class, 'download']);

    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    Route::get('/notifications', [NotificationController::class, 'index']);
    Route::get('/notifications/unread', [NotificationController::class, 'unread']);
    Route::patch('/notifications/read-all', [NotificationController::class, 'markAllRead']);
    Route::patch('/notifications/{id}/read', [NotificationController::class, 'markRead']);
});

Route::middleware(['auth', 'role:student|teacher|parent'])->group(function () {
    Route::get('/chat', [ChatController::class, 'index']);
    Route::post('/chat/start', [ChatController::class, 'start']);
    Route::get('/chat/{conversation}', [ChatController::class, 'show']);
    Route::post('/chat/{conversation}/messages', [ChatController::class, 'store']);
    Route::get('/chat/{conversation}/messages.json', [ChatController::class, 'messages']);
});

Route::middleware(['auth', 'role:admin|super_admin|teacher'])->group(function () {
    Route::get('/tickets', [SupportTicketController::class, 'index']);
    Route::get('/tickets/{ticket}', [SupportTicketController::class, 'show']);
    Route::patch('/tickets/{ticket}', [SupportTicketController::class, 'update']);
});

Route::middleware(['auth', 'role:super_admin'])->group(function () {
    Route::get('/super-admin/dashboard', [SuperAdminDashboardController::class, 'index']);
    Route::get('/super-admin/users', [SuperAdminDashboardController::class, 'users']);
    Route::patch('/super-admin/users/{user}/block', [SuperAdminDashboardController::class, 'block']);
    Route::patch('/super-admin/users/{user}/unblock', [SuperAdminDashboardController::class, 'unblock']);
    Route::patch('/super-admin/users/{user}/suspend', [SuperAdminDashboardController::class, 'suspend']);
    Route::delete('/super-admin/users/{user}', [SuperAdminDashboardController::class, 'destroy']);
    Route::get('/super-admin/activity-logs', [SuperAdminDashboardController::class, 'activityLogs']);
    Route::get('/super-admin/chatbot-conversations', [SuperAdminDashboardController::class, 'chatbotConversations']);
    Route::get('/super-admin/tickets', [SuperAdminDashboardController::class, 'tickets']);
    Route::get('/super-admin/receipts', [ReceiptVerificationController::class, 'index']);
    Route::patch('/super-admin/receipts/{receipt}/approve', [ReceiptVerificationController::class, 'approve']);
    Route::patch('/super-admin/receipts/{receipt}/reject', [ReceiptVerificationController::class, 'reject']);
});

Route::get('/games', function () {
    return view('games.index');
})->name('games.index');
require __DIR__ . '/auth.php';
