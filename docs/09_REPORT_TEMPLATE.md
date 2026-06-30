# 09 - Laporan EAS Pengembangan Aplikasi Bergerak

> **Draft Laporan — Siap diisi screenshot dan ditandatangani.**
>
> Nama: Henokh Yeremia  
> NBI: 1462300075  
> Kelas: D  
> Judul Aplikasi: Lok4Code Mobile Lite  
> Tema: Edu-Tech / Platform Pembelajaran

---

## COVER

```
┌─────────────────────────────────────┐
│                                     │
│      LAPORAN EAS                    │
│  PENGEMBANGAN APLIKASI BERGERAK     │
│                                     │
│                                     │
│          LOK4CODE MOBILE LITE       │
│     Aplikasi Pembelajaran Coding    │
│            Berbasis Mobile          │
│                                     │
│                                     │
│     Nama    : Henokh Yeremia        │
│     NBI     : 1462300075            │
│     Kelas   : D                     │
│                                     │
│                                     │
│   PROGRAM STUDI ILMU KOMPUTER       │
│   FAKULTAS SAINS DAN TEKNOLOGI      │
│   [ISI_NAMA_UNIVERSITAS]            │
│   2026                              │
│                                     │
└─────────────────────────────────────┘
```

---

## 1. Latar Belakang

Pembelajaran coding menjadi semakin penting di era digital saat ini. Banyak pemula yang ingin belajar pemrograman namun kesulitan karena materi tersebar di berbagai platform dan tidak terstruktur. Selain itu, kurangnya media belajar interaktif yang menggabungkan materi pembelajaran dengan kuis evaluasi dalam satu aplikasi mobile membuat proses belajar menjadi kurang efektif.

Aplikasi mobile berbasis Android menjadi pilihan tepat karena hampir setiap mahasiswa memiliki smartphone Android. Oleh karena itu, dikembangkan **Lok4Code Mobile Lite**, sebuah aplikasi pembelajaran coding dasar untuk pemula yang menyediakan mini course, quiz interaktif, tracking progress, dan fitur pengingat belajar — semuanya dalam satu aplikasi mobile yang ringan dan mudah digunakan.

---

## 2. Tujuan Aplikasi

1. Membantu pemula belajar dasar pemrograman melalui mini course yang terstruktur.
2. Menyediakan quiz interaktif untuk menguji pemahaman materi.
3. Melacak progress belajar pengguna secara visual (persentase, skor, riwayat).
4. Membiasakan belajar rutin dengan fitur reminder notifikasi.
5. Menerapkan arsitektur Clean Architecture / MVVM dengan state management Riverpod.
6. Membuktikan pemahaman integrasi REST API (GET, POST, PUT, DELETE) dan local storage.

---

## 3. Deskripsi Singkat Aplikasi

**Lok4Code Mobile Lite** adalah aplikasi mobile edukasi coding untuk pemula berbasis Android. Aplikasi ini menyediakan materi dasar pemrograman dalam format mini course yang mudah dipahami, dilengkapi dengan quiz interaktif untuk menguji pemahaman, fitur tracking progress untuk memantau perkembangan belajar, dan notifikasi pengingat agar pengguna konsisten belajar.

Aplikasi dibangun menggunakan **Flutter** dengan arsitektur **MVVM + Clean Architecture**, state management **Riverpod**, **Firebase Authentication**, penyimpanan lokal **Hive**, dan integrasi **REST API** simulasi menggunakan JSONPlaceholder.

---

## 4. Alur Logika Program

```
Splash Screen
    |
    +-- Ada session? -> Home (LessonsPage)
    |
    +-- Tidak ada session? -> LoginPage
                                |
                  +-- Register -+
                  |             |
                  v             v
            RegisterPage    LoginPage
                  |             |
                  +------+------+
                         | Login sukses
                         v
                    LessonsPage
                         |
            +------------+------------+
            |            |            |
            v            v            v
      LessonDetail   QuizPage     ProgressPage
            |            |            |
            v            v            v
      Tandai Selesai  QuizResult   Lihat Riwayat
                         |
                         v
                  POST hasil quiz ke API
```

