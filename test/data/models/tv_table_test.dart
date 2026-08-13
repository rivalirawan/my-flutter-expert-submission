import 'package:ditonton/data/models/tv_table.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  final tTvTable = TvTable(
    id: 1,
    name: 'name',
    posterPath: 'posterPath',
    overview: 'overview',
  );

  final tTvMap = {
    'id': 1,
    'name': 'name',
    'posterPath': 'posterPath',
    'overview': 'overview',
  };

  test('should return a valid Map from TvTable', () {
    final result = tTvTable.toJson();
    expect(result, tTvMap);
  });

  test('should return a valid TvTable from Entity', () {
    final result = TvTable.fromEntity(testTvDetail);
    expect(result, tTvTable);
  });

  test('should return a valid Tv from TvTable', () {
    final result = tTvTable.toEntity();
    expect(result, testWatchlistTv);
  });
}