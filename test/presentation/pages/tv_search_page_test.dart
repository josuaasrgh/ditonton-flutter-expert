import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/presentation/pages/tv_search_page.dart';
import 'package:ditonton/presentation/provider/tv_search_notifier.dart';
import 'package:ditonton/presentation/widgets/tv_card_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:provider/provider.dart';

import '../../dummy_data/dummy_objects.dart';
import 'tv_search_page_test.mocks.dart';

@GenerateMocks([TvSearchNotifier])
void main() {
  late MockTvSearchNotifier mockNotifier;

  setUp(() {
    mockNotifier = MockTvSearchNotifier();
  });

  Widget _makeTestableWidget(Widget body) {
    return ChangeNotifierProvider<TvSearchNotifier>.value(
      value: mockNotifier,
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should trigger search on text submit and display TvCard',
          (WidgetTester tester) async {
        when(mockNotifier.state).thenReturn(RequestState.Loaded);
        when(mockNotifier.searchResult).thenReturn([testTv]);

        await tester.pumpWidget(_makeTestableWidget(TvSearchPage()));

        await tester.enterText(find.byType(TextField), 'Game');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pump();

        verify(mockNotifier.fetchTvSearch('Game'));
        expect(find.byType(ListView), findsOneWidget);
        expect(find.byType(TvCard), findsOneWidget);
      });

  testWidgets('Page should display progress bar when loading',
          (WidgetTester tester) async {
        when(mockNotifier.state).thenReturn(RequestState.Loading);

        await tester.pumpWidget(_makeTestableWidget(TvSearchPage()));

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      });

  testWidgets('Page should display empty container when Error',
          (WidgetTester tester) async {
        when(mockNotifier.state).thenReturn(RequestState.Error);

        await tester.pumpWidget(_makeTestableWidget(TvSearchPage()));

        expect(find.byType(ListView), findsNothing);
      });
}