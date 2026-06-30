import 'lesson_model.dart';

abstract class LessonRepository {
  bool get lastResultFromCache;
  Future<List<LessonModel>> getLessons({bool forceRefresh = false});
  Future<LessonModel?> getLessonById(int id);
}
