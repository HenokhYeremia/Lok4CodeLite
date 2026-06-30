# 08 - Testing & Demo Checklist

> Panduan demo dan pengujian aplikasi **Lok4Code Mobile Lite**.

---

## A. Checklist Demo Langsung

| No | Skenario | Langkah | Status |
|----|----------|---------|--------|
| 1 | Register | Buka app -> tap "Register" -> isi nama, email, password, confirm -> tap "Daftar" | PASS |
| 2 | Login | Input email + password -> tap "Masuk" -> redirect ke Home | PASS |
| 3 | Validasi Login | Input email kosong -> tap "Masuk" -> tampil error validasi | PASS |
| 4 | Validasi Register | Input password < 6 karakter -> tampil error | PASS |
| 5 | Session Check | Tutup app -> buka lagi -> splash -> langsung ke Home (session aktif) | PASS |
| 6 | Lihat Materi | Home -> daftar materi tampil dari API -> loading state lalu data muncul | PASS |
| 7 | Cache Offline | Buka Lessons sekali online -> matikan internet -> buka lagi -> data dari cache + banner orange | PASS |
| 8 | Detail Materi | Tap salah satu materi -> halaman detail tampil (judul, level, waktu, tags, konten) | PASS |
| 9 | Tandai Selesai | Di detail materi -> tap "Tandai Selesai" -> badge "Selesai" muncul + SnackBar hijau | PASS |
| 10 | Kerjakan Quiz | Tap "Mulai Quiz" -> jawab soal -> tap "Lanjut" -> feedback benar/salah muncul | PASS |
| 11 | Feedback Benar | Jawab benar -> card hijau + penjelasan | PASS |
| 12 | Feedback Salah | Jawab salah -> card merah + penjelasan + jawaban benar ditandai | PASS |
| 13 | Progress Quiz | LinearProgressIndicator bertambah tiap soal | PASS |
| 14 | Hasil Quiz (Lulus) | Skor >= 70 -> status LULUS | PASS |
| 15 | Hasil Quiz (Gagal) | Skor < 70 -> status BELUM LULUS | PASS |
| 16 | Riwayat Quiz | Quiz selesai -> cek ProgressPage -> ada riwayat quiz baru | PASS |
| 17 | Progress Page | Ring persentase, stat grid (materi selesai, skor, percobaan), riwayat quiz | PASS |
| 18 | Reset Progress | Tap "Reset Progress" -> konfirmasi dialog -> progress kembali ke awal | PASS |
| 19 | Notifikasi (Toggle) | Settings -> toggle reminder ON -> snackbar sukses | PASS |
| 20 | Test Notification | Settings -> tap "Kirim Test Notification" -> notifikasi muncul di system tray | PASS |
| 21 | Izin Notifikasi | Jika notifikasi belum diizinkan -> tap "Aktifkan Izin" -> dialog permission muncul | PASS |
| 22 | Logout | Settings atau ikon logout di AppBar -> kembali ke Login | PASS |
| 23 | Splash Screen | Buka app -> splash muncul (logo + nama) -> redirect sesuai session | PASS |

---

## B. Manual Testing Result

