# Verificación de Historial, Autenticación, Donación y Temperatura

He implementado la función de historial con un sistema de **Registro e Inicio de Sesión Local**, un botón de **Donación PayPal** y conversiones de **Temperatura**.

## Cambios Realizados

- **Autenticación Local**: Sistema de usuarios y contraseñas guardado en el dispositivo.
- **Multi-usuario**: Cada usuario tiene su propio historial privado.
- **Donación**: Botón para apoyar el desarrollo vía PayPal.
- **Temperatura**: Conversión entre Celsius, Fahrenheit y Kelvin.
- **Pantallas**:
    - `LoginScreen`: Permite registrarse o iniciar sesión.
    - `HomeScreen`: Muestra el usuario actual, guarda conversiones y tiene botón de donación.
    - `HistoryScreen`: Muestra solo el historial del usuario logueado.

## Pasos para Verificar

1.  **Ejecutar la App**:
    ```bash
    npx expo start
    ```

2.  **Prueba de Registro y Login**:
    - Regístrate con un usuario nuevo o inicia sesión.
    - Verifica que tu nombre aparezca en la pantalla principal.

3.  **Prueba de Temperatura**:
    - Selecciona "Temperatura" en el menú superior.
    - Convierte **100 Celsius a Fahrenheit**. Debería dar **212**.
    - Convierte **0 Celsius a Kelvin**. Debería dar **273.15**.
    - Verifica que el resultado se guarde en el Historial.

4.  **Prueba de Donación**:
    - En la pantalla principal, baja hasta el final.
    - Toca el botón amarillo **"💖 Apóyanos con una donación en PayPal"**.
    - Debería abrirse el enlace configurado.
