import 'package:child/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> createParentPin(WidgetTester tester, String pin) async {
    for (final digit in pin.split('')) {
      await tester.tap(
        find
            .descendant(of: find.byType(Dialog), matching: find.text(digit))
            .first,
      );
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(find.text('Devam Et'));
    await tester.tap(find.text('Devam Et'));
    await tester.pumpAndSettle();

    for (final digit in pin.split('')) {
      await tester.tap(
        find
            .descendant(of: find.byType(Dialog), matching: find.text(digit))
            .first,
      );
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(find.text('Kaydet'));
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
  }

  Future<void> verifyParentPin(WidgetTester tester, String pin) async {
    for (final digit in pin.split('')) {
      await tester.tap(
        find
            .descendant(of: find.byType(Dialog), matching: find.text(digit))
            .first,
      );
      await tester.pumpAndSettle();
    }
    await tester.ensureVisible(find.text('Doğrula'));
    await tester.tap(find.text('Doğrula'));
    await tester.pumpAndSettle();
  }

  testWidgets('Uswa Cocuk opens entry choice', (tester) async {
    await tester.pumpWidget(const MinikSayeApp());
    await tester.pumpAndSettle();

    expect(find.text('Uswa Çocuk'), findsOneWidget);
    expect(find.text('Uswa Hafız'), findsOneWidget);
    expect(find.text('Ebeveyn'), findsOneWidget);
  });

  testWidgets('Parent entry shows empty student state before setup', (
    tester,
  ) async {
    await tester.pumpWidget(const MinikSayeApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ebeveyn'));
    await tester.tap(find.text('Ebeveyn'));
    await tester.pumpAndSettle();
    await createParentPin(tester, '1234');

    expect(find.text('Henüz öğrenci yok'), findsOneWidget);
  });

  testWidgets('Parent entry asks existing pin after initial setup', (
    tester,
  ) async {
    await tester.pumpWidget(const MinikSayeApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ebeveyn'));
    await tester.tap(find.text('Ebeveyn'));
    await tester.pumpAndSettle();
    await createParentPin(tester, '1234');

    await tester.tap(find.byIcon(Icons.arrow_back_rounded).first);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ebeveyn'));
    await tester.tap(find.text('Ebeveyn'));
    await tester.pumpAndSettle();

    expect(find.text('Güvenlik Girişi'), findsOneWidget);
    await verifyParentPin(tester, '1234');
    expect(find.text('Henüz öğrenci yok'), findsOneWidget);
  });

  testWidgets('Hafiz entry starts with clean learner setup state', (
    tester,
  ) async {
    await tester.pumpWidget(const MinikSayeApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Uswa Hafız'));
    await tester.tap(find.text('Uswa Hafız'));
    await tester.pumpAndSettle();

    expect(find.text('Hafız Öğrencileri'), findsOneWidget);
    expect(find.text('Öğrenci Ekle'), findsOneWidget);
  });

  testWidgets('Letter drawing board records strokes on drag', (tester) async {
    List<List<Offset>> strokes = <List<Offset>>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LetterDrawingBoard(
            letter: letters.first,
            strokes: strokes,
            onChanged: (next) {
              strokes = next;
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final board = find.byType(LetterDrawingBoard);
    final gesture = await tester.startGesture(tester.getCenter(board));
    await gesture.moveBy(const Offset(24, 24));
    await gesture.up();
    await tester.pump();

    expect(strokes, isNotEmpty);
    expect(strokes.first, isNotEmpty);
  });

  testWidgets('Parent panel opens with live child student after onboarding', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 1366);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MinikSayeApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Uswa Çocuk'));
    await tester.tap(find.text('Uswa Çocuk'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Devam Et'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Devam Et'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Devam Et'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Berra');
    await tester.tap(find.text('Devam Et'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yolculuğa Başla'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Veli Paneli'));
    await tester.tap(find.text('Veli Paneli'));
    await tester.pumpAndSettle();
    await createParentPin(tester, '1234');

    expect(find.text('Berra'), findsOneWidget);
    await tester.ensureVisible(find.text('Berra'));
    await tester.tap(find.text('Berra'));
    await tester.pumpAndSettle();

    expect(find.text('Berra Paneli'), findsOneWidget);
    expect(find.text('Yakın Takip'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.ensureVisible(find.text('Raporlar'));
    await tester.tap(find.text('Raporlar'));
    await tester.pumpAndSettle();

    expect(find.text('Gelişim Raporu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Parent panel opens with live hafiz student after adding learner',
    (tester) async {
      tester.view.physicalSize = const Size(1024, 1366);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const MinikSayeApp());
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Uswa Hafız'));
      await tester.tap(find.text('Uswa Hafız'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Öğrenci Ekle'));
      await tester.tap(find.text('Öğrenci Ekle'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, 'Yusuf');
      await tester.ensureVisible(find.text('Ekle'));
      await tester.tap(find.text('Ekle'));
      await tester.pumpAndSettle();

      expect(find.text('Yusuf'), findsWidgets);

      await tester.ensureVisible(find.text('Ebeveyn'));
      await tester.tap(find.text('Ebeveyn'));
      await tester.pumpAndSettle();
      await createParentPin(tester, '1234');

      await tester.ensureVisible(find.text('Yusuf'));
      await tester.tap(find.text('Yusuf').last);
      await tester.pumpAndSettle();

      expect(find.text('Yusuf Paneli'), findsOneWidget);
      expect(find.text('Hafız Moduna Geç'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
