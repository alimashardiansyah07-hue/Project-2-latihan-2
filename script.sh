#!/bin/bash

# Folder sumber yang ingin di-backup
SOURCE_DIR="$HOME/alimashar0/tugas 2 latihan 2/copy"

# Folder tujuan backup
BACKUP_DIR="$HOME/alimashar0/tugas 2 latihan 2/copy/backup"

# Membuat folder backup jika belum ada
mkdir -p "$BACKUP_DIR"

# Membuat timestamp untuk nama file backup
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Nama file backup
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Mengecek apakah folder sumber ada
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Folder sumber tidak ditemukan: $SOURCE_DIR"
    exit 1
fi

# Membuat arsip backup
tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .

# Memberi tahu user bahwa proses backup selesai
echo "Backup selesai! File backup tersimpan di: $BACKUP_FILE"
