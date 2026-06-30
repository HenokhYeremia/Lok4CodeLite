import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../lessons/presentation/lessons_controller.dart';
import '../../quiz/domain/quiz_result_model.dart';
import '../../../core/storage/local_storage_service.dart';
import '../../../core/constants/app_constants.dart';
import '../data/progress_repository_impl.dart';
import '../domain/progress_model.dart';
import '../domain/progress_repository.dart';

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  return ProgressRepositoryImpl(
    ref.read(apiClientProvider),
    ref.read(localStorageServiceProvider),
  );
});

class ProgressState {
  final ProgressModel? progress;
  final List<QuizResultModel> quizHistory;
  final bool isLoading;
  final bool isResetting;
  final String? errorMessage;
  final String? successMessage;

  const ProgressState({
    this.progress,
    this.quizHistory = const [],
    this.isLoading = false,
    this.isResetting = false,
    this.errorMessage,
    this.successMessage,
  });

  ProgressState copyWith({
    ProgressModel? progress,
    List<QuizResultModel>? quizHistory,
    bool? isLoading,
    bool? isResetting,
    String? errorMessage,
    String? successMessage,
  }) => ProgressState(
    progress: progress ?? this.progress,
    quizHistory: quizHistory ?? this.quizHistory,
    isLoading: isLoading ?? this.isLoading,
    isResetting: isResetting ?? this.isResetting,
    errorMessage: errorMessage,
    successMessage: successMessage,
  );
}

class ProgressController extends StateNotifier<ProgressState> {
  final ProgressRepository _repository;
  final AuthController _authController;

  ProgressController(this._repository, this._authController)
    : super(const ProgressState());

  Future<void> loadProgress({int totalLessons = 0}) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final userId = _authController.state.user?.id ?? '';
      final progress = await _repository.getProgress(
        userId,
        totalLessons: totalLessons,
      );
      final history = _readQuizHistory();
      state = ProgressState(progress: progress, quizHistory: history);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Gagal memuat progress.',
      );
    }
  }

  Future<void> markLessonCompleted({
    required int lessonId,
    required int totalLessons,
  }) async {
    final userId = _authController.state.user?.id ?? '';
    if (userId.isEmpty) return;

    final progress = await _repository.markLessonCompleted(
      userId: userId,
      lessonId: lessonId,
      totalLessons: totalLessons,
    );
    final history = _readQuizHistory();
    state = ProgressState(
      progress: progress,
      quizHistory: history,
      successMessage: 'Materi berhasil ditandai selesai.',
    );
  }

  Future<void> resetProgress() async {
    state = state.copyWith(isResetting: true);
    try {
      final userId = _authController.state.user?.id ?? '';
      await _repository.resetProgress(userId);
      state = const ProgressState(successMessage: 'Progress berhasil direset.');
    } catch (e) {
      state = state.copyWith(
        isResetting: false,
        errorMessage: 'Gagal mereset progress.',
      );
    }
  }

  List<QuizResultModel> _readQuizHistory() {
    try {
      final raw = LocalStorageService().get<dynamic>(
        AppConstants.quizScoresKey,
      );
      if (raw is! List) return [];
      final userId = _authController.state.user?.id ?? '';
      return raw
          .whereType<Map>()
          .map(
            (entry) => QuizResultModel.fromJson(
              entry.map((key, value) => MapEntry(key.toString(), value)),
            ),
          )
          .where((result) => result.userId == userId)
          .toList();
    } catch (_) {
      return [];
    }
  }

  void clearMessages() {
    state = state.copyWith(errorMessage: null, successMessage: null);
  }
}

final progressControllerProvider =
    StateNotifierProvider<ProgressController, ProgressState>((ref) {
      final authCtrl = ref.read(authControllerProvider.notifier);
      return ProgressController(ref.read(progressRepositoryProvider), authCtrl);
    });
