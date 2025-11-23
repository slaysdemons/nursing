# UI/UX Improvements Plan

## Goal Description
Address two user-reported issues:
1.  **Visibility**: The "Continuar sin cuenta" (Start without account) button on the Login screen is too small and hard to notice.
2.  **Usability**: The "Convertir" button requires a double-tap when the keyboard is open (one to dismiss keyboard, one to convert).

## Proposed Changes

### Login Screen
#### [MODIFY] [LoginScreen.js](file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/LoginScreen.js)
-   Update `skipButton` style to be more prominent (e.g., larger padding, border, or distinct color).
-   Update `skipText` style to have a larger font size and higher contrast color.

### Home Screen
#### [MODIFY] [HomeScreen.js](file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/HomeScreen.js)
-   Add `keyboardShouldPersistTaps="handled"` to the root `ScrollView` component. This allows the "Convertir" button to receive the press event even when the keyboard is visible.

## Verification Plan

### Manual Verification
-   **Login Screen**:
    -   Launch the app.
    -   Verify that "Continuar sin cuenta" is clearly visible, larger, and looks more clickable.
-   **Home Screen**:
    -   Enter a value in the input field (keyboard appears).
    -   Tap "Convertir" immediately without manually closing the keyboard.
    -   Verify that the conversion happens immediately and the result is displayed.
