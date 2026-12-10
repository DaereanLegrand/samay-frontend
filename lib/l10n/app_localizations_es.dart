// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonAccept => 'Aceptar';

  @override
  String get commonReject => 'Rechazar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonCreate => 'Crear';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonContinue => 'Continuar';

  @override
  String get commonBack => 'Volver';

  @override
  String get commonEmail => 'Correo electrónico';

  @override
  String get commonUser => 'Usuario';

  @override
  String get commonGroup => 'Grupo';

  @override
  String get commonError => 'Error';

  @override
  String get commonInvite => 'Invitar';

  @override
  String get commonMoreOptions => 'Más opciones';

  @override
  String get welcomeSamay => 'samay';

  @override
  String get authContinueWithApple => 'Continuar con Apple';

  @override
  String get authContinueWithGoogle => 'Continuar con Google';

  @override
  String get authEmailAlreadyRegistered => 'Correo ya registrado';

  @override
  String get authPrivacyPolicy => 'Acepto la Política de Privacidad';

  @override
  String get authPrivacyPolicySubtitle =>
      'Conoce cómo manejamos tus datos personales';

  @override
  String get authServiceTerms => 'Acepto los Términos de Servicio';

  @override
  String get authServiceTermsSubtitle => 'Condiciones de uso de la aplicación';

  @override
  String get authPasswordTooWeak =>
      'La contraseña debe tener al menos 8 caracteres y contener un número.';

  @override
  String get bannedTitle => 'Cuenta suspendida';

  @override
  String get bannedDefaultBody => 'Tu cuenta ha sido suspendida.';

  @override
  String bannedReasonLabel(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get friendsTitle => 'amigos';

  @override
  String get friendsBlockedTitle => 'bloqueados';

  @override
  String get friendsNoneBlocked => 'No has bloqueado a nadie';

  @override
  String get profileBlockedUnblockPrompt => 'Usuario bloqueado. ¿Desbloquear?';

  @override
  String get friendsUnblock => 'Desbloquear';

  @override
  String get friendsSearchHint => 'Buscar entre amigos';

  @override
  String get friendsNoneYet => 'Sin amigos aún';

  @override
  String get friendsSearchPrompt => 'Busca usuarios para agregar amigos';

  @override
  String get friendsNoResults => 'No hay resultados';

  @override
  String get friendsRequestsTitle => 'solicitudes';

  @override
  String get friendsTabReceived => 'Recibidas';

  @override
  String get friendsTabSent => 'Enviadas';

  @override
  String get friendsTabInvites => 'Invitaciones';

  @override
  String get friendsNoReceived => 'Sin solicitudes recibidas';

  @override
  String get friendsNoSent => 'Sin solicitudes enviadas';

  @override
  String get friendsSentYouRequest => 'Te envió una solicitud';

  @override
  String get friendsRequestSent => 'Solicitud enviada';

  @override
  String get friendsNoInvites => 'Sin invitaciones';

  @override
  String get friendsSearchUsers => 'buscar';

  @override
  String get friendsSearchPlaceholder => 'Buscar por nombre de usuario';

  @override
  String get friendsNoUsersFound => 'No se encontraron usuarios';

  @override
  String get friendsStatusAccepted => 'Amigos';

  @override
  String get friendsStatusPending => 'Solicitado';

  @override
  String get friendsStatusBlocked => 'Bloqueado';

  @override
  String get friendsAddFriendButton => 'Agregar';

  @override
  String get friendsMutualAcceptedTitle => '¡Solicitud aceptada!';

  @override
  String get friendsMutualAcceptedBody =>
      'Ambos se enviaron solicitud: ya son amigos.';

  @override
  String get groupsCreateGroup => 'crear';

  @override
  String get groupsCreateGroupAction => 'Crear grupo';

  @override
  String get groupsRequests => 'Solicitudes';

  @override
  String get socialTitle => 'social';

  @override
  String get socialTabGroups => 'Grupos';

  @override
  String get socialTabFriends => 'Amigos';

  @override
  String get socialSearchTooltip => 'Buscar usuarios';

  @override
  String get groupsNoneYet => 'No perteneces a ningún grupo';

  @override
  String get groupsNoneYetSubtitle => 'Crea un grupo o únete a uno existente';

  @override
  String get groupsLimitReached => 'Límite alcanzado';

  @override
  String get groupsLimitReachedBody =>
      'Has alcanzado el límite de 5 grupos como host. Actualiza tu suscripción para crear más.';

  @override
  String get groupsCreatedSnack => 'Grupo creado';

  @override
  String get groupsAddCover => 'Agregar foto de portada';

  @override
  String get groupsNameLabel => 'Nombre del grupo';

  @override
  String get groupsDescriptionOptional => 'Descripción (opcional)';

  @override
  String get groupsTabMembers => 'Miembros';

  @override
  String get groupsInvitePending => 'Invitación pendiente';

  @override
  String get groupsInvitePendingBody =>
      'Has sido invitado a este grupo. Acepta para unirte.';

  @override
  String get groupsLeave => 'Abandonar grupo';

  @override
  String get groupsFrozenBanner =>
      'Grupo congelado — actualiza tu suscripción o transfiere el rol de host';

  @override
  String groupsMembersCountShort(int count) {
    return '$count miembros';
  }

  @override
  String get groupsNoMembers => 'No hay miembros';

  @override
  String get groupsConfirmLeave => '¿Estás seguro?';

  @override
  String get groupsAbandon => 'Abandonar';

  @override
  String get groupsPromoteStaff => 'Hacer staff';

  @override
  String get groupsRoleHost => 'Anfitrión';

  @override
  String get groupsRoleStaff => 'Staff';

  @override
  String get groupsRoleMember => 'Miembro';

  @override
  String get groupsDemoteMember => 'Hacer miembro';

  @override
  String get groupsKickMember => 'Expulsar del grupo';

  @override
  String groupsKickConfirmTitle(String name) {
    return '¿Expulsar a $name?';
  }

  @override
  String get groupsKickConfirmBody => 'Esta acción no se puede deshacer.';

  @override
  String get groupsKick => 'Expulsar';

  @override
  String get groupsNotFound => 'No se encontró el grupo';

  @override
  String get groupsMembersTitle => 'miembros';

  @override
  String get groupsInviteTitle => 'invitar';

  @override
  String groupsInviteCount(int count) {
    return 'Invitar ($count)';
  }

  @override
  String groupsInvitedCount(int count) {
    return '$count invitado(s)';
  }

  @override
  String get groupsSearchUsersHint => 'Busca aquí...';

  @override
  String get groupsNoResults => 'Sin resultados';

  @override
  String get profileTitle => 'perfil';

  @override
  String get profileEditTitle => 'editar';

  @override
  String get profileSettingsTitle => 'ajustes';

  @override
  String get profileNotifications => 'Notificaciones';

  @override
  String get profilePrivacy => 'privacidad';

  @override
  String get profileBlockedUsers => 'Usuarios bloqueados';

  @override
  String get profileDeleteMyAccount => 'Eliminar mi cuenta';

  @override
  String get profileSignOut => 'Cerrar sesión';

  @override
  String get profileSignOutQuestion => '¿Cerrar sesión?';

  @override
  String get profileSignOutBody => 'Tu sesión se cerrará en este dispositivo.';

  @override
  String get profileVersion => 'Samay v1.0.0';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get appThemeTitle => 'Color de la app';

  @override
  String get appThemeSubtitle => 'Elige el color de toda la app';

  @override
  String get appThemeClassic => 'Clásico';

  @override
  String get appThemeMidnight => 'Medianoche';

  @override
  String get appThemeForest => 'Bosque';

  @override
  String get appThemeViolet => 'Violeta';

  @override
  String get appThemeEmber => 'Brasa';

  @override
  String get appThemeTeal => 'Turquesa';

  @override
  String get appThemeRose => 'Rosa';

  @override
  String get appThemeLockedPro => 'Requiere Pro';

  @override
  String get appThemeLockedVip => 'Requiere VIP';

  @override
  String get appThemeGroupFollowsApp =>
      'Los grupos sin tema propio usan el color de la app.';

  @override
  String get settingsSectionAppearance => 'Apariencia';

  @override
  String get settingsSectionAccount => 'Cuenta';

  @override
  String get settingsClearLocalData => 'Borrar datos locales';

  @override
  String get settingsClearLocalDataQuestion => '¿Borrar datos locales?';

  @override
  String get settingsClearLocalDataBody =>
      'Se cerrará tu sesión en este dispositivo y se borrarán los mensajes, notificaciones, fotos y preferencias guardados localmente. Tu cuenta no se elimina.';

  @override
  String get settingsClearLocalDataDone => 'Datos locales borrados';

  @override
  String get pushGenericTitle => 'Samay';

  @override
  String get pushGenericBody => 'Nueva actividad en Samay';

  @override
  String get settingsPrivacyPolicyBody =>
      'Tus datos personales se usan solo para operar Samay: autenticarte, mantener tus grupos y eventos y proteger a la comunidad. Nunca se venden ni se comparten con terceros con fines publicitarios.';

  @override
  String get settingsServiceTermsBody =>
      'Al usar Samay aceptas comportarte con respeto: nada de acoso, spam ni contenido inapropiado. El mal uso puede llevar a la suspensión de tu cuenta.';

  @override
  String get notificationSettingsTitle => 'preferencias de notis';

  @override
  String get profileBio => 'Biografía';

  @override
  String get profileSaveChanges => 'Guardar cambios';

  @override
  String get profileChangePassword => 'Cambiar contraseña';

  @override
  String get profileUpdatedSnack => 'Perfil actualizado';

  @override
  String get profileMyGroups => 'Grupos';

  @override
  String get profileNoGroupsYet => 'No perteneces a ningún grupo aún';

  @override
  String get profileNoGroupsHint => 'Crea o únete a un grupo para verlo aquí.';

  @override
  String get profileNoBio => 'Sin biografía';

  @override
  String get profileSharedGroups => 'Grupos compartidos';

  @override
  String get profileNoSharedGroups => 'Sin grupos en común';

  @override
  String get profileFriendRequestSent => 'Solicitud de amistad enviada';

  @override
  String get profileRequestAccepted => 'Solicitud aceptada';

  @override
  String get profileAcceptError => 'Error al aceptar solicitud';

  @override
  String get profileReport => 'Reportar';

  @override
  String get profileBlock => 'Bloquear';

  @override
  String get profileCancelRequest => 'Cancelar solicitud';

  @override
  String get profileAccepting => 'Aceptando...';

  @override
  String get profileAcceptRequest => 'Aceptar solicitud';

  @override
  String get profileSending => 'Enviando...';

  @override
  String get profileAddFriend => 'Agregar amigo';

  @override
  String get profileReportTitle => 'Reportar usuario';

  @override
  String get profileUserBlocked => 'Usuario bloqueado';

  @override
  String get profileBlockError => 'Error al bloquear';

  @override
  String get profileUserUnblocked => 'Usuario desbloqueado';

  @override
  String get profileUnblockError => 'Error al desbloquear';

  @override
  String get profileDeleteTitle => 'eliminar';

  @override
  String get profileDeleteBody =>
      'Esta acción es inmediata e irreversible. Se eliminan tu cuenta, perfil, credenciales, contenido y tokens. Solo se conservan los registros pseudonimizados de shards y asistencia (5 años) y la evidencia restringida de reportes (2 años; contenido ilegal según ley). No hay periodo de recuperación.';

  @override
  String get profileDeleteExplanation =>
      'Al eliminar tu cuenta se borran de inmediato tu perfil, credenciales, contenido, amistades, membresías y tokens. Se conservan únicamente los registros pseudonimizados de shards/asistencia (5 años) y la evidencia restringida de reportes (2 años; contenido ilegal según ley). No existe una ventana de recuperación.';

  @override
  String get profileDeleteNowLabel => 'Eliminar mi cuenta definitivamente';

  @override
  String get profileDeleteNowBody =>
      'Se borran tu perfil, credenciales, contenido y tokens. Solo quedan registros pseudonimizados de shards/asistencia (5 años) y evidencia restringida de reportes (2 años; contenido ilegal según ley). No se puede deshacer.';

  @override
  String get profileDeleteNowQuestion => '¿Eliminar tu cuenta definitivamente?';

  @override
  String get profileExportData => 'Exportar mis datos';

  @override
  String get profileExportTitle => 'exportar';

  @override
  String get profileExportBody =>
      'Guarda una copia de tu perfil, amistades, grupos, eventos, shards, mensajes recibidos (texto cifrado), respuestas de minijuegos, tokens de dispositivo y reportes.';

  @override
  String get profileExportCta => 'Generar archivo';

  @override
  String get profileExportSuccess =>
      'Exportación guardada en el dispositivo y copiada al portapapeles.';

  @override
  String get profileExportError => 'No se pudo exportar. Inténtalo de nuevo.';

  @override
  String get profileConfirmEmail =>
      'Confirma tu correo electrónico para continuar:';

  @override
  String get profileEmailMismatch => 'El correo no coincide con tu cuenta';

  @override
  String get profileAvatarUpdatedSnack => 'Foto de perfil actualizada';

  @override
  String get profileAvatarChange => 'Cambiar foto de perfil';

  @override
  String get paywallHeader => 'Suscripción';

  @override
  String get paywallAllTiersVisible =>
      'Todos los planes son visibles sin precios ocultos. Elige el que mejor se adapte a ti.';

  @override
  String get paywallTierFree => 'Free';

  @override
  String get paywallTierPro => 'PRO';

  @override
  String get paywallTierVip => 'VIP';

  @override
  String get paywallPerMonth => '/mes';

  @override
  String get paywallBillingMonthly => 'Mensual';

  @override
  String get paywallBillingAnnual => 'Anual';

  @override
  String paywallAnnualEquivalent(String monthly, String percent) {
    return '$monthly ahorrando $percent%';
  }

  @override
  String get paywallCurrentBadge => 'Actual';

  @override
  String get paywallRestore => 'Restaurar compras';

  @override
  String get paywallUpgradePro => 'Actualizar a PRO';

  @override
  String get paywallUpgradeVip => 'Actualizar a VIP';

  @override
  String get paywallRowEvents => 'Eventos por día';

  @override
  String get paywallRowGroups => 'Grupos máximos';

  @override
  String get paywallRowMembers => 'Miembros por grupo';

  @override
  String get paywallRowPreshards => 'Preshards mensuales';

  @override
  String get paywallRowCosmetics => 'Cosméticos de grupo';

  @override
  String get paywallRowRank => 'Rango de grupo';

  @override
  String get paywallUnlimited => 'Ilimitado';

  @override
  String get paywallLimited => 'Limitado';

  @override
  String get paywallCosmeticsFull => 'Completo';

  @override
  String get paywallCosmeticsFullExclusive => 'Completo + exclusivos';

  @override
  String get paywallRankMicro => 'micro';

  @override
  String get paywallRankUpToMedium => 'hasta medium';

  @override
  String get paywallRankAll => 'todos';

  @override
  String get routerRouteNotFound => 'Ruta no encontrada';

  @override
  String get routerRouteNotFoundBody =>
      'La ruta solicitada no existe o no está disponible. Vuelve e intenta de nuevo.';

  @override
  String get routerGroupNotFound => 'No se encontró el grupo solicitado.';

  @override
  String get routerUserNotFound => 'No se encontró el usuario solicitado.';

  @override
  String get routerErrorTitle => 'ups';

  @override
  String get routerErrorBody =>
      'No se pudo mostrar esta pantalla. Vuelve e intenta de nuevo.';

  @override
  String get errorsNetwork => 'Error de conexión. Verifica tu internet.';

  @override
  String get errorsUnauthorized => 'Sesión expirada. Inicia sesión de nuevo.';

  @override
  String get errorsServer => 'Error del servidor. Intenta de nuevo.';

  @override
  String get errorsInvalidData => 'Datos inválidos. Verifica los campos.';

  @override
  String get errorsPermission => 'No tienes permiso para realizar esta acción.';

  @override
  String get errorsRateLimit => 'Demasiadas solicitudes. Espera un momento.';

  @override
  String errorsNotFound(String resource) {
    return '$resource no encontrado.';
  }

  @override
  String get errorsNotFoundGeneric => 'No encontrado.';

  @override
  String get errorsEmailNotConfirmed =>
      'Correo no confirmado. Revisa tu bandeja de entrada.';

  @override
  String get errorsInvalidEmail => 'Correo electrónico inválido.';

  @override
  String get errorsSamePassword => 'Debes elegir una contraseña diferente.';

  @override
  String get errorsOtpDisabled =>
      'El inicio de sesión con código está deshabilitado.';

  @override
  String get errorsUserBanned => 'Tu cuenta está suspendida.';

  @override
  String get errorsReauthenticationNeeded =>
      'Vuelve a autenticarte para continuar.';

  @override
  String get errorsInvalidCredentials => 'Correo o contraseña inválidos';

  @override
  String get errorsOtpExpired => 'El código ha expirado. Solicita uno nuevo.';

  @override
  String get errorsInvalidReference => 'Referencia inválida';

  @override
  String get errorsAlreadyExists => 'Ya existe';

  @override
  String get errorsInvalidFormat => 'Formato inválido';

  @override
  String get errorsGeneric => 'Ha ocurrido un error';

  @override
  String get notificationsTitle => 'notis';

  @override
  String get notificationSettingsFriendRequests => 'Solicitudes de amistad';

  @override
  String get notificationsEmpty => 'Sin notificaciones';

  @override
  String get notificationsEmptyBody =>
      'Cuando recibas novedades, aparecerán aquí.';

  @override
  String get notificationsMarkAllRead => 'Marcar todo como leído';

  @override
  String get notificationsLoadError =>
      'No se pudieron cargar las notificaciones';

  @override
  String get notificationsTimeNow => 'Ahora';

  @override
  String notificationsTimeMinutes(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String notificationsTimeHours(int hours) {
    return 'hace $hours h';
  }

  @override
  String notificationsTimeDays(int days) {
    return 'hace $days d';
  }

  @override
  String get commonToday => 'Hoy';

  @override
  String get commonYesterday => 'Ayer';

  @override
  String cosmeticsRequiresTier(String tier) {
    return 'Requiere $tier';
  }

  @override
  String get minigamesTitle => 'juegos';

  @override
  String get minigamesGameTruthDare => 'Verdad o Reto';

  @override
  String get minigamesTurnBarPrefix => 'turno de ';

  @override
  String get minigamesTurnBarSuffix => '';

  @override
  String get minigamesTruth => 'Verdad';

  @override
  String get minigamesDare => 'Reto';

  @override
  String get minigamesAnswerPasarLine => 'puedes pasar si no quieres responder';

  @override
  String get minigamesFinished => '¡Juego terminado!';

  @override
  String minigamesPointsAmount(int count) {
    return '$count puntos';
  }

  @override
  String get searchTooShort => 'Escribe al menos 2 caracteres para buscar';

  @override
  String get featureUnavailableTitle => 'No disponible';

  @override
  String get featureUnavailableBody => 'Esta función aún no está disponible.';

  @override
  String get connectivityOfflineBanner =>
      'Sin conexión — los datos podrían no estar actualizados';

  @override
  String get crashRecoveryBannerTitle =>
      'La app se recuperó de un cierre inesperado';

  @override
  String get minigamesLeaderboardTitle => 'clasificación';

  @override
  String get legalOpenOnline => 'Ver en el navegador';

  @override
  String get profileExportSaved =>
      'Copia guardada en el almacenamiento de la app:';

  @override
  String get notificationCategoryMarketing => 'Promociones';

  @override
  String get notificationCategorySecurity => 'Seguridad';

  @override
  String get notificationCategoryModeration => 'Moderación';

  @override
  String get notificationCategoryLegal => 'Legal';

  @override
  String get notificationCategoryAlwaysOnTitle => 'Siempre se entregan';

  @override
  String get notificationCategoryAlwaysOn => 'Siempre activo';

  @override
  String get notificationSettingsServerNote =>
      'Estas preferencias se guardan en tu cuenta.';

  @override
  String get notificationSettingsSaveError =>
      'No se pudo guardar la preferencia.';

  @override
  String get profileMutedUsers => 'Usuarios silenciados';

  @override
  String get friendsNoneMuted => 'No hay usuarios silenciados';

  @override
  String get friendsUnmute => 'Reactivar';

  @override
  String get profileMute => 'Silenciar';

  @override
  String get profileUnmute => 'Reactivar';

  @override
  String get profileUserMuted => 'Usuario silenciado';

  @override
  String get profileMuteError => 'Error al silenciar';

  @override
  String get reportTitle => 'Reportar contenido';

  @override
  String get reportSent => 'Gracias por reportar. Lo revisaremos.';

  @override
  String get reportCategoryHarassment => 'Acoso o abuso';

  @override
  String get reportCategoryHate => 'Discurso de odio';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryImpersonation => 'Suplantación de identidad';

  @override
  String get reportCategoryNcii => 'Imágenes íntimas sin consentimiento';

  @override
  String get reportCategoryThreat => 'Amenaza creíble';

  @override
  String get reportCategoryCsam => 'Contenido ilegal';

  @override
  String get reportCategoryOther => 'Otro';

  @override
  String get reportAvatar => 'Reportar avatar';

  @override
  String get reportGroupCover => 'Reportar portada del grupo';

  @override
  String get appealsTitle => 'Apelaciones';

  @override
  String get appealsEmpty => 'No tienes apelaciones';

  @override
  String get appealsSubmit => 'Enviar apelación';

  @override
  String get appealsMessageHint =>
      'Explica por qué esta decisión debe revisarse (mínimo 10 caracteres).';

  @override
  String get appealsSubmitted => 'Apelación enviada. La revisaremos.';

  @override
  String get appealStatusOpen => 'Abierta';

  @override
  String get appealStatusReviewing => 'En revisión';

  @override
  String get appealStatusUpheld => 'Rechazada';

  @override
  String get appealStatusOverturned => 'Aceptada';

  @override
  String get appealStatusClosed => 'Cerrada';

  @override
  String get reportOutcomesTitle => 'Tus reportes';

  @override
  String get reportOutcomeEmpty => 'Aún no hay resultados de reportes';

  @override
  String get bannedAppealCta => 'Apelar esta decisión';

  @override
  String get bannedAppealTitle => 'Enviar apelación de suspensión';

  @override
  String get groupThemeTitle => 'Tema del grupo';

  @override
  String get groupThemePreview => 'Vista previa';

  @override
  String get groupThemeControl => 'Quién puede cambiarlo';

  @override
  String get groupThemeControlEveryone => 'Todos';

  @override
  String get groupThemeControlHostOnly => 'Solo el host';

  @override
  String get groupThemeControlLocked => 'Bloqueado';

  @override
  String get groupThemePalette => 'Paleta';

  @override
  String get groupThemePaletteFree =>
      'El plan gratuito usa negro fijo. Hazte PRO o VIP para elegir colores.';

  @override
  String get groupThemeLockedHint => 'El host bloqueó el tema.';

  @override
  String get groupThemeSaved => 'Tema actualizado';

  @override
  String get promptPacksTitle => 'paquetes';

  @override
  String get promptPacksEmpty => 'No hay paquetes disponibles aún';

  @override
  String promptPacksCount(int count) {
    return '$count cartas';
  }

  @override
  String get onboardingTagline => 'juegos para pasar el tiempo con amigos';

  @override
  String get onboardingConsent =>
      'Confirmo que tengo 18 años o más y acepto los';

  @override
  String get onboardingStart => 'aceptar';

  @override
  String get onboardingDecline => 'ahora no';

  @override
  String get onboardingDeclinedTitle => 'no podemos dejarte pasar todavía';

  @override
  String get onboardingDeclinedBody =>
      'Para usar Samay tienes que confirmar que eres mayor de 18 años y aceptar los términos y la política de privacidad. No guardamos nada hasta que lo hagas.';

  @override
  String get onboardingDeclinedBack => 'volver a los términos';

  @override
  String get authSignInTitle => 'iniciar sesión';

  @override
  String get authSignInBody =>
      'Puedes jugar sin cuenta. Si inicias sesión con Apple o Google, tu progreso queda guardado y lo recuperas en otro dispositivo.';

  @override
  String get minigamesLocalNeedPlayers => 'Agrega al menos dos jugadores.';

  @override
  String get minigamesLocalNoPack =>
      'Todavía no hay cartas descargadas. Conéctate una vez para cargarlas.';

  @override
  String minigamesLocalPlayerName(int number) {
    return 'Jugador $number';
  }

  @override
  String get minigamesLocalAddPlayer => 'Agregar jugador';

  @override
  String get minigamesLocalTie => 'empate';

  @override
  String get minigamesLocalPlayAgain => 'jugar otra vez';

  @override
  String get minigamesLocalNoPrompt => 'No hay carta para esta ronda.';

  @override
  String get minigamesLocalDone => 'Listo';

  @override
  String get minigamesLocalSkip => 'Pasar';

  @override
  String get onboardingAcceptTerms => 'Términos';

  @override
  String get onboardingAcceptAnd => 'y la';

  @override
  String get onboardingAcceptPrivacy => 'Política de Privacidad';

  @override
  String get minigamesPlayNow => 'Jugar ahora';

  @override
  String get menuSocial => 'social';

  @override
  String get menuPacks => 'paquetes';

  @override
  String get menuNotifications => 'notis';

  @override
  String get menuProfile => 'perfil';

  @override
  String get menuSettings => 'ajustes';

  @override
  String get menuSignIn => 'iniciar sesión';

  @override
  String get minigamesLobbyPlayersQuestion => '¿Cuántos juegan?';

  @override
  String get minigamesLobbyNamePrompt => 'Escribe tu nombre o alias';

  @override
  String get minigamesLobbyPassRight =>
      'Pasa el teléfono a la persona de tu derecha';

  @override
  String minigamesLobbyNamesProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get minigamesLobbySaveGroupQuestion => '¿Guardar este grupo?';

  @override
  String get minigamesLobbySaveGroupHint =>
      'Podrás volver a usarlo en la próxima partida.';

  @override
  String get minigamesLobbySavedGroups => 'Grupos guardados';

  @override
  String get minigamesLobbyNoSavedGroups =>
      'Todavía no guardaste ningún grupo.';

  @override
  String get minigamesLobbyUseGroup => 'usar';

  @override
  String get minigamesLobbyPlayersTitle => 'Jugadores';

  @override
  String get minigamesLobbyPlay => 'jugar';

  @override
  String get minigamesLobbyNameRequired => 'Escribe un nombre.';

  @override
  String get minigamesLobbyDeleteGroup => 'Eliminar grupo';

  @override
  String get commonSkip => 'Omitir';

  @override
  String minigamesLocalRoundOf(int round, int total) {
    return 'ronda $round de $total';
  }

  @override
  String get minigamesLeaderboardEmpty => 'Todavía no hay partidas jugadas.';

  @override
  String minigamesLeaderboardGames(int count) {
    return '$count partidas';
  }

  @override
  String get minigamesLobbyNeedPlayers => 'Necesitas al menos dos jugadores.';

  @override
  String get minigamesLobbyEditTitle => 'Cambiar nombre';

  @override
  String get minigamesLobbyAddTitle => 'Agregar jugador';

  @override
  String minigamesLobbyPlayerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadores',
      one: '1 jugador',
    );
    return '$_temp0';
  }

  @override
  String get minigamesLobbyCustomRounds => 'Cantidad de rondas…';

  @override
  String get minigamesLocalRecent => 'recientes';

  @override
  String minigamesLocalRecord(int wins, int played) {
    return '$wins victorias · $played partidas';
  }

  @override
  String minigamesLocalRoundsPlayed(int count) {
    return '$count rondas';
  }

  @override
  String get minigamesLobbyPlayedWith => 'Con quienes has jugado';

  @override
  String get minigamesLobbyRoundsPerPlayerTitle => 'Rondas por jugador';

  @override
  String minigamesLobbyRoundsTotal(int count) {
    return '$count rondas en total';
  }
}
