import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/quiz_model.dart';
import 'quiz_controller.dart';
import 'widgets/answer_option_card.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/empty_view.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/utils/navigation_guard.dart';

class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({super.key});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  bool _isExitDialogOpen = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(quizControllerProvider.notifier).loadQuestions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(quizControllerProvider);

    if (state.result != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go('/quiz-result');
        }
      });
      return const SizedBox.shrink();
    }

    if (state.errorMessage != null && state.questions.isEmpty) {
      return _withExitGuard(
        context,
        Scaffold(
          appBar: _buildQuizAppBar(theme),
          body: ErrorView(
            message: state.errorMessage!,
            onRetry: () =>
                ref.read(quizControllerProvider.notifier).loadQuestions(),
          ),
        ),
      );
    }

    if (state.questions.isEmpty && !state.isLoading) {
      return _withExitGuard(
        context,
        Scaffold(
          appBar: _buildQuizAppBar(theme),
          body: const EmptyView(
            message: 'Tidak ada soal tersedia.',
            icon: Icons.quiz_outlined,
          ),
        ),
      );
    }

    final question = state.questions.elementAtOrNull(state.currentIndex);
    if (question == null) {
      return _withExitGuard(
        context,
        Scaffold(
          appBar: _buildQuizAppBar(theme),
          body: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final totalQuestions = state.questions.length;
    final progress = (state.currentIndex + 1) / totalQuestions;

    return _withExitGuard(
      context,
      Scaffold(
        appBar: _buildQuizAppBar(theme),
        body: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: Colors.grey.shade50,
              child: Row(
                children: [
                  Text(
                    'Pertanyaan ${state.currentIndex + 1} dari $totalQuestions',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${state.correctCount} benar',
                    style: TextStyle(
                      color: Colors.green.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade200,
              color: theme.colorScheme.primary,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          question.question,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...question.options.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final option = entry.value;
                      final isSelected = state.selectedAnswerIndex == idx;
                      final showResult = state.showFeedback;
                      final isCorrect = idx == question.correctAnswerIndex;

                      return AnswerOptionCard(
                        text: option,
                        index: idx,
                        isSelected: isSelected,
                        isCorrect: isCorrect,
                        showResult: showResult,
                        onTap: () {
                          ref
                              .read(quizControllerProvider.notifier)
                              .selectAnswer(idx);
                        },
                      );
                    }),
                    const SizedBox(height: 16),
                    if (state.showFeedback)
                      _buildFeedback(theme, question, state),
                    const SizedBox(height: 24),
                    AppButton(
                      label: state.isLastQuestion ? 'Lihat Hasil' : 'Lanjut',
                      isLoading: state.isSubmitting,
                      onPressed: state.selectedAnswerIndex == null
                          ? null
                          : () {
                              ref
                                  .read(quizControllerProvider.notifier)
                                  .nextQuestion();
                            },
                    ),
                    if (state.selectedAnswerIndex == null &&
                        !state.showFeedback)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          'Pilih salah satu jawaban terlebih dahulu.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildQuizAppBar(ThemeData theme) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.close),
        tooltip: 'Keluar dari quiz',
        onPressed: _requestExitQuiz,
      ),
      title: const Text('Quiz Dasar Coding'),
      backgroundColor: theme.colorScheme.primary,
      foregroundColor: theme.colorScheme.onPrimary,
    );
  }

  Widget _withExitGuard(BuildContext context, Widget child) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _requestExitQuiz();
      },
      child: child,
    );
  }

  Future<void> _requestExitQuiz() async {
    if (_isExitDialogOpen || !mounted) return;

    final state = ref.read(quizControllerProvider);
    if (state.isSubmitting) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Hasil quiz sedang disimpan.')),
      );
      return;
    }

    _isExitDialogOpen = true;
    final shouldExit = await showExitQuizConfirmation(context);
    _isExitDialogOpen = false;

    if (!shouldExit || !mounted) return;
    ref.read(quizControllerProvider.notifier).restartQuiz();
    popOrGo(context, '/lessons');
  }

  Widget _buildFeedback(ThemeData theme, QuizModel question, QuizState state) {
    final isCorrect = state.selectedAnswerIndex == question.correctAnswerIndex;
    return Card(
      color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isCorrect ? Icons.check_circle : Icons.info_outline,
              color: isCorrect ? Colors.green : Colors.red,
              size: 20,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCorrect ? 'Jawaban benar!' : 'Jawaban kurang tepat.',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isCorrect
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    question.explanation,
                    style: TextStyle(
                      fontSize: 13,
                      color: isCorrect
                          ? Colors.green.shade700
                          : Colors.red.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
