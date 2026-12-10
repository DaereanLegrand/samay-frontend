import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('en'),
  ];

  /// Generic confirmation button label
  ///
  /// In es, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// Generic cancel button label
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get commonCancel;

  /// Generic accept button label
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get commonAccept;

  /// Generic reject button label
  ///
  /// In es, this message translates to:
  /// **'Rechazar'**
  String get commonReject;

  /// Generic retry button label
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get commonRetry;

  /// Generic close button label
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get commonClose;

  /// Generic create button label
  ///
  /// In es, this message translates to:
  /// **'Crear'**
  String get commonCreate;

  /// Generic save button label
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get commonSave;

  /// Generic delete button label
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get commonDelete;

  /// Advances to the next step
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get commonContinue;

  /// Generic back button label
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get commonBack;

  /// Email input field label
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get commonEmail;

  /// Generic fallback user display name
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get commonUser;

  /// Generic fallback group display name
  ///
  /// In es, this message translates to:
  /// **'Grupo'**
  String get commonGroup;

  /// Generic error dialog title
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get commonError;

  /// Generic invite button label
  ///
  /// In es, this message translates to:
  /// **'Invitar'**
  String get commonInvite;

  /// Accessibility tooltip for icon-only overflow menus
  ///
  /// In es, this message translates to:
  /// **'Más opciones'**
  String get commonMoreOptions;

  /// Welcome screen brand wordmark
  ///
  /// In es, this message translates to:
  /// **'samay'**
  String get welcomeSamay;

  /// Sign in with Apple button label
  ///
  /// In es, this message translates to:
  /// **'Continuar con Apple'**
  String get authContinueWithApple;

  /// Google sign-in button label
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get authContinueWithGoogle;

  /// Dialog title when the email already has an account
  ///
  /// In es, this message translates to:
  /// **'Correo ya registrado'**
  String get authEmailAlreadyRegistered;

  /// Privacy policy checkbox label
  ///
  /// In es, this message translates to:
  /// **'Acepto la Política de Privacidad'**
  String get authPrivacyPolicy;

  /// Privacy policy checkbox subtitle
  ///
  /// In es, this message translates to:
  /// **'Conoce cómo manejamos tus datos personales'**
  String get authPrivacyPolicySubtitle;

  /// Terms of service checkbox label
  ///
  /// In es, this message translates to:
  /// **'Acepto los Términos de Servicio'**
  String get authServiceTerms;

  /// Terms of service checkbox subtitle
  ///
  /// In es, this message translates to:
  /// **'Condiciones de uso de la aplicación'**
  String get authServiceTermsSubtitle;

  /// Validation error for a weak password
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 8 caracteres y contener un número.'**
  String get authPasswordTooWeak;

  /// Ban screen title shown to suspended users
  ///
  /// In es, this message translates to:
  /// **'Cuenta suspendida'**
  String get bannedTitle;

  /// Ban screen body shown when no ban reason was stored
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido suspendida.'**
  String get bannedDefaultBody;

  /// Ban screen body including the stored ban reason
  ///
  /// In es, this message translates to:
  /// **'Motivo: {reason}'**
  String bannedReasonLabel(String reason);

  /// Friends list screen app bar title
  ///
  /// In es, this message translates to:
  /// **'amigos'**
  String get friendsTitle;

  /// Blocked users screen app bar title
  ///
  /// In es, this message translates to:
  /// **'bloqueados'**
  String get friendsBlockedTitle;

  /// Empty state when the user has not blocked anyone
  ///
  /// In es, this message translates to:
  /// **'No has bloqueado a nadie'**
  String get friendsNoneBlocked;

  /// Shadow block (E3/E4)
  ///
  /// In es, this message translates to:
  /// **'Usuario bloqueado. ¿Desbloquear?'**
  String get profileBlockedUnblockPrompt;

  /// Unblock button label
  ///
  /// In es, this message translates to:
  /// **'Desbloquear'**
  String get friendsUnblock;

  /// Search field hint on the friends list
  ///
  /// In es, this message translates to:
  /// **'Buscar entre amigos'**
  String get friendsSearchHint;

  /// Empty state heading when the user has no friends
  ///
  /// In es, this message translates to:
  /// **'Sin amigos aún'**
  String get friendsNoneYet;

  /// Empty state helper text prompting a user search
  ///
  /// In es, this message translates to:
  /// **'Busca usuarios para agregar amigos'**
  String get friendsSearchPrompt;

  /// Empty state when the friends filter matches nothing
  ///
  /// In es, this message translates to:
  /// **'No hay resultados'**
  String get friendsNoResults;

  /// Requests screen app bar title
  ///
  /// In es, this message translates to:
  /// **'solicitudes'**
  String get friendsRequestsTitle;

  /// Requests screen tab label
  ///
  /// In es, this message translates to:
  /// **'Recibidas'**
  String get friendsTabReceived;

  /// Requests screen tab label
  ///
  /// In es, this message translates to:
  /// **'Enviadas'**
  String get friendsTabSent;

  /// Requests screen tab label
  ///
  /// In es, this message translates to:
  /// **'Invitaciones'**
  String get friendsTabInvites;

  /// Empty state for the received-requests tab
  ///
  /// In es, this message translates to:
  /// **'Sin solicitudes recibidas'**
  String get friendsNoReceived;

  /// Empty state for the sent-requests tab
  ///
  /// In es, this message translates to:
  /// **'Sin solicitudes enviadas'**
  String get friendsNoSent;

  /// Subtitle for a received friend request
  ///
  /// In es, this message translates to:
  /// **'Te envió una solicitud'**
  String get friendsSentYouRequest;

  /// Subtitle for a sent friend request and snackbar after sending one
  ///
  /// In es, this message translates to:
  /// **'Solicitud enviada'**
  String get friendsRequestSent;

  /// Empty state for the group-invites tab
  ///
  /// In es, this message translates to:
  /// **'Sin invitaciones'**
  String get friendsNoInvites;

  /// User search screen app bar title
  ///
  /// In es, this message translates to:
  /// **'buscar'**
  String get friendsSearchUsers;

  /// Search field hint on the user search screen
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre de usuario'**
  String get friendsSearchPlaceholder;

  /// Empty state when the user search matches nothing
  ///
  /// In es, this message translates to:
  /// **'No se encontraron usuarios'**
  String get friendsNoUsersFound;

  /// Friendship status label for accepted friends
  ///
  /// In es, this message translates to:
  /// **'Amigos'**
  String get friendsStatusAccepted;

  /// Friendship status label for pending requests
  ///
  /// In es, this message translates to:
  /// **'Solicitado'**
  String get friendsStatusPending;

  /// Friendship status label for blocked users
  ///
  /// In es, this message translates to:
  /// **'Bloqueado'**
  String get friendsStatusBlocked;

  /// Send-friend-request button label
  ///
  /// In es, this message translates to:
  /// **'Agregar'**
  String get friendsAddFriendButton;

  /// Mutual-friend dialog title when a friend request is accepted instantly (R15)
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud aceptada!'**
  String get friendsMutualAcceptedTitle;

  /// Mutual-friend dialog body when a friend request is accepted instantly (R15)
  ///
  /// In es, this message translates to:
  /// **'Ambos se enviaron solicitud: ya son amigos.'**
  String get friendsMutualAcceptedBody;

  /// Create-group screen Header title (verbatim/lowercase)
  ///
  /// In es, this message translates to:
  /// **'crear'**
  String get groupsCreateGroup;

  /// Create-group action button label (Title Case)
  ///
  /// In es, this message translates to:
  /// **'Crear grupo'**
  String get groupsCreateGroupAction;

  /// Friend-requests shortcut button label
  ///
  /// In es, this message translates to:
  /// **'Solicitudes'**
  String get groupsRequests;

  /// Social tab screen app bar title
  ///
  /// In es, this message translates to:
  /// **'social'**
  String get socialTitle;

  /// Social screen inner pill tab label (groups sub-tab)
  ///
  /// In es, this message translates to:
  /// **'Grupos'**
  String get socialTabGroups;

  /// Social screen inner pill tab label (friends sub-tab)
  ///
  /// In es, this message translates to:
  /// **'Amigos'**
  String get socialTabFriends;

  /// Tooltip for the magnifier (search) icon button in the Amigos sub-tab
  ///
  /// In es, this message translates to:
  /// **'Buscar usuarios'**
  String get socialSearchTooltip;

  /// Empty state heading when the user belongs to no group
  ///
  /// In es, this message translates to:
  /// **'No perteneces a ningún grupo'**
  String get groupsNoneYet;

  /// Empty state helper text on the my-groups screen
  ///
  /// In es, this message translates to:
  /// **'Crea un grupo o únete a uno existente'**
  String get groupsNoneYetSubtitle;

  /// Dialog title when the host group limit is reached
  ///
  /// In es, this message translates to:
  /// **'Límite alcanzado'**
  String get groupsLimitReached;

  /// Dialog body explaining the 5-group host limit
  ///
  /// In es, this message translates to:
  /// **'Has alcanzado el límite de 5 grupos como host. Actualiza tu suscripción para crear más.'**
  String get groupsLimitReachedBody;

  /// Snackbar after creating a group
  ///
  /// In es, this message translates to:
  /// **'Grupo creado'**
  String get groupsCreatedSnack;

  /// Cover photo placeholder label
  ///
  /// In es, this message translates to:
  /// **'Agregar foto de portada'**
  String get groupsAddCover;

  /// Group-name input label
  ///
  /// In es, this message translates to:
  /// **'Nombre del grupo'**
  String get groupsNameLabel;

  /// Optional group-description input label
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get groupsDescriptionOptional;

  /// Etiqueta de pestaña del detalle de grupo
  ///
  /// In es, this message translates to:
  /// **'Miembros'**
  String get groupsTabMembers;

  /// Insignia en la fila de un grupo cuya membresía es una invitación sin aceptar
  ///
  /// In es, this message translates to:
  /// **'Invitación pendiente'**
  String get groupsInvitePending;

  /// Cuerpo del estado de usuario invitado en el detalle de grupo
  ///
  /// In es, this message translates to:
  /// **'Has sido invitado a este grupo. Acepta para unirte.'**
  String get groupsInvitePendingBody;

  /// Leave-group menu item and dialog title
  ///
  /// In es, this message translates to:
  /// **'Abandonar grupo'**
  String get groupsLeave;

  /// Banner shown on a frozen group
  ///
  /// In es, this message translates to:
  /// **'Grupo congelado — actualiza tu suscripción o transfiere el rol de host'**
  String get groupsFrozenBanner;

  /// Group detail: member count without the cap
  ///
  /// In es, this message translates to:
  /// **'{count} miembros'**
  String groupsMembersCountShort(int count);

  /// Empty state when a group has no members
  ///
  /// In es, this message translates to:
  /// **'No hay miembros'**
  String get groupsNoMembers;

  /// Leave-group confirmation dialog body
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro?'**
  String get groupsConfirmLeave;

  /// Confirm button of the leave-group dialog
  ///
  /// In es, this message translates to:
  /// **'Abandonar'**
  String get groupsAbandon;

  /// Member-actions sheet option that promotes a member to staff (R17)
  ///
  /// In es, this message translates to:
  /// **'Hacer staff'**
  String get groupsPromoteStaff;

  /// No description provided for @groupsRoleHost.
  ///
  /// In es, this message translates to:
  /// **'Anfitrión'**
  String get groupsRoleHost;

  /// No description provided for @groupsRoleStaff.
  ///
  /// In es, this message translates to:
  /// **'Staff'**
  String get groupsRoleStaff;

  /// No description provided for @groupsRoleMember.
  ///
  /// In es, this message translates to:
  /// **'Miembro'**
  String get groupsRoleMember;

  /// Member-actions sheet option that demotes a staff to member (R17)
  ///
  /// In es, this message translates to:
  /// **'Hacer miembro'**
  String get groupsDemoteMember;

  /// Member-actions sheet option that kicks a member (R17)
  ///
  /// In es, this message translates to:
  /// **'Expulsar del grupo'**
  String get groupsKickMember;

  /// Kick-confirmation dialog title (R17)
  ///
  /// In es, this message translates to:
  /// **'¿Expulsar a {name}?'**
  String groupsKickConfirmTitle(String name);

  /// Kick-confirmation dialog body (R17)
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer.'**
  String get groupsKickConfirmBody;

  /// Confirm button of the kick-confirmation dialog (R17)
  ///
  /// In es, this message translates to:
  /// **'Expulsar'**
  String get groupsKick;

  /// Error view message when the group detail fails to load
  ///
  /// In es, this message translates to:
  /// **'No se encontró el grupo'**
  String get groupsNotFound;

  /// Group members screen app bar title
  ///
  /// In es, this message translates to:
  /// **'miembros'**
  String get groupsMembersTitle;

  /// Invite screen app bar title
  ///
  /// In es, this message translates to:
  /// **'invitar'**
  String get groupsInviteTitle;

  /// Invite action button label with the number of selected users
  ///
  /// In es, this message translates to:
  /// **'Invitar ({count})'**
  String groupsInviteCount(int count);

  /// Snackbar confirming how many users were invited
  ///
  /// In es, this message translates to:
  /// **'{count} invitado(s)'**
  String groupsInvitedCount(int count);

  /// Search field hint on the invite screen
  ///
  /// In es, this message translates to:
  /// **'Busca aquí...'**
  String get groupsSearchUsersHint;

  /// Empty state when the invite search matches nothing
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get groupsNoResults;

  /// Profile screen app bar title
  ///
  /// In es, this message translates to:
  /// **'perfil'**
  String get profileTitle;

  /// Edit-profile screen app bar title
  ///
  /// In es, this message translates to:
  /// **'editar'**
  String get profileEditTitle;

  /// Settings screen app bar title
  ///
  /// In es, this message translates to:
  /// **'ajustes'**
  String get profileSettingsTitle;

  /// Settings list item
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get profileNotifications;

  /// Settings list item
  ///
  /// In es, this message translates to:
  /// **'privacidad'**
  String get profilePrivacy;

  /// Settings list item
  ///
  /// In es, this message translates to:
  /// **'Usuarios bloqueados'**
  String get profileBlockedUsers;

  /// Settings list item
  ///
  /// In es, this message translates to:
  /// **'Eliminar mi cuenta'**
  String get profileDeleteMyAccount;

  /// Settings list item
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get profileSignOut;

  /// Sign-out confirmation dialog title (R7)
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar sesión?'**
  String get profileSignOutQuestion;

  /// Sign-out confirmation dialog body (R7)
  ///
  /// In es, this message translates to:
  /// **'Tu sesión se cerrará en este dispositivo.'**
  String get profileSignOutBody;

  /// Version footer on the settings screen
  ///
  /// In es, this message translates to:
  /// **'Samay v1.0.0'**
  String get profileVersion;

  /// Settings section label for the theme-mode picker
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get settingsTheme;

  /// Theme picker option: always dark (the brand default)
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get settingsThemeDark;

  /// Theme picker option: follow the system appearance
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get settingsThemeSystem;

  /// Settings row: the app-wide theme preset picker
  ///
  /// In es, this message translates to:
  /// **'Color de la app'**
  String get appThemeTitle;

  /// Settings row subtitle for the app theme picker
  ///
  /// In es, this message translates to:
  /// **'Elige el color de toda la app'**
  String get appThemeSubtitle;

  /// App theme preset: the default black palette
  ///
  /// In es, this message translates to:
  /// **'Clásico'**
  String get appThemeClassic;

  /// App theme preset name
  ///
  /// In es, this message translates to:
  /// **'Medianoche'**
  String get appThemeMidnight;

  /// App theme preset name
  ///
  /// In es, this message translates to:
  /// **'Bosque'**
  String get appThemeForest;

  /// App theme preset name (paid tier)
  ///
  /// In es, this message translates to:
  /// **'Violeta'**
  String get appThemeViolet;

  /// App theme preset name (paid tier)
  ///
  /// In es, this message translates to:
  /// **'Brasa'**
  String get appThemeEmber;

  /// App theme preset name (premium tier)
  ///
  /// In es, this message translates to:
  /// **'Turquesa'**
  String get appThemeTeal;

  /// App theme preset name (premium tier)
  ///
  /// In es, this message translates to:
  /// **'Rosa'**
  String get appThemeRose;

  /// Lock label on an app theme preset that needs Pro
  ///
  /// In es, this message translates to:
  /// **'Requiere Pro'**
  String get appThemeLockedPro;

  /// Lock label on an app theme preset that needs VIP
  ///
  /// In es, this message translates to:
  /// **'Requiere VIP'**
  String get appThemeLockedVip;

  /// Explainer under the app theme picker
  ///
  /// In es, this message translates to:
  /// **'Los grupos sin tema propio usan el color de la app.'**
  String get appThemeGroupFollowsApp;

  /// Settings section header for the visual preferences group (R6)
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get settingsSectionAppearance;

  /// Settings section header for the account rows group (R6)
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get settingsSectionAccount;

  /// Settings row that wipes all local caches and signs out
  ///
  /// In es, this message translates to:
  /// **'Borrar datos locales'**
  String get settingsClearLocalData;

  /// Confirmation dialog title for clearing local data
  ///
  /// In es, this message translates to:
  /// **'¿Borrar datos locales?'**
  String get settingsClearLocalDataQuestion;

  /// Confirmation dialog body for clearing local data
  ///
  /// In es, this message translates to:
  /// **'Se cerrará tu sesión en este dispositivo y se borrarán los mensajes, notificaciones, fotos y preferencias guardados localmente. Tu cuenta no se elimina.'**
  String get settingsClearLocalDataBody;

  /// Snackbar after local data has been cleared
  ///
  /// In es, this message translates to:
  /// **'Datos locales borrados'**
  String get settingsClearLocalDataDone;

  /// Generic local-notification title (no server content)
  ///
  /// In es, this message translates to:
  /// **'Samay'**
  String get pushGenericTitle;

  /// Generic local-notification body (no server content)
  ///
  /// In es, this message translates to:
  /// **'Nueva actividad en Samay'**
  String get pushGenericBody;

  /// Static privacy-policy body on the privacy info screen
  ///
  /// In es, this message translates to:
  /// **'Tus datos personales se usan solo para operar Samay: autenticarte, mantener tus grupos y eventos y proteger a la comunidad. Nunca se venden ni se comparten con terceros con fines publicitarios.'**
  String get settingsPrivacyPolicyBody;

  /// Static service-terms body on the privacy info screen
  ///
  /// In es, this message translates to:
  /// **'Al usar Samay aceptas comportarte con respeto: nada de acoso, spam ni contenido inapropiado. El mal uso puede llevar a la suspensión de tu cuenta.'**
  String get settingsServiceTermsBody;

  /// Notification-settings screen app bar title
  ///
  /// In es, this message translates to:
  /// **'preferencias de notis'**
  String get notificationSettingsTitle;

  /// Bio input label
  ///
  /// In es, this message translates to:
  /// **'Biografía'**
  String get profileBio;

  /// Save-changes button label
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get profileSaveChanges;

  /// Change-password button label
  ///
  /// In es, this message translates to:
  /// **'Cambiar contraseña'**
  String get profileChangePassword;

  /// Snackbar after saving the profile
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado'**
  String get profileUpdatedSnack;

  /// Profile section heading
  ///
  /// In es, this message translates to:
  /// **'Grupos'**
  String get profileMyGroups;

  /// Empty state on the profile screen groups section
  ///
  /// In es, this message translates to:
  /// **'No perteneces a ningún grupo aún'**
  String get profileNoGroupsYet;

  /// Empty-state hint on the profile screen groups section (R9)
  ///
  /// In es, this message translates to:
  /// **'Crea o únete a un grupo para verlo aquí.'**
  String get profileNoGroupsHint;

  /// Placeholder when a public profile has no bio
  ///
  /// In es, this message translates to:
  /// **'Sin biografía'**
  String get profileNoBio;

  /// Public profile section heading
  ///
  /// In es, this message translates to:
  /// **'Grupos compartidos'**
  String get profileSharedGroups;

  /// Empty state when there are no shared groups
  ///
  /// In es, this message translates to:
  /// **'Sin grupos en común'**
  String get profileNoSharedGroups;

  /// Snackbar after sending a friend request
  ///
  /// In es, this message translates to:
  /// **'Solicitud de amistad enviada'**
  String get profileFriendRequestSent;

  /// Snackbar after accepting a friend request
  ///
  /// In es, this message translates to:
  /// **'Solicitud aceptada'**
  String get profileRequestAccepted;

  /// Snackbar when accepting a friend request fails
  ///
  /// In es, this message translates to:
  /// **'Error al aceptar solicitud'**
  String get profileAcceptError;

  /// Report menu item
  ///
  /// In es, this message translates to:
  /// **'Reportar'**
  String get profileReport;

  /// Block menu item on the public profile screen
  ///
  /// In es, this message translates to:
  /// **'Bloquear'**
  String get profileBlock;

  /// Button to cancel an outgoing friend request
  ///
  /// In es, this message translates to:
  /// **'Cancelar solicitud'**
  String get profileCancelRequest;

  /// Accept button label while the request is being accepted
  ///
  /// In es, this message translates to:
  /// **'Aceptando...'**
  String get profileAccepting;

  /// Button to accept an incoming friend request
  ///
  /// In es, this message translates to:
  /// **'Aceptar solicitud'**
  String get profileAcceptRequest;

  /// Send button label while the request is being sent
  ///
  /// In es, this message translates to:
  /// **'Enviando...'**
  String get profileSending;

  /// Button to send a friend request
  ///
  /// In es, this message translates to:
  /// **'Agregar amigo'**
  String get profileAddFriend;

  /// Title of the report-user dialog
  ///
  /// In es, this message translates to:
  /// **'Reportar usuario'**
  String get profileReportTitle;

  /// Snackbar after blocking a user
  ///
  /// In es, this message translates to:
  /// **'Usuario bloqueado'**
  String get profileUserBlocked;

  /// Snackbar when blocking a user fails
  ///
  /// In es, this message translates to:
  /// **'Error al bloquear'**
  String get profileBlockError;

  /// Snackbar after unblocking a user
  ///
  /// In es, this message translates to:
  /// **'Usuario desbloqueado'**
  String get profileUserUnblocked;

  /// Snackbar when unblocking a user fails
  ///
  /// In es, this message translates to:
  /// **'Error al desbloquear'**
  String get profileUnblockError;

  /// Delete-account screen app bar title
  ///
  /// In es, this message translates to:
  /// **'eliminar'**
  String get profileDeleteTitle;

  /// Delete-account confirmation dialog body
  ///
  /// In es, this message translates to:
  /// **'Esta acción es inmediata e irreversible. Se eliminan tu cuenta, perfil, credenciales, contenido y tokens. Solo se conservan los registros pseudonimizados de shards y asistencia (5 años) y la evidencia restringida de reportes (2 años; contenido ilegal según ley). No hay periodo de recuperación.'**
  String get profileDeleteBody;

  /// Explanation of what happens when the account is deleted
  ///
  /// In es, this message translates to:
  /// **'Al eliminar tu cuenta se borran de inmediato tu perfil, credenciales, contenido, amistades, membresías y tokens. Se conservan únicamente los registros pseudonimizados de shards/asistencia (5 años) y la evidencia restringida de reportes (2 años; contenido ilegal según ley). No existe una ventana de recuperación.'**
  String get profileDeleteExplanation;

  /// Immediate erasure button label
  ///
  /// In es, this message translates to:
  /// **'Eliminar mi cuenta definitivamente'**
  String get profileDeleteNowLabel;

  /// Immediate erasure explanation
  ///
  /// In es, this message translates to:
  /// **'Se borran tu perfil, credenciales, contenido y tokens. Solo quedan registros pseudonimizados de shards/asistencia (5 años) y evidencia restringida de reportes (2 años; contenido ilegal según ley). No se puede deshacer.'**
  String get profileDeleteNowBody;

  /// Immediate erasure confirmation dialog title
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar tu cuenta definitivamente?'**
  String get profileDeleteNowQuestion;

  /// Settings row to export the user's data
  ///
  /// In es, this message translates to:
  /// **'Exportar mis datos'**
  String get profileExportData;

  /// Export screen app bar title
  ///
  /// In es, this message translates to:
  /// **'exportar'**
  String get profileExportTitle;

  /// Export screen explanation
  ///
  /// In es, this message translates to:
  /// **'Guarda una copia de tu perfil, amistades, grupos, eventos, shards, mensajes recibidos (texto cifrado), respuestas de minijuegos, tokens de dispositivo y reportes.'**
  String get profileExportBody;

  /// Export action button
  ///
  /// In es, this message translates to:
  /// **'Generar archivo'**
  String get profileExportCta;

  /// Export success message
  ///
  /// In es, this message translates to:
  /// **'Exportación guardada en el dispositivo y copiada al portapapeles.'**
  String get profileExportSuccess;

  /// Export failure message
  ///
  /// In es, this message translates to:
  /// **'No se pudo exportar. Inténtalo de nuevo.'**
  String get profileExportError;

  /// Prompt asking the user to confirm their email
  ///
  /// In es, this message translates to:
  /// **'Confirma tu correo electrónico para continuar:'**
  String get profileConfirmEmail;

  /// Snackbar when the confirmed email does not match
  ///
  /// In es, this message translates to:
  /// **'El correo no coincide con tu cuenta'**
  String get profileEmailMismatch;

  /// Snackbar after updating the profile photo
  ///
  /// In es, this message translates to:
  /// **'Foto de perfil actualizada'**
  String get profileAvatarUpdatedSnack;

  /// Tooltip for the change-profile-photo button
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto de perfil'**
  String get profileAvatarChange;

  /// Paywall screen heading
  ///
  /// In es, this message translates to:
  /// **'Suscripción'**
  String get paywallHeader;

  /// Paywall compliance note: all tiers visible (App Store)
  ///
  /// In es, this message translates to:
  /// **'Todos los planes son visibles sin precios ocultos. Elige el que mejor se adapte a ti.'**
  String get paywallAllTiersVisible;

  /// Free tier name
  ///
  /// In es, this message translates to:
  /// **'Free'**
  String get paywallTierFree;

  /// PRO tier name
  ///
  /// In es, this message translates to:
  /// **'PRO'**
  String get paywallTierPro;

  /// VIP tier name
  ///
  /// In es, this message translates to:
  /// **'VIP'**
  String get paywallTierVip;

  /// Monthly price suffix
  ///
  /// In es, this message translates to:
  /// **'/mes'**
  String get paywallPerMonth;

  /// Billing-period toggle: monthly option
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get paywallBillingMonthly;

  /// Billing-period toggle: annual option
  ///
  /// In es, this message translates to:
  /// **'Anual'**
  String get paywallBillingAnnual;

  /// Annual option shown as the monthly equivalent with the computed savings percent
  ///
  /// In es, this message translates to:
  /// **'{monthly} ahorrando {percent}%'**
  String paywallAnnualEquivalent(String monthly, String percent);

  /// Badge marking the user's current tier
  ///
  /// In es, this message translates to:
  /// **'Actual'**
  String get paywallCurrentBadge;

  /// Restore-purchases button label
  ///
  /// In es, this message translates to:
  /// **'Restaurar compras'**
  String get paywallRestore;

  /// Upgrade-to-PRO button label
  ///
  /// In es, this message translates to:
  /// **'Actualizar a PRO'**
  String get paywallUpgradePro;

  /// Upgrade-to-VIP button label
  ///
  /// In es, this message translates to:
  /// **'Actualizar a VIP'**
  String get paywallUpgradeVip;

  /// Tier comparison feature row: events per day
  ///
  /// In es, this message translates to:
  /// **'Eventos por día'**
  String get paywallRowEvents;

  /// Tier comparison feature row: maximum groups
  ///
  /// In es, this message translates to:
  /// **'Grupos máximos'**
  String get paywallRowGroups;

  /// Tier comparison feature row: members per group
  ///
  /// In es, this message translates to:
  /// **'Miembros por grupo'**
  String get paywallRowMembers;

  /// Tier comparison feature row: monthly preshards
  ///
  /// In es, this message translates to:
  /// **'Preshards mensuales'**
  String get paywallRowPreshards;

  /// Tier comparison feature row: group cosmetics
  ///
  /// In es, this message translates to:
  /// **'Cosméticos de grupo'**
  String get paywallRowCosmetics;

  /// Tier comparison feature row: group rank
  ///
  /// In es, this message translates to:
  /// **'Rango de grupo'**
  String get paywallRowRank;

  /// Tier comparison cell value: unlimited
  ///
  /// In es, this message translates to:
  /// **'Ilimitado'**
  String get paywallUnlimited;

  /// Tier comparison cell value: limited
  ///
  /// In es, this message translates to:
  /// **'Limitado'**
  String get paywallLimited;

  /// Tier comparison cell value: full cosmetics
  ///
  /// In es, this message translates to:
  /// **'Completo'**
  String get paywallCosmeticsFull;

  /// Tier comparison cell value: full + exclusive cosmetics
  ///
  /// In es, this message translates to:
  /// **'Completo + exclusivos'**
  String get paywallCosmeticsFullExclusive;

  /// Tier comparison cell value: micro rank bracket
  ///
  /// In es, this message translates to:
  /// **'micro'**
  String get paywallRankMicro;

  /// Tier comparison cell value: up to the medium rank bracket
  ///
  /// In es, this message translates to:
  /// **'hasta medium'**
  String get paywallRankUpToMedium;

  /// Tier comparison cell value: all rank brackets
  ///
  /// In es, this message translates to:
  /// **'todos'**
  String get paywallRankAll;

  /// Router error screen title for unknown routes
  ///
  /// In es, this message translates to:
  /// **'Ruta no encontrada'**
  String get routerRouteNotFound;

  /// Router error screen body for unknown routes
  ///
  /// In es, this message translates to:
  /// **'La ruta solicitada no existe o no está disponible. Vuelve e intenta de nuevo.'**
  String get routerRouteNotFoundBody;

  /// Router error when the requested group does not exist
  ///
  /// In es, this message translates to:
  /// **'No se encontró el grupo solicitado.'**
  String get routerGroupNotFound;

  /// Router error when the requested user does not exist
  ///
  /// In es, this message translates to:
  /// **'No se encontró el usuario solicitado.'**
  String get routerUserNotFound;

  /// Generic route error screen title
  ///
  /// In es, this message translates to:
  /// **'ups'**
  String get routerErrorTitle;

  /// Generic route error screen body
  ///
  /// In es, this message translates to:
  /// **'No se pudo mostrar esta pantalla. Vuelve e intenta de nuevo.'**
  String get routerErrorBody;

  /// User-facing network error message
  ///
  /// In es, this message translates to:
  /// **'Error de conexión. Verifica tu internet.'**
  String get errorsNetwork;

  /// User-facing session-expired error message
  ///
  /// In es, this message translates to:
  /// **'Sesión expirada. Inicia sesión de nuevo.'**
  String get errorsUnauthorized;

  /// User-facing generic server error message
  ///
  /// In es, this message translates to:
  /// **'Error del servidor. Intenta de nuevo.'**
  String get errorsServer;

  /// User-facing invalid-data error message
  ///
  /// In es, this message translates to:
  /// **'Datos inválidos. Verifica los campos.'**
  String get errorsInvalidData;

  /// User-facing permission error message
  ///
  /// In es, this message translates to:
  /// **'No tienes permiso para realizar esta acción.'**
  String get errorsPermission;

  /// User-facing rate-limit error message
  ///
  /// In es, this message translates to:
  /// **'Demasiadas solicitudes. Espera un momento.'**
  String get errorsRateLimit;

  /// User-facing not-found message naming the missing resource
  ///
  /// In es, this message translates to:
  /// **'{resource} no encontrado.'**
  String errorsNotFound(String resource);

  /// User-facing generic not-found message
  ///
  /// In es, this message translates to:
  /// **'No encontrado.'**
  String get errorsNotFoundGeneric;

  /// User-facing unconfirmed-email message
  ///
  /// In es, this message translates to:
  /// **'Correo no confirmado. Revisa tu bandeja de entrada.'**
  String get errorsEmailNotConfirmed;

  /// User-facing invalid-email message
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico inválido.'**
  String get errorsInvalidEmail;

  /// User-facing same-password message
  ///
  /// In es, this message translates to:
  /// **'Debes elegir una contraseña diferente.'**
  String get errorsSamePassword;

  /// User-facing disabled-OTP message
  ///
  /// In es, this message translates to:
  /// **'El inicio de sesión con código está deshabilitado.'**
  String get errorsOtpDisabled;

  /// User-facing banned-account message
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta está suspendida.'**
  String get errorsUserBanned;

  /// User-facing reauthentication-required message
  ///
  /// In es, this message translates to:
  /// **'Vuelve a autenticarte para continuar.'**
  String get errorsReauthenticationNeeded;

  /// User-facing invalid-credentials message
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña inválidos'**
  String get errorsInvalidCredentials;

  /// User-facing expired-OTP message
  ///
  /// In es, this message translates to:
  /// **'El código ha expirado. Solicita uno nuevo.'**
  String get errorsOtpExpired;

  /// User-facing invalid-reference message
  ///
  /// In es, this message translates to:
  /// **'Referencia inválida'**
  String get errorsInvalidReference;

  /// User-facing duplicate-record message
  ///
  /// In es, this message translates to:
  /// **'Ya existe'**
  String get errorsAlreadyExists;

  /// User-facing invalid-format message
  ///
  /// In es, this message translates to:
  /// **'Formato inválido'**
  String get errorsInvalidFormat;

  /// Generic error-presentation fallback message
  ///
  /// In es, this message translates to:
  /// **'Ha ocurrido un error'**
  String get errorsGeneric;

  /// Notification center app bar title
  ///
  /// In es, this message translates to:
  /// **'notis'**
  String get notificationsTitle;

  /// Notification preference toggle: friend requests
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de amistad'**
  String get notificationSettingsFriendRequests;

  /// Empty state when the user has no notifications
  ///
  /// In es, this message translates to:
  /// **'Sin notificaciones'**
  String get notificationsEmpty;

  /// Empty-state body explaining where new notifications appear
  ///
  /// In es, this message translates to:
  /// **'Cuando recibas novedades, aparecerán aquí.'**
  String get notificationsEmptyBody;

  /// App-bar action that marks every notification as read
  ///
  /// In es, this message translates to:
  /// **'Marcar todo como leído'**
  String get notificationsMarkAllRead;

  /// Error state when the notification history fails to load
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar las notificaciones'**
  String get notificationsLoadError;

  /// Relative timestamp for a notification created under a minute ago
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get notificationsTimeNow;

  /// Relative timestamp in minutes
  ///
  /// In es, this message translates to:
  /// **'hace {minutes} min'**
  String notificationsTimeMinutes(int minutes);

  /// Relative timestamp in hours
  ///
  /// In es, this message translates to:
  /// **'hace {hours} h'**
  String notificationsTimeHours(int hours);

  /// Relative timestamp in days
  ///
  /// In es, this message translates to:
  /// **'hace {days} d'**
  String notificationsTimeDays(int days);

  /// Date separator chip label for messages sent today
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get commonToday;

  /// Date separator chip label for messages sent yesterday
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get commonYesterday;

  /// Tier-locked cosmetic card hint
  ///
  /// In es, this message translates to:
  /// **'Requiere {tier}'**
  String cosmeticsRequiresTier(String tier);

  /// App bar title of the group minigames hub
  ///
  /// In es, this message translates to:
  /// **'juegos'**
  String get minigamesTitle;

  /// Game #3 name (Truth or Dare)
  ///
  /// In es, this message translates to:
  /// **'Verdad o Reto'**
  String get minigamesGameTruthDare;

  /// Small muted lead-in before the current subject's name in the play header (Spanish word order: 'turno de {name}'). Trailing space included.
  ///
  /// In es, this message translates to:
  /// **'turno de '**
  String get minigamesTurnBarPrefix;

  /// Small muted trailing words after the current subject's name in the play header (empty for Spanish word order)
  ///
  /// In es, this message translates to:
  /// **''**
  String get minigamesTurnBarSuffix;

  /// Button label for the truth (verdad) prompt kind
  ///
  /// In es, this message translates to:
  /// **'Verdad'**
  String get minigamesTruth;

  /// Button label for the dare (reto) prompt kind
  ///
  /// In es, this message translates to:
  /// **'Reto'**
  String get minigamesDare;

  /// Hint under the answer card that Pasar is available
  ///
  /// In es, this message translates to:
  /// **'puedes pasar si no quieres responder'**
  String get minigamesAnswerPasarLine;

  /// Finished state header on the play screen
  ///
  /// In es, this message translates to:
  /// **'¡Juego terminado!'**
  String get minigamesFinished;

  /// Leaderboard score label per ranked player
  ///
  /// In es, this message translates to:
  /// **'{count} puntos'**
  String minigamesPointsAmount(int count);

  /// Validation message for a too-short search query (SR002)
  ///
  /// In es, this message translates to:
  /// **'Escribe al menos 2 caracteres para buscar'**
  String get searchTooShort;

  /// Neutral flag-gate fallback heading (no coming-soon copy)
  ///
  /// In es, this message translates to:
  /// **'No disponible'**
  String get featureUnavailableTitle;

  /// Neutral flag-gate fallback body
  ///
  /// In es, this message translates to:
  /// **'Esta función aún no está disponible.'**
  String get featureUnavailableBody;

  /// Global banner shown while the device has no network connection (I-67)
  ///
  /// In es, this message translates to:
  /// **'Sin conexión — los datos podrían no estar actualizados'**
  String get connectivityOfflineBanner;

  /// Dismissible banner shown after the app recovered from a previous crash (LOG-03)
  ///
  /// In es, this message translates to:
  /// **'La app se recuperó de un cierre inesperado'**
  String get crashRecoveryBannerTitle;

  /// Local leaderboard heading
  ///
  /// In es, this message translates to:
  /// **'clasificación'**
  String get minigamesLeaderboardTitle;

  /// Legal screen action: open the policy in the browser
  ///
  /// In es, this message translates to:
  /// **'Ver en el navegador'**
  String get legalOpenOnline;

  /// SEC-050: export file path shown to the user
  ///
  /// In es, this message translates to:
  /// **'Copia guardada en el almacenamiento de la app:'**
  String get profileExportSaved;

  /// No description provided for @notificationCategoryMarketing.
  ///
  /// In es, this message translates to:
  /// **'Promociones'**
  String get notificationCategoryMarketing;

  /// No description provided for @notificationCategorySecurity.
  ///
  /// In es, this message translates to:
  /// **'Seguridad'**
  String get notificationCategorySecurity;

  /// No description provided for @notificationCategoryModeration.
  ///
  /// In es, this message translates to:
  /// **'Moderación'**
  String get notificationCategoryModeration;

  /// No description provided for @notificationCategoryLegal.
  ///
  /// In es, this message translates to:
  /// **'Legal'**
  String get notificationCategoryLegal;

  /// No description provided for @notificationCategoryAlwaysOnTitle.
  ///
  /// In es, this message translates to:
  /// **'Siempre se entregan'**
  String get notificationCategoryAlwaysOnTitle;

  /// No description provided for @notificationCategoryAlwaysOn.
  ///
  /// In es, this message translates to:
  /// **'Siempre activo'**
  String get notificationCategoryAlwaysOn;

  /// No description provided for @notificationSettingsServerNote.
  ///
  /// In es, this message translates to:
  /// **'Estas preferencias se guardan en tu cuenta.'**
  String get notificationSettingsServerNote;

  /// No description provided for @notificationSettingsSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la preferencia.'**
  String get notificationSettingsSaveError;

  /// No description provided for @profileMutedUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios silenciados'**
  String get profileMutedUsers;

  /// No description provided for @friendsNoneMuted.
  ///
  /// In es, this message translates to:
  /// **'No hay usuarios silenciados'**
  String get friendsNoneMuted;

  /// No description provided for @friendsUnmute.
  ///
  /// In es, this message translates to:
  /// **'Reactivar'**
  String get friendsUnmute;

  /// No description provided for @profileMute.
  ///
  /// In es, this message translates to:
  /// **'Silenciar'**
  String get profileMute;

  /// No description provided for @profileUnmute.
  ///
  /// In es, this message translates to:
  /// **'Reactivar'**
  String get profileUnmute;

  /// No description provided for @profileUserMuted.
  ///
  /// In es, this message translates to:
  /// **'Usuario silenciado'**
  String get profileUserMuted;

  /// No description provided for @profileMuteError.
  ///
  /// In es, this message translates to:
  /// **'Error al silenciar'**
  String get profileMuteError;

  /// No description provided for @reportTitle.
  ///
  /// In es, this message translates to:
  /// **'Reportar contenido'**
  String get reportTitle;

  /// No description provided for @reportSent.
  ///
  /// In es, this message translates to:
  /// **'Gracias por reportar. Lo revisaremos.'**
  String get reportSent;

  /// No description provided for @reportCategoryHarassment.
  ///
  /// In es, this message translates to:
  /// **'Acoso o abuso'**
  String get reportCategoryHarassment;

  /// No description provided for @reportCategoryHate.
  ///
  /// In es, this message translates to:
  /// **'Discurso de odio'**
  String get reportCategoryHate;

  /// No description provided for @reportCategorySpam.
  ///
  /// In es, this message translates to:
  /// **'Spam'**
  String get reportCategorySpam;

  /// No description provided for @reportCategoryImpersonation.
  ///
  /// In es, this message translates to:
  /// **'Suplantación de identidad'**
  String get reportCategoryImpersonation;

  /// No description provided for @reportCategoryNcii.
  ///
  /// In es, this message translates to:
  /// **'Imágenes íntimas sin consentimiento'**
  String get reportCategoryNcii;

  /// No description provided for @reportCategoryThreat.
  ///
  /// In es, this message translates to:
  /// **'Amenaza creíble'**
  String get reportCategoryThreat;

  /// No description provided for @reportCategoryCsam.
  ///
  /// In es, this message translates to:
  /// **'Contenido ilegal'**
  String get reportCategoryCsam;

  /// No description provided for @reportCategoryOther.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get reportCategoryOther;

  /// No description provided for @reportAvatar.
  ///
  /// In es, this message translates to:
  /// **'Reportar avatar'**
  String get reportAvatar;

  /// No description provided for @reportGroupCover.
  ///
  /// In es, this message translates to:
  /// **'Reportar portada del grupo'**
  String get reportGroupCover;

  /// No description provided for @appealsTitle.
  ///
  /// In es, this message translates to:
  /// **'Apelaciones'**
  String get appealsTitle;

  /// No description provided for @appealsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No tienes apelaciones'**
  String get appealsEmpty;

  /// No description provided for @appealsSubmit.
  ///
  /// In es, this message translates to:
  /// **'Enviar apelación'**
  String get appealsSubmit;

  /// No description provided for @appealsMessageHint.
  ///
  /// In es, this message translates to:
  /// **'Explica por qué esta decisión debe revisarse (mínimo 10 caracteres).'**
  String get appealsMessageHint;

  /// No description provided for @appealsSubmitted.
  ///
  /// In es, this message translates to:
  /// **'Apelación enviada. La revisaremos.'**
  String get appealsSubmitted;

  /// No description provided for @appealStatusOpen.
  ///
  /// In es, this message translates to:
  /// **'Abierta'**
  String get appealStatusOpen;

  /// No description provided for @appealStatusReviewing.
  ///
  /// In es, this message translates to:
  /// **'En revisión'**
  String get appealStatusReviewing;

  /// No description provided for @appealStatusUpheld.
  ///
  /// In es, this message translates to:
  /// **'Rechazada'**
  String get appealStatusUpheld;

  /// No description provided for @appealStatusOverturned.
  ///
  /// In es, this message translates to:
  /// **'Aceptada'**
  String get appealStatusOverturned;

  /// No description provided for @appealStatusClosed.
  ///
  /// In es, this message translates to:
  /// **'Cerrada'**
  String get appealStatusClosed;

  /// No description provided for @reportOutcomesTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus reportes'**
  String get reportOutcomesTitle;

  /// No description provided for @reportOutcomeEmpty.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay resultados de reportes'**
  String get reportOutcomeEmpty;

  /// No description provided for @bannedAppealCta.
  ///
  /// In es, this message translates to:
  /// **'Apelar esta decisión'**
  String get bannedAppealCta;

  /// No description provided for @bannedAppealTitle.
  ///
  /// In es, this message translates to:
  /// **'Enviar apelación de suspensión'**
  String get bannedAppealTitle;

  /// No description provided for @groupThemeTitle.
  ///
  /// In es, this message translates to:
  /// **'Tema del grupo'**
  String get groupThemeTitle;

  /// No description provided for @groupThemePreview.
  ///
  /// In es, this message translates to:
  /// **'Vista previa'**
  String get groupThemePreview;

  /// No description provided for @groupThemeControl.
  ///
  /// In es, this message translates to:
  /// **'Quién puede cambiarlo'**
  String get groupThemeControl;

  /// No description provided for @groupThemeControlEveryone.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get groupThemeControlEveryone;

  /// No description provided for @groupThemeControlHostOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo el host'**
  String get groupThemeControlHostOnly;

  /// No description provided for @groupThemeControlLocked.
  ///
  /// In es, this message translates to:
  /// **'Bloqueado'**
  String get groupThemeControlLocked;

  /// No description provided for @groupThemePalette.
  ///
  /// In es, this message translates to:
  /// **'Paleta'**
  String get groupThemePalette;

  /// No description provided for @groupThemePaletteFree.
  ///
  /// In es, this message translates to:
  /// **'El plan gratuito usa negro fijo. Hazte PRO o VIP para elegir colores.'**
  String get groupThemePaletteFree;

  /// No description provided for @groupThemeLockedHint.
  ///
  /// In es, this message translates to:
  /// **'El host bloqueó el tema.'**
  String get groupThemeLockedHint;

  /// No description provided for @groupThemeSaved.
  ///
  /// In es, this message translates to:
  /// **'Tema actualizado'**
  String get groupThemeSaved;

  /// Prompt-pack catalogue screen title
  ///
  /// In es, this message translates to:
  /// **'paquetes'**
  String get promptPacksTitle;

  /// Empty state when the pack catalogue has no rows
  ///
  /// In es, this message translates to:
  /// **'No hay paquetes disponibles aún'**
  String get promptPacksEmpty;

  /// Number of prompts in a pack
  ///
  /// In es, this message translates to:
  /// **'{count} cartas'**
  String promptPacksCount(int count);

  /// Onboarding: one-line value proposition under the wordmark
  ///
  /// In es, this message translates to:
  /// **'juegos para pasar el tiempo con amigos'**
  String get onboardingTagline;

  /// Onboarding: the single combined 18+ and terms/privacy checkbox
  ///
  /// In es, this message translates to:
  /// **'Confirmo que tengo 18 años o más y acepto los'**
  String get onboardingConsent;

  /// Onboarding: primary CTA that creates the guest session
  ///
  /// In es, this message translates to:
  /// **'aceptar'**
  String get onboardingStart;

  /// Onboarding: secondary action that declines consent (the X)
  ///
  /// In es, this message translates to:
  /// **'ahora no'**
  String get onboardingDecline;

  /// Declined screen: headline explaining play requires consent
  ///
  /// In es, this message translates to:
  /// **'no podemos dejarte pasar todavía'**
  String get onboardingDeclinedTitle;

  /// Declined screen: body explaining nothing was recorded and consent is required
  ///
  /// In es, this message translates to:
  /// **'Para usar Samay tienes que confirmar que eres mayor de 18 años y aceptar los términos y la política de privacidad. No guardamos nada hasta que lo hagas.'**
  String get onboardingDeclinedBody;

  /// Declined screen: button returning to the consent screen
  ///
  /// In es, this message translates to:
  /// **'volver a los términos'**
  String get onboardingDeclinedBack;

  /// Optional account upgrade screen title (also used as the menu row)
  ///
  /// In es, this message translates to:
  /// **'iniciar sesión'**
  String get authSignInTitle;

  /// Optional account upgrade: explains guest play and what signing in adds
  ///
  /// In es, this message translates to:
  /// **'Puedes jugar sin cuenta. Si inicias sesión con Apple o Google, tu progreso queda guardado y lo recuperas en otro dispositivo.'**
  String get authSignInBody;

  /// Single-device setup error: fewer than two valid players
  ///
  /// In es, this message translates to:
  /// **'Agrega al menos dos jugadores.'**
  String get minigamesLocalNeedPlayers;

  /// Single-device setup error: the prompt pack cache is empty
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay cartas descargadas. Conéctate una vez para cargarlas.'**
  String get minigamesLocalNoPack;

  /// Single-device setup: seat label; {number} is the 1-based seat index
  ///
  /// In es, this message translates to:
  /// **'Jugador {number}'**
  String minigamesLocalPlayerName(int number);

  /// Single-device setup: adds another seat
  ///
  /// In es, this message translates to:
  /// **'Agregar jugador'**
  String get minigamesLocalAddPlayer;

  /// Single-device scoreboard: no unique winner
  ///
  /// In es, this message translates to:
  /// **'empate'**
  String get minigamesLocalTie;

  /// Single-device scoreboard: returns to setup
  ///
  /// In es, this message translates to:
  /// **'jugar otra vez'**
  String get minigamesLocalPlayAgain;

  /// Single-device turn: pack has no prompt left
  ///
  /// In es, this message translates to:
  /// **'No hay carta para esta ronda.'**
  String get minigamesLocalNoPrompt;

  /// Single-device turn: the player completed the prompt
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get minigamesLocalDone;

  /// Single-device turn: the player passed
  ///
  /// In es, this message translates to:
  /// **'Pasar'**
  String get minigamesLocalSkip;

  /// No description provided for @onboardingAcceptTerms.
  ///
  /// In es, this message translates to:
  /// **'Términos'**
  String get onboardingAcceptTerms;

  /// No description provided for @onboardingAcceptAnd.
  ///
  /// In es, this message translates to:
  /// **'y la'**
  String get onboardingAcceptAnd;

  /// No description provided for @onboardingAcceptPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Política de Privacidad'**
  String get onboardingAcceptPrivacy;

  /// No description provided for @minigamesPlayNow.
  ///
  /// In es, this message translates to:
  /// **'Jugar ahora'**
  String get minigamesPlayNow;

  /// Games menu: opens friends and groups
  ///
  /// In es, this message translates to:
  /// **'social'**
  String get menuSocial;

  /// Games menu: opens the prompt-pack catalogue
  ///
  /// In es, this message translates to:
  /// **'paquetes'**
  String get menuPacks;

  /// Games menu: opens the notification center
  ///
  /// In es, this message translates to:
  /// **'notis'**
  String get menuNotifications;

  /// Games menu: opens the profile
  ///
  /// In es, this message translates to:
  /// **'perfil'**
  String get menuProfile;

  /// Games menu: opens settings
  ///
  /// In es, this message translates to:
  /// **'ajustes'**
  String get menuSettings;

  /// Games menu: optional Apple/Google sign-in (guests only)
  ///
  /// In es, this message translates to:
  /// **'iniciar sesión'**
  String get menuSignIn;

  /// Lobby: asks for the player count before play
  ///
  /// In es, this message translates to:
  /// **'¿Cuántos juegan?'**
  String get minigamesLobbyPlayersQuestion;

  /// Lobby: the prompt shown while collecting names
  ///
  /// In es, this message translates to:
  /// **'Escribe tu nombre o alias'**
  String get minigamesLobbyNamePrompt;

  /// Lobby: instruction between names
  ///
  /// In es, this message translates to:
  /// **'Pasa el teléfono a la persona de tu derecha'**
  String get minigamesLobbyPassRight;

  /// Lobby: how many names are already entered
  ///
  /// In es, this message translates to:
  /// **'{done} de {total}'**
  String minigamesLobbyNamesProgress(int done, int total);

  /// Lobby: offers to save the roster for reuse
  ///
  /// In es, this message translates to:
  /// **'¿Guardar este grupo?'**
  String get minigamesLobbySaveGroupQuestion;

  /// Lobby: why saving helps
  ///
  /// In es, this message translates to:
  /// **'Podrás volver a usarlo en la próxima partida.'**
  String get minigamesLobbySaveGroupHint;

  /// Lobby: saved-groups section heading
  ///
  /// In es, this message translates to:
  /// **'Grupos guardados'**
  String get minigamesLobbySavedGroups;

  /// Lobby: empty saved-groups state
  ///
  /// In es, this message translates to:
  /// **'Todavía no guardaste ningún grupo.'**
  String get minigamesLobbyNoSavedGroups;

  /// Lobby: apply a saved group
  ///
  /// In es, this message translates to:
  /// **'usar'**
  String get minigamesLobbyUseGroup;

  /// Lobby: roster heading
  ///
  /// In es, this message translates to:
  /// **'Jugadores'**
  String get minigamesLobbyPlayersTitle;

  /// Lobby: big play button
  ///
  /// In es, this message translates to:
  /// **'jugar'**
  String get minigamesLobbyPlay;

  /// Lobby: blank name rejected
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre.'**
  String get minigamesLobbyNameRequired;

  /// Lobby: delete a saved group
  ///
  /// In es, this message translates to:
  /// **'Eliminar grupo'**
  String get minigamesLobbyDeleteGroup;

  /// Skips an optional step
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get commonSkip;

  /// Local play: round counter
  ///
  /// In es, this message translates to:
  /// **'ronda {round} de {total}'**
  String minigamesLocalRoundOf(int round, int total);

  /// Local leaderboard empty state
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay partidas jugadas.'**
  String get minigamesLeaderboardEmpty;

  /// Local leaderboard: games played
  ///
  /// In es, this message translates to:
  /// **'{count} partidas'**
  String minigamesLeaderboardGames(int count);

  /// Lobby: cannot start with fewer than two players
  ///
  /// In es, this message translates to:
  /// **'Necesitas al menos dos jugadores.'**
  String get minigamesLobbyNeedPlayers;

  /// Dialog title when renaming a player
  ///
  /// In es, this message translates to:
  /// **'Cambiar nombre'**
  String get minigamesLobbyEditTitle;

  /// Dialog title when adding a player
  ///
  /// In es, this message translates to:
  /// **'Agregar jugador'**
  String get minigamesLobbyAddTitle;

  /// Roster: how many players are in the group
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 jugador} other{{count} jugadores}}'**
  String minigamesLobbyPlayerCount(int count);

  /// Dialog title: type a custom round count
  ///
  /// In es, this message translates to:
  /// **'Cantidad de rondas…'**
  String get minigamesLobbyCustomRounds;

  /// Local leaderboard: heading of the most recent matches
  ///
  /// In es, this message translates to:
  /// **'recientes'**
  String get minigamesLocalRecent;

  /// Local leaderboard: a player's wins and games played
  ///
  /// In es, this message translates to:
  /// **'{wins} victorias · {played} partidas'**
  String minigamesLocalRecord(int wins, int played);

  /// Local scoreboard: rounds played in the match
  ///
  /// In es, this message translates to:
  /// **'{count} rondas'**
  String minigamesLocalRoundsPlayed(int count);

  /// Lobby count step: heading of the known-player chips
  ///
  /// In es, this message translates to:
  /// **'Con quienes has jugado'**
  String get minigamesLobbyPlayedWith;

  /// Lobby knobs: rounds are per player so every seat plays the same
  ///
  /// In es, this message translates to:
  /// **'Rondas por jugador'**
  String get minigamesLobbyRoundsPerPlayerTitle;

  /// Lobby knobs: total rounds the table will play
  ///
  /// In es, this message translates to:
  /// **'{count} rondas en total'**
  String minigamesLobbyRoundsTotal(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
