import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../lessons/domain/lesson_model.dart';
import '../../lessons/presentation/lessons_controller.dart';
import '../../lessons/presentation/widgets/lesson_card.dart';
import '../../../shared/widgets/loading_view.dart';
import '../../../shared/widgets/error_view.dart';
import '../../../shared/widgets/empty_view.dart';
import '../../progress/presentation/progress_controller.dart';
import '../../../shared/utils/navigation_guard.dart';

class LessonsPage extends ConsumerStatefulWidget {
  const LessonsPage({super.key});

  @override
  ConsumerState<LessonsPage> createState() => _LessonsPageState();
}

class _LessonsPageState extends ConsumerState<LessonsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(lessonsControllerProvider.notifier).loadLessons();
      ref
          .read(progressControllerProvider.notifier)
          .loadProgress(totalLessons: 10);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = ref.watch(authControllerProvider);
    final lessonsState = ref.watch(lessonsControllerProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) confirmAndExitApp(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Lok4Code'),
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.bar_chart),
              tooltip: 'Progress',
              onPressed: () => context.push('/progress'),
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: 'Pengaturan',
              onPressed: () => context.push('/settings'),
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Logout',
              onPressed: () => _onLogout(context),
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () =>
              ref.read(lessonsControllerProvider.notifier).refreshLessons(),
          child: _buildBody(context, theme, authState, lessonsState),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    ThemeData theme,
    AuthState authState,
    LessonsState lessonsState,
  ) {
    if (lessonsState.isLoading && lessonsState.lessons.isEmpty) {
      return const LoadingView(message: 'Memuat materi...');
    }

    if (lessonsState.errorMessage != null && lessonsState.lessons.isEmpty) {
      return ErrorView(
        message: lessonsState.errorMessage!,
        onRetry: () =>
            ref.read(lessonsControllerProvider.notifier).loadLessons(),
      );
    }

    if (!lessonsState.isLoading && lessonsState.lessons.isEmpty) {
      return const EmptyView(
        message: 'Belum ada materi tersedia.',
        icon: Icons.menu_book_outlined,
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildGreeting(theme, authState),
        const SizedBox(height: 8),
        _buildInfoCard(theme),
        const SizedBox(height: 12),
        _buildQuizBanner(theme),
        const SizedBox(height: 20),
        Text(
          'Materi Belajar',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Pilih materi untuk memulai belajar',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 12),
        if (lessonsState.isFromCache) _buildCacheBanner(theme),
        ...lessonsState.lessons.map(
          (lesson) =>
              LessonCard(lesson: lesson, onTap: () => _openDetail(lesson)),
        ),
      ],
    );
  }

  Widget _buildGreeting(ThemeData theme, AuthState authState) {
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: theme.colorScheme.primary,
              child: Text(
                (authState.user?.name ?? 'U')[0].toUpperCase(),
                style: TextStyle(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Halo, ${authState.user?.name ?? 'Pengguna'}!',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Semangat belajar hari ini',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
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

  Widget _buildInfoCard(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.lightbulb_outline, color: theme.colorScheme.tertiary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Belajar coding dasar dari materi singkat dan quiz interaktif.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizBanner(ThemeData theme) {
    return Card(
      color: theme.colorScheme.secondaryContainer,
      child: ListTile(
        leading: Icon(Icons.quiz_outlined, color: theme.colorScheme.secondary),
        title: const Text(
          'Uji pemahamanmu',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: const Text('Kerjakan quiz dasar coding sekarang'),
        trailing: ElevatedButton(
          onPressed: () => context.push('/quiz'),
          child: const Text('Mulai'),
        ),
      ),
    );
  }

  Widget _buildCacheBanner(ThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Row(
        children: [
          Icon(Icons.wifi_off, size: 18, color: Colors.orange.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Menampilkan data tersimpan karena API tidak dapat diakses.',
              style: TextStyle(fontSize: 12, color: Colors.orange.shade800),
            ),
          ),
        ],
      ),
    );
  }

  void _openDetail(LessonModel lesson) {
    context.push('/lessons/${lesson.id}');
  }

  void _onLogout(BuildContext context) async {
    await ref.read(authControllerProvider.notifier).logout();
    if (context.mounted) {
      context.go('/login');
    }
  }
}
