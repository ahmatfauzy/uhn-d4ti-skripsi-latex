# Template Tugas Akhir D4 Teknik Informatika UHN

Template LaTeX ini membantu menyusun laporan Tugas Akhir sesuai ringkasan pedoman pada [docs/PEDOMAN_SKRIPSI.md](docs/PEDOMAN_SKRIPSI.md). Panduan ini menjelaskan cara mengisi dokumen, menulis isi, mengatur sitasi, membuat daftar otomatis, dan menghasilkan PDF.

## Daftar Isi

- [Isi folder](#isi-folder)
- [Persiapan dan instalasi](#persiapan-dan-instalasi)
- [Build PDF](#build-pdf)
- [Mulai mengisi dokumen](#mulai-mengisi-dokumen)
- [Menulis isi LaTeX](#menulis-isi-latex)
- [Sitasi dan Daftar Pustaka](#sitasi-dan-daftar-pustaka)
- [Gambar, tabel, persamaan, dan listing](#gambar-tabel-persamaan-dan-listing)
- [Daftar Isi dan daftar otomatis lainnya](#daftar-isi-dan-daftar-otomatis-lainnya)
- [Header dan nomor halaman](#header-dan-nomor-halaman)
- [Lampiran](#lampiran)
- [Pemeriksaan dan kendala umum](#pemeriksaan-dan-kendala-umum)

## Isi folder

| Folder/berkas | Kegunaan |
|---|---|
| main.tex | Dokumen utama yang memanggil bagian-bagian naskah secara berurutan |
| config/metadata.tex | Judul, nama, NIM, program studi, tanggal, pembimbing, dan data lainnya |
| config/preamble.tex | Pengaturan font, margin, spasi, caption, header, dan penomoran |
| frontmatter/ | Sampul, halaman judul, pernyataan, rekomendasi, pengesahan, abstrak, dan daftar |
| chapters/ | Isi BAB I sampai BAB VI |
| bibliography/references.bib | Data referensi untuk sitasi dan Daftar Pustaka |
| appendices/ | Materi dan dokumen lampiran |
| assets/ | Logo, gambar, dan aset lain yang digunakan di dalam naskah |
| sample/main.pdf | PDF terbaru yang dihasilkan oleh build |
| .build/ | Berkas sementara LaTeX; dibuat otomatis dan tidak perlu diedit |

## Persiapan dan instalasi

Template menggunakan XeLaTeX, latexmk, Biber, dan paket LaTeX. Pada Ubuntu atau Debian, pasang dependensi build dan alat untuk memasang font dengan:

~~~sh
sudo apt update
sudo apt install latexmk texlive-xetex texlive-latex-extra \
  texlive-bibtex-extra texlive-lang-other biber cabextract curl fontconfig
~~~

Paket tersebut cukup dipasang sekali pada komputer atau VPS. Pasang Times New Roman dan Courier New dengan skrip berikut:

~~~sh
sudo ./scripts/install-fonts.sh
~~~

Skrip meminta persetujuan terhadap lisensi Microsoft, mengunduh arsip dari SourceForge, memeriksa checksum arsip dan setiap file font, lalu memasang hanya delapan varian Times New Roman dan Courier New ke sistem. Baca lisensi sebelum menyetujui. File font tidak disimpan atau dibundel di repository. Jika font sudah tersedia, langkah pemasangan ini dapat dilewati. Setelah instalasi, buka terminal pada folder proyek ini, yaitu folder yang berisi main.tex.

## Build PDF

Jalankan:

~~~sh
make
~~~

PDF terbaru akan disimpan atau ditimpa di sample/main.pdf. Berkas antara, termasuk log dan data bibliografi hasil pemrosesan, disimpan di .build/.

latexmk mengatur urutan XeLaTeX dan Biber secara otomatis, serta mengulang kompilasi yang diperlukan agar sitasi, Daftar Isi, nomor halaman, dan referensi silang diperbarui. Jalankan make setiap kali selesai mengubah berkas .tex, .bib, atau gambar. Jangan hanya menjalankan XeLaTeX satu kali.

Perintah build manual yang setara:

~~~sh
latexmk -outdir=.build -xelatex -interaction=nonstopmode \
  -file-line-error main.tex
cp .build/main.pdf sample/main.pdf
~~~

Untuk membersihkan berkas sementara lalu membangun ulang:

~~~sh
make clean
make
~~~

make clean tidak menghapus sample/main.pdf. PDF tersebut akan diperbarui setelah build berikutnya berhasil.

## Mulai mengisi dokumen

### 1. Lengkapi metadata

Buka config/metadata.tex dan ganti nilai dalam tanda kurung siku. Contohnya:

~~~latex
\newcommand{\JudulSkripsi}{[JUDUL PENELITIAN]}
\newcommand{\NamaMahasiswa}{[NAMA]}
\newcommand{\NIM}{[NIM]}
\newcommand{\TahunAkademik}{[ISI TAHUN AKADEMIK]}
~~~

Ganti teks di dalam kurung siku dengan data yang benar tanpa menghapus kurung kurawal perintah. Lengkapi tanggal, nama pembimbing dan penguji, NIPY, status kelulusan, serta data lain setelah datanya tersedia dan terverifikasi. Jangan mengisi tanda tangan, hasil ujian, atau data pustaka dengan informasi rekaan.

Logo diatur melalui perintah <code>\LogoUniversitas</code> pada berkas yang sama. File logo template berada di <code>assets/uhn-logo.png</code>.

### 2. Lengkapi halaman awal

Isi petunjuk dalam tanda kurung siku pada berkas-berkas di frontmatter/:

- abstrak.tex: abstrak maksimal 200 kata dan maksimal empat kata kunci.
- kata-pengantar.tex: maksud penyusunan, ucapan terima kasih, harapan, kota/tanggal, dan nama penulis.
- pernyataan.tex, rekomendasi.tex, pengesahan.tex: periksa redaksi dan lengkapi tanggal serta identitas pihak terkait setelah datanya resmi.

Urutan halaman sudah diatur di main.tex. Biasanya Anda tidak perlu mengubah berkas tersebut saat mengisi teks.

### 3. Isi bab

Ganti petunjuk di berkas yang sesuai pada chapters/:

| Berkas | Isi |
|---|---|
| 01-pendahuluan.tex | Pendahuluan |
| 02-tinjauan-pustaka.tex | Tinjauan pustaka |
| 03-landasan-teori.tex | Landasan teori |
| 04-perancangan-desain.tex | Perancangan dan desain |
| 05-hasil-pembahasan.tex | Hasil dan pembahasan |
| 06-penutup.tex | Kesimpulan dan saran |

Pertahankan perintah chapter dan section yang sudah tersedia, kecuali memang ingin mengubah struktur bab. Judul dan nomor bab/subbab dibuat otomatis.

PDF contoh juga memuat Lampiran B berisi contoh sitasi, gambar dan caption, tabel dan caption, persamaan, serta listing Python. Bagian itu hanya demonstrasi fitur template, bukan isi penelitian. Sebelum naskah final, hapus atau komentari baris <code>\input{appendices/contoh-fitur}</code> di <code>main.tex</code>, lalu isi lampiran sendiri. Hapus juga contoh referensi <code>lamport1994</code> dari <code>bibliography/references.bib</code> jika tidak mengutipnya di naskah.

## Menulis isi LaTeX

### Paragraf dan subbab

Ketik paragraf sebagai teks biasa. Pisahkan dua paragraf dengan satu baris kosong. Baris baru biasa di berkas sumber tidak membuat paragraf baru. Hindari memakai garis miring terbalik ganda untuk memulai paragraf; perintah pindah baris itu hanya dipakai pada konteks tertentu, misalnya tabel atau alamat.

~~~latex
Ini paragraf pertama. Baris baru di berkas sumber tetap menjadi bagian
paragraf yang sama saat dicetak.

Ini paragraf kedua. Baris kosong di antara teks membuat paragraf baru.
~~~

Buat subbab dengan <code>\section{...}</code> dan tingkat di bawahnya dengan <code>\subsection{...}</code>:

~~~latex
\section{Analisis Kebutuhan}
Tulis uraian untuk subbab ini.

\subsection{Kebutuhan Fungsional}
Tulis uraian yang lebih khusus di sini.
~~~

Gunakan <code>\textit{...}</code> untuk memiringkan istilah asing yang belum diserap ke Bahasa Indonesia. Karakter tertentu perlu ditulis dengan escape: gunakan <code>\%</code> untuk persen, <code>\&amp;</code> untuk ampersand, <code>\_</code> untuk garis bawah, dan <code>\#</code> untuk tanda pagar.

## Sitasi dan Daftar Pustaka

### Menambahkan sitasi

Tambahkan sitasi pada kalimat yang menggunakan sumber:

~~~latex
Metode tersebut telah digunakan pada penelitian sebelumnya \cite{nama2024}.
~~~

<code>nama2024</code> adalah kunci sitasi. Kunci pada perintah <code>\cite{...}</code> harus sama persis dengan kunci entri di <code>bibliography/references.bib</code>. Sitasi bernomor mengikuti gaya IEEE dan urutan kemunculan sumber. Sumber yang dikutip kembali akan menggunakan nomor yang sama.

Untuk mengutip beberapa sumber sekaligus, pisahkan kuncinya dengan koma, misalnya <code>\cite{nama2024,penulis2023}</code>. Untuk merujuk halaman tertentu, tambahkan catatan halaman sebelum kunci: <code>\cite[hlm. 10--12]{nama2024}</code>.

### Menambahkan data pustaka

Tambahkan satu entri BibLaTeX untuk setiap sumber yang benar-benar dikutip. Berikut pola artikel jurnal:

~~~bibtex
@article{nama2024,
  author       = {Nama Belakang, Nama Depan and Penulis Kedua},
  title        = {Judul Artikel},
  journaltitle = {Nama Jurnal},
  year         = {2024},
  volume       = {12},
  number       = {2},
  pages        = {10--18}
}
~~~

Pola buku:

~~~bibtex
@book{penulis2023,
  author    = {Nama Belakang, Nama Depan},
  title     = {Judul Buku},
  publisher = {Nama Penerbit},
  location  = {Kota},
  year      = {2023}
}
~~~

Pola halaman web:

~~~bibtex
@online{lembaga2025,
  author  = {{Nama Lembaga}},
  title   = {Judul Halaman},
  year    = {2025},
  url     = {https://alamat-sumber-yang-benar},
  urldate = {2025-05-10}
}
~~~

Ganti contoh tersebut dengan metadata asli; hapus field yang memang tidak tersedia. Jangan menebak penulis, tahun, halaman, DOI, atau URL. Simpan entri dalam <code>bibliography/references.bib</code>, lalu kutip dengan <code>\cite{...}</code> di salah satu berkas bab. Biber dijalankan otomatis saat <code>make</code>. Entri yang tidak pernah dikutip biasanya tidak dicetak di Daftar Pustaka.

Daftar Pustaka sudah dipanggil dari main.tex. Jangan mengetik isi daftar pustaka secara manual atau menambahkan heading yang kedua. Pastikan setiap kutipan memiliki entri yang sesuai.

> Pedoman melarang penggunaan web/blog sebagai landasan teori. Utamakan jurnal ilmiah, artikel hasil penelitian, dan buku yang relevan serta dapat diverifikasi.

## Gambar, tabel, persamaan, dan listing

### Gambar

Simpan gambar di assets/, lalu masukkan pada bagian bab yang membahasnya. Ganti nama file dan keterangannya sesuai isi:

~~~latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{assets/diagram-sistem.png}
  \caption{Diagram Sistem}
  \label{fig:diagram-sistem}
\end{figure}
~~~

Caption gambar diletakkan di bawah gambar. Rujuk di dalam paragraf dengan label:

~~~latex
Alur penelitian ditunjukkan pada Gambar~\ref{fig:diagram-sistem}.
~~~

Daftar Gambar dibuat otomatis dari caption. Pastikan nama file dan huruf besar/kecilnya sama persis dengan file di assets/.

Jika judul caption panjang, Anda dapat memberi judul pendek khusus untuk Daftar Gambar. Judul lengkap tetap muncul di bawah gambar:

~~~latex
\caption[Diagram Sistem]{Diagram Sistem Informasi Pengelolaan Data Mahasiswa}
~~~

### Tabel

Caption tabel diletakkan sebelum isi tabel. Contoh:

~~~latex
\begin{table}[htbp]
  \centering
  \caption{Contoh Data Pengujian}
  \label{tab:pengujian}
  \begin{tabular}{lcr}
    \toprule
    Skenario & Status & Waktu (detik) \\
    \midrule
    Login valid & Berhasil & 1.2 \\
    Login gagal & Ditolak & 0.8 \\
    \bottomrule
  \end{tabular}
\end{table}
~~~

Rujuk tabel dengan <code>Tabel~\ref{tab:pengujian}</code>. Daftar Tabel dibuat otomatis dari caption. Jangan mengetik nomor tabel sendiri; nomor tabel dibuat berdasarkan bab.

Untuk judul caption yang panjang, gunakan judul pendek pada daftar dan judul lengkap pada tabel:

~~~latex
\caption[Hasil Pengujian]{Hasil Pengujian Sistem pada Seluruh Skenario}
~~~

### Persamaan

Gunakan equation untuk persamaan bernomor:

~~~latex
\begin{equation}
  E = mc^2
  \label{eq:energi}
\end{equation}
~~~

Rujuk persamaan dengan <code>Persamaan~\eqref{eq:energi}</code>. Nomor persamaan dibuat otomatis per bab dan ditempatkan di sisi kanan.

### Listing kode

Gunakan lstlisting untuk potongan program. Template mengatur listing dengan font monospace 10 pt dan spasi tunggal, sesuai pedoman:

~~~latex
\begin{lstlisting}[language=Python]
def hitung_total(harga, jumlah):
    return harga * jumlah
\end{lstlisting}
~~~

Gunakan kode yang relevan dengan penelitian. Pertimbangkan untuk memindahkan listing sangat panjang ke lampiran.

### Kutipan langsung panjang

Untuk kutipan langsung yang lebih dari lima baris, gunakan kutipanpanjang agar jarak barisnya tunggal:

~~~latex
\begin{kutipanpanjang}
Masukkan kutipan langsung di sini. Cantumkan sitasi sumber setelah kutipan
dan pastikan teks serta sumbernya ditulis secara akurat.
\end{kutipanpanjang}
~~~

## Daftar Isi dan daftar otomatis lainnya

### Daftar Isi

Daftar Isi dibuat dari judul <code>\chapter</code>, <code>\section</code>, dan <code>\subsection</code>. Judul yang memakai perintah tersebut akan masuk otomatis beserta nomor halamannya. Jangan menulis Daftar Isi sendiri atau mengetik nomor halaman secara manual.

Halaman awal yang perlu muncul di Daftar Isi sudah diberi perintah <code>\addcontentsline</code>. Lampiran juga ditambahkan otomatis oleh <code>\MulaiLampiran</code>. Jika membuat bagian tanpa nomor yang harus tercatat di Daftar Isi, pola umumnya:

~~~latex
\chapter*{Judul Bagian}
\addcontentsline{toc}{chapter}{Judul Bagian}
~~~

Sebagian besar halaman awal template sudah mengatur ini, jadi jangan menambahkan perintah yang sama lagi ke berkas tersebut karena bisa membuat entri ganda.

### Daftar Tabel dan Daftar Gambar

Tambahkan caption pada setiap tabel dan gambar. LaTeX akan mengisi daftar yang sesuai beserta nomor dan halaman secara otomatis. Contoh:

- caption dalam figure masuk ke Daftar Gambar.
- caption dalam table masuk ke Daftar Tabel.

Jangan menambahkan baris daftar secara manual. Jika daftar masih kosong, periksa apakah elemen memiliki caption dan build kembali dengan make.

### Daftar Lampiran

Mulai setiap kelompok lampiran dengan perintah MulaiLampiran. Perintah ini membuat judul lampiran, nomor halaman berformat huruf dan angka, serta entri di Daftar Isi dan Daftar Lampiran. Contoh pemakaian ada di bagian [Lampiran](#lampiran).

### Daftar Pustaka

Daftar Pustaka diambil dari entri yang dikutip di seluruh bab. Untuk menambah atau memperbaiki item, edit bibliography/references.bib, kemudian jalankan make. Jangan mengubah nomor referensi secara manual.

## Header dan nomor halaman

Header dan footer halaman sudah diatur otomatis:

- Halaman awal menggunakan angka Romawi kecil di tengah bawah.
- Halaman isi biasa menampilkan nomor halaman di kanan atas.
- Halaman pembuka bab dan Daftar Pustaka menampilkan nomor di tengah bawah.
- Lampiran menggunakan format seperti A-1 di tengah bawah.

Pengaturan berada di <code>config/preamble.tex</code>, pada style <code>frontpages</code>, <code>mainpages</code>, dan <code>chapterpages</code>. Jangan menambahkan nomor halaman secara manual di berkas bab. Jika aturan prodi berubah, sesuaikan perintah <code>\fancypagestyle</code> supaya perubahan berlaku konsisten di seluruh dokumen.

Saat ini header halaman isi hanya menampilkan nomor di kanan atas, sesuai pedoman. Jika prodi meminta teks header lain, ubah definisi <code>mainpages</code> di <code>config/preamble.tex</code>. Baris <code>\fancyhead[R]{\thepage}</code> mengatur nomor kanan atas. Pastikan perubahan format header sudah disetujui prodi.

## Lampiran

Edit appendices/lampiran.tex. Isi lampiran dengan LaTeX atau sisipkan dokumen PDF. Contoh lampiran yang ditulis langsung:

~~~latex
\MulaiLampiran{A}{Dokumen Pendukung}
Isi lampiran yang dibuat langsung dengan LaTeX.
~~~

Untuk menyisipkan berkas PDF, letakkan file tersebut di appendices/ lalu gunakan:

~~~latex
\MulaiLampiran{A}{Dokumen Pendukung}
\includepdf[
  pages=-,
  pagecommand={\thispagestyle{chapterpages}}
]{appendices/dokumen-pendukung.pdf}
~~~

<code>pages=-</code> menyisipkan semua halaman. Untuk memilih halaman tertentu, gunakan misalnya <code>pages=1-3</code>. Untuk kelompok berikutnya, tambahkan blok lain dengan huruf berbeda, misalnya <code>\MulaiLampiran{B}{Hasil Pengujian}</code>. Nomor halamannya dimulai kembali dari B-1. Perintah contoh pada <code>appendices/lampiran.tex</code> dapat diduplikasi sesuai jumlah kelompok lampiran.

## Pemeriksaan dan kendala umum

Setiap kali selesai mengubah berkas .tex, .bib, atau gambar:

1. Jalankan make dari root proyek.
2. Buka sample/main.pdf dan periksa halaman yang berubah.
3. Pastikan teks tidak terpotong, tidak melewati margin, dan tidak ada halaman kosong yang tidak disengaja.
4. Jika memakai sitasi, pastikan nomor sitasi dan entri Daftar Pustaka muncul.
5. Periksa pesan build di terminal. Jika muncul tanda tanya pada sitasi atau referensi, jalankan make lagi dan pastikan kunci rujukannya benar.

Kendala umum:

| Masalah | Yang perlu diperiksa |
|---|---|
| latexmk atau xelatex tidak ditemukan | Pasang dependensi pada bagian Persiapan dan instalasi |
| Gambar tidak ditemukan | Pastikan file ada di assets/ dan path pada includegraphics benar |
| Sitasi tampil sebagai tanda tanya | Cocokkan kunci cite dengan kunci entri .bib, lalu jalankan make |
| Daftar belum berubah | Jalankan make; latexmk akan mengulang kompilasi yang diperlukan |
| Simbol persen, ampersand, atau garis bawah membuat error | Escape dalam teks sebagai \%, \&, atau \_ |

## Catatan format dan batasan

Ukuran kertas A4, margin kiri/atas 4 cm dan kanan/bawah 3 cm, Times New Roman 12 pt, indentasi 1 cm, serta spasi ganda diatur sesuai pedoman. Listing menggunakan Courier New 10 pt dan spasi tunggal. Abstrak, caption, daftar, kutipan panjang, dan pustaka memakai aturan spasi khusus.

Abstrak memakai spasi tunggal sesuai pedoman. Paragraf halaman pengesahan mengikuti spasi ganda umum; tabel identitas dan tabel Dewan Penguji memakai spasi tunggal dengan jarak antarbaris tambahan agar kolom tanda tangan tetap lega.

Template menghasilkan PDF. Pedoman lama juga menyebut berkas DOC; konfirmasikan kebutuhan itu kepada program studi karena konversi DOC tidak disediakan. Jurnal Tugas Akhir merupakan dokumen terpisah. Periksa aturan terbaru dari program studi sebelum menyerahkan naskah.

## Lisensi

Proyek ini menggunakan [lisensi MIT](LICENSE).
