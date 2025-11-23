# Guía para Compilar iOS con GitHub Actions

## Requisitos Previos

### 1. Cuenta de Apple Developer
- **Opción Gratuita**: Certificado de desarrollo (apps expiran en 7 días)
- **Opción Paga**: $99/año para publicar en App Store

### 2. Certificados y Provisioning Profiles
Necesitas generar estos en tu cuenta de Apple Developer:
- **Certificado de Desarrollo iOS** (.p12)
- **Provisioning Profile** (.mobileprovision)

### 3. Repositorio de GitHub
Tu proyecto debe estar en un repositorio de GitHub (público o privado)

## Pasos para Configurar

### Paso 1: Crear Certificados de Apple

1. Ve a https://developer.apple.com/account
2. Inicia sesión con tu Apple ID
3. Ve a **Certificates, Identifiers & Profiles**
4. Crea un **App ID** para tu aplicación:
   - Identifier: `com.example.nursing_app` (o el que prefieras)
   - Descripción: Nursing App
5. Crea un **Certificado de Desarrollo iOS**:
   - Descarga el certificado (.cer)
   - Impórtalo en Keychain Access (solo en Mac)
   - Exporta como .p12 con contraseña
6. Crea un **Provisioning Profile de Desarrollo**:
   - Asocia con tu App ID
   - Selecciona tu certificado
   - Selecciona tus dispositivos de prueba
   - Descarga el archivo .mobileprovision

### Paso 2: Convertir Certificados a Base64

En una Mac o Linux, ejecuta:
```bash
base64 -i certificado.p12 -o certificado_base64.txt
base64 -i profile.mobileprovision -o profile_base64.txt
```

### Paso 3: Configurar Secrets en GitHub

1. Ve a tu repositorio en GitHub
2. Settings → Secrets and variables → Actions
3. Crea estos secrets:
   - `IOS_CERTIFICATE_BASE64`: contenido de certificado_base64.txt
   - `IOS_CERTIFICATE_PASSWORD`: contraseña del .p12
   - `IOS_PROVISIONING_PROFILE_BASE64`: contenido de profile_base64.txt
   - `APP_STORE_CONNECT_API_KEY`: (opcional, para subir a TestFlight)

### Paso 4: Crear Workflow de GitHub Actions

Crea el archivo `.github/workflows/ios-build.yml` en tu proyecto (ya lo he creado para ti)

### Paso 5: Subir Código a GitHub

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/nursing_app.git
git push -u origin main
```

### Paso 6: Ejecutar el Workflow

1. Ve a tu repositorio en GitHub
2. Pestaña **Actions**
3. Selecciona el workflow "Build iOS"
4. Click en **Run workflow**
5. Espera ~15-20 minutos
6. Descarga el archivo .ipa de los artifacts

### Paso 7: Instalar en iPhone

**Opción A: AltStore (Sin Mac)**
1. Instala AltStore en tu PC: https://altstore.io
2. Instala AltServer en tu iPhone
3. Arrastra el .ipa a AltStore
4. La app se instalará (válida por 7 días)

**Opción B: TestFlight (Con Apple Developer Account)**
1. Sube el .ipa a App Store Connect
2. Configura TestFlight
3. Invita a testers (puedes ser tú mismo)
4. Instala desde TestFlight en iPhone

**Opción C: Xcode (Con Mac)**
1. Conecta el iPhone a la Mac
2. Abre Xcode → Window → Devices and Simulators
3. Arrastra el .ipa al iPhone

## Limitaciones

⚠️ **Sin Mac**: 
- No puedes generar certificados (necesitas Keychain Access)
- Necesitas que alguien con Mac te ayude a crear los certificados inicialmente

⚠️ **Cuenta Gratuita**:
- Apps expiran cada 7 días
- Máximo 3 apps instaladas simultáneamente
- No puedes publicar en App Store

## Alternativa Más Fácil: Codemagic

Si esto te parece muy complicado, Codemagic es más simple:
1. Conecta tu repositorio
2. Sube tus certificados en la interfaz web
3. Click en "Build"
4. Descarga el .ipa

Visita: https://codemagic.io
