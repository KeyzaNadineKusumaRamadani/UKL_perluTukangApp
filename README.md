# 🧰 Aplikasi “Perlu Tukang”

Aplikasi **Perlu Tukang** adalah aplikasi berbasis **Flutter** yang dirancang untuk membantu pengguna menemukan berbagai layanan jasa, seperti servis AC, cat, CCTV, bangunan, dan derek kendaraan.
Aplikasi ini memiliki tiga halaman utama:

1. **Beranda (Dashboard)** — Menampilkan kategori jasa, penyedia jasa terdekat, dan artikel terbaru.
2. **Transaksi** — Menampilkan daftar transaksi pengguna yang sedang berlangsung.
3. **Akun** — Menampilkan profil pengguna dan menu pengaturan seperti ubah password, kebijakan privasi, dan keluar akun.

---

## 🚀 Tampilan Aplikasi

Berikut adalah hasil tampilan aplikasi saat dijalankan:

### Splash Screen

![Splash Screen](assets/splashScreen.png)

### Dashboard (Beranda)

![Dashboard](assets/dashboard.png)

### Transaksi

![Transaksi](assets/transaksi.png)

### Akun

![Akun](assets/akun.png)

---

## 📁 Struktur Folder Utama

```
lib/
├── main.dart
├── homePage.dart
├── transaksiPage.dart
├── akunPage.dart
└── splashScreen.dart

assets/
├── artikel1.jpg
├── artikel2.jpg
├── artikel3.jpg
├── images1.png
├── transaksi.png
├── dashboard.png
├── splashScreen.png
└── akun.png
```

---

## 🧩 Penjelasan Fitur

### 🔹 SplashScreen

Menampilkan logo aplikasi selama beberapa detik sebelum berpindah otomatis ke halaman utama (`HomePage`).

### 🔹 DashboardPage

Menampilkan kategori jasa dengan ikon dan nama layanan:

* Servis AC
* Servis Cat
* Servis CCTV
* Servis Bangunan
* Servis Derek

Juga menampilkan **penyedia jasa terdekat** dan **artikel terbaru** dengan gambar dari folder `assets/`.

### 🔹 TransaksiPage

Menampilkan daftar transaksi pengguna dalam bentuk **ListTile** yang berisi nama toko, status, dan ikon.

### 🔹 AkunPage

Berisi informasi akun pengguna dan beberapa menu:

* Ubah Password
* Ketentuan Layanan
* Kebijakan Privasi
* Whatsapp Admin
* Logout

---

## ⚙️ Pengaturan `pubspec.yaml`

Pastikan semua gambar sudah terdaftar di bagian `flutter:` seperti ini:

```yaml
flutter:
  assets:
    - assets/artikel1.jpg
    - assets/artikel2.jpg
    - assets/artikel3.jpg
  
    - assets/images1.png
    - assets/transaksi.png
    - assets/dashboard.png
    - assets/splashScreen.png
    - assets/akun.png
```

---

## 💡 Teknologi yang Digunakan

* **Flutter (Dart)**
* **Material Design**
* **Stateful dan Stateless Widgets**
* **BottomNavigationBar** untuk navigasi utama antar halaman

---

## 🧠 Kesimpulan

Aplikasi ini menunjukkan implementasi dasar Flutter untuk membangun aplikasi mobile yang interaktif, menggunakan widget, navigasi, dan manajemen aset gambar. Desainnya dibuat sederhana namun fungsional untuk kebutuhan pengguna jasa sehari-hari.
