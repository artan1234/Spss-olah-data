* ============================================================.
* 01 - STATISTIK DESKRIPTIF.
* ------------------------------------------------------------.
* Tujuan   : Menggambarkan karakteristik responden dan
*            sebaran jawaban (rata-rata, standar deviasi,
*            nilai minimum-maksimum, frekuensi).
* Data     : data-kepuasan-pelanggan.csv
*            (import dulu: File > Open > Data, pilih file CSV,
*             atau jalankan perintah GET DATA di bawah).
* Variabel : jenis_kelamin, pendidikan, frekuensi_kunjung,
*            rekomendasi (kategori) | usia, kualitas_produk,
*            harga, pelayanan, kebersihan, kecepatan,
*            kepuasan, belanja_bulanan (numerik).
* Nilai    : jenis_kelamin 1=Laki-laki 2=Perempuan;
*            pendidikan 1=SMA 2=Diploma 3=Sarjana
*            4=Pascasarjana; frekuensi_kunjung 1=1-2x
*            2=3-5x 3=>5x per bulan; rekomendasi 1=Ya 2=Tidak.
*            Skala Likert 1-5: 1=Sangat tidak setuju
*            s.d. 5=Sangat setuju.
* ============================================================.

* --- 1. Frekuensi variabel kategori (siapa responden kita) ---.
* Output yang dibaca: tabel Frequency + Percent.
FREQUENCIES VARIABLES=jenis_kelamin pendidikan frekuensi_kunjung rekomendasi
  /BARCHART FREQ
  /ORDER=ANALYSIS.

* --- 2. Statistik deskriptif variabel numerik ---.
* Output yang dibaca: Mean, Std. Deviation, Minimum, Maximum,
* Skewness (kemiringan) dan Kurtosis (keruncingan).
DESCRIPTIVES VARIABLES=usia kualitas_produk harga pelayanan kebersihan kecepatan kepuasan belanja_bulanan
  /STATISTICS=MEAN STDDEV MIN MAX KURTOSIS SKEWNESS.

* --- 3. Rata-rata kepuasan dan belanja menurut jenis kelamin ---.
* Perbandingan awal sebelum uji beda (lihat syntax 05).
MEANS TABLES=kepuasan belanja_bulanan BY jenis_kelamin
  /CELLS=MEAN COUNT STDDEV.
