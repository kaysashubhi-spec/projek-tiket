<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Transaction;
use App\Models\Event;

class TransactionController extends Controller
{
    public function index(Request $request)
    {
        $transactions = Transaction::with(['event', 'user'])
            ->where('user_id', $request->user()->id)
            ->get();

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Transaction list'
            ],
            'data' => $transactions
        ]);
    }

    public function store(Request $request)
{
    $request->validate([
        'event_id' => 'required|exists:events,id',
        'quantity' => 'required|integer|min:1',
    ]);

    $event = Event::findOrFail($request->event_id);

    $transaction = Transaction::create([
        'user_id' => auth()->id(),
        'event_id' => $event->id,
        'quantity' => $request->quantity,
        'total_price' => $event->price * $request->quantity,
        'status' => 'pending',
        'transaction_date' => now(),
    ]);

    return response()->json([
        'message' => 'Transaction created successfully',
        'data' => $transaction
    ], 201);
}


    public function updateStatus(Request $request, $id)
{
    $transaction = Transaction::find($id);

    if (!$transaction) {
        return response()->json(['message' => 'Transaction not found'], 404);
    }

    // Misal hanya admin yang bisa update status
    if (auth()->user()->role !== 'admin') {
        return response()->json(['message' => 'Hanya Admin'], 403);
    }

    $transaction->status = $request->status; // e.g. "success"
    $transaction->save();

    return response()->json([
        'message' => 'Transaction updated',
        'data' => $transaction
    ]);
}

public function history(Request $request)
{

    $transactions = $request->user()->transactions()->with('event')->orderBy('created_at', 'desc')->get();

    return response()->json([
        'meta' => [
            'code' => 200,
            'status' => 'success',
            'message' => 'Your transaction history'
        ],
        'data' => $transactions
    ]);
}

}
