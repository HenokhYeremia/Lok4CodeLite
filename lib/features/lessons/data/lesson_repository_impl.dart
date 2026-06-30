import '../../../core/constants/app_constants.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/storage/local_storage_service.dart';
import '../domain/lesson_model.dart';
import '../domain/lesson_repository.dart';
import 'lesson_api_service.dart';

class LessonRepositoryImpl implements LessonRepository {
  final LessonApiService _apiService;
  final LocalStorageService _storage;

  LessonRepositoryImpl(this._apiService, this._storage);

  bool _lastResultFromCache = false;

  @override
  bool get lastResultFromCache => _lastResultFromCache;

  @override
  Future<List<LessonModel>> getLessons({bool forceRefresh = false}) async {
    try {
      final lessons = await _apiService.fetchLessons();
      await _cacheLessons(lessons);
      _lastResultFromCache = false;
      return lessons;
    } catch (e) {
      final cached = _getCachedLessons();
      if (cached != null && cached.isNotEmpty) {
        _lastResultFromCache = true;
        return cached;
      }
      if (e is AppException) rethrow;
      throw AppException.network('Gagal mengambil data materi.');
    }
  }

  @override
  Future<LessonModel?> getLessonById(int id) async {
    final lessons = _getCachedLessons();
    if (lessons == null) return null;
    try {
      return lessons.firstWhere((l) => l.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> _cacheLessons(List<LessonModel> lessons) async {
    final data = lessons.map((l) => l.toJson()).toList();
    await _storage.put(AppConstants.cachedLessonsKey, data);
  }

  List<LessonModel>? _getCachedLessons() {
    final raw = _storage.get<dynamic>(AppConstants.cachedLessonsKey);
    if (raw is! List) return null;
    try {
      return raw
          .whereType<Map>()
          .map((e) => LessonModel.fromJson(_normalizeMap(e)))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> _normalizeMap(Map<dynamic, dynamic> map) {
    return map.map((key, value) => MapEntry(key.toString(), value));
  }
}
