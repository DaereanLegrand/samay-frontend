/// Verdad o Reto (truth_dare) prompt kinds. The local tier's prompt pack
/// carries each prompt's `prompt_type` wire value (`'verdad'` / `'reto'`); this
/// file maps those to display concepts for the shared prompt widgets.
library;

import 'package:samay/l10n/app_localizations.dart';

/// The two prompt kinds of Verdad o Reto. `.wire` is the value stored in
/// `minigame_prompts.prompt_type`.
enum TruthDareKind {
  truth('verdad'),
  dare('reto');

  const TruthDareKind(this.wire);

  final String wire;
}

/// Parses a `prompt_type` wire value into [TruthDareKind] (null on unknown /
/// missing values).
TruthDareKind? truthDareKindFromWire(String? value) {
  return switch (value) {
    'verdad' => TruthDareKind.truth,
    'reto' => TruthDareKind.dare,
    _ => null,
  };
}

/// The localized label of a prompt kind ("Verdad" / "Reto").
String truthDareKindLabel(AppLocalizations l10n, TruthDareKind kind) {
  return switch (kind) {
    TruthDareKind.truth => l10n.minigamesTruth,
    TruthDareKind.dare => l10n.minigamesDare,
  };
}

/// The prompt as displayed: the localized kind label, a colon and a newline,
/// then the body — e.g. `Reto:\nBaila 10 segundos` (`Verdad:\n…` for a
/// question). Falls back to the bare body when the kind is unknown.
String truthDarePromptDisplay(
  AppLocalizations l10n, {
  required String body,
  TruthDareKind? kind,
}) {
  if (kind == null) return body;
  return '${truthDareKindLabel(l10n, kind)}:\n$body';
}
