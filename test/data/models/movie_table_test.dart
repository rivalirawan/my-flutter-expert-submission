import 'package:ditonton/data/models/movie_table.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  final tMovieTable = MovieTable(
    id: 1,
    title: 'title',
    posterPath: 'posterPath',
    overview: 'overview',
  );

  final tMovieMap = {
    'id': 1,
    'title': 'title',
    'posterPath': 'posterPath',
    'overview': 'overview',
  };

  test('should return a valid Map from MovieTable', () {
    final result = tMovieTable.toJson();
    expect(result, tMovieMap);
  });

  test('should return a valid MovieTable from Entity', () {
    final result = MovieTable.fromEntity(testMovieDetail);
    expect(result, tMovieTable);
  });

  test('should return a valid Movie from MovieTable', () {
    final result = tMovieTable.toEntity();
    expect(result, testWatchlistMovie);
  });
}