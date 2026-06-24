// Smoke test: the app boots and shows the board with the opening status line.

import 'package:flutter_test/flutter_test.dart';

import 'package:idioticchess/main.dart';

void main() {
  testWidgets('app boots and shows the board', (WidgetTester tester) async {
    await tester.pumpWidget(const ChessApp());

    expect(find.text('Idiotic Chess'), findsOneWidget);
    expect(find.text('Your move.'), findsOneWidget);
    expect(find.text('New game'), findsOneWidget);
  });
}
