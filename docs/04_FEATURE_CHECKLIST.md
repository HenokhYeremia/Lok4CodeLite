# 04 - Feature Checklist

> Update status checklist ini setiap selesai implementasi fitur.  
> Status: `TODO` | `IN PROGRESS` | `DONE`

---

## Fase 1 — Dokumentasi Awal

| Task | File | Status |
|------|------|--------|
| Buat folder docs/ | docs/ | DONE |
| 01_EAS_REQUIREMENTS.md | docs/01_EAS_REQUIREMENTS.md | DONE |
| 02_PROJECT_SCOPE.md | docs/02_PROJECT_SCOPE.md | DONE |
| 03_ARCHITECTURE_GUIDE.md | docs/03_ARCHITECTURE_GUIDE.md | DONE |
| 04_FEATURE_CHECKLIST.md | docs/04_FEATURE_CHECKLIST.md | DONE |
| 05_API_CONTRACT.md | docs/05_API_CONTRACT.md | DONE |
| 06_LOCAL_STORAGE_GUIDE.md | docs/06_LOCAL_STORAGE_GUIDE.md | DONE |
| 07_UI_UX_GUIDE.md | docs/07_UI_UX_GUIDE.md | DONE |
| 08_TESTING_AND_DEMO_CHECKLIST.md | docs/08_TESTING_AND_DEMO_CHECKLIST.md | DONE |
| 09_REPORT_TEMPLATE.md | docs/09_REPORT_TEMPLATE.md | DONE |
| 10_PROGRESS_LOG.md | docs/10_PROGRESS_LOG.md | DONE |
| README.md | README.md | DONE |

---

## Fase 2 — Setup Project

| Task | File | Status |
|------|------|--------|
| Setup pubspec.yaml dependencies | pubspec.yaml | DONE |
| Setup theme.dart | lib/app/theme.dart | DONE |
| Setup router.dart | lib/app/router.dart | DONE |
| Setup app.dart | lib/app/app.dart | DONE |
| Setup main.dart | lib/main.dart | DONE |
| Setup core layer | lib/core/... | DONE |
| Setup shared widgets | lib/shared/widgets/... | DONE |

---

## Fase 3 — Autentikasi

| Task | File | Status |
|------|------|--------|
| UserModel | lib/features/auth/domain/user_model.dart | DONE |
| AuthRepository (abstract) | lib/features/auth/domain/auth_repository.dart | DONE |
| AuthRepositoryImpl | lib/features/auth/data/auth_repository_impl.dart | DONE |
| AuthController | lib/features/auth/presentation/auth_controller.dart | DONE |
| Firebase Core + Auth dependency | pubspec.yaml | DONE |
| Firebase Android configuration | lib/firebase_options.dart, android/app/google-services.json | DONE |
| Firebase initialize | lib/main.dart | DONE |
| Firebase Email/Password repository | createUser, signIn, signOut, currentUser | DONE |
| Firebase displayName | updateDisplayName saat register | DONE |
| Enable Email/Password provider | Firebase Console → Authentication | MANUAL VERIFY |
| SplashPage + Session Check | lib/features/auth/presentation/splash_page.dart | DONE |
| LoginPage | lib/features/auth/presentation/login_page.dart | DONE |
| RegisterPage | lib/features/auth/presentation/register_page.dart | DONE |
| LessonsPage placeholder + Logout | lib/features/lessons/presentation/lessons_page.dart | DONE |
| Integrasi dengan router | lib/app/router.dart | DONE |

---

## Fase 4 — Lessons & API

