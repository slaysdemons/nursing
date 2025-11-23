# Plan de Implementación - Conversión de Temperatura

Agregaremos la categoría "Temperatura" con las unidades Celsius, Fahrenheit y Kelvin.

## Desafío Técnico
La lógica actual usa factores de multiplicación simples (ej. `valor * factor_origen / factor_destino`). Esto funciona para longitud y volumen, pero **no para temperatura**, ya que requiere fórmulas con sumas y restas (ej. `F = C * 9/5 + 32`).

## Cambios Propuestos

### [MODIFICAR] [src/screens/HomeScreen.js](file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/HomeScreen.js)

1.  **Actualizar Estado**:
    - Agregar "Temperatura" al selector de tipos.
    - Agregar unidades: `["Celsius", "Fahrenheit", "Kelvin"]`.

2.  **Refactorizar Lógica de Conversión**:
    - Modificar la función `convertir` para detectar si el tipo es "Temperatura".
    - Implementar lógica de conversión de temperatura usando Celsius como base:
        - **Paso 1 (A Base)**: Convertir unidad de origen -> Celsius.
        - **Paso 2 (De Base)**: Convertir Celsius -> unidad destino.
    - Mantener la lógica existente para Longitud y Volumen.

## Verificación
1.  Seleccionar "Temperatura".
2.  Probar conversiones conocidas:
    - 0 Celsius -> 32 Fahrenheit
    - 100 Celsius -> 212 Fahrenheit
    - 0 Celsius -> 273.15 Kelvin
3.  Verificar que Longitud y Volumen sigan funcionando correctamente.
