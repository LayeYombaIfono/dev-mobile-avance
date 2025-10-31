import 'package:activite_acces_api/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Prévision interface renders expected texts', (WidgetTester tester) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const MonApplication());

    // Verify the AppBar title and body text are present.
    expect(find.text('Prévision météo'), findsOneWidget);
    expect(find.text('Prévision'), findsOneWidget);
  });
}
