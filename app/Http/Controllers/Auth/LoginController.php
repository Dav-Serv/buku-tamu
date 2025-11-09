<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class LoginController extends Controller
{
    public function index(){
        return view('Auth.login');
    }

    public function login(Request $request){
        $validator = Validator::make($request->all(),[
            'email'     => 'required|email|exists:users,email',
            'password'  => 'required|min:6',
        ]);

        if($validator->fails()) return redirect()->back()->withInput()->withErrors($validator)->with('error', 'Gagal Login, Silahkan coba lagi!');

        $credentials = $validator->validated();

        if(Auth::attempt(($credentials))){
            $request->session()->regenerate();
            return redirect()->route('dashboard')->with('success', 'Anda Berhasil Log In!');
        }else{
            return redirect()->route('login')->with('error','Email Atau Password Salah');
        }
    }
}
