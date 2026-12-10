import 'package:flutter/material.dart';
import 'package:samay/features/minigames/logic/minigame_type.dart';
import 'package:samay/l10n/app_localizations.dart';

/// Localized name of a `game_type` column value (the DB enum string maps to
/// the l10n label; unknown values fall back to the raw data string).
///
/// This is the single game-name resolver: the deck, the prompt-pack catalogue
/// and every local screen name a game through it, so adding a game is one enum
/// arm here plus the l10n pair.
String minigameGameName(AppLocalizations l10n, String? gameType) {
  return switch (gameType) {
    'truth_dare' => l10n.minigamesGameTruthDare,
    // Unknown/absent wire value: fall back to the generic title or a
    // humanised spelling of the raw string.
    _ when gameType == null || gameType.isEmpty => l10n.minigamesTitle,
    _ => gameType.replaceAll('_', ' '),
  };
}

/// The minigame name rendered LOWERCASE: the lobby's title is "verdad o reto"
/// for Verdad o Reto. [minigameGameName] resolves the localized label, then
/// `.toLowerCase()` produces the wire-friendly casing in both locales.
String minigameGameNameLower(AppLocalizations l10n, String? gameType) {
  return minigameGameName(l10n, gameType).toLowerCase();
}

/// Icon for a [MinigameType] — the single per-game icon used wherever a game
/// needs a symbol (deck, pickers, future surfaces).
IconData minigameIcon(MinigameType type) => switch (type) {
  MinigameType.truthDare => Icons.psychology,
};
