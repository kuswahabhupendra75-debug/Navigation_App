import 'package:flutter_test/flutter_test.dart';

import 'package:multi_screen/main.dart';

void main() {
  testWidgets('Navigation App Test', (WidgetTester tester) async {
    // 👉 App load करो
    await tester.pumpWidget(const MyAppMain());

    // 👉 Home page check
    expect(find.text('Home Route'), findsOneWidget);
    expect(find.text('Go to Second Page'), findsOneWidget);

    // 👉 Button tap करो
    await tester.tap(find.text('Go to Second Page'));
    await tester.pumpAndSettle();

    // 👉 Second page check
    expect(find.text('Second Route'), findsOneWidget);
    expect(find.text('Go Back'), findsOneWidget);
  });
}
