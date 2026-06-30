# Lok4Code Mobile Lite

> Aplikasi Mobile Edukasi Coding untuk Pemula  
> EAS Pengembangan Aplikasi Bergerak — Genap TA 2025/2026

![Flutter](https://img.shields.io/badge/Flutter-3.41-blue)
![Dart](https://img.shields.io/badge/Dart-3.11-blue)
![Platform](https://img.shields.io/badge/Platform-Android-green)
![Riverpod](https://img.shields.io/badge/State%20Management-Riverpod-red)
![License](https://img.shields.io/badge/License-Education-purple)

---

## Identitas Mahasiswa

| | |
|---|---|
| **Nama** | Henokh Yeremia |
| **NBI** | 1462300075 |
| **Kelas** | D |
| **Mata Kuliah** | Pengembangan Aplikasi Bergerak |
| **Judul Aplikasi** | Lok4Code Mobile Lite |
| **Tema** | Edu-Tech / Platform Pembelajaran |

---

## Tentang Aplikasi

**Lok4Code Mobile Lite** adalah aplikasi mobile pembelajaran coding untuk pemula berbasis Android. Aplikasi ini menyediakan mini course materi dasar pemrograman, quiz interaktif, tracking progress, dan fitur reminder belajar — semuanya dalam satu aplikasi mobile yang ringan dan mudah digunakan.

Aplikasi dibangun menggunakan **Flutter** dengan arsitektur **MVVM + Clean Architecture**, state management **Riverpod**, **Firebase Authentication**, penyimpanan lokal **Hive**, dan integrasi **REST API** simulasi menggunakan JSONPlaceholder.

---

## Fitur Utama

| Fitur | Deskripsi |
|-------|-----------|
| **Autentikasi** | Register, Login, Logout, dan session persisten dengan Firebase Authentication Email/Password |
| **Daftar Materi** | 10 mini course Bahasa Indonesia, dipicu GET REST API dan memiliki cache offline |
| **Detail Materi** | Konten materi + level + estimasi waktu + tags + tombol "Tandai Selesai" |
| **Quiz Interaktif** | 8 soal pilihan ganda dengan feedback benar/salah + penjelasan |
| **Hasil Quiz** | Skor akhir + status lulus (>=70) / belum lulus + statistik detail |
| **Progress Tracker** | Ring persentase, materi selesai, skor terakhir/terbaik, riwayat quiz |
| **Notifikasi** | Local push notification reminder belajar harian (toggle ON/OFF) |
| **Cache Offline** | Data materi tetap bisa diakses tanpa koneksi internet |
| **Responsive UI** | Material 3, SafeArea, SingleChildScrollView, konsisten |

---

## Tech Stack

| Teknologi | Fungsi |
|-----------|--------|
| **Flutter 3.41** | Framework UI cross-platform |
| **Dart 3.11** | Bahasa pemrograman |
| **Riverpod** | State management (StateNotifier + Provider) |
| **Firebase Core/Auth** | Authentication Email/Password dan session pengguna |
| **Dio** | HTTP client untuk REST API |
| **Hive** | Local storage untuk cache, progress, riwayat quiz, dan preference |
| **GoRouter** | Navigation & routing deklaratif |
| **flutter_local_notifications** | Local push notification |
| **connectivity_plus** | Deteksi koneksi internet |
| **Material 3** | Design system modern |
| **Clean Architecture** | MVVM pattern (UI - Controller - Repository - Data Source) |

---

## Arsitektur

**Pattern:** MVVM + Clean Architecture Sederhana

```
lib/
+-- main.dart                    # Entry point + Firebase/Hive/Notification init
+-- firebase_options.dart        # Konfigurasi project Firebase Android
+-- app/                         # Konfigurasi aplikasi
|   +-- app.dart                 # MaterialApp.router + ProviderScope
|   +-- router.dart              # GoRouter (10 route)
|   +-- theme.dart               # Material 3 theme lengkap
+-- core/                        # Core layer (base)
|   +-- constants/               # App constants (baseUrl, box name)
|   +-- errors/                  # AppException custom
|   +-- network/                 # ApiClient (Dio), NetworkInfo
|   +-- storage/                 # LocalStorageService (Hive wrapper)
|   +-- utils/                   # Validators (email, password, nama)
+-- features/                    # Modular features (5 fitur)
|   +-- auth/                    # Autentikasi (domain, data, presentation)
|   +-- lessons/                 # Lessons (domain, data, presentation)
|   +-- quiz/                    # Quiz (domain, data, presentation)
|   +-- progress/                # Progress (domain, data, presentation)
|   +-- notification/            # Notification (service, controller, settings)
+-- shared/                      # Shared widgets reusable
    +-- widgets/                 # AppButton, AppTextField, LoadingView, dll
```

**Flow Data:**
```
User Interaction -> Widget (UI)
    -> ref.read/ref.watch (Riverpod Provider)
    -> Controller / StateNotifier (logic bisnis)
    -> Repository (abstraksi data)
    -> FirebaseAuth / API Service (Dio) / Local Storage (Hive)
    -> Model / Entity
    -> Controller (update state)
    -> UI Rebuild sesuai state
```

---

## REST API Integration

Menggunakan **JSONPlaceholder** sebagai simulasi REST API untuk kebutuhan EAS prototype. Respons `GET /posts` dibatasi ke 10 item; ID dari API dipetakan ke materi pembelajaran Bahasa Indonesia yang dikurasi lokal agar konten relevan dan konsisten.

| Method | Endpoint | Fungsi |
|--------|----------|--------|
| GET | `/posts` | Ambil daftar materi |
| POST | `/posts` | Kirim hasil quiz |
| PUT | `/posts/{id}` | Update progress |
| DELETE | `/posts/{id}` | Reset progress |

**Offline fallback:** Jika API tidak dapat diakses, data dimuat dari cache Hive dengan banner informasi.

Base URL: `lib/core/constants/app_constants.dart`

---

## Local Storage (Hive)

Data non-authentication disimpan dalam satu box Hive: `lok4code_box`. Session dan kredensial pengguna dikelola oleh Firebase Authentication, bukan Hive.

| Key | Fungsi |
|-----|--------|
| `cached_lessons_v2` | Cache materi offline |
| `progress_{userId}` | Progress per user |
| `quiz_scores` | Riwayat skor quiz |
| `reminder_enabled` | Preference notifikasi |

---

## Firebase Authentication

- Project Firebase: `Lok4CodeLite` (`lok4codelite-1462300075`)
- Provider: Email/Password
- Register: `createUserWithEmailAndPassword`
- Login: `signInWithEmailAndPassword`
- Logout: `signOut`
- Session check: `FirebaseAuth.instance.currentUser`
- Nama pengguna disimpan pada Firebase profile melalui `updateDisplayName`
- Konfigurasi Android tersedia di `lib/firebase_options.dart` dan `android/app/google-services.json`

Untuk setup ulang project Firebase, buka **Firebase Console → Authentication → Sign-in method**, aktifkan **Email/Password**, lalu jalankan `flutterfire configure` jika identitas aplikasi Android berubah.

---

## Native Device Feature

**Local Push Notification** — `flutter_local_notifications`
- Reminder belajar harian (periodicallyShow)
- Toggle ON/OFF di Settings
- Test notification instan
- Runtime permission Android 13+ (POST_NOTIFICATIONS)

---

## Cara Install & Menjalankan

### Prasyarat

- Flutter SDK >= 3.41 ([install guide](https://docs.flutter.dev/get-started/install))
- Android Studio atau VS Code
- Android device atau emulator (API 24+)

### Langkah

```bash
# 1. Clone repository
git clone [ISI_LINK_REPOSITORY]
cd lok4code_mobile_lite

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

### Build APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

APK akan tersimpan di: `build/app/outputs/flutter-apk/`

---

## Cara Demo Fitur

| Fitur | Langkah |
|-------|---------|
| **Register** | Buka app -> tap "Daftar" -> isi form -> tap "Daftar" |
| **Login** | Input email + password -> tap "Masuk" |
| **Lihat Materi** | Dari home, scroll daftar materi |
| **Detail Materi** | Tap salah satu materi |
| **Tandai Selesai** | Di detail materi -> tap "Tandai Selesai" |
| **Quiz** | Tap "Mulai Quiz" -> jawab 8 soal |
| **Progress** | Tap ikon bar_chart di AppBar |
| **Notifikasi** | Tap ikon settings -> toggle reminder |
| **Logout** | Tap ikon logout di AppBar |

---

## Dokumentasi Lengkap

| Dokumen | Link |
|---------|------|
| EAS Requirements Checklist | [docs/01_EAS_REQUIREMENTS.md](docs/01_EAS_REQUIREMENTS.md) |
| Project Scope | [docs/02_PROJECT_SCOPE.md](docs/02_PROJECT_SCOPE.md) |
| Architecture Guide | [docs/03_ARCHITECTURE_GUIDE.md](docs/03_ARCHITECTURE_GUIDE.md) |
| Feature Checklist | [docs/04_FEATURE_CHECKLIST.md](docs/04_FEATURE_CHECKLIST.md) |
| API Contract | [docs/05_API_CONTRACT.md](docs/05_API_CONTRACT.md) |
| Local Storage Guide | [docs/06_LOCAL_STORAGE_GUIDE.md](docs/06_LOCAL_STORAGE_GUIDE.md) |
| UI/UX Guide | [docs/07_UI_UX_GUIDE.md](docs/07_UI_UX_GUIDE.md) |
| Testing & Demo Checklist | [docs/08_TESTING_AND_DEMO_CHECKLIST.md](docs/08_TESTING_AND_DEMO_CHECKLIST.md) |
| Report Template | [docs/09_REPORT_TEMPLATE.md](docs/09_REPORT_TEMPLATE.md) |
| Progress Log | [docs/10_PROGRESS_LOG.md](docs/10_PROGRESS_LOG.md) |
| Video Demo Script | [docs/11_VIDEO_DEMO_SCRIPT.md](docs/11_VIDEO_DEMO_SCRIPT.md) |
| Screenshot Checklist | [docs/12_SCREENSHOT_CHECKLIST.md](docs/12_SCREENSHOT_CHECKLIST.md) |
| Submission Checklist | [docs/13_SUBMISSION_CHECKLIST.md](docs/13_SUBMISSION_CHECKLIST.md) |

---

## Screenshot

> Screenshot akan ditambahkan setelah capture sesuai checklist docs/12.

| Halaman | Preview |
|---------|---------|
| Login | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Register | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Daftar Materi | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Detail Materi | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Quiz | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Hasil Quiz | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Progress | [MASUKKAN_SCREENSHOT_DI_SINI] |
| Settings | [MASUKKAN_SCREENSHOT_DI_SINI] |

---

## Link

| Item | Link |
|------|------|
| Repository | [ISI_LINK_REPOSITORY] |
| APK Download | [ISI_LINK_APK] |
| Video Demo | [ISI_LINK_VIDEO_DEMO] |

---

## EAS Compliance Checklist

| Requirement | Status |
|-------------|--------|
| UI/UX responsif (Material 3, SafeArea) | ✅ DONE |
| Auth (Register, Login, Logout) | ✅ DONE |
| State Management Riverpod | ✅ DONE |
| REST API GET | ✅ DONE |
| REST API POST | ✅ DONE |
| REST API PUT | ✅ DONE |
| REST API DELETE | ✅ DONE |
| Loading State | ✅ DONE |
| Error State + Retry | ✅ DONE |
| Offline / Cache | ✅ DONE |
| Local Storage (Hive) | ✅ DONE |
| Local Push Notification | ✅ DONE |
| Clean Architecture / MVVM | ✅ DONE |
| flutter analyze 0 issues | ✅ DONE |
| APK release | ✅ DONE |

---

## Catatan Penting

- **Autentikasi** menggunakan Firebase Authentication Email/Password. Password tidak disimpan di Hive atau source code.
- `AuthController` dan `AuthRepository` tetap menjadi abstraksi utama sehingga UI tidak bergantung langsung pada SDK Firebase.
- **JSONPlaceholder** adalah API dummy — data tidak benar-benar tersimpan di server.
  Tujuan: membuktikan implementasi GET/POST/PUT/DELETE dan error handling.
- **Hive** dipilih karena ringan, cepat, dan mendukung data kompleks (List, Map).
- **Android API 33+** memerlukan runtime permission POST_NOTIFICATIONS — sudah ditangani.
- **Signing release** saat ini memakai debug signing key untuk distribusi tugas EAS, bukan untuk publikasi Play Store.

---

## Lisensi

Proyek ini dibuat untuk keperluan EAS mata kuliah **Pengembangan Aplikasi Bergerak**.
