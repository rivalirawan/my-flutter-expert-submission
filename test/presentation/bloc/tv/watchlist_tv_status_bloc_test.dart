import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_objects.dart';

class MockGetWatchlistTvStatus extends Mock implements GetWatchlistTvStatus {}

class MockSaveWatchlistTv extends Mock implements SaveWatchlistTv {}

class MockRemoveWatchlistTv extends Mock implements RemoveWatchlistTv {}

void main() {
  late WatchlistTvStatusBloc bloc;
  late MockGetWatchlistTvStatus mockGetWatchlistTvStatus;
  late MockSaveWatchlistTv mockSaveWatchlistTv;
  late MockRemoveWatchlistTv mockRemoveWatchlistTv;

  setUp(() {
    mockGetWatchlistTvStatus = MockGetWatchlistTvStatus();
    mockSaveWatchlistTv = MockSaveWatchlistTv();
    mockRemoveWatchlistTv = MockRemoveWatchlistTv();
    bloc = WatchlistTvStatusBloc(
      getWatchlistTvStatus: mockGetWatchlistTvStatus,
      saveWatchlistTv: mockSaveWatchlistTv,
      removeWatchlistTv: mockRemoveWatchlistTv,
    );
  });

  const tId = 1;

  group('WatchlistTvStatus Event & State Coverage', () {
    test('Event props should be defined correctly', () {
      expect(const OnLoadWatchlistTvStatus(tId).props, [tId]);
      expect(OnAddWatchlistTv(testTvDetail).props, [testTvDetail]);
      expect(OnRemoveWatchlistTv(testTvDetail).props, [testTvDetail]);
    });

    test('State copyWith should retain original values when null parameters passed', () {
      const state = WatchlistTvStatusState(
        isAddedToWatchlist: true,
        message: 'Loaded',
      );
      final copied = state.copyWith();
      expect(copied.isAddedToWatchlist, true);
      expect(copied.message, 'Loaded');
    });
  });

  test('initial state should match initial factory state', () {
    expect(bloc.state, WatchlistTvStatusState.initial());
  });

  blocTest<WatchlistTvStatusBloc, WatchlistTvStatusState>(
    'should get watchlist status and update state',
    build: () {
      when(() => mockGetWatchlistTvStatus.execute(tId))
          .thenAnswer((_) async => true);
      return bloc;
    },
    act: (bloc) => bloc.add(const OnLoadWatchlistTvStatus(tId)),
    expect: () => [
      const WatchlistTvStatusState(
        isAddedToWatchlist: true,
        message: '',
      ),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchlistTvStatus.execute(tId));
    },
  );

  blocTest<WatchlistTvStatusBloc, WatchlistTvStatusState>(
    'should execute save watchlist and emit success message',
    build: () {
      when(() => mockSaveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => const Right('Added to Watchlist'));
      return bloc;
    },
    act: (bloc) => bloc.add(OnAddWatchlistTv(testTvDetail)),
    expect: () => [
      const WatchlistTvStatusState(
        isAddedToWatchlist: true,
        message: 'Added to Watchlist',
      ),
    ],
    verify: (bloc) {
      verify(() => mockSaveWatchlistTv.execute(testTvDetail));
    },
  );

  blocTest<WatchlistTvStatusBloc, WatchlistTvStatusState>(
    'should emit failed message when add watchlist fails',
    build: () {
      when(() => mockSaveWatchlistTv.execute(testTvDetail)).thenAnswer(
          (_) async => const Left(DatabaseFailure('Failed to Add')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnAddWatchlistTv(testTvDetail)),
    expect: () => [
      const WatchlistTvStatusState(
        isAddedToWatchlist: false,
        message: 'Failed to Add',
      ),
    ],
    verify: (bloc) {
      verify(() => mockSaveWatchlistTv.execute(testTvDetail));
    },
  );

  blocTest<WatchlistTvStatusBloc, WatchlistTvStatusState>(
    'should execute remove watchlist and emit success message',
    build: () {
      when(() => mockRemoveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => const Right('Removed from Watchlist'));
      return bloc;
    },
    act: (bloc) => bloc.add(OnRemoveWatchlistTv(testTvDetail)),
    expect: () => [
      const WatchlistTvStatusState(
        isAddedToWatchlist: false,
        message: 'Removed from Watchlist',
      ),
    ],
    verify: (bloc) {
      verify(() => mockRemoveWatchlistTv.execute(testTvDetail));
    },
  );

  blocTest<WatchlistTvStatusBloc, WatchlistTvStatusState>(
    'should emit failed message when remove watchlist fails',
    build: () {
      when(() => mockRemoveWatchlistTv.execute(testTvDetail)).thenAnswer(
          (_) async => const Left(DatabaseFailure('Failed to Remove')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnRemoveWatchlistTv(testTvDetail)),
    expect: () => [
      const WatchlistTvStatusState(
        isAddedToWatchlist: false,
        message: 'Failed to Remove',
      ),
    ],
    verify: (bloc) {
      verify(() => mockRemoveWatchlistTv.execute(testTvDetail));
    },
  );
}