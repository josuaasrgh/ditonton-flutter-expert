import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie/domain/entities/movie.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_bloc.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_event.dart';
import 'package:movie/presentation/bloc/watchlist_movie/watchlist_movie_state.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_bloc.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_event.dart';
import 'package:tv/presentation/bloc/watchlist_tv/watchlist_tv_state.dart';

class MockWatchlistMovieBloc
    extends MockBloc<WatchlistMovieEvent, WatchlistMovieState>
    implements WatchlistMovieBloc {}

class MockWatchlistTvBloc extends MockBloc<WatchlistTvEvent, WatchlistTvState>
    implements WatchlistTvBloc {}

void main() {
  late MockWatchlistMovieBloc mockWatchlistMovieBloc;
  late MockWatchlistTvBloc mockWatchlistTvBloc;

  setUp(() {
    mockWatchlistMovieBloc = MockWatchlistMovieBloc();
    mockWatchlistTvBloc = MockWatchlistTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistMovieBloc>.value(value: mockWatchlistMovieBloc),
        BlocProvider<WatchlistTvBloc>.value(value: mockWatchlistTvBloc),
      ],
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Movies tab should display center progress bar when loading',
          (WidgetTester tester) async {
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: WatchlistMovieLoading(),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: WatchlistTvEmpty(),
        );

        final progressBarFinder = find.byType(CircularProgressIndicator);
        final centerFinder = find.descendant(
          of: find.byType(TabBarView),
          matching: find.byType(Center),
        );

        await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

        expect(centerFinder, findsOneWidget);
        expect(progressBarFinder, findsOneWidget);
      });

  testWidgets('Movies tab should display ListView when data is loaded',
          (WidgetTester tester) async {
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: const WatchlistMovieHasData(<Movie>[]),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: WatchlistTvEmpty(),
        );

        final listViewFinder = find.byType(ListView);

        await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

        expect(listViewFinder, findsOneWidget);
      });

  testWidgets('Movies tab should display text with message when Error',
          (WidgetTester tester) async {
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: const WatchlistMovieError('Error message'),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: WatchlistTvEmpty(),
        );

        final textFinder = find.byKey(const Key('error_message'));

        await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

        expect(textFinder, findsOneWidget);
      });

  testWidgets('TV Series tab should display ListView when data is loaded',
          (WidgetTester tester) async {
        whenListen(
          mockWatchlistMovieBloc,
          const Stream<WatchlistMovieState>.empty(),
          initialState: WatchlistMovieEmpty(),
        );
        whenListen(
          mockWatchlistTvBloc,
          const Stream<WatchlistTvState>.empty(),
          initialState: const WatchlistTvHasData(<Tv>[]),
        );

        await tester.pumpWidget(makeTestableWidget(const WatchlistMoviesPage()));

        await tester.tap(find.text('TV Series'));
        await tester.pumpAndSettle();

        expect(find.byType(ListView), findsOneWidget);
      });
}