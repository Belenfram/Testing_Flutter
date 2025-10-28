import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:testing_demo/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Pruebas de integración E2E', () {
    testWidgets('Flujo completo: arranque, navegación e interacción',
        (WidgetTester tester) async {
      // 1. ARRANQUE - Lanzar la app
      app.main();
      await tester.pumpAndSettle();

      // Verificar que la app arrancó correctamente
      expect(find.text('Flutter Demo Home Page'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      // 2. INTERACCIÓN - Incrementar contador
      final botonMas = find.byIcon(Icons.add);

      // Incrementar 3 veces
      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('2'), findsOneWidget);

      await tester.tap(botonMas);
      await tester.pumpAndSettle();
      expect(find.text('3'), findsOneWidget);

      // 3. NAVEGACIÓN - Ir a pantalla de detalles
      final botonDetalles = find.text('Ver Detalles');  // ← CORRECTO EN ESPAÑOL
      expect(botonDetalles, findsOneWidget);

      await tester.tap(botonDetalles);
      await tester.pumpAndSettle();

      // Verificar que navegamos a la pantalla de detalles
      expect(find.text('Detalles del Contador'), findsOneWidget);  // ← CORRECTO
      expect(find.text('Valor actual del contador:'), findsOneWidget);
      expect(find.text('3'), findsOneWidget); // El contador debe ser 3

      // 4. NAVEGACIÓN - Volver a pantalla principal
      final botonVolver = find.text('Volver');
      expect(botonVolver, findsOneWidget);

      await tester.tap(botonVolver);
      await tester.pumpAndSettle();

      // Verificar que volvimos a la pantalla principal
      expect(find.text('Flutter Demo Home Page'), findsOneWidget);
      expect(find.text('3'), findsOneWidget); // El contador conserva su valor

      // Verificar que ya no estamos en detalles
      expect(find.text('Detalles del Contador'), findsNothing);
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

      // Verificar que existe el botón de detalles
      expect(find.text('Ver Detalles'), findsOneWidget);  // ← CORRECTO
      expect(find.byIcon(Icons.info), findsOneWidget);
    });
  });
}