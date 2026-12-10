import 'package:tv/data/models/tv_table.dart';
import 'package:tv/domain/entities/season.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/domain/entities/tv_detail.dart';
import 'package:core/domain/entities/genre.dart';

final testTv = Tv(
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

final testTvList = [testTv];

final testSeason = Season(
  airDate: '2020-05-05',
  episodeCount: 10,
  id: 10,
  name: 'Season 1',
  overview: 'Season Overview',
  posterPath: '/season.jpg',
  seasonNumber: 1,
);

final testTvDetail = TvDetail(
  adult: false,
  backdropPath: 'backdropPath',
  episodeRunTime: [45],
  firstAirDate: '2020-05-05',
  genres: [Genre(id: 1, name: 'Action')],
  id: 1,
  name: 'name',
  numberOfEpisodes: 10,
  numberOfSeasons: 1,
  originalName: 'originalName',
  overview: 'overview',
  posterPath: 'posterPath',
  seasons: [testSeason],
  status: 'Ended',
  tagline: 'Tagline',
  type: 'Scripted',
  voteAverage: 1.0,
  voteCount: 1,
);

final testWatchlistTv = Tv.watchlist(
  id: 1,
  name: 'name',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testTvTable = TvTable(
  id: 1,
  name: 'name',
  posterPath: 'posterPath',
  overview: 'overview',
);

final testTvMap = {
  'id': 1,
  'overview': 'overview',
  'posterPath': 'posterPath',
  'name': 'name',
};
