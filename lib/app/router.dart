import 'package:go_router/go_router.dart';
import '../features/auth/presentation/splash_page.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/register_page.dart';
import '../features/lessons/presentation/lessons_page.dart';
import '../features/lessons/presentation/lesson_detail_page.dart';
import '../features/quiz/presentation/quiz_page.dart';
import '../features/quiz/presentation/quiz_result_page.dart';
import '../features/progress/presentation/progress_page.dart';
import '../features/notification/notification_settings_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/lessons',
      name: 'lessons',
      builder: (context, state) => const LessonsPage(),
    ),
    GoRoute(
      path: '/lessons/:id',
      name: 'lesson-detail',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return LessonDetailPage(lessonId: id);
      },
    ),
    GoRoute(
      path: '/quiz',
      name: 'quiz',
      builder: (context, state) => const QuizPage(),
    ),
    GoRoute(
      path: '/quiz-result',
      name: 'quiz-result',
      builder: (context, state) => const QuizResultPage(),
    ),
    GoRoute(
      path: '/progress',
      name: 'progress',
      builder: (context, state) => const ProgressPage(),
    ),
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
  ],
);
