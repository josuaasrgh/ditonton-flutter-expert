import 'package:tv/data/models/tv_table.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  group('TvTable', () {
    test('should convert fromEntity, fromMap, toJson, and toEntity properly', () {
      final fromEntity = TvTable.fromEntity(testTvDetail);
      final fromMap = TvTable.fromMap(testTvMap);

      expect(fromEntity, testTvTable);
      expect(fromMap, testTvTable);
      expect(testTvTable.toJson(), testTvMap);
      expect(testTvTable.toEntity(), testWatchlistTv);
    });
  });
}