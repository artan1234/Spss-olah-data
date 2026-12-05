# SPSS Olah Data — Paket Syntax Siap Pakai

Paket file syntax SPSS (.sps) siap pakai untuk mengolah data kuesioner dan data usaha — tinggal buka, sesuaikan nama variabel, lalu Run. Ditulis dalam Bahasa Indonesia, dengan penjelasan di setiap langkah.

## Isi repo ini (CONTOH GRATIS)

Repo publik ini berisi **contoh gratis** — 3 dari 10 analisis yang ada di paket lengkap:

| No | File | Analisis |
|----|------|----------|
| 01 | `syntax/01-statistik-deskriptif.sps` | Statistik deskriptif (frekuensi, mean, standar deviasi) |
| 02 | `syntax/02-uji-validitas.sps` | Uji validitas (korelasi item-total) |
| 03 | `syntax/03-uji-normalitas.sps` | Uji normalitas (Kolmogorov-Smirnov + Shapiro-Wilk) |

Data contoh: `data/data-kepuasan-pelanggan.csv` — data survei fiktif, 40 responden, skala Likert 1–5 (variabelnya sudah cocok dengan ketiga syntax di atas).

## Paket lengkap (10 analisis)

Paket lengkap berisi **10 file syntax** + **2 file data contoh** + **PANDUAN.md**:

| No | Analisis |
|----|----------|
| 01 | Statistik deskriptif |
| 02 | Uji validitas |
| 03 | Uji reliabilitas (Cronbach's Alpha) |
| 04 | Uji normalitas (K-S + Shapiro-Wilk) |
| 05 | Uji-t independen |
| 06 | Uji-t berpasangan |
| 07 | ANOVA satu arah (+ post hoc Tukey & Bonferroni) |
| 08 | Korelasi (Pearson + Spearman) |
| 09 | Regresi linear berganda (+ uji asumsi klasik: VIF, Durbin-Watson) |
| 10 | Chi-Square (crosstab) |

**PANDUAN.md** di paket lengkap bukan sekadar cara klik menu. Isinya menjawab kesulitan yang paling sering dialami mahasiswa:

- **Panduan memilih uji** — tabel dan flowchart sederhana: dari rumusan masalah + jenis variabel + skala data → uji yang tepat. (Kendala terbesar bukan klik menu, tapi memilih uji yang benar.)
- **Menyiapkan data kuesioner** — coding yang konsisten, menangani data kosong, dan cek salah input sebelum analisis.
- **Membaca output** — angka mana yang penting di tiap tabel (Sig., R Square, Cronbach's Alpha) dan yang boleh diabaikan.
- **Contoh narasi interpretasi + kalimat Bab IV siap pakai** untuk setiap analisis — misalnya: *"nilai Sig. 0,002 < 0,05, maka kualitas produk berpengaruh signifikan terhadap kepuasan pelanggan."*
- **Tips menghindari revisi** — kesalahan kecil yang paling sering dikembalikan dosen pembimbing.

## Cara pakai file syntax di SPSS

1. Buka data di SPSS: **File → Open → Data**, pilih file `.csv` (atau `.sav` milikmu sendiri).
2. Buka Syntax Editor: **File → New → Syntax**, lalu salin isi file `.sps` ke sana.
3. **Sesuaikan nama variabel** di dalam syntax dengan nama variabel di datamu (nama variabel harus sama persis, termasuk huruf besar-kecil).
4. Blok semua baris (Ctrl+A), lalu klik **Run → All** (atau tombol ▶ hijau).
5. Baca output di jendela Output — setiap file syntax sudah menulis angka mana yang harus dibaca.

> **Catatan:** data contoh memakai variabel berbahasa Indonesia (`kualitas_produk`, `kepuasan`, `belanja_bulanan`, dan lain-lain). Daftar arti dan kode tiap variabel ada di header setiap file `.sps` dan di PANDUAN.md.

## Catatan jujur

- Syntax dalam paket ini ditulis mengikuti referensi perintah IBM SPSS (FREQUENCIES, DESCRIPTIVES, RELIABILITY, EXAMINE, T-TEST, ONEWAY, CORRELATIONS, REGRESSION, CROSSTABS, NPAR TESTS).
- **Syntax ini BELUM diuji di aplikasi SPSS** karena tidak ada SPSS di mesin tempat paket ini dibuat. Perintah-perintahnya adalah perintah standar SPSS, tetapi selalu cek output pertama kali dan sesuaikan bila SPSS versimu memberi peringatan.
- Data contoh bersifat **fiktif** dan hanya untuk latihan — jangan dipakai sebagai data penelitian sungguhan.
- Paket ini **bukan pengganti bimbingan dosen**. Uji yang dipakai tetap harus sesuai dengan rumusan masalah dan desain penelitianmu — gunakan panduan memilih uji di PANDUAN.md, dan diskusikan dengan pembimbing bila ragu.

## Paket lengkap

Paket lengkap (10 syntax + 2 data + PANDUAN.md) dijual sebagai file ZIP. Tautan pembelian menyusul saat listing dibuat.

## Lisensi

Isi repo ini (contoh gratis) berlisensi MIT — bebas dipakai, diubah, dan dibagikan dengan mencantumkan sumber. Lihat file `LICENSE`.
