import 'package:intl/intl.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage_service.dart';
import '../../quiz/domain/quiz_result_model.dart';
import '../domain/progress_model.dart';
import '../domain/progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  final ApiClient _apiClient;
  final LocalStorageService _storage;

  ProgressRepositoryImpl(this._apiClient, this._storage);

  String _progressKey(String userId) =>
      '${AppConstants.progressKeyPrefix}$userId';

  @override
  Future<ProgressModel> getProgress(
    String userId, {
    int totalLessons = 0,
  }) async {
    final raw = _storage.get<dynamic>(_progressKey(userId));
    final saved = raw is Map
        ? ProgressModel.fromJson(_normalizeMap(raw))
        : ProgressModel(
            userId: userId,
            totalLessons: totalLessons,
            updatedAt: DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
          );

    final quizHistory = _getQuizHistory(userId);
    final lastScore = quizHistory.isNotEmpty ? quizHistory.last.score : 0;
    final bestScore = quizHistory.isNotEmpty
        ? quizHistory
              .map((result) => result.score)
              .reduce((first, second) => first > second ? first : second)
        : 0;

    return saved.copyWith(
      totalLessons: saved.totalLessons > 0 ? saved.totalLessons : totalLessons,
      lastQuizScore: lastScore,
      bestQuizScore: bestScore,
      quizAttemptCount: quizHistory.length,
    );
  }

  @override
  Future<ProgressModel> markLessonCompleted({
    required String userId,
    required int lessonId,
    required int totalLessons,
  }) async {
    final current = await getProgress(userId, totalLessons: totalLessons);
    final updatedIds = List<int>.from(current.completedLessonIds);
    if (!updatedIds.contains(lessonId)) {
      updatedIds.add(lessonId);
    }

    final quizHistory = _getQuizHistory(userId);
    final attempts = quizHistory.length;
    final lastScore = quizHistory.isNotEmpty ? quizHistory.last.score : 0;
    final bestScore = quizHistory.isNotEmpty
        ? quizHistory.map((r) => r.score).reduce((a, b) => a > b ? a : b)
        : 0;

    final percentage = totalLessons > 0
        ? (updatedIds.length / totalLessons) * 100
        : 0.0;

    final progress = ProgressModel(
      userId: userId,
      completedLessonIds: updatedIds,
      totalLessons: totalLessons,
      lastQuizScore: lastScore,
      bestQuizScore: bestScore,
      quizAttemptCount: attempts,
      progressPercentage: percentage,
      updatedAt: DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
    );

    await _storage.put(_progressKey(userId), progress.toJson());

    try {
      await _apiClient.put('/posts/1', data: progress.toJson());
    } catch (_) {
      // PUT gagal, data tetap tersimpan lokal
    }

    return progress;
  }

  @override
  Future<void> resetProgress(String userId) async {
    await _storage.delete(_progressKey(userId));

    final raw = _storage.get<dynamic>(AppConstants.quizScoresKey);
    if (raw is List) {
      final remainingHistory = raw
          .whereType<Map>()
          .map(_normalizeMap)
          .where((entry) => entry['userId'] != userId)
          .toList();
      if (remainingHistory.isEmpty) {
        await _storage.delete(AppConstants.quizScoresKey);
      } else {
        await _storage.put(AppConstants.quizScoresKey, remainingHistory);
      }
    }

    try {
      await _apiClient.delete('/posts/1');
    } catch (_) {
      // DELETE gagal, reset lokal tetap berjalan
    }
  }

  List<QuizResultModel> _getQuizHistory(String userId) {
    final raw = _storage.get<dynamic>(AppConstants.quizScoresKey);
    if (raw is! List) return [];
    try {
      return raw
          .whereType<Map>()
          .map((entry) => QuizResultModel.fromJson(_normalizeMap(entry)))
          .where((result) => result.userId == userId)
          .toList();
    } catch (_) {
      return [];
    }
  }

  Map<String, dynamic> _normalizeMap(Map<dynamic, dynamic> map) {
    return map.map((key, value) => MapEntry(key.toString(), value));
  }
}
