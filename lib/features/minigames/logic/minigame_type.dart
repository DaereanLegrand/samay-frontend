/// The playable mini-game.
///
/// This is the SINGLE owner registry of game types on the client. `value` is
/// the wire string used by the `mini_game_type` DB enum, the `game_type`
/// column and the prompt-pack RPCs. Every surface (deck, local tier, prompt
/// packs, l10n) derives from this enum; add a game here once and every switch
/// that must know about it will fail to compile until it is handled — no
/// per-screen copies of the mapping.
enum MinigameType {
  truthDare('truth_dare');

  const MinigameType(this.value);

  /// The canonical wire value (also the `minigameGameName` lookup key).
  final String value;

  /// Tolerant lookup: null/unknown wire values return null so callers can fall
  /// back (unknown enum values the DB may carry ahead of the app are skipped,
  /// never thrown).
  static MinigameType? fromWire(String? wire) => switch (wire) {
    'truth_dare' => MinigameType.truthDare,
    _ => null,
  };
}
