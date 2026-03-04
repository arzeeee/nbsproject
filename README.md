# NbS Project Dashboard

Dashboard untuk mengelola Nature-Based Solutions (NbS) projects, dilengkapi peta interaktif dan dokumentasi API.

---

## Prasyarat / Requirements

Pastikan sudah terinstal:

- **Ruby** 3.x
- **Rails** 8.0.x
- **PostgreSQL** dengan ekstensi **PostGIS**
- **Node.js** & **Yarn**
- **Foreman** (`gem install foreman`)

---

## Setup Awal

**1. Clone & install dependencies**

```bash
git clone <repo-url>
cd nbs_dashboard
bundle install
yarn install
```

**2. Setup database**

```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
```

> Pastikan PostgreSQL berjalan dan ekstensi PostGIS sudah aktif. Jalankan perintah ini di PostgreSQL jika belum:
> ```sql
> CREATE EXTENSION postgis;
> ```

---

## Menjalankan Aplikasi

```bash
bin/dev
```

Aplikasi bisa diakses di **http://localhost:3000**

---

## Login

Dashboard dilindungi password sederhana. Password diatur di:

```ruby
DASHBOARD_PASSWORD = "scene2024"
```

Ganti value tersebut sesuai kebutuhan.

---

## Dokumentasi API (Swagger)

Swagger UI tersedia di: **http://localhost:3000/api-docs**

Untuk regenerasi dokumentasi setelah mengubah spec:

```bash
rake rswag:specs:swaggerize
```

File hasil generate ada di `swagger/v1/swagger.json`.

---

## Struktur Singkat

| Path | Keterangan |
|------|-----------|
| `/` | Dashboard utama dengan peta dan daftar project |
| `/projects/:id` | Detail project |
| `/projects/new` | Tambah project baru (perlu login) |
| `/login` | Halaman login |
| `/api/v1/projects` | REST API projects |
| `/api-docs` | Swagger UI |

---

## Ganti Bahasa

Klik tombol **EN** / **ID** di navbar untuk berganti bahasa. File terjemahan ada di:

- `config/locales/en.yml` — Bahasa Inggris
- `config/locales/id.yml` — Bahasa Indonesia
