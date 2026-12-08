# Jurnal Proses — Tugas 11

## Pemilihan skenario otomasi
- **Skenario dipilih & alasan:** Backup otomatis terjadwal menggunakan `cron` dan skrip `/opt/provision/run_backup.sh` untuk menyalin data penting perusahaan (`/data/penting`, berisi `laporan_keuangan.csv` dan `schema_db.sql`) ke direktori arsip `/data/backup` dengan format folder `backup-YYYYMMDD-HHMMSS`. Skenario ini dipilih karena mencerminkan kebutuhan otomasi dasar pada server IaaS, mudah diuji di dalam container, dan menghasilkan bukti konkret berupa folder snapshot baru serta log eksekusi berulang.

## Kendala saat build/run
- Layanan `cron` tidak menyala otomatis hanya dengan memulai container tanpa mengaktifkannya di dalam skrip startup, sehingga daemon `cron` dijalankan secara eksplisit di `provision.sh` sebelum memantau log (`tail -n 0 -f "$LOG_FILE"`).
- Perlu memastikan format *line ending* file skrip (LF vs CRLF) agar perintah Bash dan *cron job* berjalan mulus di lingkungan Linux container.
- Diperlukan verifikasi lanjutan setelah *container* berjalan beberapa siklus menit untuk memastikan `cron` tidak hanya jalan sekali, tetapi konsisten membuat snapshot baru setiap interval jadwal.

## Bukti otomasi berjalan
- **Ringkasan hasil (detail lengkap di folder `bukti/`):**
  - `01-docker-ps-dan-logs.png`: Menunjukkan container `server-perusahaan` (`vm-backup-otomasi:v1`) aktif dengan entrypoint `./provision.sh`, melakukan provisioning awal pada `2026-12-08 14:45:28`, dan menjalankan backup terjadwal pertama pada `14:46:01`.
  - `02-verifikasi-backup-cron.png`: Memverifikasi eksekusi backup berulang (`14:46:01` dan `14:47:01`), daftar folder snapshot di `/data/backup` beserta isinya (`laporan_keuangan.csv` dan `schema_db.sql`), serta jadwal aktif `crontab -l` (`* * * * * /opt/provision/run_backup.sh`).
  - `provision.log`: Mencatat alur lengkap sejak provisioning dimulai (`14:45:28`) hingga backup terjadwal berjalan tiap menit sampai `14:52:01`.

  ## Analisis Fungsi Script provision.sh

| Bagian Script | Fungsi | Dampak Jika Dihapus |
|---|---|---|
| `set -euo pipefail` | Mengatur penanganan error Bash | Kesalahan tertentu berpotensi tidak terdeteksi |
| `mkdir -p` | Membuat direktori sumber dan backup | Direktori mungkin tidak tersedia |
| Pembuatan file dummy | Menyiapkan data pengujian | Tidak ada data awal untuk dicadangkan |
| `rsync -a` | Menyalin data ke folder backup | Data tidak tersalin |
| `crontab` | Menjadwalkan backup | Backup berkala tidak berjalan |
| `tail -n 0 -f` | Menjaga container tetap berjalan dan memantau log | Container dapat berhenti setelah script selesai |

## Log Penggunaan AI (Level 2)
| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-08 | Gemini | Diskusi alur skenario backup otomatis di container Ubuntu 22.04 dan garis besar poin analisis IaaS / perbedaan Docker vs VM. | Menyarankan alur `provision.sh` dengan *cron* + skrip backup, pencatatan log, serta garis besar poin analisis IaaS, isolasi kernel, dan estimasi biaya VM cloud. | Menulis ulang dan menyesuaikan `Dockerfile`, `provision.sh`, serta skrip backup sesuai kebutuhan kelompok, menguji langsung di Docker lokal, mengambil bukti ke `bukti/`, dan menyusun analisis serta jurnal dengan bahasa sendiri. |