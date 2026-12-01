# Jurnal Proses — Tugas 9

## Diskusi deployment model
- Opsi yang dipertimbangkan dan kenapa akhirnya memilih salah satu: Kelompok mempertimbangkan Private Cloud murni, Public Cloud murni, dan Hybrid Cloud untuk Sistem Data Kependudukan. Private Cloud murni dinilai kurang elastis saat lonjakan akses musiman (pemilu atau pendaftaran sekolah) dan kurang efisien kapasitasnya di luar masa puncak, sedangkan Public Cloud murni ditolak karena kedaulatan infrastruktur tidak sepenuhnya di bawah kendali negara serta berisiko terkait UU PDP dan multi-tenancy. Oleh karena itu, kelompok memilih **Hybrid Cloud** agar data inti kependudukan/biometrik tetap aman terkendali di Private Cloud sementara layanan/gerbang akses yang menghadapi lonjakan trafik dapat diskalakan melalui Public Cloud.

## Diskusi service model per komponen
- Kelompok memetakan komponen sistem berdasarkan tingkat sensitivitas data dan kebutuhan skalabilitas: **IaaS (Hybrid Cloud)** untuk basis data kependudukan/biometrik inti serta infrastruktur komputasi/jaringan agar kontrol OS, jaringan, enkripsi, dan ekspansi kapasitas tetap terjaga; **PaaS (Hybrid / Public Cloud)** untuk API gateway, layanan verifikasi KYC, dan antrean pesan agar *auto-scaling*, *rate limiting*, dan manajemen *runtime* lebih cepat; serta **SaaS (dengan pembatasan data & SSO)** untuk portal pengecekan status, *monitoring*, dan notifikasi tanpa menyimpan data biometrik/PII mentah.

## Log Penggunaan AI (Level 2)

> Wajib diisi sesuai kebijakan Level 2 di [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Tulis "Tidak memakai AI" pada baris pertama jika memang tidak dipakai. Hanya untuk brainstorming ide/outline — bukan untuk kode/analisis/teks akhir.

| Tanggal | Tool AI | Prompt yang diberikan | Ringkasan saran/ide AI | Bagaimana diolah jadi tulisan/kode sendiri |
|---|---|---|---|---|
| 2026-12-01 | Gemini | Diskusi kerangka analisis Tugas 9 (Cloud Delivery & Deployment Model) untuk studi kasus Sistem Data Kependudukan, pemetaan karakteristik NIST, service model, risiko, dan alternatif. | Memberikan kerangka poin 1–4, ide pemetaan karakteristik NIST ke kerahasiaan vs skalabilitas, serta contoh risiko sinkronisasi/akses instansi dan perbandingan deployment model. | Tim menyaring dan merumuskan ulang argumen, menyesuaikan pemetaan komponen dan mitigasi risiko sesuai konteks UU PDP & KYC, serta menyusun draf akhir `README.md` dan `JURNAL.md` secara mandiri. |
