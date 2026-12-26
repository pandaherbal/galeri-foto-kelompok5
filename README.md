# Galeri Foto — Studi Kasus 1 (PBO DTI3019)

Aplikasi galeri foto mobile yang dibangun menggunakan Flutter dan Dart. Aplikasi ini dirancang untuk menyimpan foto secara online melalui Supabase. Penyimpanan lokal dengan SQLite direncanakan pada Minggu 3 (P15).

## Anggota Kelompok (Kelas 3A — Kelompok 5)

| Peran | NIM | Nama | Tanggung Jawab Utama |
|---|---|---|---|
| Mahasiswa A | 25090006 | Iqbal Maulana Syifa | Repository dan integrasi aplikasi, halaman detail, abstraksi PhotoService |
| Mahasiswa B | 25090011 | Ahmad Baihaqi Mustofa | Setup Supabase, halaman galeri, pencarian dan penghapusan foto |
| Mahasiswa C | 25090033 | Zulfa Zaemudin | Dokumentasi README dan form tambah/edit foto |

## Repository

https://github.com/pandaherbal/galeri-foto-kelompok5

## Struktur Proyek

- `lib/models/` : Model data foto (`photo.dart`).
- `lib/services/` : Layanan akses data foto (`photo_service.dart`).
- `lib/pages/` : Halaman antarmuka aplikasi.
- `lib/app_info.dart` : Informasi judul aplikasi.
- `supabase/setup.sql` : Skrip SQL untuk membuat tabel, kebijakan RLS, Realtime, dan Storage Bucket.

## Cara Setup Supabase

1. Buat akun dan proyek baru melalui https://supabase.com.
2. Buka menu SQL Editor.
3. Pilih New Query.
4. Salin seluruh isi file `supabase/setup.sql`.
5. Klik Run untuk menjalankan skrip SQL.
6. Pastikan tabel `photos` tersedia pada Table Editor.
7. Pastikan bucket `photos` tersedia pada menu Storage.
8. Buka Project Settings → API untuk mendapatkan Project URL dan anon public key.

## Cara Menjalankan Aplikasi

1. Clone repository:

   ```bash
   git clone https://github.com/pandaherbal/galeri-foto-kelompok5.git
   ```

2. Masuk ke folder proyek:

   ```bash
   cd galeri-foto-kelompok5
   ```

3. Pasang seluruh dependensi:

   ```bash
   flutter pub get
   ```

4. Salin file `env.example.json` menjadi `env.json` di folder utama proyek.

5. Isi `env.json` menggunakan Project URL dan anon public key milik proyek Supabase:

   ```json
   {
     "SUPABASE_URL": "https://your-project-id.supabase.co",
     "SUPABASE_ANON_KEY": "your-anon-public-key"
   }
   ```

6. Jalankan aplikasi:

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

**Catatan:** File `env.json` berisi konfigurasi lokal dan tidak boleh diunggah ke GitHub. Gunakan `env.example.json` sebagai template tanpa kunci asli.