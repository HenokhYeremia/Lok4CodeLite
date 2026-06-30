import 'progress_model.dart';

abstract class ProgressRepository {
  Future<ProgressModel> getProgress(String userId, {int totalLessons = 0});
  Future<ProgressModel> markLessonCompleted({
    required String userId,
    required int lessonId,
    required int totalLessons,
  });
  Future<void> resetProgress(String userId);
}
