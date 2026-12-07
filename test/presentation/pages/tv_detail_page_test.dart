import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/pages/tv_detail_page.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'tv_detail_page_test.mocks.dart';

@GenerateMocks([TvDetailNotifier])
void main() {
  late MockTvDetailNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockTvDetailNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvDetailNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: body,
        onGenerateRoute: (_) => MaterialPageRoute(
          builder: (_) => Scaffold(body: Text('Recommendation Detail')),
        ),
      ),
    );
  }

  testWidgets('Page should display progress bar when loading',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loading);

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

  testWidgets('Page should display error message when Error',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Error);
        when(mockNotifier.message).thenReturn('Failed to load');

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        expect(find.text('Failed to load'), findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display add icon when TV not added to watchlist',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tv).thenReturn(testTvDetail);
        when(mockNotifier.recommendationState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tvRecommendations).thenReturn(<Tv>[testTv]);
        when(mockNotifier.isAddedToWatchlist).thenReturn(false);

        tester.view.physicalSize = Size(800, 1800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        expect(find.byIcon(Icons.add), findsOneWidget);
        expect(find.text('Seasons'), findsOneWidget);
        expect(find.byType(ListView), findsWidgets);
      });

  testWidgets(
      'Watchlist button should display check icon and remove from watchlist on tap',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tv).thenReturn(testTvDetail);
        when(mockNotifier.recommendationState).thenReturn(RequestState.Loading);
        when(mockNotifier.tvRecommendations).thenReturn(<Tv>[]);
        when(mockNotifier.isAddedToWatchlist).thenReturn(true);
        when(mockNotifier.watchlistMessage).thenReturn('Removed from Watchlist');

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        expect(find.byIcon(Icons.check), findsOneWidget);

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Removed from Watchlist'), findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display Snackbar when added to watchlist',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tv).thenReturn(testTvDetail);
        when(mockNotifier.recommendationState).thenReturn(RequestState.Error);
        when(mockNotifier.message).thenReturn('Recommendation Error');
        when(mockNotifier.tvRecommendations).thenReturn(<Tv>[]);
        when(mockNotifier.isAddedToWatchlist).thenReturn(false);
        when(mockNotifier.watchlistMessage).thenReturn('Added to Watchlist');

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        expect(find.text('Recommendation Error'), findsOneWidget);

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Added to Watchlist'), findsOneWidget);
      });

  testWidgets(
      'Watchlist button should display AlertDialog when add to watchlist failed',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tv).thenReturn(testTvDetail);
        when(mockNotifier.recommendationState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tvRecommendations).thenReturn(<Tv>[]);
        when(mockNotifier.isAddedToWatchlist).thenReturn(false);
        when(mockNotifier.watchlistMessage).thenReturn('Failed');

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        await tester.tap(find.byType(FilledButton));
        await tester.pump();

        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('Failed'), findsOneWidget);
      });

  testWidgets(
      'Page should navigate when recommendation item is tapped',
          (WidgetTester tester) async {
        when(mockNotifier.tvState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tv).thenReturn(testTvDetail);
        when(mockNotifier.recommendationState).thenReturn(RequestState.Loaded);
        when(mockNotifier.tvRecommendations).thenReturn(<Tv>[testTv]);
        when(mockNotifier.isAddedToWatchlist).thenReturn(false);

        tester.view.physicalSize = Size(800, 2400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);

        await tester.pumpWidget(_makeTestableWidget(TvDetailPage(id: 1)));

        final recommendationItem = find.descendant(
          of: find.byType(ListView),
          matching: find.byType(InkWell),
        );
        await tester.ensureVisible(recommendationItem);
        await tester.tap(recommendationItem);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        expect(find.text('Recommendation Detail'), findsOneWidget);
      });
}