**Detail alur:**

1. **Splash Screen** — Membuka aplikasi, cek current user/session Firebase Authentication.
2. **Jika ada session** -> langsung ke LessonsPage.
3. **Jika tidak ada session** -> tampilkan LoginPage.
4. **Register** — User baru mengisi form (nama, email, password, confirm password). Akun dibuat melalui Firebase Authentication dan nama disimpan sebagai `displayName`.
5. **Login** — User login melalui Firebase Authentication Email/Password. SDK Firebase mempertahankan session secara otomatis.
6. **LessonsPage** — Menampilkan greeting, info card, banner quiz, dan daftar materi. Data dari API JSONPlaceholder, fallback ke Hive cache.
7. **LessonDetailPage** — Menampilkan judul, level, estimasi waktu, tags, konten materi. Tombol "Tandai Selesai" untuk menandai progress.
8. **QuizPage** — 8 soal pilihan ganda. Satu soal per layar. Feedback benar/salah setelah menjawab. Progress bar menunjukkan posisi soal.
9. **QuizResultPage** — Menampilkan skor, status lulus/gagal, dan tombol aksi.
10. **ProgressPage** — Ring progress persentase, statistik grid, riwayat quiz, tombol reset.
11. **SettingsPage** — Toggle reminder notifikasi, status izin, test notification, info akun, tombol logout.

---

## 5. Arsitektur Program

**Pattern:** MVVM (Model-View-ViewModel) + Clean Architecture Sederhana

```
+--------------------------------------+
|  Presentation Layer (UI + Widget)    |
+--------------------------------------+
|  Controller Layer (Riverpod)         |
+--------------------------------------+
|  Repository Layer (Abstraction)      |
+--------------------------------------+
|  Data Source (API + Local Storage)   |
+--------------------------------------+
```

### Layer Detail:

| Layer | Komponen | Fungsi |
|-------|----------|--------|
| Presentation | Pages, Widgets | Menampilkan UI, menerima input user |
| Controller | StateNotifier (Riverpod) | Logic bisnis, state management |
| Repository | Abstract + Impl | Jembatan API vs Local Storage |
| Data Source | FirebaseAuth, ApiClient (Dio), Hive | Authentication, HTTP request, dan local storage |

### Struktur Folder:

```
lib/
+-- main.dart                    # Entry point + Hive init
+-- app/                         # Konfigurasi app
|   +-- app.dart                 # MaterialApp + GoRouter
|   +-- router.dart              # Route definitions
|   +-- theme.dart               # Material 3 theme
+-- core/                        # Core layer
|   +-- constants/               # App constants
|   +-- errors/                  # Custom exception
|   +-- network/                 # ApiClient, NetworkInfo
|   +-- storage/                 # LocalStorageService (Hive)
|   +-- utils/                   # Validators
+-- features/                    # Modular features
|   +-- auth/                    # Auth (domain, data, presentation)
|   +-- lessons/                 # Lessons (domain, data, presentation)
|   +-- quiz/                    # Quiz (domain, data, presentation)
|   +-- progress/                # Progress (domain, data, presentation)
|   +-- notification/            # Notification (service, settings)
+-- shared/                      # Shared widgets
    +-- widgets/                 # AppButton, AppTextField, dll
```

### Flow Data:

```
User Interaction -> Widget (UI)
    -> ref.read/ref.watch (Riverpod)
    -> Controller / StateNotifier
    -> Repository (abstract)
    -> API Service / Local Storage
    -> Model / Entity
    -> Controller (update state)
    -> UI Rebuild sesuai state
```

---

## 6. Fitur Aplikasi

