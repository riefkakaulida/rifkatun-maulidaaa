# Learning Management System - Flutter

Aplikasi Mobile Learning Management System (LMS) berbasis Flutter dengan Material Design 3.

## 📱 Fitur Utama

- **Splash Screen** - Layar sambutan dengan logo dan animasi loading
- **Login** - Autentikasi pengguna dengan email/NIM dan password
- **Dashboard** - Halaman utama dengan informasi pengguna dan kelas aktif
- **Kelas & Modul** - Daftar kelas dengan progress tracking dan detail modul
- **Pengumuman** - Notifikasi akademik dan pengumuman penting
- **Notifikasi** - Sistem notifikasi real-time dengan status read/unread
- **Profil** - Halaman profil pengguna dengan informasi personal
- **Bottom Navigation** - Navigasi bawah untuk akses cepat ke halaman utama

## 🏗️ Struktur Folder

```
lib/
├── main.dart                          # Entry point aplikasi
├── app.dart                          # Konfigurasi app dan routes
├── core/
│   ├── theme/
│   │   ├── app_theme.dart            # Tema Material 3
│   │   └── colors.dart               # Palet warna
│   ├── constants/
│   │   └── app_constants.dart        # Konstanta aplikasi
│   └── utils/
│       └── dummy_data.dart           # Data dummy untuk testing
├── features/
│   ├── splash/
│   │   └── splash_screen.dart        # Splash Screen
│   ├── auth/
│   │   └── login_page.dart           # Login Page
│   ├── home/
│   │   └── home_page.dart            # Dashboard/Home
│   ├── announcement/
│   │   └── announcement_page.dart    # Halaman Pengumuman
│   ├── notification/
│   │   └── notification_page.dart    # Halaman Notifikasi
│   ├── course/
│   │   └── course_page.dart          # Halaman Kelas
│   └── profile/
│       └── profile_page.dart         # Halaman Profil
├── models/
│   ├── user_model.dart               # Model User
│   ├── course_model.dart             # Model Course
│   ├── announcement_model.dart       # Model Announcement
│   └── notification_model.dart       # Model Notification
├── widgets/
│   ├── custom_button.dart            # Custom Button Widget
│   ├── custom_card.dart              # Custom Card Widget
│   └── bottom_nav.dart               # Bottom Navigation Widget
├── pages/
│   └── main_wrapper.dart             # Main wrapper dengan bottom nav
└── assets/
    └── images/                       # Folder untuk gambar
```

## 🚀 Cara Menjalankan

### Prerequisites
- Flutter SDK (v3.0.0 atau lebih baru)
- Dart SDK (v2.17.0 atau lebih baru)
- Android Studio atau VS Code dengan Flutter extension
- Chrome browser (untuk menjalankan di Chrome)

### Setup & Installation

1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd aplikasi_lms
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run di Chrome**
   ```bash
   flutter run -d chrome
   ```

4. **Run di Android Emulator**
   ```bash
   flutter run
   ```

5. **Build untuk Android**
   ```bash
   flutter build apk --release
   ```

## 🎨 Desain & Tema

- **Primary Color**: Merah Maroon (#B71C1C)
- **Material Design 3**: Menggunakan Material 3 design system
- **Responsive Design**: Kompatibel dengan berbagai ukuran layar
- **Clean Architecture**: Struktur folder yang scalable dan maintainable

## 📦 Dependencies

- `flutter` - SDK Framework
- `intl` - Internationalization (untuk formatting tanggal)
- `cupertino_icons` - Icon set

## 💡 Fitur-Fitur

### 1. Autentikasi
- Login dengan Email/NIM dan Password
- Validasi input form
- Indikator loading

### 2. Dashboard
- Greeting kepada pengguna
- Quick stats (Kelas, Progress)
- Daftar kelas dengan progress bar
- Rating dan jumlah siswa

### 3. Manajemen Kelas
- Daftar semua kelas
- Detail kelas dengan modul
- Progress tracking per modul
- Status selesai/belum untuk setiap modul

### 4. Pengumuman
- Daftar pengumuman kategori
- Detail pengumuman lengkap
- Lampiran file (PDF, Gambar)
- Preview konten

### 5. Notifikasi
- Daftar notifikasi dengan status read/unread
- Filter berdasarkan tipe (Course, Announcement, System)
- Time ago formatting
- Indikator badge untuk unread

### 6. Profil Pengguna
- Informasi personal (NIM, Email, Telepon)
- Edit profil (placeholder)
- Help & Support dengan bahasa pilihan
- About app
- Logout dengan konfirmasi

## 🔧 Customization

### Mengubah Primary Color
Edit `lib/core/theme/colors.dart`:
```dart
static const Color primary = Color(0xFFB71C1C); // Ubah ke warna yang diinginkan
```

### Mengubah Data Dummy
Edit `lib/core/utils/dummy_data.dart` untuk mengganti data dummy dengan data real atau API.

## 🧪 Testing

Aplikasi sudah teruji dengan:
- Material 3 widgets
- Navigation & routing
- State management sederhana dengan StatefulWidget
- Form validation

## 📱 Platform Support

- ✅ Android (5.0+)
- ✅ iOS (11.0+)
- ✅ Web (Chrome, Firefox, Safari)

## 🔐 Keamanan

Catatan: Aplikasi ini menggunakan dummy backend. Untuk production:
1. Implementasikan proper backend authentication
2. Gunakan secure storage untuk token
3. Implementasikan proper error handling
4. Tambahkan logging dan monitoring

## 📄 Lisensi

This project is licensed under the MIT License.

## 👨‍💻 Author

Dibuat sebagai contoh Learning Management System berbasis Flutter.

## 🤝 Kontribusi

Silakan fork repository ini dan buat pull request untuk kontribusi.

## 📞 Support

Untuk masalah atau pertanyaan, silakan buka issue di repository ini.

---

**Happy Coding! 🚀**
