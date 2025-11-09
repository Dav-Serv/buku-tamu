<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Cetak Keperluan Tamu</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
        }
        h3 {
            margin-bottom: 10px;
        }
        .info {
            margin-bottom: 20px;
        }
        hr {
            margin: 20px 0;
        }
        .keperluan {
            font-size: 16px;
            line-height: 1.6;
        }
        @media print {
            .no-print {
                display: none;
            }
        }
    </style>
</head>
<body onload="window.print()">
    <h3>Keperluan Tamu</h3>

    <div class="info">
        <strong>Pengirim:</strong> {{ $keperluans->nama }} <br>
        <strong>Dikirim:</strong> {{ $keperluans->created_at->format('d M Y H:i') }}
    </div>

    <hr>

    <div class="keperluan">
        {!! nl2br(e($keperluans->keperluan)) !!}
    </div>

    <br><br>
    <button onclick="window.print()" class="no-print">Print</button>
</body>
</html>
