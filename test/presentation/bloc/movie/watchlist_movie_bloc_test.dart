import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_event.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movies_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_objects.dart';

class MockGetWatchlistMovies extends Mock implements GetWatchlistMovies {}

void main() {
  late WatchlistMoviesBloc bloc;
  late MockGetWatchlistMovies mockGetWatchlistMovies;

  setUp(() {
    mockGetWatchlistMovies = MockGetWatchlistMovies();
    bloc = WatchlistMoviesBloc(mockGetWatchlistMovies);
  });

  group('WatchlistMoviesBloc State & Event Equatable', () {
    test('Event and State props should be correct', () {
      expect(OnFetchWatchlistMovies().props, []);
      expect(WatchlistMoviesEmpty().props, []);
      expect(WatchlistMoviesLoading().props, []);
      expect(WatchlistMoviesHasData([testWatchlistMovie]).props, [
        [testWatchlistMovie]
      ]);
      expect(const WatchlistMoviesError('Error').props, ['Error']);
    });
  });

  test('initial state should be empty', () {
    expect(bloc.state, WatchlistMoviesEmpty());
  });

  blocTest<WatchlistMoviesBloc, WatchlistMoviesState>(
    'should emit [Loading, HasData] when watchlist data is gotten successfully',
    build: () {
      when(() => mockGetWatchlistMovies.execute())
          .thenAnswer((_) async => Right([testWatchlistMovie]));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchWatchlistMovies()),
    expect: () => [
      WatchlistMoviesLoading(),
      WatchlistMoviesHasData([testWatchlistMovie]),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchlistMovies.execute());
    },
  );

  blocTest<WatchlistMoviesBloc, WatchlistMoviesState>(
    'should emit [Loading, Error] when getting watchlist data fails',
    build: () {
      when(() => mockGetWatchlistMovies.execute()).thenAnswer(
          (_) async => const Left(DatabaseFailure("Can't get data")));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchWatchlistMovies()),
    expect: () => [
      WatchlistMoviesLoading(),
      const WatchlistMoviesError("Can't get data"),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchlistMovies.execute());
    },
  );
}