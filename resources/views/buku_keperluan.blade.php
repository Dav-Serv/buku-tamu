@extends('Layout.buku')
@section('content')
    <!-- Contact Section -->
    <section id="tamu" class="contact section">

      <!-- Google Maps (Full Width) -->
      <div class="map-section" data-aos="fade-up" data-aos-delay="200">
        <iframe src="https://maps.google.com/maps?f=q&source=s_q&hl=id&geocode=&q=SMK+Muhammadiyah+1+Bambanglipuro,+Jl.+Samas+No.Km.+2,+RW.4,+Kanutan,+Sumbermulyo,+Kec.+Bambanglipuro,+Ka  bupaten+Bantul,+Daerah+Istimewa+Yogyakarta+55764&aq=3&oq=smk+muhammadiyah+1+bambanglipuro&sll=37.0625,-95.677068&sspn=37.410045,86.572266&ie=UTF8&hq=&hnear=SMK+Muhammadiyah+1+Bambanglipuro,+Jl.+Samas+No.Km.+2,+RW.4,+Kanutan,+Sumbermulyo,+Kec.+Bambanglipuro,+Kabupaten+Bantul,+Daerah+Istimewa+Yogyakarta+55764&t=m&z=14&ll=-7.9436,110.3385&output=embed" width="100%" height="500" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
      </div>

      <!-- Contact Form Section (Overlapping) -->
        <div id="keperluan" class="container form-container-overlap">
          <div class="row justify-content-center" data-aos="fade-up" data-aos-delay="300">
            <div class="col-lg-10">
              <div class="contact-form-wrapper">
                <h2 class="text-center mb-4">Sampaikan Keperluan</h2>

                <form action="{{ route('store') }}" method="POST">
                  @csrf
                  <div class="row g-3">
                    <div class="col-md-6">
                      <div class="form-group">
                        <div class="input-with-icon">
                          <i class="bi bi-person"></i>
                          <input type="text" class="form-control" name="nama" placeholder="Nama Anda" value="{{ old('nama') }}">
                        </div>
                      </div>
                    </div>
                    @error('nama')
                        <small>{{ $message }}</small>
                    @enderror

                    <div class="col-md-6">
                      <div class="form-group">
                        <div class="input-with-icon">
                          <i class="bi bi-telephone"></i>
                          <input type="text" class="form-control" name="hp" placeholder="Telephone" value="{{ old('hp') }}">
                        </div>
                      </div>
                    </div>
                    @error('hp')
                        <small>{{ $message }}</small>
                    @enderror

                    <div class="col-md-12">
                      <div class="form-group">
                        <div class="input-with-icon">
                          <i class="bi bi-building"></i>
                          <input type="text" class="form-control" name="instansi" placeholder="Nama Instansi" value="{{ old('instansi') }}">
                        </div>
                      </div>
                    </div>
                    @error('instansi')
                        <small>{{ $message }}</small>
                    @enderror

                    <div class="col-12">
                      <div class="form-group">
                        <div class="input-with-icon">
                          <i class="bi bi-chat-dots message-icon"></i>
                          <textarea class="form-control" name="keperluan" placeholder="Masukkan Keperluan Anda..." style="height: 180px">{{ old('keperluan') }}</textarea>
                        </div>
                      </div>
                    </div>
                    @error('keperluan')
                        <small>{{ $message }}</small>
                    @enderror

                    <div class="col-md-12">
                      <div class="form-group">
                        <div class="captcha">
                          <img src="{{ captcha_src('math') }}" alt="captcha">   
                          <button type="button" class="btn btn-danger reload" id="reload">
                            &#x21bb;
                          </button>
                        </div>
                      </div>
                    </div>

                    <div class="col-md-12">
                      <div class="form-group">
                        <div class="input-with-icon">
                          <i class="bi bi-code"></i>
                          <input type="text" class="form-control" placeholder="Masukkan Captcha" name="captcha">
                        </div>
                      </div>
                    </div>
                    @error('captcha')
                        <small>{{ $message }}</small>
                    @enderror
                    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
                    <script>

                      $('#reload').click(function(){
                        $.ajax({
                          type:'GET',
                          url:'reload-captcha',
                          success:function(data){
                            $(".captcha img").attr('src', data.captcha)
                          }
                        });
                      });
                
                    </script>

                    <div class="col-12 text-center">
                      <button type="submit" class="btn btn-primary btn-submit">KIRIM</button>
                    </div>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </div>

    </section><!-- /Contact Section -->

  {{-- sweetalert --}}
  <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>

    @if ($errors->any())
    <script>
        let messages = `{!! implode('\n', $errors->all()) !!}`;
        swal("Validasi Gagal!", messages, "error");
    </script>
    @endif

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