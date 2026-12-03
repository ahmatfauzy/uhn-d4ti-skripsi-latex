# Pedoman Skripsi D4 Teknik Informatika Universitas Harkat Negeri — Spesifikasi Template LaTeX

## 1. Sumber, cakupan, dan prioritas

Dokumen ini merupakan penyusunan ulang Buku Pedoman Tugas Akhir Program Studi D IV Teknik Informatika (kode dokumen sumber: PM P2M PHB 02.06.3.G), revisi 3, 10 September 2020. Sumber: `Pedoman-Tugas-Akhir-TA-Skripsi_copy.pdf` (61 halaman). Rujukan halaman di bawah menggunakan nomor halaman PDF (mulai 1).

Target implementasi: template skripsi D4 Teknik Informatika Universitas Harkat Negeri. Pedoman sumber tahun 2020 tetap digunakan sesuai konfirmasi pengguna, dengan pembaruan nama institusi menjadi Universitas Harkat Negeri dan logo menjadi logo Universitas Harkat Negeri. Seluruh ketentuan akademik dan format lainnya dipertahankan. Nama institusi dan path logo harus dikonfigurasi secara terpusat; gunakan aset logo UHN yang disediakan pengguna. Program studi, jenis dokumen, gelar, kota dan redaksi administratif tetap configurable.

Cakupan: naskah laporan akhir, bukan proposal, jurnal terpisah, formulir penilaian atau administrasi seminar. Ketentuan resmi sumber dibedakan dari rekomendasi implementasi. Jangan menambahkan kewajiban yang tidak dinyatakan sumber. Jika contoh bertentangan dengan aturan eksplisit, prioritaskan aturan eksplisit dan dokumentasikan keputusan.

## 2. Spesifikasi fisik dan tipografi

Sumber: PDF hlm. 23, 25–28 (§2.2, §3.1–3.4).

| Properti | Ketentuan |
|---|---|
| Kertas | A4 putih, HVS 80 gram; pengecualian untuk ilustrasi/dokumen khusus |
| Margin kiri | 4 cm |
| Margin atas | 4 cm |
| Margin kanan | 3 cm |
| Margin bawah | 3 cm |
| Font utama | Times New Roman 12 pt (dinyatakan untuk Word; pengolah lain dapat menyesuaikan) |
| Spasi utama | 2 (double) |
| Indentasi baris pertama | 1 cm |
| Listing program | Courier New 10 pt, spasi tunggal |
| Istilah asing | Italic |
| Judul bab/subbab | Bold |
| Caption tabel/gambar | Normal, tidak bold atau italic, Title Case |
| Abstrak | Spasi tunggal |
| Kutipan panjang | Lebih dari 5 baris: spasi tunggal |
| Judul tabel/gambar dan entri daftar | Spasi tunggal untuk judul/entri yang panjangnya lebih dari satu baris, termasuk daftar isi, tabel, gambar, lampiran, pustaka |

Laporan dibuat per mahasiswa. Naskah final yang telah diuji dan direvisi dijilid hardcover hitam, tulisan emas, laminasi, pita emas. Punggung buku memuat NIM, nama, judul, logo dan tahun. Kertas pembatas coklat berlogo institusi di antara halaman persetujuan, pengesahan, daftar isi dan bab. Ketentuan cetak ini tidak otomatis berarti pembatas harus dimasukkan sebagai halaman PDF bernomor. Jumlah cetak empat rangkap disebut dalam §3.1, tetapi §1.11 menyatakan opsional; konfirmasi.

## 3. Urutan dokumen

Sumber: PDF hlm. 20–23 dan 45–46.

### 3.1 Bagian awal

1. Halaman Sampul Depan
2. Halaman Judul
3. Halaman Pernyataan
4. Halaman Rekomendasi
5. Halaman Pengesahan
6. Abstrak
7. Kata Pengantar
8. Daftar Isi
9. Daftar Tabel
10. Daftar Gambar
11. Daftar Lampiran

### 3.2 Bagian utama

- BAB I PENDAHULUAN
- BAB II TINJAUAN PUSTAKA
- BAB III LANDASAN TEORI
- BAB IV PERANCANGAN DAN DESAIN
- BAB V HASIL DAN PEMBAHASAN PENELITIAN
- BAB VI PENUTUP

