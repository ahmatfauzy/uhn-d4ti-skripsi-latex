# Template Tugas Akhir D4 Teknik Informatika UHN

Template LaTeX awal berdasarkan `docs/PEDOMAN_SKRIPSI.md`. Isi dan format mengikuti pedoman yang diberikan; data yang belum tersedia (judul, tanggal, pembimbing, penguji, dan ketua prodi) ditandai `[ISI ...]` di `config/metadata.tex`.

## Struktur

```text
main.tex                 dokumen utama dan urutan bagian
config/                  tata letak dan metadata terpusat
frontmatter/             sampul, halaman awal, abstrak, daftar
chapters/                BAB I sampai BAB VI
appendices/              materi lampiran
bibliography/             referensi BibLaTeX
assets/                  aset tambahan naskah, termasuk logo UHN
docs/                    pedoman skripsi
sample/                  PDF contoh hasil kompilasi
```

## Toolchain dan build

Gunakan XeLaTeX, `latexmk`, Biber, dan paket LaTeX `fontspec`, `geometry`, `setspace`, `titlesec`, `tocloft`, `biblatex-ieee`, `listings`, `pdfpages`, serta `caption`. Di Ubuntu/Debian, instalasi dasar:

```sh
sudo apt update
sudo apt install latexmk texlive-xetex texlive-latex-extra texlive-bibtex-extra texlive-lang-other biber
```

Kompilasi dari root proyek dengan `make`. Hasil PDF terbaru selalu disimpan/ditimpa di `sample/main.pdf`; berkas sementara LaTeX berada di `.build/`. `make clean` membersihkan berkas sementara dan mempertahankan PDF contoh terakhir. Build manual: `latexmk -xelatex -interaction=nonstopmode -file-line-error main.tex`.

Template ini menghasilkan PDF. Pedoman lama juga menyebut berkas DOC; konfirmasikan kebutuhan itu kepada program studi karena konversi DOC tidak disediakan oleh template ini. Jurnal Tugas Akhir merupakan dokumen terpisah dan tidak termasuk naskah ini.


## Mulai mengisi

1. Isi judul dan field `[ISI ...]` di `config/metadata.tex`. Identitas mahasiswa, prodi, fakultas, universitas, kota, tahun akademik, gelar, NIM, dan logo sudah diatur di sana.
2. Isi abstrak (maksimum 200 kata, maksimal empat kata kunci) dan kata pengantar di `frontmatter/`.
3. Tulis materi di berkas BAB I–VI. Tambahkan sitasi dengan `\cite{key}` dan sumber yang benar-benar digunakan di `bibliography/references.bib`.
4. Untuk lampiran, duplikasi pola `\MulaiLampiran{A}{Judul}` dalam `appendices/lampiran.tex`. Dokumen PDF asli dapat disisipkan dengan `\includepdf`.

## Cara menulis isi

Buka berkas bab yang sesuai di folder `chapters/`, lalu ganti teks petunjuk dalam tanda kurung siku. Paragraf ditulis sebagai teks biasa; pisahkan paragraf dengan satu baris kosong. Buat subbab dengan `\section{Judul Subbab}` dan tingkat di bawahnya dengan `\subsection{Judul}`. Nomor bab dan subbab dibuat otomatis.

Contoh sitasi: `Hasil penelitian sebelumnya menjadi dasar penelitian ini \cite{nama2024}.` Tambahkan entri dengan kunci yang sama ke `bibliography/references.bib`:

```bibtex
@article{nama2024,
  author       = {Nama Penulis},
  title        = {Judul Artikel},
  journaltitle = {Nama Jurnal},
  year         = {2024},
  volume       = {1},
  number       = {2},
  pages        = {10--18}
}
```

Ganti contoh metadata dengan data sumber yang benar. Sitasi dan daftar pustaka bernomor IEEE akan diperbarui saat kompilasi.

Contoh gambar (letakkan file di `assets/`):

```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{assets/diagram-sistem.png}
  \caption{Diagram Sistem}
  \label{fig:diagram-sistem}
\end{figure}
```

Rujuk di teks dengan `Gambar~\ref{fig:diagram-sistem}`. Untuk tabel, gunakan `table`, `tabular`, `\caption{...}` dan `\label{tab:...}`; letakkan caption tabel sebelum `tabular`. Persamaan bernomor bisa ditulis di lingkungan `equation`, lalu dirujuk dengan `\label` dan `\ref`.

Untuk kutipan langsung yang lebih dari lima baris, gunakan `kutipanpanjang` agar spasinya tunggal. Istilah asing yang belum diserap ke Bahasa Indonesia ditulis miring dengan `\textit{...}`.

Setelah menulis atau mengubah isi, jalankan `make` dari root proyek. Buka `sample/main.pdf` untuk memeriksa hasil, lalu perbaiki peringatan/error yang dilaporkan kompilator. Jangan mengedit PDF secara langsung; sumber yang diedit adalah berkas `.tex` dan `.bib`.

## Catatan format

Ukuran A4, margin kiri/atas 4 cm dan kanan/bawah 3 cm, font 12 pt, indentasi 1 cm, spasi ganda, nomor bab Romawi, subbab/ilustrasi/persamaan Arab per bab, dan referensi IEEE numerik dikonfigurasi sesuai pedoman. Font bebas TeX Gyre Termes dan TeX Gyre Cursor digunakan sebagai padanan yang tersedia lintas sistem; font proprietary Times New Roman/Courier New tidak dibundel. Logo PNG yang disediakan berada di `assets/uhn-logo.png`.

Daftar tabel dan gambar dibuat dari caption LaTeX; daftar lampiran dibuat dari entri `\entriLampiran{...}`. Logo bersumber dari `assets/uhn-logo.png`. Jangan mengisi nama atau tanda tangan pembimbing/penguji, tanggal, hasil kelulusan, maupun metadata pustaka dengan data rekaan. Periksa keluaran PDF secara visual sebelum penyerahan.

## Lisensi

Proyek ini menggunakan [lisensi MIT](LICENSE).
