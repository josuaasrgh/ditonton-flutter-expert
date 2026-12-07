import 'dart:convert';

import 'package:ditonton/data/models/movie_detail_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  test('should parse fromJson, serialize toJson, and convert toEntity', () {
    final jsonMap = json.decode(readJson('dummy_data/movie_detail.json'));
    final model = MovieDetailResponse.fromJson(jsonMap);

    final jsonResult = model.toJson();
    final entity = model.toEntity();

    expect(jsonResult['id'], 1);
    expect(jsonResult['title'], 'Title');
    expect(entity.id, 1);
    expect(entity.title, 'Title');
  });
}