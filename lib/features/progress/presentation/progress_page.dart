import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'progress_controller.dart';
import '../../quiz/domain/quiz_result_model.dart';
import '../../progress/domain/progress_model.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/utils/navigation_guard.dart';

class ProgressPage extends ConsumerStatefulWidget {
  const ProgressPage({super.key});

  @override
  ConsumerState<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends ConsumerState<ProgressPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(progressControllerProvider.notifier)
          .loadProgress(totalLessons: 10);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(progressControllerProvider);

    ref.listen<ProgressState>(progressControllerProvider, (prev, next) {
      final msg = next.successMessage ?? next.errorMessage;
      if (msg != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            behavior: SnackBarBehavior.floating,
            backgroundColor: next.errorMessage != null
                ? theme.colorScheme.error
                : Colors.green,
          ),
        );
        ref.read(progressControllerProvider.notifier).clearMessages();
      }
    });

    return FallbackBackScope(
      fallbackLocation: '/lessons',
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => popOrGo(context, '/lessons')),
          title: const Text('Progress Belajar'),
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
        ),
        body: _buildBody(context, theme, state),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ThemeData theme,
    ProgressState state,
  ) {
    if (state.isLoading && state.progress == null) {
      return const LoadingView(message: 'Memuat progress...');
    }

    if (state.errorMessage != null && state.progress == null) {
      return ErrorView(
        message: state.errorMessage!,
        onRetry: () => ref
            .read(progressControllerProvider.notifier)
            .loadProgress(totalLessons: 10),
      );
    }

    final progress = state.progress;
    if (progress == null ||
        (progress.completedLessonIds.isEmpty &&
            progress.quizAttemptCount == 0)) {
      return _buildEmptyState(context, theme);
    }

    return RefreshIndicator(
      onRefresh: () => ref
          .read(progressControllerProvider.notifier)
          .loadProgress(totalLessons: 10),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildProgressRing(theme, progress),
          const SizedBox(height: 16),
          _buildStatusCard(theme, progress),
          const SizedBox(height: 16),
          _buildStatsGrid(theme, progress),
          const SizedBox(height: 20),
          Text(
            'Riwayat Quiz',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (state.quizHistory.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Belum ada riwayat quiz.',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
            )
          else
            ...state.quizHistory.reversed.map(
              (result) => _buildQuizHistoryCard(theme, result),
            ),
          const SizedBox(height: 24),
          _buildResetButton(context, theme, state),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.trending_up, size: 64, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              'Belum ada progress.',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Mulai belajar dari materi pertama.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => context.go('/lessons'),
              icon: const Icon(Icons.menu_book),
              label: const Text('Lihat Materi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressRing(ThemeData theme, ProgressModel progress) {
    final pct = progress.progressPercentage;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: pct / 100,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey.shade200,
                      color: pct >= 100
                          ? Colors.green
                          : theme.colorScheme.primary,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${pct.round()}%',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: pct >= 100
                              ? Colors.green
                              : theme.colorScheme.primary,
                        ),
                      ),
                      Text(
                        'selesai',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(ThemeData theme, ProgressModel progress) {
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              progress.progressPercentage >= 100
                  ? Icons.check_circle
                  : Icons.trending_up,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Belajar',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  Text(
                    progress.statusLabel,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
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

  Widget _buildStatsGrid(ThemeData theme, ProgressModel progress) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    Icons.check_circle_outline,
                    '${progress.completedLessonIds.length}',
                    'Materi Selesai',
                    theme.colorScheme.primary,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    Icons.menu_book,
                    '${progress.totalLessons}',
                    'Total Materi',
                    Colors.blueGrey,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    Icons.star,
                    '${progress.lastQuizScore}',
                    'Skor Terakhir',
                    Colors.amber.shade700,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    Icons.emoji_events,
                    '${progress.bestQuizScore}',
                    'Skor Terbaik',
                    Colors.orange.shade700,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    Icons.repeat,
                    '${progress.quizAttemptCount}',
                    'Percobaan Quiz',
                    Colors.teal,
                  ),
                ),
                const Expanded(child: SizedBox()),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildQuizHistoryCard(ThemeData theme, QuizResultModel result) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: result.isPassed
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                '${result.score}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: result.isPassed ? Colors.green : Colors.red,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${result.correctAnswers}/${result.totalQuestions} benar',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    result.createdAt,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: result.isPassed
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                result.isPassed ? 'Lulus' : 'Gagal',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: result.isPassed ? Colors.green : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResetButton(
    BuildContext context,
    ThemeData theme,
    ProgressState state,
  ) {
    return OutlinedButton.icon(
      onPressed: state.isResetting ? null : () => _showResetDialog(context),
      icon: state.isResetting
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.delete_outline),
      label: Text(state.isResetting ? 'Mereset...' : 'Reset Progress'),
      style: OutlinedButton.styleFrom(
        foregroundColor: theme.colorScheme.error,
        side: BorderSide(color: theme.colorScheme.error),
        minimumSize: const Size(double.infinity, 48),
      ),
    );
  }

  void _showResetDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Progress'),
        content: const Text(
          'Yakin ingin menghapus progress belajar?\n\n'
          'Semua data materi selesai, skor quiz, dan riwayat akan dihapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref.read(progressControllerProvider.notifier).resetProgress();
            },
            child: const Text('Reset', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
