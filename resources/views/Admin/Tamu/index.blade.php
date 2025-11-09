@extends('Layout.main')
@section('content')
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <div class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1 class="m-0">Tamu</h1>
          </div><!-- /.col -->
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><a href="{{ route('tamu.index') }}">Home</a></li>
              <li class="breadcrumb-item active">Data Tamu</li>
            </ol>
          </div><!-- /.col -->
        </div><!-- /.row -->
      </div><!-- /.container-fluid -->
    </div>
    <!-- /.content-header -->

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
      <div class="row">
          <div class="col-12">
            <div class="card">
              <div class="card-header">
                <h3 class="card-title">Responsive Hover Table</h3>

                <div class="card-tools">
                  <form action="{{ route('tamu.index') }}">
                  <div class="input-group input-group-sm" style="width: 150px;">
                    <input type="text" name="search" class="form-control float-right" placeholder="Search">

                    <div class="input-group-append">
                      <button type="submit" class="btn btn-default">
                        <i class="fas fa-search"></i>
                      </button>
                    </div>
                  </div>
                </form>
                </div>
              </div>
              <!-- /.card-header -->
              <div class="card-body table-responsive p-0">
                <table class="table table-hover text-nowrap">
                  <thead>
                    <tr>
                      <th>No</th>
                      <th>Nama</th>
                      <th>Telephone</th>
                      <th>Instansi</th>
                      <th width="5px">Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    @foreach($keperluans as $k)
                    <tr>
                      <td>{{ $loop->iteration }}</td>
                      <td>{{ $k->nama }}</td>
                      <td>{{ $k->hp }}</td>
                      <td>{{ $k->instansi }}</td>
                      <td>
                        <div class="btn-group">
                          <a href="{{ route('tamu.show', $k->id) }}" class="btn btn-info"><i class="fas fa-book"></i>Lihat Keperluan</a>
                          @if (Auth::user()->role == 'admin')
                            <form action="{{ route('tamu.destroy', $k->id) }}" id="hapus-form-{{ $k->id }}" method="POST">
                              @csrf
                              @method('delete')
                              <button type="button" class="btn btn-danger"  onclick="confirmHapus({{ $k->id }})"><i class="fas fa-trash">Hapus</i></button>
                            </form>
                          @endif
                        </div>
                      </td>
                    </tr>
                    
                    <!-- /.modal -->
                    @endforeach
                  </tbody>
                </table>
                {{ $keperluans->links('pagination::bootstrap-5') }}
              </div>
              <!-- /.card-body -->
            </div>
            <!-- /.card -->
          </div>
        </div>
        <!-- /.row (main row) -->
      </div><!-- /.container-fluid -->
    </section>
    <!-- /.content -->
  </div>

  <script>
    function confirmHapus(id) {
        Swal.fire({
            title: 'Yakin ingin hapus tamu?',
            text: "Anda akan menghapus data tamu ini!.",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Ya, hapus',
            cancelButtonText: 'Batal'
        }).then((result) => {
            if (result.isConfirmed) {
                document.getElementById('hapus-form-' + id).submit();
            }
        });
      }
  </script>

  <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>

    @if($message = Session::get('failed'))
        <script>
            swal("Error!", "{{ $message }}", "error");
        </script>
    @endif

    @if($message = Session::get('success'))
        <script>
            swal("Thanks!", "{{ $message }}", "success");
        </script>
    @endif
@endsection