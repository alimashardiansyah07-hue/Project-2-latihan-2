#!/bin/bash

# Prompt untuk input pengguna
echo "Masukkan path direktori (contoh: /home/user):"
read dir

echo "Masukkan pola nama file (contoh: *.txt atau file*.log):"
read pattern

echo "Masukkan tanggal mulai modifikasi (format YYYY-MM-DD):"
read start_date

echo "Masukkan tanggal akhir modifikasi (format YYYY-MM-DD):"
read end_date

# Validasi input tanggal (opsional, tapi membantu)
if ! date -d "$start_date" >/dev/null 2>&1 || ! date -d "$end_date" >/dev/null 2>&1; then
    echo "Error: Format tanggal tidak valid. Gunakan YYYY-MM-DD."
    exit 1
fi

# Jalankan find untuk mencari file
# -newermt: file yang dimodifikasi setelah tanggal mulai
# ! -newermt: tidak setelah tanggal akhir (untuk batas atas)
results=$(find "$dir" -type f -name "$pattern" -newermt "$start_date" ! -newermt "$end_date" 2>/dev/null)

# Cek hasil
if [ -z "$results" ]; then
    echo "Tidak ada file yang cocok dengan kriteria eksistensi dan tanggal modifikasi."
else
    echo "File yang ditemukan:"
    echo "$results"
fi
