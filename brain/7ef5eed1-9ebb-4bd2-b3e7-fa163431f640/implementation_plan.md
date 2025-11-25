# Global PDF Search and Performance Optimization

## Goal
Implement true global search across all 6 NIC PDF parts using headless text extraction, re-enable text selection for copy/paste, and optimize scroll performance.

## User Review Required
> [!IMPORTANT]
> This implementation introduces a "Hybrid Search" approach:
> 1. **Background Search**: Uses `syncfusion_flutter_pdf` to scan all files without rendering them. This gives accurate counts of matches per part.
> 2. **Visual Highlight**: When navigating to a part, the viewer's built-in search is triggered to highlight the specific matches.

## Proposed Changes

### Core Logic
#### [NEW] [pdf_search_service.dart](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/services/pdf_search_service.dart)
- Create a service to handle headless PDF operations.
- Method `searchInAssets(List<String> assetPaths, String query)`:
  - Loads each asset as bytes.
  - Creates `PdfDocument`.
  - Uses `PdfTextExtractor` to find text instances.
  - Returns a map of `PartIndex -> MatchCount`.

### UI Components
#### [MODIFY] [multi_pdf_viewer_screen.dart](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/books/multi_pdf_viewer_screen.dart)
- **Search Logic**:
  - Replace current controller-based search loop with `PdfSearchService`.
  - Show "Searching..." indicator while background service runs.
  - Display results grouped by part.
  - On navigation: Jump to part -> Trigger `controller.searchText(query)` to highlight.
- **Performance & Features**:
  - Set `enableTextSelection: true` (User request).
  - Keep `NeverScrollableScrollPhysics` for PageView (proven to fix conflicts).
  - Ensure `enableHyperlinkNavigation: true`.

## Verification Plan

### Manual Verification
1. **Search Accuracy**:
   - Search for a common term (e.g., "intervención").
   - Verify it shows results for ALL parts (e.g., "Part 1: 10 matches", "Part 2: 5 matches").
   - Click a result in Part 2 -> Verify app switches to Part 2 and highlights text.
2. **Text Selection**:
   - Long press on text -> Verify selection handles appear.
   - Copy text -> Paste in another app to verify.
3. **Scroll Performance**:
   - Scroll vertically in a heavy part.
   - Verify smoothness.
