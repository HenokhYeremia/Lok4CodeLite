# 06 - Local Storage Guide

> Dokumentasi penyimpanan lokal menggunakan **Hive**.

---

## A. Alasan Memilih Hive

| Kriteria | Hive | SharedPreferences |
|----------|------|-------------------|
| Kecepatan | ⭐ Sangat cepat (binary) | ⭐ Cepat |
| Tipe data kompleks | ✅ List, Map, Object | ❌ Hanya primitive |
| Ukuran data besar | ✅ Mendukung | ❌ Tidak ideal |
| Schema migration | ✅ Sederhana | ❌ Manual |
| Package size | Ringan | Included in Flutter |

**Keputusan: Hive** — karena kita perlu menyimpan data kompleks seperti list materi, quiz scores, dan progress model. SharedPreferences hanya cocok untuk boolean, string sederhana.

---

## B. Data yang Disimpan

| Data | Tipe | Key Hive | Fungsi |
|------|------|----------|--------|
| Cached Lessons | List<Map> (JSON) | `cached_lessons_v2` | Cache 10 materi Bahasa Indonesia untuk akses offline |
| Completed Lesson IDs | List<int> di dalam ProgressModel | `progress_{userId}` | ID materi yang sudah selesai untuk tiap user |
| Quiz Score History | List<Map> (JSON) | `quiz_scores` | Riwayat skor quiz (QuizResultModel: id, userId, totalQuestions, correctAnswers, score, isPassed, createdAt) |
| Progress Data | Map (JSON) | `progress_{userId}` | Progress belajar per user (ProgressModel: completedLessonIds, totalLessons, score, percentage) |
| Reminder Preference | bool | `reminder_enabled` | Status toggle notifikasi (true/false) |

---

## C. Service Layer

### LocalStorageService

`lib/core/storage/local_storage_service.dart`

```dart
class LocalStorageService {
  static const String boxName = 'lok4code_box';

  // Generic CRUD
  Future<void> put<T>(String key, T value) async { ... }
  T? get<T>(String key) { ... }
  Future<void> delete(String key) async { ... }
  Future<void> clear() async { ... }
}
```

---

## D. Inisialisasi

Di `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(LocalStorageService.boxName);
  runApp(const ProviderScope(child: App()));
}
```

---

## E. Strategy Caching

### Authentication Strategy:

Autentikasi tidak disimpan di Hive. Firebase Authentication mengelola akun dan session:
- Register melalui `createUserWithEmailAndPassword`.
- Login melalui `signInWithEmailAndPassword`.
- Logout melalui `signOut`.
- Splash membaca `FirebaseAuth.instance.currentUser`.
- Nama pengguna disimpan pada Firebase profile melalui `updateDisplayName`.
- Password tidak disimpan di local storage.

### Quiz Storage Strategy:

- `quiz_scores` → menyimpan riwayat hasil quiz dalam format JSON list.
- Setiap selesai quiz: hasil disimpan lokal dulu, lalu dikirim ke API.
- Jika POST API gagal, hasil tetap tersimpan lokal (tidak hilang).

---

### Read Strategy:
1. Coba fetch dari API.
2. Jika sukses → simpan ke Hive → tampilkan.
3. Jika gagal (error/offline) → baca dari Hive.
4. Jika Hive kosong → tampilkan EmptyView.

### Write Strategy:
1. Simpan ke Hive langsung (optimis).
2. Kirim ke API (background).
3. Jika API gagal → data tetap aman di lokal.

---

## F. Contoh Penggunaan

```dart
// Ambil cache lessons
final cached = localStorage.get<List<dynamic>>('cached_lessons_v2');
if (cached != null) {
  return cached.map((e) => LessonModel.fromJson(e)).toList();
}

// Simpan progress
await localStorage.put('progress_$userId', progress.toJson());

```

> `LocalStorageService` tetap dipertahankan untuk cache lessons, progress, quiz history, dan reminder preference. Firebase Authentication mengelola session secara terpisah.
