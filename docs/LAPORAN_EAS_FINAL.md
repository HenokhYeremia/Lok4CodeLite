# LAPORAN EAS PENGEMBANGAN APLIKASI BERGERAK

## COVER

**UNIVERSITAS 17 AGUSTUS 1945 SURABAYA**

**LAPORAN EAS TAKE HOME**  
**MATA KULIAH PENGEMBANGAN APLIKASI BERGERAK**

**LOK4CODE MOBILE LITE**  
**Tema: Edu-Tech / Platform Pembelajaran**

Disusun oleh:

| Identitas | Keterangan |
|---|---|
| Nama | Henokh Yeremia |
| NBI | 1462300075 |
| Kelas | D |
| Mata Kuliah | Pengembangan Aplikasi Bergerak |
| Judul Aplikasi | Lok4Code Mobile Lite |
| Tema Proyek | Edu-Tech / Platform Pembelajaran |

**Tahun 2026**

---

## 1. Latar Belakang

Pemrograman merupakan salah satu kompetensi penting dalam perkembangan teknologi digital. Namun, proses mempelajari pemrograman sering menjadi tantangan bagi pemula karena terdapat banyak konsep dasar yang harus dipahami secara bertahap. Konsep seperti variabel, tipe data, percabangan (*conditional*), perulangan (*looping*), dan fungsi (*function*) dapat terasa sulit apabila disampaikan tanpa materi yang ringkas dan latihan yang terarah.

Pemula juga membutuhkan media belajar yang dapat digunakan secara fleksibel melalui perangkat bergerak. Materi yang terlalu panjang dan tidak disertai latihan dapat membuat pengguna kesulitan mengukur pemahamannya. Selain itu, tanpa pencatatan hasil dan kemajuan belajar, pengguna tidak memiliki gambaran yang jelas mengenai materi yang sudah dipelajari maupun nilai yang telah diperoleh.

Lok4Code Mobile Lite dikembangkan sebagai aplikasi pembelajaran coding dasar berbasis mobile untuk membantu mengatasi permasalahan tersebut. Aplikasi ini menyajikan materi berbasis teks, quiz interaktif, feedback jawaban, pencatatan skor, progress belajar, dan reminder belajar. Dengan alur yang sederhana, pengguna dapat mempelajari materi, mengerjakan quiz, dan memantau perkembangan belajarnya melalui satu aplikasi.

## 2. Tujuan Aplikasi

Tujuan pengembangan Lok4Code Mobile Lite adalah sebagai berikut:

1. Membantu pengguna mempelajari konsep dasar pemrograman secara bertahap.
2. Menyediakan materi pembelajaran singkat berbasis teks yang mudah dibaca melalui perangkat mobile.
3. Menyediakan quiz interaktif sebagai sarana latihan dan evaluasi pemahaman.
4. Menyimpan skor quiz dan progress belajar pengguna.
5. Memberikan reminder belajar melalui fitur Local Push Notification.
6. Menerapkan autentikasi, state management, integrasi REST API, local storage, serta fitur native device.
7. Memenuhi komponen teknis EAS mata kuliah Pengembangan Aplikasi Bergerak.

## 3. Deskripsi Singkat Aplikasi

Lok4Code Mobile Lite adalah aplikasi mobile bertema Edu-Tech yang dikembangkan menggunakan Flutter dan Dart. Aplikasi ditujukan bagi pengguna yang ingin mempelajari dasar-dasar coding melalui materi ringkas dan latihan pilihan ganda.

Fitur utama aplikasi meliputi autentikasi pengguna menggunakan Firebase Authentication, daftar dan detail materi pembelajaran, quiz interaktif, perhitungan hasil quiz, pencatatan progress, integrasi REST API, penyimpanan data lokal menggunakan Hive, dan reminder belajar menggunakan Local Push Notification. Aplikasi juga menangani kondisi loading, error, data kosong, dan kegagalan koneksi dengan fallback cache lokal pada fitur materi.

Teknologi utama yang digunakan adalah:

