# Sistema de Caché Inteligente para PDFs

## Objetivo

Implementar un sistema que permita descargar, almacenar localmente y gestionar PDFs con indicadores visuales de estado, funcionamiento offline y gestión inteligente de espacio.

---

## Análisis Actual

### PDFs Existentes
- **NOC.pdf**: 6.7 MB (en assets)
- **NIC.pdf**: 27 MB (en assets)
- **NANDA**: Referenciado pero no encontrado físicamente

### Problema Actual
- PDFs embebidos aumentan el tamaño de la app (~34 MB solo en PDFs)
- No hay gestión de actualizaciones
- No hay indicadores de estado de descarga

---

## Arquitectura Propuesta

### Componentes

#### 1. **PdfCacheService** (Nuevo)
Servicio principal para gestionar el caché de PDFs:
- Descargar PDFs desde URLs
- Almacenar en directorio local
- Verificar si un PDF está en caché
- Eliminar PDFs del caché
- Obtener tamaño de archivos
- Verificar actualizaciones

#### 2. **PdfMetadata Model** (Nuevo)
Modelo para almacenar metadata de PDFs:
```dart
{
  id: String,
  title: String,
  url: String,
  localPath: String?,
  fileSize: int,
  downloadDate: DateTime?,
  version: String,
  isDownloaded: bool
}
```

#### 3. **BooksScreen** (Actualizar)
Interfaz mejorada con:
- Indicadores de estado (descargado/no descargado/descargando)
- Botones de descarga/eliminación
- Información de tamaño
- Barra de progreso de descarga

#### 4. **PdfViewerScreen** (Actualizar)
Soporte para abrir PDFs desde:
- Assets (fallback)
- Almacenamiento local (preferido)

---

## Implementación Detallada

### Fase 1: Dependencias

Agregar a `pubspec.yaml`:
```yaml
dependencies:
  http: ^1.2.0  # Para descargar PDFs
  dio: ^5.4.0   # Alternativa con soporte de progreso
```

---

### Fase 2: Servicio de Caché

#### [NEW] [`lib/services/pdf_cache_service.dart`](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/pdf_cache_service.dart)

**Funcionalidades:**
- `downloadPdf(String url, String id, Function(double) onProgress)`: Descarga con progreso
- `getPdfPath(String id)`: Obtiene ruta local si existe
- `isPdfCached(String id)`: Verifica si está descargado
- `deletePdf(String id)`: Elimina del caché
- `getFileSize(String id)`: Obtiene tamaño del archivo
- `getCacheSize()`: Tamaño total del caché
- `clearCache()`: Limpia todo el caché

**Almacenamiento:**
- Directorio: `getApplicationDocumentsDirectory()/pdfs/`
- Nombres: `{id}.pdf` (ej: `nanda.pdf`, `noc.pdf`, `nic.pdf`)

---

### Fase 3: Modelo de Metadata

#### [NEW] [`lib/models/pdf_metadata.dart`](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/pdf_metadata.dart)

Almacena información sobre cada PDF:
- Estado de descarga
- Fecha de última actualización
- Versión
- URL de descarga
- Tamaño

**Persistencia:** SharedPreferences para guardar metadata

---

### Fase 4: Actualizar BooksScreen

#### [MODIFY] [`lib/screens/books/books_screen.dart`](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/books/books_screen.dart)

**Nuevos elementos visuales:**

```
┌─────────────────────────────────────┐
│ 📚 NANDA                            │
│ Diagnósticos de Enfermería          │
│ 2024-2026                           │
│                                     │
│ ✅ Descargado (5.2 MB)              │
│ Última actualización: 20/11/2024    │
│ [Ver] [Eliminar]                    │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 📚 NOC                              │
│ Clasificación de Resultados         │
│ Séptima Edición                     │
│                                     │
│ ⬇️ No descargado (6.7 MB)           │
│ [Descargar] [Ver online]            │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ 📚 NIC                              │
│ Clasificación de Intervenciones     │
│ Octava Edición                      │
│                                     │
│ 🔄 Descargando... 45%               │
│ ████████░░░░░░░░░░░░                │
│ 12.1 MB / 27 MB                     │
└─────────────────────────────────────┘
```

