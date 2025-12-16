<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function register(Request $request)
    {
        $data = $request->validate([
            'name' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required|confirmed'
        ]);

        $user = User::create([
            'name' => $data['name'],
            'email' => $data['email'],
            'password' => Hash::make($data['password']),
            'role' => 'user'
        ]);

        $token = $user->createToken('api')->plainTextToken;

        return response()->json([
            'meta' => [
                'code' => 201,
                'status' => 'success',
                'message' => 'User registered'
            ],
            'data' => [
                'token' => $token
            ]
        ], 201);
    }

   public function login(Request $request)
{
    $request->validate([
        'email' => 'required|email',
        'password' => 'required'
    ]);

    $user = User::where('email', $request->email)->first();

    if (!$user || !Hash::check($request->password, $user->password)) {
        return response()->json([
            'meta' => [
                'code' => 401,
                'status' => 'error',
                'message' => 'Invalid credentials'
            ]
        ], 401);
    }

    $user->last_login_at = now();
    $user->save();

    $token = $user->createToken('api')->plainTextToken;

    return response()->json([
        'meta' => [
            'code' => 200,
            'status' => 'success',
            'message' => 'Login success'
        ],
        'data' => [
            'token' => $token,
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
                'role' => $user->role,
                'last_login_at' => $user->last_login_at
            ]
        ]
    ]);
}


    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Logout success'
            ]
        ]);
    }
}