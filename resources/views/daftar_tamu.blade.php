@extends('Layout.buku')

@section('content')
<div class="min-vh-100 d-flex flex-column justify-content-center">
  <section class="contact section flex-grow-1 d-flex flex-column justify-content-center">
    <div class="container" data-aos="fade-up" data-aos-delay="100">

      <form action="{{ route('daftar') }}" method="GET" class="mb-3 d-flex gap-2">
        <input type="text" name="search" placeholder="Cari Nama Tamu..." value="{{ request('search') }}">
        <button type="submit" class="btn btn-primary"><i class="bi bi-search">Cari</i></button>
      </form>

      <table class="text-center">
        <thead>
          <tr>
            <th>No</th>
            <th>Nama</th>
            <th>Tanggal</th>
          </tr>
        </thead>
        <tbody>
        @forelse ($keperluans as $item)
            <tr>
                <td>{{ ($keperluans->currentPage() - 1) * $keperluans->perPage() + $loop->iteration }}</td>
                <td>{{ $item->nama }}</td>
                <td>{{ $item->created_at->format('d M Y H:i') }}</td>
            </tr>
        @empty
            <tr>
                <td colspan="3" class="text-center">
                <p class="my-3">Tamu Yang Anda Cari Tidak Terdaftar!</p>
                </td>
            </tr>
        @endforelse
        </tbody>
      </table>

      <div class="custom-pagination">
        {{ $keperluans->links('vendor.pagination.custom') }}
      </div>
    </div>
  </section>
</div>
@endsection
