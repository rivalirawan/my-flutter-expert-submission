import 'package:ditonton/presentation/widgets/tv_card_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  Widget makeTestableWidget(Widget body) {
    return MaterialApp(
      home: Scaffold(
        body: body,
      ),
      routes: {
        '/detail-tv': (context) => Scaffold(body: Text('TV Detail')),
      },
    );
  }

  testWidgets('TvCardList should display tv name and overview, and trigger onTap',
      (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(TvCardList(testTv)));

    final nameFinder = find.text('Name');
    final overviewFinder = find.text('Overview');

    expect(nameFinder, findsOneWidget);
    expect(overviewFinder, findsOneWidget);

    final inkWellFinder = find.byType(InkWell);
    await tester.tap(inkWellFinder);
    await tester.pump();
  });
}