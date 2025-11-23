# Guía Rápida: Compilar iOS con Codemagic

## Ventajas de Codemagic
✅ No necesitas Mac  
✅ Interfaz web simple  
✅ Genera certificados automáticamente  
✅ 500 minutos gratis al mes  
✅ Compilación en ~15 minutos  

## Paso 1: Crear Cuenta en Codemagic

1. Ve a https://codemagic.io
2. Click en **Sign up for free**
3. Inicia sesión con GitHub (recomendado) o email

## Paso 2: Subir tu Proyecto a GitHub

Si aún no lo has hecho:

```bash
# En la carpeta del proyecto
git init
git add .
git commit -m "Initial commit"
git branch -M main

# Crea un repositorio en github.com primero, luego:
git remote add origin https://github.com/TU_USUARIO/nursing_app.git
git push -u origin main
```

## Paso 3: Conectar Repositorio en Codemagic

1. En Codemagic, click en **Add application**
2. Selecciona **GitHub**
3. Autoriza a Codemagic
4. Selecciona tu repositorio `nursing_app`
5. Click en **Finish: Add application**

## Paso 4: Configurar Build para iOS

1. En tu aplicación, click en **Start new build**
2. Selecciona **iOS** como plataforma
3. Click en **Set up build configuration**

### Configuración Básica:
- **Build mode**: Release
- **Build for platforms**: iOS
- **iOS code signing**: Automatic (Codemagic managed)

### Configuración de Firma (Code Signing):

**Opción A: Automática (Recomendada para testing)**
1. En la sección **iOS code signing**
2. Selecciona **Automatic**
3. Ingresa tu **Apple ID** (el de tu cuenta de desarrollador)
4. Ingresa tu **App-specific password**:
   - Ve a https://appleid.apple.com
   - Genera una contraseña específica para apps
5. **Bundle ID**: `com.example.nursing_app` (o el que prefieras)

**Opción B: Manual (Si ya tienes certificados)**
1. Sube tu certificado (.p12) y provisioning profile
2. Ingresa la contraseña del certificado

## Paso 5: Configurar Distribución

1. En **Distribution**, selecciona:
   - **App Store Connect** (para TestFlight)
   - O **Download artifact** (para descargar .ipa)

2. Si eliges App Store Connect:
   - Necesitas API Key de App Store Connect
   - Ve a https://appstoreconnect.apple.com
   - Users and Access → Keys → Generate API Key
   - Descarga el archivo .p8
   - Sube a Codemagic

## Paso 6: Iniciar Build

1. Click en **Start new build**
2. Selecciona la rama **main**
3. Click en **Start build**
4. Espera ~15-20 minutos

## Paso 7: Descargar e Instalar

### Opción A: Descarga Directa
1. Cuando termine el build, click en **Download**
2. Descarga el archivo `.ipa`

### Opción B: TestFlight (Recomendado)
1. Si configuraste App Store Connect, la app se subirá automáticamente
2. Ve a TestFlight en tu iPhone
3. Instala la app

## Instalar IPA en iPhone (Sin TestFlight)

### Método 1: AltStore (Windows)
1. Descarga AltStore: https://altstore.io
2. Instala AltServer en tu PC
3. Conecta iPhone por WiFi
4. Arrastra el .ipa a AltStore
5. App válida por 7 días (renovable)

### Método 2: Sideloadly (Windows)
1. Descarga Sideloadly: https://sideloadly.io
2. Conecta iPhone por USB
3. Arrastra el .ipa
4. Ingresa tu Apple ID
5. Instala

### Método 3: Diawi (Online)
1. Ve a https://www.diawi.com
2. Sube el .ipa
3. Comparte el link con tu iPhone
4. Abre en Safari e instala

## Requisitos de Apple

### Cuenta Gratuita:
- Apps expiran cada 7 días
- Máximo 3 apps instaladas
- Solo para testing personal

### Cuenta Developer ($99/año):
- Apps no expiran
- Publicar en App Store
- TestFlight ilimitado

## Solución de Problemas

**Error: "No signing certificate"**
- Verifica que ingresaste correctamente tu Apple ID
- Genera una contraseña específica para apps

**Build falla en "pod install"**
- Asegúrate que `ios/Podfile.lock` esté en el repositorio
- Ejecuta `cd ios && pod install` localmente primero

**App no instala en iPhone**
- Verifica que el dispositivo esté registrado en tu cuenta de desarrollador
- Confía en el certificado: Settings → General → VPN & Device Management

## Próximos Pasos

1. Crea cuenta en Codemagic
2. Sube proyecto a GitHub
3. Configura build automático
4. ¡Descarga tu app para iOS!

¿Necesitas ayuda con algún paso? Avísame.
