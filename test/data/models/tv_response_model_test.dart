import 'dart:convert';

import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  final tTvModel = TvModel(
    backdropPath: '/path.jpg',
    firstAirDate: '2020-05-05',
    genreIds: [1, 2, 3, 4],
    id: 1,
    name: 'Name',
    originCountry: ['US'],
    originalLanguage: 'en',
    originalName: 'Original Name',
    overview: 'Overview',
    popularity: 1.0,
    posterPath: '/path.jpg',
    voteAverage: 1.0,
    voteCount: 1,
  );
  final tTvResponseModel = TvResponse(tvList: <TvModel>[tTvModel]);

  group('fromJson', () {
    test('should return a valid model from JSON', () async {
      final jsonMap = json.decode(readJson('dummy_data/tv_on_the_air.json'));
      final result = TvResponse.fromJson(jsonMap);
      expect(result, tTvResponseModel);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing proper data', () async {
      final result = tTvResponseModel.toJson();
      final expectedJsonMap = {
        'results': [
          {
            'backdrop_path': '/path.jpg',
            'first_air_date': '2020-05-05',
            'genre_ids': [1, 2, 3, 4],
            'id': 1,
            'name': 'Name',
            'origin_country': ['US'],
            'original_language': 'en',
            'original_name': 'Original Name',
            'overview': 'Overview',
            'popularity': 1.0,
            'poster_path': '/path.jpg',
            'vote_average': 1.0,
            'vote_count': 1,
          }
        ],
      };
      expect(result, expectedJsonMap);
    });
  });
}