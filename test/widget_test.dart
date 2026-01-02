import 'package:flutter_test/flutter_test.dart';
import 'package:newproject2/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Just verify the app builds
    expect(find.byType(MyApp), findsOneWidget);
  });
}
