import 'package:flutter_test/flutter_test.dart';
import 'package:petdev/core/app.dart';

void main() {
  testWidgets('DevPet app builds', (tester) async {

    await tester.pumpWidget(
      const DevPetApp(),
    );

    await tester.pump();

    expect(
      find.byType(DevPetApp),
      findsOneWidget,
    );
  });
}