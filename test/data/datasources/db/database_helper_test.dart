import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:ditonton/data/models/movie_table.dart';
import 'package:ditonton/data/models/tv_table.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late DatabaseHelper databaseHelper;

  setUp(() {
    databaseHelper = DatabaseHelper();
  });

  const testMovieTable = MovieTable(
    id: 1,
    title: 'Title',
    posterPath: 'posterPath',
    overview: 'overview',
  );

  const testTvTable = TvTable(
    id: 1,
    name: 'Name',
    posterPath: 'posterPath',
    overview: 'overview',
  );

  test('DatabaseHelper should be a singleton instance and retain database instance', () async {
    final instance1 = DatabaseHelper();
    final instance2 = DatabaseHelper();
    expect(instance1, equals(instance2));

    final db1 = await instance1.database;
    final db2 = await instance2.database;
    expect(db1, equals(db2));
  });

  group('Movie Watchlist Database Operations', () {
    test('should insert and get movie watchlist by id', () async {
      await databaseHelper.insertWatchlist(testMovieTable);
      final result = await databaseHelper.getMovieById(testMovieTable.id);

      expect(result, isNotNull);
      expect(result!['id'], testMovieTable.id);
      expect(result['title'], testMovieTable.title);
      expect(result['posterPath'], testMovieTable.posterPath);
      expect(result['overview'], testMovieTable.overview);
    });

    test('should return null when movie id is not found in watchlist', () async {
      final result = await databaseHelper.getMovieById(9999);
      expect(result, isNull);
    });

    test('should return list of watchlist movies', () async {
      final result = await databaseHelper.getWatchlistMovies();
      expect(result, isA<List<Map<String, dynamic>>>());
    });

    test('should remove watchlist movie correctly', () async {
      await databaseHelper.removeWatchlist(testMovieTable);
      final result = await databaseHelper.getMovieById(testMovieTable.id);
      expect(result, isNull);
    });
  });

  group('TV Watchlist Database Operations', () {
    test('should insert and get tv watchlist by id', () async {
      await databaseHelper.insertWatchlistTv(testTvTable);
      final result = await databaseHelper.getTvById(testTvTable.id);

      expect(result, isNotNull);
      expect(result!['id'], testTvTable.id);
      expect(result['name'], testTvTable.name);
      expect(result['posterPath'], testTvTable.posterPath);
      expect(result['overview'], testTvTable.overview);
    });

    test('should return null when tv id is not found in watchlist', () async {
      final result = await databaseHelper.getTvById(9999);
      expect(result, isNull);
    });

    test('should return list of watchlist tvs', () async {
      final result = await databaseHelper.getWatchlistTv();
      expect(result, isA<List<Map<String, dynamic>>>());
    });

    test('should remove watchlist tv correctly', () async {
      await databaseHelper.removeWatchlistTv(testTvTable);
      final result = await databaseHelper.getTvById(testTvTable.id);
      expect(result, isNull);
    });
  });
}