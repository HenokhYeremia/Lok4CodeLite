import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../auth/presentation/auth_controller.dart';
import 'notification_controller.dart';
import '../../shared/utils/navigation_guard.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(notificationControllerProvider.notifier).loadPreference();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(notificationControllerProvider);
    final authState = ref.watch(authControllerProvider);

    ref.listen<NotificationState>(notificationControllerProvider, (prev, next) {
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
        ref.read(notificationControllerProvider.notifier).clearMessages();
      }
    });

    return FallbackBackScope(
      fallbackLocation: '/lessons',
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => popOrGo(context, '/lessons')),
          title: const Text('Pengaturan'),
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildReminderCard(context, theme, state),
            const SizedBox(height: 16),
            _buildPermissionCard(context, theme, state),
            const SizedBox(height: 16),
            _buildTestNotificationCard(context, theme, state),
            const SizedBox(height: 16),
            _buildInfoCard(context, theme, authState),
            const SizedBox(height: 16),
            _buildLogoutButton(context, theme, authState),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildReminderCard(
    BuildContext context,
    ThemeData theme,
    NotificationState state,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Reminder Belajar',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Switch(
                  value: state.isReminderEnabled,
                  onChanged: state.isLoading
                      ? null
                      : (value) {
                          ref
                              .read(notificationControllerProvider.notifier)
                              .toggleReminder(value);
                        },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Aktifkan pengingat belajar agar kamu konsisten menyelesaikan materi.',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            if (state.isReminderEnabled)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Notifikasi harian akan dikirim setiap hari',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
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

  Widget _buildPermissionCard(
    BuildContext context,
    ThemeData theme,
    NotificationState state,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.security, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Izin Notifikasi',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  state.permissionGranted
                      ? Icons.check_circle
                      : Icons.info_outline,
                  size: 18,
                  color: state.permissionGranted ? Colors.green : Colors.orange,
                ),
                const SizedBox(width: 8),
                Text(
                  state.permissionGranted
                      ? 'Izin notifikasi aktif'
                      : 'Izin notifikasi belum diberikan',
                  style: TextStyle(
                    fontSize: 14,
                    color: state.permissionGranted
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
              ],
            ),
            if (!state.permissionGranted) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: state.isLoading
                      ? null
                      : () {
                          ref
                              .read(notificationControllerProvider.notifier)
                              .requestPermission();
                        },
                  icon: const Icon(Icons.notifications_none, size: 18),
                  label: const Text('Aktifkan Izin'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTestNotificationCard(
    BuildContext context,
    ThemeData theme,
    NotificationState state,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_none,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Test Notifikasi',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Kirim notifikasi uji coba untuk memastikan notifikasi berfungsi.',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: state.isLoading
                    ? null
                    : () {
                        ref
                            .read(notificationControllerProvider.notifier)
                            .showTestNotification();
                      },
                icon: state.isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.send, size: 18),
                label: const Text('Kirim Test Notification'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    ThemeData theme,
    AuthState authState,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Akun',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow('Nama', authState.user?.name ?? '-'),
            _buildInfoRow('Email', authState.user?.email ?? '-'),
            _buildInfoRow('Aplikasi', 'Lok4Code Mobile Lite'),
            _buildInfoRow('Versi', '1.0.0'),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(
    BuildContext context,
    ThemeData theme,
    AuthState authState,
  ) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () async {
          await ref.read(authControllerProvider.notifier).logout();
          if (context.mounted) context.go('/login');
        },
        icon: const Icon(Icons.logout),
        label: const Text('Logout'),
        style: OutlinedButton.styleFrom(
          foregroundColor: theme.colorScheme.error,
          side: BorderSide(color: theme.colorScheme.error),
          minimumSize: const Size(double.infinity, 48),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
