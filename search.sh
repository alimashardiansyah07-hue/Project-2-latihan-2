#!/bin/bash

# Meminta input path direktori pencarian
echo "Masukkan path direktori untuk mencari file:"
read dir

# Validasi apakah direktori ada
if [ ! -d "$dir" ]; then
  echo "Direktori tidak ditemukan: $dir"
  exit 1
fi

# Meminta input pola file (contoh: *.txt)
echo "Masukkan pola file yang dicari (contoh: *.zip atau *.txt):"
read pattern

# Meminta input tanggal mulai modifikasi (format YYYY-MM-DD)
echo "Masukkan tanggal mulai modifikasi (format YYYY-MM-DD):"
read start_date

# Meminta input tanggal akhir modifikasi (format YYYY-MM-DD)
echo "Masukkan tanggal akhir modifikasi (format YYYY-MM-DD):"
read end_date

# Validasi format tanggal menggunakan date command
if ! date -d "$start_date" >/dev/null 2>&1; then
  echo "Error: Format tanggal mulai tidak valid. Gunakan format YYYY-MM-DD."
  exit 1
fi

if ! date -d "$end_date" >/dev/null 2>&1; then
  echo "Error: Format tanggal akhir tidak valid. Gunakan format YYYY-MM-DD."
  exit 1
fi

# Hitung tanggal keesokan harinya untuk end_date agar mencakup seluruh hari terakhir
next_day=$(date -I -d "$end_date + 1 day")

# Menjalankan find dengan rentang tanggal modifikasi yang benar
results=$(find "$dir" -type f -name "$pattern" -newermt "$start_date" ! -newermt "$next_day" 2>/dev/null)

# Cek dan tampilkan hasil
if [ -z "$results" ]; then
  echo "Tidak ada file yang cocok dengan kriteria eksistensi dan tanggal modifikasi."
else
  echo "File yang ditemukan:"
  echo "$results"
fi
