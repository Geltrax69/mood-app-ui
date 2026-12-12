import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mood_app_ui/app.dart';
import 'package:mood_app_ui/theme.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(theme: MoodTheme.light(), home: const MoodApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('golden check-in', (tester) async {
    await pumpApp(tester);
    await expectLater(find.byType(MoodApp), matchesGoldenFile('goldens/checkin.png'));
  });

  testWidgets('golden home', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MoodApp), matchesGoldenFile('goldens/home.png'));
  });

  testWidgets('golden profile', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await expectLater(find.byType(MoodApp), matchesGoldenFile('goldens/profile.png'));
  });
}
