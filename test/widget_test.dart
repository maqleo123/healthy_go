import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_go/main.dart';

void main() {
  testWidgets('La app Healthy Go inicia correctamente', (
    WidgetTester tester,
  ) async {
    // Inicia la app
    await tester.pumpWidget(const AplicacionHealthyGo());

    // Verifica que la app se cargó
    expect(find.byType(AplicacionHealthyGo), findsOneWidget);
  });
}
