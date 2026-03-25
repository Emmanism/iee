import 'package:flutter_test/flutter_test.dart';

import 'package:test_ietech/main.dart';

void main() {
  testWidgets('Login screen shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const Lisa());
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
  });
}
