<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class IsAdmin
{
    public function handle($request, Closure $next)
{
    if (auth()->user()->role !== 'admin') {
        return response()->json(['message' => 'Hanya Admin'], 403);
    }
    return $next($request);
}

}
