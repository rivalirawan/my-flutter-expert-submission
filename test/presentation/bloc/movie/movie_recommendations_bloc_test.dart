import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_bloc.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_event.dart';
import 'package:ditonton/presentation/bloc/movie/detail/movie_recommendations_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetMovieRecommendations extends Mock
    implements GetMovieRecommendations {}

void main() {
  late MovieRecommendationsBloc bloc;
  late MockGetMovieRecommendations mockGetMovieRecommendations;

  setUp(() {
    mockGetMovieRecommendations = MockGetMovieRecommendations();
    bloc = MovieRecommendationsBloc(mockGetMovieRecommendations);
  });

  const tId = 1;
  final tMovie = Movie(
    adult: false,
    backdropPath: 'backdropPath',
    genreIds: const [1, 2, 3],
    id: 1,
    originalTitle: 'originalTitle',
    overview: 'overview',
    popularity: 1,
    posterPath: 'posterPath',
    releaseDate: 'releaseDate',
    title: 'title',
    video: false,
    voteAverage: 1,
    voteCount: 1,
  );
  final tMovies = <Movie>[tMovie];

  group('MovieRecommendationsBloc State & Event Equatable', () {
    test('Event and State props should be correct', () {
      expect(const OnFetchMovieRecommendations(tId).props, [tId]);
      expect(MovieRecommendationsEmpty().props, []);
      expect(MovieRecommendationsLoading().props, []);
      expect(const MovieRecommendationsError('Error').props, ['Error']);
      expect(MovieRecommendationsHasData(tMovies).props, [tMovies]);
    });
  });

  test('initial state should be empty', () {
    expect(bloc.state, MovieRecommendationsEmpty());
  });

  blocTest<MovieRecommendationsBloc, MovieRecommendationsState>(
    'should emit [Loading, HasData] when recommendations data is gotten successfully',
    build: () {
      when(() => mockGetMovieRecommendations.execute(tId))
          .thenAnswer((_) async => Right(tMovies));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchMovieRecommendations(tId)),
    expect: () => [
      MovieRecommendationsLoading(),
      MovieRecommendationsHasData(tMovies),
    ],
    verify: (bloc) {
      verify(() => mockGetMovieRecommendations.execute(tId));
    },
  );

  blocTest<MovieRecommendationsBloc, MovieRecommendationsState>(
    'should emit [Loading, Error] when getting recommendations fails',
    build: () {
      when(() => mockGetMovieRecommendations.execute(tId))
          .thenAnswer((_) async => const Left(ServerFailure('Failed')));
      return bloc;
    },
    act: (bloc) => bloc.add(const OnFetchMovieRecommendations(tId)),
    expect: () => [
      MovieRecommendationsLoading(),
      const MovieRecommendationsError('Failed'),
    ],
    verify: (bloc) {
      verify(() => mockGetMovieRecommendations.execute(tId));
    },
  );
}