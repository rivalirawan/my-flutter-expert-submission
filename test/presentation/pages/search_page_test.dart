import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/presentation/bloc/movie/search/movie_search_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/search/movie_search_event.dart';
import 'package:ditonton/presentation/bloc/movie/search/movie_search_state.dart';
import 'package:ditonton/presentation/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockMovieSearchBloc
    extends MockBloc<MovieSearchEvent, MovieSearchState>
    implements MovieSearchBloc {}

void main() {
  late MockMovieSearchBloc mockBloc;

  setUp(() {
    mockBloc = MockMovieSearchBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<MovieSearchBloc>.value(
      value: mockBloc,
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should display progress bar when loading',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(MovieSearchLoading());

    final progressFinder = find.byType(CircularProgressIndicator);

    await tester.pumpWidget(makeTestableWidget(const SearchPage()));

    expect(progressFinder, findsOneWidget);
  });

  testWidgets('Page should display ListView when data is loaded',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(MovieSearchHasData([testMovie]));

    final listViewFinder = find.byType(ListView);

    await tester.pumpWidget(makeTestableWidget(const SearchPage()));

    expect(listViewFinder, findsOneWidget);
  });

  testWidgets('Page should display text message when Error',
      (WidgetTester tester) async {
    when(() => mockBloc.state)
        .thenReturn(const MovieSearchError('Error message'));

    await tester.pumpWidget(makeTestableWidget(const SearchPage()));

    expect(find.text('Error message'), findsOneWidget);
  });

  testWidgets('Page should display empty Container when empty state',
      (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(MovieSearchEmpty());

    await tester.pumpWidget(makeTestableWidget(const SearchPage()));

    final containerFinder = find.byType(Container);

    expect(containerFinder, findsWidgets);
  });

  testWidgets('Should trigger search onChanged', (WidgetTester tester) async {
    when(() => mockBloc.state).thenReturn(MovieSearchHasData([testMovie]));

    await tester.pumpWidget(makeTestableWidget(const SearchPage()));

    final textField = find.byType(TextField);
    await tester.enterText(textField, 'spiderman');
    await tester.pump();

    verify(() => mockBloc.add(const OnQueryChanged('spiderman'))).called(1);
  });
}