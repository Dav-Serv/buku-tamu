<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Keperluan;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DashboardController extends Controller
{
    public function index(){
        if(!in_array(Auth::user()->role, ['admin', 'petugas'])){
            abort(401);
        }

        $keperluans = Keperluan::count();
        $users      = User::count();
        return view('Admin.dashboard', compact('keperluans', 'users'));
    }
}
