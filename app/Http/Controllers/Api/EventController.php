<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Event;

class EventController extends Controller
{
    public function index(Request $request)
    {
        $query = Event::query();

        // Filter category
        if ($request->has('category')) {
            $query->where('category_id', $request->query('category'));
        }

        // Filter title
        if ($request->has('title')) {
            $query->where('title', 'like', '%' . $request->query('title') . '%');
        }

        // Filter location
        if ($request->has('location')) {
            $query->where('location', 'like', '%' . $request->query('location') . '%');
        }

        // Filter date
        if ($request->has('date')) {
            $query->whereDate('date', $request->query('date'));
        }

        $events = $query->with('category')->get();

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Event list'
            ],
            'data' => $events
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'category_id' => 'required|exists:categories,id',
            'title' => 'required|string',
            'description' => 'required|string',
            'location' => 'required|string',
            'date' => 'required|date',
            'price' => 'required|numeric',
            'image_url' => 'nullable|string'
        ]);

        $event = Event::create($data);
        $event->load('category');

        return response()->json([
            'meta' => [
                'code' => 201,
                'status' => 'success',
                'message' => 'Event created'
            ],
            'data' => $event
        ], 201);
    }

    public function show(Event $event)
    {
        $event->load('category');

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Event detail'
            ],
            'data' => $event
        ]);
    }

    public function update(Request $request, Event $event)
    {
        $data = $request->validate([
            'category_id' => 'sometimes|exists:categories,id',
            'title' => 'sometimes|string',
            'description' => 'sometimes|string',
            'location' => 'sometimes|string',
            'date' => 'sometimes|date',
            'price' => 'sometimes|numeric',
            'image_url' => 'nullable|string'
        ]);

        if (empty($data)) {
            return response()->json([
                'meta' => [
                    'code' => 400,
                    'status' => 'error',
                    'message' => 'Update gagal, data kosong'
                ]
            ], 400);
        }
        


        $event->update($data);
        $event->load('category');

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Event updated'
            ],
            'data' => $event
        ]);
    }

    public function destroy(Event $event)
    {
        $event->delete();

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Event deleted'
            ]
        ]);
    }
}
