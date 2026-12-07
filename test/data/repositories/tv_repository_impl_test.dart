import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/data/models/genre_model.dart';
import 'package:ditonton/data/models/season_model.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/repositories/tv_repository_impl.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late TvRepositoryImpl repository;
  late MockTvRemoteDataSource mockRemoteDataSource;
  late MockTvLocalDataSource mockLocalDataSource;

  setUp(() {
    mockRemoteDataSource = MockTvRemoteDataSource();
    mockLocalDataSource = MockTvLocalDataSource();
    repository = TvRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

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

  final tTv = Tv(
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

  final tTvModelList = <TvModel>[tTvModel];
  final tTvList = <Tv>[tTv];

  group('On The Air TV', () {
    test('should return remote data when call to remote data source is success',
            () async {
          when(mockRemoteDataSource.getOnTheAirTv())
              .thenAnswer((_) async => tTvModelList);
          final result = await repository.getOnTheAirTv();
          verify(mockRemoteDataSource.getOnTheAirTv());
          final resultList = result.getOrElse(() => []);
          expect(resultList, tTvList);
        });

    test('should return server failure when call to remote data source fails',
            () async {
          when(mockRemoteDataSource.getOnTheAirTv()).thenThrow(ServerException());
          final result = await repository.getOnTheAirTv();
          expect(result, equals(Left(ServerFailure(''))));
        });

    test('should return connection failure when device has no internet',
            () async {
          when(mockRemoteDataSource.getOnTheAirTv())
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.getOnTheAirTv();
          expect(result,
              equals(Left(ConnectionFailure('Failed to connect to the network'))));
        });
  });

  group('Popular TV', () {
    test('should return TV list when call to data source is success', () async {
      when(mockRemoteDataSource.getPopularTv())
          .thenAnswer((_) async => tTvModelList);
      final result = await repository.getPopularTv();
      final resultList = result.getOrElse(() => []);
      expect(resultList, tTvList);
    });

    test('should return server failure when call to data source fails',
            () async {
          when(mockRemoteDataSource.getPopularTv()).thenThrow(ServerException());
          final result = await repository.getPopularTv();
          expect(result, Left(ServerFailure('')));
        });

    test('should return connection failure when device has no internet',
            () async {
          when(mockRemoteDataSource.getPopularTv())
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.getPopularTv();
          expect(
              result, Left(ConnectionFailure('Failed to connect to the network')));
        });
  });

  group('Top Rated TV', () {
    test('should return TV list when call to data source is successful',
            () async {
          when(mockRemoteDataSource.getTopRatedTv())
              .thenAnswer((_) async => tTvModelList);
          final result = await repository.getTopRatedTv();
          final resultList = result.getOrElse(() => []);
          expect(resultList, tTvList);
        });

    test('should return ServerFailure when call to data source fails',
            () async {
          when(mockRemoteDataSource.getTopRatedTv()).thenThrow(ServerException());
          final result = await repository.getTopRatedTv();
          expect(result, Left(ServerFailure('')));
        });

    test('should return ConnectionFailure when device has no internet',
            () async {
          when(mockRemoteDataSource.getTopRatedTv())
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.getTopRatedTv();
          expect(
              result, Left(ConnectionFailure('Failed to connect to the network')));
        });
  });

  group('Get TV Detail', () {
    final tId = 1;
    final tTvResponse = TvDetailResponse(
      adult: false,
      backdropPath: 'backdropPath',
      episodeRunTime: [45],
      firstAirDate: '2020-05-05',
      genres: [GenreModel(id: 1, name: 'Action')],
      id: 1,
      name: 'name',
      numberOfEpisodes: 10,
      numberOfSeasons: 1,
      originalName: 'originalName',
      overview: 'overview',
      posterPath: 'posterPath',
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

    test('should return TV data when call to remote data source is successful',
            () async {
          when(mockRemoteDataSource.getTvDetail(tId))
              .thenAnswer((_) async => tTvResponse);
          final result = await repository.getTvDetail(tId);
          verify(mockRemoteDataSource.getTvDetail(tId));
          expect(result, equals(Right(testTvDetail)));
        });

    test('should return Server Failure when remote data source fails', () async {
      when(mockRemoteDataSource.getTvDetail(tId)).thenThrow(ServerException());
      final result = await repository.getTvDetail(tId);
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when device has no internet',
            () async {
          when(mockRemoteDataSource.getTvDetail(tId))
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.getTvDetail(tId);
          expect(result,
              equals(Left(ConnectionFailure('Failed to connect to the network'))));
        });
  });

  group('Get TV Recommendations', () {
    final tTvList = <TvModel>[];
    final tId = 1;

    test('should return TV list when the call is successful', () async {
      when(mockRemoteDataSource.getTvRecommendations(tId))
          .thenAnswer((_) async => tTvList);
      final result = await repository.getTvRecommendations(tId);
      final resultList = result.getOrElse(() => []);
      expect(resultList, equals(tTvList));
    });

    test('should return server failure when remote data source fails', () async {
      when(mockRemoteDataSource.getTvRecommendations(tId))
          .thenThrow(ServerException());
      final result = await repository.getTvRecommendations(tId);
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when device has no internet',
            () async {
          when(mockRemoteDataSource.getTvRecommendations(tId))
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.getTvRecommendations(tId);
          expect(result,
              equals(Left(ConnectionFailure('Failed to connect to the network'))));
        });
  });

  group('Search TV', () {
    final tQuery = 'game';

    test('should return TV list when call to data source is successful',
            () async {
          when(mockRemoteDataSource.searchTv(tQuery))
              .thenAnswer((_) async => tTvModelList);
          final result = await repository.searchTv(tQuery);
          final resultList = result.getOrElse(() => []);
          expect(resultList, tTvList);
        });

    test('should return ServerFailure when call to data source fails',
            () async {
          when(mockRemoteDataSource.searchTv(tQuery)).thenThrow(ServerException());
          final result = await repository.searchTv(tQuery);
          expect(result, Left(ServerFailure('')));
        });

    test('should return ConnectionFailure when device has no internet',
            () async {
          when(mockRemoteDataSource.searchTv(tQuery))
              .thenThrow(SocketException('Failed to connect to the network'));
          final result = await repository.searchTv(tQuery);
          expect(
              result, Left(ConnectionFailure('Failed to connect to the network')));
        });
  });

  group('save TV watchlist', () {
    test('should return success message when saving successful', () async {
      when(mockLocalDataSource.insertTvWatchlist(testTvTable))
          .thenAnswer((_) async => 'Added to Watchlist');
      final result = await repository.saveTvWatchlist(testTvDetail);
      expect(result, Right('Added to Watchlist'));
    });

    test('should return DatabaseFailure when saving unsuccessful', () async {
      when(mockLocalDataSource.insertTvWatchlist(testTvTable))
          .thenThrow(DatabaseException('Failed to add watchlist'));
      final result = await repository.saveTvWatchlist(testTvDetail);
      expect(result, Left(DatabaseFailure('Failed to add watchlist')));
    });
  });

  group('remove TV watchlist', () {
    test('should return success message when remove successful', () async {
      when(mockLocalDataSource.removeTvWatchlist(testTvTable))
          .thenAnswer((_) async => 'Removed from watchlist');
      final result = await repository.removeTvWatchlist(testTvDetail);
      expect(result, Right('Removed from watchlist'));
    });

    test('should return DatabaseFailure when remove unsuccessful', () async {
      when(mockLocalDataSource.removeTvWatchlist(testTvTable))
          .thenThrow(DatabaseException('Failed to remove watchlist'));
      final result = await repository.removeTvWatchlist(testTvDetail);
      expect(result, Left(DatabaseFailure('Failed to remove watchlist')));
    });
  });

  group('get TV watchlist status', () {
    test('should return watch status whether data is found', () async {
      // arrange
      final tId = 1;
      when(mockLocalDataSource.getTvById(tId)).thenAnswer((_) async => null);
      // act
      final result = await repository.isAddedToTvWatchlist(tId);
      // assert
      expect(result, false);
    });
  });

  group('get watchlist TV', () {
    test('should return list of TV Series', () async {
      when(mockLocalDataSource.getWatchlistTv())
          .thenAnswer((_) async => [testTvTable]);
      final result = await repository.getWatchlistTv();
      final resultList = result.getOrElse(() => []);
      expect(resultList, [testWatchlistTv]);
    });
  });
}