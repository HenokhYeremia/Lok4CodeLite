# 13 - Submission Checklist

> Checklist final pengumpulan EAS **Lok4Code Mobile Lite**.

---

## A. Checklist Final Pengumpulan

| No | Item | Status | Catatan |
|----|------|--------|---------|
| 1 | Repository GitHub public | MANUAL VERIFY | Source dan APK release sudah dipush; pastikan visibility repository **Public** sebelum submit |
| 2 | README.md lengkap | DONE | Identitas, fitur, arsitektur, cara install |
| 3 | Dokumentasi project lengkap | DONE | Dokumen requirement, checklist, template, dan draft laporan final tersedia |
| 4 | Flutter analyze 0 issues | DONE | ✅ |
| 5 | APK release berhasil dibuild | DONE | 51.0MB, release/Lok4Code-Mobile-Lite-Henokh-1462300075.apk |
| 6 | APK diupload (Google Drive / Releases) | MANUAL ACTION | Upload dan dapatkan link |
| 7 | Video demo maksimal 5 menit | MANUAL ACTION | Rekam sesuai script docs/11 |
| 8 | Video diupload (YouTube / Google Drive) | MANUAL ACTION | Upload dan dapatkan link |
| 9 | Screenshot aplikasi (10-15 gambar) | MANUAL ACTION | Capture sesuai docs/12 |
| 10 | Draft laporan EAS final | READY | `docs/LAPORAN_EAS_FINAL.md` siap dipindahkan ke Word/Google Docs |
| 11 | Link repository diisi di laporan | MANUAL ACTION | Ganti `[ISI_LINK_REPOSITORY_GITHUB]` |
| 12 | Link APK diisi di laporan | MANUAL ACTION | Ganti `[ISI_LINK_APK_GOOGLE_DRIVE_ATAU_GITHUB_RELEASE]` |
| 13 | Link video demo diisi di laporan | MANUAL ACTION | Ganti `[ISI_LINK_VIDEO_DEMO]` |
| 14 | Aplikasi sudah dites penuh | MANUAL ACTION | 10 automated tests PASS, backend Firebase terverifikasi, APK terpasang; selesaikan smoke test UI dan notifikasi di device |
| 15 | Submit seluruh link/file di Elitag | MANUAL ACTION | Lakukan setelah repo, APK, video, dan PDF siap |
| 16 | Firebase Email/Password aktif | DONE | Provider aktif pada project `lok4codelite`; registrasi backend berhasil diuji |
| 17 | Laporan PDF selesai | MANUAL ACTION | Isi screenshot/link, finalisasi layout, lalu export draft Markdown ke PDF |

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

Draft utama: `docs/LAPORAN_EAS_FINAL.md`

| No | Bagian Laporan | Status |
|----|---------------|--------|
| 1 | Cover dan identitas | READY |
| 2 | Latar belakang, tujuan, deskripsi, dan alur logika | READY |
| 3 | Arsitektur, struktur folder, fitur, dan state management | READY |
| 4 | API, local storage, native device, dan validasi | READY |
| 5 | Screenshot antarmuka | MANUAL ACTION — isi screenshot asli |
| 6 | Link repository, APK, dan video | MANUAL ACTION — isi link final |
| 7 | Pengujian dan kesesuaian requirement | DRAFT READY — perbarui hasil smoke test manual |
| 8 | Kesimpulan dan lampiran | READY |
| 9 | Export Word/Google Docs ke PDF | MANUAL ACTION |

---

## E. Catatan Penting

- **Link placeholder yang perlu diganti:**
  - `[ISI_LINK_REPOSITORY_GITHUB]` → ganti dengan URL GitHub repository public
  - `[ISI_LINK_APK_GOOGLE_DRIVE_ATAU_GITHUB_RELEASE]` → ganti dengan URL APK public
  - `[ISI_LINK_VIDEO_DEMO]` → ganti dengan URL YouTube / Google Drive
  - Seluruh placeholder `[MASUKKAN_SCREENSHOT_..._DI_SINI]` → ganti dengan screenshot aplikasi asli

- **Pastikan sebelum submit:**
  - `flutter analyze` tidak ada error.
  - APK bisa diinstall dan semua fitur jalan.
  - Ganti seluruh placeholder link di README dan laporan dengan link final.
  - Laporan sudah final dengan screenshot dan link.
  - Submit melalui Elitag sebelum tenggat.
