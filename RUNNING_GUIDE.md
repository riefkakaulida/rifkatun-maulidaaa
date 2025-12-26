# Panduan Menjalankan Aplikasi LMS Flutter di Chrome

## Prerequisites
- Flutter SDK (v3.0.0 atau lebih baru)
- Dart SDK (v2.17.0 atau lebih baru)
- Chrome browser
- Code Editor (VS Code, Android Studio, atau IntelliJ)

## Step-by-Step Setup

### 1. Setup Flutter & Dart
```bash
# Cek versi Flutter
flutter --version

# Cek versi Dart
dart --version

# Update Flutter
flutter upgrade
```

### 2. Clone/Setup Project
```bash
# Asumsikan sudah di folder c:\Aplikasi_lms

# Install dependencies
flutter pub get

# Verifikasi setup
flutter doctor
```

### 3. Enable Web Support (jika belum)
```bash
# Aktifkan Flutter web
flutter config --enable-web

# Verifikasi web sudah aktif
flutter devices
```

### 4. Jalankan di Chrome

#### Opsi A: Menggunakan Terminal
```bash
# Navigasi ke folder project
cd c:\Aplikasi_lms

# Jalankan di Chrome (port default: 8080)
flutter run -d chrome

# Atau jalankan di port spesifik
flutter run -d chrome --web-port=8080
```

#### Opsi B: Menggunakan VS Code
1. Buka folder project di VS Code
2. Tekan `Ctrl + Shift + D` (atau klik Run icon)
3. Pilih "Create a launch.json file"
4. Select "Dart"
5. Tekan `F5` untuk run
6. Pilih "Chrome" sebagai device
7. Atau ketik di terminal VS Code: `flutter run -d chrome`

#### Opsi C: Menggunakan Android Studio
1. File > Open Folder > Pilih c:\Aplikasi_lms
2. Tunggu indexing selesai
3. Run > Run 'main.dart'
4. Pilih Chrome sebagai device

### 5. Verifikasi Aplikasi Berjalan
- Browser Chrome akan terbuka secara otomatis
- Aplikasi akan menampilkan Splash Screen
- Setelah 3 detik, akan navigate ke Login Page
- Gunakan kredensial apapun untuk login (dummy backend)

## Troubleshooting

### Error: "Chrome is not found"
```bash
# Pastikan Chrome terinstall
# Windows: Cek di C:\Program Files\Google\Chrome\Application\chrome.exe

# Atau set Chrome path
flutter config --web-browser-flag="--new-window"
```

### Error: "Port already in use"
```bash
# Gunakan port berbeda
flutter run -d chrome --web-port=8081
```

### Error: "Dependencies not found"
```bash
# Hapus cache dan reinstall
flutter clean
flutter pub get
flutter pub upgrade
```

### Hot Reload tidak bekerja
```bash
# Restart aplikasi
# Tekan 'r' di terminal untuk hot reload
# Tekan 'R' untuk hot restart
```

### Aplikasi crash di browser
1. Buka DevTools Chrome (F12)
2. Lihat console untuk error details
3. Cek terminal Flutter untuk output
4. Pastikan tidak ada print statement yang error

## Development Tips

### Debug di Chrome
```bash
# Jalankan dengan debug mode
flutter run -d chrome --debug

# Buka Chrome DevTools
# Console: F12
# Inspect element: Ctrl + Shift + I
```

### Hot Reload
```bash
# Saat aplikasi sedang berjalan, tekan:
r   - Hot reload
R   - Hot restart
q   - Quit
h   - Help
```

### Build untuk Production Web
```bash
flutter build web --release

# Output akan di: build/web/
# Deploy folder tersebut ke web hosting
```

## File Structure untuk Web

```
c:\Aplikasi_lms\
├── lib/                    # Source code
├── web/                    # Web configuration
│   ├── index.html         # Entry point HTML
│   ├── manifest.json      # Web manifest
│   └── favicon.ico        # Favicon
├── pubspec.yaml           # Dependencies
└── build/
    └── web/               # Build output (production)
```

## Performance Optimization

### 1. Build Profile untuk Testing Performance
```bash
flutter run -d chrome --profile
```

### 2. Enable Profiling
```bash
flutter run -d chrome --profile --enable-impeller
```

### 3. Build Minimal Size
```bash
flutter build web --release --csp
```

## Integration dengan Backend (Future)

Untuk menghubungkan dengan backend:

1. Update `dummy_data.dart` dengan API calls
2. Gunakan package `http` atau `dio`:
```yaml
dependencies:
  http: ^1.0.0
  dio: ^5.0.0
```

3. Implementasi API service:
```dart
// Contoh
class ApiService {
  final String baseUrl = 'https://your-api.com';
  
  Future<List<Course>> getCourses() async {
    // API call implementation
  }
}
```

## Deployment

### Deploy ke Firebase Hosting
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login ke Firebase
firebase login

# Initialize Firebase
firebase init hosting

# Build aplikasi
flutter build web --release

# Deploy
firebase deploy
```

### Deploy ke Netlify
1. Build aplikasi: `flutter build web --release`
2. Upload folder `build/web/` ke Netlify
3. Konfigurasi redirect untuk Flutter routing

## Monitoring & Logs

### View Console Logs
```bash
# Terminal Flutter akan menampilkan logs
# Browser DevTools (F12) juga menampilkan logs

# Filter logs di terminal
flutter run -d chrome -v
```

## Catatan Penting

- ✅ Aplikasi menggunakan Material 3
- ✅ Responsive untuk berbagai ukuran layar
- ✅ Color scheme Merah Maroon (#B71C1C)
- ✅ Clean architecture dengan folder terstruktur
- ⚠️ Backend masih dummy (perlu implementasi API)
- ⚠️ Authentication masih mock (perlu real backend)
- ⚠️ Image loading masih placeholder (perlu proper assets)

## Next Steps

1. **Implementasi Backend**: Ganti dummy data dengan API calls
2. **Setup Firebase**: Untuk authentication dan database
3. **Asset Management**: Tambahkan images dan icons real
4. **State Management**: Consider Provider atau Riverpod untuk state yang lebih kompleks
5. **Testing**: Implementasikan unit tests dan widget tests
6. **CI/CD**: Setup GitHub Actions untuk automated testing dan deployment

---

Selamat mengembangkan aplikasi LMS Anda! 🚀
