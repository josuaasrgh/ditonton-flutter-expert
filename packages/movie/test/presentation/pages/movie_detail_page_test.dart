import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/entities/genre.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie/domain/entities/movie.dart';
import 'package:movie/domain/entities/movie_detail.dart';
import 'package:movie/presentation/bloc/movie_detail/movie_detail_bloc.dart';
import 'package:movie/presentation/bloc/movie_detail/movie_detail_event.dart';
import 'package:movie/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_bloc.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_event.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_state.dart';
import 'package:movie/presentation/pages/movie_detail_page.dart';

class MockMovieDetailBloc extends MockBloc<MovieDetailEvent, MovieDetailState>
    implements MovieDetailBloc {}

class MockWatchlistMovieBloc
    extends MockBloc<WatchlistMovieEvent, WatchlistMovieState>
    implements WatchlistMovieBloc {}

void main() {
  late MockMovieDetailBloc mockMovieDetailBloc;
  late MockWatchlistMovieBloc mockWatchlistMovieBloc;

  setUp(() {
    mockMovieDetailBloc = MockMovieDetailBloc();
    mockWatchlistMovieBloc = MockWatchlistMovieBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MovieDetailBloc>.value(value: mockMovieDetailBloc),
        BlocProvider<WatchlistMovieBloc>.value(value: mockWatchlistMovieBloc),
      ],
      child: MaterialApp(
        home: body,
      ),
    );
  }

  final tMovieDetail = MovieDetail(
    adult: false,
    backdropPath: 'backdropPath',
    genres: [Genre(id: 1, name: 'Action')],
    id: 1,
    originalTitle: 'originalTitle',
    overview: 'overview',
    posterPath: 'posterPath',
    releaseDate: 'releaseDate',
    runtime: 120,
    title: 'title',
    voteAverage: 1,
    voteCount: 1,
  );

  testWidgets(
      'Watchlist button should display add icon when movie not added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockMovieDetailBloc,
          const Stream<MovieDetailState>.empty(),
          initialState: MovieDetailHasData(tMovieDetail, const <Movie>[]),
        );
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: const WatchlistMovieStatus(false),
        );

        final watchlistButtonIcon = find.byIcon(Icons.add);

        await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

        expect(watchlistButtonIcon, findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display check icon when movie is added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockMovieDetailBloc,
          const Stream<MovieDetailState>.empty(),
          initialState: MovieDetailHasData(tMovieDetail, const <Movie>[]),
        );
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: const WatchlistMovieStatus(true),
        );

        final watchlistButtonIcon = find.byIcon(Icons.check);

        await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

        expect(watchlistButtonIcon, findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
          (WidgetTester tester) async {
        whenListen(
          mockMovieDetailBloc,
          const Stream<MovieDetailState>.empty(),
          initialState: MovieDetailHasData(tMovieDetail, const <Movie>[]),
        );
        whenListen(
          mockWatchlistMovieBloc,
          Stream<WatchlistMovieState>.fromIterable([
            const WatchlistMovieStatus(false),
            const WatchlistMovieMessage('Added to Watchlist'),
          ]),
          initialState: const WatchlistMovieStatus(false),
        );

        final watchlistButton = find.byType(FilledButton);

        await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

        expect(find.byIcon(Icons.add), findsOneWidget);

        await tester.tap(watchlistButton);
        await tester.pump();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Added to Watchlist'), findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
          (WidgetTester tester) async {
        whenListen(
          mockMovieDetailBloc,
          const Stream<MovieDetailState>.empty(),
          initialState: MovieDetailHasData(tMovieDetail, const <Movie>[]),
        );
        whenListen(
          mockWatchlistMovieBloc,
          Stream<WatchlistMovieState>.fromIterable([
            const WatchlistMovieStatus(false),
            const WatchlistMovieMessage('Failed'),
          ]),
          initialState: const WatchlistMovieStatus(false),
        );

        final watchlistButton = find.byType(FilledButton);

        await tester.pumpWidget(makeTestableWidget(const MovieDetailPage(id: 1)));

        expect(find.byIcon(Icons.add), findsOneWidget);

        await tester.tap(watchlistButton);
        await tester.pump();

        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('Failed'), findsOneWidget);
      });
}