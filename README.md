# Testing Demo - Flutter

## 📋 Contenido

- **Tests Unitarios**: Lógica de negocio aislada
- **Tests de Widget**: Componentes UI
- **Tests de Integración E2E**: Flujos completos con navegación
- **Golden Tests**: Regresión visual multi-dispositivo
- **Análisis Estático**: Linting y calidad de código
- **Pruebas de Rendimiento**: DevTools y Performance Overlay
- **Pruebas de Carga API**: k6 con métricas p95/p99

---

## 📁 Estructura del Proyecto
```
testing_demo/
├── lib/
│   ├── main.dart                      # App principal con navegación
│   ├── details_screen.dart            # Pantalla de detalles
│   └── calculator.dart                # Lógica de negocio
│
├── test/
│   ├── calc_test.dart                 # 5 tests unitarios
│   ├── widget_test.dart               # 3 tests de widget
│   └── goldens/
│       ├── widget_golden_test.dart    # Tests visuales
│       ├── failures/                   # 4 imágenes de error intencional
│       └── goldens/                   # 4 imágenes de referencia
│
├── integration_test/
│   └── app_test.dart                  # 2 tests E2E (navegación completa)
│
├── performance_tests/
│   ├── api_load_test.js               # Script k6 para pruebas de carga
│
├── docs/
│   ├── LINT_CONFIG.md                 # Configuración de análisis estático
│   └── PERFORMANCE_GUIDE.md           # Guía de rendimiento
│
├── analysis_options.yaml              # Reglas de lint
├── pubspec.yaml                       # Dependencias
├── README.md                          # Este archivo
│
├──assets/                             # Imágenes
```

## Ejecución de Tests

### Tests Unitarios (5 tests)
```bash
# Comando para probar por separado las pruebas unitarias:
flutter test test/calc_test.dart
```
![Tests Unitarios](assets/unitario.png)


**Output esperado:**
```
00:02 +5: All tests passed!
```

**Qué prueba:**
- Suma, resta, multiplicación, división
- Manejo de errores (división por cero)

---

### Tests de Widget (3 tests)
```bash
# Comando para probar por separado las pruebas de widget:
flutter test test/widget_test.dart
```
![Tests Widgets](assets/unitario.png)

**Output esperado:**
```
00:03 +3: All tests passed!
```

**Qué prueba:**
- Incremento del contador
- Elementos de UI presentes
- Múltiples interacciones

---

### Tests de Integración E2E (2 tests)

**Requisito:** Emulador o dispositivo físico conectado
```bash
# Verificar dispositivo
flutter devices

# Ejecutar tests E2E
flutter test integration_test/app_test.dart
```
![Tests E2E](assets/E2E.png)

![Tests E2E](assets/E2E2.png.png)

**Output esperado:**
```
00:15 +2: All tests passed!
```

**Qué prueba:**
- Arranque de app
- Interacción (incrementar contador)
- Navegación (Home → Details → Home)
- Persistencia de estado

---

### Golden Tests (4 tests)

#### Generar imágenes de referencia (primera vez)
```bash
flutter test --update-goldens test/goldens/
```
![Test Golden](test/goldens/goldens/calculator_widget.png)
![Test Golden](test/goldens/goldens/contador_en_5.png)
![Test Golden](test/goldens/goldens/floating_button.png)
![Test Golden](test/goldens/goldens/home_page_multi_device.png)

#### Comparar contra golden files
```bash
flutter test test/goldens/
```
Diff
Diferencia visual detectada entre la UI actual de la app y la imagen de referencia guardada (home_page_multi_device.png).
•	Porcentaje de cambio: 1.10%
•	Píxeles distintos: 25,453
•	Ubicación del diff: C:/testing_demo/test/goldens/failures/

¿Por qué ocurre?
Muy probablemente porque:
•	Tu botón dice "Details" en la app,
•	Pero tu prueba golden fue generada cuando decía "Ver Detalles" (o viceversa).
Cualquier cambio de texto, estilo o layout genera un diff.

(Cambio intencional para muestra de los failures)
![Test Golden Fallido](assets/failure.png)

Test aprobado
![Test Golden Aprobado](assets/golden.png)

Registro de Diffs y Actualización de Golden Files:
1. Detección de diff (falla inicial)
•	Prueba: Golden Tests - Home Page Home page render en múltiples dispositivos
•	Resultado: ❌ Falló
•	Causa: Diferencia visual del 1.10% (25,453 píxeles) respecto al golden file home_page_multi_device.png.
•	Origen probable: Cambio en el texto del botón (ej. "Details" vs "Ver Detalles").
•	Archivos generados: En test/goldens/failures/ (imagen actual + diff visual).

