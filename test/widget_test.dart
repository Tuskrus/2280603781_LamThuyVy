import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:bt_week3/main.dart';

void main() {
  testWidgets('Profile screen renders without overflow', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());

    expect(find.text('Alex Rivers'), findsOneWidget);
    expect(find.text('Featured Projects'), findsOneWidget);
    expect(find.text('+81 (90) 1234-5678'), findsOneWidget);
  });
}