### 3.3 Bagian akhir

- DAFTAR PUSTAKA
- LAMPIRAN

Lampiran menyertakan surat keterangan penelitian dari perusahaan/lembaga (jika ada), surat kesediaan membimbing dari Pembimbing I dan II, serta dokumen pendukung lain yang diperlukan.

## 4. Halaman awal: isi dan tata letak

Sumber: PDF hlm. 20–21, 39–46 (Lampiran 7–13). Contoh lampiran adalah referensi tata letak, bukan data mahasiswa yang harus di-hardcode. Label “Lampiran 7” dan nomor halaman buku pedoman bukan bagian dari halaman skripsi.

### 4.1 Sampul dan halaman judul

Judul singkat, jelas, menggambarkan tema pokok dan tidak menimbulkan interpretasi berbeda. Logo berada di bawah judul, diameter sekitar 4 cm. Nama lengkap tanpa singkatan dan tanpa gelar; NIM di bawah nama. Tahun penyelesaian adalah tahun berjalan.

Susunan vertikal contoh (rata tengah, kecuali blok label identitas yang sejajar):

```text
[JUDUL PENELITIAN DALAM HURUF KAPITAL]

[LOGO UNIVERSITAS HARKAT NEGERI ± 4 cm]

TUGAS AKHIR

Diajukan Sebagai Salah Satu Syarat Untuk Menyelesaikan Studi
Pada Program Studi D IV Teknik Informatika

Oleh :
Nama : [Nama lengkap]
NIM  : [NIM]

PROGRAM STUDI D IV TEKNIK INFORMATIKA
UNIVERSITAS HARKAT NEGERI
TEGAL
[TAHUN]
```

Redaksi di atas mengikuti contoh sumber dengan pembaruan nama dan logo institusi. Gunakan metadata institusi dan jenis dokumen (SKRIPSI) yang dapat diubah; redaksi jenis dokumen final perlu persetujuan prodi. Sumber tidak memberi ukuran font khusus tiap blok, jarak vertikal pasti atau contoh terpisah yang jelas untuk sampul luar versus halaman judul.

### 4.2 Halaman Pernyataan

Judul `HALAMAN PERNYATAAN`, identitas nama dan NIM, program studi dan institusi, judul penelitian dalam kapital dan tanda kutip. Isi menyatakan keaslian, kemandirian, tidak melanggar hak cipta, tidak pernah diajukan untuk gelar lain, dan bahwa karya pihak lain diacu dalam naskah dan daftar pustaka. Memuat kesediaan melakukan penelitian baru dan menyusun laporan baru apabila terbukti melanggar kode etik atau mengandung plagiarisme. Di bagian kanan bawah: kota/tanggal, “Yang membuat pernyataan,”, tempat meterai Rp10.000 (sesuai contoh), nama lengkap dan NIM. Jangan membuat tanda tangan atau meterai palsu.

Redaksi contoh yang dapat dijadikan teks default (sesuaikan metadata):

> Yang bertanda tangan di bawah ini: Nama: [Nama], NIM: [NIM]. Adalah mahasiswa Program Studi [Program Studi] [Institusi], dengan ini saya menyatakan bahwa laporan Tugas Akhir yang berjudul: “[Judul]” merupakan hasil pemikiran sendiri secara orisinal dan saya susun secara mandiri dengan tidak melanggar kode etik hak karya cipta. Pada laporan Tugas Akhir ini juga bukan merupakan karya yang pernah diajukan untuk memperoleh gelar akademik tertentu di suatu Perguruan Tinggi, dan sepanjang pengetahuan saya juga tidak terdapat karya atau pendapat yang pernah ditulis atau diterbitkan oleh orang lain, kecuali yang secara tertulis diacu dalam naskah ini dan disebutkan dalam daftar pustaka.
>
> Apabila di kemudian hari ternyata Laporan Tugas Akhir ini terbukti melanggar kode etik karya cipta atau merupakan karya yang dikategorikan mengandung unsur plagiarisme, maka saya bersedia untuk melakukan penelitian baru dan menyusun laporannya sebagai laporan Tugas Akhir, sesuai dengan ketentuan yang berlaku.
>
> Demikian pernyataan ini saya buat dengan sebenarnya dan sesungguhnya.

