@extends('Layout.main')
@section('content')
<div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <div class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1 class="m-0">User</h1>
          </div><!-- /.col -->
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><a href="{{ route('user.index') }}">Home</a></li>
              <li class="breadcrumb-item active">Data User</li>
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
            <a href="{{ route('user.create') }}" class="btn btn-primary mb-3">Tambah</a>
            <div class="card">
              <div class="card-header">

                <div class="card-tools">
                  <form action="{{ route('user.index') }}">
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
                      <th>Email</th>
                      <th>Role</th>
                      <th width="5px">Action</th>
                    </tr>
                  </thead>
                  <tbody>
                    @foreach($users as $u)
                    <tr>
                      <td>{{ $loop->iteration }}</td>
                      <td>{{ $u->nama }}</td>
                      <td>{{ $u->email }}</td>
                      @if($u->role == 'admin')
                      <td><span class="badge badge-primary">{{ $u->role }}</span></td>
                      @elseif($u->role == 'petugas')
                      <td><span class="badge badge-success">{{ $u->role }}</span></td>
                      @endif
                      <td>
                        <div class="btn-group">
                          <a href="{{ route('user.edit',['user' => $u->id]) }}" class="btn btn-info"><i class="fas fa-pen"></i>Edit</a>
                          <form action="{{ route('user.destroy', ['user' => $u->id]) }}" id="hapus-form-{{ $u->id }}" method="POST">
                            @csrf
                            @method('delete')
                            <button type="button" class="btn btn-danger"  onclick="confirmHapus({{ $u->id }})"><i class="fas fa-trash">Hapus</i></button>
                          </form>
                        </div>
                      </td>
                    </tr>
                        <!-- /.modal-content -->
                        </div>
                        <!-- /.modal-dialog -->
                    </div>
                    <!-- /.modal -->
                    @endforeach
                  </tbody>
                </table>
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
            title: 'Yakin ingin hapus user?',
            text: "Anda akan menghapus data user ini!.",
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

    @if($message = Session::get('error'))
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