#!/bin/bash
# Tugas 11 - Script Otomasi Perusahaan (Backup Otomatis Terjadwal)

set -euo pipefail

LOG_FILE="/opt/provision/provision.log"
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
BACKUP_SCRIPT="/opt/provision/run_backup.sh"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

log "Provisioning dimulai - simulasi VM baru menyala"

# 1. Siapkan direktori data perusahaan & direktori tujuan backup
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"

# Buat file dummy perusahaan jika folder sumber masih kosong
if [ -z "$(ls -A "$SOURCE_DIR")" ]; then
    echo "id,produk,pendapatan" > "$SOURCE_DIR/laporan_keuangan.csv"
    echo "1,Layanan Cloud,15000000" >> "$SOURCE_DIR/laporan_keuangan.csv"
    echo "CREATE TABLE pelanggan (id INT, nama VARCHAR(100));" > "$SOURCE_DIR/schema_db.sql"
    log "File dummy perusahaan berhasil dibuat di $SOURCE_DIR"
fi

# 2. Buat script backup terpisah yang dipanggil oleh cron
cat << 'EOF' > "$BACKUP_SCRIPT"
#!/bin/bash
set -euo pipefail
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

LOG_FILE="/opt/provision/provision.log"
SOURCE_DIR="/data/penting"
BACKUP_DIR="/data/backup"
TIMESTAMP="$(date '+%Y%m%d-%H%M%S')"
TARGET="$BACKUP_DIR/backup-$TIMESTAMP"

mkdir -p "$TARGET"
rsync -a "$SOURCE_DIR/" "$TARGET/"
echo "$(date '+%Y-%m-%d %H:%M:%S') - [BACKUP] Berhasil menyalin data ke $TARGET" >> "$LOG_FILE"
EOF

chmod +x "$BACKUP_SCRIPT"

# 3. Jalankan backup pertama kali saat VM baru menyala
"$BACKUP_SCRIPT"
log "Backup awal selesai dijalankan"

# 4. Daftarkan jadwal cron (setiap 1 menit untuk simulasi/pengujian)
echo "* * * * * $BACKUP_SCRIPT" | crontab -
cron
log "Cron daemon aktif - backup otomatis dijadwalkan setiap 1 menit"

log "Provisioning selesai - memantau log otomasi..."

# Jaga container tetap hidup sekaligus tampilkan log cron secara live
tail -n 0 -f "$LOG_FILE"