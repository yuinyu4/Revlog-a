import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revlog/app.dart';

void main() {
  testWidgets('App launches and shows onboarding', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: RevlogApp()),
    );
    await tester.pump();
    expect(find.text('REVLOG'), findsWidgets);
  });
}
