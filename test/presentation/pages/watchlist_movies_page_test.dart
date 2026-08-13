import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/utils.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_event.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_state.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_state.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockWatchlistMoviesBloc
    extends MockBloc<WatchlistMoviesEvent, WatchlistMoviesState>
    implements WatchlistMoviesBloc {}

class MockWatchlistTvBloc
    extends MockBloc<WatchlistTvEvent, WatchlistTvState>
    implements WatchlistTvBloc {}

void main() {
  late MockWatchlistMoviesBloc mockMovieBloc;
  late MockWatchlistTvBloc mockTvBloc;

  setUp(() {
    mockMovieBloc = MockWatchlistMoviesBloc();
    mockTvBloc = MockWatchlistTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistMoviesBloc>.value(value: mockMovieBloc),
        BlocProvider<WatchlistTvBloc>.value(value: mockTvBloc),
      ],
      child: MaterialApp(
        home: body,
        navigatorObservers: [routeObserver],
        routes: {
          '/dummy': (context) => const Scaffold(body: Text('Dummy Page')),
        },
      ),
    );
  }

  testWidgets('Page should display ProgressIndicator when loading',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state).thenReturn(WatchlistMoviesLoading());
    when(() => mockTvBloc.state).thenReturn(WatchlistTvLoading());

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('Page should display ListView when data is loaded',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(WatchlistMoviesHasData([testWatchlistMovie]));
    when(() => mockTvBloc.state)
        .thenReturn(WatchlistTvHasData([testWatchlistTv]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Page should switch tabs when tapped',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(WatchlistMoviesHasData([testWatchlistMovie]));
    when(() => mockTvBloc.state)
        .thenReturn(WatchlistTvHasData([testWatchlistTv]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    final tvTab = find.text('TV Series');
    await tester.tap(tvTab);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('Page should display Empty text when movie data list is empty',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(WatchlistMoviesHasData(<Movie>[]));
    when(() => mockTvBloc.state).thenReturn(WatchlistTvHasData(<Tv>[]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    expect(find.text('Watchlist Movies is Empty'), findsOneWidget);
  });

  testWidgets('Page should display Empty text when TV Series list is empty',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(WatchlistMoviesHasData([testWatchlistMovie]));
    when(() => mockTvBloc.state).thenReturn(WatchlistTvHasData(<Tv>[]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    final tvTab = find.text('TV Series');
    await tester.tap(tvTab);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Watchlist TV Series is Empty'), findsOneWidget);
  });

  testWidgets('Page should display fallback Empty text when state is Empty',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state).thenReturn(WatchlistMoviesEmpty());
    when(() => mockTvBloc.state).thenReturn(WatchlistTvEmpty());

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    expect(find.text('Watchlist Movies is Empty'), findsOneWidget);

    final tvTab = find.text('TV Series');
    await tester.tap(tvTab);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Watchlist TV Series is Empty'), findsOneWidget);
  });

  testWidgets('Page should display Error message when error',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(const WatchlistMoviesError('Error message'));
    when(() => mockTvBloc.state)
        .thenReturn(const WatchlistTvError('Error message'));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    expect(find.byKey(const Key('error_message')), findsWidgets);
  });

  testWidgets('Page should trigger re-fetch when popped back (didPopNext)',
      (WidgetTester tester) async {
    when(() => mockMovieBloc.state)
        .thenReturn(WatchlistMoviesHasData([testWatchlistMovie]));
    when(() => mockTvBloc.state)
        .thenReturn(WatchlistTvHasData([testWatchlistTv]));

    await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

    tester.state<NavigatorState>(find.byType(Navigator)).pushNamed('/dummy');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    verify(() => mockMovieBloc.add(OnFetchWatchlistMovies())).called(greaterThanOrEqualTo(1));
    verify(() => mockTvBloc.add(OnFetchWatchlistTv())).called(greaterThanOrEqualTo(1));
  });
}