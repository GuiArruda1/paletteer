import 'package:material_ui/material_ui.dart';

/// Neutral studio themes designed so extracted colors are judged without
/// competing brand color cast.
abstract final class PaletteerTheme {
  static const _darkBackground = Color(0xFF0F0F12);
  static const _darkSurface = Color(0xFF18181D);
  static const _darkSurfaceHigh = Color(0xFF23232A);
  static const _darkOutline = Color(0xFF2E2E38);

  static const _lightBackground = Color(0xFFF6F6F8);
  static const _lightSurface = Color(0xFFFFFFFF);
  static const _lightSurfaceHigh = Color(0xFFECECF0);
  static const _lightOutline = Color(0xFFDCDCE3);

  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: Color(0xFFF4F4F6),
      onPrimary: Color(0xFF0F0F12),
      secondary: Color(0xFFA1A1B0),
      onSecondary: Color(0xFF0F0F12),
      surface: _darkSurface,
      onSurface: Color(0xFFF4F4F6),
      surfaceContainerHighest: _darkSurfaceHigh,
      outline: _darkOutline,
      outlineVariant: _darkOutline,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: _darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkBackground,
        foregroundColor: Color(0xFFF4F4F6),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _darkSurface,
        indicatorColor: _darkSurfaceHigh,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected
                ? const Color(0xFFF4F4F6)
                : const Color(0xFF7A7A88),
          );
        }),
      ),
      dividerColor: _darkOutline,
    );
  }

  static ThemeData get light {
    const scheme = ColorScheme.light(
      primary: Color(0xFF141418),
      secondary: Color(0xFF5A5A66),
      onSurface: Color(0xFF141418),
      surfaceContainerHighest: _lightSurfaceHigh,
      outline: _lightOutline,
      outlineVariant: _lightOutline,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: _lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightBackground,
        foregroundColor: Color(0xFF141418),
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: _lightSurface,
        indicatorColor: _lightSurfaceHigh,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      dividerColor: _lightOutline,
    );
  }
}
