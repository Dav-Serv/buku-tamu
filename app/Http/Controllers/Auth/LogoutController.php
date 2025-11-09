<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LogoutController extends Controller
{
    public function logout(Request $request){
        if (!Auth::check()) {
            return redirect()->route('login')->with('failed', 'Anda belum login!');
        }
    
        try {
            Auth::logout();
    
            $request->session()->invalidate();
            $request->session()->regenerateToken();
    
            return redirect()->route('index')->with('success', 'Berhasil logout!');
        } catch (\Exception $e) {
            return redirect()->back()->with('failed', 'Gagal logout: ' . $e->getMessage());
        }
    }
}
