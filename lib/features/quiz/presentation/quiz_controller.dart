import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../data/quiz_repository_impl.dart';
import '../domain/quiz_model.dart';
import '../domain/quiz_repository.dart';
import '../domain/quiz_result_model.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../../core/network/api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final quizRepositoryProvider = Provider<QuizRepository>((ref) {
  return QuizRepositoryImpl(
    ref.read(apiClientProvider),
    ref.read(localStorageServiceProvider),
  );
});

class QuizState {
  final List<QuizModel> questions;
  final int currentIndex;
  final int? selectedAnswerIndex;
  final Map<int, int> selectedAnswers;
  final bool isLoading;
  final bool isSubmitting;
  final String? errorMessage;
  final QuizResultModel? result;
  final bool isSubmittedOffline;
  final bool showFeedback;

  const QuizState({
    this.questions = const [],
    this.currentIndex = 0,
    this.selectedAnswerIndex,
    this.selectedAnswers = const {},
    this.isLoading = false,
    this.isSubmitting = false,
    this.errorMessage,
    this.result,
    this.isSubmittedOffline = false,
    this.showFeedback = false,
  });

  bool get isLastQuestion => currentIndex >= questions.length - 1;
  bool get isAnswered => selectedAnswers.containsKey(
    questions.isNotEmpty ? questions[currentIndex].id : -1,
  );

  int get correctCount {
    int count = 0;
    for (final q in questions) {
      if (selectedAnswers[q.id] == q.correctAnswerIndex) {
        count++;
      }
    }
    return count;
  }

  int get score {
    if (questions.isEmpty) return 0;
    return ((correctCount / questions.length) * 100).round();
  }

  QuizState copyWith({
    List<QuizModel>? questions,
    int? currentIndex,
    int? selectedAnswerIndex,
    Map<int, int>? selectedAnswers,
    bool? isLoading,
    bool? isSubmitting,
    String? errorMessage,
    QuizResultModel? result,
    bool? isSubmittedOffline,
    bool? showFeedback,
  }) => QuizState(
    questions: questions ?? this.questions,
    currentIndex: currentIndex ?? this.currentIndex,
    selectedAnswerIndex: selectedAnswerIndex,
    selectedAnswers: selectedAnswers ?? this.selectedAnswers,
    isLoading: isLoading ?? this.isLoading,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    errorMessage: errorMessage,
    result: result ?? this.result,
    isSubmittedOffline: isSubmittedOffline ?? this.isSubmittedOffline,
    showFeedback: showFeedback ?? this.showFeedback,
  );
}

class QuizController extends StateNotifier<QuizState> {
  final QuizRepository _repository;
  final AuthController _authController;

  QuizController(this._repository, this._authController)
    : super(const QuizState());

  Future<void> loadQuestions() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final questions = await _repository.getQuizQuestions();
      state = QuizState(questions: questions);
    } catch (_) {
      state = const QuizState(errorMessage: 'Gagal memuat soal quiz.');
    }
  }

  void selectAnswer(int index) {
    if (state.showFeedback) return;
    state = state.copyWith(selectedAnswerIndex: index, showFeedback: true);
  }

  void nextQuestion() {
    if (state.selectedAnswerIndex == null) return;
    final currentQ = state.questions[state.currentIndex];
    final updatedAnswers = Map<int, int>.from(state.selectedAnswers);
    updatedAnswers[currentQ.id] = state.selectedAnswerIndex!;

    if (state.isLastQuestion) {
      _submitQuiz(updatedAnswers);
      return;
    }

    state = state.copyWith(
      currentIndex: state.currentIndex + 1,
      selectedAnswerIndex: null,
      selectedAnswers: updatedAnswers,
      showFeedback: false,
    );
  }

  Future<void> _submitQuiz(Map<int, int> finalAnswers) async {
    state = state.copyWith(
      isSubmitting: true,
      selectedAnswers: finalAnswers,
      errorMessage: null,
    );

    final totalQuestions = state.questions.length;
    final correctCount = state.correctCount;
    final score = state.score;

    final result = QuizResultModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: _authController.state.user?.id ?? 'unknown',
      totalQuestions: totalQuestions,
      correctAnswers: correctCount,
      score: score,
      isPassed: score >= 70,
      createdAt: DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
    );

    try {
      await _repository.saveQuizResultLocal(result);
      final submitted = await _repository.submitQuizResult(result);

      state = QuizState(
        questions: state.questions,
        selectedAnswers: finalAnswers,
        result: submitted,
      );
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Gagal menyimpan hasil quiz.',
      );
    }
  }

  void restartQuiz() {
    state = QuizState(questions: List.from(state.questions));
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final quizControllerProvider = StateNotifierProvider<QuizController, QuizState>(
  (ref) {
    final authCtrl = ref.read(authControllerProvider.notifier);
    return QuizController(ref.read(quizRepositoryProvider), authCtrl);
  },
);
