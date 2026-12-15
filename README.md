# Magang 1.0 — Portal Analisis Data Agregat Kota Jambi (2023–2025)

Aplikasi web interaktif berbasis **PHP**, **MariaDB**, dan **Vanilla JavaScript** (tanpa dependensi library eksternal dan tanpa panel admin) untuk membandingkan data agregat kependudukan **Kota Jambi** tahun **2023, 2024, dan 2025** lintas kategori dan antar wilayah kecamatan.

---

## Poin Utama Aplikasi Saat Ini

1. **Perbandingan Antar Tahun (2023, 2024, 2025)**
   - Menampilkan tren perubahan data dari 2023 hingga 2025, lengkap dengan selisih absolut, pertumbuhan *Year-over-Year* (`2023→2024` & `2024→2025`), dan pertumbuhan kumulatif (`2023→2025`).
2. **Perbandingan Antar Wilayah / Kecamatan**
   - Mencakup agregat **KOTA JAMBI** (`kode 1571`) serta **11 kecamatan** (`Telanaipura`, `Jambi Selatan`, `Jambi Timur`, `Pasar Jambi`, `Pelayangan`, `Danau Teluk`, `Kota Baru`, `Jelutung`, `Alam Barajo`, `Danau Sipin`, dan `Paal Merah`).
   - Mendukung perbandingan seluruh 11 kecamatan sekaligus maupun komparasi langsung **Wilayah A vs Wilayah B**.
3. **Disajikan dalam Persentase, Diagram, dan Analisa Sederhana**
   - **Persentase**: komposisi (`%`) tiap sub-kategori per tahun, porsi kontribusi kecamatan terhadap Kota Jambi, serta `%` kenaikan/penurunan.
   - **Diagram Interaktif** (Canvas HiDPI dengan *tooltip* saat kursor diarahkan):
     - *Diagram Batang Perbandingan*: 2023 vs 2024 vs 2025 (atau Wilayah A vs Wilayah B) dengan tombol alih **Angka / Persentase (%)**.
     - *Diagram Donat*: proporsi komposisi sub-kategori pada tahun fokus (`2023`, `2024`, atau `2025`).
     - *Diagram Garis Tren*: pergerakan total penduduk 2023–2025 beserta persentase YoY.
     - *Diagram Batang Horizontal Kecamatan*: peringkat 11 kecamatan berdasarkan total tahun, kontribusi (`%`), atau pertumbuhan (`%`).
   - **Analisa Sederhana Otomatis**: kartu ringkasan kontekstual yang berubah sesuai filter aktif (tren total, sub-kategori dominan, perubahan tertinggi, rasio jenis kelamin, proporsi usia produktif 21–60 tahun, lulusan pendidikan tinggi, serta perbandingan 2 wilayah).
4. **Bersifat Mutlak (*Read-Only* / Tanpa Admin)**
   - Seluruh data di database dianggap tetap dan tidak dapat diubah dari web. Tidak ada fitur tambah, edit, atau hapus data; endpoint API (`api/agregat.php`) hanya melayani permintaan `GET`.

---

## Cakupan Data Database (`data_agregat_2023-2025`)

Database MariaDB terdiri dari **15 tabel** (5 kategori × 3 tahun), masing-masing berisi 12 baris (11 kecamatan + 1 baris agregat `KOTA JAMBI`):

| Kategori | Tabel | Cakupan Kolom |
| :--- | :--- | :--- |
| **Jenis Kelamin** | `jenis_kelamin_2023`, `jenis_kelamin_2024`, `jenis_kelamin_2025` | `laki_laki`, `perempuan`, `jumlah` |
| **Agama** | `agama_2023`, `agama_2024`, `agama_2025` | `islam`, `kristen`, `katolik`, `hindu`, `budha`, `konghuchu`, `kepercayaan` |
| **Pendidikan** | `pendidikan_2023`, `pendidikan_2024`, `pendidikan_2025` | 10 jenjang (`tidak/belum_sekolah` hingga `strata3`) |
| **Kelompok Usia** | `usia_2023`, `usia_2024`, `usia_2025` | 10 rentang usia (`0-10` hingga `90+`) |
| **Pekerjaan** | `pekerjaan_2023`, `pekerjaan_2024`, `pekerjaan_2025` | 94 kategori pekerjaan (dilengkapi pencarian & filter Top-N) |

---

## Struktur Proyek

```text
Magang_1.0/
├── index.php                      # Halaman utama (SSR PHP + inisialisasi dashboard)
├── api/
│   ├── agregat.php                # Endpoint GET read-only perbandingan data JSON
│   └── contact.php                # Endpoint POST form masukan -> data/messages.json
├── css/
│   └── style.css                  # Stylesheet tema gelap responsif
├── data/
│   └── content.json               # Konfigurasi teks & navigasi situs
├── database/
│   └── data_agregat_2023-2025.sql # Dump SQL 15 tabel MariaDB (2023–2025)
├── includes/
│   ├── config.php                 # Urutan section aktif (SITE_SECTIONS)
│   ├── database.php               # Koneksi MariaDB (PDO MySQL dengan fallback MySQLi)
│   ├── data_repository.php        # Query, normalisasi, persentase & analisa otomatis
│   ├── functions.php              # Helper site_content(), e(), format_id()
│   ├── header.php                 # Struktur HTML <head> & navbar
│   ├── footer.php                 # Footer & bootstrap JSON awal ke JS
│   └── sections/
│       ├── hero.php               # Ringkasan KPI Kota Jambi 2023–2025
│       ├── dashboard.php          # Filter, analisa, 3 diagram & tabel persentase
│       ├── districts.php          # Perbandingan 11 kecamatan
│       ├── about.php              # Cakupan data & metodologi
│       └── contact.php            # Form catatan / masukan
└── js/
    └── main.js                    # Interaktivitas UI, fetch API & renderer Canvas
└── scripts/
    └── build_static.php           # Generator build statis (dist/) dari MariaDB
```

---

## Menjalankan di Lingkungan Lokal

1. Pastikan **Apache** + **PHP 8.x** (ekstensi `mysqli` atau `pdo_mysql` aktif) dan **MariaDB** berjalan.
2. Buat database `data_agregat_2023-2025`, lalu import [database/data_agregat_2023-2025.sql](database/data_agregat_2023-2025.sql) ke MariaDB.
3. Sesuaikan konfigurasi host, user, password, dan nama database di `includes/database.php` bila diperlukan.
4. Letakkan proyek di document root Apache (misalnya `htdocs/Magang_1.0`) lalu buka `http://localhost/Magang_1.0/` di browser.
