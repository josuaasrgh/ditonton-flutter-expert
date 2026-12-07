import 'dart:convert';

import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/data/models/season_model.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/season.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  final tTvDetailModel = TvDetailResponse(
    adult: false,
    backdropPath: '/path.jpg',
    episodeRunTime: [45],
    firstAirDate: '2020-05-05',
    genres: [GenreModel(id: 1, name: 'Action')],
    id: 1,
    name: 'Name',
    numberOfEpisodes: 10,
    numberOfSeasons: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    posterPath: '/path.jpg',
    seasons: [
      SeasonModel(
        airDate: '2020-05-05',
        episodeCount: 10,
        id: 10,
        name: 'Season 1',
        overview: 'Season Overview',
        posterPath: '/season.jpg',
        seasonNumber: 1,
      ),
    ],
    status: 'Ended',
    tagline: 'Tagline',
    type: 'Scripted',
    voteAverage: 1.0,
    voteCount: 1,
  );

  final tTvDetail = TvDetail(
    adult: false,
    backdropPath: '/path.jpg',
    episodeRunTime: [45],
    firstAirDate: '2020-05-05',
    genres: [Genre(id: 1, name: 'Action')],
    id: 1,
    name: 'Name',
    numberOfEpisodes: 10,
    numberOfSeasons: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    posterPath: '/path.jpg',
    seasons: [
      Season(
        airDate: '2020-05-05',
        episodeCount: 10,
        id: 10,
        name: 'Season 1',
        overview: 'Season Overview',
        posterPath: '/season.jpg',
        seasonNumber: 1,
      ),
    ],
    status: 'Ended',
    tagline: 'Tagline',
    type: 'Scripted',
    voteAverage: 1.0,
    voteCount: 1,
  );

  test('should parse fromJson, serialize toJson, and convert toEntity properly',
          () {
        final jsonMap = json.decode(readJson('dummy_data/tv_detail.json'));
        final modelFromJson = TvDetailResponse.fromJson(jsonMap);

        expect(modelFromJson, tTvDetailModel);
        expect(modelFromJson.toEntity(), tTvDetail);
        expect(modelFromJson.toJson()['id'], 1);
      });
}