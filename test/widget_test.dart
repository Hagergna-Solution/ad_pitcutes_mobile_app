import 'package:flutter_test/flutter_test.dart';
import 'package:ad_pictures/main.dart';

void main() {
  testWidgets('App builds without error', (WidgetTester tester) async {
    await tester.pumpWidget(const AdPicturesApp());
  });
}