- Flutter dan Dart untuk pengembangan aplikasi mobile.
- Firebase Authentication untuk register, login, logout, dan session pengguna.
- Riverpod untuk manajemen state.
- Dio dan REST API JSONPlaceholder untuk simulasi integrasi Web API.
- Hive untuk cache materi, progress, riwayat quiz, dan preferensi reminder.
- `flutter_local_notifications` untuk Local Push Notification.
- Clean Architecture/MVVM style untuk pemisahan tanggung jawab kode.

## 4. Alur Logika Program

Alur logika utama Lok4Code Mobile Lite adalah sebagai berikut:

1. Saat aplikasi dibuka, `SplashPage` melakukan pemeriksaan session pengguna melalui Firebase Authentication.
2. Jika pengguna belum login, aplikasi mengarahkan pengguna ke `LoginPage`.
3. Pengguna yang belum memiliki akun dapat membuka `RegisterPage` dan membuat akun menggunakan Firebase Authentication.
4. Setelah register atau login berhasil, pengguna diarahkan ke `LessonsPage`.
5. `LessonsPage` meminta data materi melalui Web API menggunakan metode GET.
6. Apabila request API gagal, repository mencoba menampilkan cache materi yang tersimpan di Hive.
7. Pengguna dapat memilih materi untuk membuka `LessonDetailPage` dan membaca isi materi berbasis teks.
8. Pengguna dapat menandai materi sebagai selesai.
9. Progress materi disimpan terlebih dahulu ke local storage, kemudian aplikasi mencoba mengirim pembaruan ke API menggunakan metode PUT.
10. Pengguna dapat membuka fitur quiz dan mengerjakan pertanyaan pilihan ganda.
11. Setiap jawaban divalidasi oleh controller, kemudian aplikasi menampilkan feedback benar atau salah.
12. Setelah seluruh soal selesai, aplikasi menghitung skor dan menentukan status lulus atau belum lulus.
13. Hasil quiz disimpan ke local storage dan aplikasi mencoba mengirim hasil tersebut ke API menggunakan metode POST.
14. `ProgressPage` menampilkan persentase progress, jumlah materi selesai, skor terakhir, skor terbaik, jumlah percobaan, dan riwayat quiz.
15. Pengguna dapat melakukan reset progress. Data lokal pengguna dihapus dan aplikasi mencoba menjalankan request DELETE ke API simulasi.
16. Pengguna dapat membuka halaman pengaturan notifikasi dan mengaktifkan reminder belajar.
17. Preferensi reminder disimpan di Hive dan notifikasi dijadwalkan menggunakan Local Push Notification.
18. Pengguna dapat logout. Firebase Authentication menghapus session aktif, kemudian aplikasi kembali ke halaman login.

## 5. Arsitektur Program

Lok4Code Mobile Lite menerapkan pendekatan Clean Architecture/MVVM style. Pendekatan ini digunakan agar tampilan, pengelolaan state, logika bisnis, akses API, dan penyimpanan lokal tidak tercampur dalam satu file.

Layer utama aplikasi adalah sebagai berikut:

- **Presentation Layer:** Berisi halaman dan widget UI seperti `LoginPage`, `RegisterPage`, `LessonsPage`, `LessonDetailPage`, `QuizPage`, `QuizResultPage`, `ProgressPage`, dan `NotificationSettingsPage`.
- **Controller/ViewModel Layer:** Berisi Riverpod controller yang menerima aksi dari UI, mengatur state, dan memanggil repository.
- **Repository Layer:** Menjadi penghubung antara controller dengan Firebase Authentication, REST API, dan local storage.
- **Data Layer:** Berisi `ApiClient`, API service, implementasi repository, notification service, dan local storage service.
- **Domain/Model Layer:** Berisi kontrak repository dan model domain seperti `UserModel`, `LessonModel`, `QuizModel`, `QuizResultModel`, dan `ProgressModel`.

Aliran data aplikasi dapat digambarkan sebagai berikut:

```text
UI
  -> Controller / ViewModel (Riverpod)
  -> Repository
  -> Firebase Authentication / REST API / Local Storage
  -> Repository
  -> Controller / ViewModel
  -> UI
```

