# Jurnal Proses — Tugas 12

## Platform PaaS dipilih
- Nama platform & alasan: **PythonAnywhere** (free tier *Beginner*) — dipilih karena gratis tanpa perlu kartu kredit, konfigurasi aplikasi Flask lewat dashboard mudah dipahami, dan langsung mendapatkan subdomain HTTPS aktif (`fart24.pythonanywhere.com`). Konfigurasi yang diatur meliputi **Source code** dan **Working directory** di `/home/FarT24/komputasi-awan-dan-terdistribusi/tugas-12-implementasi-paas/app`, versi **Python 3.13**, serta file WSGI (`/var/www/fart24_pythonanywhere_com_wsgi.py`) yang diarahkan ke folder `app` dengan `from app import app as application`. Masa aktif *free tier* berlaku sampai **30 Januari 2027**.

## Kendala saat deploy
- Error build/start yang ditemui dan cara mengatasinya: Tidak ada error fatal yang sampai menggagalkan deploy. Hal yang perlu dipastikan hanya *path* folder `app` pada file konfigurasi WSGI sudah tepat, lalu menekan tombol **Reload** di tab **Web** agar perubahan terbaca. Selain itu, terdapat perbedaan zona waktu antara lokal (`18:05:36` WIB) dan server PythonAnywhere (`12:10:12` UTC).

## Link aplikasi aktif
- Aplikasi utama: `https://fart24.pythonanywhere.com`
- Endpoint `/health`: `https://fart24.pythonanywhere.com/health`

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 30 Des 2026 | Gemini | Menanyakan langkah umum pengerjaan dan deploy Tugas 12 di Windows | Memberikan panduan perintah `venv` di Windows PowerShell, langkah umum deploy ke Render/PythonAnywhere, dan daftar screenshot untuk folder `bukti/`. | Digunakan sebagai panduan awal saja; kode `app/app.py`, proses deploy di PythonAnywhere, dan analisis akhir dikerjakan sendiri oleh kelompok. |
| 30 Des 2026 | Gemini | Meminta bantuan merapikan isi `JURNAL.md` sesuai template tugas berdasarkan bukti screenshot | Membantu menyusun informasi konfigurasi dari screenshot dashboard PythonAnywhere ke dalam format template `JURNAL.md`. | Diperiksa kembali oleh kelompok agar sesuai dengan kondisi aktual saat pengerjaan sebelum di-commit ke GitHub. |