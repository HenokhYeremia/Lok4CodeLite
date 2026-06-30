# 13 - Submission Checklist

> Checklist final pengumpulan EAS **Lok4Code Mobile Lite**.

---

## A. Checklist Final Pengumpulan

| No | Item | Status | Catatan |
|----|------|--------|---------|
| 1 | Repository GitHub public | MANUAL ACTION | Folder `.git` lokal kosong/belum valid; jalankan git init, commit source, buat repo public, lalu push |
| 2 | README.md lengkap | DONE | Identitas, fitur, arsitektur, cara install |
| 3 | Folder docs/ lengkap (13 file) | DONE | Dari requirements sampai submission checklist |
| 4 | Flutter analyze 0 issues | DONE | ✅ |
| 5 | APK release berhasil dibuild | DONE | 51.0MB, release/Lok4Code-Mobile-Lite-Henokh-1462300075.apk |
| 6 | APK diupload (Google Drive / Releases) | MANUAL ACTION | Upload dan dapatkan link |
| 7 | Video demo maksimal 5 menit | MANUAL ACTION | Rekam sesuai script docs/11 |
| 8 | Video diupload (YouTube / Google Drive) | MANUAL ACTION | Upload dan dapatkan link |
| 9 | Screenshot aplikasi (10-15 gambar) | MANUAL ACTION | Capture sesuai docs/12 |
| 10 | Laporan PDF selesai | MANUAL ACTION | Isi screenshot, konversi dari markdown |
| 11 | Link repository diisi di laporan | MANUAL ACTION | Ganti [ISI_LINK_REPOSITORY] |
| 12 | Link APK diisi di laporan | MANUAL ACTION | Ganti [ISI_LINK_APK] |
| 13 | Link video demo diisi di laporan | MANUAL ACTION | Ganti [ISI_LINK_VIDEO_DEMO] |
| 14 | Aplikasi sudah dites penuh | MANUAL ACTION | 8 automated tests PASS; ulangi smoke test final di device karena ADB terputus |
| 15 | Submit seluruh link/file di Elitag | MANUAL ACTION | Lakukan setelah repo, APK, video, dan PDF siap |
| 16 | Firebase Email/Password aktif | MANUAL VERIFY | Firebase Console → Authentication → Sign-in method → Email/Password |

---

## B. Checklist Build APK

| No | Langkah | Command |
|----|---------|---------|
| 1 | Clean project | `flutter clean` |
| 2 | Get dependencies | `flutter pub get` |
| 3 | Analyze | `flutter analyze` |
| 4 | Build APK debug | `flutter build apk --debug` |
| 5 | Build APK release | `flutter build apk --release` |
| 6 | Install ke device | `flutter install` atau copy APK manual |

---

## C. Checklist Video Demo

| No | Adegan | Durasi | Check |
|----|--------|--------|-------|
| 1 | Opening (nama, NBI, kelas, judul) | 20 detik | ☐ |
| 2 | Register akun baru | 40 detik | ☐ |
| 3 | Login + splash session | 40 detik | ☐ |
| 4 | Lessons & API (daftar materi, pilih, detail, tandai selesai) | 60 detik | ☐ |
| 5 | Quiz (jawab, feedback, hasil) | 60 detik | ☐ |
| 6 | Progress (ring, stat, riwayat) | 45 detik | ☐ |
| 7 | Notification (toggle, test) | 30 detik | ☐ |
| 8 | Logout kembali ke LoginPage | 10 detik | ☐ |
| 9 | Closing (requirement recap) | 20 detik | ☐ |
| | **Total** | **~4 menit 45 detik** | |

---

## D. Checklist Laporan PDF

| No | Bagian Laporan | Status |
|----|---------------|--------|
| 1 | Cover (nama, NBI, kelas, judul) | ✅ Identitas utama sudah diisi; lengkapi nama universitas |
| 2 | Bab 1: Latar Belakang | ✅ Siap |
| 3 | Bab 2: Tujuan Aplikasi | ✅ Siap |
| 4 | Bab 3: Deskripsi Singkat | ✅ Siap |
| 5 | Bab 4: Alur Logika Program | ✅ Siap |
| 6 | Bab 5: Arsitektur Program | ✅ Siap |
| 7 | Bab 6: Fitur Aplikasi | ✅ Siap |
| 8 | Bab 7: State Management | ✅ Siap |
| 9 | Bab 8: API yang Digunakan | ✅ Siap |
| 10 | Bab 9: Local Storage | ✅ Siap |
| 11 | Bab 10: Native Device Feature | ✅ Siap |
| 12 | Bab 11: Screenshot | Perlu diisi screenshot |
| 13 | Bab 12-14: Link (Video, Repo, APK) | Perlu diisi link |
| 14 | Bab 15: Kesimpulan | ✅ Siap |

---

## E. Catatan Penting

- **Link placeholder yang perlu diganti:**
  - `[ISI_LINK_REPOSITORY]` → ganti dengan URL GitHub repo
  - `[ISI_LINK_APK]` → ganti dengan URL Google Drive / Releases
  - `[ISI_LINK_VIDEO_DEMO]` → ganti dengan URL YouTube / Google Drive
  - `[MASUKKAN_SCREENSHOT_DI_SINI]` → ganti dengan gambar screenshot

- **Pastikan sebelum submit:**
  - `flutter analyze` tidak ada error.
  - APK bisa diinstall dan semua fitur jalan.
  - Ganti seluruh placeholder link di README dan laporan dengan link final.
  - Laporan sudah final dengan screenshot dan link.
  - Submit melalui Elitag sebelum tenggat.
