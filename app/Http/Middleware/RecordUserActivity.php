<?php

namespace App\Http\Middleware;

use App\Models\ActivityLog;
use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

class RecordUserActivity
{
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        if (
            Auth::check()
            && !$request->expectsJson()
            && !$request->is('super-admin/activity-logs*')
            && !$request->is('chat/*/messages.json')
        ) {
            ActivityLog::record(
                Auth::user(),
                strtolower($request->method()) . '_request',
                $request->path(),
                [
                    'status' => $response->getStatusCode(),
                ]
            );
        }

        return $response;
    }
}
