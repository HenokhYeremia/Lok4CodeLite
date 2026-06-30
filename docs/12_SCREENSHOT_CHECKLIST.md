# 12 - Screenshot Checklist

> Daftar screenshot yang perlu di-capture untuk laporan EAS **Lok4Code Mobile Lite**.

---

## A. Screenshot Wajib untuk Laporan PDF

| No | Halaman | Kondisi | Status |
|----|---------|---------|--------|
| 1 | LoginPage | Field email terisi, password terisi | BELUM |
| 2 | RegisterPage | Form lengkap, error validasi tampak | BELUM |
| 3 | LessonsPage | Daftar materi dari API berhasil dimuat, greeting tampak | BELUM |
| 4 | LessonDetailPage | Konten materi, tags, badge status | BELUM |
| 5 | QuizPage | Soal tampil, feedback jawaban benar (hijau) | BELUM |
| 6 | QuizPage | Soal tampil, feedback jawaban salah (merah) | BELUM |
| 7 | QuizResultPage | Skor lulus (>=70) dengan status LULUS | BELUM |
| 8 | QuizResultPage | Skor belum lulus (<70) dengan status BELUM LULUS | BELUM |
| 9 | ProgressPage | Ring persentase, stat grid, riwayat quiz terisi | BELUM |
| 10 | SettingsPage | Reminder ON, info akun tampak | BELUM |

---

## B. Screenshot Tambahan (Opsional)

| No | Halaman | Kondisi | Status |
|----|---------|---------|--------|
| 11 | LessonsPage | Data dari cache (banner orange "Menampilkan data tersimpan") | BELUM |
| 12 | SplashPage | Logo + nama aplikasi saat splash | BELUM |
| 13 | LessonDetailPage | Badge "Selesai" setelah tandai selesai | BELUM |
| 14 | ProgressPage | State kosong (belum ada progress) | BELUM |
| 15 | QuizResultPage | Detail statistik (jumlah soal, benar, salah, status) | BELUM |

---

## C. Cara Capture

1. Gunakan emulator atau device fisik.
2. Pastikan data sudah diisi (register, login, selesaikan 1 materi, kerjakan quiz).
3. Untuk screenshot error/offline: matikan internet lalu buka LessonsPage.
4. Gunakan `flutter screenshot` atau tombol screenshot device.
5. Simpan file dengan nama: `screenshot_[no].png` (contoh: `screenshot_01.png`).
6. Upload ke folder `docs/screenshots/` atau tempel langsung di laporan.

---

## D. Template Markdown untuk Laporan

```markdown
## 11. Screenshot Aplikasi

| Screenshot | Keterangan |
|------------|------------|
| ![Login](screenshots/screenshot_01.png) | Halaman Login dengan field terisi |
| ![Register](screenshots/screenshot_02.png) | Halaman Register |
| ![Lessons](screenshots/screenshot_03.png) | Daftar Materi dari API |
| ![Detail](screenshots/screenshot_04.png) | Detail Materi |
| ![Quiz Benar](screenshots/screenshot_05.png) | Feedback jawaban benar |
| ![Quiz Salah](screenshots/screenshot_06.png) | Feedback jawaban salah |
| ![Hasil Lulus](screenshots/screenshot_07.png) | Hasil Quiz Lulus |
| ![Hasil Gagal](screenshots/screenshot_08.png) | Hasil Quiz Belum Lulus |
| ![Progress](screenshots/screenshot_09.png) | Progress Belajar |
| ![Settings](screenshots/screenshot_10.png) | Pengaturan Notifikasi |
```
