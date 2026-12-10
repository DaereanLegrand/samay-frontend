# Re-adding features (no-duplication contract)

This repo is the clean-room split: it ships only owner code. **Only
`truth_dare` (Verdad o Reto) ships**; the other three party games, the
multi-device subsystem and the dormant features (events, chat, photos,
cosmetics, feed, rankings) are **absent**, not stubbed. This file maps how to
bring any of them back **without duplicating logic or data**.

The previous, full tree lives in the archived legacy repo
(`samay-frontend-legacy`; tag `pre-deprecation-2026-12-07`). Copy from there —
never re-author a second copy of something that already exists.

## The one rule

Each concern has exactly **one owner**. Adding a feature extends the owner; it
never clones it:

| Concern | Single owner | Never do this |
|---|---|---|
| Game catalogue | `lib/features/minigames/logic/minigame_type.dart` (the enum, `.value` = wire string, `fromWire`) | a second `MinigameType`, a per-screen wire switch |
| Game names/icons | `lib/features/minigames/logic/minigame_meta.dart` | duplicating the name/icon switch in a screen |
| Themes/inks | `lib/features/minigames/widgets/minigame_inks.dart` | per-widget colour reads |
| Prompt content | backend `100_minigames/prompt_bank.sql` + `300_slim/02` (fetched via `prompt_pack_service.dart`) | hard-coding prompts in the client |
| Local engine | `lib/features/minigames/local/*` | a second pass-the-phone engine |
| Deep-link seam | `lib/core/deep_links/deep_link_handler.dart` (`deepLinkStreamProvider`) | a second platform-link listener |
| Realtime seam | `lib/core/services/realtime_service.dart` | ad-hoc channels in widgets |

Adding a **new game** is: one `MinigameType` arm + one `minigameGameName`/icon
arm + one backend `mini_game_type` value + its prompt seed. Nothing else.

## Re-adding the retired party games

Botella/Brújula, Charadas and 2 Mentiras 1 Verdad, plus their multi-device
tiers, live only in `samay-frontend-legacy`. To bring one back: copy its
screens/widgets/decks and its `MinigameType` arm from the legacy repo, add the
matching backend `mini_game_type` value + prompt seed (see the backend
`docs/RE-ADD-FEATURES.md`), and its l10n pair. Reuse `minigame_meta`,
`minigame_inks` and the local engine — never fork them.

## Re-adding the multi-device tier

Recover every removed file from `samay-frontend-legacy`. Re-add in this order
and **reuse** the existing primitives:

1. **Routes** — restore the legacy `route_paths.dart` constants (`minigame`,
   `minigameSession`, per-game `truthDare/twoTruths/brujula/charades`,
   `minigames(:groupId)`, `minigamesDirect`, `minigameLeaderboard`,
   `joinScanner`) and their `app_router.dart` entries. The local routes stay.
2. **Engine/service** — restore `core/services/minigame_service.dart`,
   `logic/minigame_engine.dart`, `logic/two_truths.dart`, `providers/*` and the
   two realtime listeners. They must consume the existing `MinigameType`,
   `minigame_meta`, `minigame_inks` — no forks.
3. **Screens/widgets** — copy the screens and multiplayer widgets. They already
   depend on the shared `BottleBoard`, `MinigamePromptPill`, `MinigameRankRow`,
   `MinigameHeaderTitle`.
4. **Seams currently collapsed to local-only** (each is one line/branch):
   - `games_home_screen.dart`: `onOpen` back to the game landing page.
   - `games_deck.dart`: re-add the `pendingByType` invite-badge parameter.
   - `notifications`: re-add `minigame_invite`/`minigame_turn` deep-link/icon arms.
   - `group_detail_screen.dart`: the "crear partida" action.
   - `settings_screen.dart` + `user_service.dart`: invite-privacy tile/RPCs.
   - `feature_flags.dart`: re-add the `qr` flag.
   - `realtime_service.dart`: `subscribeToMinigameSessions`.
   - `auth_scope_reset.dart`: re-list the minigame providers.
   - `deep_link_handler.dart`: the join-code handler branch.
   - `AndroidManifest.xml` / `ios/Runner.{,Debug.}entitlements`: `/j/` +
     `samay://join` filters + the associated domain.
5. **Packages** — re-add `qr_flutter` + `mobile_scanner` to `pubspec.yaml`.
6. **Platforms** — web/linux/macos/windows were removed; `flutter create
   --platforms=...` regenerates them when a desktop/web target returns.

## Dormant features

Events/chat/photos/cosmetics/feed/rankings were pruned the same way: restore
their `lib/features/<name>` dirs and routes from the legacy repo, and re-add the
matching backend migration families (see the backend repo's
`docs/RE-ADD-FEATURES.md`).
