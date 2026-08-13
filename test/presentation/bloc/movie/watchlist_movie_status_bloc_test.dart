import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_event.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_objects.dart';

class MockGetWatchListStatus extends Mock implements GetWatchListStatus {}

class MockSaveWatchlist extends Mock implements SaveWatchlist {}

class MockRemoveWatchlist extends Mock implements RemoveWatchlist {}

void main() {
  late WatchlistMovieStatusBloc bloc;
  late MockGetWatchListStatus mockGetWatchListStatus;
  late MockSaveWatchlist mockSaveWatchlist;
  late MockRemoveWatchlist mockRemoveWatchlist;

  setUp(() {
    mockGetWatchListStatus = MockGetWatchListStatus();
    mockSaveWatchlist = MockSaveWatchlist();
    mockRemoveWatchlist = MockRemoveWatchlist();
    bloc = WatchlistMovieStatusBloc(
      getWatchListStatus: mockGetWatchListStatus,
      saveWatchlist: mockSaveWatchlist,
      removeWatchlist: mockRemoveWatchlist,
    );
  });

  const tId = 1;

  group('WatchlistMovieStatus Event & State Coverage', () {
    test('Event props should be defined correctly', () {
      expect(const OnLoadWatchlistMovieStatus(tId).props, [tId]);
      expect(OnAddWatchlistMovie(testMovieDetail).props, [testMovieDetail]);
      expect(OnRemoveWatchlistMovie(testMovieDetail).props, [testMovieDetail]);
    });

    test('State copyWith should retain original values when null parameters passed', () {
      const state = WatchlistMovieStatusState(
        isAddedToWatchlist: true,
        message: 'Loaded',
      );
      final copied = state.copyWith();
      expect(copied.isAddedToWatchlist, true);
      expect(copied.message, 'Loaded');
    });
  });

  test('initial state should match initial factory state', () {
    expect(bloc.state, WatchlistMovieStatusState.initial());
  });

  blocTest<WatchlistMovieStatusBloc, WatchlistMovieStatusState>(
    'should get watchlist status and update state',
    build: () {
      when(() => mockGetWatchListStatus.execute(tId))
          .thenAnswer((_) async => true);
      return bloc;
    },
    act: (bloc) => bloc.add(const OnLoadWatchlistMovieStatus(tId)),
    expect: () => [
      const WatchlistMovieStatusState(
        isAddedToWatchlist: true,
        message: '',
      ),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchListStatus.execute(tId));
    },
  );

  blocTest<WatchlistMovieStatusBloc, WatchlistMovieStatusState>(
    'should execute save watchlist and emit success message',
    build: () {
      when(() => mockSaveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => const Right('Added to Watchlist'));
      return bloc;
    },
    act: (bloc) => bloc.add(OnAddWatchlistMovie(testMovieDetail)),
    expect: () => [
      const WatchlistMovieStatusState(
        isAddedToWatchlist: true,
        message: 'Added to Watchlist',
      ),
    ],
    verify: (bloc) {
      verify(() => mockSaveWatchlist.execute(testMovieDetail));
    },
  );

  blocTest<WatchlistMovieStatusBloc, WatchlistMovieStatusState>(
    'should emit failed message when add watchlist fails',
    build: () {
      when(() => mockSaveWatchlist.execute(testMovieDetail)).thenAnswer(
          (_) async => const Left(DatabaseFailure('Failed to Add')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnAddWatchlistMovie(testMovieDetail)),
    expect: () => [
      const WatchlistMovieStatusState(
        isAddedToWatchlist: false,
        message: 'Failed to Add',
      ),
    ],
    verify: (bloc) {
      verify(() => mockSaveWatchlist.execute(testMovieDetail));
    },
  );

  blocTest<WatchlistMovieStatusBloc, WatchlistMovieStatusState>(
    'should execute remove watchlist and emit success message',
    build: () {
      when(() => mockRemoveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => const Right('Removed from Watchlist'));
      return bloc;
    },
    act: (bloc) => bloc.add(OnRemoveWatchlistMovie(testMovieDetail)),
    expect: () => [
      const WatchlistMovieStatusState(
        isAddedToWatchlist: false,
        message: 'Removed from Watchlist',
      ),
    ],
    verify: (bloc) {
      verify(() => mockRemoveWatchlist.execute(testMovieDetail));
    },
  );

  blocTest<WatchlistMovieStatusBloc, WatchlistMovieStatusState>(
    'should emit failed message when remove watchlist fails',
    build: () {
      when(() => mockRemoveWatchlist.execute(testMovieDetail)).thenAnswer(
          (_) async => const Left(DatabaseFailure('Failed to Remove')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnRemoveWatchlistMovie(testMovieDetail)),
    expect: () => [
      const WatchlistMovieStatusState(
        isAddedToWatchlist: false,
        message: 'Failed to Remove',
      ),
    ],
    verify: (bloc) {
      verify(() => mockRemoveWatchlist.execute(testMovieDetail));
    },
  );
}