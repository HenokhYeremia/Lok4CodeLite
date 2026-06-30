# 01 - EAS Requirements Checklist

> Mata Kuliah: Pengembangan Aplikasi Bergerak  
> Semester: Genap TA 2025/2026

---

## A. Identitas Mahasiswa

| Item | Isian |
|------|-------|
| Nama | Henokh Yeremia |
| NBI | 1462300075 |
| Kelas | D |
| Judul Aplikasi | Lok4Code Mobile Lite |
| Tema | Edu-Tech / Platform Pembelajaran |

---

## B. Daftar Requirement EAS

| No | Requirement | Status | Keterangan |
|----|------------|--------|------------|
| 1 | UI/UX responsif, rapi, konsisten, intuitif | DONE | Material 3 theme, SafeArea, SingleChildScrollView, CardTheme, konsisten |
| 2 | Autentikasi (Login / Register / Logout) | CODE DONE / VERIFY PROVIDER | Firebase Authentication melalui AuthRepository/Riverpod; aktifkan Email/Password di Firebase Console |
| 3 | State management terstruktur (Riverpod) | DONE | StateNotifier per fitur, Provider pattern dependency injection |
| 4 | Networking & REST API (GET, POST, PUT, DELETE) | DONE | ApiClient Dio, LessonApiService, JSONPlaceholder simulasi |
| 5 | Loading state | DONE | CircularProgressIndicator, LoadingView reusable widget |
| 6 | Error state | DONE | ErrorView reusable dengan retry button |
| 7 | Offline / cached state | DONE | Cache fallback ke Hive, banner "Menampilkan data tersimpan" |
| 8 | Local storage (cache, progress, skor, reminder) | DONE | Hive satu box `lok4code_box`; session auth dikelola Firebase |
| 9 | Local Push Notification | DONE | flutter_local_notifications, permission handler, toggle switch |
| 10 | Clean Architecture / MVVM | DONE | UI - Controller - Repository - Service/Data Source terpisah |
| 11 | APK release bisa dibuild | DONE | Release build lulus; APK final tersedia di folder release |
| 12 | Repository rapi + README.md | DONE | README lengkap dengan identitas, fitur, arsitektur, cara install |
| 13 | File markdown panduan | DONE | 13 file di folder docs/ + README |

---

## C. Fitur Wajib Aplikasi

| Fitur | Halaman | Status |
|-------|---------|--------|
| Splash Screen + Cek Session | SplashPage | DONE |
| Register | RegisterPage | DONE |
| Login | LoginPage | DONE |
| Daftar Materi | LessonsPage | DONE |
| Detail Materi | LessonDetailPage | DONE |
| Quiz Pilihan Ganda | QuizPage | DONE |
| Hasil Quiz + Skor | QuizResultPage | DONE |
| Progress Belajar | ProgressPage | DONE |
| Pengaturan + Notifikasi | SettingsPage | DONE |
| Logout | SettingsPage / AppBar | DONE |

---

## D. Target Build

| Item | Status |
|------|--------|
| flutter analyze clean | DONE (0 issues) |
| flutter test | DONE (10 tests passed) |
| flutter build apk --release success | DONE |
| APK size wajar | DONE (53,488,865 bytes / 51.0 MB) |
| APK final | `release/Lok4Code-Mobile-Lite-Henokh-1462300075.apk` |

---

## E. Dokumen Tambahan

| Dokumen | Status |
|---------|--------|
| Laporan PDF | DRAFT READY (docs/09) |
| Video Demo | READY TO RECORD (script di docs/11) |
| Screenshot Aplikasi | READY TO CAPTURE (checklist di docs/12) |