### 4.3 Halaman Rekomendasi

Judul `HALAMAN REKOMENDASI`. Pembimbing memberikan rekomendasi kepada mahasiswa dengan field Nama, NIM, Program Studi, Judul Tugas Akhir. Pernyataan: mahasiswa telah dinyatakan selesai melaksanakan bimbingan dan dapat mengikuti Ujian Tugas Akhir pada tahun akademik [tahun akademik]. Kota/tanggal di kanan. Dua kolom tanda tangan: Pembimbing I di kiri dan Pembimbing II di kanan, masing-masing nama lengkap dengan gelar dan NIPY.

### 4.4 Halaman Pengesahan

Judul `HALAMAN PENGESAHAN`. Field Nama, NIM, Program Studi, Judul Tugas Akhir. Pernyataan LULUS/TIDAK LULUS setelah dipertahankan di hadapan Dewan Penguji Tugas Akhir program studi dan institusi. Cantumkan hari/tanggal ujian sesuai §2.2, kota/tanggal sebagaimana contoh. Dewan Penguji: Ketua, Anggota I, Anggota II, dengan kolom nama dan tanda tangan. Di bawahnya, rata tengah: Mengetahui, Ketua Program Studi, ruang tanda tangan, nama lengkap dengan gelar, NIPY. Contoh memuat keterangan “Coret yang tidak perlu”. Jangan menetapkan kelulusan otomatis.

### 4.5 Abstrak

- Judul `ABSTRAK`, kapital dan tebal.
- Maksimum 200 kata, spasi tunggal.
- Isi mencakup latar belakang masalah, tujuan, alur penelitian, hasil penelitian.
- Kata kunci maksimal 4, berupa istilah penting terkait topik, tidak perlu didefinisikan.
- Contoh menunjukkan satu blok abstrak dan baris `Kata kunci :` di bawahnya.
- Sumber tidak mewajibkan abstrak bahasa Inggris. Jangan mewajibkannya tanpa pedoman tambahan.

### 4.6 Kata Pengantar

Judul `KATA PENGANTAR`. Uraikan maksud laporan, harapan peneliti, ucapan terima kasih kepada pihak yang langsung membantu. Contoh: pembuka syukur dan judul penelitian; tujuan akademik; daftar ucapan terima kasih kepada pembimbing I/II, pimpinan lembaga penelitian dan narasumber jika ada, serta pihak pendukung; harapan kontribusi ilmu pengetahuan dan teknologi. Penutup di kanan: kota/tanggal, Penulis, ruang tanda tangan, nama lengkap. Gelar diperbolehkan untuk pihak yang diberi ucapan terima kasih.

### 4.7 Daftar Isi, Tabel, Gambar, Lampiran

Judul kapital dan tebal sebagai pilihan implementasi yang mengikuti tampilan contoh daftar isi. Daftar isi otomatis memuat halaman awal sebagaimana Lampiran 13, bab/subbab, daftar pustaka dan lampiran. Contoh menggunakan titik penghubung dan nomor halaman rata kanan, label `Halaman` di atas kolom nomor. Daftar tabel/gambar/lampiran memuat nomor, judul, halaman; hasilkan dari metadata/caption, bukan angka manual. Sumber tidak memberi contoh terpisah untuk ketiga daftar terakhir.

## 5. Sistematika isi skripsi

Sumber: PDF hlm. 21–23, 45–46.

### BAB I PENDAHULUAN

- 1.1. Latar Belakang — uraikan masalah yang melandasi penelitian.
- 1.2. Perumusan Masalah — rumuskan masalah penelitian.
- 1.3. Pembatasan Masalah — tetapkan ruang lingkup.
- 1.4. Tujuan — jelaskan target penelitian.
- 1.5. Manfaat — jelaskan manfaat penelitian.
- 1.6. Metodologi Penelitian — uraikan metodologi yang digunakan.
- 1.7. Sistematika Penulisan — jelaskan susunan laporan.

Nomor 1.7 merupakan normalisasi dari contoh daftar isi yang keliru mengulang 1.6. Gunakan penomoran otomatis.

### BAB II TINJAUAN PUSTAKA

