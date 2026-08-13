import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_detail_event.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_detail_state.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_event.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_state.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_event.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_state.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockMovieDetailBloc
    extends MockBloc<MovieDetailEvent, MovieDetailState>
    implements MovieDetailBloc {}

class MockMovieRecommendationsBloc
    extends MockBloc<MovieRecommendationsEvent, MovieRecommendationsState>
    implements MovieRecommendationsBloc {}

class MockWatchlistMovieStatusBloc
    extends MockBloc<WatchlistMovieStatusEvent, WatchlistMovieStatusState>
    implements WatchlistMovieStatusBloc {}

void main() {
  late MockMovieDetailBloc mockDetailBloc;
  late MockMovieRecommendationsBloc mockRecommendationsBloc;
  late MockWatchlistMovieStatusBloc mockWatchlistStatusBloc;

  setUp(() {
    mockDetailBloc = MockMovieDetailBloc();
    mockRecommendationsBloc = MockMovieRecommendationsBloc();
    mockWatchlistStatusBloc = MockWatchlistMovieStatusBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieDetailBloc>.value(value: mockDetailBloc),
        BlocProvider<MovieRecommendationsBloc>.value(value: mockRecommendationsBloc),
        BlocProvider<WatchlistMovieStatusBloc>.value(value: mockWatchlistStatusBloc),
      ],
      child: MaterialApp(
        home: body,
        routes: {
          '/detail': (context) => Scaffold(body: Text('Movie Detail')),
        },
      ),
    );
  }

  testWidgets(
      'Watchlist button should display add icon when movie not added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(MovieRecommendationsHasData(<Movie>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: false, message: ''));

    final watchlistButtonIcon = find.byIcon(Icons.add);

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display check icon when movie is added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(MovieRecommendationsHasData(<Movie>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: true, message: ''));

    final watchlistButtonIcon = find.byIcon(Icons.check);

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(MovieRecommendationsHasData(<Movie>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: false, message: ''));
    when(() => mockWatchlistStatusBloc.stream).thenAnswer(
      (_) => Stream.value(
        const WatchlistMovieStatusState(
            isAddedToWatchlist: true, message: 'Added to Watchlist'),
      ),
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton, warnIfMissed: false);
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(MovieRecommendationsHasData(<Movie>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: false, message: ''));
    when(() => mockWatchlistStatusBloc.stream).thenAnswer(
      (_) => Stream.value(
        const WatchlistMovieStatusState(
            isAddedToWatchlist: false, message: 'Failed'),
      ),
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton, warnIfMissed: false);
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });

  testWidgets(
      'Should display movie recommendations and trigger tap on recommendation item',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(MovieRecommendationsHasData([testMovie]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: false, message: ''));

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    final recommendationItem = find.byType(InkWell).first;
    await tester.tap(recommendationItem, warnIfMissed: false);
    await tester.pump();
  });

  testWidgets('Should display recommendation error when error state',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state)
        .thenReturn(MovieDetailHasData(testMovieDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(const MovieRecommendationsError('Error recommendations'));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistMovieStatusState(isAddedToWatchlist: false, message: ''));

    await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

    expect(find.text('Error recommendations'), findsOneWidget);
  });
}