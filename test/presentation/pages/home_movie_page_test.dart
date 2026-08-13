import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/presentation/bloc/movie/now_playing/now_playing_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/now_playing/now_playing_movies_event.dart';
import 'package:ditonton/presentation/bloc/movie/now_playing/now_playing_movies_state.dart';
import 'package:ditonton/presentation/bloc/movie/popular/popular_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/popular/popular_movies_event.dart';
import 'package:ditonton/presentation/bloc/movie/popular/popular_movies_state.dart';
import 'package:ditonton/presentation/bloc/movie/top_rated/top_rated_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/top_rated/top_rated_movies_event.dart';
import 'package:ditonton/presentation/bloc/movie/top_rated/top_rated_movies_state.dart';
import 'package:ditonton/presentation/pages/home_movie_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockNowPlayingMoviesBloc
    extends MockBloc<NowPlayingMoviesEvent, NowPlayingMoviesState>
    implements NowPlayingMoviesBloc {}

class MockPopularMoviesBloc
    extends MockBloc<PopularMoviesEvent, PopularMoviesState>
    implements PopularMoviesBloc {}

class MockTopRatedMoviesBloc
    extends MockBloc<TopRatedMoviesEvent, TopRatedMoviesState>
    implements TopRatedMoviesBloc {}

void main() {
  late MockNowPlayingMoviesBloc mockNowPlayingBloc;
  late MockPopularMoviesBloc mockPopularBloc;
  late MockTopRatedMoviesBloc mockTopRatedBloc;

  setUp(() {
    mockNowPlayingBloc = MockNowPlayingMoviesBloc();
    mockPopularBloc = MockPopularMoviesBloc();
    mockTopRatedBloc = MockTopRatedMoviesBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NowPlayingMoviesBloc>.value(value: mockNowPlayingBloc),
        BlocProvider<PopularMoviesBloc>.value(value: mockPopularBloc),
        BlocProvider<TopRatedMoviesBloc>.value(value: mockTopRatedBloc),
      ],
      child: MaterialApp(
        home: body,
        routes: {
          '/detail': (context) => Scaffold(body: Text('Movie Detail Page')),
          '/popular-movie': (context) => Scaffold(body: Text('Popular Movies Page')),
          '/top-rated-movie': (context) => Scaffold(body: Text('Top Rated Movies Page')),
          '/search': (context) => Scaffold(body: Text('Search Page')),
          '/watchlist-movie': (context) => Scaffold(body: Text('Watchlist Page')),
          '/about': (context) => Scaffold(body: Text('About Page')),
          '/tv': (context) => Scaffold(body: Text('Home Tv Page')),
        },
      ),
    );
  }

  testWidgets('Page should display progress indicators when loading',
      (WidgetTester tester) async {
    when(() => mockNowPlayingBloc.state).thenReturn(NowPlayingMoviesLoading());
    when(() => mockPopularBloc.state).thenReturn(PopularMoviesLoading());
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedMoviesLoading());

    final progressFinder = find.byType(CircularProgressIndicator);

    await tester.pumpWidget(makeTestableWidget(HomeMoviePage()));

    expect(progressFinder, findsNWidgets(3));
  });

  testWidgets('Page should display MovieList when data is loaded',
      (WidgetTester tester) async {
    when(() => mockNowPlayingBloc.state).thenReturn(NowPlayingMoviesHasData([testMovie]));
    when(() => mockPopularBloc.state).thenReturn(PopularMoviesHasData([testMovie]));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedMoviesHasData([testMovie]));

    final listViewFinder = find.byType(ListView);

    await tester.pumpWidget(makeTestableWidget(HomeMoviePage()));

    expect(listViewFinder, findsNWidgets(3));
  });

  testWidgets('Page should display Failed text when error',
      (WidgetTester tester) async {
    when(() => mockNowPlayingBloc.state).thenReturn(NowPlayingMoviesError('Failed'));
    when(() => mockPopularBloc.state).thenReturn(PopularMoviesError('Failed'));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedMoviesError('Failed'));

    await tester.pumpWidget(makeTestableWidget(HomeMoviePage()));

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('Search button should trigger navigation',
      (WidgetTester tester) async {
    when(() => mockNowPlayingBloc.state).thenReturn(NowPlayingMoviesHasData([testMovie]));
    when(() => mockPopularBloc.state).thenReturn(PopularMoviesHasData([testMovie]));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedMoviesHasData([testMovie]));

    await tester.pumpWidget(makeTestableWidget(HomeMoviePage()));

    final searchButton = find.byIcon(Icons.search);
    await tester.tap(searchButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  });
}