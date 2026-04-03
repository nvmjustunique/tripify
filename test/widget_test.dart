import 'package:flutter_test/flutter_test.dart';
import 'package:tripify/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('App starts and shows Home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: TripifyApp()));

    // Verify that the Home screen is shown.
    expect(find.text('Search'), findsOneWidget);
  });
}
