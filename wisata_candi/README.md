# Wisata Candi — Tugas 2 PAB 1

Aplikasi Wisata Candi (Flutter) dengan fitur **foto profil dari kamera dan galeri** pada `ProfileScreen`.

## Fitur

| Halaman | Fitur |
|---|---|
| Home | Grid daftar candi |
| Detail | Gambar, lokasi, tahun dibangun, tipe, deskripsi, tombol favorit (wajib Sign In) |
| Search | Cari candi berdasarkan nama atau lokasi |
| Favorite | Daftar candi favorit (tersimpan di SharedPreferences) |
| Profile | Info pengguna, jumlah favorit, Sign In / Sign Out, ubah nama, **foto profil kamera/galeri** |
| Sign In / Sign Up | Akun disimpan di SharedPreferences |

## Implementasi Tugas (lib/screens/profile_screen.dart)

| Ketentuan | Implementasi |
|---|---|
| Kamera dipicu `onPressed` IconButton kamera di gambar profil | `IconButton(onPressed: _showPicker, icon: Icon(Icons.camera_alt))` |
| Pilih dari kamera atau galeri | `_showPicker()` → Modal Bottom Sheet: *Image Source*, *Gallery*, *Camera* |
| Simpan path ke SharedPreferences dengan nama `profile_image_path` | `_getImage()` → `prefs.setString('profile_image_path', pickedFile.path)` |
| Serupa aplikasi contoh `take_picture` | Variabel `_imageFile` dan `picker`, metode `_getImage()` dan `_showPicker()` |

## Cara Menjalankan

Jalankan di terminal (dari folder `wisata_candi`):

```
flutter create --platforms=android,ios,windows .
flutter pub get
flutter run
```

`flutter create .` hanya membuat folder platform (`android`, `ios`, dll.) yang belum ada, dan tidak menimpa file di `lib/`.

Gunakan HP Android (USB debugging) atau emulator Android untuk mencoba kamera.

## Screenshot

Semua screenshot ada di folder [`tampilan/`](tampilan/).