| Task | File | Status |
|------|------|--------|
| LessonModel | lib/features/lessons/domain/lesson_model.dart | DONE |
| LessonApiService | lib/features/lessons/data/lesson_api_service.dart | DONE |
| LessonRepository (abstract) | lib/features/lessons/domain/lesson_repository.dart | DONE |
| LessonRepositoryImpl | lib/features/lessons/data/lesson_repository_impl.dart | DONE |
| LessonsController | lib/features/lessons/presentation/lessons_controller.dart | DONE |
| LessonsPage (real) | lib/features/lessons/presentation/lessons_page.dart | DONE |
| LessonDetailPage (real) | lib/features/lessons/presentation/lesson_detail_page.dart | DONE |
| LessonCard widget | lib/features/lessons/presentation/widgets/lesson_card.dart | DONE |
| Loading state | Terintegrasi di LessonsPage | DONE |
| Error state | Terintegrasi di LessonsPage + LessonDetailPage | DONE |
| Offline/cache fallback | Banner "Menampilkan data tersimpan" | DONE |
| Pull to refresh | LessonsPage + forceRefresh | DONE |
| API GET lessons | ApiClient.get via JSONPlaceholder | DONE |
| Cache lessons lokal | Hive via LocalStorageService | DONE |

---

## Fase 5 — Quiz

| Task | File | Status |
|------|------|--------|
| QuizModel | lib/features/quiz/domain/quiz_model.dart | DONE |
| QuizResultModel | lib/features/quiz/domain/quiz_result_model.dart | DONE |
| QuizRepository (abstract) | lib/features/quiz/domain/quiz_repository.dart | DONE |
| QuizRepositoryImpl | lib/features/quiz/data/quiz_repository_impl.dart | DONE |
| QuizController | lib/features/quiz/presentation/quiz_controller.dart | DONE |
| QuizPage | lib/features/quiz/presentation/quiz_page.dart | DONE |
| QuizResultPage | lib/features/quiz/presentation/quiz_result_page.dart | DONE |
| AnswerOptionCard | lib/features/quiz/presentation/widgets/answer_option_card.dart | DONE |
| POST quiz result ke API | Integrasi di QuizRepositoryImpl | DONE |
| Save result lokal | QuizRepositoryImpl.saveQuizResultLocal | DONE |
| Button Mulai Quiz di LessonsPage | lib/features/lessons/presentation/lessons_page.dart | DONE |
| Button Mulai Quiz di LessonDetailPage | lib/features/lessons/presentation/lesson_detail_page.dart | DONE |

---

## Fase 6 — Progress

| Task | File | Status |
|------|------|--------|
| ProgressModel | lib/features/progress/domain/progress_model.dart | DONE |
| ProgressRepository (abstract) | lib/features/progress/domain/progress_repository.dart | DONE |
| ProgressRepositoryImpl | lib/features/progress/data/progress_repository_impl.dart | DONE |
| ProgressController | lib/features/progress/presentation/progress_controller.dart | DONE |
| ProgressPage | lib/features/progress/presentation/progress_page.dart | DONE |
| Update LessonDetailPage (real Tandai Selesai + badge) | lib/features/lessons/presentation/lesson_detail_page.dart | DONE |
| Update QuizResultPage (button Lihat Progress) | lib/features/quiz/presentation/quiz_result_page.dart | DONE |
| Update LessonsPage (navigasi ke Progress) | lib/features/lessons/presentation/lessons_page.dart | DONE |
| Update Router (progress page real) | lib/app/router.dart | DONE |
| PUT update progress ke API | Integrasi di ProgressRepositoryImpl | DONE |
| DELETE reset progress | Integrasi di ProgressRepositoryImpl | DONE |
| Reset progress dengan konfirmasi | ProgressPage dialog | DONE |
| Quiz history integration | ProgressPage + Repository | DONE |

---

## Fase 7 — Notification

| Task | File | Status |
|------|------|--------|
| NotificationService | lib/features/notification/notification_service.dart | DONE |
| NotificationController | lib/features/notification/notification_controller.dart | DONE |
| SettingsPage (reminder toggle, test, permission) | lib/features/notification/notification_settings_page.dart | DONE |
| Update LessonsPage (navigasi ke Settings) | lib/features/lessons/presentation/lessons_page.dart | DONE |
| Update Router (settings route real) | lib/app/router.dart | DONE |
| Update main.dart (init notification) | lib/main.dart | DONE |
| Android permission POST_NOTIFICATIONS | android/app/src/main/AndroidManifest.xml | DONE |
| Toggle reminder + storage | Integrasi Hive key `reminder_enabled` | DONE |
| Schedule daily reminder | NotificationService.periodicallyShow | DONE |
| Test notification | NotificationService.showTestNotification | DONE |

