import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_1/main.dart';

void main() {
  testWidgets('La pantalla principal carga correctamente', (
    WidgetTester tester,
  ) async {
    // Autor: Jose Abraham Cruz Sanchez
    // Esta prueba verifica que el menú principal se muestre al iniciar la app.
    await tester.pumpWidget(const AnimacionesApp());

    expect(find.text('Animaciones en Flutter'), findsOneWidget);
    expect(find.text('Animación Implícita'), findsOneWidget);
    expect(find.text('Animación Explícita'), findsOneWidget);
  });
}
