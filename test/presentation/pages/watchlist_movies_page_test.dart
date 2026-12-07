import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/watchlist_movies_page.dart';
import 'package:ditonton/presentation/provider/watchlist_movie_notifier.dart';
import 'package:ditonton/presentation/provider/watchlist_tv_notifier.dart';
import 'package:ditonton/presentation/widgets/movie_card_list.dart';
import 'package:ditonton/presentation/widgets/tv_card_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'watchlist_movies_page_test.mocks.dart';

@GenerateMocks([WatchlistMovieNotifier, WatchlistTvNotifier])
void main() {
  late MockWatchlistMovieNotifier mockMovieNotifier;
  late MockWatchlistTvNotifier mockTvNotifier;

  setUp(() {
    mockMovieNotifier = MockWatchlistMovieNotifier();
    mockTvNotifier = MockWatchlistTvNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<WatchlistMovieNotifier>.value(
          value: mockMovieNotifier,
        ),
        ChangeNotifierProvider<WatchlistTvNotifier>.value(
          value: mockTvNotifier,
        ),
      ],
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should display progress bar when loading',
          (WidgetTester tester) async {
        when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Loading);
        when(mockTvNotifier.watchlistState).thenReturn(RequestState.Loading);

        await tester.pumpWidget(_makeTestableWidget(WatchlistMoviesPage()));

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

  testWidgets('Page should display MovieCard and TvCard when data is loaded',
          (WidgetTester tester) async {
        when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Loaded);
        when(mockMovieNotifier.watchlistMovies).thenReturn([testWatchlistMovie]);
        when(mockTvNotifier.watchlistState).thenReturn(RequestState.Loaded);
        when(mockTvNotifier.watchlistTv).thenReturn([testWatchlistTv]);

        await tester.pumpWidget(_makeTestableWidget(WatchlistMoviesPage()));

        expect(find.byType(MovieCard), findsOneWidget);

        await tester.tap(find.text('TV Series'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        expect(find.byType(TvCard), findsOneWidget);
      });

  testWidgets('Page should display error messages when Error',
          (WidgetTester tester) async {
        when(mockMovieNotifier.watchlistState).thenReturn(RequestState.Error);
        when(mockMovieNotifier.message).thenReturn('Movie Error');
        when(mockTvNotifier.watchlistState).thenReturn(RequestState.Error);
        when(mockTvNotifier.message).thenReturn('TV Error');

        await tester.pumpWidget(_makeTestableWidget(WatchlistMoviesPage()));

        expect(find.byKey(Key('error_message')), findsOneWidget);

        await tester.tap(find.text('TV Series'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        expect(find.byKey(Key('error_message_tv')), findsOneWidget);
      });
}