---

## Fase 8 — UI Polish

| Task | File | Status |
|------|------|--------|
| Theme: Material 3 tokens lengkap | lib/app/theme.dart | DONE |
| AppTextField: tambah suffixIcon | lib/shared/widgets/app_text_field.dart | DONE |
| LoginPage: gunakan AppTextField konsisten | lib/features/auth/presentation/login_page.dart | DONE |
| RegisterPage: gunakan AppTextField konsisten | lib/features/auth/presentation/register_page.dart | DONE |
| SplashPage: tambah SafeArea | lib/features/auth/presentation/splash_page.dart | DONE |
| Error styling konsisten | login_page.dart, register_page.dart | DONE |
| Semua halaman responsif + SafeArea | Semua pages | DONE |
| flutter analyze | — | DONE (0 issues) |

---

## Fase 9 — Final Docs

| Task | File | Status |
|------|------|--------|
| Update README.md final | README.md | DONE |
| Update FEATURE_CHECKLIST.md final | docs/04_FEATURE_CHECKLIST.md | DONE |
| Update PROGRESS_LOG.md Fase 9 | docs/10_PROGRESS_LOG.md | DONE |
| Update EAS Requirements final | docs/01_EAS_REQUIREMENTS.md | DONE |
| Project Scope final | docs/02_PROJECT_SCOPE.md | DONE |
| Architecture Guide final | docs/03_ARCHITECTURE_GUIDE.md | DONE |
| API Contract final | docs/05_API_CONTRACT.md | DONE |
| Local Storage Guide final | docs/06_LOCAL_STORAGE_GUIDE.md | DONE |
| UI/UX Guide final | docs/07_UI_UX_GUIDE.md | DONE |
| Demo Checklist final | docs/08_TESTING_AND_DEMO_CHECKLIST.md | DONE |
| Draft Laporan EAS | docs/09_REPORT_TEMPLATE.md | DONE |
| Video Demo Script | docs/11_VIDEO_DEMO_SCRIPT.md | DONE |
| Screenshot Checklist | docs/12_SCREENSHOT_CHECKLIST.md | DONE |
| Submission Checklist | docs/13_SUBMISSION_CHECKLIST.md | DONE |

---

## Fase 10 — Final Check

| Task | Status | Catatan |
|------|--------|---------|
| flutter analyze | DONE | 0 issues |
| flutter test | DONE | 10 tests passed |
| flutter build apk --release | DONE | 51.0MB, release/Lok4Code-Mobile-Lite-Henokh-1462300075.apk |
| Core library desugaring fix | DONE | android/app/build.gradle.kts |
| Fix placeholder test | DONE | test/widget_test.dart |
| Regression tests auth/cache/quiz/progress | DONE | test/core_flow_test.dart |
| Final APK install ke device | MANUAL ACTION | Device terputus saat final install; install ulang APK final sebelum rekam video |
| Upload APK | MANUAL ACTION | Upload ke Google Drive / releases |
| Upload repo ke GitHub | MANUAL ACTION | Buat repo public dan push |
| Record video demo | MANUAL ACTION | Ikuti script docs/11, maks 5 menit |
| Convert laporan ke PDF | MANUAL ACTION | Laporan draft siap di docs/09 |
| Capture screenshot | MANUAL ACTION | Ikuti checklist docs/12 |
| Isi link placeholder | MANUAL ACTION | Ganti [ISI_LINK_*] dengan link real |
| Submit di Elitag | MANUAL ACTION | Setelah repo, APK, video, screenshot, dan PDF siap |
