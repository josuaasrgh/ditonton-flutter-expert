import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/presentation/bloc/tv_search/tv_search_bloc.dart';
import 'package:tv/presentation/bloc/tv_search/tv_search_event.dart';
import 'package:tv/presentation/bloc/tv_search/tv_search_state.dart';
import 'package:tv/presentation/pages/tv_search_page.dart';

class MockTvSearchBloc extends MockBloc<TvSearchEvent, TvSearchState>
    implements TvSearchBloc {}

void main() {
  late MockTvSearchBloc mockTvSearchBloc;

  setUp(() {
    mockTvSearchBloc = MockTvSearchBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<TvSearchBloc>.value(
      value: mockTvSearchBloc,
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should display progress bar when loading',
          (WidgetTester tester) async {
        whenListen(
          mockTvSearchBloc,
          const Stream<TvSearchState>.empty(),
          initialState: TvSearchLoading(),
        );

        final progressFinder = find.byType(CircularProgressIndicator);

        await tester.pumpWidget(makeTestableWidget(const TvSearchPage()));

        expect(progressFinder, findsOneWidget);
      });

  testWidgets('Page should display ListView when data is loaded',
          (WidgetTester tester) async {
        whenListen(
          mockTvSearchBloc,
          const Stream<TvSearchState>.empty(),
          initialState: const TvSearchHasData(<Tv>[]),
        );

        final listViewFinder = find.byType(ListView);

        await tester.pumpWidget(makeTestableWidget(const TvSearchPage()));

        expect(listViewFinder, findsOneWidget);
      });

  testWidgets('Page should display text with message when Error',
          (WidgetTester tester) async {
        whenListen(
          mockTvSearchBloc,
          const Stream<TvSearchState>.empty(),
          initialState: const TvSearchError('Error message'),
        );

        await tester.pumpWidget(makeTestableWidget(const TvSearchPage()));

        expect(find.text('Error message'), findsOneWidget);
      });
}