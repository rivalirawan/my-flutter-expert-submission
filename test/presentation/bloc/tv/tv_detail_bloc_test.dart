import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../dummy_data/dummy_objects.dart';

class MockGetTvDetail extends Mock implements GetTvDetail {}

void main() {
  late TvDetailBloc bloc;
  late MockGetTvDetail mockGetTvDetail;

  setUp(() {
    mockGetTvDetail = MockGetTvDetail();
    bloc = TvDetailBloc(mockGetTvDetail);
  });

  const tId = 1;

  group('TvDetailBloc State & Event Equatable', () {
    test('Event and State props should be correct', () {
      expect(const OnFetchTvDetail(tId).props, [tId]);
      expect(TvDetailEmpty().props, []);
      expect(TvDetailLoading().props, []);
      expect(const TvDetailError('Error').props, ['Error']);
      expect(TvDetailHasData(testTvDetail).props, [testTvDetail]);
    });
  });

  test('initial state should be empty', () {
    expect(bloc.state, TvDetailEmpty());
  });

  blocTest<TvDetailBloc, TvDetailState>(
    'should emit [Loading, HasData] when tv detail is gotten successfully',
    build: () {
      when(() => mockGetTvDetail.execute(tId))
          .thenAnswer((_) async => Right(testTvDetail));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchTvDetail(tId)),
    expect: () => [
      TvDetailLoading(),
      TvDetailHasData(testTvDetail),
    ],
    verify: (bloc) {
      verify(() => mockGetTvDetail.execute(tId));
    },
  );

  blocTest<TvDetailBloc, TvDetailState>(
    'should emit [Loading, Error] when getting tv detail fails',
    build: () {
      when(() => mockGetTvDetail.execute(tId))
          .thenAnswer((_) async => const Left(ServerFailure('Server Failure')));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchTvDetail(tId)),
    expect: () => [
      TvDetailLoading(),
      const TvDetailError('Server Failure'),
    ],
    verify: (bloc) {
      verify(() => mockGetTvDetail.execute(tId));
    },
  );
}