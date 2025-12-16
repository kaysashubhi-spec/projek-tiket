<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Category;

class CategoryController extends Controller
{
    public function index()
    {
        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Category list'
            ],
            'data' => Category::all()
        ]);
    }

    public function store(Request $request)
    {
        $request->validate(['name' => 'required']);

        $category = Category::create($request->only('name'));

        return response()->json([
            'meta' => [
                'code' => 201,
                'status' => 'success',
                'message' => 'Category created'
            ],
            'data' => $category
        ], 201);
    }

    public function show(Category $category)
    {
        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Category detail'
            ],
            'data' => $category
        ]);
    }

    public function update(Request $request, Category $category)
    {
        $request->validate(['name' => 'required']);
        $category->update($request->only('name'));

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Category updated'
            ],
            'data' => $category
        ]);
    }

    public function destroy(Category $category)
    {
        $category->delete();

        return response()->json([
            'meta' => [
                'code' => 200,
                'status' => 'success',
                'message' => 'Category deleted'
            ]
        ]);
    }
}