**Estados:**
- ✅ Descargado (verde)
- ⬇️ No descargado (gris)
- 🔄 Descargando (azul con progreso)
- ⚠️ Error (rojo)

---

### Fase 5: Configuración de PDFs

#### [NEW] [`lib/config/pdf_config.dart`](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/config/pdf_config.dart)

Configuración centralizada de PDFs:

```dart
class PdfConfig {
  static const List<Map<String, dynamic>> books = [
    {
      'id': 'nanda',
      'title': 'NANDA',
      'subtitle': 'Diagnósticos de Enfermería',
      'edition': '2024-2026',
      'url': 'https://example.com/nanda.pdf',  // URL de descarga
      'assetPath': 'assets/pdfs/sample.pdf',   // Fallback
      'estimatedSize': 5242880, // 5 MB
      'version': '2024.1',
    },
    {
      'id': 'noc',
      'title': 'NOC',
      'subtitle': 'Clasificación de Resultados',
      'edition': 'Séptima Edición',
      'url': 'https://example.com/noc.pdf',
      'assetPath': 'assets/pdfs/NOC.pdf',
      'estimatedSize': 6703028, // 6.7 MB
      'version': '2024.1',
    },
    {
      'id': 'nic',
      'title': 'NIC',
      'subtitle': 'Clasificación de Intervenciones',
      'edition': 'Octava Edición',
      'url': 'https://example.com/nic.pdf',
      'assetPath': 'assets/pdfs/NIC.pdf',
      'estimatedSize': 27670067, // 27 MB
      'version': '2024.1',
    },
  ];
}
```

---

## Flujo de Usuario

### Escenario 1: Primera vez
1. Usuario abre "Libros"
2. Ve lista de PDFs con estado "No descargado"
3. Toca "Descargar" en NOC
4. Ve progreso de descarga
5. Al completar, botón cambia a "Ver"
6. Puede ver el PDF offline

### Escenario 2: PDF ya descargado
1. Usuario abre "Libros"
2. Ve PDF con ✅ "Descargado"
3. Toca "Ver"
4. PDF se abre instantáneamente desde caché local

### Escenario 3: Gestión de espacio
1. Usuario ve que tiene 3 PDFs descargados (39 MB)
2. Toca "Eliminar" en NIC
3. Confirma eliminación
4. Espacio liberado, puede descargar de nuevo cuando necesite

---

## Verificación

### Pruebas Funcionales

1. **Descarga**
   - [ ] Descargar PDF muestra progreso
   - [ ] Descarga se completa correctamente
   - [ ] PDF se guarda en almacenamiento local
   - [ ] Metadata se actualiza

2. **Visualización**
   - [ ] PDF descargado se abre desde caché
   - [ ] PDF no descargado se abre desde assets (fallback)
   - [ ] Búsqueda funciona en PDFs cacheados

3. **Gestión**
   - [ ] Eliminar PDF libera espacio
   - [ ] Indicador de tamaño es correcto
   - [ ] Estado se actualiza correctamente

4. **Offline**
   - [ ] PDFs descargados funcionan sin internet
   - [ ] Indicadores muestran estado correcto sin conexión

---

## Beneficios

✅ **Reducción de tamaño de app**: De ~34 MB a ~2 MB (solo assets esenciales)
✅ **Funcionamiento offline**: PDFs descargados disponibles sin internet
✅ **Gestión de espacio**: Usuario controla qué descargar
✅ **Actualizaciones**: Posibilidad de actualizar PDFs sin actualizar app
✅ **Mejor UX**: Indicadores claros de estado y progreso
✅ **Flexibilidad**: Usuario decide qué contenido tener localmente

---

## Notas Importantes

> [!IMPORTANT]
> Para que las descargas funcionen, necesitarás URLs reales de los PDFs. Puedes:
> 1. Subirlos a un servidor propio
> 2. Usar servicios como Firebase Storage, AWS S3, Google Drive
> 3. Por ahora, usar los assets como fallback

> [!TIP]
> El sistema está diseñado para funcionar con o sin URLs. Si no hay URL, usará el asset directamente.