Uraikan penelitian serupa yang pernah dilakukan. Minimal empat hasil penelitian dalam lima tahun terakhir, termasuk setidaknya satu jurnal internasional. Sumber tidak menentukan subbab wajib atau tabel perbandingan wajib.

### BAB III LANDASAN TEORI

Uraikan teori terkait kajian penelitian. Utamakan pustaka baru, relevan dan asli (jurnal ilmiah, artikel hasil penelitian, buku). Teori harus memiliki kutipan yang muncul dalam daftar pustaka. Tidak boleh mengambil landasan teori dari web blog. Subbab menyesuaikan topik penelitian.

### BAB IV PERANCANGAN DAN DESAIN

Uraikan secara rinci rancangan/desain umum sistem serta rancangan spesifik. Contoh daftar isi memuat perancangan, diagram alir, DFD, flowchart, ERD, normalisasi, desain input/output. Ini contoh yang bergantung pada penelitian, bukan seluruhnya subbab wajib.

### BAB V HASIL DAN PEMBAHASAN PENELITIAN

- 5.1. Hasil Penelitian — uraikan hasil secara rinci, dapat berupa model, perangkat lunak atau bentuk representatif lainnya.
- 5.2. Pembahasan Penelitian — jelaskan bagaimana hasil menjawab masalah dan mencapai tujuan penelitian.

### BAB VI PENUTUP

- 6.1. Kesimpulan — singkat, tepat, diturunkan dari hasil dan pembahasan, bukan pernyataan umum.
- 6.2. Saran — berdasarkan pengalaman/pertimbangan penelitian, terkait langsung dengan penelitian, memberikan arahan pengembangan selanjutnya atau rekomendasi kepada industri/perusahaan yang dianalisis.

## 6. Penomoran dan referensi silang

Sumber: PDF hlm. 26–27.

| Bagian | Format | Posisi |
|---|---|---|
| Halaman judul sampai daftar lampiran | i, ii, iii, ... | Tengah bawah |
| BAB I sampai daftar pustaka | 1, 2, 3, ... | Kanan atas |
| Halaman yang memuat judul bab, termasuk daftar pustaka | Angka Arab berkelanjutan | Tengah bawah |
| Lampiran | A-1, A-2, B-1, C-1, ... | Tengah bawah |

Sampul luar tidak termasuk rentang penomoran yang dinyatakan sumber. Halaman judul dimulai i; sumber tidak menyebut pengecualian pencetakan angka i. Lampiran menggunakan huruf kelompok dan nomor halaman Arab; reset nomor setiap kelompok sebagai interpretasi contoh.

Judul bab menggunakan Romawi besar (BAB I, BAB II, dst.). Subbab menggunakan kombinasi angka Arab bertingkat: 3.1., 3.1.1., dst. Contoh §3.2 menampilkan 1.1. di bawah BAB III, tetapi contoh daftar isi menggunakan 3.1.; gunakan nomor bab aktual.

Tabel, gambar dan persamaan memiliki penghitung masing-masing per bab, dengan format angka Arab `bab.urutan`, misalnya Tabel 3.1, Gambar 2.1, persamaan (1.1). Persamaan bernomor di kanan dekat margin, dalam tanda kurung. Gunakan label dan referensi silang otomatis.

## 7. Ilustrasi dan listing

Sumber: PDF hlm. 25, 27–28.

### Gambar

- Gambar diletakkan simetris/rata tengah.
- Caption di bawah gambar, rata tengah, diawali `Gambar`, nomor dan judul Title Case, font normal.
- Sumber gambar dicantumkan setelah judul jika berasal dari pihak lain.

### Tabel

- Caption di atas tabel, rata kiri mengikuti format paragraf, diawali `Tabel`, nomor dan judul Title Case, font normal.
- Hindari pemenggalan tabel kecuali terpaksa karena tidak muat satu halaman penuh.
- Tabel lebih dari dua halaman sebaiknya dipindah ke lampiran.
- Sumber tabel di kiri bawah tabel jika berasal dari pihak lain.

### Persamaan dan kode

Persamaan menggunakan penomoran per bab dalam kurung di kanan. Listing program menggunakan Courier New 10 pt dan spasi tunggal. Sumber tidak menetapkan skema penomoran listing, warna syntax highlighting, bingkai atau ukuran persamaan khusus.

## 8. Kebahasaan

