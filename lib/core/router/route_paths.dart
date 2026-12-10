abstract final class RoutePaths {
  /// Guest-first entry: the games deck. Reached only once onboarding is done
  /// (a guest with a profile) — otherwise the guard lands on [onboarding].
  static const gamesHome = '/';

  /// The single onboarding screen: 18+ confirmation + terms & privacy.
  static const onboarding = '/onboarding';

  /// Reached from onboarding's decline (X). Blocks play until the visitor
  /// accepts; deliberately re-appears on every boot because nothing is
  /// recorded until acceptance (store consent requirement).
  static const onboardingDeclined = '/onboarding/declined';

  /// Optional account upgrade (Sign in with Apple / Google). Reachable from
  /// the games menu and from Settings; never required to play.
  static const signIn = '/sign-in';

  /// Store-compliance surfaces for a suspended account.
  static const banned = '/banned';
  static const appeals = '/appeals';

  static String appeal({bool banAppeal = false}) =>
      banAppeal ? '/appeals?ban=1' : '/appeals';

  // ── Games (pass-the-phone) ─────────────────────────────────────────────
  // The single-device "pass the phone" LOBBY: player count, names, roster.
  // This is the game's entry point; the multi-device landing (`/minigames/game`),
  // session (`/minigames/session/:id`), per-game play routes, hub, QR scanner
  // and session leaderboard are intentionally absent from this build. Re-adding
  // multiplayer restores those constants from the legacy repo (see
  // docs/RE-ADD-FEATURES.md) without touching the local tier below.
  static String localLobby(String gameType) => '/minigames/local/$gameType';

  /// The single-device play surface for a PROMPT game (verdad o reto, 2
  /// mentiras 1 verdad), dealt straight from the lobby's roster.
  static String localMatch(String gameType) =>
      '/minigames/local/$gameType/play';

  /// Pass-the-phone history/leaderboard.
  static const localLeaderboard = '/minigames/local/history';

  // ── Social (friends + groups) ──────────────────────────────────────────
  static const social = '/social';
  static const groupCreate = '/group/create';
  static String groupDetail(String groupId) => '/group/$groupId';
  static String groupMembers(String groupId) => '/group/$groupId/members';
  static String groupTheme(String groupId) => '/group/$groupId/theme';
  static String inviteToGroup(String groupId) => '/group/$groupId/invite';
  static const userSearch = '/user/search';
  static String userProfile(String userId) => '/user/$userId';
  static const friendsRequests = '/friends/requests';
  static const friendsList = '/friends/list';
  static const blockedUsers = '/settings/blocked';
  static const mutedUsers = '/settings/muted';

  // ── Packs / monetization ──────────────────────────────────────────────
  static const promptPacks = '/packs';
  static const subscriptions = '/subscriptions';

  // ── Profile / settings ────────────────────────────────────────────────
  static const profile = '/profile';
  static const profileEdit = '/profile/edit';
  static const settings = '/settings';
  static const appTheme = '/settings/appearance';
  static const deleteAccount = '/settings/delete-account';
  static const exportData = '/settings/export-data';

  // ── Notifications ─────────────────────────────────────────────────────
  static const notifications = '/notifications';
}
