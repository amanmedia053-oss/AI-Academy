import 'package:flutter_test/flutter_test.dart';
import 'package:ai_academy/main.dart';

void main() {
  testWidgets('AI Academy home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const AcademyApp());
    expect(find.text('AI ACADEMY'), findsOneWidget);
    expect(find.text('د زده‌کړې لارې'), findsOneWidget);
  });
}
