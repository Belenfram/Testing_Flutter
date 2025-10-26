# Guía de Rendimiento

## 1. Performance Overlay (Superposición de Rendimiento)

### ¿Qué es?
Es una gráfica en tiempo real que muestra el rendimiento de rendering en la app mientras la usas.

### Activación desde código
Editar `lib/main.dart`:
```dart
MaterialApp(
  title: 'Flutter Demo',
  
  // Descomentar para activar overlay:
  showPerformanceOverlay: true,
  
  theme: ThemeData(...),
  home: const MyHomePage(title: 'Flutter Demo Home Page'),
)
```

### Interpretación de la gráfica

La overlay muestra **dos gráficas superpuestas**:

#### **Gráfica Superior (GPU Thread - Rojo/Rosa)**
- Mide el tiempo que tarda la **GPU en rasterizar** (convertir a píxeles)
- En la imagen: `293.5 ms/frame, avg 9.5 ms/frame`
- El pico rojo indica un frame que tardó 293.5ms (hubo jank)
- El promedio es 9.5ms (bueno)

#### **Gráfica Inferior (UI Thread - Azul/Verde)**
- Mide el tiempo de **construcción de widgets** en el hilo principal
- En la imagen: `UI max 18 ms/frame, avg 0.7 ms/frame`
- El pico azul indica un frame de 18ms (cerca del límite)
- El promedio es 0.7ms (excelente)

### Colores y umbrales

| Color | Tiempo | Rendimiento | FPS |
|-------|--------|-------------|-----|
| 🟢 **Verde** | < 16ms | ✅ Óptimo | 60 FPS |
| 🟡 **Amarillo** | 16-32ms | ⚠️ Advertencia | 30-60 FPS |
| 🔴 **Rojo** | > 32ms | ❌ Jank severo | < 30 FPS |
| 🔵 **Azul claro** | < 8ms | ✅ Excelente | 120 FPS+ |

**Línea de referencia:** 16ms (línea horizontal en la gráfica)
- Por debajo de la línea = 60 FPS ✅
- Por encima de la línea = Frame drop ❌


## Flutter DevTools - Performance Tab

### Activación

**Opción 1: Desde la app corriendo**
```bash
flutter run
# En la terminal verás:
# "The Flutter DevTools debugger and profiler on Chrome is available at:"
# Clic en el link o cópialo en el navegador
```

**Opción 2: Abrir DevTools manualmente**
```bash
dart devtools
```

### Interpretación de DevTools

#### **Frame Chart (Gráfica de barras)**
- Muestra frames individuales en el tiempo
- **Barras rojas** = Frames lentos detectados (Jank)
- Altura de barra = tiempo del frame
- En la imagen: Se detectaron 2 frames problemáticos

#### **Información mostrada:**
```
Frame Time (UI):    Tiempo de construcción de widgets
Frame Time (Raster): Tiempo de rasterización GPU
Jank (frame): "Raster: Jank Detected"
```

#### **Fases de rendering mostradas:**

**UI phase:**
- `Layout - 0.1 ms`: Cálculo de posiciones y tamaños
- `Paint - 0.1 ms`: Comandos de dibujo

**Raster phase:**
- `Raster - 41.5 ms`: ❌ **PROBLEMA AQUÍ**
  - Esto indica que la GPU tardó 41.5ms en rasterizar
  - Supera el límite de 16ms → Causa Jank

**IMPORTANTE:** 
- Modo debug es **lento por diseño** (incluye instrumentación)
- Para mediciones reales usar: `flutter run --profile`

## Detectando y Solucionando Jank

### ¿Qué es Jank?
**Jank** = Cuando un frame tarda más de 16ms, causando "saltos" visuales.

**Meta:** Mantener **todos los frames < 16ms** para 60 FPS fluidos.

### Método 1: Performance Overlay
```
Paso 1: Activar overlay (showPerformanceOverlay: true)
Paso 2: flutter run
Paso 3: Interactuar con la app
Paso 4: Observar barras rojas/amarillas
Paso 5: Identificar cuándo ocurre el jank
```

### Método 2: DevTools Performance
```
Paso 1: flutter run --profile
Paso 2: Abrir DevTools → Performance tab
Paso 3: Grabar interacción
Paso 4: Pausar y analizar frames rojos
Paso 5: Click en frame lento → ver desglose
```

### Interpretación de resultados

| Problema | Síntoma en Overlay | Síntoma en DevTools | Causa común |
|----------|-------------------|---------------------|-------------|
| **Build lento** | Barra azul alta | UI phase > 16ms | Widgets se reconstruyen mucho |
| **Paint lento** | Barra azul alta | Paint > 10ms | Muchos comandos de dibujo |
| **Raster lento** | Barra roja alta | Raster > 16ms | GPU sobrecargada, efectos costosos |
| **Layout lento** | Barra azul alta | Layout > 5ms | Jerarquía profunda de widgets |

---


## Métricas del proyecto actual

### App Demo Counter (según imágenes)

**Performance Overlay:**
- GPU promedio: 9.5 ms/frame ✅
- UI promedio: 0.7 ms/frame ✅
- Pico GPU inicial: 293ms (normal en startup)
- Pico UI: 18ms ⚠️ (aceptable)

**DevTools Analysis:**
- Layout: ~0.1ms ✅
- Paint: ~0.1ms ✅
- Raster: 41.5ms en modo debug ⚠️
  - (Esperado < 10ms en --profile)
---
