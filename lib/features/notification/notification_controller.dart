import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/local_storage_service.dart';
import 'notification_service.dart';

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

class NotificationState {
  final bool isReminderEnabled;
  final bool isLoading;
  final bool permissionGranted;
  final String? errorMessage;
  final String? successMessage;

  const NotificationState({
    this.isReminderEnabled = false,
    this.isLoading = false,
    this.permissionGranted = false,
    this.errorMessage,
    this.successMessage,
  });

  NotificationState copyWith({
    bool? isReminderEnabled,
    bool? isLoading,
    bool? permissionGranted,
    String? errorMessage,
    String? successMessage,
  }) => NotificationState(
    isReminderEnabled: isReminderEnabled ?? this.isReminderEnabled,
    isLoading: isLoading ?? this.isLoading,
    permissionGranted: permissionGranted ?? this.permissionGranted,
    errorMessage: errorMessage,
    successMessage: successMessage,
  );
}

class NotificationController extends StateNotifier<NotificationState> {
  final NotificationService _service;
  final LocalStorageService _storage;

  NotificationController(this._service, this._storage)
    : super(const NotificationState());

  Future<void> loadPreference() async {
    final enabled = _storage.get<bool>(AppConstants.reminderKey) ?? false;
    final permissionGranted = await _service.isPermissionGranted;
    state = NotificationState(
      isReminderEnabled: enabled,
      permissionGranted: permissionGranted,
    );
  }

  Future<void> requestPermission() async {
    state = state.copyWith(isLoading: true);
    final granted = await _service.requestPermission();
    state = state.copyWith(
      isLoading: false,
      permissionGranted: granted,
      successMessage: granted
          ? 'Izin notifikasi diberikan.'
          : 'Izin notifikasi ditolak.',
    );
  }

  Future<void> toggleReminder(bool value) async {
    state = state.copyWith(isLoading: true);
    try {
      await _storage.put(AppConstants.reminderKey, value);
      if (value) {
        await _service.scheduleDailyReminder();
      } else {
        await _service.cancelReminder();
      }
      state = state.copyWith(
        isReminderEnabled: value,
        isLoading: false,
        successMessage: value
            ? 'Reminder belajar berhasil diaktifkan.'
            : 'Reminder belajar berhasil dimatikan.',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Gagal mengubah pengaturan reminder.',
      );
    }
  }

  Future<void> showTestNotification() async {
    state = state.copyWith(isLoading: true);
    try {
      await _service.showTestNotification();
      state = state.copyWith(
        isLoading: false,
        successMessage: 'Notifikasi test terkirim!',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Gagal menampilkan notifikasi.',
      );
    }
  }

  void clearMessages() {
    state = state.copyWith(errorMessage: null, successMessage: null);
  }
}

final notificationControllerProvider =
    StateNotifierProvider<NotificationController, NotificationState>((ref) {
      return NotificationController(
        ref.read(notificationServiceProvider),
        LocalStorageService(),
      );
    });
