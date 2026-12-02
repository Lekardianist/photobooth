# Ruang Foto

Photobooth ini menyusun tiga foto ke dalam frame PNG, lalu mengunggah hasil PNG ke Supabase Storage dan menyimpan metadata-nya di tabel `photostrips`.

## Setup Supabase

1. Buat project Supabase, lalu buka **SQL Editor** dan jalankan isi `supabase-schema.sql`.
2. Isi `url` dan `anonKey` di `supabase-config.js` menggunakan Project URL dan publishable/anon key dari pengaturan API project. Jangan pernah memakai `service_role` key di browser.
3. Jalankan halaman melalui localhost agar browser dapat meminta izin kamera. Dari PowerShell di folder ini:

   ```powershell
   python -m http.server 8000
   ```

   Buka `http://localhost:8000` dan izinkan akses kamera.

Bucket `photostrips` bersifat private. Metadata dan file hanya bisa ditambahkan oleh aplikasi; halaman tidak memiliki izin membaca isi bucket atau daftar foto tersimpan.

## Frame kustom

Unggah frame PNG dengan lubang foto transparan. Setelah diunggah, seret tiga kotak foto untuk memindahkan posisinya dan tarik handle di pojok kanan bawah untuk mengubah ukuran. Frame maksimal 10 MB dan 4096 × 4096 piksel. Frame yang dipilih berlaku untuk sesi di browser tersebut; unggah kembali setelah halaman dimuat ulang.

## Catatan akses

Skema memberi akses insert anonim agar photobooth publik dapat menyimpan foto tanpa login. Bucket membatasi unggahan ke PNG maksimal 25 MB dan kebijakan RLS membatasi lokasi file serta operasi yang diizinkan. Untuk penggunaan publik skala besar, tambahkan autentikasi atau endpoint server dengan rate limit sebelum membuka aplikasi ke internet.
