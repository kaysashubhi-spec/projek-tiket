<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\CategoryController;
use App\Http\Controllers\Api\EventController;
use App\Http\Controllers\Api\TransactionController;
use App\Http\Middleware\IsAdmin;

// Auth
Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {

    Route::post('/logout', [AuthController::class, 'logout']);

    // Categories
    Route::apiResource('categories', CategoryController::class);

    // Events
    Route::apiResource('events', EventController::class);

    // Transactions
    Route::post('/transactions', [TransactionController::class, 'store']);
    Route::get('/transactions', [TransactionController::class, 'index']);
    Route::get('/transactions/history', [TransactionController::class, 'history']);
    
});

Route::middleware(['auth:sanctum', IsAdmin::class])->group(function () {
    Route::patch('/transactions/{id}/status', [TransactionController::class, 'updateStatus']);
    //list user
    Route::get('/users', [App\Http\Controllers\Api\UserController::class, 'index']);
    //events
    Route::apiResource('events', EventController::class)->except(['index','show']);
    Route::patch('/events/{event}', [EventController::class, 'update']);
    Route::delete('/events/{event}', [EventController::class, 'destroy']);
    //category
    Route::patch('/categories/{category}', [CategoryController::class, 'update']);
    Route::delete('/categories/{category}', [CategoryController::class, 'destroy']);
});

