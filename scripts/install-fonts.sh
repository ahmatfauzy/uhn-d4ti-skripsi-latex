#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Jalankan dengan sudo: sudo ./scripts/install-fonts.sh" >&2
  exit 1
fi

cat <<'NOTICE'
Skrip ini mengunduh hanya Times New Roman dan Courier New dari arsip
Microsoft TrueType Core Fonts. File font tidak disimpan di repository.
Lisensi Microsoft: https://www.microsoft.com/typography/fontpack/eula.htm
NOTICE

read -r -p "Apakah Anda menyetujui lisensi Microsoft untuk font ini? [y/N] " answer
case "$answer" in
  y|Y|yes|YES) ;;
  *) echo "Instalasi dibatalkan; lisensi tidak disetujui." >&2; exit 1 ;;
esac

command -v curl >/dev/null
command -v cabextract >/dev/null
command -v fc-cache >/dev/null

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT
fontdir=/usr/local/share/fonts/truetype/mscorefonts-required
mkdir -p "$fontdir"

download_archive() {
  local archive=$1
  local checksum=$2
  curl --fail --location --silent --show-error \
    "https://downloads.sourceforge.net/corefonts/$archive" \
    --output "$workdir/$archive"
  printf '%s  %s\n' "$checksum" "$workdir/$archive" | sha256sum --check
}

extract_font() {
  local archive=$1
  local internal_name=$2
  local installed_name=$3
  local checksum=$4
  local extractdir="$workdir/$archive.extracted"
  mkdir -p "$extractdir"
  cabextract --quiet --directory "$extractdir" "$workdir/$archive"
  printf '%s  %s\n' "$checksum" "$extractdir/$internal_name" | sha256sum --check
  install --mode=0644 "$extractdir/$internal_name" "$fontdir/$installed_name"
}

download_archive times32.exe db56595ec6ef5d3de5c24994f001f03b2a13e37cee27bc25c58f6f43e8f807ab
extract_font times32.exe Times.TTF Times_New_Roman.ttf 4e98adeff8ccc8ef4e3ece8d4547e288ff85fdc9c7ca711a4599c234874bbe86
extract_font times32.exe Timesbd.TTF Times_New_Roman_Bold.ttf 4357b63cef20c01661a53c5dae70ffd20cb4765503aaed6d38b17a57c5a90bff
extract_font times32.exe Timesi.TTF Times_New_Roman_Italic.ttf c25ae529b4cecdbca148b6ccb862ee0abad770af8b1fd29c8dba619d1b8da78a
extract_font times32.exe Timesbi.TTF Times_New_Roman_Bold_Italic.ttf 192e1b0d18e90334e999a99f8c32808d6a2e74b3698b8cd90c943c2249a46549

download_archive courie32.exe bb511d861655dde879ae552eb86b134d6fae67cb58502e6ff73ec5d9151f3384
extract_font courie32.exe cour.ttf Courier_New.ttf 6715838c52f813f3821549d3f645db9a768bd6f3a43d8f85a89cb6875a546c61
extract_font courie32.exe courbd.ttf Courier_New_Bold.ttf edf8a7c5bfcac2e1fe507faab417137cbddc9071637ef4648238d0768c921e02
extract_font courie32.exe couri.ttf Courier_New_Italic.ttf f3f6b09855b6700977e214aab5eb9e5be6813976a24f894bd7766e92c732fbe1
extract_font courie32.exe courbi.ttf Courier_New_Bold_Italic.ttf 66dbfa20b534fba0e203da140fec7276a45a1069e424b1b9c35547538128bbe8

fc-cache --force "$fontdir"
echo "Times New Roman dan Courier New berhasil dipasang di $fontdir."
