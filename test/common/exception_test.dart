import 'package:ditonton/common/exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DatabaseException should store message correctly', () {
    final exception = DatabaseException('Database Error');
    expect(exception.message, 'Database Error');
  });

  test('ServerException should be instantiable', () {
    final exception = ServerException();
    expect(exception, isA<ServerException>());
  });
}