@extends('Layout.main')
@section('content')
 <!-- Content Wrapper. Contains page content -->
 <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Detail Keperluan Tamu</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><a href="{{ route('tamu.index') }}">Home</a></li>
              <li class="breadcrumb-item active">Detail Keperluan</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">

        <!-- Default box -->
        <div class="card">
          <div class="card-header">
            <h3 class="card-title">Keperluan Tamu</h3>
  
          </div>
          <div class="card-body">
            <div class="row">
              <div class="col-12 col-md-12 col-lg-8 order-2 order-md-1">
                <div class="row">
                  <div class="col-12">
                    <h4>Keperluan</h4>
                      <div class="post">
                          <span class="username">
                            Pengirim: <a href="#">{{ $keperluans->nama }}</a>,
                          </span>
                          <span class="description">Dikirim: {{ $keperluans->created_at->format('d M Y H:i') }}</span>
                        </div>
                        <hr>
                        <!-- /.user-block -->
                        <p>
                          {{ $keperluans->keperluan }}
                        </p>
                      </div>
                <div class="card-body" id="printArea">
                    <a href="{{ route('tamu.print', $keperluans->id) }}" target="_blank" class="btn btn-sm btn-primary">
                        Print
                    </a>                    
                </div>
              </div>
            </div>
          </div>
          <!-- /.card-body -->
        </div>
        <!-- /.card -->
  
      </section>
      <!-- /.content -->
    </div>
    <!-- /.content-wrapper -->
@endsection
