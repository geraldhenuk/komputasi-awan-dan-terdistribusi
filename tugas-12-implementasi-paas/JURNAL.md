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
| 30 Des 2026 | Gemini | Menanyakan langkah umum setup environment Flask di Windows serta konfigurasi dasar deployment WSGI di PythonAnywhere. | Memberikan referensi perintah aktivasi `venv` di Windows PowerShell, contoh konfigurasi entry-point WSGI (`sys.path` dan objek `application`), serta daftar checklist pengujian lokal dan live. | Digunakan sebagai referensi teknis awal; penulisan kode `app/app.py`, penyesuaian `/var/www/fart24_pythonanywhere_com_wsgi.py`, proses deploy ke `fart24.pythonanywhere.com`, dan pengambilan bukti di folder `bukti/` dilakukan mandiri oleh kelompok. |
| 30 Des 2026 | Gemini | Meminta bahan pemetaan *Shared Responsibility Model* pada PaaS serta skenario teknis jika aplikasi memerlukan library OS khusus dibanding IaaS/kontainer custom. | Menjelaskan pembagian *Security of the Cloud* vs *Security in the Cloud* dan dampak pembatasan akses `root` di *sandbox* PaaS terhadap dependensi level OS atau driver khusus. | Poin konseptual diverifikasi ulang, lalu disesuaikan langsung dengan komponen aktual yang dikelola kelompok di PythonAnywhere (Python 3.13, *Reload*, WSGI) dan dibandingkan dengan praktik kontainer Docker pada Tugas 11. |
| 30 Des 2026 | Gemini | Meminta bantuan penyusunan format tabel Markdown dan perapian struktur laporan `README.md` dari hasil pengujian yang sudah selesai. | Menyusun kerangka tabel hasil pengujian, tabel perbandingan tanggung jawab, dan format penulisan lampiran screenshot. | Seluruh isi diperiksa ulang, disesuaikan dengan output aktual (timestamp, URL, dan nama file di folder `bukti/`), serta disunting kembali agar konsisten dengan gaya penulisan kelompok. |