2. Actualización de golden files
•	Comando ejecutado:
```bash
flutter test --update-goldens test/goldens/widget_golden_test.dart
```
•	Resultado: Todas las pruebas pasaron (+4 tests passed).
•	Acción realizada:
Los golden files se reemplazaron con las nuevas capturas de la UI actual, aprobando los cambios como válidos.

**Output esperado:**
```
00:08 +4: All tests passed!
```

**Qué prueba:**
- Render en múltiples dispositivos (phone, tablet, iPhone)
- Contador con valor específico
- FloatingActionButton aislado
- Widget de calculadora


## Análisis Estático

### Verificar código
```bash
dart analyze
```
![Test Estático](assets/estatico.png)

**Output esperado:**
```
Analyzing testing_demo...
No issues found!
```


## Pruebas de Rendimiento

### Performance Overlay (en la app)

1. Descomentar en `lib/main.dart`:
```dart
MaterialApp(

    showPerformanceOverlay: true,  // Muestra gráfica de rendimiento
    checkerboardRasterCacheImages: true,  // Debug de caché de imágenes

)
```

2. Ejecutar:
```bash
flutter run
```

![DevTools](assets/devtools.png)

3. Observar gráficas GPU/UI en pantalla

![DevTools](assets/DevTools2.png)

**Análisis de Flutter DevTools: Pestaña Performance**
**Hallazgo 1: Frames lentos (Jank) detectados**
•	Captura: Se observan barras naranjas (Jank / slow frame) en el gráfico.
•	Explicación: Estas barras indican que algunos frames tomaron más de 16.6 ms (el límite para mantener 60 FPS). Esto causa lag o tirones en la animación/interacción.
•	Impacto: Experiencia de usuario interrumpida, especialmente en scroll, animaciones o transiciones.

**Acción correctiva propuesta:**
•	Usa flutter devtools → pestaña “Performance Overlay” para identificar qué widget está causando el cuello de botella.
•	Revisa si hay widgets complejos (ej. ListView con muchos hijos, imágenes grandes sin cacheo, CustomPaint pesado).
•	Optimiza con:
•	const widgets donde sea posible.
•	ListView.builder en lugar de ListView.children.
•	CachedNetworkImage o precacheImage para imágenes.
•	RepaintBoundary para aislar partes costosas del renderizado.

**Hallazgo 2: Bajo FPS promedio (10 FPS)**
•	Captura: En la esquina inferior derecha se muestra:
10 FPS (average)
Aunque el objetivo es 60 FPS, el promedio actual es muy bajo. 
•	Explicación: Indica que la app está sufriendo una sobrecarga constante en el renderizado o en la lógica del UI. Es probable que haya múltiples frames lentos o incluso dropped frames.
•	Impacto: La app se siente “lenta”, “pesada” o “congelada”.

**Acción correctiva propuesta:**
•	Abre la pestaña CPU Profiler en DevTools para ver qué funciones consumen más tiempo.
•	Busca llamadas a funciones costosas dentro de build(), como:
•	Cálculos matemáticos complejos.
•	Llamadas a APIs o lecturas de archivos sincrónicas.
•	Listas largas sin virtualización.
•	Mueve la lógica pesada a Future o Isolate usando compute() o async/await.

**Hallazgo 3: Desbalance entre UI y Raster (Frame Time)**
•	Captura: Las barras azules (UI) y celestes (Raster) muestran tiempos desiguales.
•	Algunos frames tienen UI muy rápida pero Raster lento (o viceversa).
•	Explicación: El motor de Flutter divide el trabajo en dos fases:
•	UI Thread: Construye el árbol de widgets.
•	Raster Thread: Convierte el árbol en píxeles (renderizado). Si una fase se atasca, el frame se retrasa.
•	Impacto: Puede indicar problemas de renderizado (ej. shaders complejos, imágenes sin optimizar, animaciones mal implementadas).

**Acción correctiva propuesta:**
•	Usa flutter run --profile + DevTools para analizar el rendimiento en modo perfil.
•	Para mejorar el raster time:
•	Evita Opacity sobre widgets grandes; usa AnimatedOpacity solo cuando sea necesario.
•	Usa ClipRect en lugar de ClipRRect si no necesitas bordes redondeados.
•	Comprime imágenes y usa formatos adecuados (WebP para Android/iOS).
•	Para mejorar el UI time:
•	Usa StatefulWidget solo cuando sea necesario.
•	Implementa shouldRebuild en InheritedWidget o Provider para evitar rebuilds innecesarios.


