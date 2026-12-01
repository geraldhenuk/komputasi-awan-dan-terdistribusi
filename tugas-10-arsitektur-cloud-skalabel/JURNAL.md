# Jurnal Proses — Tugas 10

## Setup Nginx & multi-instance
- Kendala saat konfigurasi upstream: Menyelaraskan nama host backend pada blok `upstream` di `nginx/nginx.conf` (`app1`, `app2`, `app3`, lalu `app4`) dengan nama *service* di `docker-compose.yml` agar resolusi DNS internal Docker terbaca dengan baik, mengarahkan `proxy_pass` ke *upstream* yang sesuai, serta memastikan Nginx di-*reload* atau di-*restart* setiap kali konfigurasi diperbarui.

## Hasil Load Test Horizontal (3 instance)
- Distribusi request per instance: `app2`: 100 request, `app1`: 100 request, `app3`: 100 request dari total 300 request (concurrency 30), selesai dalam 1,03 detik dengan latensi rata-rata 85,47 ms dan latensi maksimal 482,77 ms (tanpa error terlihat pada hasil pengujian).

## Hasil Setelah Scale-up (4 instance)
- Distribusi request per instance: `app1`: 75 request, `app2`: 75 request, `app3`: 75 request, `app4`: 75 request dari total 300 request (concurrency 30), selesai dalam 0,76 detik dengan latensi rata-rata 63,76 ms dan latensi maksimal 219,43 ms. Beban tiap instance turun dari 100 menjadi 75 request, waktu total lebih singkat, dan latensi turun dibanding skenario 3 instance.

## Hasil Vertical Scaling (1 instance besar)
- Latensi/kegagalan dibanding horizontal: Seluruh 300 request (concurrency 30) ditangani oleh 1 instance (`app-vertical`), selesai dalam 0,71 detik dengan latensi rata-rata 59,55 ms dan latensi maksimal 193,86 ms (tanpa error terlihat pada hasil pengujian). Pada uji beban kecil ini latensi rata-ratanya sedikit lebih rendah dibanding horizontal (63,76–85,47 ms), tetapi seluruh beban bertumpu pada satu node sehingga berisiko menjadi *single point of failure* dan terbatas kapasitas *hardware* saat lonjakan besar.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-01 | Gemini | Meminta rancangan simulasi Load Balancer Nginx dengan multi-instance di Docker Compose, skrip load test konkuren, serta kerangka analisis Tugas 10 untuk studi kasus TicketGo. | Memberikan kerangka struktur `upstream` Nginx, alur skrip `load_test.py`, langkah pengujian horizontal (3 & 4 instance) versus vertical scaling, serta poin analisis *auto-scaling*. | Tim menyesuaikan kode di lingkungan lokal (Docker Compose & VS Code), menjalankan load test sendiri, memasukkan angka output terminal aktual ke laporan dan jurnal, serta menyusun penjelasan akhir secara mandiri. |