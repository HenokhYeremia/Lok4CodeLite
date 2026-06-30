import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lok4code_mobile_lite/app/theme.dart';
import 'package:lok4code_mobile_lite/shared/utils/navigation_guard.dart';
import 'package:lok4code_mobile_lite/shared/widgets/app_button.dart';

void main() {
  testWidgets('quiz banner fits on a phone-sized screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SizedBox(
            width: 393,
            child: Card(
              child: ListTile(
                leading: Icon(Icons.quiz_outlined),
                title: Text('Uji pemahamanmu'),
                subtitle: Text('Kerjakan quiz dasar coding sekarang'),
                trailing: ElevatedButton(onPressed: null, child: Text('Mulai')),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('AppButton remains full width', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: SizedBox(width: 320, child: AppButton(label: 'Daftar')),
        ),
      ),
    );

    expect(tester.getSize(find.byType(ElevatedButton)).width, 320);
  });

  testWidgets('quiz exit dialog keeps the attempt when user continues', (
    tester,
  ) async {
    bool? result;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () async {
                result = await showExitQuizConfirmation(context);
              },
              child: const Text('Buka Dialog'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka Dialog'));
    await tester.pumpAndSettle();

    expect(find.text('Keluar dari quiz?'), findsOneWidget);
    expect(find.text('Lanjutkan Quiz'), findsOneWidget);

    await tester.tap(find.text('Lanjutkan Quiz'));
    await tester.pumpAndSettle();

    expect(result, isFalse);
    expect(find.text('Keluar dari quiz?'), findsNothing);
  });

  testWidgets('quiz exit dialog confirms restart from the beginning', (
    tester,
  ) async {
    bool? result;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () async {
                result = await showExitQuizConfirmation(context);
              },
              child: const Text('Buka Dialog'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Buka Dialog'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keluar & Ulang dari Awal'));
    await tester.pumpAndSettle();

    expect(result, isTrue);
    expect(find.text('Keluar dari quiz?'), findsNothing);
  });
}
