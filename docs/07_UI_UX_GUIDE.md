# 07 - UI/UX Guide

> Panduan desain UI/UX aplikasi **Lok4Code Mobile Lite**.

---

## A. Design Philosophy

- **Clean & Modern** — Tidak ramai, fokus pada konten.
- **Edukatif** — Warna calming, typography jelas.
- **Mobile-First** — Dioptimalkan untuk layar ponsel.
- **Material 3** — Menggunakan komponen dan token desain Material 3.

---

## B. Color Palette

| Token | Warna | Hex | Penggunaan |
|-------|-------|-----|------------|
| Primary | Dark Blue / Indigo | `#1A237E` | AppBar, button utama, header |
| Primary Container | Light Indigo | `#E8EAF6` | Card, container latar |
| Secondary | Cyan | `#00BCD4` | Accent, link, icon |
| Tertiary | Amber | `#FFB300` | Badge score, highlight |
| Background | White | `#FFFFFF` | Latar utama |
| Surface | Grey 50 | `#FAFAFA` | Card, elevation |
| Error | Red | `#D32F2F` | Error text, validation |
| On Primary | White | `#FFFFFF` | Teks di Primary |
| On Surface | Dark Grey | `#212121` | Teks utama |

---

## C. Typography

| Style | Font Size | Weight | Penggunaan |
|-------|-----------|--------|------------|
| Headline Large | 28sp | Bold | Judul halaman |
| Headline Medium | 22sp | Bold | Judul section |
| Title Large | 18sp | SemiBold | Judul card |
| Title Medium | 16sp | Medium | Sub judul |
| Body Large | 16sp | Regular | Teks konten |
| Body Medium | 14sp | Regular | Teks deskripsi |
| Label Large | 14sp | Medium | Button text |
| Label Small | 12sp | Medium | Caption, timestamp |

**Font default:** System font (Roboto di Android).

---

## D. Spacing System

Material 3 spacing scale:

| Token | Size | Penggunaan |
|-------|------|------------|
| xs | 4px | Gap kecil antar elemen |
| sm | 8px | Padding card internal |
| md | 16px | Padding halaman |
| lg | 24px | Section spacing |
| xl | 32px | Jarak antar section besar |

---

## E. Component Design Rules

### Card
- Border radius: 12px
- Elevation: 1 (subtle shadow)
- Padding: 16px
- Background: Surface / Primary Container
- Gunakan `Card` Material 3.

### Button
- Filled Button untuk primary action (login, register, submit).
- Outlined Button untuk secondary action (cancel, back).
- Text Button untuk link (register, login).
- Border radius: 8px.

### Text Field
- Outlined style (Material 3).
- Label di atas.
- Error message di bawah field.
- Prefix icon optional.

### Loading State
- Gunakan `CircularProgressIndicator` untuk button.
- Gunakan `Center(child: CircularProgressIndicator())` untuk halaman penuh.
- Alternatif: shimmer placeholder sederhana.

### Error State
- Icon error (Icons.error_outline).
- Pesan error readable.
- Tombol "Coba Lagi" / retry.

### Empty State
- Icon (Icons.inbox_outlined).
- Pesan "Belum ada data".
- Call-to-action ringan.

---

## F. Screen Layout Guide

### Login / Register
- Centered card di tengah layar.
- Logo/nama app di atas.
- Form dengan spacing 16px antar field.
- Tombol penuh lebar.
- Link di bawah.

### Lessons Page (Home)
- Greeting di atas.
- Search/filter (opsional).
- ListView dengan LessonCard.
- Pull to refresh.
- FAB untuk quiz (opsional).

### Lesson Detail
- Judul besar.
- Badge estimasi waktu.
- Body text paragraf.
- Button "Tandai Selesai" di bawah.
- Back button di AppBar.

### Quiz Page
- Progress indicator soal ke-berapa.
- Pertanyaan di card.
- Opsi jawaban sebagai ListTile.
- Tombol "Selanjutnya" di bawah.
- Efek highlight jawaban benar/salah.

### Quiz Result
- Score besar di tengah.
- Emoji/icon lulus/gagal.
- Detail jawaban.
- Tombol "Coba Lagi" dan "Kembali".

### Progress Page
- Ring progress atau card statistik.
- Riwayat quiz (list).
- Tombol reset progress.

---

## G. Responsive Rules

- Gunakan `MediaQuery` hanya jika perlu.
- Prioritas: handphone portrait.
- Padding konsisten 16px kiri-kanan.
- Jangan overflow horizontal.
- Gunakan `Flexible`, `Expanded`, `LayoutBuilder` untuk adaptasi.
- ListView jangan di-wrap di Column tanpa batasan height.

---

## H. Icons Preference

| Fitur | Icon |
|-------|------|
| Materi | Icons.menu_book |
| Quiz | Icons.quiz_outlined |
| Progress | Icons.bar_chart |
| Settings | Icons.settings |
| Notification | Icons.notifications |
| Logout | Icons.logout |
| Check/Completed | Icons.check_circle |
| Lock | Icons.lock_outline |
| Error | Icons.error_outline |
| Empty | Icons.inbox_outlined |