| No | Fitur | Implementasi |
|----|-------|--------------|
| 1 | Splash Screen | Cek `FirebaseAuth.instance.currentUser`, redirect otomatis |
| 2 | Register | Form validasi, `createUserWithEmailAndPassword`, update `displayName` |
| 3 | Login | `signInWithEmailAndPassword`, session dikelola Firebase SDK |
| 4 | Logout | `FirebaseAuth.signOut`, redirect ke login |
| 5 | Daftar Materi | GET dari API JSONPlaceholder, cache ke Hive, fallback offline |
| 6 | Detail Materi | Tampilkan konten, tags, level, estimasi waktu |
| 7 | Tandai Selesai | Update progress ke Hive + simulasi PUT API |
| 8 | Quiz Pilihan Ganda | 8 soal, feedback benar/salah, skor akhir |
| 9 | Hasil Quiz | Skor, status lulus/gagal (>=70 lulus), POST ke API |
| 10 | Progress Belajar | Ring %, grid stat (materi selesai, skor, percobaan) |
| 11 | Riwayat Quiz | List riwayat skor dengan tanggal |
| 12 | Reset Progress | DELETE simulasi ke API + hapus lokal, dengan konfirmasi |
| 13 | Notifikasi Reminder | Local push notification, toggle ON/OFF |
| 14 | Test Notification | Kirim notifikasi instan untuk verifikasi |
| 15 | Izin Notifikasi | Request runtime permission Android 13+ |
| 16 | Settings | Toggle reminder, info akun, logout |

---

## 7. State Management

**Platform:** Riverpod (StateNotifier + Provider)

| Provider | Tipe | Fungsi |
|----------|------|--------|
| `authControllerProvider` | StateNotifier | Login, register, logout, session check |
| `lessonsControllerProvider` | StateNotifier | Fetch lessons, cache, loading/error state |
| `quizControllerProvider` | StateNotifier | Quiz state, pilih jawaban, feedback, submit |
| `progressControllerProvider` | StateNotifier | Progress CRUD, riwayat, reset |
| `notificationControllerProvider` | StateNotifier | Toggle reminder, permission, test |

**Pattern Provider:**
```dart
// 1. State class (loading, error, data)
class AuthState { ... }

// 2. StateNotifier (logic bisnis)
class AuthController extends StateNotifier<AuthState> { ... }

// 3. Provider (inject ke UI)
final authControllerProvider = StateNotifierProvider<AuthController, AuthState>(...);
```

---

## 8. API yang Digunakan

**Base URL:** `https://jsonplaceholder.typicode.com`

| Method | Endpoint | Fungsi |
|--------|----------|--------|
| GET | `/posts` | Ambil daftar materi (dimapping ke LessonModel) |
| POST | `/posts` | Kirim hasil quiz (simulasi, data tidak tersimpan di server) |
| PUT | `/posts/{id}` | Update progress belajar (simulasi) |
| DELETE | `/posts/{id}` | Reset progress (simulasi) |

**Catatan:**
- Menggunakan **JSONPlaceholder** sebagai simulasi REST API untuk kebutuhan EAS prototype.
- JSONPlaceholder menerima request apapun dan mengembalikan response simulasi.
- Respons `GET /posts` dibatasi ke 10 ID. Judul, deskripsi, konten Bahasa Indonesia, level, estimatedMinutes, dan tags dikurasi lokal karena JSONPlaceholder adalah API dummy.
- Base URL dapat diganti di `lib/core/constants/app_constants.dart` untuk migrasi ke backend asli.

**Offline Fallback:**
- Jika API tidak dapat diakses, data akan dimuat dari cache lokal Hive.
- Banner "Menampilkan data tersimpan" ditampilkan.
- Data lokal tidak akan hilang meskipun API error.

---

## 9. Authentication dan Local Storage

**Authentication:** Firebase Authentication Email/Password pada project `Lok4CodeLite` (`lok4codelite`). Provider Email/Password telah aktif dan diverifikasi melalui pengujian registrasi. Password dan session tidak disimpan di Hive.

**Platform:** Hive (single box: `lok4code_box`)

| Key | Tipe Data | Fungsi |
|-----|-----------|--------|
| `cached_lessons_v2` | List<Map> | Cache 10 materi Bahasa Indonesia untuk akses offline |
| `progress_{userId}` | Map | Data progress per user (completedLessons, score, attempts) |
| `quiz_scores` | List<Map> | Riwayat skor quiz (score, correct, total, date) |
| `reminder_enabled` | bool | Status toggle notifikasi (true/false) |

