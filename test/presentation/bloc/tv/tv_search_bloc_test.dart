import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_event.dart';
import 'package:ditonton/presentation/bloc/tv/search/tv_search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSearchTv extends Mock implements SearchTv {}

void main() {
  late TvSearchBloc bloc;
  late MockSearchTv mockSearchTv;

  setUp(() {
    mockSearchTv = MockSearchTv();
    bloc = TvSearchBloc(mockSearchTv);
  });

  final tTvModel = Tv(
    backdropPath: '/path.jpg',
    genreIds: const [1, 2, 3],
    id: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    popularity: 1.0,
    posterPath: '/path.jpg',
    firstAirDate: '2020-05-05',
    name: 'Name',
    voteAverage: 1.0,
    voteCount: 1,
  );
  final tTvList = <Tv>[tTvModel];
  const tQuery = 'Game of Thrones';

  test('initial state should be empty', () {
    expect(bloc.state, TvSearchEmpty());
  });

  blocTest<TvSearchBloc, TvSearchState>(
    'should emit [Loading, HasData] when search data is gotten successfully',
    build: () {
      when(() => mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => Right(tTvList));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnTvQueryChanged(tQuery)),
    wait: const Duration(milliseconds: 500),
    expect: () => [
      TvSearchLoading(),
      TvSearchHasData(tTvList),
    ],
    verify: (bloc) {
      verify(() => mockSearchTv.execute(tQuery));
    },
  );

  blocTest<TvSearchBloc, TvSearchState>(
    'should emit [Loading, Error] when search fails',
    build: () {
      when(() => mockSearchTv.execute(tQuery))
          .thenAnswer((_) async => const Left(ServerFailure('Server Failure')));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnTvQueryChanged(tQuery)),
    wait: const Duration(milliseconds: 500),
    expect: () => [
      TvSearchLoading(),
      const TvSearchError('Server Failure'),
    ],
    verify: (bloc) {
      verify(() => mockSearchTv.execute(tQuery));
    },
  );
}