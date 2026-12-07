import 'package:flutter_test/flutter_test.dart';
import 'package:ryadom/main.dart';

void main() {
  testWidgets('Открывается экран приёма и работает подтверждение', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RyadomApp());

    expect(find.text('Нина Петровна'), findsOneWidget);
    expect(find.text('2 из 4 приёмов сегодня'), findsOneWidget);

    await tester.tap(find.text('Выпила'));
    await tester.pumpAndSettle();

    expect(find.text('АТОРВАСТАТИН'), findsOneWidget);
    expect(find.text('3 из 4 приёмов сегодня'), findsOneWidget);
  });
}
