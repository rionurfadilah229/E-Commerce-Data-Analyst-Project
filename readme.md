# E-Commerce Data Analyst Project

Portfolio project simulasi end-to-end data analyst workflow: dari data mentah (dengan berbagai masalah kualitas data yang disengaja) hingga dashboard insight di Looker Studio.

## 🎯 Tujuan Project

Mensimulasikan tugas data analyst sehari-hari: menerima data mentah dari database, membersihkannya, menganalisis, lalu menyajikan insight dalam bentuk dashboard yang bisa dipahami stakeholder non-teknis.

## 🛠️ Tech Stack

- **PostgreSQL** (via Docker) — database sumber data
- **Python** (pandas, SQLAlchemy) — extract & data cleaning
- **Jupyter Notebook** (VS Code) — eksplorasi & analisis
- **Google Sheets** — perantara data ke Looker Studio
- **Looker Studio** — dashboard visualisasi

## 📁 Struktur Project

```
ecommerce-da-project/
├── docker-compose.yml
├── extract.py
├── cleaning.ipynb
├── sql/
│   ├── 01_schema.sql              # DDL: struktur 4 tabel
│   └── 02_seed_dummy_data.sql     # generate dummy data + data kotor
├── data/
│   ├── raw/                       # hasil extract, sebelum dibersihkan
│   └── clean/                     # hasil setelah cleaning, siap dianalisis
└── README.md
```

## 🗂️ Skema Data

4 tabel dengan relasi customers → orders → order_items → products:

| Tabel | Deskripsi | Jumlah Baris |
|---|---|---|
| `customers` | Data pelanggan | 1.002 |
| `products` | Data produk | 100 |
| `orders` | Data pesanan | 2.000 |
| `order_items` | Detail item per pesanan | 5.000 |

## 🔄 Alur Pengerjaan

### 1. Generate Dummy Data (SQL)
Data dummy digenerate langsung di PostgreSQL menggunakan `generate_series()`, dengan beberapa masalah data yang **disengaja disisipkan** untuk disimulasikan sebagai temuan saat proses cleaning:

- Missing values (`city` kosong pada customers)
- Duplicate rows (customers)
- Inkonsistensi format teks (casing nama, kategori produk, status order)
- Typo (status order: `cancled`, `CANCELLED`, `Cancelled`)
- Outlier/data error (`price` bernilai 0 atau negatif, `quantity` bernilai 0 atau negatif)
- Orphan records / referential integrity issue (`customer_id`, `order_id`, `product_id` yang tidak match ke tabel induknya)

### 2. Extract (Python → pandas)
`extract.py` melakukan koneksi ke PostgreSQL menggunakan SQLAlchemy, menarik 4 tabel menjadi DataFrame, lalu menyimpannya sebagai CSV mentah di `data/raw/`.

### 3. Data Cleaning (Jupyter Notebook)
Dilakukan per tabel di `cleaning.ipynb`:

| Tabel | Masalah Ditemukan | Penanganan |
|---|---|---|
| customers | 155 baris `city` NULL, 2 duplicate row, casing nama tidak konsisten | `fillna('Unknown')`, `drop_duplicates()`, `.str.title()` |
| products | Kategori tidak konsisten (`Electronic` vs `Electronics`), 12 baris `price` ≤ 0 | Manual mapping kategori, ditandai NULL |
| orders | Status typo/tidak konsisten, 40 baris `customer_id` orphan | Manual mapping status, dicatat sebagai data quality issue |
| order_items | Quantity ≤ 0, 83 baris `order_id` orphan, 111 baris `product_id` orphan | Ditandai NULL, dicatat sebagai data quality issue |

**Prinsip yang dipakai:** data bermasalah pada kolom numerik (`price`, `quantity`) ditandai sebagai NULL, bukan langsung menghapus barisnya — karena kolom lain pada baris tersebut masih valid dan berguna untuk analisis lain. Orphan records tidak dihapus, tapi dicatat sebagai temuan data quality.

### 4. Merge & Analysis (EDA)
4 tabel clean digabungkan (`left join`) menjadi satu dataset analysis-ready, lalu dianalisis untuk menjawab pertanyaan bisnis:

- Distribusi customer & order per kota
- Performa kategori produk (quantity terjual vs revenue)
- Distribusi status order
- Top 10 customer berdasarkan total spending
- Tren jumlah order per bulan

### 5. Visualization (Looker Studio)
Dataset hasil merge diekspor ke CSV (`merged_for_looker.csv`), diupload ke Google Sheets, lalu dikoneksikan ke Looker Studio untuk membangun dashboard interaktif.

## 📊 Key Insights

- **Customer terbanyak ≠ order terbanyak.** Surabaya memiliki jumlah customer tertinggi, namun Bekasi justru memiliki jumlah order tertinggi — mengindikasikan tingkat aktivitas belanja customer per kota berbeda-beda.
- **Volume terjual tinggi tidak selalu berarti revenue tertinggi.** Kategori Fashion unggul dalam jumlah quantity terjual, tetapi kategori Electronics menghasilkan revenue lebih besar karena rata-rata harga produknya lebih tinggi.
- **Data quality issues yang ditemukan** (orphan records pada orders & order_items, produk tanpa kategori) sengaja tetap ditampilkan pada dashboard (dilabeli "Unknown") demi transparansi, bukan disembunyikan.

> **Catatan:** Dataset pada project ini adalah data dummy yang digenerate secara random, sehingga beberapa distribusi (seperti proporsi status order) tidak merepresentasikan kondisi bisnis nyata. Fokus project ini adalah mendemonstrasikan proses dan metodologi analisis data, bukan menghasilkan insight bisnis yang valid secara faktual.

## 🚀 Cara Menjalankan

Lihat [`CARA_JALANKAN.md`](CARA_JALANKAN.md) untuk panduan setup lengkap.

## 📌 Skills yang Didemonstrasikan

- Data extraction (SQL → Python)
- Data cleaning: missing values, duplicates, standardization, outlier handling
- Data quality assessment: referential integrity check
- Exploratory data analysis dengan pandas
- Dashboard design & visualization di Looker Studio
- Dokumentasi project data analyst