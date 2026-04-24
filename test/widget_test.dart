import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:football_score_app/main.dart';
import 'package:football_score_app/providers/football_provider.dart';

void main() {
  testWidgets('App renders without crash', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => FootballProvider(),
        child: const FootballApp(),
      ),
    );
    expect(find.text('Football Scores'), findsOneWidget);
  });
}
