import 'package:flutter_test/flutter_test.dart';

import 'package:event_hub/main.dart';

void main() {
  testWidgets('EventHub app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EventHubApp());
    expect(find.text('EventHub'), findsOneWidget);
    expect(find.text('Добавить'), findsOneWidget);
  });
}
