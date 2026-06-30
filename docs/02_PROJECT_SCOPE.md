# 02 - Project Scope

> Dokumen ini menjelaskan batasan dan ruang lingkup aplikasi **Lok4Code Mobile Lite**.

---

## A. Nama Aplikasi

**Lok4Code Mobile Lite** — Aplikasi mobile edukasi coding untuk pemula.

---

## B. Masalah yang Diselesaikan

1. **Pemula kesulitan memulai belajar coding** karena materi tersebar dan tidak terstruktur.
2. **Kurangnya media belajar interaktif** yang menggabungkan materi dan kuis dalam satu aplikasi mobile.
3. **Tidak ada pengingat belajar** sehingga pengguna mudah lupa atau tidak konsisten.
4. **Butuh progress tracker** untuk melihat sejauh mana pemahaman materi.

---

## C. Target User

- Mahasiswa tingkat awal yang baru belajar pemrograman.
- Pelajar SMA/SMK yang ingin eksplorasi coding.
- Karyawan atau individu yang ingin belajar coding secara otodidak.

---

## D. Fitur Utama (Dalam Scope)

| Fitur | Deskripsi |
|-------|-----------|
| Autentikasi | Register, login, logout, dan session persisten dengan Firebase Authentication |
| Daftar Materi | List mini course pemrograman dasar |
| Detail Materi | Konten materi dengan tombol "Tandai Selesai" |
| Quiz Interaktif | Soal pilihan ganda dengan feedback benar/salah |
| Skor & Hasil Quiz | Skor akhir, kondisi lulus/gagal, riwayat skor lokal |
| Progress Belajar | Total materi selesai, skor terakhir, riwayat |
| Notifikasi Reminder | Local push notification pengingat belajar |
| Cache & Offline | Data tetap bisa diakses walau offline (cache Hive) |
| REST API Integration | GET materi, POST hasil quiz, PUT progress, DELETE reset |

---

## E. Fitur yang Sengaja TIDAK Dibuat (Out of Scope)

| Fitur | Alasan |
|-------|--------|
| Payment / Subscription | Bukan tema edukasi murni, perlu backend sungguhan |
| Live Coding / Compiler | Kompleksitas tinggi, di luar EAS |
| Chat / Forum Diskusi | Fitur sosial, perlu realtime backend |
| Video Streaming | Butuh server media, bandwidth besar |
| Multi-language / I18n | Menambah kompleksitas tanpa nilai tambah EAS |
| Admin Dashboard | Perlu role-based access dan backend |
| Dark Mode Toggle | Opsional, bisa ditambah jika waktu cukup |
| Backend data aplikasi custom | Firebase hanya dipakai untuk Authentication; materi/progress tetap memakai REST API simulasi dan Hive |
| Social Login (Google, Apple) | Menambah dependency tanpa kebutuhan EAS langsung |

---

## F. Batasan Teknis

- Platform: **Android** (prioritas) — iOS tidak diuji.
- API: **Public mock API** (JSONPlaceholder / dummy) untuk simulasi.
- Authentication: **Firebase Authentication** — Email/Password.
- Storage: **Hive** — cache lessons, progress, quiz history, dan reminder.
- State Management: **Riverpod** — resmi, terstruktur.
- Tidak ada backend data custom — JSONPlaceholder tetap dipakai untuk simulasi API GET/POST/PUT/DELETE.

---

## G. Kriteria Keberhasilan

| Kriteria | Ukuran |
|----------|--------|
| Semua fitur wajib jalan | Checklist 100% |
| APK siap install | flutter build apk --release berhasil |
| Aplikasi tidak crash | Diuji manual semua halaman |
| Kode rapi | flutter analyze tanpa error critical |
| Dokumentasi lengkap | Folder docs/ + README.md |
