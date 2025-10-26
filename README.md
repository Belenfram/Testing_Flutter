# Testing Demo - Flutter

Proyecto de demostración completo de **testing en Flutter** incluyendo pruebas unitarias, de widgets, de integración, golden tests, análisis estático y pruebas de rendimiento.


## Tipos de Tests Incluidos

### 1. Tests Unitarios (`test/calc_test.dart`)
Prueba funciones y clases aisladas sin dependencias de UI.
```bash
flutter test test/calc_test.dart
```

### 2. Tests de Widget (`test/widget_test.dart`)
Prueba componentes de UI de forma aislada.
```bash
flutter test test/widget_test.dart
```

### 3. Tests de Integración (`integration_test/app_test.dart`)
Prueba flujos completos de usuario en la app.
```bash
flutter test integration_test/app_test.dart
```

### 4. Golden Tests (`test/goldens/`)
Compara capturas de pantalla contra imágenes de referencia.
```bash
# Generar imágenes golden
flutter test --update-goldens test/goldens/

# Comparar contra golden
flutter test test/goldens/
```

### 5. Análisis Estático
Verifica calidad de código y cumplimiento de reglas de lint.
```bash
flutter analyze
```


## Requisitos

- **Flutter SDK**: >= 3.24.0
- **Dart SDK**: >= 3.5.0
- Dispositivo físico o emulador para tests de integración


## Ejecución de Tests

### Ejecutar TODOS los tests
```bash
flutter test
```

### Tests por categoría
```bash
# Solo unitarios
flutter test test/calc_test.dart

# Solo widgets
flutter test test/widget_test.dart

# Solo integración (requiere emulador)
flutter test integration_test/

# Solo golden tests
flutter test test/goldens/
```

## Resultados de Tests

### Cobertura
```
Tests Unitarios:     5/5 ✅
Tests de Widget:     2/2 ✅
Tests Integración:   2/2 ✅
Golden Tests:        4/4 ✅
Análisis Estático:   0 issues ✅
```

## 👤 Autor

Creado por: **Yeimy Belen Huchim Onofre**

Proyecto desarrollado como parte del aprendizaje de testing en Flutter y mejores prácticas de DevOps.
