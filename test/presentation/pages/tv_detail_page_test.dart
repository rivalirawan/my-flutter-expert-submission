import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_state.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_state.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_state.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockTvDetailBloc
    extends MockBloc<TvDetailEvent, TvDetailState>
    implements TvDetailBloc {}

class MockTvRecommendationsBloc
    extends MockBloc<TvRecommendationsEvent, TvRecommendationsState>
    implements TvRecommendationsBloc {}

class MockWatchlistTvStatusBloc
    extends MockBloc<WatchlistTvStatusEvent, WatchlistTvStatusState>
    implements WatchlistTvStatusBloc {}

void main() {
  late MockTvDetailBloc mockDetailBloc;
  late MockTvRecommendationsBloc mockRecommendationsBloc;
  late MockWatchlistTvStatusBloc mockWatchlistStatusBloc;

  setUp(() {
    mockDetailBloc = MockTvDetailBloc();
    mockRecommendationsBloc = MockTvRecommendationsBloc();
    mockWatchlistStatusBloc = MockWatchlistTvStatusBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TvDetailBloc>.value(value: mockDetailBloc),
        BlocProvider<TvRecommendationsBloc>.value(value: mockRecommendationsBloc),
        BlocProvider<WatchlistTvStatusBloc>.value(value: mockWatchlistStatusBloc),
      ],
      child: MaterialApp(
        home: body,
        routes: {
          '/detail-tv': (context) => Scaffold(body: Text('Tv Detail Page')),
        },
      ),
    );
  }

  testWidgets(
      'Watchlist button should display add icon when tv series not added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(TvRecommendationsHasData(<Tv>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: false, message: ''));

    final watchlistButtonIcon = find.byIcon(Icons.add);

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display check icon when tv series is added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(TvRecommendationsHasData(<Tv>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: true, message: ''));

    final watchlistButtonIcon = find.byIcon(Icons.check);

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(watchlistButtonIcon, findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(TvRecommendationsHasData(<Tv>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: false, message: ''));
    when(() => mockWatchlistStatusBloc.stream).thenAnswer(
      (_) => Stream.value(
        const WatchlistTvStatusState(
            isAddedToWatchlist: true, message: 'Added to Watchlist'),
      ),
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton, warnIfMissed: false);
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.text('Added to Watchlist'), findsOneWidget);
  });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(TvRecommendationsHasData(<Tv>[]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: false, message: ''));
    when(() => mockWatchlistStatusBloc.stream).thenAnswer(
      (_) => Stream.value(
        const WatchlistTvStatusState(
            isAddedToWatchlist: false, message: 'Failed'),
      ),
    );

    final watchlistButton = find.byType(FilledButton);

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(watchlistButton, warnIfMissed: false);
    await tester.pump();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Failed'), findsOneWidget);
  });

  testWidgets('Should display TV recommendations and seasons section',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(TvRecommendationsHasData([testTv]));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: false, message: ''));

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(find.text('Seasons'), findsOneWidget);
    expect(find.text('Season 1'), findsOneWidget);

    final recommendationItem = find.byType(InkWell).first;
    await tester.tap(recommendationItem, warnIfMissed: false);
    await tester.pump();
  });

  testWidgets('Should display recommendation error when error state',
      (WidgetTester tester) async {
    when(() => mockDetailBloc.state).thenReturn(TvDetailHasData(testTvDetail));
    when(() => mockRecommendationsBloc.state)
        .thenReturn(const TvRecommendationsError('Error recommendations'));
    when(() => mockWatchlistStatusBloc.state).thenReturn(
        const WatchlistTvStatusState(isAddedToWatchlist: false, message: ''));

    await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

    expect(find.text('Error recommendations'), findsOneWidget);
  });
}