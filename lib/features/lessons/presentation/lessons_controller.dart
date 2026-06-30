import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../lessons/data/lesson_api_service.dart';
import '../../lessons/data/lesson_repository_impl.dart';
import '../../lessons/domain/lesson_model.dart';
import '../../lessons/domain/lesson_repository.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../../core/network/api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final lessonApiServiceProvider = Provider<LessonApiService>((ref) {
  return LessonApiService(ref.read(apiClientProvider));
});

final lessonRepositoryProvider = Provider<LessonRepository>((ref) {
  return LessonRepositoryImpl(
    ref.read(lessonApiServiceProvider),
    ref.read(localStorageServiceProvider),
  );
});

class LessonsState {
  final List<LessonModel> lessons;
  final bool isLoading;
  final String? errorMessage;
  final bool isFromCache;

  const LessonsState({
    this.lessons = const [],
    this.isLoading = false,
    this.errorMessage,
    this.isFromCache = false,
  });

  LessonsState copyWith({
    List<LessonModel>? lessons,
    bool? isLoading,
    String? errorMessage,
    bool? isFromCache,
  }) => LessonsState(
    lessons: lessons ?? this.lessons,
    isLoading: isLoading ?? this.isLoading,
    errorMessage: errorMessage,
    isFromCache: isFromCache ?? this.isFromCache,
  );
}

class LessonsController extends StateNotifier<LessonsState> {
  final LessonRepository _repository;

  LessonsController(this._repository) : super(const LessonsState());

  Future<void> loadLessons() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final lessons = await _repository.getLessons();
      state = LessonsState(
        lessons: lessons,
        isFromCache: _repository.lastResultFromCache,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> refreshLessons() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final lessons = await _repository.getLessons(forceRefresh: true);
      state = LessonsState(
        lessons: lessons,
        isFromCache: _repository.lastResultFromCache,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }
}

final lessonsControllerProvider =
    StateNotifierProvider<LessonsController, LessonsState>((ref) {
      return LessonsController(ref.read(lessonRepositoryProvider));
    });