Pemisahan ini membuat logika bisnis lebih mudah diuji, mengurangi ketergantungan langsung antara UI dan sumber data, serta memudahkan penggantian API simulasi dengan backend sebenarnya pada pengembangan berikutnya.

## 6. Struktur Folder

Struktur folder utama pada direktori `lib/` adalah sebagai berikut:

```text
lib/
├── app/
├── core/
├── features/
│   ├── auth/
│   ├── lessons/
│   ├── quiz/
│   ├── progress/
│   └── notification/
├── shared/
├── firebase_options.dart
└── main.dart
```

Penjelasan fungsi setiap folder:

- `app/` digunakan untuk konfigurasi aplikasi, router, dan theme.
- `core/` berisi service dan utilitas umum, seperti network client, local storage service, exception, konstanta, dan validator.
- `features/` berisi modul berdasarkan fitur. Setiap fitur memisahkan presentation, domain, dan data sesuai kebutuhannya.
- `shared/` berisi widget reusable seperti tombol, text field, loading view, error view, empty view, dan section title.
- `firebase_options.dart` berisi konfigurasi Firebase untuk platform Android.
- `main.dart` menjadi titik awal aplikasi dan melakukan inisialisasi Firebase, Hive, serta service aplikasi.

## 7. Fitur Aplikasi

### 7.1 Autentikasi

Autentikasi Lok4Code Mobile Lite menggunakan Firebase Authentication dengan provider Email/Password. Fitur yang tersedia meliputi:

- Register akun menggunakan nama, email, password, dan konfirmasi password.
- Login menggunakan email dan password yang telah terdaftar.
- Logout untuk mengakhiri session pengguna.
- Pemeriksaan `FirebaseAuth.instance.currentUser` pada splash screen.
- Penyimpanan nama pengguna pada profil Firebase melalui `updateDisplayName`.
- Pemetaan error Firebase menjadi pesan yang lebih mudah dipahami pengguna.

Session autentikasi dikelola oleh Firebase Auth SDK. Hive tidak digunakan untuk menyimpan password atau token autentikasi.

### 7.2 Lessons / Materi Belajar

Fitur materi terdiri dari `LessonsPage` dan `LessonDetailPage`. `LessonsPage` menampilkan daftar materi yang diambil dari REST API, sedangkan `LessonDetailPage` menampilkan isi materi berbasis teks.

Materi yang diterima dari API dinormalisasi menjadi materi pembelajaran coding dasar. Hasil request yang berhasil disimpan sebagai cache lokal. Apabila terjadi timeout, tidak ada koneksi, atau error API, aplikasi mencoba menampilkan cache tersebut agar materi tetap dapat diakses.

Pengguna dapat menandai materi sebagai selesai. Status tersebut menjadi bagian dari perhitungan progress belajar pengguna.

### 7.3 Quiz Interaktif

Quiz berisi pertanyaan pilihan ganda mengenai dasar pemrograman. Pengguna memilih salah satu jawaban, kemudian aplikasi memberikan feedback benar atau salah beserta penjelasan singkat.

Controller mengatur soal aktif, jawaban yang dipilih, jumlah jawaban benar, proses perpindahan soal, dan perhitungan skor akhir. Setelah quiz selesai, `QuizResultPage` menampilkan skor dan status lulus atau belum lulus. Hasil quiz disimpan secara lokal dan dikirim ke API simulasi menggunakan metode POST.

### 7.4 Progress Belajar

`ProgressPage` digunakan untuk memantau perkembangan belajar pengguna. Informasi yang ditampilkan meliputi:

- Jumlah materi yang telah selesai.
- Persentase progress materi.
- Skor quiz terakhir.
- Skor quiz terbaik.
- Jumlah percobaan quiz.
- Riwayat hasil quiz.

Progress disimpan berdasarkan ID pengguna sehingga data antar pengguna dapat dipisahkan. Pengguna juga dapat melakukan reset progress. Reset menghapus progress dan riwayat quiz pengguna dari local storage, lalu mencoba mengirim request DELETE ke API simulasi.

### 7.5 Local Push Notification

Fitur native device yang digunakan adalah Local Push Notification. Pada halaman pengaturan, pengguna dapat:

- Memberikan izin notifikasi pada perangkat Android yang memerlukannya.
- Mengaktifkan atau menonaktifkan reminder belajar.
- Menjadwalkan reminder harian.
- Mengirim test notification.

Implementasi menggunakan package `flutter_local_notifications`. Permission `POST_NOTIFICATIONS` juga telah ditambahkan pada Android Manifest untuk Android 13 atau versi yang lebih baru.

### 7.6 Local Storage

Aplikasi menggunakan Hive sebagai penyimpanan lokal. Data yang disimpan meliputi:

- Cache lessons untuk fallback saat API gagal.
- Daftar ID materi yang telah selesai sebagai bagian dari progress pengguna.
- Progress belajar berdasarkan ID pengguna.
- Riwayat dan skor quiz.
- Preferensi reminder aktif atau nonaktif.

Local storage tetap dipertahankan walaupun proses sinkronisasi POST atau PUT ke API simulasi gagal. Saat reset, data lokal tetap dihapus walaupun request DELETE gagal.

### 7.7 Error, Loading, dan Offline Handling

Aplikasi menyediakan penanganan kondisi berikut:

- **Loading state:** Ditampilkan ketika aplikasi sedang memuat materi, progress, autentikasi, atau menjalankan proses tertentu.
- **Error state:** Menampilkan pesan error dan tombol untuk mencoba kembali pada halaman yang relevan.
- **Empty state:** Ditampilkan ketika belum ada data materi, progress, atau riwayat quiz.
- **Offline/cache state:** Cache materi ditampilkan saat request GET gagal dan cache tersedia.
- **Local-first persistence:** Hasil quiz dan progress tetap disimpan lokal ketika POST atau PUT gagal.
- **Safe reset:** Reset data lokal tetap dilakukan ketika DELETE API gagal.

## 8. State Management

Lok4Code Mobile Lite menggunakan Riverpod dengan pola `StateNotifierProvider`. Controller bertindak sebagai ViewModel yang menerima aksi dari halaman, menjalankan logika melalui repository, dan menerbitkan state baru kepada UI.

Controller yang digunakan adalah:

- `AuthController` untuk session, register, login, dan logout.
- `LessonsController` untuk memuat dan memperbarui data materi.
- `QuizController` untuk alur soal, validasi jawaban, feedback, dan hasil quiz.
- `ProgressController` untuk progress, riwayat quiz, penandaan materi selesai, dan reset.
- `NotificationController` untuk permission, reminder, dan test notification.

Penggunaan Riverpod memberikan manfaat sebagai berikut:

- State aplikasi lebih terstruktur dan dapat diamati oleh widget yang membutuhkan.
- UI tidak menangani logika bisnis secara langsung.
- Ketergantungan repository dan service dapat disediakan melalui provider.
- Pemisahan antara logic dan tampilan menjadi lebih jelas.
- Controller dan repository lebih mudah diuji menggunakan implementasi pengganti atau *fake*.

## 9. API yang Digunakan

Aplikasi menggunakan REST API melalui package Dio. Untuk kebutuhan prototype EAS, endpoint berasal dari JSONPlaceholder dengan base URL `https://jsonplaceholder.typicode.com`.

JSONPlaceholder bersifat API simulasi. Request POST, PUT, dan DELETE digunakan untuk mendemonstrasikan integrasi metode HTTP dan tidak dianggap sebagai penyimpanan backend permanen. Data penting seperti progress dan riwayat quiz tetap disimpan melalui Hive. Struktur `ApiClient` dan repository memungkinkan API simulasi diganti dengan backend asli tanpa mengubah seluruh UI.

| Method | Fungsi | Keterangan |
|---|---|---|
| GET | Mengambil data materi | Digunakan untuk memuat data pada `LessonsPage` |
| POST | Mengirim hasil quiz | Dijalankan setelah quiz selesai sebelum hasil disimpan dalam alur aplikasi |
| PUT | Memperbarui progress belajar | Dijalankan saat materi ditandai selesai |
| DELETE | Reset progress | Dijalankan saat pengguna menghapus progress |