**Strategy:**
- **Write:** Simpan ke Hive langsung (optimis), kirim ke API di background.
- **Read lessons:** Coba API dulu -> sukses? cache ke Hive -> tampilkan. Gagal? baca dari Hive dan tampilkan banner offline.

> Firebase Authentication mengelola password secara aman. `LocalStorageService` hanya dipakai untuk cache lessons, progress, quiz history, dan reminder preference.

---

## 10. Native Device Feature

**Fitur:** Local Push Notification

| Item | Detail |
|------|--------|
| **Package** | `flutter_local_notifications` |
| **Fungsi** | Mengirim notifikasi pengingat belajar harian |
| **Trigger** | Diatur di halaman Settings (toggle ON/OFF) |
| **Schedule** | Periodic (daily) menggunakan `periodicallyShow` |
| **Permission** | Request runtime untuk Android 13+ (POST_NOTIFICATIONS) |
| **Test** | "Kirim Test Notification" untuk verifikasi |
| **Boot** | Notification channel tetap terdaftar setelah reboot |

---

## 11. Screenshot Aplikasi

> [Tempel screenshot aplikasi sesuai checklist docs/12_SCREENSHOT_CHECKLIST.md]

| Screenshot | Keterangan |
|------------|------------|
| [MASUKKAN_SCREENSHOT_DI_SINI] | Halaman Login dengan field terisi |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Halaman Register |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Daftar Materi (LessonsPage) dengan data dari API |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Detail Materi (LessonDetailPage) |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Quiz Page dengan feedback jawaban benar (hijau) |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Quiz Page dengan feedback jawaban salah (merah) |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Hasil Quiz Lulus (QuizResultPage) |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Hasil Quiz Belum Lulus (QuizResultPage) |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Progress Belajar (ProgressPage) dengan data |
| [MASUKKAN_SCREENSHOT_DI_SINI] | Pengaturan / Notifikasi (SettingsPage) |

---

## 12. Link Video Demo

[ISI_LINK_VIDEO_DEMO]

---

## 13. Link Repository

[ISI_LINK_REPOSITORY]

---

## 14. Link APK

[ISI_LINK_APK]

---

## 15. Kesimpulan

**Lok4Code Mobile Lite** berhasil dikembangkan sebagai aplikasi pembelajaran coding dasar untuk pemula berbasis Android. Aplikasi ini memenuhi seluruh requirement EAS:

1. **Autentikasi** — Register, login, logout, dan session persisten dengan Firebase Authentication Email/Password.
2. **UI/UX Responsif** — Material 3 design, SafeArea, SingleChildScrollView, konsisten.
3. **State Management** — Riverpod dengan StateNotifier per fitur.
4. **REST API** — GET, POST, PUT, DELETE melalui Dio dengan JSONPlaceholder.
5. **Loading / Error / Offline State** — Reusable widgets + cache fallback.
6. **Local Storage** — Hive untuk cache, progress, quiz history, dan preference; bukan untuk password/session auth.
7. **Native Feature** — Local push notification dengan permission handler.
8. **Clean Architecture** — MVVM pattern dengan pemisahan presentation, controller, repository, dan data source.

**Kendala yang dihadapi:**
- JSONPlaceholder adalah API dummy sehingga materi Bahasa Indonesia, level, tags, dan estimasi waktu dikurasi lokal berdasarkan ID dari API.
- Android 13+ memerlukan runtime permission untuk notifikasi yang membutuhkan penanganan khusus.
- Flutter 3.41 memperkenalkan perubahan API seperti `CardThemeData` yang memerlukan penyesuaian.

**Kesimpulan akhir:** Aplikasi siap untuk di-build, diuji, dan dipresentasikan. Seluruh fitur berjalan sesuai rencana dengan `flutter analyze` 0 issues.

---

*Laporan ini dibuat sebagai syarat EAS Mata Kuliah Pengembangan Aplikasi Bergerak.*
