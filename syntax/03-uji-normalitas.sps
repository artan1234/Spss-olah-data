* ============================================================.
* 04 - UJI NORMALITAS (Kolmogorov-Smirnov + Shapiro-Wilk).
* ------------------------------------------------------------.
* Tujuan   : Menguji apakah data berdistribusi normal.
*            Syarat penting SEBELUM uji parametrik
*            (uji-t, ANOVA, regresi, korelasi Pearson).
* Data     : data-kepuasan-pelanggan.csv
* Variabel : kepuasan, belanja_bulanan, usia.
* Aturan   : Baca nilai Sig. pada tabel "Tests of Normality".
*            Sig. > 0,05 = data NORMAL (lanjut uji parametrik).
*            Sig. < 0,05 = data TIDAK normal (pakai uji
*            non-parametrik: Mann-Whitney, Wilcoxon, Kruskal-
*            Wallis, atau korelasi Spearman).
*            n < 50: utamakan Shapiro-Wilk. n > 50: utamakan
*            Kolmogorov-Smirnov.
* ============================================================.

* --- Uji normalitas + grafik ---.
* Output yang dibaca: tabel "Tests of Normality" (kolom
* Kolmogorov-Smirnov dan Shapiro-Wilk, lihat Sig.),
* histogram, dan Normal Q-Q Plot — titik-titik yang
* menempel garis diagonal menandakan data normal.
EXAMINE VARIABLES=kepuasan belanja_bulanan usia
  /PLOT BOXPLOT HISTOGRAM NPPLOT
  /COMPARE GROUPS
  /STATISTICS DESCRIPTIVES
  /CINTERVAL 95
  /MISSING LISTWISE
  /NOTOTAL.
