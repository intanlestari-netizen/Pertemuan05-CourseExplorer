import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan_05_course_explorer/main.dart';

void main() {
  testWidgets('stage tabs show both lab content and student identity', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CourseExplorerApp());

    expect(find.textContaining('Container(width: 500)'), findsOneWidget);
    expect(
      find.textContaining('Ni Kadek Intan Lestari Dewi'),
      findsAtLeastNWidgets(2),
    );
    expect(find.textContaining('2415051057'), findsAtLeastNWidgets(2));

    await tester.tap(find.text('Tahap 2: MediaQuery'));
    await tester.pumpAndSettle();

    expect(find.text('Informasi layar'), findsOneWidget);
    expect(find.text('Compact'), findsOneWidget);
    expect(tester.takeException(), isNull);

    tester.view.physicalSize = const Size(900, 844);
    await tester.pumpAndSettle();

    expect(find.text('Wide'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Tahap 1: Layout'));
    await tester.pumpAndSettle();

    expect(find.text('Fits'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
