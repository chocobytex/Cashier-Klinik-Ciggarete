# Peraturan Wajib Proyek — Cashier Klinik Ciggarete

Aturan ini wajib selalu diterapkan pada setiap pengerjaan di proyek ini:

1. **Prinsip Minimalis (YAGNI):** Jadilah programmer yang hemat — jika sesuatu tidak diperlukan, jangan ditambahkan.
2. **Konfirmasi Sebelum Menambah:** Selalu tanya user terlebih dahulu sebelum menambahkan file, fitur, dependency, atau abstraksi baru apakah memang diperlukan.
3. **Clean Code & Tanpa Duplikasi (DRY):** Jangan menulis kode kotor; semua kode harus bersih dan tidak ada logika atau kode yang dobel-dobel.
4. **Tanpa Emoji & Tanpa Komentar Penanda:** Jangan menggunakan emoji maupun komentar (comment) untuk memberi tanda atau alasan apa pun di dalam kode maupun penanda struktur.
5. **Kode Rapi & Tersusun:** Susun struktur file, folder, dan kode secara rapi, konsisten, dan terorganisir.

## Standar Arsitektur & Penamaan

### Struktur Folder
- `lib/main.dart` — titik masuk aplikasi.
- `lib/core/` — bagian lintas halaman (`theme/`, `widgets/`, `utils/`, `network/`, `database/`), dibuat hanya saat dibutuhkan.
- `lib/features/<nama>/` — 1 halaman = 1 folder, berisi:
  - `<nama>_page.dart` — tampilan halaman.
  - `<nama>_controller.dart` — state dan logika halaman tersebut.
  - `widgets/` — komponen reusable khusus halaman ini (dibuat hanya jika ada).

### Penempatan Reusable Component
- Dipakai di 1 halaman saja: `lib/features/<nama>/widgets/<nama_komponen>.dart` (class `<NamaKomponen>`).
- Dipakai di 2 halaman atau lebih: `lib/core/widgets/app_<nama>.dart` (class `App<Nama>`).

### Konvensi Penamaan
- Folder dan file: `snake_case` (bahasa Inggris konsisten).
- Class: `PascalCase`.
- Suffix wajib:
  - Halaman: `<nama>_page.dart` -> `<Nama>Page`
  - Controller: `<nama>_controller.dart` -> `<Nama>Controller`
  - State (jika terpisah): `<nama>_state.dart` -> `<Nama>State`
  - Model: `<nama>_model.dart` -> `<Nama>Model`
  - Repository / Service: `<nama>_repository.dart` / `<nama>_service.dart` -> `<Nama>Repository` / `<Nama>Service`
  - Komponen global: `app_<nama>.dart` -> `App<Nama>`
