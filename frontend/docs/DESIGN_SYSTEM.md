# ShopEase Design System

The application now uses shared design tokens and Material 3 component themes.

## Theme files

- `lib/core/theme/app_colors.dart` – brand, surface, text and border colors.
- `lib/core/theme/app_spacing.dart` – spacing scale.
- `lib/core/theme/app_radius.dart` – shared corner radius scale.
- `lib/core/theme/app_theme.dart` – global Material 3 component styling.

## Reusable widgets

- `lib/shared/widgets/app_button.dart`
- `lib/shared/widgets/app_text_field.dart`
- `lib/shared/widgets/app_surface.dart`

## Guidelines for future screens

1. Use `Theme.of(context).colorScheme` for colors.
2. Use `Theme.of(context).textTheme` for typography.
3. Use `AppSpacing` for spacing.
4. Use `AppRadius` for corner radii.
5. Prefer shared `AppButton`, `AppTextField` and `AppSurface`.
6. Use `LayoutBuilder` and constraints for responsive layouts.
7. Avoid hardcoded colors, repeated inline field styles and fixed screen widths.
8. Keep content readable on phones, tablets and desktop windows.