`ApiClient` juga mengatur timeout dan memetakan error koneksi, timeout, respons server, serta data tidak ditemukan menjadi pesan aplikasi.

## 10. Penyimpanan Data Lokal

Hive digunakan sebagai local storage dalam satu box bernama `lok4code_box`. Detail data yang dikelola adalah sebagai berikut:

| Data | Fungsi |
|---|---|
| Session user | Session/current user dikelola dan dipersistensikan oleh Firebase Auth SDK, bukan disimpan manual di Hive |
| Cached lessons | Menyimpan materi agar dapat ditampilkan ketika API gagal |
| Completed lessons | Menyimpan daftar ID materi yang telah diselesaikan sebagai bagian dari progress per pengguna |
| Quiz history | Menyimpan riwayat skor dan hasil quiz |
| Progress user | Menyimpan persentase progress, materi selesai, dan ringkasan skor berdasarkan ID pengguna |
| Reminder preference | Menyimpan status reminder aktif atau nonaktif |

Key utama Hive yang digunakan adalah `cached_lessons_v2`, `progress_{userId}`, `quiz_scores`, dan `reminder_enabled`.

## 11. Fitur Native Device

Fitur native device yang digunakan pada Lok4Code Mobile Lite adalah Local Push Notification. Fitur ini diimplementasikan menggunakan package `flutter_local_notifications`.

Pengguna dapat mengaktifkan reminder belajar melalui halaman pengaturan. Aplikasi akan meminta permission notifikasi sesuai versi Android, menyimpan preferensi reminder ke Hive, dan menjadwalkan reminder lokal. Tombol test notification disediakan untuk memeriksa apakah notifikasi dapat ditampilkan pada perangkat.

Fitur ini bekerja secara lokal pada perangkat dan tidak memerlukan layanan push notification dari server.

## 12. Validasi Input

Validasi input yang diterapkan adalah sebagai berikut:

- Nama wajib diisi saat register dan minimal terdiri dari dua karakter.
- Email wajib diisi dan harus mengikuti format email yang valid.
- Password wajib diisi dan minimal terdiri dari enam karakter.
- Confirm password wajib diisi dan harus sama dengan password.
- Proses autentikasi menampilkan pesan apabila Firebase mengembalikan error.
- Quiz mewajibkan pengguna memilih jawaban sebelum melanjutkan alur soal.

## 13. Screenshot Antarmuka Aplikasi

### Gambar 1. Halaman Login

[MASUKKAN_SCREENSHOT_LOGIN_DI_SINI]

**Keterangan:** Halaman login digunakan pengguna untuk masuk ke aplikasi menggunakan email dan password.

### Gambar 2. Halaman Register

[MASUKKAN_SCREENSHOT_REGISTER_DI_SINI]

**Keterangan:** Halaman register digunakan untuk membuat akun baru menggunakan Firebase Authentication.

### Gambar 3. Halaman Daftar Materi

[MASUKKAN_SCREENSHOT_LESSONS_PAGE_DI_SINI]

**Keterangan:** Halaman ini menampilkan daftar materi belajar yang diambil dari Web API atau cache lokal ketika API gagal.

### Gambar 4. Halaman Detail Materi

[MASUKKAN_SCREENSHOT_LESSON_DETAIL_DI_SINI]

**Keterangan:** Halaman ini menampilkan isi materi dan tombol untuk menandai materi sebagai selesai.

### Gambar 5. Kondisi Materi Sudah Selesai

[MASUKKAN_SCREENSHOT_MATERI_SELESAI_DI_SINI]

**Keterangan:** Kondisi ini menunjukkan materi yang telah ditandai selesai dan perubahan state progress aplikasi.

### Gambar 6. Halaman Quiz - Jawaban Benar

[MASUKKAN_SCREENSHOT_QUIZ_JAWABAN_BENAR_DI_SINI]

**Keterangan:** Kondisi ini menunjukkan feedback ketika pengguna memilih jawaban yang benar.

### Gambar 7. Halaman Quiz - Jawaban Salah

[MASUKKAN_SCREENSHOT_QUIZ_JAWABAN_SALAH_DI_SINI]

