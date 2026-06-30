# 11 - Video Demo Script

> Script demo aplikasi **Lok4Code Mobile Lite** — durasi maksimal 5 menit.

---

## Opening (20 detik)

**Visual:** Splash screen muncul (logo + nama aplikasi)

**Narasi:**
> "Halo, perkenalkan saya Henokh Yeremia, NBI 1462300075, kelas D. Saya akan mendemonstrasikan aplikasi **Lok4Code Mobile Lite** — sebuah aplikasi pembelajaran coding dasar untuk pemula berbasis Android."

---

## Demo 1 — Register dan Login (40 detik)

**Visual:**
1. Dari splash, langsung ke login karena belum ada session.
2. Tap "Belum punya akun? Daftar di sini".
3. Isi form register (nama: Demo User, email: demo@test.com, password: 123456, confirm).
4. Tap "Daftar" -> loading -> redirect ke LessonsPage.

**Narasi:**
> "Saat pertama kali membuka aplikasi, kita akan diarahkan ke halaman login. Karena belum punya akun, kita register dulu. Isi nama, email, password minimal 6 karakter, lalu konfirmasi password. Setelah berhasil register, kita langsung masuk ke halaman utama."

---

## Demo 2 — Lessons & API (60 detik)

**Visual:**
1. LessonsPage tampil dengan greeting "Halo, Demo User!".
2. Info card dan banner quiz.
3. Scroll daftar materi (data dari API JSONPlaceholder).
4. Tap salah satu materi -> LessonDetailPage (judul, level, waktu, tags, konten).
5. Tap "Tandai Selesai" -> badge "Selesai" muncul + snackbar hijau.
6. Kembali ke daftar materi.

**Narasi:**
> "Di halaman utama, kita bisa melihat daftar materi yang diambil dari REST API JSONPlaceholder. Setiap materi sudah dilengkapi dengan level, estimasi waktu, dan tags. Kalau kita tap salah satu materi, kita bisa melihat detailnya — ada konten lengkap dan tombol 'Tandai Selesai'. Setelah selesai membaca, kita tandai selesai dan progress otomatis tercatat."

**Opsional:** Matikan internet sejenak, refresh, tunjukkan cache banner.

> "Kalau internet mati, aplikasi tetap bisa menampilkan data dari cache lokal. Ini berguna untuk belajar di daerah dengan koneksi terbatas."

---

## Demo 3 — Quiz (60 detik)

**Visual:**
1. Tap banner "Mulai Quiz" di LessonsPage.
2. QuizPage muncul dengan soal pertama (dari 8 soal total).
3. Progress bar menunjukkan posisi soal.
4. Pilih jawaban -> feedback hijau (benar) / merah (salah) + penjelasan.
5. Tap "Lanjut" untuk soal berikutnya.
6. Setelah soal terakhir, otomatis navigate ke QuizResultPage.
7. Tampilkan skor, status LULUS/BELUM LULUS, statistik.

**Narasi:**
> "Sekarang kita coba fitur quiz. Ada 8 soal pilihan ganda tentang dasar pemrograman. Setiap soal ditampilkan satu per satu. Setelah memilih jawaban, kita langsung dapat feedback — hijau kalau benar, merah kalau salah, lengkap dengan penjelasan. Di akhir, kita bisa melihat skor total dan status lulus atau belum lulus."

---

## Demo 4 — Progress (45 detik)

**Visual:**
1. Tap ikon Progress di AppBar (ikon bar_chart).
2. ProgressPage tampil: ring persentase, status card, stat grid (materi selesai, total, skor).
3. Scroll ke bawah -> riwayat quiz muncul.
4. Tap "Lihat Progress" dari QuizResultPage (jika ada).

**Optional reset:**
5. Tap "Reset Progress" -> dialog konfirmasi -> tap "Reset".
6. Progress kembali ke awal.

**Narasi:**
> "Di halaman progress, kita bisa melihat ring persentase belajar, statistik materi yang sudah selesai, skor terakhir dan terbaik, serta riwayat quiz. Kalau ingin memulai dari awal, ada tombol reset progress dengan konfirmasi."

---

## Demo 5 — Notification dan Logout (40 detik)

**Visual:**
1. Tap ikon Settings di AppBar.
2. SettingsPage tampil.
3. Toggle reminder ON -> snackbar sukses.
4. Tap "Kirim Test Notification" -> notifikasi muncul di system tray.
5. Tarik ke bawah untuk melihat notifikasi.
6. Kembali ke SettingsPage, tap "Logout", lalu tunjukkan bahwa aplikasi kembali ke LoginPage.

**Narasi:**
> "Fitur terakhir adalah notifikasi. Di halaman pengaturan, kita bisa mengaktifkan reminder belajar harian. Untuk memastikan notifikasi berfungsi, kita bisa kirim test notification — dan notifikasi akan muncul di sini. Terakhir, tombol logout mengakhiri session Firebase dan mengembalikan pengguna ke halaman login."

---

## Closing (20 detik)

**Visual:** Kembali ke LessonsPage atau splash screen.

**Narasi:**
> "Dengan demikian, aplikasi Lok4Code Mobile Lite telah memenuhi seluruh requirement EAS — meliputi autentikasi, REST API, local storage, state management Riverpod, local notification, dan arsitektur Clean Architecture. Seluruh fitur berjalan dengan flutter analyze 0 issues. Link repository dan APK bisa ditemukan di laporan. Terima kasih."

---

## Total Durasi: ~4 menit 45 detik (masih dalam batas 5 menit)
