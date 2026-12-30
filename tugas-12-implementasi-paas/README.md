# Tugas 12 (Pekan 12) — Implementasi PaaS

**Materi terkait:** Platform as a Service (PaaS).

## Studi Kasus

Pengembang FoodGo ingin fokus menulis **kode aplikasi Python** tanpa mau mengurus sistem operasi server, *patching* keamanan, atau konfigurasi web server — inilah nilai jual utama PaaS dibanding IaaS (Tugas 11).

## Catatan Biaya (Baca Sebelum Mulai)

Berbeda dari tugas lain di repo ini, tugas ini **memang perlu mendaftar akun** di penyedia PaaS — tapi tetap **gratis, tanpa tagihan**, selama kalian pakai tingkatan *free tier* dan tidak memasukkan data kartu pembayaran ke fitur berbayar. Rekomendasi platform yang **tidak meminta kartu kredit sama sekali** untuk tier gratis:

- **[Render](https://render.com/)** — free tier "Web Service", cukup daftar pakai akun GitHub, tidak perlu kartu kredit.
- **[PythonAnywhere](https://www.pythonanywhere.com/)** — free tier "Beginner", tidak perlu kartu kredit.

Jika kelompok kalian ingin coba platform lain (Railway, Fly.io, dll.) yang mungkin meminta verifikasi kartu, itu **pilihan opsional dan risiko kalian sendiri** — pastikan paham batas *free tier*-nya dan set budget alert, jangan sampai tertagih. Dosen **tidak mewajibkan** platform yang meminta kartu kredit.

## Tugas Kelompok

1. Gunakan skeleton aplikasi web sederhana di `app/app.py` (Flask) — lengkapi TODO agar aplikasi menampilkan info dasar (mis. nama kelompok, waktu server, dan endpoint `/health`).
2. **Uji lokal dulu** sebelum deploy:
   ```bash
   cd app
   python3 -m venv venv && source venv/bin/activate
   pip install -r requirements.txt
   python3 app.py
   # buka http://localhost:5000
   ```
3. Deploy ke platform PaaS pilihan kalian (ikuti tutorial resmi platform tsb — umumnya: hubungkan repo GitHub kalian, platform otomatis build & jalankan tanpa kalian mengatur OS/web server).
4. Catat **link aplikasi yang aktif** (URL publik) di `README.md`.
5. Tulis analisis: apa saja yang **tidak perlu kalian urus sendiri** dibanding jika ini dideploy manual sebagai IaaS di Tugas 11 (mis. OS patching, instalasi web server, konfigurasi port, TLS/HTTPS otomatis).

## Analisis yang Wajib Ditulis di `README.md`

1. Link aplikasi yang aktif + screenshot aplikasi diakses dari browser.
2. Tabel perbandingan **tanggung jawab kalian vs tanggung jawab platform** (kaitkan ke *Shared Responsibility* yang akan dibahas lebih dalam di Tugas 14).
3. Apa yang terjadi jika aplikasi kalian butuh **library sistem operasi khusus** yang tidak didukung platform PaaS (mis. driver khusus) — jelaskan kapan justru IaaS/kontainer custom (Tugas 11) lebih tepat dibanding PaaS.

## 1. Link Aplikasi Aktif dan Bukti Pengujian Browser

Aplikasi web Python/Flask milik kelompok **swk** telah di-deploy dan berjalan aktif di platform PaaS PythonAnywhere menggunakan runtime Python 3.13.

- **Halaman Utama (Index):** https://fart24.pythonanywhere.com/
- **Endpoint Health Check:** https://fart24.pythonanywhere.com/health
- **Direktori Aplikasi:** `/home/FarT24/komputasi-awan-dan-terdistribusi/tugas-12-implementasi-paas/app`
- **File Konfigurasi WSGI:** `/var/www/fart24_pythonanywhere_com_wsgi.py`

### Dokumentasi Pengujian

| No | File Screenshot | URL / Lokasi | Hasil Pengamatan |
| :-: | :--- | :--- | :--- |
| 1 | `01-lokal-index.png` | `http://127.0.0.1:5000` | Aplikasi berjalan di lokal dan menampilkan `Kelompok: swk \| Waktu server: 2026-12-30 18:05:36`. |
| 2 | `02-health-cek.png` | `http://127.0.0.1:5000/health` | Mengembalikan respons JSON `{"status":"ok","timestamp":"2026-12-30T18:06:03.277710"}`. |
| 3 | `03-pythonanywhere-live-index.png` | `https://fart24.pythonanywhere.com` | Aplikasi aktif secara publik dengan output `Kelompok: swk \| Waktu server: 2026-12-30 12:10:12` (zona waktu UTC server). |
| 4 | `04-pythonanywhere-live-health.png` | `https://fart24.pythonanywhere.com/health` | Endpoint publik merespons JSON `{"status":"ok","timestamp":"2026-12-30T12:10:29.375834"}`. |
| 5 | `05-pythonanywhere-dashboard.jpg` | Dashboard Web App PythonAnywhere | Status aktif untuk `FarT24.pythonanywhere.com`, Python 3.13, path source code, dan masa aktif tier gratis hingga 30 Januari 2027. |
| 6 | `06-pythonanywhere-wsgi-config.png` | `/var/www/fart24_pythonanywhere_com_wsgi.py` | Konfigurasi entry-point WSGI yang mendaftarkan path aplikasi ke `sys.path` dan memuat `from app import app as application`. |

#### Lampiran Screenshot

**1. Pengujian Lokal - Halaman Utama**
![Lokal Index](./bukti/01-lokal-index.png)

**2. Pengujian Lokal - Endpoint Health**
![Lokal Health](./bukti/02-health-cek.png)

**3. Pengujian Live PythonAnywhere - Halaman Utama**
![PythonAnywhere Live Index](./bukti/03-pythonanywhere-live-index.png)

**4. Pengujian Live PythonAnywhere - Endpoint Health**
![PythonAnywhere Live Health](./bukti/04-pythonanywhere-live-health.png)

**5. Dashboard Konfigurasi Web App PythonAnywhere**
![PythonAnywhere Dashboard](./bukti/05-pythonanywhere-dashboard.png)

**6. Konfigurasi File WSGI**
![PythonAnywhere WSGI Config](./bukti/06-pythonanywhere-wsgi-config.png)

---

## 2. Perbandingan Tanggung Jawab Kelompok vs Platform (Shared Responsibility)

Pada model Platform as a Service (PaaS) seperti PythonAnywhere, pengelolaan sistem terbagi antara pengembang dan penyedia platform:

| Aspek / Lapisan | Tanggung Jawab Kelompok (Pengembang) | Tanggung Jawab Platform (PythonAnywhere) |
| :--- | :--- | :--- |
| **Kode Aplikasi & Logika Bisnis** | Menulis dan memelihara kode Python/Flask, mendefinisikan route `/` dan `/health`, serta memastikan kode bebas dari celah keamanan. | Tidak ikut campur dalam logika maupun kualitas kode aplikasi pengguna. |
| **Konfigurasi WSGI & Dependensi** | Mengatur `fart24_pythonanywhere_com_wsgi.py`, menentukan `sys.path`, memilih versi Python (3.13), serta mengelola package/virtualenv aplikasi. | Menyediakan interpreter Python, mekanisme eksekusi WSGI, dan lingkungan terisolasi agar aplikasi dapat berjalan. |
| **Operasional Aplikasi & Akun** | Melakukan *Reload* setiap ada perubahan kode, memperpanjang masa aktif (*best before date*) akun gratis, serta menjaga kredensial dan *environment variable*. | Menyediakan antarmuka dashboard manajemen, sistem autentikasi platform, dan pencatatan trafik dasar. |
| **Web Server, Domain & HTTPS** | Memastikan endpoint merespons sesuai ekspektasi melalui URL publik. | Mengelola konfigurasi web server/reverse proxy, routing port 80/443, subdomain `*.pythonanywhere.com`, dan sertifikat SSL/TLS (HTTPS). |
| **Sistem Operasi & Runtime Dasar** | Tidak memiliki akses modifikasi; hanya memakai lingkungan yang disediakan. | Mengelola OS Linux, pembaruan keamanan (*security patching*), isolasi antar-tenant (*sandbox*), dan stabilitas runtime. |
| **Infrastruktur Fisik & Jaringan** | Tidak terlibat sama sekali. | Mengelola server fisik, storage, daya, pendinginan data center, virtualisasi, serta perlindungan jaringan dan mitigasi DDoS dasar. |

### Keterkaitan dengan Shared Responsibility Model

Pembagian tanggung jawab di atas merepresentasikan prinsip **Shared Responsibility Model** pada komputasi awan yang terbagi menjadi dua sisi:

- **Security of the Cloud (Penyedia Platform):** PythonAnywhere mengamankan lapisan fondasi layanan, mencakup perangkat keras fisik, jaringan data center, sistem operasi host, hingga isolasi antar-pengguna.
- **Security in the Cloud (Pengguna / Kelompok):** Kelompok tetap bertanggung jawab penuh atas komponen yang dijalankan di atas platform, mulai dari keamanan kode aplikasi, validasi input, pengelolaan data dan kredensial (*API keys*/database), hingga keamanan akses akun dashboard.

Dibandingkan IaaS, PaaS memindahkan beban operasional tingkat OS dan web server ke penyedia layanan. Meskipun demikian, risiko pada lapisan aplikasi—seperti bug endpoint, salah konfigurasi WSGI, atau kebocoran kredensial—tetap menjadi tanggung jawab penuh pengembang.

---

## 3. Kendala Library OS Khusus di PaaS dan Kapan IaaS / Kontainer Custom Lebih Tepat

### Dampak Kebutuhan Library OS Khusus pada PaaS

Di platform PaaS seperti PythonAnywhere, setiap pengguna berjalan di dalam *sandbox* terisolasi tanpa hak akses `root`/`sudo`. Jika aplikasi membutuhkan library sistem operasi khusus yang tidak tersedia secara bawaan (misalnya driver perangkat keras, driver database proprietary seperti ODBC/Oracle client tertentu, *shared library* `.so` versi spesifik, atau binary sistem via `apt-get`), maka:

1. **Instalasi Ditolak (*Permission Denied*):** Pengembang tidak dapat menjalankan package manager sistem (`apt`/`yum`), menulis ke direktori sistem seperti `/usr/lib`, atau memuat modul kernel.
2. **Gagal Build atau Runtime Error:** Package Python yang bergantung pada *header* C atau binary OS akan gagal dikompilasi saat instalasi, atau memicu error saat dijalankan (seperti `ImportError` maupun `OSError: cannot open shared object file`).
3. **Opsi Penanganan Terbatas:** Alternatif yang tersedia di PaaS terbatas pada menunggu dukungan penyedia platform, mengganti library dengan implementasi *pure-Python*, atau memindahkan proses tersebut ke layanan eksternal melalui API.

### Kapan IaaS atau Kontainer Custom (Tugas 11) Lebih Tepat Dibanding PaaS

IaaS (Virtual Machine) atau kontainer custom berbasis Docker (seperti pembuatan image custom lewat `Dockerfile` dan skrip provisioning pada Tugas 11) lebih tepat digunakan pada skenario berikut:

- **Dependensi Level OS dan Binary Custom:** Aplikasi memerlukan pustaka sistem, compiler, atau tools versi spesifik (seperti driver ODBC/JDBC khusus, OpenCV dengan modul custom, `ffmpeg`, atau pustaka OCR) yang harus dipasang langsung di level sistem operasi melalui `Dockerfile` atau akses `root` VM.
- **Kebutuhan Driver Hardware dan Akses Kernel:** Beban kerja membutuhkan akses langsung ke akselerator perangkat keras seperti GPU dengan versi driver CUDA/cuDNN tertentu, perangkat serial/IoT, atau konfigurasi kernel (`sysctl`) dan firewall tingkat rendah (`iptables`).
- **Arsitektur Jaringan dan Layanan Non-Standar:** Sistem membutuhkan kendali penuh atas reverse proxy atau load balancer (misalnya konfigurasi Nginx custom multi-instance), komunikasi di luar HTTP/HTTPS (socket TCP/UDP langsung), atau *background worker* jangka panjang yang tidak cocok dengan siklus request-response WSGI di PaaS.
- **Konsistensi Lingkungan dan Penghindaran Vendor Lock-in:** Tim memerlukan lingkungan eksekusi yang identik dari pengembangan lokal hingga produksi tanpa terikat struktur direktori, batasan runtime, atau kebijakan khusus satu penyedia PaaS.
- **Kebutuhan Isolasi dan Kepatuhan Keamanan Ketat:** Aplikasi mengolah data sensitif yang mensyaratkan jaringan privat terisolasi (VPC custom), kebijakan enkripsi disk terkendali, serta audit log hingga level sistem operasi.

PaaS tepat dipilih saat aplikasi mengikuti pola web standar dengan dependensi umum—seperti aplikasi Flask pada tugas ini—karena mempercepat proses deployment tanpa perlu mengurus server. Ketika kebutuhan sistem mulai menyentuh modifikasi OS, driver khusus, kustomisasi jaringan, atau portabilitas lintas-infrastruktur, IaaS dan kontainer custom menjadi pilihan yang lebih sesuai.


## Struktur Submission

```
tugas-12-implementasi-paas/
├── README.md      # Link aplikasi aktif + analisis
├── JURNAL.md       # Kendala saat deploy (error build, dsb)
├── app/
│   ├── app.py
│   └── requirements.txt
└── bukti/          # Screenshot aplikasi live + dashboard platform PaaS
```

## Rubrik Penilaian (Tugas 12)

| Komponen | Bobot | Kriteria |
|---|---|---|
| Aplikasi berhasil di-deploy & aktif | 40% | Link diakses dosen/asisten dan benar-benar berfungsi saat penilaian |
| Analisis tanggung jawab PaaS vs IaaS | 30% | Perbandingan konkret, bukan definisi umum |
| Bukti proses deploy | 15% | Screenshot dashboard platform, log build |
| Proses & kontribusi kelompok | 15% | `JURNAL.md`, commit history |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya ke AI langkah umum deploy ke platform PaaS untuk orientasi awal; **tidak boleh** meminta AI menuliskan isi `# TODO` di `app/app.py` atau menuliskan analisis akhir tanggung jawab PaaS vs IaaS. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- Karena hasil akhirnya adalah link publik yang bisa dicek langsung, dosen/asisten akan mengakses aplikasi kalian **secara langsung saat penilaian** — pastikan tetap aktif (tidak di-sleep karena tidak dipakai lama, atau kalian tahu cara membangunkannya) sampai jadwal penilaian selesai.
- `JURNAL.md` wajib mencatat langkah konfigurasi apa saja yang dilakukan di dashboard platform (bukan cuma "klik deploy") beserta screenshot tiap langkah penting di `bukti/`.
