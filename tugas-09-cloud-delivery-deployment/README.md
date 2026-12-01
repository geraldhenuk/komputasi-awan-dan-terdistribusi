# Tugas 9 (Pekan 9) — Cloud Delivery & Deployment Model

**Materi terkait:** Karakteristik esensial cloud computing (NIST SP 800-145), Deployment Model (Public/Private/Hybrid/Community), Service Model (IaaS/PaaS/SaaS).

> Bagian 2 mata kuliah ini murni **analisis & desain di atas kertas** — tidak ada biaya cloud sama sekali, karena tugas berhenti di tahap rekomendasi, bukan implementasi nyata (implementasi baru mulai Tugas 11).

## Studi Kasus

Pemerintah ingin membangun **Sistem Data Kependudukan** (nama, NIK, alamat, data biometrik) yang:
- Sangat **rahasia** (data pribadi warga negara, diatur UU Perlindungan Data Pribadi).
- Diakses oleh **ribuan instansi** (dukcapil daerah, kepolisian, bank untuk verifikasi KYC) dengan pola akses yang **tidak rata** (lonjakan saat musim pemilu/pendaftaran sekolah).
- Butuh **skalabilitas** agar tidak downtime saat lonjakan akses, tapi **tidak boleh** datanya berada di infrastruktur yang tidak terkendali penuh oleh negara.

## Tugas Kelompok

1. **Rekomendasikan Deployment Model** (Public / Private / Hybrid / Community Cloud) yang paling tepat untuk sistem ini. Jelaskan alasannya berdasarkan **karakteristik NIST** (on-demand self-service, broad network access, resource pooling, rapid elasticity, measured service) dikaitkan dengan kebutuhan kerahasiaan vs skalabilitas.

Rekomendasi dari kami untuk Deployment Model: **Hybrid Cloud**
Sistem Data Kependudukan membutuhkan **kerahasiaan maksimal** untuk data inti (NIK, biometrik, alamat) sekaligus **skalabilitas tinggi** untuk akses publik. Tidak ada satu deployment model tunggal yang memenuhi keduanya, sehingga dipilih **Hybrid Cloud**: Private Cloud untuk data inti, Public Cloud untuk portal publik non-sensitif.

Alasan berdasarkan NIST
| Karakteristik NIST | Kebutuhan Sistem Kependudukan | Implikasi Deployment |
|---|---|---|
| **On-demand self-service** | Lonjakan akses saat pemilu/pendaftaran sekolah butuh tambahan resource dalam hitungan menit | Public Cloud menyediakan self-service instan; Private Cloud pemerintah terbatas kapasitas fisik dan butuh pengadaan berbulan-bulan |
| **Broad network access** | Ribuan instansi (bank KYC, kepolisian, dukcapil daerah) mengakses dari berbagai lokasi | Portal publik di Public Cloud mudah diakses; database inti di Private Cloud hanya diakses via API gateway terbatas |
| **Resource pooling** | Data biometrik & NIK tidak boleh tercampur dengan tenant lain | Private Cloud menjamin isolasi resource penuh; Public Cloud hanya untuk data agregat/anonim |
| **Rapid elasticity** | Lonjakan trafik tidak boleh menyebabkan downtime layanan publik | Public Cloud auto-scale untuk portal; Private Cloud tidak elastis untuk beban variabel |
| **Measured service** | Anggaran pemerintah terbatas, perlu transparansi biaya | Public Cloud pay-as-you-go cocok untuk beban variabel; Private Cloud fixed cost untuk data inti |

**Kesimpulan:** Data inti kependudukan (NIK, biometrik, alamat) disimpan di **Private Cloud** yang dikendalikan penuh oleh negara untuk memenuhi UU PDP. Portal pengecekan status dan layanan publik ditempatkan di **Public Cloud** agar dapat diskalakan saat lonjakan akses tanpa membahayakan data sensitif. Keduanya dihubungkan oleh API gateway dengan tokenisasi.

