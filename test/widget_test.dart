import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mood_app_ui/app.dart';
import 'package:mood_app_ui/theme.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester, {Size size = const Size(390, 844)}) async {
    tester.view.physicalSize = Size(size.width * 3, size.height * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(theme: MoodTheme.light(), home: const MoodApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('check-in shows How do you feel today, Happy selected', (tester) async {
    await pumpApp(tester);
    expect(find.textContaining('How do you'), findsOneWidget);
    expect(find.text('Happy'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('picking Calm then Next shows What is worrying you', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Calm'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.textContaining('worrying you'), findsOneWidget);
    expect(find.text('Anxiety'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('completing check-in opens Hello, Paul home', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Hello, Paul'), findsOneWidget);
    expect(find.textContaining('Emotional'), findsOneWidget);
    expect(find.text('Morning Gratitude'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile tab shows Paul Wilson, week chart and quote', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Paul Wilson'), findsOneWidget);
    expect(find.text('Your week'), findsOneWidget);
    expect(find.textContaining('Every day is a new opportunity'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no overflow at 320px on check-in or home', (tester) async {
    await pumpApp(tester, size: const Size(320, 568));
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
