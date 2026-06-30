import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:lok4code_mobile_lite/core/errors/app_exception.dart';
import 'package:lok4code_mobile_lite/core/constants/app_constants.dart';
import 'package:lok4code_mobile_lite/core/network/api_client.dart';
import 'package:lok4code_mobile_lite/core/storage/local_storage_service.dart';
import 'package:lok4code_mobile_lite/core/utils/validators.dart';
import 'package:lok4code_mobile_lite/features/auth/domain/auth_repository.dart';
import 'package:lok4code_mobile_lite/features/auth/domain/user_model.dart';
import 'package:lok4code_mobile_lite/features/auth/presentation/auth_controller.dart';
import 'package:lok4code_mobile_lite/features/lessons/data/lesson_api_service.dart';
import 'package:lok4code_mobile_lite/features/lessons/data/lesson_repository_impl.dart';
import 'package:lok4code_mobile_lite/features/lessons/domain/lesson_model.dart';
import 'package:lok4code_mobile_lite/features/progress/data/progress_repository_impl.dart';
import 'package:lok4code_mobile_lite/features/quiz/data/quiz_repository_impl.dart';
import 'package:lok4code_mobile_lite/features/quiz/domain/quiz_result_model.dart';

class _FailingApiClient extends ApiClient {
  @override
  Future<Response> post(String endpoint, {Map<String, dynamic>? data}) async {
    throw AppException.network('offline');
  }

  @override
  Future<Response> put(String endpoint, {Map<String, dynamic>? data}) async {
    throw AppException.network('offline');
  }

  @override
  Future<Response> delete(String endpoint) async {
    throw AppException.network('offline');
  }
}

class _FailingLessonApiService extends LessonApiService {
  _FailingLessonApiService() : super(_FailingApiClient());

  int callCount = 0;

  @override
  Future<List<LessonModel>> fetchLessons() async {
    callCount++;
    throw AppException.network('offline');
  }
}

class _FakeAuthRepository implements AuthRepository {
  UserModel? currentUser;

  @override
  Future<UserModel?> getCurrentUser() async => currentUser;

  @override
  Future<bool> isLoggedIn() async => currentUser != null;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    currentUser = UserModel(
      id: 'firebase-uid',
      name: 'Henokh',
      email: email,
      createdAt: '2026-06-30 01:00:00',
    );
    return currentUser!;
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    currentUser = UserModel(
      id: 'firebase-uid',
      name: name,
      email: email,
      createdAt: '2026-06-30 01:00:00',
    );
    return currentUser!;
  }

  @override
  Future<void> logout() async {
    currentUser = null;
  }
}

void main() {
  late Directory hiveDirectory;
  late LocalStorageService storage;

  setUpAll(() async {
    hiveDirectory = await Directory.systemTemp.createTemp(
      'lok4code_hive_test_',
    );
    Hive.init(hiveDirectory.path);
    await Hive.openBox(LocalStorageService.boxName);
    storage = LocalStorageService();
  });

  setUp(() async {
    await storage.clear();
  });

  tearDownAll(() async {
    await Hive.close();
    await hiveDirectory.delete(recursive: true);
  });

  test('validators enforce email, password, and confirmation rules', () {
    expect(Validators.email('bukan-email'), isNotNull);
    expect(Validators.email('user@example.com'), isNull);
    expect(Validators.password('12345'), 'Password minimal 6 karakter');
    expect(Validators.password('123456'), isNull);
    expect(Validators.confirmPassword('123456', '654321'), isNotNull);
    expect(Validators.confirmPassword('123456', '123456'), isNull);
  });

  test(
    'AuthController delegates register, session, login, and logout',
    () async {
      final repository = _FakeAuthRepository();
      final controller = AuthController(repository);

      await controller.register(
        name: 'Henokh',
        email: 'henokh@example.com',
        password: '123456',
      );
      expect(controller.state.user?.id, 'firebase-uid');

      await controller.checkSession();
      expect(controller.state.isAuthenticated, isTrue);

      await controller.logout();
      expect(controller.state.isAuthenticated, isFalse);

      await controller.login(email: 'henokh@example.com', password: '123456');
      expect(controller.state.user?.email, 'henokh@example.com');
    },
  );

  test('quiz result stays local when POST fails', () async {
    final repository = QuizRepositoryImpl(_FailingApiClient(), storage);
    const result = QuizResultModel(
      id: 'quiz-1',
      userId: 'user-1',
      totalQuestions: 8,
      correctAnswers: 6,
      score: 75,
      isPassed: true,
      createdAt: '2026-06-30 01:00:00',
    );

    await repository.saveQuizResultLocal(result);
    await repository.submitQuizResult(result);

    await Hive.box(LocalStorageService.boxName).close();
    await Hive.openBox(LocalStorageService.boxName);

    final history = await repository.getQuizHistory();
    expect(history, hasLength(1));
    expect(history.single.score, 75);
  });

  test('lessons fall back to normalized Hive cache when GET fails', () async {
    const cachedLesson = LessonModel(
      id: 1,
      title: 'Variabel dan Nilai',
      description: 'Materi variabel.',
      content: 'Konten variabel.',
      level: 'Pemula',
      estimatedMinutes: 5,
      tags: ['Dart', 'Variabel'],
    );
    await storage.put(AppConstants.cachedLessonsKey, [cachedLesson.toJson()]);

    await Hive.box(LocalStorageService.boxName).close();
    await Hive.openBox(LocalStorageService.boxName);

    final apiService = _FailingLessonApiService();
    final repository = LessonRepositoryImpl(apiService, storage);
    final lessons = await repository.getLessons();

    expect(apiService.callCount, 1);
    expect(repository.lastResultFromCache, isTrue);
    expect(lessons.single.title, 'Variabel dan Nilai');
  });

  test(
    'progress uses current user quiz history and survives API failure',
    () async {
      final quizRepository = QuizRepositoryImpl(_FailingApiClient(), storage);
      await quizRepository.saveQuizResultLocal(
        const QuizResultModel(
          id: 'quiz-user-1',
          userId: 'user-1',
          totalQuestions: 8,
          correctAnswers: 7,
          score: 88,
          isPassed: true,
          createdAt: '2026-06-30 01:00:00',
        ),
      );
      await quizRepository.saveQuizResultLocal(
        const QuizResultModel(
          id: 'quiz-user-2',
          userId: 'user-2',
          totalQuestions: 8,
          correctAnswers: 4,
          score: 50,
          isPassed: false,
          createdAt: '2026-06-30 01:01:00',
        ),
      );

      final repository = ProgressRepositoryImpl(_FailingApiClient(), storage);
      final beforeLesson = await repository.getProgress(
        'user-1',
        totalLessons: 10,
      );
      expect(beforeLesson.quizAttemptCount, 1);
      expect(beforeLesson.lastQuizScore, 88);

      final updated = await repository.markLessonCompleted(
        userId: 'user-1',
        lessonId: 1,
        totalLessons: 10,
      );
      expect(updated.completedLessonIds, [1]);
      expect(updated.progressPercentage, 10);

      await repository.resetProgress('user-1');
      final remainingHistory = await quizRepository.getQuizHistory();
      expect(remainingHistory.map((item) => item.userId), ['user-2']);
    },
  );
}