Sumber: PDF hlm. 28.

Gunakan Bahasa Indonesia baku sesuai ejaan yang disempurnakan. Utamakan istilah Indonesia; istilah asing dicetak miring. Hindari kata ganti orang seperti saya, kami, mereka, dia, kita, anda, penulis, penyusun, kecuali kata pengantar. Gelar tidak dicantumkan pada nama, kecuali ucapan terima kasih, pembimbing, penguji, dan pengesahan pejabat. Hindari singkatan umum seperti dll, yg, dsb; tulis lengkap.

## 9. Sitasi dan daftar pustaka

Sumber: PDF hlm. 28–32 (§3.5–3.6).

Gunakan IEEE numerik berdasarkan urutan kemunculan pertama, bukan alfabetis. Sumber yang dikutip kembali menggunakan nomor yang sama. Nomor dalam kurung siku, sejajar teks, didahului spasi, sebelum tanda baca akhir sebagaimana contoh `... penelitian [13].`. Nama pengarang/tanggal tidak perlu dicantumkan kecuali relevan. Beberapa sumber dapat ditulis `[1], [3], [5]`, `[1]–[5]`, `[1, 3, 5]` atau `[1-5]`. Rujukan bagian tertentu dapat berupa `[3, pp. 5-10]`, `[3, eq. (2)]`, `[3, Fig. 1]`, `[3, Sec. 4.5]`, `[3, Ch. 2, pp. 5-10]`, `[3, Th. 1]`, `[3, Lemma 2]`, `[3, Appendix I]`, `[3, Algorithm 5]`.

### Format referensi

- Buku: `[n] A. A. Pengarang/Editor, Judul: Subjudul, Edisi, Vol. Tempat publikasi: Penerbit, Tahun, pp. halaman.` Judul/subjudul miring; edisi jika bukan pertama, volume jika multivolume, halaman jika ada. Sumber meminta semua nama bila maksimal tiga pengarang, dan pengarang pertama + et al. bila lebih dari tiga (aturan lokal ini perlu diuji terhadap style IEEE yang dipilih).
- Skripsi/tesis/disertasi: `[n] A. A. Pengarang, “Judul,” jenis karya, institusi, lokasi, tahun.`
- Jurnal: `[n] A. A. Pengarang, “Judul artikel,” Nama Jurnal, vol. x, no. y, pp. awal–akhir, bulan tahun.` Gunakan `p.` untuk satu halaman, `pp.` untuk rentang, `vol.` huruf kecil. Pedoman menyebut kapitalisasi kata penting pada judul, tetapi contoh artikel memakai sentence case; jangan memaksa perubahan kapitalisasi metadata tanpa konfirmasi.
- Prosiding: `[n] A. A. Pengarang, “Judul,” in Proc. Nama Konferensi, lokasi (jika diketahui), tahun, pp. awal–akhir.` Nama konferensi miring dan singkatan standar; karya yang dipresentasikan dapat menggunakan `presented at` dengan tanggal/lokasi/nomor paper jika tersedia.
- Internet: `[n] A. A. Pengarang, “Judul,” nama publikasi, paragraf/tanggal jika tersedia. [Online]. Available: URL. [Accessed tanggal].` Web blog tidak diperbolehkan.

Daftar pustaka mencakup referensi yang digunakan, dan kutipan harus berpasangan dengan entri pustaka. Jangan mengarang metadata, DOI, URL, atau sumber penelitian.

## 10. Ketentuan penyerahan yang memengaruhi template

Sumber: PDF hlm. 11, 14, 23, 25, 33.

Pedoman lama menyebut naskah lengkap dalam format PDF dan DOC, produk TA, serta jurnal TA dalam DOC. Jurnal merupakan dokumen terpisah dan tidak termasuk template ini. LaTeX menghasilkan PDF; kebutuhan DOC harus dikonfirmasi, bukan dianggap otomatis terpenuhi. Surat kesepakatan bimbingan (Lampiran 1) memuat identitas mahasiswa, dosen/praktisi, NIDN, jabatan fungsional, pangkat/golongan, tanggal kesepakatan, kesediaan menjadi pembimbing I/II, minimal delapan bimbingan, tanda tangan kedua pihak dan pengesahan ketua prodi. Sediakan mekanisme menyisipkan dokumen lampiran asli, bukan memalsukan dokumen bertanda tangan.

