# CASNMap — Peta Interaktif Formasi CASN (CPNS & PPPK) Indonesia

<p align="center">
  <img src="src/app/icon.svg" alt="CASNMap Logo" width="72" height="72" />
</p>

<p align="center">
  <strong>Visualisasi interaktif berbasis peta untuk seluruh formasi seleksi CASN (CPNS &amp; PPPK) Indonesia dari portal resmi <a href="https://sscasn.bkn.go.id/daftar-formasi/">SSCASN BKN</a>.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Next.js-15-black?logo=next.js" alt="Next.js 15" />
  <img src="https://img.shields.io/badge/Node.js-%3E%3D22.13-339933?logo=node.js" alt="Node.js 22+" />
  <img src="https://img.shields.io/badge/SQLite-R--Tree%20%2B%20FTS5-003B57?logo=sqlite" alt="SQLite R-Tree FTS5" />
  <img src="https://img.shields.io/badge/MapLibre%20GL-WebGL-396CB2?logo=maplibre" alt="MapLibre GL JS" />
  <img src="https://img.shields.io/badge/License-MIT-blue" alt="MIT License" />
</p>

---

**CASNMap** membantu pelamar CPNS & PPPK menemukan formasi yang dibuka **di dekat lokasi mereka** lengkap dengan filter pendidikan, jenis formasi, rentang gaji, rentang usia, persyaratan administrasi, hingga mode *Heatmap* kepadatan kuota — seluruhnya ditarik langsung dari API publik resmi BKN (`https://api-rekrutmen.bkn.go.id/portal/api/*`) dan berjalan **100% gratis tanpa API key peta berbayar**.

