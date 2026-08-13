import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_event.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_state.dart';
import 'package:ditonton/presentation/pages/search_tv_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockTvSearchBloc
    extends MockBloc<TvSearchEvent, TvSearchState>
    implements TvSearchBloc {}

void main() {
  late MockTvSearchBloc mockBloc;

  setUp(() {
    mockBloc = MockTvSearchBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<TvSearchBloc>.value(
      value: mockBloc,
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should display progress bar when loading',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(TvSearchLoading());

    final progressFinder = find.byType(CircularProgressIndicator);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(progressFinder, findsOneWidget);
  });

  testWidgets('Page should display ListView when data is loaded',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(TvSearchHasData([testTv]));

    final listViewFinder = find.byType(ListView);

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(listViewFinder, findsOneWidget);
  });

  testWidgets('Page should display text message when Error',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(const TvSearchError('Error message'));

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('Page should display empty Container when empty state',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(TvSearchEmpty());

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    final containerFinder = find.byType(Container);

    expect(containerFinder, findsWidgets);
  });

  testWidgets('Should trigger search onChanged', (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(TvSearchHasData([testTv]));

    await tester.pumpWidget(makeTestableWidget(const SearchTvPage()));

    final textField = find.byType(TextField);
    await tester.enterText(textField, 'game of thrones');
    await tester.pump();

    verify(() => mockBloc.add(const OnTvQueryChanged('game of thrones'))).called(1);
  });
}