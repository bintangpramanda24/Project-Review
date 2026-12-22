# Panel Trial ME

Aplikasi satu file (`index.html`) untuk mencatat trial Handspray & Pad Print, lengkap dengan export Excel/PPT.
Data disimpan di **Supabase** (database + penyimpanan foto), jadi tiap orang perlu project Supabase sendiri.

## Isi repo
| File | Fungsi |
|---|---|
| `index.html` | Aplikasinya. Isi `SB` dan `KEY` di baris atas script (lihat langkah 2). |
| `supabase-setup.sql` | Membuat tabel, aturan akses, dan bucket foto `trial-photos`. |
| `copy-data.html` | (Opsional) menyalin semua data + foto/video dari project Supabase lain. |

## Cara pasang
1. Buat project di https://supabase.com → **SQL Editor** → tempel isi `supabase-setup.sql` → **Run**.
2. Di Supabase: **Project Settings → API**. Salin **Project URL** dan **Publishable key**, lalu ganti di `index.html`:
   `var SB="https://YOUR-PROJECT-ID.supabase.co",KEY="YOUR-PUBLISHABLE-KEY"`
3. Buka `index.html` di browser (klik dua kali), atau hosting gratis lewat GitHub Pages
   (Settings → Pages → Deploy from branch → `main` / root).

## Menyalin data dari project lain
Dibutuhkan URL + publishable key dari **sumber** dan **tujuan** (tujuan harus sudah menjalankan `supabase-setup.sql` dan masih kosong).
Buka `copy-data.html`, isi keempat kolom, klik **Start copy**. Proyek, trial, data lab, dan foto/video ikut tersalin.
Jalankan sekali saja, kalau tidak trial akan terduplikasi.

## Upload ke GitHub
```bash
git init
git add .
git commit -m "Panel Trial ME"
git branch -M main
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
git push -u origin main
```

## Catatan keamanan
- Aturan akses di `supabase-setup.sql` sengaja terbuka (siapa pun yang punya URL + key bisa baca/tulis), sama seperti aplikasi aslinya.
  Jangan taruh URL/key di repo **publik** kalau datanya rahasia; pakai repo private atau tambahkan login Supabase.
- Foto dan video disimpan di bucket publik: siapa pun yang tahu link-nya bisa membukanya.
