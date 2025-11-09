@extends('Layout.buku')
@section('content')
    <!-- home Section -->
    <section id="home" class="hero section">
      <div class="container">
        <div class="row">
          <div class="col-lg-7 content-col" data-aos="fade-up">
            <div class="content">
              <div class="agency-name">
                <h5>Program</h5>
              </div>

              <div class="main-heading">
                <h1>Buku Tamu</h1>
              </div>

              <div class="divider"></div>

              <div class="description">
                <p>Ini adalah program Buku Tamu SMK Muhammadiyah 1 Bambanglipuro yang dibuat oleh siswa SMK Muhammadiyah 1 Bambanglipuro untuk mempermudahkan penyampaian Keperluan Anda. Silahkan Sampaikan Keperluan Anda dengan Mengisi Form Di Menu Buku Tamu.</p>
              </div>

              <div class="cta-button">
                <a href="{{ route('buku') }}" class="btn">
                  <span>Sampaikan Keperluan</span>
                  <i class="bi bi-arrow-right"></i>
                </a>
              </div>
            </div>
          </div>

          <div class="col-lg-5" data-aos="zoom-out">
            <div class="visual-content">
              <div class="fluid-shape">
                <img src="{{ asset('assets/img/mbali2.svg') }}" alt="Logo Smk Muhammadiyah 1 Bambanglipuro" class="fluid-img">
              </div>

            </div>
          </div>
        </div>
      </div>
    </section><!-- /Hero Section -->

    <section class="contact section">
      
      <!-- Section Title -->
      <div class="container section-title" data-aos="fade-up">
        <h2>Pelayanan</h2>
        <div><span>Let's</span> <span class="description-title">Connect</span></div>
      </div><!-- End Section Title -->

    <div class="container" data-aos="fade-up" data-aos-delay="100">

        <!-- Contact Info Boxes -->
        <div class="row gy-4 mb-5">
          <div class="col-lg-3" data-aos="fade-up" data-aos-delay="100">
            <div class="contact-info-box">
              <div class="icon-box">
                <i class="bi bi-geo-alt"></i>
              </div>
              <div class="info-content">
                <h4>Alamat</h4>
                <p>Jl. Samas Km 2,3 Kanutan Sumbermulyo Bambanglipuro Bantul DIY</p>
              </div>
            </div>
          </div>

          <div class="col-lg-3" data-aos="fade-up" data-aos-delay="200">
            <div class="contact-info-box">
              <div class="icon-box">
                <i class="bi bi-envelope"></i>
              </div>
              <div class="info-content">
                <h4>Email</h4>
                <p>info@smkmbali.sch.id</p>
              </div>
            </div>
          </div>

          <div class="col-lg-3" data-aos="fade-up" data-aos-delay="300">
            <div class="contact-info-box">
              <div class="icon-box">
                <i class="bi bi-telephone"></i>
              </div>
              <div class="info-content">
                <h4>Telephone</h4>
                <p>+62 0274.6460410</p>
              </div>
            </div>
          </div>

          <div class="col-lg-3" data-aos="fade-up" data-aos-delay="300">
            <div class="contact-info-box">
              <div class="icon-box">
                <i class="bi bi-headset"></i>
              </div>
              <div class="info-content">
                <h4>Jam Operasional</h4>
                <p>Senin - Jumat: 07:00 - 15:00</p>
              </div>
            </div>
          </div>
        </div>

      </div>
      </section>

  {{-- sweetalert --}}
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