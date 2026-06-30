# 03 - Architecture Guide

> Menjelaskan struktur dan pola arsitektur aplikasi **Lok4Code Mobile Lite**.

---

## A. Arsitektur: MVVM + Clean Architecture (Sederhana)

```
lib/
├── main.dart                    # Entry point
├── app/                         # Konfigurasi aplikasi
│   ├── app.dart                 # MaterialApp + Router
│   ├── router.dart              # GoRouter / Navigator routes
│   └── theme.dart               # Tema Material 3
│
├── core/                        # Core / base layer
│   ├── constants/
│   │   └── app_constants.dart   # String, angka, key konstanta
│   ├── errors/
│   │   └── app_exception.dart   # Custom exception class
│   ├── network/
│   │   ├── api_client.dart      # Dio instance + interceptor
│   │   └── network_info.dart    # Cek koneksi internet
│   ├── storage/
│   │   └── local_storage_service.dart  # Hive wrapper
│   └── utils/
│       └── validators.dart      # Validasi form
│
├── features/                    # Fitur (modular per fitur)
│   ├── auth/                    # Autentikasi
│   │   ├── data/
│   │   │   └── auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── auth_repository.dart
│   │   │   └── user_model.dart
│   │   └── presentation/
│   │       ├── login_page.dart
│   │       ├── register_page.dart
│   │       └── auth_controller.dart
│   │
│   ├── lessons/                 # Materi belajar
│   │   ├── data/
│   │   │   ├── lesson_api_service.dart
│   │   │   └── lesson_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── lesson_model.dart
│   │   │   └── lesson_repository.dart
│   │   └── presentation/
│   │       ├── lessons_page.dart
│   │       ├── lesson_detail_page.dart
│   │       ├── lessons_controller.dart
│   │       └── widgets/
│   │           └── lesson_card.dart
│   │
│   ├── quiz/                    # Quiz
│   │   ├── data/
│   │   │   └── quiz_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── quiz_model.dart
│   │   │   └── quiz_result_model.dart
│   │   └── presentation/
│   │       ├── quiz_page.dart
│   │       ├── quiz_result_page.dart
│   │       ├── quiz_controller.dart
│   │       └── widgets/
│   │           └── answer_option_card.dart
│   │
│   ├── progress/                # Progress belajar
│   │   ├── data/
│   │   │   └── progress_repository_impl.dart
│   │   ├── domain/
│   │   │   └── progress_model.dart
│   │   └── presentation/
│   │       ├── progress_page.dart
│   │       └── progress_controller.dart
│   │
│   └── notification/            # Notifikasi
│       └── notification_service.dart
│
└── shared/                      # Widget reusable
    └── widgets/
        ├── app_button.dart
        ├── app_text_field.dart
        ├── loading_view.dart
        ├── error_view.dart
        ├── empty_view.dart
        └── section_title.dart
```

---

## B. Pemisahan Layer

### 1. Presentation Layer (UI)
Berisi halaman dan widget.
- Hanya berisi widget Flutter.
- Tidak ada logika bisnis langsung.
- Menggunakan `ConsumerWidget` atau `ConsumerStatefulWidget` dari Riverpod.

### 2. Controller / ViewModel
- Menggunakan Riverpod `StateNotifier` atau `AsyncNotifier`.
- Menjembatani UI dengan Repository.
- Mengelola state UI (loading, error, data).
- Validasi input sederhana.

### 3. Repository
- Abstraksi sumber data (Firebase Authentication, API, atau lokal).
- Mengimplementasikan interface domain.
- Logic "coba API, kalau gagal pakai cache lokal".

### 4. Service / Data Source
- **ApiClient**: Dio-based HTTP client.
- **LessonApiService**: Panggilan API spesifik untuk lesson.
- **FirebaseAuth**: Register, login, logout, dan current user/session.
- **LocalStorageService**: Operasi Hive (get/put/delete).

### 5. Model / Entity
- Data class (freezed/manual) yang merepresentasikan entity domain.
- **LessonModel**, **UserModel**, **QuizModel**, **QuizResultModel**, **ProgressModel**.

---

## C. Flow Data

```
User Interaction
      │
      ▼
┌─────────────────────┐
│   Presentation      │  Widget (UI)
│   (Page / Widget)   │
└─────────┬───────────┘
          │ ref.read / ref.watch
          ▼
┌─────────────────────┐
│   Controller        │  Riverpod StateNotifier
│   (StateNotifier)   │  - manage state (AsyncValue)
└─────────┬───────────┘
          │ panggil method
          ▼
┌─────────────────────┐
│   Repository        │  Abstraksi data
│   (Abstraction)     │  - coba API dulu
└────┬────────┬───────┘
     │        │
     ▼        ▼
┌────────┐ ┌──────────────┐
│ API    │ │ Local Storage│
│ Service│ │ (Hive)       │
└────────┘ └──────────────┘
     │        │
     ▼        ▼
┌─────────────────────┐
│   Response/Data     │  Model / Entity
│   (Model)           │
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│   Controller        │  Update state
│                     │
└─────────┬───────────┘
          │
          ▼
┌─────────────────────┐
│   UI Rebuild        │  Widget rebuild sesuai state
└─────────────────────┘
```

Untuk fitur auth, `AuthRepositoryImpl` meneruskan operasi ke `FirebaseAuth`. Untuk lessons/quiz/progress, repository menggunakan kombinasi API JSONPlaceholder dan Hive sesuai kebutuhan offline.

---

## D. State Management dengan Riverpod

Setiap fitur memiliki Provider pattern:

```dart
// 1. State class
class AuthState {
  final bool isLoading;
  final String? error;
  final UserModel? user;
  // ...
}

// 2. StateNotifier
class AuthController extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  // methods: login(), register(), logout()
}

// 3. Provider
final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>((ref) {
  return AuthController(ref.read(authRepositoryProvider));
});
```

---

## E. Error Handling Strategy

| Situasi | Handling |
|---------|----------|
| API gagal (network error) | Throw AppException -> Controller catch -> UI error state |
| API timeout | AppException('Koneksi lambat, coba lagi') |
| Data kosong | EmptyView widget |
| Form salah | Validator return error string |
| Local storage kosong | Return null / default value |
| Offline | Cek NetworkInfo -> fallback ke Hive cache |

---

## F. Dependency Injection (Manual)

Semua dependency di-inject via Riverpod provider:

```dart
// ApiClient
final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

// Repository
final lessonRepositoryProvider = Provider<LessonRepository>((ref) {
  return LessonRepositoryImpl(
    apiService: ref.read(lessonApiServiceProvider),
    localStorage: ref.read(localStorageServiceProvider),
  );
});
```