## 11. Rekomendasi implementasi LaTeX (bukan aturan resmi kampus)

Gunakan XeLaTeX atau LuaLaTeX untuk font sistem. Jangan mengganti Times New Roman/Courier New secara diam-diam apabila font tidak tersedia; tampilkan pesan yang jelas dan dokumentasikan alternatif opsional. Jangan mendistribusikan font berlisensi tanpa izin.

```latex
\documentclass[12pt,a4paper,oneside]{report}
\usepackage[a4paper,left=4cm,top=4cm,right=3cm,bottom=3cm]{geometry}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\setmonofont{Courier New}
\usepackage{setspace}
\doublespacing
\setlength{\parindent}{1cm}
\usepackage{indentfirst}
\usepackage{amsmath}
\usepackage{graphicx}
\usepackage{caption}
\usepackage{fancyhdr}
\usepackage{titlesec}
\usepackage{tocloft}
\usepackage[backend=biber,style=ieee,sorting=none]{biblatex}
\addbibresource{references.bib}
\usepackage{hyperref}
```

Potongan ini hanya baseline, bukan class lengkap. Implementasi harus memisahkan nomor bab yang ditampilkan (Romawi) dari penghitung subbab, gambar, tabel dan persamaan (Arab). Jangan mengubah `\thechapter` tanpa menguji efek turunannya. Gunakan `\arabic{chapter}` pada penghitung turunan. Gunakan page style terpisah untuk front matter, halaman biasa, pembuka bab, daftar pustaka dan lampiran; reset penghitung halaman ketika masuk bagian utama dan tiap kelompok lampiran. Pastikan anchor PDF unik ketika penghitung di-reset. Jangan mengandalkan default `report` untuk memenuhi seluruh aturan.

Konfigurasi caption: `labelfont=normalfont`, `textfont=normalfont`, `labelsep=space`; gambar centered, tabel raggedright dengan `singlelinecheck=false` untuk tabel. Atur caption spasi tunggal. Nama label Indonesia: Gambar, Tabel, Daftar Isi, Daftar Gambar, Daftar Tabel, Daftar Pustaka, Daftar Lampiran. Gunakan `listings` atau solusi setara dengan font mono 10 pt dan spasi tunggal. Gunakan `longtable` bila diperlukan; jangan memaksa tabel besar keluar margin. Gunakan `pdfpages` atau mekanisme lampiran setara dengan page style yang sesuai. Uji style IEEE terhadap aturan lokal jumlah pengarang dan format sitasi jamak; jangan berasumsi style default identik.

### Struktur repo yang disarankan

```text
uhn-ti-latex/
├── uhnti.cls
├── main.tex
├── metadata.tex
├── references.bib
├── frontmatter/
│   ├── pernyataan.tex
│   ├── rekomendasi.tex
│   ├── pengesahan.tex
│   ├── abstrak.tex
│   └── kata-pengantar.tex
├── chapters/
│   ├── bab-01-pendahuluan.tex
│   ├── bab-02-tinjauan-pustaka.tex
│   ├── bab-03-landasan-teori.tex
│   ├── bab-04-perancangan-desain.tex
│   ├── bab-05-hasil-pembahasan.tex
│   └── bab-06-penutup.tex
├── appendices/
├── assets/
├── docs/PEDOMAN_SKRIPSI.md
├── latexmkrc
└── README.md
```

Metadata terpusat: judul, nama, NIM, program studi, institusi, kota, tahun, tahun akademik, jenis dokumen, gelar, path logo, tanggal pernyataan/rekomendasi/ujian/pengesahan, nama dan ID kedua pembimbing, tiga penguji, ketua prodi, status kelulusan. Data contoh harus jelas sebagai placeholder. Pisahkan konten mahasiswa dari class dan konfigurasi layout. Daftar isi, caption, sitasi, referensi silang dan daftar lampiran harus otomatis. Dokumentasikan build `latexmk -xelatex main.tex` dengan Biber, serta dependensi font dan paket.

## 12. Acceptance criteria untuk AI coding agent

