<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Keperluan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class TamuController extends Controller
{
    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            if (!in_array(Auth::user()->role, ['admin', 'petugas'])) {
                abort(403);
            }
            return $next($request);
        });
    }

    public function index(){
        $keperluan = Keperluan::query();

        if(request('search')){
            $keperluan->where('nama', 'like', '%' . request('search') . '%');
        }

        $keperluans = $keperluan->paginate(10);

        return view('Admin.Tamu.index', compact('keperluans'));
    }

    public function show($id){
        $keperluans = Keperluan::findOrFail($id);

        return view('Admin.Tamu.show', compact('keperluans'));
    }

    public function print($id){
        $keperluans = Keperluan::findOrFail($id);

        return view('Admin.Tamu.print', compact('keperluans'));
    }

    public function destroy($id){
        if(Auth::user()->role !== 'admin'){
            abort(403);
        }

        $keperluan = Keperluan::findOrFail($id);

        if ($keperluan) {
            $keperluan->delete();
        }

        return redirect()->route('tamu.index')->with('success', 'Data tamu berhasil di hapus');
    }
}
