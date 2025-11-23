# Plan de Implementación: Escalas y Libros

## Objetivo
Implementar las 10 escalas faltantes y mejorar el sistema de libros para funcionar offline con búsqueda.

---

## Parte 1: Implementación de Escalas (10 escalas)

### Escalas de Cuidados Intensivos

#### 1. Escala RASS (Richmond Agitation-Sedation Scale)
- **Rango:** -5 (no despierta) a +4 (combativo)
- **Campos:** 10 niveles de agitación/sedación
- **Interpretación:** Nivel de sedación/agitación del paciente

#### 2. Escala VAS (Visual Analogue Scale)
- **Rango:** 0-10
- **Campos:** Slider visual para dolor
- **Interpretación:** 
  - 0-3: Dolor leve
  - 4-6: Dolor moderado
  - 7-10: Dolor severo

#### 3. Escala de Borg
- **Rango:** 6-20
- **Campos:** Percepción del esfuerzo
- **Interpretación:** Nivel de esfuerzo percibido durante ejercicio

### Escalas Pediátricas

#### 4. Evaluación de Apgar
- **Rango:** 0-10 (5 criterios × 2 puntos)
- **Campos:**
  - Frecuencia cardíaca (0-2)
  - Esfuerzo respiratorio (0-2)
  - Tono muscular (0-2)
  - Irritabilidad refleja (0-2)
  - Color de piel (0-2)
- **Interpretación:**
  - 7-10: Normal
  - 4-6: Moderadamente deprimido
  - 0-3: Severamente deprimido

#### 5. Escala FLACC
- **Rango:** 0-10 (5 criterios × 2 puntos)
- **Campos:**
  - Face (Cara) (0-2)
  - Legs (Piernas) (0-2)
  - Activity (Actividad) (0-2)
  - Cry (Llanto) (0-2)
  - Consolability (Consolabilidad) (0-2)
- **Interpretación:**
  - 0: Sin dolor
  - 1-3: Dolor leve
  - 4-6: Dolor moderado
  - 7-10: Dolor severo

#### 6. Test de Denver II
- **Tipo:** Evaluación cualitativa del desarrollo
- **Campos:** 4 áreas de desarrollo
  - Personal-Social
  - Motor fino-adaptativo
  - Lenguaje
  - Motor grueso
- **Interpretación:** Normal, Sospechoso, Retraso

#### 7. Escala de Capurro
- **Rango:** Cálculo de edad gestacional
- **Campos:** 5 criterios somáticos
  - Formación del pezón (0-12 puntos)
  - Textura de piel (0-12 puntos)
  - Forma de la oreja (0-12 puntos)
  - Tamaño de glándula mamaria (0-12 puntos)
  - Surcos plantares (0-12 puntos)
- **Fórmula:** Edad gestacional = (Puntaje × 0.27) + 24

### Escalas Obstétricas

#### 8. Escala de Bishop
- **Rango:** 0-13
- **Campos:** 5 criterios
  - Dilatación cervical (0-3)
  - Borramiento cervical (0-3)
  - Estación fetal (0-3)
  - Consistencia cervical (0-2)
  - Posición cervical (0-2)
- **Interpretación:**
  - ≥8: Cérvix favorable para inducción
  - <8: Cérvix desfavorable

#### 9. Perfil Biofísico Fetal
- **Rango:** 0-10 (5 criterios × 2 puntos)
- **Campos:**
  - Movimientos respiratorios fetales (0-2)
  - Movimientos corporales (0-2)
  - Tono fetal (0-2)
  - Volumen de líquido amniótico (0-2)
  - Reactividad cardíaca (NST) (0-2)
- **Interpretación:**
  - 8-10: Normal
  - 6: Sospechoso
  - ≤4: Anormal

#### 10. Escala EPS (Evaluación del Progreso del Parto)
- **Campos:**
  - Dilatación cervical (cm)
  - Borramiento (%)
  - Estación (-3 a +3)
  - Frecuencia de contracciones
  - Duración de contracciones
- **Interpretación:** Progreso normal vs. prolongado

---

## Parte 2: Sistema de Libros Offline con Búsqueda

### Problema Actual
- PDFs no se visualizan correctamente en web
- No hay búsqueda funcional dentro de los PDFs
- Dependencia de visualizador externo

### Solución Propuesta: Datos Estructurados + PDF Opcional

#### Opción A: Solo Datos Estructurados (Recomendada)
1. **Mantener** el sistema actual de JSON para NANDA/NOC/NIC
2. **Eliminar** la dependencia de PDFs para búsqueda
3. **Agregar** un botón "Descargar PDF completo" para referencia offline
4. **Ventajas:**
   - ✅ Búsqueda instantánea
   - ✅ Funciona 100% offline
   - ✅ Sin problemas de visualización
   - ✅ Más rápido

#### Opción B: Híbrido (Datos + PDF embebido)
1. Usar datos estructurados para búsqueda y navegación
2. Mostrar PDF completo como "vista de libro" opcional
3. Usar `pdfjs_flutter` en lugar de `syncfusion` para mejor compatibilidad web

### Implementación Recomendada

**Para NANDA/NOC/NIC:**
- Ya tienes los datos en `BooksService`
- Mantener el sistema actual de `BookContentScreen`
- Agregar botón "Descargar PDF" que use el navegador para descargar
- El PDF se guarda en el dispositivo para uso offline

**Código sugerido para descarga:**
```dart
Future<void> _downloadPdf(String assetPath, String fileName) async {
  if (kIsWeb) {
    // En web: trigger browser download
    html.AnchorElement(href: assetPath)
      ..setAttribute('download', fileName)
      ..click();
  } else {
    // En móvil: copiar a directorio de documentos
    final bytes = await rootBundle.load(assetPath);
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes.buffer.asUint8List());
    // Mostrar notificación de éxito
  }
}
```

---

## Priorización

### Fase 1: Escalas Críticas (Implementar primero)
1. ✅ Glasgow (ya implementada)
2. **RASS** - Muy usada en UCI
3. **VAS** - Dolor (universal)
4. **Apgar** - Esencial en neonatología
5. **Bishop** - Común en obstetricia

### Fase 2: Escalas Complementarias
6. FLACC
7. Borg
8. Perfil Biofísico
9. Capurro
10. Denver
11. EPS

### Fase 3: Mejora de Libros
- Implementar descarga de PDFs
- Mejorar búsqueda en datos estructurados
- Agregar favoritos/marcadores

---

## Estimación de Tiempo

- **Cada escala:** ~30-45 minutos de implementación
- **Total escalas (10):** ~6-8 horas
- **Mejora de libros:** ~2 horas
- **Testing y ajustes:** ~2 horas

**Total estimado:** 10-12 horas de desarrollo

---

## Decisión Requerida

> [!IMPORTANT]
> **¿Qué prefieres para los libros?**
> 
> **A)** Mantener solo datos estructurados + botón de descarga de PDF
> - Más simple, funciona perfecto offline
> - PDFs se descargan para consulta externa
> 
> **B)** Implementar visor híbrido (datos + PDF embebido)
> - Más complejo, requiere cambiar biblioteca
> - Permite ver PDF dentro de la app

**Recomendación:** Opción A para MVP, luego mejorar a B si es necesario.

---

## Próximos Pasos

1. Confirmar enfoque para libros (A o B)
2. Implementar escalas en orden de prioridad
3. Agregar funcionalidad de descarga de PDFs
4. Testing en web y móvil
5. Documentar uso de cada escala
