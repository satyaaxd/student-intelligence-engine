import 'package:flutter_test/flutter_test.dart';
import 'package:student_intelligence_engine/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: SieApp()));
    expect(find.text('Build with context.'), findsOneWidget);
  });
}