import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_objects.dart';

class MockGetWatchlistTv extends Mock implements GetWatchlistTv {}

void main() {
  late WatchlistTvBloc bloc;
  late MockGetWatchlistTv mockGetWatchlistTv;

  setUp(() {
    mockGetWatchlistTv = MockGetWatchlistTv();
    bloc = WatchlistTvBloc(mockGetWatchlistTv);
  });

  group('WatchlistTvBloc State & Event Equatable', () {
    test('Event and State props should be correct', () {
      expect(OnFetchWatchlistTv().props, []);
      expect(WatchlistTvEmpty().props, []);
      expect(WatchlistTvLoading().props, []);
      expect(WatchlistTvHasData([testWatchlistTv]).props, [
        [testWatchlistTv]
      ]);
      expect(const WatchlistTvError('Error').props, ['Error']);
    });
  });

  test('initial state should be empty', () {
    expect(bloc.state, WatchlistTvEmpty());
  });

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'should emit [Loading, HasData] when watchlist data is gotten successfully',
    build: () {
      when(() => mockGetWatchlistTv.execute())
          .thenAnswer((_) async => Right([testWatchlistTv]));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchWatchlistTv()),
    expect: () => [
      WatchlistTvLoading(),
      WatchlistTvHasData([testWatchlistTv]),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchlistTv.execute());
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'should emit [Loading, Error] when getting watchlist data fails',
    build: () {
      when(() => mockGetWatchlistTv.execute()).thenAnswer(
          (_) async => const Left(DatabaseFailure("Can't get data")));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchWatchlistTv()),
    expect: () => [
      WatchlistTvLoading(),
      const WatchlistTvError("Can't get data"),
    ],
    verify: (bloc) {
      verify(() => mockGetWatchlistTv.execute());
    },
  );
}