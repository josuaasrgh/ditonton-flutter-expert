import 'package:core/common/failure.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Failure', () {
    test('ServerFailure should have correct message and props', () {
      final failure = ServerFailure('Server Failure');
      expect(failure.message, 'Server Failure');
      expect(failure.props, ['Server Failure']);
      expect(failure, ServerFailure('Server Failure'));
    });

    test('ConnectionFailure should have correct message and props', () {
      final failure = ConnectionFailure('Failed to connect to the network');
      expect(failure.message, 'Failed to connect to the network');
      expect(failure.props, ['Failed to connect to the network']);
    });

    test('DatabaseFailure should have correct message and props', () {
      final failure = DatabaseFailure('Failed to insert watchlist');
      expect(failure.message, 'Failed to insert watchlist');
      expect(failure.props, ['Failed to insert watchlist']);
    });
  });
}