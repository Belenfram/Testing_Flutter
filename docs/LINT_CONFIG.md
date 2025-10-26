# Configuración de Análisis Estático

## Set de Reglas Elegido

### Base: `flutter_lints`
Usamos el paquete oficial de Flutter que incluye reglas recomendadas por el equipo de Flutter.

**Razones:**
- Mantenido oficialmente por el equipo de Flutter
- Equilibrio entre strictness y productividad
- Compatible con todas las versiones de Flutter
- Actualizado con cada release de Flutter

### Reglas Personalizadas Añadidas

#### 1. Preferir constructores const
```yaml
- prefer_const_constructors
- prefer_const_declarations
```
Justificación: Mejora el rendimiento reduciendo reconstrucciones innecesarias.

#### 2. Evitar print en producción
```yaml
- avoid_print
```
Justificación: Los prints no deben ir a producción. Usar logging apropiado.

#### 3. Documentación pública
```yaml
- public_member_api_docs
```
Justificación: Todo API público debe estar documentado (comentado para desarrollo).

### Configuraciones Estrictas
```yaml
language:
  strict-casts: true
  strict-inference: true
  strict-raw-types: true
```

**Beneficios:**
- Detecta conversiones de tipos peligrosas
- Fuerza inferencia de tipos explícita
- Evita uso de tipos dinámicos sin control


### CI/CD (GitHub Actions ejemplo)

El análisis estático fallará el CI si:

1. **Hay errores de análisis** (severidad: error)
   - Ejemplo: `missing_return`, `missing_required_param`
   
2. **Hay advertencias configuradas como error**
   - Ejemplo: `missing_required_param: error`

3. **El código no sigue las reglas de lint**
   - Ejemplo: Falta `const`, uso de `print()`, etc.


**Resultado si hay violaciones:**
```
Running "flutter pub get" in testing_demo...
Analyzing testing_demo...

  error • lib/main.dart:15:7 • Missing const • prefer_const_constructors
  info • lib/calculator.dart:3:3 • Document all public members • public_member_api_docs

2 issues found.
Error: Process completed with exit code 1.
```


## Excepciones

Archivos excluidos del análisis:
- `**/*.g.dart` - Código generado automáticamente
- `**/*.freezed.dart` - Código de Freezed
- `build/**` - Artifacts de compilación