2. **Rekomendasikan Service Model** (IaaS / PaaS / SaaS) yang tepat untuk komponen-komponen berbeda dari sistem ini (boleh berbeda service model untuk komponen berbeda, mis. database inti vs portal publik untuk pengecekan status).

| Komponen Sistem | Service Model | Alasan Pemilihan |
| :--- | :--- | :--- |
| **Basis Data Kependudukan, Biometrik Inti & Infrastruktur Komputasi/Jaringan** (NIK, biometrik, *VM*, *load balancer*, *network bridge*) | **IaaS** (*Hybrid Cloud*) | Memberikan kendali penuh atas sistem operasi, partisi jaringan, enkripsi, dan kedaulatan data inti di segmen *private*, sekaligus memungkinkan ekspansi *VM/node* komputasi ke segmen *public* (*cloud bursting*) saat lonjakan trafik musiman. |
| **API Gateway, Layanan Verifikasi KYC & *Message Queue*** (validasi NIK untuk bank/kepolisian, antrean lonjakan trafik) | **PaaS** (*Hybrid / Public Cloud*) | Mempercepat *auto-scaling*, *rate limiting*, dan manajemen *runtime/container* saat lonjakan akses pemilu atau pendaftaran sekolah tanpa membebani tim internal dengan pemeliharaan OS manual. |
| **Portal Pengecekan Status, *Monitoring* & Notifikasi** (pelacakan status layanan, *dashboard* pemantauan, notifikasi akses) | **SaaS** (dengan pembatasan data & SSO) | Mempercepat operasional layanan pendukung dan pemantauan, dengan syarat hanya memproses metadata status/log ter-*masking* dan tidak menyimpan data biometrik/PII mentah. |
3. Jelaskan **minimal 2 risiko spesifik** dari pilihan kalian dan mitigasinya (mis. jika Hybrid Cloud dipilih: risiko sinkronisasi data antara private & public segment).
4. Bandingkan singkat dengan **satu alternatif yang kalian tolak** — kenapa alternatif itu kurang tepat (mis. kenapa Public Cloud murni ditolak, atau kenapa Private Cloud murni dianggap kurang skalabel).

## Struktur Submission

```
tugas-09-cloud-delivery-deployment/
├── README.md      # Analisis lengkap (isi dengan poin 1-4 di atas)
├── JURNAL.md
└── bukti/          # (opsional) diagram pendukung
```

## Rubrik Penilaian (Tugas 9)

| Komponen | Bobot | Kriteria |
|---|---|---|
| Ketepatan rekomendasi deployment model | 30% | Argumen berbasis karakteristik NIST, bukan sekadar "private cloud lebih aman" tanpa detail |
| Ketepatan rekomendasi service model | 25% | Pemetaan komponen sistem ke IaaS/PaaS/SaaS masuk akal |
| Analisis risiko & mitigasi | 25% | Risiko spesifik ke konteks data kependudukan (bukan risiko generik) |
| Perbandingan dengan alternatif yang ditolak | 20% | Argumen penolakan jelas dan berdasar |

## Batasan Penggunaan AI (Level 2)

Kebijakan **Level 2 (AI Assisted Idea Generation & Structuring)** berlaku — lihat [`../RUBRIK-UMUM.md`](../RUBRIK-UMUM.md). Boleh bertanya ke AI gambaran umum karakteristik NIST/deployment model untuk brainstorming; **tidak boleh** meminta AI menuliskan rekomendasi/analisis akhir yang tinggal ditempel ke `README.md`. Catat pemakaian AI di "Log Penggunaan AI" pada `JURNAL.md`.

- Jawaban yang terasa seperti "template" (bisa dipakai untuk sistem cloud apa saja tanpa menyebut spesifik kependudukan/data pribadi/regulasi) akan dinilai rendah pada komponen ketepatan rekomendasi.
- `README.md` wajib membahas minimal satu skenario tandingan yang kalian buat sendiri (mis. "bagaimana jika instansi daerah tidak punya infrastruktur private cloud sendiri?") beserta jawabannya.
