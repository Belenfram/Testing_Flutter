import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:integration_test/integration_test.dart';
import 'package:testing_demo/main.dart' as app;

void main() {
  // Inicializa el framework de integration_test
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Pruebas de integración E2E', () {
    testWidgets('Flujo completo: incrementar contador varias veces',
        (WidgetTester tester) async {
      // 1. Lanzar la app
      app.main();
      await tester.pumpAndSettle();

      // 2. Verificar estado inicial
      expect(find.text('0'), findsOneWidget);
      expect(find.text('You have pushed the button this many times:'),
          findsOneWidget);

      // 3. Tocar el botón de incremento 3 veces
      final botonMas = find.byTooltip('Increment');

      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('3'), findsOneWidget);

      // 4. Verificar que los textos anteriores ya no existen
      expect(find.text('0'), findsNothing);
      expect(find.text('1'), findsNothing);
    });

    testWidgets('Verificar elementos de la UI', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Verificar que existe el título
      expect(find.text('Flutter Demo Home Page'), findsOneWidget);

      // Verificar que existe el botón flotante
      expect(find.byTooltip('Increment'), findsOneWidget);

      // Verificar que existe el ícono de suma
      expect(find.byIcon(Icons.add), findsOneWidget);
    });
  });
}