/// Declarative round shapes for single-device play.
///
/// On one device there is no server session, so the UI computes the same round
/// information locally: which prompt kind a truth-or-dare round uses and the
/// prompt drawn for it. Everything here is data + pure functions (no widgets,
/// no plugins), so the round-shape math is unit-testable.
library;

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:samay/features/minigames/logic/minigame_type.dart';
import 'package:samay/features/minigames/local/local_player.dart';
import 'package:samay/features/minigames/local/local_prompt_pack.dart';

/// The per-game round descriptor the UI renders. Every concrete shape knows
/// [gameType] and the round it describes.
@immutable
sealed class LocalRoundShape {
  const LocalRoundShape({
    required this.gameType,
    required this.round,
    required this.judgeId,
    required this.subjectId,
  });

  final MinigameType gameType;
  final int round;
  final String judgeId;
  final String subjectId;
}

/// Verdad o Reto: the subject must answer a [promptType] prompt.
@immutable
class TruthDareRoundShape extends LocalRoundShape {
  const TruthDareRoundShape({
    required super.round,
    required super.judgeId,
    required super.subjectId,
    required this.promptType,
    required this.prompt,
  }) : super(gameType: MinigameType.truthDare);

  /// `verdad` or `reto` — alternates every round.
  final String promptType;

  /// The prompt drawn for this round (null when the pack ran dry).
  final LocalPrompt? prompt;
}

/// The truth-or-dare prompt kind of [round]: `verdad` on even rounds, `reto`
/// on odd ones (the alternation the shared game rules describe).
String truthDarePromptTypeForRound(int round) =>
    round.isEven ? 'verdad' : 'reto';

/// Builds the round shape for [gameType].
///
/// [judge] is the rotating asker and [subject] the seat that must answer — the
/// caller passes the match controller's rotation. [random] makes every draw
/// deterministic for a seeded match.
LocalRoundShape localRoundShapeFor({
  required MinigameType gameType,
  required LocalPromptPack pack,
  required List<LocalPlayer> players,
  required int round,
  required LocalPlayer judge,
  required LocalPlayer subject,
  Set<String> excludeIds = const {},
  Random? random,
}) {
  final rng = random ?? Random();
  switch (gameType) {
    case MinigameType.truthDare:
      final promptType = truthDarePromptTypeForRound(round);
      final prompt = pack.pickFor(
        promptType: promptType,
        excludeIds: excludeIds,
        random: rng,
      );
      return TruthDareRoundShape(
        round: round,
        judgeId: judge.id,
        subjectId: subject.id,
        promptType: promptType,
        prompt: prompt,
      );
  }
}
