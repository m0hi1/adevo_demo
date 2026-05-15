import 'package:adevo_learning/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Adevo demo opens role selection', (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const AdevoLearningApp());
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('ADEVO · HOSPITALITY AI'), findsOneWidget);
    expect(find.text('ADEVO'), findsOneWidget);
    expect(find.text('TRAINING'), findsOneWidget);
    expect(find.text('Manager'), findsOneWidget);
    expect(find.text('Staff'), findsOneWidget);
  });
}
