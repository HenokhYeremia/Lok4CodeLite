# 05 - API Contract

> Dokumentasi endpoint REST API yang digunakan oleh **Lok4Code Mobile Lite**.

---

## A. Base URL

**Production / Demo:**

```
https://jsonplaceholder.typicode.com
```

> **Catatan:** Aplikasi ini menggunakan **JSONPlaceholder** sebagai simulasi REST API untuk kebutuhan EAS.  
> Data yang dikirim/diterima adalah data dummy untuk demonstrasi arsitektur dan fitur networking.  
> Base URL dapat diganti di `lib/core/constants/app_constants.dart`.

---

## B. Endpoint dan Method

### 1. GET — Ambil Daftar Materi

```
GET /posts
```

Digunakan sebagai pemicu networking untuk mengambil 10 ID materi pertama. Judul, deskripsi, dan konten pembelajaran Bahasa Indonesia dikurasi lokal agar data dummy JSONPlaceholder tidak tampil langsung ke pengguna.

| Parameter | Tipe | Wajib | Deskripsi |
|-----------|------|-------|-----------|
| — | — | — | Mengembalikan semua posts |

**Response (200):**
```json
[
  {
    "userId": 1,
    "id": 1,
    "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
    "body": "quia et suscipit\nsuscipit..."
  }
]
```

**Mapping ke LessonModel (via `fromJsonPlaceholder`):**
| JSON Field | LessonModel Field | Keterangan |
|------------|------------------|------------|
| id | id | Langsung; digunakan sebagai indeks kurikulum lokal |
| title | — | Tidak ditampilkan karena merupakan lorem ipsum dummy |
| body | — | Tidak ditampilkan karena merupakan lorem ipsum dummy |
| — | title, description, content | Materi Bahasa Indonesia yang dikurasi lokal |
| — | level | Dihasilkan berdasarkan id (Pemula/Menengah) |
| — | estimatedMinutes | Dihasilkan berdasarkan id (5-15 mnt) |
| — | tags | Dihasilkan berdasarkan id ([Dart, Variabel], dll) |

> **Catatan:** Konten pembelajaran beserta level, estimatedMinutes, dan tags dibuat secara lokal karena JSONPlaceholder adalah API dummy. Pada production API, seluruh field tersebut seharusnya berasal dari server.

---

### 2. Detail Materi — Dibaca dari Cache/State

```
Tidak ada request GET tambahan.
```

`LessonDetailPage` membaca item yang sudah tersedia pada `LessonsController`/cache Hive berdasarkan ID. Ini menghindari request berulang dan membuat detail tetap dapat dibuka saat offline.

---

### 3. POST — Kirim Hasil Quiz

```
POST /posts
```

Mengirim hasil quiz atau feedback ke server.

**Request Body:**
```json
{
  "userId": "1462300075",
  "score": 80,
  "correctAnswers": 4,
  "totalQuestions": 5,
  "isPassed": true,
  "createdAt": "2026-06-29 20:00:00"
}
```

**Response (201):**
```json
{
  "id": 101,
  "userId": "1462300075",
  "score": 80,
  "correctAnswers": 4,
  "totalQuestions": 5,
  "isPassed": true,
  "createdAt": "2026-06-29 20:00:00"
}
```

**Error Handling:**
Jika POST gagal (karena offline/server error), hasil quiz tetap disimpan di local storage Hive. Aplikasi tidak crash dan user tetap bisa melihat hasil quiz.

---

### 4. PUT — Update Progress Belajar

```
PUT /posts/{id}
```

Mengupdate progress pembelajaran di server.

**Request Body:**
```json
{
  "userId": "1462300075",
  "completedLessonIds": [1, 2, 3],
  "totalLessons": 10,
  "lastQuizScore": 80,
  "bestQuizScore": 90,
  "quizAttemptCount": 3,
  "progressPercentage": 30.0,
  "updatedAt": "2026-06-29 20:00:00"
}
```

**Response (200):**
```json
{
  "id": 1,
  "userId": "1462300075",
  "completedLessonIds": [1, 2, 3],
  "totalLessons": 10,
  "progressPercentage": 30.0,
  "updatedAt": "2026-06-29 20:00:00"
}
```

**Error Handling:**
Jika PUT gagal, data progress tetap tersimpan di local storage. Aplikasi tidak crash.

---
### 5. DELETE — Reset Remote Progress

```
DELETE /posts/{id}
```

Menghapus data progress dari server (simulasi).

**Response (200):**
```json
{}
```

**Error Handling:**
Jika DELETE gagal, reset lokal tetap berjalan. Aplikasi tidak crash.

---

## C. ApiClient Method Signatures

```dart
abstract class ApiClient {
  Future<Response> get(String endpoint);
  Future<Response> post(String endpoint, {Map<String, dynamic>? data});
  Future<Response> put(String endpoint, {Map<String, dynamic>? data});
  Future<Response> delete(String endpoint);
}
```

---

## D. Error Response (Simulasi)

| Kode | Arti | Handling |
|------|------|----------|
| 200 | OK | Success |
| 201 | Created | POST success |
| 404 | Not Found | Data tidak ditemukan |
| 500 | Internal Server Error | Tampilkan error view |

---

## E. Catatan Penting

- JSONPlaceholder **menerima request apapun** dan mengembalikan response simulasi.
- Data **tidak benar-benar tersimpan** di server — ini murni demo REST API.
- Untuk EAS, tujuan utama adalah **membuktikan implementasi GET/POST/PUT/DELETE** dan **error handling**.
- Jika ingin endpoint nyata, ganti `baseUrl` dan sesuaikan mapping di masing-masing ApiService.
