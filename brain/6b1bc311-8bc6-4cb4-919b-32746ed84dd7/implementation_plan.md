# Implementation Plan - External PDF Viewer

The user wants the option to download PDFs and view them using the device's native PDF viewer (outside the app).

## Proposed Changes

### Dependencies

#### [MODIFY] [pubspec.yaml](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/pubspec.yaml)
- Add `open_filex: ^4.3.2` (or compatible version) to open files with native apps.

### UI & Logic

#### [MODIFY] [books_screen.dart](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/books/books_screen.dart)
- Import `open_filex`.
- In `_buildBookCard`, add a new button or option "Abrir con otra app" (Open with other app) when the PDF is downloaded.
- Implement `_openExternalPdf` method that calls `OpenFilex.open(path)`.

## Verification Plan

### Manual Verification
1.  **Rebuild**: Run `flutter run` to install new dependency.
2.  **Download**: Ensure a PDF is downloaded (e.g., NANDA).
3.  **Open External**: Click the new "Abrir con otra app" button.
4.  **Verify**: Confirm the device prompts to open with a PDF viewer (e.g., Drive PDF Viewer, Adobe Acrobat) or opens it directly.
