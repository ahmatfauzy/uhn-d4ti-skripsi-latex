# Template Skripsi LaTeX

Fondasi awal untuk menulis skripsi menggunakan **LaTeX**. LaTeX adalah sistem typesetting berbasis teks; dokumen ini dikompilasi dengan **XeLaTeX**, dengan **latexmk** untuk menjalankan proses kompilasi berulang dan **Biber** untuk daftar pustaka.

## Struktur proyek

```text
.
├── main.tex                 # dokumen utama
├── Makefile                 # perintah build dan clean
├── config/                  # konfigurasi dan metadata
├── frontmatter/             # halaman awal dan abstrak
├── chapters/                # isi skripsi per bab
├── appendices/              # lampiran
└── bibliography/            # basis data referensi .bib
```

## Setup

1. Pasang distribusi LaTeX (misalnya TeX Live atau MiKTeX) yang menyediakan XeLaTeX, latexmk, dan Biber. Pada Ubuntu/Debian, paket yang diperlukan tersedia melalui `sudo apt install latexmk texlive-xetex texlive-latex-extra texlive-bibtex-extra biber`.
2. Buka folder proyek di editor teks. VS Code dengan ekstensi LaTeX Workshop bisa dipakai sebagai pilihan.
3. Dari terminal di folder proyek, jalankan `make` untuk menghasilkan `main.pdf`.

Kompilasi manual: `latexmk -xelatex -interaction=nonstopmode -file-line-error main.tex`. Jalankan `make clean` untuk membersihkan berkas hasil kompilasi.

Jika `make` melaporkan tool yang hilang, pasang komponen tersebut terlebih dahulu dan jalankan kembali. Kompilasi pertama dapat memerlukan beberapa putaran untuk membuat daftar isi, referensi silang, dan daftar pustaka.

## Mulai menulis

- Isi identitas di `config/metadata.tex`.
- Edit halaman judul dan abstrak di `frontmatter/frontmatter.tex`.
- Isi berkas bab di `chapters/` dan lampiran di `appendices/`.
- Tambahkan sumber ke `bibliography/references.bib`, lalu kutip menggunakan `\parencite{key}` atau `\textcite{key}`.

Konfigurasi margin, font, spasi, gaya sitasi, dan susunan bab masih generik. Sesuaikan setelah pedoman resmi skripsi tersedia.

## Lisensi

Proyek ini menggunakan lisensi [MIT](LICENSE).
