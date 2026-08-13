import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_state.dart';
import 'package:ditonton/presentation/bloc/tv/popular/popular_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/popular/popular_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/popular/popular_tv_state.dart';
import 'package:ditonton/presentation/bloc/tv/top_rated/top_rated_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/top_rated/top_rated_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/top_rated/top_rated_tv_state.dart';
import 'package:ditonton/presentation/pages/home_tv_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockOnTheAirTvBloc
    extends MockBloc<OnTheAirTvEvent, OnTheAirTvState>
    implements OnTheAirTvBloc {}

class MockPopularTvBloc
    extends MockBloc<PopularTvEvent, PopularTvState>
    implements PopularTvBloc {}

class MockTopRatedTvBloc
    extends MockBloc<TopRatedTvEvent, TopRatedTvState>
    implements TopRatedTvBloc {}

void main() {
  late MockOnTheAirTvBloc mockOnTheAirBloc;
  late MockPopularTvBloc mockPopularBloc;
  late MockTopRatedTvBloc mockTopRatedBloc;

  setUp(() {
    mockOnTheAirBloc = MockOnTheAirTvBloc();
    mockPopularBloc = MockPopularTvBloc();
    mockTopRatedBloc = MockTopRatedTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<OnTheAirTvBloc>.value(value: mockOnTheAirBloc),
        BlocProvider<PopularTvBloc>.value(value: mockPopularBloc),
        BlocProvider<TopRatedTvBloc>.value(value: mockTopRatedBloc),
      ],
      child: MaterialApp(
        home: body,
        routes: {
          '/detail-tv': (context) => Scaffold(body: Text('Tv Detail Page')),
          '/popular-tv': (context) => Scaffold(body: Text('Popular Tv Page')),
          '/top-rated-tv': (context) => Scaffold(body: Text('Top Rated Tv Page')),
          '/search-tv': (context) => Scaffold(body: Text('Search Tv Page')),
          '/watchlist-movie': (context) => Scaffold(body: Text('Watchlist Page')),
          '/about': (context) => Scaffold(body: Text('About Page')),
          '/home': (context) => Scaffold(body: Text('Home Movie Page')),
        },
      ),
    );
  }

  testWidgets('Page should display progress indicators when loading',
      (WidgetTester tester) async {
    when(() => mockOnTheAirBloc.state).thenReturn(OnTheAirTvLoading());
    when(() => mockPopularBloc.state).thenReturn(PopularTvLoading());
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedTvLoading());

    final progressFinder = find.byType(CircularProgressIndicator);

    await tester.pumpWidget(makeTestableWidget(HomeTvPage()));

    expect(progressFinder, findsNWidgets(3));
  });

  testWidgets('Page should display TvList when data is loaded',
      (WidgetTester tester) async {
    when(() => mockOnTheAirBloc.state).thenReturn(OnTheAirTvHasData([testTv]));
    when(() => mockPopularBloc.state).thenReturn(PopularTvHasData([testTv]));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedTvHasData([testTv]));

    final listViewFinder = find.byType(ListView);

    await tester.pumpWidget(makeTestableWidget(HomeTvPage()));

    expect(listViewFinder, findsNWidgets(3));
  });

  testWidgets('Page should display Failed text when error',
      (WidgetTester tester) async {
    when(() => mockOnTheAirBloc.state).thenReturn(OnTheAirTvError('Failed'));
    when(() => mockPopularBloc.state).thenReturn(PopularTvError('Failed'));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedTvError('Failed'));

    await tester.pumpWidget(makeTestableWidget(HomeTvPage()));

    expect(find.text('Failed'), findsNWidgets(3));
  });

  testWidgets('Search button should trigger navigation',
      (WidgetTester tester) async {
    when(() => mockOnTheAirBloc.state).thenReturn(OnTheAirTvHasData([testTv]));
    when(() => mockPopularBloc.state).thenReturn(PopularTvHasData([testTv]));
    when(() => mockTopRatedBloc.state).thenReturn(TopRatedTvHasData([testTv]));

    await tester.pumpWidget(makeTestableWidget(HomeTvPage()));

    final searchButton = find.byIcon(Icons.search);
    await tester.tap(searchButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  });
}