import 'package:ditonton/common/failure.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ServerFailure props should contain message', () {
    final failure = ServerFailure('Server Error');
    expect(failure.message, 'Server Error');
    expect(failure.props, ['Server Error']);
  });

  test('ConnectionFailure props should contain message', () {
    final failure = ConnectionFailure('Connection Error');
    expect(failure.message, 'Connection Error');
    expect(failure.props, ['Connection Error']);
  });

  test('DatabaseFailure props should contain message', () {
    final failure = DatabaseFailure('Database Error');
    expect(failure.message, 'Database Error');
    expect(failure.props, ['Database Error']);
  });
}