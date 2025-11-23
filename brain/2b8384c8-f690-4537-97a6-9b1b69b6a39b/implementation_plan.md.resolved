# Plan de Implementación - Aplicación de Enfermería Flutter

## Descripción del Proyecto

Aplicación móvil completa de enfermería desarrollada en Flutter/Dart para plataformas Android e iOS. La app incluye 3 libros médicos de referencia (NANDA, NOC, NIC), 6 calculadoras médicas, base de datos de fármacos clasificados, 11 escalas de valoración con cálculo automático, sistema de autenticación y funcionamiento completamente offline.

## Revisión del Usuario Requerida

> [!IMPORTANT]
> **Contenido de los Libros Médicos**
> 
> Para los 3 libros (NANDA 2024-2026, NOC 7ª ed., NIC 8ª ed.), crearé una estructura de base de datos con ejemplos representativos de cada libro. Debido a derechos de autor, no puedo incluir el contenido completo. Necesitarás:
> 1. Agregar el contenido completo posteriormente
> 2. O proporcionarme archivos estructurados (JSON/Excel) con los diagnósticos, resultados e intervenciones
> 
> La estructura estará lista para que puedas importar los datos fácilmente.

> [!IMPORTANT]
> **Base de Datos de Fármacos**
> 
> Usaré la tabla de medicamentos que proporcionaste como base. Para vacunas e insulina, crearé estructuras de ejemplo que deberás completar con información médica específica y actualizada según tus fuentes oficiales.

> [!WARNING]
> **Responsabilidad Médica**
> 
> Las fórmulas de las calculadoras médicas se implementarán según estándares conocidos, pero deberás verificar que sean correctas según tus protocolos institucionales antes de usar la app en entorno clínico real.

---

## Cambios Propuestos

### Estructura del Proyecto Flutter