**Keterangan:** Kondisi ini menunjukkan feedback ketika pengguna memilih jawaban yang kurang tepat.

### Gambar 8. Halaman Hasil Quiz - Lulus

[MASUKKAN_SCREENSHOT_HASIL_QUIZ_LULUS_DI_SINI]

**Keterangan:** Kondisi ini menunjukkan hasil quiz ketika skor pengguna mencapai batas kelulusan.

### Gambar 9. Halaman Hasil Quiz - Belum Lulus

[MASUKKAN_SCREENSHOT_HASIL_QUIZ_BELUM_LULUS_DI_SINI]

**Keterangan:** Kondisi ini menunjukkan hasil quiz ketika skor pengguna belum mencapai batas kelulusan.

### Gambar 10. Halaman Progress

[MASUKKAN_SCREENSHOT_PROGRESS_PAGE_DI_SINI]

**Keterangan:** Halaman ini menampilkan progress belajar, skor terakhir, skor terbaik, jumlah percobaan, dan riwayat quiz.

### Gambar 11. Halaman Settings Notification

[MASUKKAN_SCREENSHOT_SETTINGS_NOTIFICATION_DI_SINI]

**Keterangan:** Halaman ini digunakan untuk mengaktifkan reminder belajar dan mengirim test notification.

**Catatan:** Instruksi EAS mewajibkan minimal dua kondisi aplikasi yang berbeda. Untuk dokumentasi yang lebih lengkap, seluruh placeholder di atas sebaiknya diisi menggunakan screenshot asli dari aplikasi pada perangkat.

## 14. Link Repository

**Repository GitHub:**  
[ISI_LINK_REPOSITORY_GITHUB]

## 15. Link APK

**File APK:**  
[ISI_LINK_APK_GOOGLE_DRIVE_ATAU_GITHUB_RELEASE]

## 16. Link Video Demonstrasi

**Video Demo:**  
[ISI_LINK_VIDEO_DEMO]

Video demonstrasi harus berdurasi maksimal lima menit dan menunjukkan identitas mahasiswa, register/login, materi dan integrasi API, detail materi, quiz, progress, notification, logout, serta penutup.

## 17. Pengujian Aplikasi

Pengujian otomatis telah dijalankan menggunakan `flutter test` dengan hasil delapan test lulus. `flutter analyze` juga menghasilkan nol issue dan build APK release berhasil. Pengujian registrasi pada backend Firebase telah berhasil menggunakan akun uji sementara yang kemudian dihapus. Skenario yang memerlukan interaksi fisik perangkat tetap harus diverifikasi melalui final smoke test sebelum laporan diekspor ke PDF.

| No | Skenario Pengujian | Hasil yang Diharapkan | Status Saat Draft |
|---:|---|---|---|
| 1 | Register akun baru | Akun berhasil dibuat dan pengguna masuk ke aplikasi | Backend Firebase berhasil; verifikasi UI final |
| 2 | Login | Pengguna berhasil masuk menggunakan akun terdaftar | Perlu smoke test manual final |
| 3 | Logout | Session berakhir dan aplikasi kembali ke halaman login | Perlu smoke test manual final |
| 4 | Ambil data materi | Data materi tampil dari API atau cache | Lulus pengujian repository/cache |
| 5 | Buka detail materi | Detail materi tampil dengan benar | Terimplementasi; verifikasi visual final |
| 6 | Tandai materi selesai | Progress materi bertambah dan tersimpan | Lulus pengujian alur progress |
| 7 | Kerjakan quiz | Pengguna dapat memilih jawaban dan memperoleh feedback | Terimplementasi; verifikasi visual final |
| 8 | Hitung skor quiz | Skor tampil pada halaman hasil dan tersimpan | Lulus pengujian alur quiz |
| 9 | Lihat progress | Progress dan riwayat quiz tampil | Lulus pengujian data; verifikasi visual final |
| 10 | Reset progress | Progress dan riwayat pengguna terhapus/reset | Terimplementasi; perlu smoke test manual final |
| 11 | Aktifkan notification | Reminder dapat diaktifkan dan preferensi tersimpan | Terimplementasi; perlu uji perangkat |
| 12 | Test notification | Notifikasi muncul pada perangkat | Perlu uji perangkat dan bukti screenshot |

