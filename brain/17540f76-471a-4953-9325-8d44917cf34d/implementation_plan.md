# Implementation Plan - UI Refinements & Asset Generation

## Goal Description
Refine calculator UIs based on user feedback and generate professional assets for Insulin and Capurro sections to replace broken/missing images.

## User Review Required
> [!NOTE]
> I will generate new images for the Insulin chart and Capurro scale using DALL-E 3 to ensure they look professional and fit the app's design.

## Proposed Changes

### Calculators
#### [MODIFY] [other_calculators.dart](file:///c:/Users/chayg/.gemini/antigravity/scratch/nursing_app/lib/screens/calculators/other_calculators.dart)
- **PAM Calculator:** Swap the order of Systolic and Diastolic input fields. (Diastolic top, Systolic bottom).
- **Insensible Loss Calculator:** Remove the "Horario" (Schedule) text field and its controller.

### Assets
#### [NEW] Generated Images
- Generate `assets/images/insulin_chart.png`: A visual chart of insulin types.
- Generate `assets/images/capurro_chart.png`: A visual guide for the Capurro scale.

## Verification Plan

### Manual Verification
1.  **PAM Calculator:** Open and verify Diastolic is the first input, Systolic is the second. Test calculation.
2.  **Insensible Loss:** Open and verify "Horario" field is gone. Test calculation.
3.  **Images:** Check "Fármacos > Insulina" and "Escalas > Capurro" to see the new generated images displayed correctly.