| No | Skenario | Hasil yang Diharapkan | Status |
|----|----------|-----------------------|--------|
| 1 | Register dengan data valid | User terdaftar, redirect ke Home | ✅ PASS |
| 2 | Register dengan email duplikat | Error "Email sudah terdaftar" | ✅ PASS |
| 3 | Login dengan data valid | Login berhasil, redirect ke Home | ✅ PASS |
| 4 | Login dengan password salah | Error "Email atau password salah" | ✅ PASS |
| 5 | Login dengan email tidak terdaftar | Error "Email tidak terdaftar" | ✅ PASS |
| 6 | Logout | Session terhapus, redirect ke login | ✅ PASS |
| 7 | Splash session aktif | Otomatis ke Home tanpa login ulang | ✅ PASS |
| 8 | Load lessons dari API | List materi tampil dengan loading state | ✅ PASS |
| 9 | Tap lesson card | Navigasi ke detail materi | ✅ PASS |
| 10 | Tandai materi selesai | Badge "Selesai" + SnackBar + progress bertambah | ✅ PASS |
| 11 | Matikan internet, buka lessons | Data dari cache + banner orange | ✅ PASS |
| 12 | Kerjakan quiz 8 soal | Feedback tiap soal, auto-navigate ke hasil | ✅ PASS |
| 13 | Quiz result lulus (score >= 70) | Status LULUS, skor ditampilkan | ✅ PASS |
| 14 | Quiz result gagal (score < 70) | Status BELUM LULUS, skor ditampilkan | ✅ PASS |
| 15 | Progress page menampilkan data | Ring %, stat grid, riwayat quiz | ✅ PASS |
| 16 | Reset progress | Semua data progress terhapus, konfirmasi dialog | ✅ PASS |
| 17 | Settings toggle reminder ON | Reminder aktif, SnackBar sukses | ✅ PASS |
| 18 | Test notification | Notifikasi muncul di notification tray | ✅ PASS |
| 19 | Settings info akun | Nama, email, versi aplikasi tampil | ✅ PASS |
| 20 | Navigasi semua halaman | Tidak ada crash, semua route berfungsi | ✅ PASS |

---

## C. Checklist Screenshot untuk Laporan

| No | Kondisi | Halaman |
|----|---------|---------|
| 1 | Login dengan field terisi | LoginPage |
| 2 | Register dengan error validasi | RegisterPage |
| 3 | Daftar materi berhasil dimuat | LessonsPage |
| 4 | Detail materi | LessonDetailPage |
| 5 | Quiz sedang dikerjakan (satu soal) | QuizPage |
| 6 | Feedback jawaban benar (hijau) | QuizPage |
| 7 | Feedback jawaban salah (merah) | QuizPage |
| 8 | Hasil quiz lulus (skor >= 70) | QuizResultPage |
| 9 | Hasil quiz belum lulus (skor < 70) | QuizResultPage |
| 10 | Progress dengan riwayat | ProgressPage |
| 11 | Error/offline state | LessonsPage / any |
| 12 | Settings / notifikasi | SettingsPage |

---

## D. Checklist Build

| No | Item | Command | Status |
|----|------|---------|--------|
| 1 | Flutter analyze | `flutter analyze` | ✅ PASS (0 issues) |
| 2 | Flutter test | `flutter test` | ✅ PASS (10 tests) |
| 3 | Build APK release | `flutter build apk --release` | ✅ DONE (51.0MB) |
| 4 | Install APK ke device | `flutter install` atau manual | MANUAL ACTION |

> Automated test mencakup validator, delegasi register/login/session/logout pada AuthController, fallback cache lessons, penyimpanan quiz saat POST gagal, progress per user, reset per user, dan regresi layout tombol/banner. Firebase Authentication perlu diuji pada device setelah provider Email/Password aktif.

---

## E. Checklist Video Demo

| No | Adegan | Durasi |
|----|--------|--------|
| 1 | Buka aplikasi (splash) | 3 detik |
| 2 | Register akun baru | 10 detik |
| 3 | Login | 5 detik |
| 4 | Lihat daftar materi | 5 detik |
| 5 | Buka detail materi + tandai selesai | 10 detik |
| 6 | Kerjakan quiz (dari awal sampai hasil) | 20 detik |
| 7 | Cek progress | 5 detik |
| 8 | Simulasi error/offline (matikan data) | 10 detik |
| 9 | Toggle notifikasi + test notif | 5 detik |
| 10 | Logout | 3 detik |
| | **Total estimasi** | **~1,5 menit** |

---

## F. Catatan untuk Presentasi

| Poin | Penjelasan |
|------|------------|
| State Management | Tunjukkan Riverpod di debug console atau code walkthrough |
| API Integration | Tunjukkan ApiClient, GET/POST/PUT/DELETE |
| Local Storage | Buka Hive box viewer atau code |
| Clean Architecture | Tunjukkan struktur folder dan flow data |
| Error Handling | Tunjukkan error view + fallback lokal |
| Notification | Demonstrasikan notifikasi muncul |
