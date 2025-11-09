<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            if (Auth::user()->role !== 'admin') {
                abort(403);
            }
            return $next($request);
        });
    }

    public function index(){
        $user = User::query();

        if(request('search')){
            $user->where('nama', 'like', '%' . request('search') . '%');
        }

        $users = $user->paginate(10);   

        return view('Admin.User.index', compact('users'));
    }

    public function create()
    {
        return view('Admin.User.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'nama'     => 'required|max:255',
            'email'    => 'required|email|unique:users,email',
            'role'     => 'required|in:admin,petugas',
            'password' => 'required|min:6',
        ]);

        // dd($validated);

        $validated['password'] = Hash::make($validated['password']);
        User::create($validated);

        return redirect()->route('user.index')->with('success', 'Data User Berhasil Ditambah');
    }

    public function edit(User $user)
    {
        return view('Admin.User.create', compact('user'));
    }

    public function update(Request $request, User $user)
    {
        $validated = $request->validate([
            'nama'     => 'required|max:255',
            'email'    => ['required', 'email', Rule::unique('users')->ignore($user->id)],
            'role'     => 'required|in:admin,petugas',
            'password' => 'nullable|min:6',
        ]);

        // dd($validated);

        if ($request->filled('password')) {
            $validated['password'] = Hash::make($validated['password']);
        } else {
            unset($validated['password']);
        }

        $user->update($validated);

        return redirect()->route('user.index')->with('success', 'Data User Berhasil Diupdate');
    }

    public function destroy($user){
        $user = User::findOrFail($user);

        if($user){
            $user->delete();
        }

        return redirect()->route('user.index')->with('success', 'Data User Berhasil Dihapus');
    }
}
