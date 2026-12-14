import 'package:ditonton/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('end-to-end navigation between Movies, TV Series, and Watchlist',
          (WidgetTester tester) async {
        final originalOnError = FlutterError.onError;
        await app.main();
        FlutterError.onError = originalOnError;

        await tester.pumpAndSettle();

        expect(find.text('Ditonton'), findsOneWidget);

        // Buka Drawer dan pindah ke halaman TV Series
        await tester.tap(find.byIcon(Icons.menu));
        await tester.pumpAndSettle();

        await tester.tap(find.text('TV Series'));
        await tester.pumpAndSettle();

        expect(find.text('TV Series'), findsOneWidget);
        expect(find.text('On The Air'), findsOneWidget);

        // Buka Drawer dan pindah ke halaman Watchlist
        await tester.tap(find.byIcon(Icons.menu));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Watchlist'));
        await tester.pumpAndSettle();

        expect(find.text('Watchlist'), findsOneWidget);
      });
}