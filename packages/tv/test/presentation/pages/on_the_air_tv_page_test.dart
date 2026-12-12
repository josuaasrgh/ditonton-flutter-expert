import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tv/domain/entities/tv.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_bloc.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_event.dart';
import 'package:tv/presentation/bloc/on_the_air_tv/on_the_air_tv_state.dart';
import 'package:tv/presentation/pages/on_the_air_tv_page.dart';

class MockOnTheAirTvBloc extends MockBloc<OnTheAirTvEvent, OnTheAirTvState>
    implements OnTheAirTvBloc {}

void main() {
  late MockOnTheAirTvBloc mockOnTheAirTvBloc;

  setUp(() {
    mockOnTheAirTvBloc = MockOnTheAirTvBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return BlocProvider<OnTheAirTvBloc>.value(
      value: mockOnTheAirTvBloc,
      child: MaterialApp(
        home: body,
      ),
    );
  }

  testWidgets('Page should display center progress bar when loading',
          (WidgetTester tester) async {
        whenListen(
          mockOnTheAirTvBloc,
          const Stream<OnTheAirTvState>.empty(),
          initialState: OnTheAirTvLoading(),
        );

        final progressBarFinder = find.byType(CircularProgressIndicator);
        final centerFinder = find.byType(Center);

        await tester.pumpWidget(makeTestableWidget(const OnTheAirTvPage()));

        expect(centerFinder, findsOneWidget);
        expect(progressBarFinder, findsOneWidget);
      });

  testWidgets('Page should display ListView when data is loaded',
          (WidgetTester tester) async {
        whenListen(
          mockOnTheAirTvBloc,
          const Stream<OnTheAirTvState>.empty(),
          initialState: const OnTheAirTvHasData(<Tv>[]),
        );

        final listViewFinder = find.byType(ListView);

        await tester.pumpWidget(makeTestableWidget(const OnTheAirTvPage()));

        expect(listViewFinder, findsOneWidget);
      });

  testWidgets('Page should display text with message when Error',
          (WidgetTester tester) async {
        whenListen(
          mockOnTheAirTvBloc,
          const Stream<OnTheAirTvState>.empty(),
          initialState: const OnTheAirTvError('Error message'),
        );

        final textFinder = find.byKey(const Key('error_message'));

        await tester.pumpWidget(makeTestableWidget(const OnTheAirTvPage()));

        expect(textFinder, findsOneWidget);
      });
}