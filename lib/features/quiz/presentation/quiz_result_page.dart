import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'quiz_controller.dart';
import '../../../shared/widgets/app_button.dart';

class QuizResultPage extends ConsumerWidget {
  const QuizResultPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(quizControllerProvider);
    final result = state.result;

    if (result == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/lessons');
      });
      return const SizedBox.shrink();
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) context.go('/lessons');
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Hasil Quiz'),
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: result.isPassed
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  border: Border.all(
                    color: result.isPassed ? Colors.green : Colors.orange,
                    width: 4,
                  ),
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${result.score}',
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: result.isPassed ? Colors.green : Colors.orange,
                      ),
                    ),
                    Text(
                      'skor',
                      style: TextStyle(
                        color: result.isPassed ? Colors.green : Colors.orange,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: result.isPassed
                      ? Colors.green.shade50
                      : Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  result.isPassed ? 'LULUS' : 'BELUM LULUS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: result.isPassed ? Colors.green : Colors.orange,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                result.isPassed
                    ? 'Mantap, kamu sudah memahami materi dasar.'
                    : 'Belum apa-apa, ulangi materi dan coba lagi.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 32),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildStatRow(
                        'Jumlah Soal',
                        '${result.totalQuestions}',
                        Icons.quiz_outlined,
                        theme,
                      ),
                      const Divider(),
                      _buildStatRow(
                        'Jawaban Benar',
                        '${result.correctAnswers}',
                        Icons.check_circle_outline,
                        theme,
                        valueColor: Colors.green,
                      ),
                      const Divider(),
                      _buildStatRow(
                        'Jawaban Salah',
                        '${result.totalQuestions - result.correctAnswers}',
                        Icons.cancel_outlined,
                        theme,
                        valueColor: Colors.red,
                      ),
                      const Divider(),
                      _buildStatRow(
                        'Status',
                        result.isPassed ? 'Lulus' : 'Belum Lulus',
                        Icons.flag_outlined,
                        theme,
                        valueColor: result.isPassed
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: 'Ulangi Quiz',
                onPressed: () {
                  ref.read(quizControllerProvider.notifier).restartQuiz();
                  context.go('/quiz');
                },
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Lihat Progress',
                isOutlined: true,
                onPressed: () => context.go('/progress'),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Kembali ke Materi',
                isOutlined: true,
                onPressed: () => context.go('/lessons'),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(
    String label,
    String value,
    IconData icon,
    ThemeData theme, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey.shade500),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
