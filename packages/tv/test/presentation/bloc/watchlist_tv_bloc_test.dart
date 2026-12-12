import 'package:bloc_test/bloc_test.dart';
import 'package:core/common/failure.dart';
import 'package:core/domain/entities/genre.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/domain/entities/tv_detail.dart';
import 'package:tv/domain/usecases/get_tv_watchlist_status.dart';
import 'package:tv/domain/usecases/get_watchlist_tv.dart';
import 'package:tv/domain/usecases/remove_tv_watchlist.dart';
import 'package:tv/domain/usecases/save_tv_watchlist.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_bloc.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_event.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';

import 'watchlist_tv_bloc_test.mocks.dart';

@GenerateMocks([
  GetWatchlistTv,
  GetTvWatchlistStatus,
  SaveTvWatchlist,
  RemoveTvWatchlist,
])
void main() {
  late WatchlistTvBloc watchlistTvBloc;
  late MockGetWatchlistTv mockGetWatchlistTv;
  late MockGetTvWatchlistStatus mockGetTvWatchlistStatus;
  late MockSaveTvWatchlist mockSaveTvWatchlist;
  late MockRemoveTvWatchlist mockRemoveTvWatchlist;

  setUp(() {
    mockGetWatchlistTv = MockGetWatchlistTv();
    mockGetTvWatchlistStatus = MockGetTvWatchlistStatus();
    mockSaveTvWatchlist = MockSaveTvWatchlist();
    mockRemoveTvWatchlist = MockRemoveTvWatchlist();
    watchlistTvBloc = WatchlistTvBloc(
      getWatchlistTv: mockGetWatchlistTv,
      getTvWatchlistStatus: mockGetTvWatchlistStatus,
      saveTvWatchlist: mockSaveTvWatchlist,
      removeTvWatchlist: mockRemoveTvWatchlist,
    );
  });

  final tTv = Tv(
    backdropPath: 'backdropPath',
    firstAirDate: '2022-01-01',
    genreIds: const [1, 2, 3],
    id: 1,
    name: 'name',
    originCountry: const ['US'],
    originalLanguage: 'en',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 1,
    posterPath: 'posterPath',
    voteAverage: 1,
    voteCount: 1,
  );
  final tTvList = <Tv>[tTv];

  final tTvDetail = TvDetail(
    adult: false,
    backdropPath: 'backdropPath',
    episodeRunTime: const [60],
    firstAirDate: '2022-01-01',
    genres: [Genre(id: 1, name: 'Drama')],
    id: 1,
    name: 'name',
    numberOfEpisodes: 10,
    numberOfSeasons: 1,
    originalName: 'originalName',
    overview: 'overview',
    posterPath: 'posterPath',
    seasons: const [],
    status: 'Ended',
    tagline: 'tagline',
    type: 'Scripted',
    voteAverage: 1,
    voteCount: 1,
  );

  test('initial state should be empty', () {
    expect(watchlistTvBloc.state, WatchlistTvEmpty());
  });

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Loading, HasData] when watchlist tv gotten successfully',
    build: () {
      when(mockGetWatchlistTv.execute())
          .thenAnswer((_) async => Right(tTvList));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(FetchWatchlistTv()),
    expect: () => [
      WatchlistTvLoading(),
      WatchlistTvHasData(tTvList),
    ],
    verify: (bloc) {
      verify(mockGetWatchlistTv.execute());
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Loading, Error] when watchlist tv gotten unsuccessfully',
    build: () {
      when(mockGetWatchlistTv.execute())
          .thenAnswer((_) async => Left(DatabaseFailure("Can't get data")));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(FetchWatchlistTv()),
    expect: () => [
      WatchlistTvLoading(),
      const WatchlistTvError("Can't get data"),
    ],
    verify: (bloc) {
      verify(mockGetWatchlistTv.execute());
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Status] when watchlist status is loaded',
    build: () {
      when(mockGetTvWatchlistStatus.execute(1)).thenAnswer((_) async => true);
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(const LoadWatchlistTvStatus(1)),
    expect: () => [
      const WatchlistTvStatus(true),
    ],
    verify: (bloc) {
      verify(mockGetTvWatchlistStatus.execute(1));
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Message, Status(true)] when tv is added to watchlist',
    build: () {
      when(mockSaveTvWatchlist.execute(tTvDetail))
          .thenAnswer((_) async => const Right('Added to Watchlist'));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(AddWatchlistTv(tTvDetail)),
    expect: () => [
      const WatchlistTvMessage('Added to Watchlist'),
      const WatchlistTvStatus(true),
    ],
    verify: (bloc) {
      verify(mockSaveTvWatchlist.execute(tTvDetail));
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Error] when add watchlist fails',
    build: () {
      when(mockSaveTvWatchlist.execute(tTvDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Database Failure')));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(AddWatchlistTv(tTvDetail)),
    expect: () => [
      const WatchlistTvError('Database Failure'),
    ],
    verify: (bloc) {
      verify(mockSaveTvWatchlist.execute(tTvDetail));
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Message, Status(false)] when tv is removed from watchlist',
    build: () {
      when(mockRemoveTvWatchlist.execute(tTvDetail))
          .thenAnswer((_) async => const Right('Removed from Watchlist'));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(RemoveWatchlistTv(tTvDetail)),
    expect: () => [
      const WatchlistTvMessage('Removed from Watchlist'),
      const WatchlistTvStatus(false),
    ],
    verify: (bloc) {
      verify(mockRemoveTvWatchlist.execute(tTvDetail));
    },
  );

  blocTest<WatchlistTvBloc, WatchlistTvState>(
    'Should emit [Error] when remove watchlist fails',
    build: () {
      when(mockRemoveTvWatchlist.execute(tTvDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Database Failure')));
      return watchlistTvBloc;
    },
    act: (bloc) => bloc.add(RemoveWatchlistTv(tTvDetail)),
    expect: () => [
      const WatchlistTvError('Database Failure'),
    ],
    verify: (bloc) {
      verify(mockRemoveTvWatchlist.execute(tTvDetail));
    },
  );
}