## Pruebas de Carga API (Opcional)

### Requisito: k6 instalado

**Windows (Chocolatey):**
```bash
choco install k6
```

### Ejecutar pruebas
```bash
cd performance_tests
k6 run api_load_test.js
```
![k6](assets/k6.png)

Resultados:
![k6](assets/k62.png)

# Reporte de Pruebas de Carga - API

## 1. Configuración

**API probada:** https://jsonplaceholder.typicode.com

**Endpoints:**
- GET /posts - Listar posts
- GET /posts/1 - Obtener post específico
- POST /posts - Crear post
- PUT /posts/1 - Actualizar post
- DELETE /posts/1 - Eliminar post

**Escenario de carga:**
- Ramp-up: 0→10 usuarios (30s)
- Carga normal: 10 usuarios (1min)
- Spike: 10→50 usuarios (30s)
- Carga máxima: 50 usuarios (1min)
- Ramp-down: 50→0 usuarios (30s)
- **Duración total:** 3min 34s

---

## 2. Resultados

### Métricas Clave

| Métrica | Valor | Umbral | Estado |
|---------|-------|--------|--------|
| **p95** | 237.94ms | <500ms | PASÓ |
| **p99** | 583.18ms | <1000ms | PASÓ |
| **Tasa de error** | 0.00% | <5% | PASÓ |
| **Promedio** | 129.69ms | - | BUENO |
| **Mediana (p50)** | 102.79ms | - | BUENO |

### Volumetría
```
Peticiones totales:     4,890
Peticiones/segundo:     22.86 req/s
Iteraciones:            978
Checks exitosos:        7,824 (100%)
Checks fallidos:        0 (0%)
Datos recibidos:        31 MB (143 KB/s)
Datos enviados:         495 KB (2.3 KB/s)
```

### Validaciones por Endpoint

| Endpoint | Checks | Éxito |
|----------|--------|-------|
| GET /posts | 1,956 | 100% |
| GET /posts/1 | 1,956 | 100% |
| POST /posts | 1,956 | 100% |
| PUT /posts/1 | 978 | 100% |
| DELETE /posts/1 | 978 | 100% |

---

## 3. Interpretación

### p95 = 237.94ms (Excelente)
- **Significado:** 95% de peticiones completadas en <238ms
- **Evaluación:** 52% por debajo del umbral (500ms)
- **Conclusión:** La API responde rápidamente bajo carga

### p99 = 583.18ms (Aceptable)
- **Significado:** 99% de peticiones completadas en <584ms
- **Evaluación:** 42% por debajo del umbral (1000ms)
- **Conclusión:** Incluso el peor 1% tiene latencia aceptable

### Tasa de Error = 0.00% (Perfecto)
- **Resultado:** 0 peticiones fallidas de 4,890 totales
- **Conclusión:** API extremadamente estable

---

## 4. Análisis

### Fortalezas
Latencia promedio excelente (129.69ms)
Estabilidad perfecta (0% errores)
Maneja 50 usuarios concurrentes sin problemas
Todos los umbrales cumplidos

### Puntos de Mejora
Pico máximo de 1.56s (outlier raro <0.1%)
Salto de p95→p99 (237→583ms = +145%)
Throughput moderado (22.86 req/s)

### Causas Probables
- Latencia de red ocasional
- Cold start de servicios
- Sin caché implementado

---


## Comandos Rápidos
```bash
# Instalar dependencias
flutter pub get

# Ejecutar todos los tests
flutter test

# Análisis estático
flutter analyze

# Ejecutar app
flutter run

# Modo profile (rendimiento)
flutter run --profile

# Tests E2E
flutter test integration_test/

# Golden tests
flutter test test/goldens/

# Pruebas de carga (requiere k6)
cd performance_tests && k6 run api_load_test.js
```

---

## Guía Paso a Paso

### 1. Probar tests unitarios y widget
```bash
flutter test test/
```

### 2. Probar golden tests
```bash
flutter test test/goldens/
```

### 3. Probar integración E2E
```bash
# Abrir emulador primero
flutter emulators --launch Pixel_5_API_33

# Ejecutar tests
flutter test integration_test/
```

### 4. Verificar análisis estático
```bash
flutter analyze
```

### 5. Ejecutar app y ver rendimiento
```bash
flutter run --profile
# Abrir DevTools en otra terminal
dart devtools
```

### 6. (Opcional) Pruebas de carga
```bash
cd performance_tests
k6 run api_load_test.js
```
