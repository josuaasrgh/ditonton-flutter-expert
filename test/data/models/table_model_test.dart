import 'package:ditonton/data/models/movie_table.dart';
import 'package:ditonton/data/models/tv_table.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  group('MovieTable', () {
    test('should convert fromEntity, fromMap, toJson, and toEntity properly', () {
      final fromEntity = MovieTable.fromEntity(testMovieDetail);
      final fromMap = MovieTable.fromMap(testMovieMap);

      expect(fromEntity, testMovieTable);
      expect(fromMap, testMovieTable);
      expect(testMovieTable.toJson(), testMovieMap);
      expect(testMovieTable.toEntity(), testWatchlistMovie);
    });
  });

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