import 'package:flutter/material.dart';
import 'package:samay/core/theme/app_theme_scope.dart';

/// The themed inks a minigame surface paints, resolved from the ambient theme
/// scope. Outside a themed surface these are the app's design tokens.
///
/// This is the only place minigame widgets read ink colors; when a group theme
/// later wraps a play surface, these resolve through [AppThemeScope] with no
/// per-widget change.
class MinigameInks {
  const MinigameInks._({
    required this.primary,
    required this.muted,
    required this.surface,
    required this.surfaceAlt,
    required this.hairline,
    required this.border,
    required this.themed,
  });

  factory MinigameInks.of(BuildContext context) {
    final palette = AppThemeScope.paletteOf(context);
    final themed = AppThemeScope.isThemed(context);
    return MinigameInks._(
      primary: palette.foreground,
      muted: palette.mutedForeground,
      surface: palette.surface,
      surfaceAlt: palette.surfaceAlt,
      hairline: palette.hairline,
      border: palette.border,
      themed: themed,
    );
  }

  final Color primary;
  final Color muted;
  final Color surface;
  final Color surfaceAlt;
  final Color hairline;
  final Color border;
  final bool themed;
}
