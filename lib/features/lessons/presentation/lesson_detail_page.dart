import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/lesson_model.dart';
import '../../lessons/presentation/lessons_controller.dart';
import '../../progress/presentation/progress_controller.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/utils/navigation_guard.dart';

class LessonDetailPage extends ConsumerWidget {
  final int lessonId;

  const LessonDetailPage({super.key, required this.lessonId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final lessonsState = ref.watch(lessonsControllerProvider);
    final progressState = ref.watch(progressControllerProvider);
    final lesson = lessonsState.lessons
        .where((l) => l.id == lessonId)
        .firstOrNull;

    if (lesson == null) {
      return FallbackBackScope(
        fallbackLocation: '/lessons',
        child: Scaffold(
          appBar: AppBar(
            leading: BackButton(onPressed: () => popOrGo(context, '/lessons')),
            title: const Text('Detail Materi'),
          ),
          body: const ErrorView(message: 'Materi tidak ditemukan.'),
        ),
      );
    }

    final isCompleted =
        progressState.progress?.completedLessonIds.contains(lessonId) ?? false;

    ref.listen<ProgressState>(progressControllerProvider, (prev, next) {
      final msg = next.successMessage;
      if (msg != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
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
          title: const Text('Detail Materi'),
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildHeaderCard(context, theme, lesson, isCompleted),
            const SizedBox(height: 16),
            _buildContentCard(context, theme, lesson),
            const SizedBox(height: 16),
            _buildActionButtons(context, theme, lessonId, isCompleted, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    ThemeData theme,
    LessonModel lesson,
    bool isCompleted,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    lesson.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (isCompleted)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 14,
                          color: Colors.green.shade700,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Selesai',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildInfoChip(
                  Icons.signal_cellular_alt,
                  lesson.level,
                  theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                _buildInfoChip(
                  Icons.access_time,
                  '${lesson.estimatedMinutes} menit',
                  Colors.grey.shade600,
                ),
              ],
            ),
            if (lesson.tags.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: lesson.tags.map((tag) {
                  return Chip(
                    label: Text(tag, style: const TextStyle(fontSize: 12)),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    backgroundColor: theme.colorScheme.secondaryContainer,
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildContentCard(
    BuildContext context,
    ThemeData theme,
    LessonModel lesson,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Konten Materi',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              lesson.content,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.6,
                color: Colors.grey.shade800,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    ThemeData theme,
    int lessonId,
    bool isCompleted,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        AppButton(
          label: isCompleted ? 'Sudah Selesai' : 'Tandai Selesai',
          onPressed: isCompleted
              ? null
              : () {
                  ref
                      .read(progressControllerProvider.notifier)
                      .markLessonCompleted(
                        lessonId: lessonId,
                        totalLessons: 10,
                      );
                },
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => context.push('/quiz'),
          icon: const Icon(Icons.quiz_outlined),
          label: const Text('Mulai Quiz'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () => context.push('/progress'),
          child: const Text('Lihat Progress Belajar'),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => popOrGo(context, '/lessons'),
          child: const Text('Kembali ke daftar materi'),
        ),
      ],
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 13, color: color)),
      ],
    );
  }
}
