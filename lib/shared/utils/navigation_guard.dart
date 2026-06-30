import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

Future<bool> showExitAppConfirmation(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Keluar dari aplikasi?'),
          content: const Text(
            'Apakah Anda yakin ingin menutup Lok4Code Mobile Lite?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Keluar'),
            ),
          ],
        ),
      ) ??
      false;
}

Future<void> confirmAndExitApp(BuildContext context) async {
  final shouldExit = await showExitAppConfirmation(context);
  if (shouldExit) {
    await SystemNavigator.pop();
  }
}

Future<bool> showExitQuizConfirmation(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Keluar dari quiz?'),
          content: const Text(
            'Jawaban pada percobaan ini akan dibatalkan. Saat quiz dibuka '
            'kembali, pengerjaan dimulai dari awal.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Lanjutkan Quiz'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Keluar & Ulang dari Awal'),
            ),
          ],
        ),
      ) ??
      false;
}

void popOrGo(BuildContext context, String fallbackLocation) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(fallbackLocation);
  }
}

class FallbackBackScope extends StatelessWidget {
  final String fallbackLocation;
  final Widget child;

  const FallbackBackScope({
    super.key,
    required this.fallbackLocation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: context.canPop(),
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) context.go(fallbackLocation);
      },
      child: child,
    );
  }
}