- [ ] Build PDF berhasil tanpa undefined references/citations setelah kompilasi lengkap.
- [ ] A4, margin 4/4/3/3 cm (kiri/atas/kanan/bawah), font 12 pt, indentasi 1 cm, spasi ganda.
- [ ] Abstrak, listing, kutipan panjang dan entri daftar multiline mengikuti spasi khusus.
- [ ] Sampul dan halaman judul mengikuti susunan contoh; logo sekitar 4 cm.
- [ ] Semua halaman awal tersedia dalam urutan yang ditentukan; metadata tidak hardcoded.
- [ ] Enam bab dengan judul sesuai sumber; nomor subbab Arab mengikuti bab aktual.
- [ ] Front matter Romawi kecil tengah bawah; BAB I mulai 1; halaman biasa kanan atas; pembuka bab dan daftar pustaka tengah bawah.
- [ ] Lampiran menggunakan A-1, A-2, B-1, dst., tengah bawah.
- [ ] Caption tabel di atas rata kiri, gambar di bawah rata tengah, keduanya normal dan bernomor per bab.
- [ ] Persamaan bernomor per bab di kanan; listing mono 10 pt.
- [ ] Daftar isi/tabel/gambar/lampiran otomatis; nomor halaman akurat.
- [ ] IEEE numerik berdasarkan kemunculan; pengutipan ulang mempertahankan nomor; aturan lokal pustaka diuji.
- [ ] Uji judul panjang, nama panjang, tabel panjang, gambar, persamaan, kutipan ulang, lampiran beberapa halaman dan pergantian bab.
- [ ] Tidak ada teks terpotong, overlap, atau konten melampaui margin; periksa PDF secara visual.
- [ ] Tidak ada bagian khusus proposal, jadwal proposal, penilaian seminar, atau template jurnal dalam naskah skripsi.
- [ ] Dokumentasi menjelaskan aturan resmi, pilihan implementasi, dan hal yang masih perlu konfirmasi.

## 13. Ambiguitas yang harus dikonfirmasi sebelum rilis resmi

1. Gelar dan redaksi SKRIPSI terbaru; nama dan logo institusi telah ditetapkan menjadi identitas Universitas Harkat Negeri sesuai konfirmasi pengguna. §1.1 menyebut S.Tr.Kom, contoh kata pengantar menyebut Sarjana Sain Terapan.
2. Pertahankan IEEE, enam bab, dan ketentuan format lainnya sesuai konfirmasi pengguna bahwa pedoman sumber masih berlaku.
3. Ukuran font khusus judul sampul/bab, jarak vertikal, perataan paragraf, jarak antarparagraf, jarak header/footer, serta format subbab lebih dalam tidak ditetapkan secara numerik. Jadikan konfigurasi, bukan klaim aturan resmi.
4. Contoh abstrak mempunyai lima kata kunci, tetapi aturan eksplisit maksimal empat; gunakan empat.
5. Contoh daftar isi memiliki nomor subbab berulang, nomor halaman tidak konsisten, dan lompatan nomor Romawi; gunakan penghitung otomatis, bukan menyalin angka contoh.
6. Kertas pembatas dan jumlah hardcopy, kewajiban DOC, pencetakan angka halaman judul, dan detail nomor halaman lanjutan daftar pustaka perlu konfirmasi bila prodi memiliki aturan tambahan.
7. Contoh daftar isi memasukkan halaman awal, sementara uraian §2.2 menyebut mulai pendahuluan; implementasi mengikuti contoh yang lebih lengkap.
8. Aturan kapitalisasi judul artikel dan jumlah pengarang dalam pustaka perlu disesuaikan dengan standar IEEE lokal yang disahkan.

## 14. Peta rujukan sumber

| Halaman PDF | Isi |
|---|---|
| 20–23 | Sistematika laporan dan ketentuan jilid |
| 25–32 | Pengetikan, penomoran, ilustrasi, bahasa, IEEE dan pustaka |
| 33 | Surat kesepakatan bimbingan |
| 39–44 | Contoh sampul, pernyataan, rekomendasi, pengesahan, abstrak, kata pengantar |
| 45–46 | Contoh daftar isi dan struktur enam bab |

Akhir pedoman. Gunakan PDF asli sebagai rujukan visual ketika mengimplementasikan halaman awal. Markdown ini tidak menggantikan pengesahan resmi prodi.
