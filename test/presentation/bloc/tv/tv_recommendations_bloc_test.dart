import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTvRecommendations extends Mock implements GetTvRecommendations {}

void main() {
  late TvRecommendationsBloc bloc;
  late MockGetTvRecommendations mockGetTvRecommendations;

  setUp(() {
    mockGetTvRecommendations = MockGetTvRecommendations();
    bloc = TvRecommendationsBloc(mockGetTvRecommendations);
  });

  const tId = 1;
  final tTv = Tv(
    backdropPath: 'backdropPath',
    genreIds: const [1, 2, 3],
    id: 1,
    originalName: 'originalName',
    overview: 'overview',
    popularity: 1,
    posterPath: 'posterPath',
    firstAirDate: 'firstAirDate',
    name: 'name',
    voteAverage: 1,
    voteCount: 1,
  );
  final tTvs = <Tv>[tTv];

  group('TvRecommendationsBloc State & Event Equatable', () {
    test('Event and State props should be correct', () {
      expect(const OnFetchTvRecommendations(tId).props, [tId]);
      expect(TvRecommendationsEmpty().props, []);
      expect(TvRecommendationsLoading().props, []);
      expect(const TvRecommendationsError('Error').props, ['Error']);
      expect(TvRecommendationsHasData(tTvs).props, [tTvs]);
    });
  });

  test('initial state should be empty', () {
    expect(bloc.state, TvRecommendationsEmpty());
  });

  blocTest<TvRecommendationsBloc, TvRecommendationsState>(
    'should emit [Loading, HasData] when recommendations data is gotten successfully',
    build: () {
      when(() => mockGetTvRecommendations.execute(tId))
          .thenAnswer((_) async => Right(tTvs));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchTvRecommendations(tId)),
    expect: () => [
      TvRecommendationsLoading(),
      TvRecommendationsHasData(tTvs),
    ],
    verify: (bloc) {
      verify(() => mockGetTvRecommendations.execute(tId));
    },
  );

  blocTest<TvRecommendationsBloc, TvRecommendationsState>(
    'should emit [Loading, Error] when getting recommendations fails',
    build: () {
      when(() => mockGetTvRecommendations.execute(tId))
          .thenAnswer((_) async => const Left(ServerFailure('Failed')));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchTvRecommendations(tId)),
    expect: () => [
      TvRecommendationsLoading(),
      const TvRecommendationsError('Failed'),
    ],
    verify: (bloc) {
      verify(() => mockGetTvRecommendations.execute(tId));
    },
  );
}