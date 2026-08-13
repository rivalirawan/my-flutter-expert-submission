import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget makeTestableWidget(Widget body) {
    return MaterialApp(
      home: body,
    );
  }

  testWidgets('AboutPage should display logo and back button',
      (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(AboutPage()));

    final imageFinder = find.byType(Image);
    final backButtonFinder = find.byIcon(Icons.arrow_back);

    expect(imageFinder, findsOneWidget);
    expect(backButtonFinder, findsOneWidget);
  });
}