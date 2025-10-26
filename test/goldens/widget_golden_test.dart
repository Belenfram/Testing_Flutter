// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:testing_demo/main.dart';

void main() {
  // Configuración necesaria para golden tests
  setUpAll(() async {
    // Carga fuentes personalizadas si las usas
    await loadAppFonts();
  });

  group('Golden Tests - Home Page', () {
    testGoldens('Home page render en múltiples dispositivos',
        (WidgetTester tester) async {
      // Widget a probar
      final widget = MaterialApp(
        home: MyHomePage(title: 'Flutter Demo Home Page'),
      );

      // Builder para pruebas en múltiples tamaños
      final builder = DeviceBuilder()
        ..overrideDevicesForAllScenarios(devices: [
          Device.phone,      // Teléfono estándar
          Device.tabletLandscape, // Tablet horizontal
          Device.iphone11,   // iPhone 11 específico
        ])
        ..addScenario(
          widget: widget,
          name: 'default_state',
        );

      // Genera y compara con golden
      await tester.pumpDeviceBuilder(builder);
      await screenMatchesGolden(tester, 'home_page_multi_device');
    });

    testGoldens('Contador con valor específico', (WidgetTester tester) async {
      // Widget personalizado para mostrar contador en 5
      final widget = MaterialApp(
        home: Builder(
          builder: (context) {
            return Scaffold(
              appBar: AppBar(
                title: Text('Flutter Demo Home Page'),
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'You have pushed the button this many times:',
                    ),
                    Text(
                      '5',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      await tester.pumpWidgetBuilder(widget);
      await screenMatchesGolden(tester, 'contador_en_5');
    });

    testGoldens('Botón flotante aislado', (WidgetTester tester) async {
      // Probar solo el FloatingActionButton
      final widget = MaterialApp(
        home: Scaffold(
          body: Center(
            child: FloatingActionButton(
              onPressed: () {},
              tooltip: 'Increment',
              child: Icon(Icons.add),
            ),
          ),
        ),
      );

      await tester.pumpWidgetBuilder(widget);
      await screenMatchesGolden(tester, 'floating_button');
    });
  });

  group('Golden Tests - Calculator Widget', () {
    testGoldens('Widget de calculadora personalizado',
        (WidgetTester tester) async {
      // Crea un widget personalizado simple
      final widget = MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text('Calculator')),
          body: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Resultado: 42',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  child: Text('Calcular'),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpWidgetBuilder(widget);
      await screenMatchesGolden(tester, 'calculator_widget');
    });
  });
}