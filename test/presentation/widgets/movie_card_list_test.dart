import 'package:ditonton/presentation/widgets/movie_card_list.dart';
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
        '/detail': (context) => Scaffold(body: Text('Movie Detail')),
      },
    );
  }

  testWidgets('MovieCard should display movie title and overview, and trigger onTap',
      (WidgetTester tester) async {
    await tester.pumpWidget(makeTestableWidget(MovieCard(testMovie)));

    final titleFinder = find.text('Spider-Man');
    final overviewFinder = find.text(
        'After being bitten by a genetically altered spider, nerdy high school student Peter Parker is endowed with amazing powers to become the Amazing superhero known as Spider-Man.');

    expect(titleFinder, findsOneWidget);
    expect(overviewFinder, findsOneWidget);

    final inkWellFinder = find.byType(InkWell);
    await tester.tap(inkWellFinder);
    await tester.pump();
  });
}