# Samay — Flutter client

Samay is a party/minigames app for groups of friends: four games, one-tap
guest onboarding, played pass-the-phone on a single shared device.

> This is the clean-room build: the multi-device minigame tier and the dormant
> features (events, chat, photos, cosmetics, feed, rankings) are intentionally
> absent. See [`docs/RE-ADD-FEATURES.md`](docs/RE-ADD-FEATURES.md) for the
> no-duplication map to bring any of them back.

- Client: <https://github.com/DaereanLegrand/samay-frontend>
- Backend: <https://github.com/DaereanLegrand/samay-backend>

## What this is

- **Games only.** Verdad o Reto, pass-the-phone.
  There is no bottom navigation: the app opens on the vertical games deck (the
  current game centred, drag to cycle, tap to open), and social, packs,
  notifications, profile and settings live in the header menu.
- **Guest-first.** One tap on the onboarding button (`onboardingStart`)
  creates an anonymous account and records the 18+/terms acceptance.
  Apple/Google sign-in is optional and links onto the same account (same uid).
- **Two play modes.**
  - Single device ("pass the phone"): fully local, no server session, two or
    more players on one phone, prompts from a cached pack.
  - Multi-device: a server session joined with a 6-character code or QR
    (`samay://join/<CODE>`), with E2EE answers.
- **Prompt packs** are served by the backend, cached on device for offline play,
  and some are gated by subscription tier (RevenueCat).
- **This is a slim build.** Events, chat, feed, photos, rankings, shards/wagers
  and cosmetics were removed and will be re-added progressively.

## Requirements

- Flutter 3.44.1 (the version the Android wrapper and pods were verified
  against); the app requires Dart SDK `^3.11.4` (`pubspec.yaml`)
- Xcode with CocoaPods (iOS) or the Android SDK and a device/emulator
- `gum` — `make init` is an interactive script
- A reachable backend: run the [backend
  repo](https://github.com/DaereanLegrand/samay-backend) locally. There is no
  app env file: config comes from the backend's `.env/testing-local.env` for
  `ENV=testing-local`, or from the vault for the release ENVs.

## Quick start

Run the backend first. This app has **no env file of its own**: for
`ENV=testing-local` the Makefile reads the monorepo-level
`../backend/.env/testing-local.env` (URL, anon key, OAuth ids; override the path with
`LOCAL_JWT_ENV`) and expects Kong on port 54396. Release ENVs read the vault.

```sh
flutter pub get
make -C ../backend init  ENV=testing-local   # once: mint the local secrets
make -C ../backend start ENV=testing-local   # the stack the app talks to
make init ENV=testing-local                            # check the prerequisites
make start ENV=testing-local                           # = make dev
```

`ENV` is required on every run/build verb and is one of
`testing-local | testing | staging | prod`.

## Project layout

| Path | What lives there |
|---|---|
| `lib/core/` | config, no-nav router, providers, services, theme |
| `lib/features/minigames/` | the four games; the single-device engine is in `local/` |
| `lib/features/packs/` | prompt-pack service, cache-first repository, catalogue |
| `lib/features/auth/` | the single consent gate and optional account linking |
| `lib/features/{friends,groups,notifications,profile,social}/` | header-menu screens |
| `lib/crypto/` | E2EE primitives used by multiplayer answers |
| `test/` | Dart tests, including `local_match_test.dart` |

The server side (self-hosted Supabase + Go admin API) lives in the
[backend repo](https://github.com/DaereanLegrand/samay-backend).

## Testing

```sh
flutter test     # Dart unit tests (115 currently)
make analyze     # dart analyze
make test        # Makefile static gate (test/opt-008-makefile-static.sh)
make check       # dart analyze + flutter analyze + secret scan
```

## Branch notes

This is the `slim-prod` branch: what it is, what was changed and why is
documented in [`docs/SLIM-PROD.md`](docs/SLIM-PROD.md).

## License

Samay is released under the **GNU Affero General Public License, version 3**
(AGPL-3.0). The full text is in [`LICENSE`](LICENSE); third-party assets and
disclosures are listed in [`NOTICE`](NOTICE). AGPL-3.0 requires that anyone who
runs a modified version of this software as a network service offers its
corresponding source to the users of that service.
