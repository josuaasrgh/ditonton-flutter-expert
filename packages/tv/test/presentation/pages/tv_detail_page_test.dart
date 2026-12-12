import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/entities/genre.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/domain/entities/tv_detail.dart';
import 'package:tv/presentation/bloc/tv_detail/tv_detail_bloc.dart';
import 'package:tv/presentation/bloc/tv_detail/tv_detail_event.dart';
import 'package:tv/presentation/bloc/tv_detail/tv_detail_state.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_bloc.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_event.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';
import 'package:tv/presentation/pages/tv_detail_page.dart';

class MockTvDetailBloc extends MockBloc<TvDetailEvent, TvDetailState>
    implements TvDetailBloc {}

class MockWatchlistTvBloc extends MockBloc<WatchlistTvEvent, WatchlistTvState>
    implements WatchlistTvBloc {}

void main() {
  late MockTvDetailBloc mockTvDetailBloc;
  late MockWatchlistTvBloc mockWatchlistTvBloc;

  setUp(() {
    mockTvDetailBloc = MockTvDetailBloc();
    mockWatchlistTvBloc = MockWatchlistTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TvDetailBloc>.value(value: mockTvDetailBloc),
        BlocProvider<WatchlistTvBloc>.value(value: mockWatchlistTvBloc),
      ],
      child: MaterialApp(
        home: body,
      ),
    );
  }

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

  testWidgets(
      'Watchlist button should display add icon when tv not added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockTvDetailBloc,
          const Stream<TvDetailState>.empty(),
          initialState: TvDetailHasData(tTvDetail, const <Tv>[]),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: const WatchlistTvStatus(false),
        );

        final watchlistButtonIcon = find.byIcon(Icons.add);

        await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

        expect(watchlistButtonIcon, findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display check icon when tv is added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockTvDetailBloc,
          const Stream<TvDetailState>.empty(),
          initialState: TvDetailHasData(tTvDetail, const <Tv>[]),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: const WatchlistTvStatus(true),
        );

        final watchlistButtonIcon = find.byIcon(Icons.check);

        await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

        expect(watchlistButtonIcon, findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockTvDetailBloc,
          const Stream<TvDetailState>.empty(),
          initialState: TvDetailHasData(tTvDetail, const <Tv>[]),
        );
        whenListen(
          mockWatchlistTvBloc,
          Stream<WatchlistTvState>.fromIterable([
            const WatchlistTvStatus(false),
            const WatchlistTvMessage('Added to Watchlist'),
          ]),
          initialState: const WatchlistTvStatus(false),
        );

        final watchlistButton = find.byType(FilledButton);

        await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

        expect(find.byIcon(Icons.add), findsOneWidget);

        await tester.tap(watchlistButton, warnIfMissed: false);
        await tester.pump();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Added to Watchlist'), findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
          (WidgetTester tester) async {
        whenListen(
          mockTvDetailBloc,
          const Stream<TvDetailState>.empty(),
          initialState: TvDetailHasData(tTvDetail, const <Tv>[]),
        );
        whenListen(
          mockWatchlistTvBloc,
          Stream<WatchlistTvState>.fromIterable([
            const WatchlistTvStatus(false),
            const WatchlistTvMessage('Failed'),
          ]),
          initialState: const WatchlistTvStatus(false),
        );

        final watchlistButton = find.byType(FilledButton);

        await tester.pumpWidget(makeTestableWidget(const TvDetailPage(id: 1)));

        expect(find.byIcon(Icons.add), findsOneWidget);

        await tester.tap(watchlistButton, warnIfMissed: false);
        await tester.pump();

        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('Failed'), findsOneWidget);
      });
}