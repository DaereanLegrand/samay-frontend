// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonAccept => 'Accept';

  @override
  String get commonReject => 'Reject';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClose => 'Close';

  @override
  String get commonCreate => 'Create';

  @override
  String get commonSave => 'Save';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonBack => 'Back';

  @override
  String get commonEmail => 'Email';

  @override
  String get commonUser => 'User';

  @override
  String get commonGroup => 'Group';

  @override
  String get commonError => 'Error';

  @override
  String get commonInvite => 'Invite';

  @override
  String get commonMoreOptions => 'More options';

  @override
  String get welcomeSamay => 'samay';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authEmailAlreadyRegistered => 'Email already registered';

  @override
  String get authPrivacyPolicy => 'I accept the Privacy Policy';

  @override
  String get authPrivacyPolicySubtitle =>
      'Learn how we handle your personal data';

  @override
  String get authServiceTerms => 'I accept the Terms of Service';

  @override
  String get authServiceTermsSubtitle => 'Terms of use of the application';

  @override
  String get authPasswordTooWeak =>
      'The password must be at least 8 characters and contain a number.';

  @override
  String get bannedTitle => 'Account suspended';

  @override
  String get bannedDefaultBody => 'Your account has been suspended.';

  @override
  String bannedReasonLabel(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get friendsTitle => 'friends';

  @override
  String get friendsBlockedTitle => 'blocked';

  @override
  String get friendsNoneBlocked => 'You haven\'t blocked anyone';

  @override
  String get profileBlockedUnblockPrompt => 'User is blocked. Unblock?';

  @override
  String get friendsUnblock => 'Unblock';

  @override
  String get friendsSearchHint => 'Search among friends';

  @override
  String get friendsNoneYet => 'No friends yet';

  @override
  String get friendsSearchPrompt => 'Search for users to add friends';

  @override
  String get friendsNoResults => 'No results';

  @override
  String get friendsRequestsTitle => 'requests';

  @override
  String get friendsTabReceived => 'Received';

  @override
  String get friendsTabSent => 'Sent';

  @override
  String get friendsTabInvites => 'Invitations';

  @override
  String get friendsNoReceived => 'No received requests';

  @override
  String get friendsNoSent => 'No sent requests';

  @override
  String get friendsSentYouRequest => 'Sent you a request';

  @override
  String get friendsRequestSent => 'Request sent';

  @override
  String get friendsNoInvites => 'No invitations';

  @override
  String get friendsSearchUsers => 'search';

  @override
  String get friendsSearchPlaceholder => 'Search by username';

  @override
  String get friendsNoUsersFound => 'No users found';

  @override
  String get friendsStatusAccepted => 'Friends';

  @override
  String get friendsStatusPending => 'Requested';

  @override
  String get friendsStatusBlocked => 'Blocked';

  @override
  String get friendsAddFriendButton => 'Add';

  @override
  String get friendsMutualAcceptedTitle => 'Request accepted!';

  @override
  String get friendsMutualAcceptedBody =>
      'You both sent a request: you are friends now.';

  @override
  String get groupsCreateGroup => 'create';

  @override
  String get groupsCreateGroupAction => 'Create group';

  @override
  String get groupsRequests => 'Requests';

  @override
  String get socialTitle => 'social';

  @override
  String get socialTabGroups => 'Groups';

  @override
  String get socialTabFriends => 'Friends';

  @override
  String get socialSearchTooltip => 'Search users';

  @override
  String get groupsNoneYet => 'You don\'t belong to any group';

  @override
  String get groupsNoneYetSubtitle => 'Create a group or join an existing one';

  @override
  String get groupsLimitReached => 'Limit reached';

  @override
  String get groupsLimitReachedBody =>
      'You\'ve reached the limit of 5 groups as a host. Upgrade your subscription to create more.';

  @override
  String get groupsCreatedSnack => 'Group created';

  @override
  String get groupsAddCover => 'Add cover photo';

  @override
  String get groupsNameLabel => 'Group name';

  @override
  String get groupsDescriptionOptional => 'Description (optional)';

  @override
  String get groupsTabMembers => 'Members';

  @override
  String get groupsInvitePending => 'Pending invite';

  @override
  String get groupsInvitePendingBody =>
      'You have been invited to this group. Accept to join it.';

  @override
  String get groupsLeave => 'Leave group';

  @override
  String get groupsFrozenBanner =>
      'Frozen group — upgrade your subscription or transfer the host role';

  @override
  String groupsMembersCountShort(int count) {
    return '$count members';
  }

  @override
  String get groupsNoMembers => 'No members';

  @override
  String get groupsConfirmLeave => 'Are you sure?';

  @override
  String get groupsAbandon => 'Leave';

  @override
  String get groupsPromoteStaff => 'Make staff';

  @override
  String get groupsRoleHost => 'Host';

  @override
  String get groupsRoleStaff => 'Staff';

  @override
  String get groupsRoleMember => 'Member';

  @override
  String get groupsDemoteMember => 'Make member';

  @override
  String get groupsKickMember => 'Remove from group';

  @override
  String groupsKickConfirmTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get groupsKickConfirmBody => 'This action cannot be undone.';

  @override
  String get groupsKick => 'Remove';

  @override
  String get groupsNotFound => 'The group was not found';

  @override
  String get groupsMembersTitle => 'members';

  @override
  String get groupsInviteTitle => 'invite';

  @override
  String groupsInviteCount(int count) {
    return 'Invite ($count)';
  }

  @override
  String groupsInvitedCount(int count) {
    return '$count invited';
  }

  @override
  String get groupsSearchUsersHint => 'Search here...';

  @override
  String get groupsNoResults => 'No results';

  @override
  String get profileTitle => 'profile';

  @override
  String get profileEditTitle => 'edit';

  @override
  String get profileSettingsTitle => 'settings';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profilePrivacy => 'privacy';

  @override
  String get profileBlockedUsers => 'Blocked users';

  @override
  String get profileDeleteMyAccount => 'Delete my account';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String get profileSignOutQuestion => 'Sign out?';

  @override
  String get profileSignOutBody =>
      'Your session will be closed on this device.';

  @override
  String get profileVersion => 'Samay v1.0.0';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get appThemeTitle => 'App colour';

  @override
  String get appThemeSubtitle => 'Pick the colour of the whole app';

  @override
  String get appThemeClassic => 'Classic';

  @override
  String get appThemeMidnight => 'Midnight';

  @override
  String get appThemeForest => 'Forest';

  @override
  String get appThemeViolet => 'Violet';

  @override
  String get appThemeEmber => 'Ember';

  @override
  String get appThemeTeal => 'Teal';

  @override
  String get appThemeRose => 'Rose';

  @override
  String get appThemeLockedPro => 'Requires Pro';

  @override
  String get appThemeLockedVip => 'Requires VIP';

  @override
  String get appThemeGroupFollowsApp =>
      'Groups with no theme of their own use the app colour.';

  @override
  String get settingsSectionAppearance => 'Appearance';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsClearLocalData => 'Clear local data';

  @override
  String get settingsClearLocalDataQuestion => 'Clear local data?';

  @override
  String get settingsClearLocalDataBody =>
      'Your session on this device will end and locally stored messages, notifications, photos and preferences will be deleted. Your account is not deleted.';

  @override
  String get settingsClearLocalDataDone => 'Local data cleared';

  @override
  String get pushGenericTitle => 'Samay';

  @override
  String get pushGenericBody => 'New activity in Samay';

  @override
  String get settingsPrivacyPolicyBody =>
      'Your personal data is used only to operate Samay: sign you in, keep your groups and events running, and protect the community. It is never sold or shared with third parties for advertising.';

  @override
  String get settingsServiceTermsBody =>
      'By using Samay you agree to behave respectfully: no harassment, no spam, and no inappropriate content. Misuse may lead to account suspension.';

  @override
  String get notificationSettingsTitle => 'notifications';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileSaveChanges => 'Save changes';

  @override
  String get profileChangePassword => 'Change password';

  @override
  String get profileUpdatedSnack => 'Profile updated';

  @override
  String get profileMyGroups => 'Groups';

  @override
  String get profileNoGroupsYet => 'You don\'t belong to any group yet';

  @override
  String get profileNoGroupsHint => 'Create or join a group to see it here.';

  @override
  String get profileNoBio => 'No bio';

  @override
  String get profileSharedGroups => 'Shared groups';

  @override
  String get profileNoSharedGroups => 'No shared groups';

  @override
  String get profileFriendRequestSent => 'Friend request sent';

  @override
  String get profileRequestAccepted => 'Request accepted';

  @override
  String get profileAcceptError => 'Error accepting request';

  @override
  String get profileReport => 'Report';

  @override
  String get profileBlock => 'Block';

  @override
  String get profileCancelRequest => 'Cancel request';

  @override
  String get profileAccepting => 'Accepting...';

  @override
  String get profileAcceptRequest => 'Accept request';

  @override
  String get profileSending => 'Sending...';

  @override
  String get profileAddFriend => 'Add friend';

  @override
  String get profileReportTitle => 'Report user';

  @override
  String get profileUserBlocked => 'User blocked';

  @override
  String get profileBlockError => 'Error blocking';

  @override
  String get profileUserUnblocked => 'User unblocked';

  @override
  String get profileUnblockError => 'Error unblocking';

  @override
  String get profileDeleteTitle => 'delete';

  @override
  String get profileDeleteBody =>
      'This action is immediate and irreversible. Your account, profile, credentials, content, and tokens are deleted. Only pseudonymized shard/attendance records (5 years) and restricted report evidence (2 years; illegal content per law) are kept. There is no recovery window.';

  @override
  String get profileDeleteExplanation =>
      'Deleting your account immediately removes your profile, credentials, content, friendships, memberships, and tokens. Only pseudonymized shard/attendance records (5 years) and restricted report evidence (2 years; illegal content per law) are kept. There is no recovery window.';

  @override
  String get profileDeleteNowLabel => 'Delete my account permanently';

  @override
  String get profileDeleteNowBody =>
      'Your profile, credentials, content, and tokens are deleted. Only pseudonymized shard/attendance records (5 years) and restricted report evidence (2 years; illegal content per law) remain. This cannot be undone.';

  @override
  String get profileDeleteNowQuestion => 'Delete your account permanently?';

  @override
  String get profileExportData => 'Export my data';

  @override
  String get profileExportTitle => 'export';

  @override
  String get profileExportBody =>
      'Save a copy of your profile, friendships, groups, events, shards, received messages (ciphertext), minigame answers, device tokens, and reports.';

  @override
  String get profileExportCta => 'Generate file';

  @override
  String get profileExportSuccess =>
      'Export saved on this device and copied to the clipboard.';

  @override
  String get profileExportError => 'Export failed. Please try again.';

  @override
  String get profileConfirmEmail => 'Confirm your email to continue:';

  @override
  String get profileEmailMismatch => 'The email doesn\'t match your account';

  @override
  String get profileAvatarUpdatedSnack => 'Profile photo updated';

  @override
  String get profileAvatarChange => 'Change profile photo';

  @override
  String get paywallHeader => 'Subscription';

  @override
  String get paywallAllTiersVisible =>
      'All plans are visible with no hidden pricing. Choose the one that fits you best.';

  @override
  String get paywallTierFree => 'Free';

  @override
  String get paywallTierPro => 'PRO';

  @override
  String get paywallTierVip => 'VIP';

  @override
  String get paywallPerMonth => '/mo';

  @override
  String get paywallBillingMonthly => 'Monthly';

  @override
  String get paywallBillingAnnual => 'Annual';

  @override
  String paywallAnnualEquivalent(String monthly, String percent) {
    return '$monthly saving $percent%';
  }

  @override
  String get paywallCurrentBadge => 'Current';

  @override
  String get paywallRestore => 'Restore purchases';

  @override
  String get paywallUpgradePro => 'Upgrade to PRO';

  @override
  String get paywallUpgradeVip => 'Upgrade to VIP';

  @override
  String get paywallRowEvents => 'Events per day';

  @override
  String get paywallRowGroups => 'Max groups';

  @override
  String get paywallRowMembers => 'Members per group';

  @override
  String get paywallRowPreshards => 'Monthly preshards';

  @override
  String get paywallRowCosmetics => 'Group cosmetics';

  @override
  String get paywallRowRank => 'Group rank';

  @override
  String get paywallUnlimited => 'Unlimited';

  @override
  String get paywallLimited => 'Limited';

  @override
  String get paywallCosmeticsFull => 'Full';

  @override
  String get paywallCosmeticsFullExclusive => 'Full + exclusive';

  @override
  String get paywallRankMicro => 'micro';

  @override
  String get paywallRankUpToMedium => 'up to medium';

  @override
  String get paywallRankAll => 'all';

  @override
  String get routerRouteNotFound => 'Route not found';

  @override
  String get routerRouteNotFoundBody =>
      'The requested route doesn\'t exist or isn\'t available. Go back and try again.';

  @override
  String get routerGroupNotFound => 'The requested group was not found.';

  @override
  String get routerUserNotFound => 'The requested user was not found.';

  @override
  String get routerErrorTitle => 'oops';

  @override
  String get routerErrorBody =>
      'This screen could not be shown. Go back and try again.';

  @override
  String get errorsNetwork => 'Connection error. Check your internet.';

  @override
  String get errorsUnauthorized => 'Session expired. Sign in again.';

  @override
  String get errorsServer => 'Server error. Try again.';

  @override
  String get errorsInvalidData => 'Invalid data. Check the fields.';

  @override
  String get errorsPermission =>
      'You don\'t have permission to perform this action.';

  @override
  String get errorsRateLimit => 'Too many requests. Wait a moment.';

  @override
  String errorsNotFound(String resource) {
    return '$resource not found.';
  }

  @override
  String get errorsNotFoundGeneric => 'Not found.';

  @override
  String get errorsEmailNotConfirmed =>
      'Email not confirmed. Check your inbox.';

  @override
  String get errorsInvalidEmail => 'Invalid email address.';

  @override
  String get errorsSamePassword => 'Choose a different password.';

  @override
  String get errorsOtpDisabled => 'Code sign-in is disabled.';

  @override
  String get errorsUserBanned => 'Your account is suspended.';

  @override
  String get errorsReauthenticationNeeded => 'Sign in again to continue.';

  @override
  String get errorsInvalidCredentials => 'Invalid email or password';

  @override
  String get errorsOtpExpired => 'The code has expired. Request a new one.';

  @override
  String get errorsInvalidReference => 'Invalid reference';

  @override
  String get errorsAlreadyExists => 'Already exists';

  @override
  String get errorsInvalidFormat => 'Invalid format';

  @override
  String get errorsGeneric => 'An error occurred';

  @override
  String get notificationsTitle => 'notifications';

  @override
  String get notificationSettingsFriendRequests => 'Friend requests';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationsEmptyBody =>
      'When you get updates, they\'ll show up here.';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String get notificationsLoadError => 'Couldn\'t load notifications';

  @override
  String get notificationsTimeNow => 'Now';

  @override
  String notificationsTimeMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String notificationsTimeHours(int hours) {
    return '$hours h ago';
  }

  @override
  String notificationsTimeDays(int days) {
    return '$days d ago';
  }

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String cosmeticsRequiresTier(String tier) {
    return 'Requires $tier';
  }

  @override
  String get minigamesTitle => 'games';

  @override
  String get minigamesGameTruthDare => 'Truth or Dare';

  @override
  String get minigamesTurnBarPrefix => '';

  @override
  String get minigamesTurnBarSuffix => '\'s turn';

  @override
  String get minigamesTruth => 'Truth';

  @override
  String get minigamesDare => 'Dare';

  @override
  String get minigamesAnswerPasarLine =>
      'you can skip if you\'d rather not answer';

  @override
  String get minigamesFinished => 'Game over!';

  @override
  String minigamesPointsAmount(int count) {
    return '$count points';
  }

  @override
  String get searchTooShort => 'Type at least 2 characters to search';

  @override
  String get featureUnavailableTitle => 'Unavailable';

  @override
  String get featureUnavailableBody => 'This feature is not available yet.';

  @override
  String get connectivityOfflineBanner =>
      'No connection — data might not be up to date';

  @override
  String get crashRecoveryBannerTitle =>
      'The app recovered from an unexpected shutdown';

  @override
  String get minigamesLeaderboardTitle => 'leaderboard';

  @override
  String get legalOpenOnline => 'View online';

  @override
  String get profileExportSaved => 'Copy saved in the app storage:';

  @override
  String get notificationCategoryMarketing => 'Promotions';

  @override
  String get notificationCategorySecurity => 'Security';

  @override
  String get notificationCategoryModeration => 'Moderation';

  @override
  String get notificationCategoryLegal => 'Legal';

  @override
  String get notificationCategoryAlwaysOnTitle => 'Always delivered';

  @override
  String get notificationCategoryAlwaysOn => 'Always on';

  @override
  String get notificationSettingsServerNote =>
      'These preferences are saved to your account.';

  @override
  String get notificationSettingsSaveError => 'Could not save the preference.';

  @override
  String get profileMutedUsers => 'Muted users';

  @override
  String get friendsNoneMuted => 'No muted users';

  @override
  String get friendsUnmute => 'Unmute';

  @override
  String get profileMute => 'Mute';

  @override
  String get profileUnmute => 'Unmute';

  @override
  String get profileUserMuted => 'User muted';

  @override
  String get profileMuteError => 'Error muting the user';

  @override
  String get reportTitle => 'Report content';

  @override
  String get reportSent => 'Thanks for reporting. We will review it.';

  @override
  String get reportCategoryHarassment => 'Harassment or abuse';

  @override
  String get reportCategoryHate => 'Hate speech';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryImpersonation => 'Impersonation';

  @override
  String get reportCategoryNcii => 'Non-consensual intimate images';

  @override
  String get reportCategoryThreat => 'Credible threat';

  @override
  String get reportCategoryCsam => 'Illegal content';

  @override
  String get reportCategoryOther => 'Other';

  @override
  String get reportAvatar => 'Report avatar';

  @override
  String get reportGroupCover => 'Report group cover';

  @override
  String get appealsTitle => 'Appeals';

  @override
  String get appealsEmpty => 'You have no appeals';

  @override
  String get appealsSubmit => 'Submit appeal';

  @override
  String get appealsMessageHint =>
      'Explain why this decision should be reviewed (minimum 10 characters).';

  @override
  String get appealsSubmitted => 'Appeal submitted. We will review it.';

  @override
  String get appealStatusOpen => 'Open';

  @override
  String get appealStatusReviewing => 'Under review';

  @override
  String get appealStatusUpheld => 'Upheld';

  @override
  String get appealStatusOverturned => 'Overturned';

  @override
  String get appealStatusClosed => 'Closed';

  @override
  String get reportOutcomesTitle => 'Your reports';

  @override
  String get reportOutcomeEmpty => 'No report outcomes yet';

  @override
  String get bannedAppealCta => 'Appeal this decision';

  @override
  String get bannedAppealTitle => 'Submit a ban appeal';

  @override
  String get groupThemeTitle => 'Group theme';

  @override
  String get groupThemePreview => 'Preview';

  @override
  String get groupThemeControl => 'Who can change it';

  @override
  String get groupThemeControlEveryone => 'Everyone';

  @override
  String get groupThemeControlHostOnly => 'Host only';

  @override
  String get groupThemeControlLocked => 'Locked';

  @override
  String get groupThemePalette => 'Palette';

  @override
  String get groupThemePaletteFree =>
      'The free plan uses fixed black. Upgrade to PRO or VIP to pick colours.';

  @override
  String get groupThemeLockedHint => 'The host locked the theme.';

  @override
  String get groupThemeSaved => 'Theme updated';

  @override
  String get promptPacksTitle => 'packs';

  @override
  String get promptPacksEmpty => 'No packs available yet';

  @override
  String promptPacksCount(int count) {
    return '$count cards';
  }

  @override
  String get onboardingTagline => 'games to pass the time with friends';

  @override
  String get onboardingConsent => 'I confirm I am 18 or older and accept the';

  @override
  String get onboardingStart => 'accept';

  @override
  String get onboardingDecline => 'not now';

  @override
  String get onboardingDeclinedTitle => 'we can\'t let you in yet';

  @override
  String get onboardingDeclinedBody =>
      'To use Samay you have to confirm you are 18 or older and accept the terms and privacy policy. Nothing is saved until you do.';

  @override
  String get onboardingDeclinedBack => 'back to the terms';

  @override
  String get authSignInTitle => 'sign in';

  @override
  String get authSignInBody =>
      'You can play without an account. If you sign in with Apple or Google, your progress is saved and you get it back on another device.';

  @override
  String get minigamesLocalNeedPlayers => 'Add at least two players.';

  @override
  String get minigamesLocalNoPack =>
      'No prompts are downloaded yet. Connect once to load the pack.';

  @override
  String minigamesLocalPlayerName(int number) {
    return 'Player $number';
  }

  @override
  String get minigamesLocalAddPlayer => 'Add player';

  @override
  String get minigamesLocalTie => 'tie';

  @override
  String get minigamesLocalPlayAgain => 'play again';

  @override
  String get minigamesLocalNoPrompt => 'No prompt for this round.';

  @override
  String get minigamesLocalDone => 'Done';

  @override
  String get minigamesLocalSkip => 'Skip';

  @override
  String get onboardingAcceptTerms => 'Terms';

  @override
  String get onboardingAcceptAnd => 'and the';

  @override
  String get onboardingAcceptPrivacy => 'Privacy Policy';

  @override
  String get minigamesPlayNow => 'Play now';

  @override
  String get menuSocial => 'social';

  @override
  String get menuPacks => 'packs';

  @override
  String get menuNotifications => 'notifications';

  @override
  String get menuProfile => 'profile';

  @override
  String get menuSettings => 'settings';

  @override
  String get menuSignIn => 'sign in';

  @override
  String get minigamesLobbyPlayersQuestion => 'How many are playing?';

  @override
  String get minigamesLobbyNamePrompt => 'Enter your name or alias';

  @override
  String get minigamesLobbyPassRight =>
      'Pass the device to someone on your right';

  @override
  String minigamesLobbyNamesProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get minigamesLobbySaveGroupQuestion => 'Save this group?';

  @override
  String get minigamesLobbySaveGroupHint =>
      'You can reuse it on the next game night.';

  @override
  String get minigamesLobbySavedGroups => 'Saved groups';

  @override
  String get minigamesLobbyNoSavedGroups => 'No saved groups yet.';

  @override
  String get minigamesLobbyUseGroup => 'use';

  @override
  String get minigamesLobbyPlayersTitle => 'Players';

  @override
  String get minigamesLobbyPlay => 'play';

  @override
  String get minigamesLobbyNameRequired => 'Enter a name.';

  @override
  String get minigamesLobbyDeleteGroup => 'Delete group';

  @override
  String get commonSkip => 'Skip';

  @override
  String minigamesLocalRoundOf(int round, int total) {
    return 'round $round of $total';
  }

  @override
  String get minigamesLeaderboardEmpty => 'No games played yet.';

  @override
  String minigamesLeaderboardGames(int count) {
    return '$count games';
  }

  @override
  String get minigamesLobbyNeedPlayers => 'You need at least two players.';

  @override
  String get minigamesLobbyEditTitle => 'Change name';

  @override
  String get minigamesLobbyAddTitle => 'Add player';

  @override
  String minigamesLobbyPlayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count players',
      one: '1 player',
    );
    return '$_temp0';
  }

  @override
  String get minigamesLobbyCustomRounds => 'Number of rounds…';

  @override
  String get minigamesLocalRecent => 'recent';

  @override
  String minigamesLocalRecord(int wins, int played) {
    return '$wins wins · $played games';
  }

  @override
  String minigamesLocalRoundsPlayed(int count) {
    return '$count rounds';
  }

  @override
  String get minigamesLobbyPlayedWith => 'People you\'ve played with';

  @override
  String get minigamesLobbyRoundsPerPlayerTitle => 'Rounds per player';

  @override
  String minigamesLobbyRoundsTotal(int count) {
    return '$count rounds in total';
  }
}