Setelah final smoke test dilakukan, status yang masih bertuliskan “perlu” dapat diubah menjadi **Berhasil** berdasarkan hasil aktual.

## 18. Kesesuaian dengan Requirement EAS

| Requirement EAS | Implementasi di Aplikasi | Status |
|---|---|---|
| UI/UX responsif | Material 3, theme konsisten, layout scrollable, reusable widget, loading/error/empty state | Terpenuhi |
| Autentikasi | Firebase Authentication Email/Password untuk register, login, logout, dan session check | Terpenuhi |
| State Management | Riverpod controller untuk Auth, Lessons, Quiz, Progress, dan Notification | Terpenuhi |
| Networking/API | REST API melalui Dio dengan GET, POST, PUT, DELETE dan error handling | Terpenuhi |
| Local Storage | Hive untuk cache, progress, quiz history, dan reminder preference | Terpenuhi |
| Native Device Feature | Local Push Notification dan permission Android | Terpenuhi |
| Clean Architecture/MVVM | Pemisahan folder `app`, `core`, `features`, dan `shared` serta layer UI/controller/repository/data/domain | Terpenuhi |
| APK | APK release berhasil dibangun dan tersedia di folder submission | Terpenuhi; link publik perlu diisi |
| Video Demo | Skenario video maksimal lima menit telah disiapkan | Belum dilampirkan; isi link setelah direkam |
| Repository | Source project telah disiapkan dalam repository Git | Siap; isi link final pada placeholder |

## 19. Kesimpulan

Lok4Code Mobile Lite telah berhasil dikembangkan sebagai aplikasi mobile Edu-Tech untuk membantu pemula mempelajari dasar-dasar coding. Aplikasi menyediakan autentikasi pengguna, materi belajar berbasis teks, quiz interaktif dengan feedback, perhitungan skor, progress belajar, integrasi REST API, penyimpanan lokal, serta Local Push Notification.

Dari sisi teknis, aplikasi telah menerapkan Firebase Authentication, Riverpod, Dio, Hive, penanganan loading/error/offline, dan struktur Clean Architecture/MVVM style. Metode HTTP GET, POST, PUT, dan DELETE telah diimplementasikan menggunakan JSONPlaceholder sebagai API simulasi. APK release juga telah berhasil dibangun dan siap diuji pada perangkat Android.

Berdasarkan implementasi tersebut, Lok4Code Mobile Lite telah memenuhi komponen teknis utama EAS Pengembangan Aplikasi Bergerak. Sebelum pengumpulan akhir, screenshot asli, link repository, link APK publik, link video demonstrasi, dan hasil final smoke test perangkat perlu dilengkapi pada laporan.

## 20. Lampiran

- **Link Repository:** [ISI_LINK_REPOSITORY_GITHUB]
- **Link APK:** [ISI_LINK_APK_GOOGLE_DRIVE_ATAU_GITHUB_RELEASE]
- **Link Video Demo:** [ISI_LINK_VIDEO_DEMO]
- **Nama file APK:** `Lok4Code-Mobile-Lite-Henokh-1462300075.apk`
- **Dokumentasi pengujian:** [MASUKKAN_DOKUMENTASI_PENGUJIAN_JIKA_DIPERLUKAN]

---

### Checklist Manual Sebelum Ekspor PDF

- [ ] Masukkan screenshot asli pada seluruh placeholder yang dipilih.
- [ ] Pastikan minimal dua kondisi aplikasi berbeda telah ditampilkan.
- [ ] Isi link repository GitHub final.
- [ ] Isi link APK yang dapat diakses publik.
- [ ] Isi link video demo maksimal lima menit.
- [ ] Jalankan dan catat final smoke test pada perangkat.
- [ ] Perbarui status pengujian manual sesuai hasil aktual.
- [ ] Periksa kembali tata letak setelah dipindahkan ke Word/Google Docs.
- [ ] Export dokumen menjadi PDF.