#### [NEW] Proyecto Base
- Crear proyecto en: `C:\Users\chayg\.gemini\antigravity\scratch\nursing_app\`
- Configurar para Android e iOS
- Estructura de carpetas modular

```
nursing_app/
├── lib/
│   ├── main.dart
│   ├── models/           # Modelos de datos
│   ├── screens/          # Pantallas de la app
│   ├── widgets/          # Componentes reutilizables
│   ├── services/         # Lógica de negocio
│   ├── database/         # SQLite y gestión de datos
│   ├── utils/            # Utilidades y constantes
│   └── theme/            # Tema y colores
├── assets/
│   ├── images/
│   └── data/             # Datos iniciales
└── pubspec.yaml
```

---

### Configuración y Dependencias

#### [NEW] [pubspec.yaml](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/pubspec.yaml)

Dependencias principales:
- **sqflite**: Base de datos local SQLite
- **provider**: Gestión de estado
- **shared_preferences**: Almacenamiento de preferencias
- **intl**: Formateo de fechas y números
- **flutter_secure_storage**: Almacenamiento seguro para autenticación
- **pdf**: Exportación de resultados (opcional)

---

### Autenticación

#### [NEW] [lib/services/auth_service.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/auth_service.dart)
- Registro de nuevos usuarios
- Login con validación
- Almacenamiento seguro de credenciales
- Gestión de sesión

#### [NEW] [lib/screens/auth/login_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/auth/login_screen.dart)
- Pantalla de login con diseño profesional
- Formulario de registro
- Validación de campos
- Navegación a app principal tras autenticación exitosa

---

### Sistema de Navegación Principal

#### [NEW] [lib/screens/main_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/main_screen.dart)

BottomNavigationBar con 5 tabs principales:
1. 📚 **Libros** - Acceso a NANDA, NOC, NIC
2. 🧮 **Calculadoras** - 6 calculadoras médicas
3. 💊 **Fármacos** - Medicamentos, vacunas, insulina
4. 📊 **Escalas** - Todas las escalas de valoración
5. ⚙️ **Perfil** - Configuración y historial

---

### Libros de Enfermería

#### [NEW] [lib/models/diagnosis_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/diagnosis_model.dart)
Modelo para diagnósticos NANDA con campos:
- Código
- Nombre/etiqueta
- Definición
- Características definitorias
- Factores relacionados
- Población de riesgo
- Condiciones asociadas

#### [NEW] [lib/models/noc_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/noc_model.dart)
Modelo para resultados NOC con:
- Código
- Nombre
- Definición
- Indicadores
- Escala de medición

#### [NEW] [lib/models/nic_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/nic_model.dart)
Modelo para intervenciones NIC con:
- Código
- Nombre
- Definición
- Actividades

#### [NEW] [lib/database/books_database.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/database/books_database.dart)
- Creación de tablas SQLite para cada libro
- Métodos de inserción y consulta
- Sistema de búsqueda por nombre y código
- Datos de ejemplo iniciales

#### [NEW] [lib/screens/books/books_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/books/books_screen.dart)
- Selector de libros (3 tarjetas grandes)
- Navegación a cada libro individual

#### [NEW] [lib/screens/books/book_detail_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/books/book_detail_screen.dart)
- Barra de búsqueda (por nombre y código)
- Lista de diagnósticos/resultados/intervenciones
- Vista detallada al hacer clic

---

### Calculadoras Médicas

#### [NEW] [lib/models/calculation_history.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/calculation_history.dart)
Modelo para almacenar historial de cálculos

#### [NEW] [lib/services/calculator_service.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/calculator_service.dart)
Lógica de cálculo para:
- **Dosis**: Cálculo según peso/concentración
- **Goteo**: Gotas/min según volumen y tiempo
- **Fecha de parto**: FUR + 280 días con método Naegele
- **IMC**: Peso(kg) / Altura(m)²
- **Presión Media Arterial**: (PAS + 2×PAD) / 3
- **Pérdidas Insensibles**: Fórmula pediátrica/adulto

#### [NEW] [lib/screens/calculators/calculators_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/calculators_screen.dart)
- Grid de 6 calculadoras
- Navegación a cada calculadora
- Acceso al historial

#### [NEW] [lib/screens/calculators/dose_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/dose_calculator.dart)
#### [NEW] [lib/screens/calculators/drip_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/drip_calculator.dart)
#### [NEW] [lib/screens/calculators/delivery_date_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/delivery_date_calculator.dart)
#### [NEW] [lib/screens/calculators/bmi_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/bmi_calculator.dart)
#### [NEW] [lib/screens/calculators/map_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/map_calculator.dart)
#### [NEW] [lib/screens/calculators/insensible_losses_calculator.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/insensible_losses_calculator.dart)

Cada calculadora incluye:
- Formulario con campos necesarios
- Botón de calcular
- Resultado con interpretación
- Guardar en historial

---

### Fármacos

#### [NEW] [lib/models/medication_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/medication_model.dart)
Modelo basado en tu tabla con campos:
- Tipo (Analgésico, Antibiótico, etc.)
- Nombre
- Descripción/concentración
- Dilución
- Vía de administración
- Indicaciones
- Contraindicaciones
- RAM (Reacciones Adversas)

#### [NEW] [lib/models/vaccine_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/vaccine_model.dart)
- Nombre
- Sitio de aplicación
- Cantidad
- Temperatura de conservación
- Esquema de dosis

#### [NEW] [lib/models/insulin_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/insulin_model.dart)
- Tipo (rápida, intermedia, larga)
- Nombre comercial
- Inicio de acción
- Pico
- Duración
- Vía de administración

#### [NEW] [lib/database/drugs_database.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/database/drugs_database.dart)
- Tablas para medicamentos, vacunas e insulina
- Datos precargados desde tu tabla
- Búsqueda y filtrado por tipo

#### [NEW] [lib/screens/drugs/drugs_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/drugs/drugs_screen.dart)
- 3 tabs: Medicamentos, Vacunas, Insulina
- Para medicamentos: filtro por tipo
- Vista detallada de cada fármaco

---

### Escalas de Valoración

#### [NEW] [lib/models/scale_result_model.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/models/scale_result_model.dart)
Modelo para guardar resultados de escalas con:
- Tipo de escala
- Fecha/hora
- Puntaje total
- Interpretación
- Detalles de respuestas

#### [NEW] [lib/services/scales_service.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/scales_service.dart)
Lógica de cálculo e interpretación para todas las escalas

#### [NEW] [lib/screens/scales/scales_screen.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/scales_screen.dart)
Menú con 3 categorías:
- Cuidados Intensivos (4 escalas)
- Enfermería Pediátrica (4 escalas)
- Enfermería Obstétrica (3 escalas)

#### Escalas de Cuidados Intensivos

#### [NEW] [lib/screens/scales/icu/glasgow_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/icu/glasgow_scale.dart)
- Apertura ocular (1-4)
- Respuesta verbal (1-5)
- Respuesta motora (1-6)
- **Cálculo**: Suma total (3-15)
- **Interpretación**: Leve (13-15), Moderado (9-12), Grave (≤8)

#### [NEW] [lib/screens/scales/icu/rass_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/icu/rass_scale.dart)
- Nivel de sedación/agitación (-5 a +4)
- **Interpretación**: Descripción según puntaje

#### [NEW] [lib/screens/scales/icu/vas_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/icu/vas_scale.dart)
- Escala visual del dolor (0-10)
- **Interpretación**: Sin dolor, leve, moderado, severo

#### [NEW] [lib/screens/scales/icu/borg_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/icu/borg_scale.dart)
- Percepción del esfuerzo (6-20)
- **Interpretación**: Nivel de esfuerzo percibido

#### Escalas Pediátricas

#### [NEW] [lib/screens/scales/pediatric/apgar_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/pediatric/apgar_scale.dart)
- 5 parámetros (0-2 cada uno)
- **Cálculo**: Suma total (0-10)
- **Interpretación**: Normal (7-10), Asfixia leve (4-6), Severa (0-3)

#### [NEW] [lib/screens/scales/pediatric/flacc_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/pediatric/flacc_scale.dart)
- Face, Legs, Activity, Cry, Consolability (0-2 cada uno)
- **Cálculo**: Suma total (0-10)
- **Interpretación**: Nivel de dolor

#### [NEW] [lib/screens/scales/pediatric/denver_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/pediatric/denver_scale.dart)
- Áreas de desarrollo según edad
- **Interpretación**: Normal/Retraso en áreas específicas

#### [NEW] [lib/screens/scales/pediatric/capurro_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/pediatric/capurro_scale.dart)
- 5 parámetros somáticos
- **Cálculo**: Edad gestacional estimada
- **Interpretación**: Pretérmino/Término/Postérmino

#### Escalas Obstétricas

#### [NEW] [lib/screens/scales/obstetric/bishop_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/obstetric/bishop_scale.dart)
- 5 parámetros (0-3 cada uno)
- **Cálculo**: Suma total (0-13)
- **Interpretación**: Favorable (≥6), Desfavorable (<6)

#### [NEW] [lib/screens/scales/obstetric/biophysical_profile.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/obstetric/biophysical_profile.dart)
- 5 parámetros (0-2 cada uno)
- **Cálculo**: Suma total (0-10)
- **Interpretación**: Normal (8-10), Sospecha (4-6), Anormal (0-2)

#### [NEW] [lib/screens/scales/obstetric/eps_scale.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/scales/obstetric/eps_scale.dart)
- Evaluación del progreso del parto
- **Interpretación**: Fase latente/activa, progreso normal/anormal

---

### Tema y Diseño

#### [NEW] [lib/theme/app_theme.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/theme/app_theme.dart)

Tema profesional con:
- **Color primario**: Azul cielo (#87CEEB)
- **Color secundario**: Azul más oscuro (#4A90E2)
- **Fondo**: Blanco/Gris claro
- **Acentos**: Tonos complementarios
- Tipografía: Roboto/Inter
- Bordes redondeados
- Sombras suaves
- Iconografía con style médico

#### [NEW] [lib/widgets/custom_card.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/widgets/custom_card.dart)
#### [NEW] [lib/widgets/custom_button.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/widgets/custom_button.dart)
#### [NEW] [lib/widgets/custom_input.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/widgets/custom_input.dart)

Componentes reutilizables con diseño consistente

---

### Almacenamiento y Datos

#### [NEW] [lib/database/database_helper.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/database/database_helper.dart)
- Inicialización de SQLite
- Migración de esquemas
- Gestión de todas las tablas
- Métodos CRUD genéricos

#### [NEW] [lib/services/storage_service.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/storage_service.dart)
- Guardar historial de cálculos
- Guardar resultados de escalas
- Exportar datos
- Limpieza de historial antiguo

#### [NEW] [assets/data/initial_medications.json](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/assets/data/initial_medications.json)
Datos de medicamentos desde tu tabla en formato JSON para carga inicial

---

### Archivos Principales

#### [NEW] [lib/main.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/main.dart)
- Inicialización de la app
- Configuración de providers
- Inicialización de base de datos
- Verificación de autenticación
- Navegación inicial

#### [NEW] [lib/utils/constants.dart](file:///C:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/utils/constants.dart)
- Constantes globales
- Textos de la app
- URLs (si son necesarias)

---

## Plan de Verificación

### Pruebas Automatizadas
```bash
# Ejecutar tests unitarios
flutter test

# Verificar build para Android
flutter build apk --debug

# Verificar build para iOS (requiere Mac)
flutter build ios --debug
```

### Verificación Manual

1. **Autenticación**
   - Registrar nuevo usuario
   - Login con credenciales correctas/incorrectas
   - Persistencia de sesión

2. **Libros**
   - Búsqueda por nombre
   - Búsqueda por código
   - Visualización de detalles

3. **Calculadoras**
   - Ejecutar cada calculadora con datos de prueba
   - Verificar fórmulas médicas
   - Guardar y recuperar historial

4. **Fármacos**
   - Navegar por categorías
   - Buscar medicamentos específicos
   - Verificar información completa

5. **Escalas**
   - Completar cada escala
   - Verificar cálculos automáticos
   - Confirmar interpretaciones correctas
   - Guardar y recuperar resultados

6. **Offline**
   - Usar app sin conexión
   - Verificar que todos los datos estén disponibles

7. **UI/UX**
   - Verificar colores azul cielo
   - Navegación fluida entre tabs
   - Responsividad en diferentes tamaños de pantalla