> **Disclaimer:** CASNMap adalah proyek *open-source* independen untuk mempermudah visualisasi data publik dan **bukan** portal resmi Badan Kepegawaian Negara (BKN). Pendaftaran resmi hanya dilakukan melalui [https://sscasn.bkn.go.id](https://sscasn.bkn.go.id/).

---

## Pratinjau Antarmuka

### Tampilan Desktop — Peta Nasional Live 2026 (`28.683+ Formasi`)
![Tampilan Peta Nasional CASNMap](docs/screenshots/desktop-overview.png)

### Pencarian Radius `"Dekat Saya"` + Toggle Formasi Penempatan Nasional
![Pencarian Radius 25 km Kota Bandung](docs/screenshots/desktop-radius-bandung.png)

### Alur 2-Tahap Klik Cluster Peta → Daftar Formasi → Detail Lengkap
| 1. Daftar Formasi di Titik / Cluster | 2. Detail Formasi Lengkap + Tombol Kembali |
| :---: | :---: |
| ![Daftar Cluster Peta](docs/screenshots/desktop-cluster-list.png) | ![Detail Formasi](docs/screenshots/desktop-detail-drawer.png) |

### Mode Gelap (*CARTO Dark Matter*) + Heatmap Kepadatan Kuota
![Mode Gelap dan Heatmap](docs/screenshots/desktop-dark-heatmap.png)

### Responsif Mobile (HP)
| Peta Mobile | Mobile Filter Sheet | Daftar Formasi Mobile |
| :---: | :---: | :---: |
| ![Peta Mobile](docs/screenshots/mobile-map.png) | ![Filter Mobile](docs/screenshots/mobile-filter.png) | ![Daftar Mobile](docs/screenshots/mobile-list.png) |

---

## Fitur Utama

- **Tersambung Langsung & Real-Time ke SSCASN BKN 2026**
  - Menarik seluruh event aktif resmi (mis. *Seleksi CASN Nasional 2026*, *Sekolah Rakyat 2026*, *Guru Agama Sekolah Rakyat 2026* — **30.695+ formasi**).
  - *Auto-refresh* otomatis di latar belakang setiap **15 menit** (mengikuti TTL cache resmi portal SSCASN) + tombol **"Sinkronkan Live SSCASN Sekarang"** langsung di antarmuka web.
- **Pencarian Berbasis Lokasi ("Dekat Saya")**
  - Deteksi GPS browser (*Geolocation API*), pencarian cepat **514 Kabupaten/Kota & 38 Provinsi Indonesia**, atau geser/klik pin lokasi secara manual di peta dengan pilihan radius **`5 km` – `100 km`**.
  - **Penanganan Formasi Penempatan Nasional yang Bersih**: Saat radius lokal aktif, formasi berskala *Nasional / Regional* tidak mengotori pin peta lokal, namun dapat dimunculkan dalam 1 klik lewat banner *"Sertakan X formasi Nasional"*.
- **Peta WebGL Interaktif (MapLibre GL JS — Gratis Tanpa API Key)**
  - Clustering cepat untuk puluhan ribu titik (agregasi koordinat pintar), klik angka cluster langsung membuka daftar formasi → klik item untuk detail lengkap.
  - Toggle **`Pin & Cluster`** ↔ **`Heatmap`** kepadatan kuota serta tema **Light (`CARTO Voyager`)** & **Dark (`CARTO Dark Matter`)**.
- **Filter Presisi 1:1 dengan SSCASN**
  - Tab Event Seleksi, pencarian jurusan lintas ribuan kualifikasi pendidikan (*exact token matching* seperti `D-III REKAM MEDIS` / `D-III KEPERAWATAN`), Jenis Pengadaan (`CPNS`, `PPPK Teknis`, `PPPK Guru`, `PPPK Nakes`), **Jenis Formasi** (`UMUM`, `PUTRA/PUTRI PAPUA`, `LULUSAN TERBAIK`, `PENYANDANG DISABILITAS`), Instansi/Kementerian, Estimasi Gaji Minimum, Tingkat Persaingan, dan pencarian teks penuh (**SQLite FTS5**).
- **Multi-Level Geocoding (Cakupan 100%)**
  - Direktori koordinat terverifikasi **PTN/UIN/Politeknik Negeri**, **RSUP/RSJ**, **Taman Nasional**, dan **Kantor Pusat Kementerian** → *fallback* ke master **514 Kabupaten/Kota Indonesia** → **38 Provinsi**, dilengkapi badge transparansi akurasi lokasi (*Titik Unit Kerja*, *Area Kab/Kota*, *Area Provinsi*, *Nasional*) dan tautan langsung rute **Google Maps**.
- **Zero-Setup Database (`node:sqlite` Bawaan Node.js 22)**
  - Memanfaatkan SQLite bawaan Node.js 22 lengkap dengan ekstensi spasial **R-Tree** dan **FTS5** tanpa perlu instalasi PostgreSQL, Docker, atau kompilasi C++ (`node-gyp`).

---

## Cara Paling Mudah untuk Pemula (Tanpa Coding — Cukup Klik 2x)

Tidak perlu paham pemrograman atau mengetik perintah apa pun. Cukup lakukan **3 langkah** ini di laptop/PC Anda:

### Langkah 1 — Install Node.js (Cukup 1x di awal)
1. Buka **[https://nodejs.org](https://nodejs.org/)** lalu klik tombol download versi **LTS (versi 22 atau terbaru)**.
2. Klik 2x file yang terunduh, lalu klik **Next → Next → Install → Finish** (sama seperti menginstall aplikasi biasa).

### Langkah 2 — Download Aplikasi Ini
1. Di halaman GitHub ini, klik tombol hijau **`<> Code`** di kanan atas, lalu pilih **`Download ZIP`**.
   *(Atau langsung klik tautan ini: **[Download ZIP CASNMap](https://github.com/hayodavis/casnmap/archive/refs/heads/main.zip)**)*
2. Klik kanan file `.zip` yang terunduh → pilih **`Extract All...`** (Ekstrak semua) → buka folder hasil ekstraknya.

### Langkah 3 — Klik 2x File Peluncur
- **Pengguna Windows:** Klik 2x file **`MULAI-WINDOWS.bat`**.
- **Pengguna Mac:** Klik kanan file **`MULAI-MAC-LINUX.command`** → pilih **Open** *(jika muncul peringatan keamanan macOS, klik Open lagi)*.

Tunggu sekitar 1–2 menit saat pertama kali dibuka (aplikasi otomatis mengunduh komponen dan menarik 30.000+ data formasi resmi BKN). Setelah selesai, **browser akan terbuka otomatis ke CASNMap**!

> **Catatan Penting:**
> - **Jangan tutup** jendela hitam kecil yang muncul selama Anda menggunakan CASNMap. Jika sudah selesai memakai, cukup tutup jendela hitam tersebut.
> - Di lain hari saat ingin membuka lagi, cukup **klik 2x `MULAI-WINDOWS.bat`** — langsung terbuka dalam beberapa detik tanpa perlu install ulang.

---

## Cara Menjalankan untuk Developer (Git & CLI)

Prasyarat: **Node.js `>= 22.13`** (menggunakan modul bawaan `node:sqlite` dengan R-Tree & FTS5) dan **npm `>= 10`**.

### 1. Clone repository & install dependensi
```bash
git clone https://github.com/hayodavis/casnmap.git
cd casnmap
npm install
```

### 2. (Opsional) Salin konfigurasi environment
```bash
cp .env.example .env.local
```
*(Bisa langsung dilewati karena seluruh pengaturan default sudah siap jalan.)*

### 3. Tarik data live resmi SSCASN BKN ke SQLite lokal
```bash
npm run sync:sscasn
```
Perintah ini menarik seluruh formasi aktif dari `https://api-rekrutmen.bkn.go.id` dan memetakannya ke `data/casnmap.db` dalam ~13 detik.

> **Catatan (Mode Offline / Portal Sedang Tutup):** Jika portal BKN sedang maintenance atau Anda ingin mencoba secara offline tanpa internet, jalankan dataset sampel bawaan:
> ```bash
> npm run db:seed
> ```

### 4. Jalankan server development
```bash
npm run dev
```
Buka browser ke **[http://localhost:3000](http://localhost:3000)**.

---

## Menjalankan dengan Docker

Jika ingin langsung menjalankan di VPS atau mesin lokal menggunakan Docker:

```bash
docker compose up -d --build
```
Container akan berjalan di port `3000`, menyimpan database SQLite secara persisten di volume `casnmap_data`, dan otomatis menarik data live SSCASN pada kunjungan pertama.

---

## Perintah CLI & Pengolahan Data

| Perintah | Deskripsi |
| --- | --- |
| `npm run dev` | Menjalankan server pengembangan Next.js (`http://localhost:3000`) |
| `npm run build` | Membangun bundle produksi Next.js |
| `npm run start` | Menjalankan server produksi Next.js |
| `npm run sync:sscasn` | Menarik & memperbarui seluruh formasi live dari API resmi SSCASN BKN |
| `npm run sync:sscasn -- --geocode-osm` | Sinkronisasi live + resolusi tambahan unit kerja spesifik via OpenStreetMap Nominatim (*rate-limited* & ter-cache) |
| `npm run import:data -- --file=dump.json` | Mengimpor file dump JSON atau CSV SSCASN ke SQLite secara idempoten |
| `npm run db:seed -- --force` | Mengisi ulang database dengan 214 data sampel realistis lintas Indonesia |
| `npm test` | Menjalankan suite pengujian otomatis (Vitest) |
| `npm run typecheck` | Pemeriksaan tipe TypeScript ketat (`tsc --noEmit`) |

---

## Struktur Proyek

```text
casnmap/
├── docs/screenshots/          # Tangkapan layar untuk dokumentasi README
├── public/
│   └── qris-dukungan.jpg      # Gambar QRIS dukungan opsional (dapat diganti/dihapus)
├── scripts/
│   ├── sync-sscasn.ts         # CLI sinkronisasi live API resmi SSCASN BKN
│   ├── import-data.ts         # CLI impor file dump JSON / CSV
│   └── seed.ts                # CLI pengisian data sampel offline
├── src/
│   ├── app/
│   │   ├── api/
│   │   │   ├── filters/       # Opsi filter dinamis & live search ribuan jurusan
│   │   │   ├── formations/    # Query spasial R-Tree, FTS5, GeoJSON agregasi, & detail UUID
│   │   │   ├── geocode/       # Pencarian cepat 514 Kab/Kota + fallback Nominatim
│   │   │   └── sync/          # Endpoint trigger & status sinkronisasi live SSCASN
│   │   ├── icon.svg           # Favicon emblem CASNMap
│   │   └── page.tsx           # Server entry point
│   ├── components/            # Navbar, FilterBar (+ Mobile Sheet), MapCanvas, List, Detail Drawer, QRIS Modal
│   ├── lib/
│   │   ├── db/                # Schema SQLite (R-Tree + FTS5), koneksi, auto-refresh, repository
│   │   ├── geo/               # Master 514 Kab/Kota, direktori PTN/RSUP/Taman Nasional, parser & geocoder
│   │   └── ingestion/         # Normalizer skema SSCASN 2026, API connector, JSON/CSV importer
│   └── types/                 # Definisi TypeScript terpusat
├── tests/                     # Pengujian Vitest (parser, geocoder, normalizer, R-Tree/FTS5, importer)
├── Dockerfile                 # Multi-stage Docker image (Node 22 Alpine)
└── docker-compose.yml         # Konfigurasi siap pakai dengan persistent SQLite volume
```

---

## Arsitektur Singkat

```mermaid
flowchart LR
    BKN["API Publik SSCASN BKN<br/>(api-rekrutmen.bkn.go.id)"] --> SYNC["Sync & Normalizer<br/>(Auto-refresh 15 menit)"]
    SYNC --> GEO["Multi-Level Geocoder<br/>(PTN/RSUP/TN + 514 Kab/Kota + OSM)"]
    GEO --> DB["SQLite Lokal (data/casnmap.db)<br/>R-Tree Spasial + FTS5"]
    DB --> API["Next.js App Router API<br/>(/formations, /geojson, /filters, /sync)"]
    API --> UI["MapLibre GL JS + Split-View UI<br/>(Desktop & Mobile Responsive)"]
```

---

## Kontribusi

Kontribusi sangat terbuka! Beberapa area yang sangat bermanfaat untuk dikembangkan bersama:
- Melengkapi koordinat unit kerja spesifik (Puskesmas/RSUD/Poltekkes/UPT) di `src/lib/geo/landmarks-indonesia.ts`.
- Menambahkan dukungan penyimpanan alternatif (mis. PostgreSQL/PostGIS atau Cloudflare D1) untuk deployment *serverless*.
- Fitur perbandingan formasi *side-by-side* atau estimasi biaya hidup UMR per kota penempatan.

Silakan *fork* repositori ini, buat branch fitur (`git checkout -b feat/nama-fitur`), pastikan `npm test` dan `npm run typecheck` lulus, lalu ajukan **Pull Request**.

---

## Lisensi

Dirilis di bawah lisensi [MIT](LICENSE). Bebas digunakan, dimodifikasi, dan disebarluaskan.
