<?php

namespace App\Http\Controllers;

use App\Models\Keperluan;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class BukuTamuController extends Controller
{
    public function index(){
        return view('buku_tamu');
    }

    public function daftar(){
        $keperluan = Keperluan::query();

        if(request('search')){
            $keperluan->where('nama', 'like', '%' . request('search') . '%');
        }
        $keperluans = $keperluan->paginate(20);

        return view('daftar_tamu', compact('keperluans'));
    }

    public function buku(){
        return view('buku_keperluan');
    }

    public function store(Request $request)
    {
        // Bersihkan input nomor HP dari spasi/strip
        $request->merge([
            'hp' => preg_replace('/[^0-9\+]/', '', $request->hp),
        ]);
    
        $request->validate([
            'nama'      => 'required|string|max:255',
            'hp'        => ['required', 'regex:/^(\+62|62|0)8[1-9][0-9]{7,11}$/'],
            'instansi'  => 'required|string|max:255',
            'keperluan' => 'required',
            'captcha'   => 'required|captcha',
        ], 
        [
            'nama.required' => 'Nama wajib diisi.',
            'hp.required' => 'Nomor HP wajib diisi.',
            'hp.regex' => 'Format nomor HP tidak valid. Gunakan format +62 atau 08.',
            'instansi.required' => 'Instansi wajib diisi.',
            'keperluan.required' => 'Keperluan wajib diisi.',
            'captcha.required' => 'Captcha wajib diisi.',
            'captcha.captcha' => 'Captcha tidak cocok.',
        ]);
    
        Keperluan::create([
            'nama'      => $request->nama,
            'hp'        => $request->hp,
            'instansi'  => $request->instansi,
            'keperluan' => $request->keperluan,
        ]);
    
        return redirect()->route('buku')->with('success', 'Keperluan Anda Telah Tersampaikan. Terima Kasih!');
    }

    public function reloadCaptcha(){
        return response()->json(['captcha' => captcha_src('math')]);
    }
    
}
