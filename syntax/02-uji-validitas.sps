* ============================================================.
* 02 - UJI VALIDITAS (Korelasi Item-Total).
* ------------------------------------------------------------.
* Tujuan   : Menguji apakah setiap butir kuesioner mengukur
*            apa yang seharusnya diukur. Butir VALID bila
*            korelasinya dengan skor total signifikan dan
*            r hitung > r tabel.
* Data     : data-kepuasan-pelanggan.csv
* Variabel : 5 butir skala kualitas layanan
*            (kualitas_produk, harga, pelayanan, kebersihan,
*            kecepatan) dan skor_total (jumlah kelima butir).
* Aturan   : n = 40, r tabel (5%) = 0,312.
*            Butir valid bila r hitung > 0,312 dan
*            Sig. (2-tailed) < 0,05.
* ============================================================.

* --- 1. Hitung skor total dari kelima butir ---.
COMPUTE skor_total=SUM(kualitas_produk, harga, pelayanan, kebersihan, kecepatan).
EXECUTE.

* --- 2. Korelasi tiap butir dengan skor total ---.
* Output yang dibaca: kolom "Pearson Correlation" pada baris
* skor_total, dan "Sig. (2-tailed)". Butir dengan Sig. < 0,05
* dan r hitung > 0,312 dinyatakan VALID.
CORRELATIONS
  /VARIABLES=kualitas_produk harga pelayanan kebersihan kecepatan skor_total
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.

* --- 3. (Opsional) Korelasi antar-butir ---.
* Berguna untuk melihat butir mana yang saling berhubungan
* paling lemah — kandidat pertama untuk diperbaiki/dibuang.
CORRELATIONS
  /VARIABLES=kualitas_produk harga pelayanan kebersihan kecepatan
  /PRINT=TWOTAIL NOSIG
  /MISSING=PAIRWISE.
