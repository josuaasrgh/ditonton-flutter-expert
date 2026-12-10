import 'package:movie/presentation/pages/movie_detail_page.dart';
import 'package:movie/presentation/widgets/movie_card_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';

void main() {
  testWidgets('MovieCard should display title, overview, and navigate on tap',
          (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(body: MovieCard(testMovie)),
            onGenerateRoute: (settings) {
              if (settings.name == MovieDetailPage.ROUTE_NAME) {
                return MaterialPageRoute(
                  builder: (_) => Scaffold(body: Text('Movie Detail Route')),
                );
              }
              return null;
            },
          ),
        );

        expect(find.text('Spider-Man'), findsOneWidget);
        expect(find.text(testMovie.overview!), findsOneWidget);

        await tester.tap(find.byType(InkWell));
        await tester.pumpAndSettle();

        expect(find.text('Movie Detail Route'), findsOneWidget);
      });
}