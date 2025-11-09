<?php

use App\Http\Controllers\Admin\{
    DashboardController,
    TamuController,
    UserController,
};
use App\Http\Controllers\Auth\{
    LoginController,
    LogoutController,
    RegisterController,
};
use App\Http\Controllers\BukuTamuController;
use Illuminate\Support\Facades\Route;

// buku tamu
Route::Get('/', [BukuTamuController::class, 'index'])->name('index');
Route::Get('/daftar-tamu', [BukuTamuController::class, 'daftar'])->name('daftar');
Route::Get('/buku-tamu', [BukuTamuController::class, 'buku'])->name('buku');
Route::Post('/keperluan-tamu', [BukuTamuController::class, 'store'])->name('store');
Route::Get('/reload-captcha', [BukuTamuController::class, 'reloadCaptcha']);

// Auth
Route::Get('/login', [LoginController::class, 'index'])->name('login');
Route::Post('/login-proses', [LoginController::class, 'login'])->name('login-proses');
Route::Get('/register', [RegisterController::class, 'index'])->name('register');
Route::Post('/register-proses', [RegisterController::class, 'register'])->name('register-proses');
Route::Post('/logout', [LogoutController::class, 'logout'])->name('logout');

Route::Group(['middleware' => ['auth']], function(){
    Route::Get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

    Route::Resource('/user', UserController::class);    
    
    Route::Resource('/tamu', TamuController::class);
    Route::get('/tamu/{id}/print', [TamuController::class, 'print'])->name('tamu.print');
});