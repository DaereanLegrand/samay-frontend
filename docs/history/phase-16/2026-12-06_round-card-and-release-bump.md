# 2026-12-06 — Modern round card, lean lobby, single play path (1.0.2+12)

## What was built

The pass-the-phone minigames (`Verdad o Reto`, and the local leaderboard that
follows it) were brought onto one shared card / pill / rank-row vocabulary, the
lobby lost its dead steps, and the per-game page was cut down to a single
"Jugar ahora" plus the matches. (Commit `8d216e4`; this log and the version
bump are the follow-up.)

- `lib/features/minigames/widgets/minigame_prompt_pill.dart` (new) —
  `MinigamePromptPill` (the soft blurred pill, extracted from
  `truth_dare_screen.dart`) and `MinigamePromptCard` (`surfaceAlt` fill,
  `AppRadius.card`, 1px `hairline` border, `fromLTRB(lg, xl, lg, xl)` padding,
  label→body gap `md`).
- `lib/features/minigames/widgets/minigame_rank_row.dart` (new) —
  `MinigameRankRow`: a 64px Playfair numeral (size 58, height 0.9), podium gold/
  silver/bronze for the top three, name in `titleLarge`, meta line in
  `bodySmall` muted, optional hairline divider.
- `screens/local_match_screen.dart` — the round shows the prompt in a
  `MinigamePromptCard` vertically centred; a two-line turn header via
  `MinigameHeaderTitle(prefix, name, suffix, secondary: title)`; `Listo` is a
  `VButton.emphasized` (inverted, white fill) next to an outlined `Pasar`; the
  round counter sits under the pinned bar; `_summary` uses `MinigameRankRow`
  and `minigamesLocalRoundsPlayed`.
- `screens/local_leaderboard_screen.dart` — rows via `MinigameRankRow`,
  `minigamesLocalRecent` heading, `minigamesLocalRecord(wins, played)`.
- `screens/minigame_detail_screen.dart` — trimmed 1424→556 lines: removed
  `Nueva partida`, the `clasificación` shortcut, the join-by-code block, and the
  entire `_NewPartidaScreen` wizard + `showGroupPickerSheet`. The page is now
  the hero, one `Jugar ahora`, and the partidas.
- `screens/truth_dare_screen.dart` — the private `_PromptBanner` delegates to
  `MinigamePromptPill` (~80 lines removed).
- `local/local_group_providers.dart` — new `playedWithNamesProvider` (distinct
  names from match history, most-played first).
- `local/local_roster.dart` — doc change only: rounds are **per player**.
- `screens/local_lobby_screen.dart` — the count step is a typed/stepped
  `_CountStepper` (a controller + `onTyped`), with the saved groups and the
  "Con quienes has jugado" chips (`_KnownPlayerChip`) on it; saved groups are
  gone from the roster. `_PresetPicker` is one row (presets 3/5/7 + a pencil
  `IconButton` that opens the numeric `_PromptSheet`). `_useGroup` adopts the
  roster and finishes collecting; the saved-group row is a full-width `InkWell`.

l10n added/edited in `lib/l10n/app_{es,en}.arb` (+ generated files):
`minigamesLocalDone`, `minigamesLocalSkip`, `minigamesPlayNow`,
`minigamesLocalRecent`, `minigamesLocalRecord{wins,played}`,
`minigamesLocalRoundsPlayed{count}`, `minigamesLobbyPlayedWith`,
`minigamesLobbyRoundsPerPlayerTitle`, `minigamesLobbyRoundsTotal{count}`;
`minigamesDetailEmptyBody` reworded.

## Decisions made and why

- **One card, one pill, one rank row.** The multi-device `truth_dare_screen`
  and `finished_leaderboard` were the visual reference (byte-identical between
  the old `slim-prod` and `wave1b`). Extracting the three pieces into shared
  widgets keeps the two "pass the phone" surfaces and both leaderboards from
  drifting into four copies of the same layout.
- **`Listo` inverts, `Pasar` stays outlined.** The affirmative action is the
  filled/white button (it is the one that scores); skipping is the quiet one.
- **Rounds are per player.** `rounds × seats` is the match target, so every
  player gets the same turns regardless of table size. The setup shows a
  `minigamesLobbyRoundsTotal` line so the total is visible before starting.
- **Delete the wizard rather than hide it.** The per-game page is not where a
  match is configured; the lobby (reached by `Jugar ahora`) owns every setup
  question. The create wizard, join-by-code and the leaderboard shortcut were
  three competing entry points for one flow.

## Release prep (this commit)

- `pubspec.yaml` → `1.0.2+12` (Dart-only UI change; patch-level name bump from
  `1.0.1`, build number `+12`).
- Play changelogs `fastlane/metadata/android/{en-US,es-419}/changelogs/12.txt`
  and TestFlight `fastlane/metadata/{en-US,es-419}/release_notes.txt` rewritten
  to the round-card + lean setup story.
- `docs/design/DESIGN.md` §3 lobby paragraph corrected to the real widgets
  (`_CountStepper`, `_KnownPlayerChip`, `_SavedGroups`, one-row `_PresetPicker`
  with a pencil — the old `_CustomValueRow` row no longer exists) and the
  `Colors.transparent` line refs refreshed; a "rounds are per player" bullet
  added.

## Mistakes / gotchas

**GOTCHA** — `docs/design/DESIGN.md` still described `_CustomValueRow` and the
segmented "custom" option; the rewrite to a single-row `_PresetPicker` + pencil
made that stale. The doc is the contract for the lobby, so it moved in the same
change.

**GOTCHA** — `ios/Runner.xcodeproj/project.pbxproj` is rewritten by
`xcodebuild`/`flutter run` (objectVersion, SPM ref label, empty
`inputPaths`/`outputPaths`). Those edits are build artifacts, not intent —
reverted before this commit so the release diff is only the card/lobby work.

## Commands run

```bash
dart analyze lib     # clean
flutter test         # 115/115 passing
make check           # clean
```
