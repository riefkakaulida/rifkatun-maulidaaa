# Testing & Demo Credentials

## Login Credentials

Karena backend masih dummy, Anda dapat menggunakan kredensial apapun untuk login:

### Contoh Kredensial:

#### User 1 - Admin
- **Email/NIM**: admin@university.ac.id
- **Password**: admin123
- **Nama**: Dr. Ahmad Wijaya

#### User 2 - Student
- **Email/NIM**: 123456789
- **Password**: student123
- **Nama**: Budi Santoso

#### User 3 - Testing
- **Email/NIM**: test@test.com
- **Password**: test123

## Testing Scenarios

### 1. Splash Screen Testing
```
Expected: 
- Logo LMS ditampilkan
- Background merah
- Loading indicator muncul
- Auto navigate ke login setelah 3 detik
```

### 2. Login Flow Testing
```
Expected:
- Email/NIM field menerima input
- Password field menyembunyikan karakter
- Toggle password visibility
- Loading indicator saat klik login
- Navigate ke home setelah 2 detik
```

### 3. Home Page Testing
```
Expected:
- Greeting dengan nama user
- 4 stat cards (jumlah kelas, progress, dll)
- List kelas dengan progress bar
- Smooth scrolling
- Rating dan jumlah siswa ditampilkan
```

### 4. Bottom Navigation Testing
```
Expected:
- 4 menu: Home, Pengumuman, Notifikasi, Profil
- Tab aktif berwarna merah
- Smooth transition antar halaman
- Icon berubah (outline ke solid) saat aktif
```

### 5. Announcement Testing
```
Expected:
- List pengumuman dengan kategori badge
- Klik item navigate ke detail
- Detail menampilkan full konten
- Lampiran dapat diunduh (mock)
- Date formatting dengan bahasa Indonesia
```

### 6. Notification Testing
```
Expected:
- List notifikasi dengan status read/unread
- Badge merah untuk unread
- Time ago formatting ("baru saja", "5m yang lalu")
- Icon berbeda per tipe notifikasi
- "Tandai semua" button untuk mark as read
```

### 7. Course Testing
```
Expected:
- List semua kelas
- Progress bar per kelas
- Click detail untuk melihat modul
- Module accordion expand/collapse
- Status completed dengan icon checkmark
- "Mulai Pelajaran" button untuk incomplete modules
```

### 8. Profile Testing
```
Expected:
- Avatar & user info ditampilkan
- Personal info cards (NIM, Email, Telepon)
- Menu items: Edit, Bantuan, Pengaturan, About
- Help bottom sheet dengan language selector
- Logout dengan confirmation dialog
```

## Feature Testing Checklist

### Visual Testing
- [ ] Semua warna sesuai primary color (merah maroon)
- [ ] Font size konsisten
- [ ] Spacing & padding rapi
- [ ] Border radius 12px konsisten
- [ ] Shadow/elevation proper
- [ ] Responsive di berbagai ukuran

### Functionality Testing
- [ ] Navigation bekerja
- [ ] Form input valid
- [ ] Button enabled/disabled proper
- [ ] Loading state ditampilkan
- [ ] Error handling (dialog, snackbar)
- [ ] Empty state untuk empty lists

### Performance Testing
- [ ] App tidak lag saat scroll
- [ ] Hot reload bekerja
- [ ] Memory usage reasonable
- [ ] Build time reasonable

### Browser Testing (Web)
- [ ] Responsive di desktop
- [ ] Touch input (jika testing di touch screen)
- [ ] Keyboard navigation
- [ ] Text selection
- [ ] Screenshot capture

## Known Limitations

### Current Implementation
- ⚠️ Backend semua dummy data
- ⚠️ No real authentication
- ⚠️ No real API integration
- ⚠️ Images placeholder (Icon)
- ⚠️ No offline support
- ⚠️ No caching
- ⚠️ No push notifications

### To Be Implemented
- [ ] Real backend API
- [ ] Firebase authentication
- [ ] Real image uploads
- [ ] Caching system
- [ ] Offline mode
- [ ] Push notifications
- [ ] Web socket for real-time
- [ ] Advanced state management

## Troubleshooting Common Issues

### Issue: Gelang navigation tidak muncul
**Solution**: Pastikan Anda berada di halaman MainWrapper, bukan halaman individual

### Issue: Data tidak update setelah klik
**Solution**: Ini adalah dummy data, click handler perlu diimplementasikan dengan setState atau provider

### Issue: Notifikasi tidak real-time
**Solution**: Implementasi WebSocket atau Firebase Realtime Database untuk real-time notifications

### Issue: Crash saat navigate
**Solution**: Periksa route di app.dart sudah terdaftar dengan benar

### Issue: Image tidak tampil
**Solution**: Images masih placeholder. Ganti dengan proper image handling menggunakan package `cached_network_image`

## API Integration Guide

Untuk menghubungkan dengan real backend:

### 1. Install HTTP Package
```yaml
dependencies:
  http: ^1.1.0
  # atau
  dio: ^5.0.0
```

### 2. Create API Service
```dart
// lib/services/api_service.dart
class ApiService {
  final String baseUrl = 'https://your-api.com';
  
  Future<List<Course>> getCourses() async {
    final response = await http.get(
      Uri.parse('$baseUrl/courses'),
      headers: {'Authorization': 'Bearer $token'},
    );
    
    if (response.statusCode == 200) {
      // Parse and return courses
    } else {
      throw Exception('Failed to load courses');
    }
  }
}
```

### 3. Replace Dummy Data
```dart
// lib/core/utils/dummy_data.dart
// Replace dengan API calls
static Future<List<Course>> getCourses() async {
  final apiService = ApiService();
  return await apiService.getCourses();
}
```

## Monitoring & Debugging

### Enable Debug Logs
```bash
flutter run -d chrome -v
```

### Check Console in Browser
```
F12 -> Console tab
```

### Monitor Network Requests
```
F12 -> Network tab (when API is implemented)
```

### Performance Profiling
```bash
flutter run -d chrome --profile
```

## CI/CD Setup

Untuk automated testing & deployment, setup GitHub Actions:

```yaml
# .github/workflows/flutter.yml
name: Flutter Build

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build web --release
```

---

Selamat testing! Jika ada pertanyaan, silakan buat issue atau kunjungi dokumentasi resmi Flutter.

