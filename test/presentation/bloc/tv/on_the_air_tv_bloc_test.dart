import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetOnTheAirTv extends Mock implements GetOnTheAirTv {}

void main() {
  late OnTheAirTvBloc bloc;
  late MockGetOnTheAirTv mockGetOnTheAirTv;

  setUp(() {
    mockGetOnTheAirTv = MockGetOnTheAirTv();
    bloc = OnTheAirTvBloc(mockGetOnTheAirTv);
  });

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
  final tTvList = <Tv>[tTv];

  test('initial state should be empty', () {
    expect(bloc.state, OnTheAirTvEmpty());
  });

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'should emit [Loading, HasData] when data is gotten successfully',
    build: () {
      when(() => mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(tTvList));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchOnTheAirTv()),
    expect: () => [
      OnTheAirTvLoading(),
      OnTheAirTvHasData(tTvList),
    ],
    verify: (bloc) {
      verify(() => mockGetOnTheAirTv.execute());
    },
  );

  blocTest<OnTheAirTvBloc, OnTheAirTvState>(
    'should emit [Loading, Error] when getting data fails',
    build: () {
      when(() => mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => const Left(ServerFailure('Server Failure')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnFetchOnTheAirTv()),
    expect: () => [
      OnTheAirTvLoading(),
      const OnTheAirTvError('Server Failure'),
    ],
    verify: (bloc) {
      verify(() => mockGetOnTheAirTv.execute());
    },
  );
}