# Nursing App - Aplicación de Enfermería

Aplicación completa de enfermería desarrollada en Flutter con soporte para Android e iOS.

## Características

### 📚 Libros de Referencia
- **NANDA** (Diagnósticos de Enfermería 2024-2026) - 13ª edición
- **NOC** (Clasificación de Resultados de Enfermería) - 7ª edición  
- **NIC** (Clasificación de Intervenciones de Enfermería) - 8ª edición
- Búsqueda por nombre y código
- Visualización detallada de cada elemento

### 🧮 Calculadoras Médicas
- Cálculo de dosis
- Cálculo de goteo
- Fecha de parto
- IMC (Índice de Masa Corporal)
- Presión Media Arterial
- Pérdidas Insensibles
- Historial de cálculos guardado

### 💊 Fármacos
- **Medicamentos** clasificados por tipos (analgésicos, antibióticos, etc.)
- **Vacunas** con sitio de aplicación, cantidad y temperatura de conservación
- **Insulina** con tipos y características de acción
- Información completa de dilución, vías de administración, indicaciones

### 📊 Escalas de Valoración

#### Cuidados Intensivos
- Escala de Coma de Glasgow
- Escala RASS (sedación/agitación)
- Escala de Numeración Visual (VAS) - Dolor
- Escala de Borg (esfuerzo percibido)

#### Enfermería Pediátrica
- Evaluación de Apgar
- Escala FLACC (dolor pediátrico)
- Desarrollo de Denver
- Escala de Capurro (edad gestacional)

#### Enfermería Obstétrica
- Escala de Bishop (maduración cervical)
- Perfil Biofísico Fetal
- Escala de Evaluación de Parto (EPS)

## Requisitos

- Flutter SDK 3.2.0 o superior
- Dart 3.0 o superior
- Android Studio / VS Code
- Para iOS: Xcode (solo en Mac)

## Instalación

1. Clona el repositorio o descarga los archivos
2. Instala las dependencias:
```bash
flutter pub get
```

3. Ejecuta la aplicación:
```bash
flutter run
```

## Construcción

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Características Técnicas

- ✅ Funcionamiento completamente offline
- ✅ Base de datos SQLite local
- ✅ Autenticación de usuarios
- ✅ Almacenamiento seguro de credenciales
- ✅ Tema profesional con colores azul cielo
- ✅ Navegación por tabs
- ✅ Historial de cálculos y resultados
- ✅ Exportación de datos

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── models/                   # Modelos de datos
├── screens/                  # Pantallas de la app
│   ├── auth/                # Autenticación
│   ├── books/               # Libros médicos
│   ├── calculators/         # Calculadoras
│   ├── drugs/               # Fármacos
│   └── scales/              # Escalas de valoración
├── widgets/                  # Componentes reutilizables
├── services/                 # Lógica de negocio
├── database/                 # Gestión de SQLite
├── utils/                    # Utilidades
└── theme/                    # Tema y estilos
```

## Notas Importantes

⚠️ **Contenido de los libros**: La estructura de base de datos incluye ejemplos. Deberás agregar el contenido completo de NANDA, NOC y NIC.

⚠️ **Fórmulas médicas**: Verifica que todas las fórmulas de las calculadoras sean correctas según tus protocolos institucionales antes de usar en entorno clínico.

⚠️ **Datos de fármacos**: Actualiza y completa la información de medicamentos, vacunas e insulina según tus fuentes médicas oficiales.

## Licencia

Uso educativo y profesional. Asegúrate de cumplir con las licencias de los libros médicos que incluyas.
