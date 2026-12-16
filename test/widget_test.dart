
import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_list_new/main.dart';

void main() {
  testWidgets('DailyDoo app launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TodoListApp());

    await tester.pump(const Duration(seconds: 6));

    expect(find.byType(TodoListApp), findsOneWidget);
  });
}
