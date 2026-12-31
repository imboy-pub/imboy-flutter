///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsFrFr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFrFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.frFr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr-FR>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFrFr _root = this; // ignore: unused_field

	@override 
	TranslationsFrFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFrFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$fr_FR account = _Translations$account$fr_FR._(_root);
	@override late final _Translations$agent$fr_FR agent = _Translations$agent$fr_FR._(_root);
	@override late final _Translations$agentTask$fr_FR agentTask = _Translations$agentTask$fr_FR._(_root);
	@override late final _Translations$appeal$fr_FR appeal = _Translations$appeal$fr_FR._(_root);
	@override late final _Translations$attachmentManager$fr_FR attachmentManager = _Translations$attachmentManager$fr_FR._(_root);
	@override late final _Translations$billing$fr_FR billing = _Translations$billing$fr_FR._(_root);
	@override late final _Translations$channel$fr_FR channel = _Translations$channel$fr_FR._(_root);
	@override late final _Translations$chat$fr_FR chat = _Translations$chat$fr_FR._(_root);
	@override late final _Translations$common$fr_FR common = _Translations$common$fr_FR._(_root);
	@override late final _Translations$complaint$fr_FR complaint = _Translations$complaint$fr_FR._(_root);
	@override late final _Translations$complaintReason$fr_FR complaintReason = _Translations$complaintReason$fr_FR._(_root);
	@override late final _Translations$contact$fr_FR contact = _Translations$contact$fr_FR._(_root);
	@override late final _Translations$customerService$fr_FR customerService = _Translations$customerService$fr_FR._(_root);
	@override late final _Translations$discovery$fr_FR discovery = _Translations$discovery$fr_FR._(_root);
	@override late final _Translations$enterpriseAnnouncements$fr_FR enterpriseAnnouncements = _Translations$enterpriseAnnouncements$fr_FR._(_root);
	@override late final _Translations$enterpriseApp$fr_FR enterpriseApp = _Translations$enterpriseApp$fr_FR._(_root);
	@override late final _Translations$enterpriseOa$fr_FR enterpriseOa = _Translations$enterpriseOa$fr_FR._(_root);
	@override late final _Translations$error$fr_FR error = _Translations$error$fr_FR._(_root);
	@override late final _Translations$group$fr_FR group = _Translations$group$fr_FR._(_root);
	@override late final _Translations$groupCategory$fr_FR groupCategory = _Translations$groupCategory$fr_FR._(_root);
	@override late final _Translations$groupDiscovery$fr_FR groupDiscovery = _Translations$groupDiscovery$fr_FR._(_root);
	@override late final _Translations$groupList$fr_FR groupList = _Translations$groupList$fr_FR._(_root);
	@override late final _Translations$groupSchedule$fr_FR groupSchedule = _Translations$groupSchedule$fr_FR._(_root);
	@override late final _Translations$groupTag$fr_FR groupTag = _Translations$groupTag$fr_FR._(_root);
	@override late final _Translations$groupTask$fr_FR groupTask = _Translations$groupTask$fr_FR._(_root);
	@override late final _Translations$groupVote$fr_FR groupVote = _Translations$groupVote$fr_FR._(_root);
	@override late final _Translations$main$fr_FR main = _Translations$main$fr_FR._(_root);
	@override late final _Translations$mention$fr_FR mention = _Translations$mention$fr_FR._(_root);
	@override late final _Translations$momentFriendPicker$fr_FR momentFriendPicker = _Translations$momentFriendPicker$fr_FR._(_root);
	@override late final _Translations$momentNotify$fr_FR momentNotify = _Translations$momentNotify$fr_FR._(_root);
	@override late final _Translations$organization$fr_FR organization = _Translations$organization$fr_FR._(_root);
	@override late final _Translations$passport$fr_FR passport = _Translations$passport$fr_FR._(_root);
	@override late final _Translations$splash$fr_FR splash = _Translations$splash$fr_FR._(_root);
	@override late final _Translations$talkRecord$fr_FR talkRecord = _Translations$talkRecord$fr_FR._(_root);
	@override late final _Translations$welcome$fr_FR welcome = _Translations$welcome$fr_FR._(_root);
	@override late final _Translations$workspace$fr_FR workspace = _Translations$workspace$fr_FR._(_root);
}

// Path: account
class _Translations$account$fr_FR extends Translations$account$zh_CN {
	_Translations$account$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get account => 'Compte';
	@override String get accountSecurity => 'Sécurité du compte';
	@override String get avatar => 'Photo de profil';
	@override String get accountSecurityEnhance => 'Améliorer la sécurité du compte';
	@override String get bindMobile => 'Associer le numéro de téléphone';
	@override String get bindMobileFor => 'Utilisé pour la connexion, la récupération du mot de passe et la réception de notifications importantes.';
	@override String get linkEmail => 'Associer l\'adresse e-mail';
	@override String get linkEmailFor => 'Utilisé pour la connexion, l\'authentification et la réception des factures.';
	@override String get codeSentToEmail => 'Code envoyé par e-mail';
	@override String get codeSentToMobile => 'Code envoyé par SMS';
	@override String get currentDevice => 'Appareil actuel';
	@override String get deviceAvailableSpace => 'Espace disponible sur l\'appareil';
	@override String get deviceList => 'Liste des appareils';
	@override String get deviceName => 'Nom de l\'appareil';
	@override String get deviceType => 'Type d\'appareil';
	@override String get deviceUsedSpace => 'Espace utilisé sur l\'appareil';
	@override String get email => 'E-mail';
	@override String get forgotPassword => 'Mot de passe oublié ?';
	@override String get gender => 'Genre';
	@override String get groupQrcode => 'Code QR du groupe';
	@override String get hintLoginAccount => 'Compte/E-mail';
	@override String get logOut => 'Se déconnecter';
	@override String get areYouSureLogOut => 'Êtes-vous sûr de vouloir vous déconnecter ?';
	@override String get login => 'Se connecter';
	@override String get loginDeviceManagement => 'Gestion des appareils connectés';
	@override String get loginEmail => 'E-mail de connexion';
	@override String get logoutAccount => 'Supprimer le compte';
	@override String get mobile => 'Téléphone';
	@override String get mobileQuickLogin => 'Connexion rapide';
	@override String get myAccount => 'Mon compte';
	@override String get myQrcode => 'Mon code QR';
	@override String get newPassword => 'Nouveau mot de passe';
	@override String get newlyRegisteredPeople => 'Nouveaux inscrits';
	@override String get nickname => 'Surnom';
	@override String get nicknameHint => 'Entrez un surnom.';
	@override String get password => 'Mot de passe';
	@override String get recoverPassword => 'Récupérer le mot de passe';
	@override String get birthday => 'Date de naissance';
	@override String get region => 'Région';
	@override String get retypePassword => 'Ressaisir le mot de passe';
	@override String get scanQrCode => 'Scanner le code QR';
	@override String get setNickname => 'Définir le surnom';
	@override String get signature => 'Signature';
	@override String get signup => 'S\'inscrire';
	@override String get sourceQrcode => 'Ajouter via scan';
	@override String get changeEmail => 'Modifier l\'e-mail';
	@override String get bindEmail => 'Associer l\'e-mail';
	@override String get currentEmail => 'E-mail actuel';
	@override String get setPassword => 'Définir le mot de passe';
	@override String get setLoginPassword => 'Définir le mot de passe de connexion';
	@override String get enhanceAccountSecurity => 'Améliorer la sécurité du compte';
	@override String get passwordLengthRequirement => 'Le mot de passe doit contenir de 4 à 32 caractères.';
	@override String passwordMinLength({required Object min}) => 'Le mot de passe doit contenir au moins ${min} caractères.';
	@override String get pleaseEnterPassword => 'Entrez le mot de passe.';
	@override String get changeMobile => 'Changer de numéro de téléphone';
	@override String get currentMobile => 'Numéro de téléphone actuel';
	@override String get newMobile => 'Nouveau numéro de téléphone';
	@override String get enterMobileHint => 'Entrez le numéro de téléphone';
	@override String get privacyLogoutAccount => 'Supprimer le compte';
	@override String get wallet => 'Portefeuille';
	@override String get changeLoginPassword => 'Modifier le mot de passe de connexion';
	@override String get otherDevice => 'Autre appareil';
	@override String get loginPassword => 'Mot de passe de connexion';
	@override String get loginPasswordDesc => 'Utilisé pour se connecter au compte IMBoy.';
	@override String get oldPassword => 'Ancien mot de passe';
	@override String get enterOldPassword => 'Entrez l\'ancien mot de passe.';
	@override String get enterNewPassword => 'Entrez le nouveau mot de passe.';
	@override String get enterNewPasswordAgain => 'Entrez à nouveau le nouveau mot de passe.';
	@override String get myQRCode => 'Mon code QR';
	@override String get profile => 'Profil';
	@override String get setGender => 'Définir le genre';
	@override String get setBirthday => 'Définir la date de naissance';
	@override String get nicknameRules => '• Longueur du surnom : 2-24 caractères • Ne peut pas contenir uniquement des espaces ou des émojis • Ne peut pas contenir de mots sensibles • Les modifications seront reflétées dans tous les chats';
	@override String get refreshDeviceKey => 'Actualiser la clé';
	@override String get refreshDeviceKeyHint => 'Si les messages ne se déchiffrent pas, actualisez la clé ici';
	@override String get refreshingDeviceKey => 'Actualisation de la clé...';
	@override String get deviceKeyRefreshed => 'Clé actualisée';
	@override String get rechargeTitle => 'Recharger';
	@override String get rechargeAmountHint => 'Montant (yuan), 0.01–10000';
	@override String get rechargeAmountExample => 'ex. 100';
	@override String get e2eeDeviceIdLabel => 'ID d\'appareil';
	@override String get webQRLoginTitle => 'Connexion par QR code';
	@override String get webQRLoginHint => 'Scannez le QR code avec l\'app ImBoy';
	@override String get webSwitchToPassword => 'Connexion par mot de passe';
	@override String get webPasswordLoginTitle => 'Connexion compte';
	@override String get webAccountHint => 'Compte/mobile/e-mail';
	@override String get webPasswordHint => 'Mot de passe';
	@override String get pleaseRelogin => 'Reconnectez-vous';
	@override String get otherLoginMethods => 'Autres méthodes de connexion';
	@override late final _Translations$account$alipaySim$fr_FR alipaySim = _Translations$account$alipaySim$fr_FR._(_root);
	@override String get logoutCancelRequest => 'Retirer la demande de suppression du compte';
	@override String get logoutCancelledNote => 'Demande de suppression du compte retirée';
	@override String logoutPendingBanner({required Object date}) => 'Demande de suppression soumise ; finalisation prévue le ${date}';
	@override String get logoutPendingHeader => 'Statut de la demande de suppression';
	@override String get logoutRetainedHeader => 'Conservation des données';
	@override String get logoutRetainedNote => 'Après la suppression : les journaux d\'audit et les enregistrements financiers sont conservés puis anonymisés conformément à la loi ; les groupes/espaces de travail/canaux que vous possédez seront transférés en priorité aux membres successeurs';
	@override String get payCancelled => 'Paiement annulé';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodComingSoon => 'Ce mode de paiement sera bientôt disponible, restez à l\'écoute';
	@override String get payMethodMock => 'Paiement simulé (environnement de développement)';
	@override String get payMethodTitle => 'Choisir le mode de paiement';
	@override String get payMethodWallet => 'Solde du portefeuille';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get bindAlipay => 'Lier Alipay';
	@override String get unbindAlipay => 'Délier';
	@override String get confirmUnbindAlipay => 'Confirmer la déliaison';
	@override String get loginHistoryTitle => 'Historique de connexion';
	@override String loginHistorySelected({required Object account}) => 'Compte sélectionné : ${account}';
	@override String get loginHistoryChooseToClear => 'Sélectionnez un compte enregistré avant d’effacer ses données';
	@override String get loginHistoryClear => 'Effacer les données locales du compte sélectionné';
	@override String get loginHistoryClearTitle => 'Effacer les données locales de ce compte ?';
	@override String get loginHistoryClearConfirm => 'Confirmer l’effacement';
	@override String loginHistoryClearBody({required Object account}) => 'Effacer toutes les données locales du compte « ${account} » sur cet appareil ? Vous devrez vous reconnecter après l’effacement. Le compte et ses données sur le serveur ne seront pas supprimés.';
	@override String get loginHistoryClearFailed => 'Nettoyage incomplet';
	@override String get loginHistoryIdentityUnavailable => 'Connectez-vous une fois à ce compte, puis déconnectez-vous et réessayez. Cette ancienne entrée ne permet pas d’identifier le compte avec certitude ; aucune donnée n’a été effacée.';
	@override String get loginHistoryCleanupBusy => 'Déconnectez-vous du compte actuel et attendez la fin de toute connexion ou opération de nettoyage avant de réessayer.';
	@override String get loginHistorySharedData => 'Ce compte partage des données locales avec un autre environnement de connexion et ne peut pas être nettoyé séparément pour le moment.';
	@override String get loginHistoryOwnershipUnavailable => 'Cet appareil contient d’anciennes données partagées dont le compte propriétaire ne peut pas être déterminé. Aucune donnée n’a été effacée. Pour préserver les autres comptes, traitez ces anciennes données avant de réessayer.';
	@override String get switchAccount => 'Changer de compte';
}

// Path: agent
class _Translations$agent$fr_FR extends Translations$agent$zh_CN {
	_Translations$agent$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'Assistants IA';
	@override String get transparencyBanner => 'Tous les membres ici sont des assistants IA, clairement identifiés. Dans les discussions chiffrées, il n\'y a que de vraies personnes.';
	@override String get searchHint => 'Rechercher un assistant';
	@override String get emptyTitle => 'Aucun assistant IA pour le moment. Revenez plus tard.';
	@override String get searchEmpty => 'Aucun assistant correspondant';
	@override String get sendMessage => 'Message';
	@override String get badgeAi => 'IA';
	@override String get badgeOfficial => 'Officiel';
	@override String get badgeAiA11y => 'Assistant IA';
	@override String get badgeOfficialA11y => 'Compte officiel';
	@override String get legacyBotGoPlaza => 'Aller à la place des assistants';
	@override String get legacyBotMigrated => 'Cette entrée de robot a été mise à niveau. Rendez-vous sur la place des assistants IA pour discuter avec vos assistants';
}

// Path: agentTask
class _Translations$agentTask$fr_FR extends Translations$agentTask$zh_CN {
	_Translations$agentTask$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tâches IA';
	@override String get working => 'Exécution en cours';
	@override String get submitted => 'Soumise';
	@override String get progress => 'En cours';
	@override String get completed => 'Terminée';
	@override String get failed => 'Échec de l\'exécution';
	@override String get cancelled => 'Annulée';
	@override String get awaitingApproval => 'En attente d\'approbation';
	@override String get approve => 'Approuver';
	@override String get reject => 'Rejeter';
}

// Path: appeal
class _Translations$appeal$fr_FR extends Translations$appeal$zh_CN {
	_Translations$appeal$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sanctions & recours';
	@override String get actionsSection => 'Sanctions me concernant';
	@override String get actionsEmpty => 'Aucune sanction';
	@override String get appealsSection => 'Mes recours';
	@override String get appealsEmpty => 'Aucun recours';
	@override String get dialogTitle => 'Faire un recours';
	@override String get reasonPlaceholder => 'Indiquez le motif (obligatoire)';
	@override String get submit => 'Envoyer';
	@override String get submitFailed => 'Échec de l\'envoi';
	@override String get appealedTag => 'Recours déposé';
	@override String get appealableTag => 'Recours possible';
	@override String get actionWarning => 'Avertissement';
	@override String get actionGroupMute => 'Muet du groupe';
	@override String get actionGroupKick => 'Exclu du groupe';
	@override String get actionReject => 'Contenu rejeté';
	@override String get actionAccountRestrict => 'Compte restreint';
	@override String get actionContentRemoval => 'Contenu supprimé';
	@override String get statusPending => 'En examen';
	@override String get statusAccepted => 'Annulée';
	@override String get statusRejected => 'Maintenue';
	@override String get allClearTitle => 'Tout est en ordre';
	@override String get allClearSubtitle => 'Aucune mesure prise à votre encontre, aucun recours nécessaire.';
}

// Path: attachmentManager
class _Translations$attachmentManager$fr_FR extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get allChannels => 'Tous les canaux';
	@override String get allGroups => 'Tous les groupes';
	@override String get allPeople => 'Tous les auteurs du téléversement';
	@override String get cacheAction => 'Vider le cache temporaire';
	@override String get cacheConfirmBody => 'Le cache temporaire de téléchargement et d\'aperçu sera vidé. L\'historique des discussions, les clés de chiffrement et les pièces jointes d\'entreprise dans le cloud ne seront pas supprimés. Certains contenus devront être téléchargés à nouveau lors d\'une prochaine consultation.';
	@override String get cacheConfirmTitle => 'Vider le cache temporaire ?';
	@override String get cacheFailed => 'Échec du vidage du cache. Réessayez plus tard';
	@override String get centerHint => 'Recherche les pièces jointes des groupes, canaux et notes en face à face de l\'espace de travail actuel que vous êtes autorisé à consulter.';
	@override String get clearFilters => 'Effacer les filtres';
	@override String get clearFiltersAction => 'Effacer les filtres';
	@override String get dateRange => 'Période';
	@override String get emptyHint => 'Essayez d\'autres mots-clés ou filtres';
	@override String get emptyLocal => 'Aucune pièce jointe consultable sur cet appareil';
	@override String get emptySearch => 'Aucune pièce jointe correspondante trouvée';
	@override String get enterpriseBoundary => 'Les pièces jointes marquées « Conservation d\'entreprise » sont conservées dans le cloud de l\'entreprise ; elles ne sont pas supprimées lors du vidage du cache de l\'appareil ou de l\'historique des discussions. Les droits d\'accès restent régis par ceux du groupe, du canal ou de la note en face à face d\'origine.';
	@override String get enterpriseHint => 'Choisissez un groupe de l\'espace de travail actuel pour voir les fichiers du cloud.';
	@override String get enterpriseRetained => 'Conservation d\'entreprise';
	@override String get enterpriseTitle => 'Pièces jointes d\'entreprise';
	@override String get enterpriseUnmanaged => 'Hors conservation';
	@override String get governanceAction => 'Gouvernance des pièces jointes';
	@override String get governanceExtendAction => 'Prolonger la conservation';
	@override String get governanceExtendUntil => 'Prolonger jusqu\'au';
	@override String get governanceHoldAction => 'Appliquer un gel légal';
	@override String get governanceHoldReason => 'Motif du gel (200 caractères max)';
	@override String get governancePhysicalPending => 'Une purge approuvée ne signifie pas que le fichier est déjà supprimé ; l\'avancement réel est visible dans l\'état de purge.';
	@override String get governancePurgeAction => 'Approuver la purge';
	@override String get governancePurgeApproved => 'Purge approuvée';
	@override String get governancePurgeConfirm => 'Approuver la purge de cette pièce jointe ? Après approbation, l\'état de gouvernance est irréversible. La purge ne commencera que si toutes les conditions de protection (références, téléversement, traitement) sont remplies.';
	@override String get governanceRefreshConflict => 'La version de l\'enregistrement a changé. Actualisez, vérifiez puis renvoyez.';
	@override String get governanceReleaseHoldAction => 'Lever le gel légal';
	@override String get groupSource => 'Pièces jointes de groupe';
	@override String get loadFailed => 'Échec du chargement des pièces jointes. Réessayez';
	@override String get loadMore => 'Charger plus';
	@override String get localOnly => 'Index local des messages';
	@override String get moreFailed => 'Impossible de charger davantage. Réessayez plus tard.';
	@override String get openSource => 'Voir le message d\'origine';
	@override String get organizationCenterHint => 'Recherche les pièces jointes de l\'entreprise auxquelles vous avez accès, y compris les notes en face à face non rattachées à un espace de travail.';
	@override String get personSearch => 'Nom, compte ou numéro de l\'auteur du téléversement';
	@override String get personalBoundary => 'Visible sur cet appareil ne signifie pas sauvegardé dans le cloud. Vider le cache conserve l\'index des messages ; après suppression de l\'historique des discussions, rien n\'est restauré automatiquement. Les contenus chiffrés exigent toujours des clés disponibles.';
	@override String get personalHint => 'Recherche les pièces jointes d\'après l\'historique local des discussions. Touchez un fichier pour revenir au message d\'origine.';
	@override String get personalTitle => 'Pièces jointes de l\'appareil';
	@override String resultCount({required Object count}) => '${count} pièces jointes au total';
	@override String get retryAction => 'Réessayer';
	@override String get searchGroupsHint => 'Rechercher des groupes';
	@override String get searchHint => 'Rechercher un nom de pièce jointe';
	@override String get selectChannelTitle => 'Choisir un canal';
	@override String get selectGroupTitle => 'Choisir un groupe';
	@override String get sourceAll => 'Toutes les sources';
	@override String get sourceChannels => 'Canaux';
	@override String get sourceGroups => 'Groupes';
	@override String get sourceTalkRecords => 'Notes en face à face';
	@override String get storageHint => 'Ici, vous gérez l\'occupation de l\'appareil ; pour rechercher et consulter les pièces jointes, utilisez les pièces jointes de l\'appareil.';
	@override String get talkRecordSourceHint => 'Consultez les notes en face à face ; la lecture et l\'export restent régis par les droits sur la note.';
	@override String get title => 'Pièces jointes';
	@override String get unavailableSource => 'La conversation source n\'existe plus ; impossible d\'ouvrir la pièce jointe en toute sécurité';
}

// Path: billing
class _Translations$billing$fr_FR extends Translations$billing$zh_CN {
	_Translations$billing$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Abonnements';
	@override String get planPeriodMonthly => 'Mensuel';
	@override String get planPeriodYearly => 'Annuel';
	@override String get subscribe => 'S\'abonner';
	@override String get currentPlan => 'Offre actuelle';
	@override String get noPlans => 'Aucune offre disponible pour le moment. À venir';
	@override String get loadFailed => 'Échec du chargement. Tirez pour réessayer';
	@override String get retry => 'Réessayer';
	@override String get paySuccess => 'Abonnement réussi';
	@override String get payFailed => 'Paiement échoué';
	@override String get payCancelled => 'Paiement annulé';
	@override String get payMethodTitle => 'Choisir un moyen de paiement';
	@override String get payMethodMock => 'Paiement test (développement uniquement)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'Ce moyen de paiement arrive bientôt';
	@override String get quotaUnlimited => 'Illimité';
}

// Path: channel
class _Translations$channel$fr_FR extends Translations$channel$zh_CN {
	_Translations$channel$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => 'Les images sélectionnées ne seront pas enregistrées. Quitter quand même ?';
	@override String get title => 'Canaux';
	@override String get loading => 'Chargement...';
	@override String get subscribed => 'Abonné';
	@override String get managed => 'Géré';
	@override String get writeArticle => 'Écrire une publication';
	@override String get discover => 'Découvrir';
	@override String get create => 'Créer un canal';
	@override String get creationRecoveryUnavailable => 'Résultat de création inconnu, veuillez réessayer plus tard';
	@override String get searchHint => 'Rechercher par nom ou ID';
	@override String get noResults => 'Aucun canal trouvé';
	@override String get noRecommendedChannels => 'Aucune chaîne recommandée Revenez plus tard';
	@override String get noSubscribedChannels => 'Aucun canal abonné Découvrez plus de canaux';
	@override String get noManagedChannels => 'Aucun canal géré Créez un canal pour commencer';
	@override String get subscribers => 'abonnés';
	@override String get subscribe => 'S\'abonner';
	@override String get subscribeSuccess => 'Abonné avec succès';
	@override String get subscribeFailed => 'Échec de l\'abonnement';
	@override String get unsubscribe => 'Se désabonner';
	@override String get unsubscribeConfirm => 'Se désabonner';
	@override String get unsubscribeConfirmDesc => 'Voulez-vous vous désabonner ? Vous ne recevrez plus de messages.';
	@override String get share => 'Partager';
	@override String get shareNotImplemented => 'Fonctionnalité de partage bientôt disponible';
	@override String get nameLabel => 'Nom du canal';
	@override String get nameHint => 'Entrez le nom du canal';
	@override String get nameRequired => 'Le nom du canal est requis';
	@override String get nameTooLong => 'Le nom ne peut pas dépasser 50 caractères';
	@override String get descriptionLabel => 'Description';
	@override String get descriptionHint => 'Décrivez votre canal (optionnel)';
	@override String get customIdLabel => 'ID personnalisé (optionnel)';
	@override String get customIdHint => 'ex: mon_canal';
	@override String get customIdHelper => 'Permet la recherche par ID';
	@override String get customIdInvalid => 'Lettres, chiffres et underscores uniquement';
	@override String get customIdLength => 'Doit contenir 4-30 caractères';
	@override String get typePublic => 'Public';
	@override String get typePrivate => 'Privé';
	@override String get typePublicDesc => 'Tout le monde peut trouver et s\'abonner';
	@override String get typePrivateDesc => 'Accessible uniquement par lien d\'invitation';
	@override String get createTips => 'Après création, vous pourrez envoyer des messages à tous les abonnés. Seuls les admins peuvent publier.';
	@override String get today => 'Aujourd\'hui';
	@override String get yesterday => 'Hier';
	@override String get daysAgo => 'jours';
	@override String get messages => 'Messages';
	@override String get views => 'Vues';
	@override String get editChannel => 'Modifier le canal';
	@override String get editChannelNotImplemented => 'Modification du canal bientôt disponible';
	@override String get manageAdmins => 'Gérer les admins';
	@override String get manageAdminsNotImplemented => 'Gestion des admins bientôt disponible';
	@override String get manageSubscribers => 'Gérer les abonnés';
	@override String get manageSubscribersNotImplemented => 'Gestion des abonnés bientôt disponible';
	@override String get deleteChannel => 'Supprimer le canal';
	@override String get deleteChannelConfirm => 'Êtes-vous sûr de vouloir supprimer ce canal ? Cette action est irréversible.';
	@override String get deleteChannelNotImplemented => 'Suppression du canal bientôt disponible';
	@override String get channelDeleted => 'Canal supprimé';
	@override String get deleteChannelFailed => 'Échec de la suppression du canal';
	@override String get writeMessage => 'Écrire un message...';
	@override String get publishFailed => 'Échec de la publication';
	@override String get pinMessage => 'Épingler le message';
	@override String get unpinMessage => 'Désépingler';
	@override String get pinMessageNotImplemented => 'Fonction épingler bientôt disponible';
	@override String get unpinMessageNotImplemented => 'Fonction désépingler bientôt disponible';
	@override String get messagePinned => 'Message épinglé';
	@override String get messageUnpinned => 'Message désépinglé';
	@override String get deleteMessage => 'Supprimer le message';
	@override String get deleteMessageConfirm => 'Êtes-vous sûr de vouloir supprimer ce message ?';
	@override String get messageDeleted => 'Message supprimé';
	@override String get addAdmin => 'Ajouter un admin';
	@override String get addAdminSuccess => 'Admin ajouté avec succès';
	@override String get addAdminFailed => 'Échec de l\'ajout de l\'admin';
	@override String get removeAdmin => 'Supprimer l\'admin';
	@override String get removeAdminConfirm => 'Êtes-vous sûr de vouloir supprimer cet admin ?';
	@override String get removeAdminSuccess => 'Admin supprimé';
	@override String get removeAdminFailed => 'Échec de la suppression de l\'admin';
	@override String get changeRole => 'Changer le rôle';
	@override String get updateRoleSuccess => 'Rôle mis à jour avec succès';
	@override String get updateRoleFailed => 'Échec de la mise à jour du rôle';
	@override String get selectFromContacts => 'Depuis les contacts';
	@override String get searchContactsHint => 'Rechercher pseudo ou compte';
	@override String get noContactsToAdd => 'Tous les amis sont déjà administrateurs';
	@override String get selectRole => 'Choisir un rôle';
	@override String get noAdmins => 'Aucun admin';
	@override String get roleCreator => 'Créateur';
	@override String get roleAdmin => 'Admin';
	@override String get roleAdminDesc => 'Gérer le canal';
	@override String get roleEditor => 'Éditeur';
	@override String get roleEditorDesc => 'Publier des messages';
	@override String get searchSubscribers => 'Rechercher des abonnés';
	@override String get subscriberSearchHint => 'Rechercher par nom ou ID';
	@override String get noSearchResults => 'Aucun abonné correspondant trouvé';
	@override String get noSubscribers => 'Aucun abonné';
	@override String get removeSubscriber => 'Supprimer l\'abonné';
	@override String get removeSubscriberConfirm => 'Êtes-vous sûr de vouloir supprimer cet abonné ?';
	@override String get removeSubscriberSuccess => 'Abonné supprimé';
	@override String get removeSubscriberFailed => 'Échec de la suppression de l\'abonné';
	@override String get subscribedAt => 'Abonné le';
	@override String get viewProfile => 'Voir le profil';
	@override String get inviteFromContacts => 'Inviter des amis';
	@override String get inviteSearchHint => 'Rechercher pseudo ou compte';
	@override String get noContactsToInvite => 'Tous les amis déjà invités ou abonnés';
	@override String get inviteSuccess => 'Invitation envoyée';
	@override String get inviteFailed => 'Échec de l\'envoi de l\'invitation';
	@override String get updateSuccess => 'Canal mis à jour avec succès';
	@override String get updateFailed => 'Échec de la mise à jour du canal';
	@override String get typeCannotChange => 'Ne peut pas être modifié après création';
	@override String get stats => 'Statistiques';
	@override String get shareToChat => 'Envoyer à un ami';
	@override String get qrcode => 'QR Code du canal';
	@override String qrcodeTips({required Object days, required Object date}) => 'QR Code valable ${days} jours (jusqu\'au ${date})';
	@override String get defaultName => 'Canal sans nom';
	@override String get noMessagesManaged => 'La chaîne n\'a pas encore publié de contenu';
	@override String get noMessagesManagedDesc => 'En tant que propriétaire, vous pouvez publier le premier contenu ci-dessous';
	@override String get noMessagesVisitor => 'Abonnez-vous pour voir le contenu de la chaîne';
	@override String get noMessagesVisitorDesc => 'Le contenu de cette chaîne sera disponible après votre abonnement';
	@override String get noMessagesSubscribed => 'La chaîne n\'a pas encore publié de contenu';
	@override String get noMessagesSubscribedDesc => 'Abonnement réussi ! Attendez les prochaines publications de l\'auteur';
	@override String get continueEditing => 'Continuer la modification';
	@override String get publishFirstContent => 'Publier le premier contenu';
	@override String get noSubscribersDesc => 'Aucun abonné pour le moment, partagez la chaîne avec vos amis';
	@override String get emoji => 'Emoji';
	@override String get justNow => 'À l\'instant';
	@override String get minutesAgo => 'min';
	@override String get hoursAgo => 'h';
	@override String get weeksAgo => 'sem.';
	@override String get visibilityLabel => 'Visibilité';
	@override String get accessTypeLabel => 'Tarification';
	@override String get accessTypeFree => 'Gratuit';
	@override String get accessTypePaid => 'Payant';
	@override String get typePublicPaidDesc => 'Tout le monde peut découvrir la chaîne et s\'abonner après achat';
	@override String get typePrivatePaidDesc => 'Seuls les utilisateurs invités peuvent accéder à l\'achat et s\'abonner après paiement';
	@override String get addImage => 'Ajouter une image';
	@override String get allCategories => 'Tout';
	@override String get articleBodyHint => 'Écrivez ici… gras, italique, titres, listes et autres formats pris en charge';
	@override String get cancelOrder => 'Annuler la commande';
	@override String get cancelOrderConfirmMessage => 'Voulez-vous vraiment annuler cette commande en attente de paiement ? Le paiement ne pourra plus être effectué ensuite.';
	@override String get cancelOrderConfirmTitle => 'Confirmer l\'annulation de la commande';
	@override String get cancelOrderSuccess => 'Commande annulée';
	@override String get channelNotFound => 'Canal introuvable';
	@override String get comment => 'Commenter';
	@override String get commentDeleteNoPermission => 'Vous n\'avez pas le droit de supprimer ce commentaire';
	@override String get commentFailed => 'Échec du commentaire';
	@override String get coverLabel => 'Couverture';
	@override String get coverSet => 'Définie comme couverture';
	@override String get deleteComment => 'Supprimer le commentaire';
	@override String get deleteCommentConfirm => 'Voulez-vous vraiment supprimer ce commentaire ?';
	@override String get formatBold => 'Gras';
	@override String get formatHeading => 'Titre';
	@override String get formatItalic => 'Italique';
	@override String get formatLink => 'Lien';
	@override String get formatList => 'Liste';
	@override String get formatQuote => 'Citation';
	@override String get formatStrikethrough => 'Barré';
	@override String get like => 'J\'aime';
	@override String get linkTextPlaceholder => 'Texte du lien';
	@override String get myOrders => 'Mes commandes';
	@override String get noComments => 'Aucun commentaire';
	@override String get noOrders => 'Aucun historique de commandes';
	@override String get orderAmount => 'Montant';
	@override String get orderChannel => 'Canal';
	@override String get orderContinuePay => 'Poursuivre le paiement';
	@override String get orderCreatedAt => 'Date de commande';
	@override String get orderDetail => 'Détails de la commande';
	@override String get orderNo => 'N° de commande';
	@override String get orderPaidAt => 'Date de paiement';
	@override String get orderPaymentMethod => 'Mode de paiement';
	@override String get orderStatusCancelled => 'Annulée';
	@override String get orderStatusExpired => 'Expirée';
	@override String get paywallUnavailable => 'Fonctionnalités payantes indisponibles';
	@override String get paywallUnavailableHint => 'Le contenu payant de cette chaîne n\'est pas encore disponible. Revenez plus tard.';
	@override String get orderStatusLabel => 'Statut';
	@override String get orderStatusPaid => 'Payée';
	@override String get orderStatusPending => 'En attente de paiement';
	@override String get orderStatusRefunded => 'Remboursée';
	@override String get orderStatusRefunding => 'Remboursement en cours';
	@override String get orderSubscriptionPeriod => 'Période d\'abonnement';
	@override String get orderValidUntil => 'Valable jusqu\'au';
	@override String get payAlipay => 'Alipay';
	@override String get payWallet => 'Solde du portefeuille';
	@override String get payWechat => 'WeChat Pay';
	@override String get preview => 'Aperçu';
	@override String get publish => 'Publier';
	@override String get readFull => 'Lire la suite';
	@override String get refundApply => 'Demander un remboursement';
	@override String get refundConfirmMessage => 'Voulez-vous vraiment demander le remboursement de cette commande ? L\'abonnement sera annulé après remboursement.';
	@override String get refundConfirmTitle => 'Confirmer le remboursement';
	@override String get refundSuccess => 'Demande de remboursement soumise';
	@override String get reply => 'Répondre';
	@override String get replyTo => 'Répondre à';
	@override String get sortNewest => 'Plus récents';
	@override String get sortPopular => 'Populaires';
	@override String get titleOptional => 'Titre (facultatif)';
	@override String get writeComment => 'Écrire un commentaire...';
	@override String get info => 'Informations de la chaîne';
	@override String get settings => 'Paramètres de la chaîne';
	@override String get inviteAdmins => 'Inviter des administrateurs';
	@override String get shareToMyStatus => 'Partager sur mon statut';
	@override String get creator => 'Créateur';
	@override String get admin => 'Administrateur';
	@override String get editor => 'Éditeur';
	@override String get privacyTitle => 'Chaînes publiques et confidentialité';
	@override String get privacyDesc => 'Tout le monde peut trouver et suivre cette chaîne. Votre numéro de téléphone reste totalement masqué pour les autres abonnés et les administrateurs.';
	@override String get aboutThisChannel => 'À propos de cette chaîne';
	@override String get changePhoto => 'Modifier la photo';
	@override String get addPhoto => 'Ajouter une photo';
	@override String get addDescription => 'Ajouter une description';
	@override String channelCreated({required Object name}) => 'Chaîne « ${name} » créée';
	@override String startGrowing({required Object name}) => 'Faites grandir « ${name} »';
	@override String shareInviteText({required Object name, required Object url}) => 'Venez suivre ma chaîne « ${name} » : ${url}';
	@override String get discussion => 'Discussion';
	@override String get joinDiscussion => 'Rejoindre la discussion';
	@override String get discussionIneligible => 'Abonnez-vous à cette chaîne pour rejoindre son groupe de discussion';
	@override String get essence => 'À la une';
	@override String get allPosts => 'Toutes les publications';
	@override String get editPostTags => 'Modifier les tags';
	@override String get linkTitle => 'Lien du canal';
	@override String get copyLink => 'Copier le lien';
	@override String get shareLink => 'Partager le lien';
	@override String get linkAccessHint => 'Le lien ouvre le canal. L’accès et l’abonnement restent soumis aux autorisations du canal. Les canaux d’entreprise sont réservés aux membres autorisés.';
	@override String get personalChannelLabel => 'Canal personnel';
	@override String get enterpriseChannelLabel => 'Canal interne de l’entreprise';
	@override String get subscribePending => 'Abonné ; actualisation en cours';
	@override String get subscribeRefresh => 'Actualiser l’abonnement';
	@override String unseenUpdatesBanner({required Object count}) => '${count} nouvelles mises à jour';
	@override String get editLeaveUnsaved => 'Les modifications ne sont pas enregistrées. Les abandonner et quitter ?';
	@override String get avatarNotUploaded => 'La photo de profil n’a pas été envoyée. Réessayez ou restaurez-la avant d’enregistrer.';
	@override String get restoreAvatar => 'Restaurer la photo';
}

// Path: chat
class _Translations$chat$fr_FR extends Translations$chat$zh_CN {
	_Translations$chat$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get bankCard => 'Carte bancaire';
	@override String get receivePayment => 'Paiement et réception';
	@override String get alreadyMember => 'Déjà membre';
	@override String get awaitingReply => 'En attente de réponse';
	@override String get businessCard => 'Carte de visite';
	@override String get busyTryAgainLater => 'Votre interlocuteur est occupé. Réessayez plus tard.';
	@override String get later => 'Plus tard';
	@override String peerIsTyping({required Object name}) => '${name} écrit...';
	@override String get chatHoldDownTalk => 'Maintenez pour parler';
	@override String get chatMessage => 'Message de conversation';
	@override String get chatSettingMute => 'Ne pas déranger';
	@override String get chatSettingMuted => 'Ne pas déranger activé';
	@override String get chatSettingUnmuted => 'Ne pas déranger désactivé';
	@override String get chatStatusSending => 'Envoi en cours';
	@override String get chatStatusSent => 'Envoyé';
	@override String get chatStatusDelivered => 'Livré';
	@override String get chatStatusSeen => 'Lu';
	@override String get createGroupF2f => 'Créer un groupe en face à face';
	@override String get displayProfile => 'Afficher votre profil';
	@override String get file => 'Fichier';
	@override String get unknownFile => 'Fichier inconnu';
	@override String get fileSize => 'Taille du fichier';
	@override String get forward => 'Transférer';
	@override String get forwardTo => 'Transférer à';
	@override String get forwardToFriend => 'Transférer à un ami';
	@override String forwardedToChats({required Object count}) => 'Transféré à ${count} conversations';
	@override String batchForwardTargetLimit({required Object max}) => 'Sélectionnez au maximum ${max} conversations';
	@override String batchForwardProgress({required Object completed, required Object total}) => 'Transfert ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => 'Transfert terminé : ${success} réussi(s), ${failed} échoué(s)';
	@override String get batchForwardRetryFailed => 'Réessayer uniquement les échecs';
	@override String batchForwardLimitMessages({required Object max}) => 'Transférez au maximum ${max} messages';
	@override String get bundleTitle => 'Historique de discussion';
	@override String bundlePreview({required Object count}) => '[Historique] ${count} messages';
	@override String get great => 'Excellent';
	@override String get groupFile => 'Fichiers du groupe';
	@override String get groupFileImagePreview => 'Aperçu image';
	@override String get groupFileVideoPreview => 'Aperçu vidéo';
	@override String get groupFileAudioPreview => 'Aperçu audio';
	@override String get groupFileMediaPause => 'Pause';
	@override String get groupFileMediaPlay => 'Lire';
	@override String get groupFileUrlMissing => 'Adresse du fichier manquante, ouverture impossible';
	@override String get groupFileUrlInvalid => 'Adresse du fichier invalide';
	@override String get groupFilePreview => 'Aperçu du fichier';
	@override String get groupFileUnnamed => 'Fichier sans nom';
	@override String groupFileCategoryEmpty({required Object category}) => '${category} : aucun fichier';
	@override String get groupFileEmpty => 'Aucun fichier de groupe';
	@override String get groupFileCategoryDoc => 'Document';
	@override String get groupFileCategoryImage => 'Image';
	@override String get groupFileCategoryVideo => 'Vidéo';
	@override String get groupFileCategoryAudio => 'Audio';
	@override String get groupFileCategoryOther => 'Autre';
	@override String get groupChat => 'Conversation de groupe';
	@override String get image => 'Photo';
	@override String get imageMessage => '[Image]';
	@override String get initiateChat => 'Initier une conversation de groupe';
	@override String get exportMyData => 'Exporter mes données';
	@override String get exportDataDesc => 'Exporter vos infos, contacts et historique de discussion';
	@override String get customMessage => 'Message personnalisé';
	@override String get card => 'Carte de visite';
	@override String get messageWasWithdrawn => 'a retiré un message';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param} a retiré un message';
	@override String get offline => 'Hors ligne';
	@override String get online => 'En ligne';
	@override String paramAlreadyExist({required Object param}) => '${param} existe déjà.';
	@override String get pin => 'Épingler';
	@override String get pinned => 'Épinglé';
	@override String get rating => 'Évaluation';
	@override String readAgreeParam({required Object param}) => 'J\'ai lu et accepté ${param}';
	@override String get remindMeLater => 'Me rappeler plus tard.';
	@override String get quickReplyManage => 'Gérer les réponses rapides';
	@override String get quickReplyEmpty => 'Aucune réponse rapide. Touchez en bas à droite pour ajouter';
	@override String get quickReplyDuplicate => 'Contenu déjà existant';
	@override String quickReplyMaxReached({required Object max}) => 'Max. ${max} réponses';
	@override String get quickReplyHint => 'Saisir le contenu...';
	@override String get muteMember => 'Mettre le membre en sourdine';
	@override String get unmuteMember => 'Retirer la mise en sourdine';
	@override String get muted => 'En sourdine';
	@override String mutedFor({required Object label}) => 'Mu : ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} min';
	@override String muteUnitHours({required Object count}) => '${count} h';
	@override String muteUnitDays({required Object count}) => '${count} j';
	@override String get youAreMuted => 'Vous avez été mis en sourdine';
	@override String youAreMutedWithTime({required Object minutes}) => 'Vous êtes en sourdine, encore ${minutes} min.';
	@override String get repliedAt => 'Répondu à';
	@override String get reply => 'Répondre';
	@override String get resendCode => 'Renvoyer le code';
	@override String get revoke => 'Retirer';
	@override String get scanQrCodeBusinessCard => 'Scanner la carte de visite QR';
	@override String get scanQrEntry => 'Scanner le code QR';
	@override String get privateChat => 'Conversation privée';
	@override String get sendFriendRequest => 'Envoyer une demande d’ami';
	@override String get sendMsgRejected => 'Message envoyé mais rejeté par votre interlocuteur.';
	@override String get sendMessage => 'Envoyer un message';
	@override String get sendTo => 'Envoyer à';
	@override String get send => _root.common.buttonSend;
	@override String get sending => 'Envoi en cours...';
	@override String get socialProfile => 'Profil social';
	@override String get sureOpenTheFile => 'Confirmer l\'ouverture du fichier ?';
	@override String get titleMessage => 'Messages';
	@override String get unpin => 'Désépingler';
	@override String get userData => 'Données utilisateur';
	@override String get video => 'Vidéo';
	@override String get videoMessage => '[Vidéo]';
	@override String get viewAttachments => 'Voir les pièces jointes.';
	@override String get viewLargeImage => 'Voir en grand';
	@override String get voice => 'Vocal';
	@override String get voiceMessage => 'Message vocal';
	@override String get youWithdrewAMessage => 'Vous avez révoqué un message.';
	@override String get formatCheck => 'Vérification du format';
	@override String get featureRequest => 'Demande de fonctionnalité';
	@override String get chatResend => 'Renvoyer';
	@override String get profileExportProfile => 'Exporter le profil';
	@override String get momentsSend => 'Envoyer';
	@override String get loginExpiredMessage => 'Connexion expirée. Veuillez vous reconnecter.';
	@override String get customImage => 'Image personnalisée';
	@override String get burnAfterReading => 'Détruire après lecture';
	@override String get goodReadability => 'Bonne lisibilité';
	@override String get profileCompleteness => 'Exhaustivité du profil';
	@override String get tagStatistics => 'Statistiques des étiquettes';
	@override String get unsupportedMessageType => 'Type de message non pris en charge.';
	@override String get passwordMismatch => 'Les mots de passe ne correspondent pas.';
	@override String get pleaseTryAgainLater => 'Réessayez plus tard.';
	@override String get historyUnavailable => 'Historique des messages temporairement indisponible';
	@override String get historyUnavailableHint => 'L\'archive d\'historique côté serveur est désactivée ou indisponible. Touchez Réessayer pour resynchroniser';
	@override String get momentsRecordVideo => 'Filmer une vidéo';
	@override String get momentsVisibilityPrivate => 'Privé';
	@override String get momentsMediaTooManyImages => '9 images maximum';
	@override String get momentsMediaTooManyVideos => '1 vidéo maximum';
	@override String get momentsMediaMixedImageAndVideo => 'Images et vidéo impossibles ensemble';
	@override String get momentsReplyPrefix => 'Répondre @';
	@override String get momentsReplySeparator => '：';
	@override String get momentsReplyingTo => 'Réponse à @{name}';
	@override String get sendNewMessage => 'Envoyer un nouveau message';
	@override String get markRead => 'Marquer comme lu';
	@override String get markUnread => 'Marquer comme non lu';
	@override String get manualPendingBadge => 'À traiter';
	@override String get cancelManualPending => 'Annuler « à traiter »';
	@override String get manualPendingOff => 'Non à traiter';
	@override String manualPendingConflict({required Object param}) => 'État actuel du serveur : ${param}';
	@override String get pleaseEnterSignature => 'Saisissez votre signature';
	@override String get exportProfile => 'Exporter le profil';
	@override String get setSignature => 'Définir la signature';
	@override String get setAvatar => 'Définir l\'avatar';
	@override String fastForward({required Object seconds}) => 'Avance rapide de ${seconds} secondes';
	@override String get messageId => 'ID du message';
	@override String get chatType => 'Type de conversation';
	@override String get deletingMessage => 'Suppression en cours...';
	@override String get deletingLocalMessage => 'Suppression du message local en cours...';
	@override String get quickReplyReceived => 'Reçu';
	@override String get quickReplyThanks => 'Merci';
	@override String get quickReplyWait => 'Un instant';
	@override String groupCategoryGroupCount({required Object count}) => '${count} groupes';
	@override String get groupAlbumCreateTitle => 'Créer un album de groupe';
	@override String get groupAlbumCreated => 'Album créé';
	@override String get profileCompleted => 'Profil complet !';
	@override String profileProgress({required Object percent}) => '${percent}% complet';
	@override String createdAtLabel({required Object time}) => 'Créé : ${time}';
	@override String expiredAtLabel({required Object time}) => 'Expire : ${time}';
	@override String get myReceivedTab => 'Reçues';
	@override String orderStatusLabel({required Object status}) => 'Statut : ${status}';
	@override String orderCreatedAtLabel({required Object time}) => 'Créé : ${time}';
	@override String orderPaymentAtLabel({required Object time}) => 'Payé : ${time}';
	@override String get orderStatusPending => 'À payer';
	@override String get orderStatusPaid => 'Payée';
	@override String get orderStatusRefunded => 'Remboursée';
	@override String get orderStatusExpired => 'Expirée';
	@override String get defaultFileName => 'Fichier';
	@override String get fileUrlInvalid => 'Lien du fichier invalide';
	@override String get e2eeStatusAvailable => 'Disponible';
	@override String get e2eeGenerateNewKey => 'Générer une nouvelle clé';
	@override String get e2eeGenerateNewKeyDesc => 'Créer une nouvelle paire de clés E2EE (anciens messages indéchiffrables)';
	@override String get e2eeActivated => 'Actif';
	@override String get e2eeCreatedAtLabel => 'Créée le';
	@override String get e2eeGeneratingKey => 'Génération de la clé, patientez...';
	@override String get e2eeNewKeyGenerated => 'Nouvelle paire de clés E2EE créée !';
	@override String get webFeatureMultiDevice => 'Multi-appareils';
	@override String get webFeatureMultiDeviceDesc => 'Basculez entre mobile et PC, synchronisation en temps réel';
	@override String get webFeatureE2EE => 'E2EE';
	@override String get webFeatureE2EEDesc => 'Tous les messages chiffrés de bout en bout pour votre vie privée';
	@override String get webFeatureFileTransfer => 'Transfert de fichiers';
	@override String get webFeatureFileTransferDesc => 'Glissez-déposez vos fichiers, tous formats';
	@override String get webQRStatusWaiting => 'Ouvrir ImBoy > Messages > Scanner en haut à droite';
	@override String get webQRStatusScanned => 'Sur le mobile, appuyez sur « Connexion »';
	@override String get webQRStatusVerifying => 'Vérification...';
	@override String get webQRStatusExpired => 'Actualisez et rescannez';
	@override String get e2eeErrInvalidFormat => 'Format de message invalide, échec du chiffrement';
	@override String get e2eeRecreatingKey => 'Recréation de la clé...';
	@override String get e2eeKeyRecreated => 'Clé recréée';
	@override String get e2eeRecoveryNewDeviceTitle => 'Nouvel appareil détecté';
	@override String get e2eeRecoveryNewDeviceBody => 'Pour protéger vos messages, une nouvelle clé de chiffrement de bout en bout a été générée sur cet appareil.\nLes anciens messages ont été chiffrés avec la clé de l\'ancien appareil et ne seront visibles qu\'après restauration de la clé. Vous pouvez la restaurer via « Importer une sauvegarde locale ».';
	@override String get e2eeRecoveryDecryptFailedTitle => 'Message indéchiffrable';
	@override String get e2eeRecoveryDecryptFailedBody => 'Ce message est chiffré avec la clé d\'un autre appareil.\n\nSi vous avez changé d\'appareil ou réinstallé l\'app, restaurez la clé pour lire les anciens messages.';
	@override String get e2eeRecoveryLater => 'Plus tard';
	@override String get e2eeRecoveryGoRecover => 'Restaurer';
	@override String get e2eeRecoveryBannerText => 'Anciens messages chiffrés détectés. Restaurez la clé pour les afficher. Touchez pour restaurer.';
	@override String get liveRoomCreateTitle => 'Créer un live';
	@override String get liveRoomCreating => 'Création...';
	@override String get liveRoomWatch => 'Regarder';
	@override String get switchToVoiceInput => 'Passer à la saisie vocale';
	@override String get switchToKeyboardInput => 'Passer à la saisie clavier';
	@override String get extraItems => 'Suppléments';
	@override String get messageInputHint => 'Écrire un message...';
	@override String get invalidMessageType => '[Message non pris en charge]';
	@override String get alipayLoginInterrupted => 'La connexion via Alipay a été interrompue par le système. Veuillez réessayer';
	@override String get burnReadBadge => 'Éphémère';
	@override String get convertToText => 'Convertir en texte';
	@override String get releaseConvertToText => 'Relâchez pour convertir en texte';
	@override String get voiceReleaseCancel => 'Relâchez pour annuler';
	@override String get voiceReleaseCancelSend => 'Relâchez pour annuler l\'envoi';
	@override String get voiceSlideHint => 'Glissez vers le haut : annuler / convertir en texte';
	@override String get encryptedMessagePlaceholder => '[Message chiffré]';
	@override String get e2eeDecryptStoreUnavailable => 'Le stockage chiffré est temporairement inaccessible ; ce message n\'a pas pu être déchiffré. Veuillez redémarrer l\'application et réessayer';
	@override String get invalidMessagePlaceholder => '[Message invalide]';
	@override String get videoCallPlaceholder => '[Appel vidéo]';
	@override String get voiceCallPlaceholder => '[Appel audio]';
	@override String get notFriendCannotSend => 'Pas amis, impossible d\'envoyer';
	@override late final _Translations$chat$inbox$fr_FR inbox = _Translations$chat$inbox$fr_FR._(_root);
	@override String get multiSelect => 'Sélectionner';
	@override String multiSelectCount({required Object count}) => '${count} sélectionnés';
	@override String multiSelectLimit({required Object count}) => 'Vous pouvez sélectionner jusqu\'à ${count} messages';
	@override String get multiSelectUnavailable => 'Ce message ne peut pas être sélectionné';
	@override String get multiSelectCancel => 'Annuler';
	@override String get multiSelectDeselectAll => 'Tout désélectionner';
	@override String get multiSelectForwardEach => 'Transférer séparément';
	@override String get multiSelectForwardBundle => 'Transférer ensemble';
	@override String get multiSelectExport => 'Exporter';
	@override String get exportE2eeConfirmTitle => 'Exporter la conversation chiffrée';
	@override String get exportE2eeConfirmBody => 'Le contenu exporté quittera l\'environnement chiffré. Toute personne obtenant le fichier pourra le lire.';
	@override String get exportConfirmOk => 'Exporter quand même';
	@override String get exportConfirmCancel => 'Annuler';
	@override String get exportShared => 'Partagé';
	@override String get exportFailed => 'Échec de l\'export';
	@override String get exportNothingToExport => 'Aucun message à exporter';
	@override String get exportPlaceholderImage => '[Image]';
	@override String get exportPlaceholderVoice => '[Message vocal]';
	@override String get exportPlaceholderVideo => '[Vidéo]';
	@override String get exportPlaceholderFile => '[Fichier]';
	@override String get exportPlaceholderLocation => '[Position]';
	@override String get exportPlaceholderExpression => '[Sticker]';
	@override String get exportPlaceholderMessage => '[Message]';
	@override String get exportLabelConversation => 'Conversation';
	@override String get exportLabelExportedAt => 'Exporté le';
	@override String get exportLabelCount => 'Nombre';
	@override String get exportHtmlTitle => 'Historique de chat IMBoy';
	@override String get exportHtmlLang => 'fr-FR';
	@override String get unknownSender => 'Expéditeur inconnu';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds} s';
	@override String get bundleInvalidOrEmpty => 'Historique invalide ou vide';
	@override String bundleForwardedBy({required Object name}) => 'Transféré par ${name}';
	@override String get retrySubmitted => 'Nouvel envoi demandé. En attente de confirmation.';
	@override String get retryAwaitingConfirmation => 'Envoi non confirmé pour le moment. Ne renvoyez pas le message.';
	@override String get chatStatusOutcomeUnknown => 'Tentative refusée ; résultat de livraison non confirmé';
	@override String get e2eeMsgBeforeDevice => 'Ce message a été envoyé avant l\'ajout de cet appareil et ne peut pas y être affiché';
	@override String get e2eeMsgBeforeDeviceTapHint => 'Ce message a été chiffré sans cet appareil (p. ex. historique antérieur au changement d\'appareil) et ne peut pas être déchiffré ici ; les nouveaux messages envoyés et reçus sur cet appareil ne sont pas affectés';
}

// Path: common
class _Translations$common$fr_FR extends Translations$common$zh_CN {
	_Translations$common$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get about => 'À propos';
	@override String get aboutApp => 'À propos de l\'application';
	@override String get accept => 'Accepter';
	@override String get acceptFriendRequest => 'Accepter la demande d\'ami';
	@override String get addFriend => 'Ajouter un ami';
	@override String get dataNotFound => 'Les données de cette page sont introuvables ou ont expiré';
	@override String get smallChange => 'Monnaie';
	@override String get addTag => 'Ajouter une étiquette';
	@override String get addToContacts => 'Ajouter aux contacts';
	@override String get addToDenylist => 'Ajouter à la liste de blocage';
	@override String get added => 'Ajouté';
	@override String get addedToDenylistTips => 'Ajouté à la liste de blocage. Vous ne recevrez plus de messages de cet utilisateur.';
	@override String get all => 'Tout';
	@override String get allTime => 'Toutes les périodes';
	@override String get allTypes => 'Tous les types';
	@override String get allowSearchMe => 'Autoriser la recherche de mon compte';
	@override String get allowedBeSearched => 'Nouveaux inscrits récents permettant d\'être recherchés';
	@override String get appSizeTips => 'Contient les fichiers nécessaires au fonctionnement de l\'application, y compris les fichiers APK, les sorties du compilateur optimisées et les bibliothèques natives décompressées.';
	@override String get applyAddFriend => 'Demander en ami';
	@override String get awaitingVerification => 'En attente de vérification';
	@override String get buttonAccomplish => 'Terminé';
	@override String get buttonAdd => 'Ajouter';
	@override String get buttonBack => 'Retour';
	@override String get bindMobileAndEmailTips => 'Liez votre numéro de téléphone et votre adresse e-mail pour renforcer la sécurité de votre compte.';
	@override String get bindNow => 'Associer maintenant';
	@override String get buttonCancel => 'Annuler';
	@override String get buttonCreate => 'Créer';
	@override String get phoneInputHint => 'Numéro de téléphone';
	@override String get buttonMore => 'Plus';
	@override String get buttonRefresh => 'Actualiser';
	@override String get buttonClose => 'Fermer';
	@override String get buttonConfirm => 'Confirmer';
	@override String get buttonContinue => 'Continuer';
	@override String get buttonGotIt => 'Compris';
	@override String get buttonCopy => 'Copier';
	@override String get buttonDelete => 'Supprimer';
	@override String get buttonLogout => 'Se déconnecter';
	@override String get buttonOk => 'OK';
	@override String get buttonRetry => 'Réessayer';
	@override String get buttonSave => 'Enregistrer';
	@override String get buttonSelectFromAlbum => 'Sélectionner depuis l\'album';
	@override String get buttonSend => 'Envoyer';
	@override String get buttonTakingPictures => 'Prendre une photo';
	@override String get cacheTips => 'Le cache est constitué de données temporaires générées lors de l\'utilisation de l\'application. Le nettoyage du cache n\'affectera pas votre utilisation normale.';
	@override String get callDuration => 'Durée de l\'appel';
	@override String get callEnded => 'Appel terminé';
	@override String get calling => 'Appel en cours';
	@override String get returnToCall => 'Revenir à l\'appel en cours';
	@override String get callInProgressHint => 'Un appel est déjà en cours';
	@override String get networkUnstable => 'Réseau instable';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => 'Succès';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'Réinitialiser';
	@override String get clear => 'Vider';
	@override String saveTag({required Object count}) => 'Enregistrer l\'étiquette (${count})';
	@override String get cancelLogoutBody => 'Ce compte est en période de rétractation. Si vous vous connectez avec succès, cela sera considéré comme une annulation du processus de suppression. Pour continuer la suppression, ne vous connectez pas à IMBoy dans les 15 jours suivant la soumission de la demande de suppression.';
	@override String get cancelLogoutTitle => 'Voulez-vous mettre fin au processus de suppression ?';
	@override String get cancelled => 'Annulé';
	@override String get chatSettingBackground => 'Arrière-plan de conversation';
	@override String get chatSettingPinnedSuccess => 'Épinglé avec succès';
	@override String get chatSettingUnpinnedSuccess => 'Désépinglé';
	@override String get chatSettings => 'Paramètres de conversation';
	@override String get chatStatusFailed => 'Échec de l\'envoi';
	@override String get chatErrorInDenylist => 'Vous êtes sur leur liste noire';
	@override String get checkForUpdates => 'Vérifier les mises à jour';
	@override String get clearAll => 'Tout effacer';
	@override String get clearChatRecord => 'Effacer l\'historique de conversation';
	@override String get complaintSuccess => 'Signalement envoyé';
	@override String get complaintFailed => 'Échec du signalement. Réessayez plus tard.';
	@override String get confirmDeleteChatRecord => 'Êtes-vous sûr de vouloir supprimer l\'historique de conversation ?';
	@override String get confirmRecoverSuccess => 'Mot de passe modifié avec succès.';
	@override String get contactSetting => 'Paramètres de contact';
	@override String get contactTags => 'Étiquettes de contacts';
	@override String get contactInfoNotSynced => 'Contacts non synchronisés';
	@override String get continueDownloading => 'Continuer le téléchargement';
	@override String get copy => 'Copier';
	@override String get createGroupF2fConfirmTips => 'Ces amis rejoindront également la conversation de groupe.';
	@override String get createGroupF2fTips => 'Entrez les mêmes quatre chiffres que les amis à côté de vous pour rejoindre la même conversation de groupe.';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => 'Après suppression, impossible de récupérer. Êtes-vous sûr de vouloir supprimer cette collection ?';
	@override String get deleteContact => 'Supprimer le contact';
	@override String get deleteForEveryone => 'Supprimer le message pour tout le monde';
	@override String get deleteForMe => 'Supprimer mon message';
	@override String get deleteTagTips => 'Après suppression de l\'étiquette, les contacts de l\'étiquette ne seront pas supprimés.';
	@override String get deleteThisDevice => 'Supprimer cet appareil';
	@override String get deleteThisDeviceTips => 'Après suppression, une vérification de sécurité sera nécessaire lors de la prochaine connexion sur cet appareil.';
	@override String get denylistNoteDesc => 'Les utilisateurs bloqués ne peuvent pas vous envoyer de messages et ne peuvent pas voir votre activité. Cliquez sur l\'utilisateur pour voir les détails.';
	@override String get denylistNoteTitle => 'Description de la liste de blocage';
	@override String get details => 'Détails';
	@override String get deviceDetails => 'Détails de l\'appareil';
	@override String get downloaded => 'Téléchargé';
	@override String get edit => 'Modifier';
	@override String get editTag => 'Modifier l\'étiquette';
	@override String errorEmptyDirectory({required Object param}) => '${param} est vide.';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} est invalide.';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => 'La longueur de ${param} doit être comprise entre ${min} et ${max}.';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => 'Mot de passe incorrect.';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} est requis.';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'Commentaires et suggestions';
	@override String get feedbackContentRequired => 'Le contenu du commentaire ne peut pas être vide.';
	@override String get feedbackDetails => 'Détails des commentaires et suggestions';
	@override String get feedbackSuccessMsg => 'Nous avons bien reçu vos commentaires et les traiterons dès que possible !';
	@override String get followSystemTips => 'Une fois activé, le mode sombre sera activé ou désactivé en suivant le système.';
	@override String get themeBrowserLocalOnly => 'Les réglages du thème sont enregistrés uniquement dans ce navigateur et ne sont pas synchronisés avec vos autres appareils.';
	@override String get genderUpdateFailed => 'Échec du paramétrage du genre. Réessayez.';
	@override String get groupAnnouncement => 'Annonce de groupe';
	@override String get groupFileUploadSuccess => 'Fichier envoyé';
	@override String get groupFileUploadFailed => 'Échec de l\'envoi. Réessayez plus tard.';
	@override String groupFileUploadRetry({required Object name}) => 'Réessayer l\'envoi de « ${name} »';
	@override String get groupFileDeleteSuccess => 'Fichier supprimé';
	@override String get groupFileDeleteFailed => 'Échec de la suppression. Réessayez plus tard.';
	@override String get groupFileUploadTooltip => 'Envoyer un fichier';
	@override String get groupFileSearch => 'Rechercher dans les fichiers';
	@override String get groupFileReadFailed => 'Lecture du fichier impossible. Réessayez.';
	@override String get groupFileDeleteTitle => 'Supprimer le fichier';
	@override String groupFileDeleteConfirm({required Object name}) => 'Supprimer le fichier « ${name} » ?';
	@override String get groupFileImageLoadFailed => 'Chargement de l\'image impossible';
	@override String get groupFileOpenFailed => 'Impossible d\'ouvrir le lien du fichier';
	@override String get groupFileCategoryAll => 'Tout';
	@override String get groupFileSearchEmpty => 'Aucun fichier correspondant';
	@override String get groupFileAudioLoadFailed => 'Chargement de l\'audio impossible';
	@override String get groupFileAudioLoading => 'Chargement de l\'audio...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'Ce code QR est valide pendant ${days} jours (avant ${date}). Il sera mis à jour lors de la prochaine visite.';
	@override String get helpDocument => 'Document d\'aide';
	@override String incomingCall({required Object param}) => 'Appel entrant de ${param}.';
	@override String get installNow => 'Installer maintenant';
	@override String iosAppIdUnknown({required Object param}) => 'Non disponible sur l\'AppStore ou AppID [${param}] n\'existe pas';
	@override String get koKr => 'Coréen (Corée)';
	@override String get languageSetting => 'Paramètres de langue';
	@override String get lastActiveTips => 'Lorsque l\'appareil est dans un état sécurisé, le temps de connexion sera automatiquement prolongé pour maintenir la réception en temps opportun des messages des amis, et le temps de dernière activité sera mis à jour.';
	@override String get lastSeenJustNow => 'Vient de se connecter';
	@override String get lastSeenLongTimeAgo => 'Connecté il y a longtemps';
	@override String lastSeenMonthsAgo({required Object param}) => 'Connecté il y a ${param} mois.';
	@override String get loadError => 'Échec du chargement. Réessayez.';
	@override String get loadMore => 'Charger plus';
	@override String get loading => 'Chargement';
	@override String get locationMessage => 'Message de localisation';
	@override String get loginDeviceManagementTips => 'Votre compte s\'est connecté sur les appareils suivants. Vous pouvez supprimer des appareils. Après suppression, une vérification de sécurité sera nécessaire lors de la prochaine connexion sur cet appareil.';
	@override String get logoutFailed => 'Échec de la déconnexion';
	@override String get messageCall => 'Envoyer un message';
	@override String get messageContent => 'Contenu du message';
	@override String get messageRevoked => 'Message retiré';
	@override String get quoteMessageNotAvailable => 'Le message cité n\'est pas disponible.';
	@override String get quoteMessageUnavailable => 'Ce message a peut-être expiré ou ne figure pas dans votre historique accessible. Réessayez ou contactez son expéditeur.';
	@override String get quoteMessageAuthorizationUnavailable => 'L’accès à cet ancien message ne peut pas être vérifié actuellement. Réessayez plus tard ou contactez l’administrateur de la conversation.';
	@override String get quoteMessageExpired => 'Le message cité a expiré et ne peut pas être restauré. Demandez à l’expéditeur de confirmer son contenu.';
	@override String get quoteMessageForbidden => 'Vous n’avez pas accès à ce message cité. Contactez l’administrateur de la conversation pour vérifier vos autorisations.';
	@override String get quoteMessageLoadFailed => 'Le message cité n’a pas pu être chargé. Vérifiez votre connexion, puis appuyez à nouveau pour réessayer.';
	@override String get quoteMessageUndecryptable => 'Cet appareil ne peut pas déchiffrer le message cité. Réessayez ou demandez à son expéditeur de le renvoyer.';
	@override String get microphone => 'Micro';
	@override String get microphonePermissionNotObtained => 'Autorisation de microphone non obtenue.';
	@override String get moreInfo => 'Plus d\'informations';
	@override String get nearbyPeopleTips => 'Échangez des coordonnées avec des personnes à proximité et faites de nouveaux amis.';
	@override String get needContinueWorkHard => 'Doit continuer à travailler dur';
	@override String networkErrorWithAction({required Object param}) => '${param} a échoué. Vérifiez votre connexion réseau.';
	@override String get networkException => 'Anomalie de connexion réseau.';
	@override String get errorNetwork => 'Erreur réseau.';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'Anomalie de l\'état du réseau. Nécessite d\'activer le réseau pour afficher les données.';
	@override String get newVersionDetected => 'Nouvelle version détectée';
	@override String newVersionDetectedWithVersion({required Object param}) => 'Nouvelle version détectée ${param}';
	@override String get nextStep => 'Suivant';
	@override String get nicknameEmojiOnlyError => 'Le surnom ne peut pas contenir uniquement des émojis.';
	@override String get nicknameEmptyError => 'Le surnom ne peut pas être vide.';
	@override String get nicknameLengthError => 'La longueur du surnom doit être comprise entre 2 et 24 caractères.';
	@override String get nicknameSensitiveWordError => 'Le surnom contient des mots sensibles. Réessayez.';
	@override String get nicknameUpdateFailed => 'Échec de la modification du surnom. Réessayez.';
	@override String get nicknameWhitespaceError => 'Le surnom ne peut pas contenir uniquement des espaces.';
	@override String get noAvatar => 'Pas d\'avatar';
	@override String get noBarcodeFound => 'Code-barres non trouvé !';
	@override String get noContacts => 'Aucun contact';
	@override String get noConversationMessages => 'Aucun message de conversation.';
	@override String get noData => 'Aucune donnée.';
	@override String get noMembersInCurrentTag => 'Aucun membre dans cette étiquette.';
	@override String get noNewFriends => 'Aucun nouvel ami.';
	@override String get noPermission => 'Aucune autorisation.';
	@override String get noReply => 'Aucune réponse.';
	@override String get noUpdateDescription => 'Aucune description de mise à jour.';
	@override String get notAuthorizedLatLong => 'Vous n\'avez pas autorisé l\'obtention de la longitude et de la latitude.';
	@override String get notLoggedIn => 'Non connecté';
	@override String get notBad => 'Pas mal';
	@override String get notBound => 'Non lié';
	@override String get notFilled => 'Non rempli';
	@override String get notInstallAnyMapApp => 'Vous n\'avez installé aucune application de carte.';
	@override String get notReceiveCoeQ => 'Vous n\'avez pas reçu le code de vérification ?';
	@override String get notSet => 'Non défini';
	@override String get notTurnedLocationService => 'Vous n\'avez pas activé le service de localisation.';
	@override String get nowNewVersion => 'Aucune nouvelle version détectée.';
	@override String get offlineNotification => 'Notification hors ligne';
	@override String get operationFailedAgainLater => 'Opération échouée. Réessayez plus tard.';
	@override String get pauseDownloading => 'Pause du téléchargement';
	@override String get peerNoResponse => 'Pas de réponse de votre interlocuteur...';
	@override String get permissionAcquisitionFailed => 'Échec de l\'obtention de l\'autorisation.';
	@override String get personalCard => 'Carte personnelle';
	@override String get personalInformation => 'Informations personnelles';
	@override String get pinCodeFillTips => 'Remplissez toutes les cases.';
	@override String get profileSettings => 'Paramètres du profil';
	@override String get reEdit => 'Modifier à nouveau';
	@override String get regionSearchHint => 'Rechercher par nom de région.';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => 'Sélection : ${region} (niveau ${level}). Vous pouvez terminer maintenant ou affiner davantage.';
	@override String get releaseFingerCancelSending => 'Relâchez le doigt pour annuler l\'envoi.';
	@override String get removeContactFromTag => 'Supprimer le contact de l\'étiquette.';
	@override String get removeMember => 'Supprimer le membre.';
	@override String get atMentionYouTag => '[@vous] ';
	@override String get atMentionLeftMember => '@membre parti';
	@override String get muteNotifications => 'Notifications en sourdine';
	@override String get muteNotificationsHint => 'Aucune notification, mais les messages non lus restent visibles dans la liste';
	@override String get revokeExpired => 'Plus de 2 minutes, rappel impossible';
	@override String get quickReplyAddTitle => 'Ajouter une réponse rapide';
	@override String get quickReplyEditTitle => 'Modifier la réponse rapide';
	@override String get removeAdmin => 'Retirer le rôle d\'admin';
	@override String get setAdminConfirm => 'Définir ce membre comme administrateur ?';
	@override String get removeAdminConfirm => 'Retirer le rôle d\'administrateur à ce membre ?';
	@override String get unmuteMemberConfirm => 'Retirer la mise en sourdine de ce membre ?';
	@override String get kickMemberConfirm => 'Supprimer ce membre du groupe ?';
	@override String get setAdminSuccess => 'Administrateur défini';
	@override String get setAdminFailed => 'Impossible de définir l\'administrateur';
	@override String get removeAdminSuccess => 'Administrateur retiré';
	@override String get removeAdminFailed => 'Impossible de retirer l\'administrateur';
	@override String get muteMemberSuccess => 'Membre mis en sourdine';
	@override String get muteMemberFailed => 'Échec de la mise en sourdine';
	@override String get unmuteMemberSuccess => 'Mise en sourdine retirée';
	@override String get unmuteMemberFailed => 'Impossible de retirer la mise en sourdine';
	@override String get kickMemberSuccess => 'Membre supprimé';
	@override String get kickMemberFailed => 'Impossible de supprimer le membre';
	@override String get notMuted => 'Non mis en sourdine';
	@override String get muteDuration => 'Durée de la mise en sourdine';
	@override String get muteDuration1hour => '1 heure';
	@override String get muteDuration1day => '1 jour';
	@override String get muteDuration7days => '7 jours';
	@override String get muteDuration5min => '5 min';
	@override String get muteDuration10min => '10 min';
	@override String get muteDuration30min => '30 min';
	@override String get muteDuration30days => '30 j';
	@override String muteUnitSeconds({required Object count}) => '${count} s';
	@override String get throttleWarning => 'Trop d\'actions. Réessayez plus tard.';
	@override String throttleRetryAfter({required Object seconds}) => 'Trop d\'actions. Réessayez dans ${seconds} s.';
	@override String get mutedCannotSend => 'Envoi impossible pendant la sourdine';
	@override String get resetFilters => 'Réinitialiser les filtres';
	@override String get saveQrCode => 'Enregistrer le code QR';
	@override String get saveSuccess => 'Enregistré avec succès.';
	@override String get scanQrcodeAddFriend => 'Scannez le code QR ci-dessus pour m\'ajouter comme ami.';
	@override String get search => 'Rechercher';
	@override String get searchScope => 'Portée de la recherche';
	@override String get searchAll => 'Tous les messages';
	@override String get searchChatContent => 'Rechercher le contenu de la conversation';
	@override String get searchChatRecord => 'Rechercher l\'historique de conversation';
	@override String get searchError => 'Erreur de recherche.';
	@override String get searchHint => 'Entrez des mots-clés pour rechercher des messages.';
	@override String get searchHistory => 'Historique de recherche';
	@override String get searchLocation => 'Rechercher un lieu';
	@override String get searchMessagesHint => 'Rechercher dans la conversation';
	@override String get searchNoFound => 'Aucun résultat de recherche :(';
	@override String get searchNoResults => 'Aucun résultat de recherche.';
	@override String get noSearchHistory => 'Aucun historique de recherche.';
	@override String get searchResults => 'Résultats de recherche';
	@override String get selectAll => 'Tout sélectionner';
	@override String get selectContacts => 'Sélectionner des contacts.';
	@override String get selectedRegion => 'Région sélectionnée.';
	@override String get sendMsgNotFriendTips => 'Votre interlocuteur a activé la vérification des amis. Vous n\'êtes pas encore ami avec lui/elle. Veuillez d\'abord envoyer une demande de vérification d\'ami. Une fois la vérification réussie, vous pourrez chatter.';
	@override String get share => 'Partager';
	@override String get slideUpCancelSending => 'Faites glisser vers le haut pour annuler l\'envoi.';
	@override String get storagePermissionNotObtained => 'Autorisation de stockage non obtenue.';
	@override String get submittedAt => 'Soumis à';
	@override String get sureDeleteData => 'Confirmer la suppression ? Cette action est irréversible.';
	@override String get sureDeleteGroupChatRecord => 'Confirmer la suppression de l\'historique de conversation du groupe ?';
	@override String get switchEnvironment => 'Changer d\'environnement';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Il y a ${n} jour',
		other: 'Il y a ${n} jours',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Il y a ${n} heure',
		other: 'Il y a ${n} heures',
	);
	@override String get timeJustNow => 'À l\'instant';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n,
		one: 'Il y a ${n} minute',
		other: 'Il y a ${n} minutes',
	);
	@override String get tipConnectDesc => 'Pas de réseau';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => 'Supprimer le contact "${param}" et supprimer simultanément l\'historique de conversation avec ce contact.';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'Occupe ${param1}% de l\'espace de stockage de l\'appareil (${param2}).';
	@override String get tipDraft => 'Brouillon';
	@override String get tipFailed => 'Opération échouée !';
	@override String get tipSuccess => 'Opération réussie !';
	@override String get tipTips => 'Conseils';
	@override String get titleContact => 'Contacts';
	@override String get today => 'Aujourd\'hui';
	@override String get unknown => 'Inconnu';
	@override String get unknownMessage => 'Message inconnu.';
	@override String get updateLog => 'Journal des mises à jour';
	@override String get updateNow => 'Mettre à jour maintenant';
	@override String get uploading => 'Téléversement en cours';
	@override String get uploadSuccess => 'Téléversé';
	@override String get uploadFailed => 'Échec du téléversement';
	@override String get userDataTips => 'Contient les fichiers nécessaires au fonctionnement de l\'application, ainsi que tous les enregistrements de données tels que les messages de conversation et les relations d\'amis.';
	@override String get userDisabledOrDeleted => 'Utilisateur désactivé ou supprimé.';
	@override String get userNotExist => 'L\'utilisateur n\'existe pas.';
	@override String get version => 'Version';
	@override String get videoCall => 'Appel vidéo';
	@override String get viewAllGroupMember => 'Voir tous les membres du groupe.';
	@override String get voiceCall => 'Appel vocal';
	@override String get groupCall => 'Appel de groupe';
	@override String get callDisconnected => 'Appel déconnecté';
	@override String get connecting => 'Connexion…';
	@override String get voiceInputNotImplemented => 'Fonction de saisie vocale non implémentée.';
	@override String get waitingDownload => 'En attente de téléchargement';
	@override String get waitingPeerAccept => 'En attente de l\'acceptation de votre interlocuteur...';
	@override String get warning => 'Attention :';
	@override String get webpageLoading => 'Chargement de la page web...';
	@override String get yesterday => 'Hier';
	@override String get confirmRemoveFromDenylist => 'Confirmer la suppression de cet utilisateur de la liste de blocage ?';
	@override String get buttonRemove => 'Retirer';
	@override String get removedFromDenylist => 'Retiré de la liste de blocage.';
	@override String get newEmailAddress => 'Nouvelle adresse e-mail';
	@override String get emailAddress => 'Adresse e-mail';
	@override String get enterEmailAddress => 'Entrez l’adresse e-mail';
	@override String get getVerificationCode => 'Obtenir le code de vérification';
	@override String get confirmChange => 'Confirmer le changement';
	@override String get verificationCodeSentToEmail => 'Le code de vérification sera envoyé à cet e-mail. Veuillez terminer la vérification dans le délai valide.';
	@override String get verificationCodeSentToMobile => 'Le code de vérification sera envoyé à ce téléphone. Veuillez terminer la vérification dans le délai valide.';
	@override String get sendFailed => 'Échec de l\'envoi.';
	@override String get forceOffline => 'Déconnecter';
	@override String get forceDeviceOffline => 'Forcer cet appareil à se déconnecter';
	@override String get forceDeviceOfflineConfirm => 'Une commande de déconnexion sera envoyée à cet appareil. Confirmer pour continuer ?';
	@override String get confirmForceOffline => 'Confirmer la déconnexion';
	@override String get forceOfflineCommandSent => 'Commande de déconnexion envoyée.';
	@override String get feedbackSlogan => 'Vos suggestions sont notre motivation pour nous améliorer.';
	@override String get newFeedback => 'Nouveau commentaire';
	@override String get feedbackHistory => 'Historique des commentaires';
	@override String get confirmDelete => 'Confirmer la suppression';
	@override String get verificationCode => 'Code de vérification';
	@override String get feedbackContent => 'Contenu du commentaire';
	@override String get officialReply => 'Réponse officielle';
	@override String get setPasswordSecurityTips => 'Pour améliorer la sécurité du compte et empêcher l\'impossibilité de se connecter en cas d\'impossibilité d\'obtenir le code de vérification, veuillez définir un mot de passe de connexion.';
	@override String get locationHidden => 'Votre emplacement a été masqué.';
	@override String get locationVisible => 'Votre emplacement a été affiché.';
	@override String get noNearbyPeople => 'Aucune personne à proximité pour le moment.';
	@override String get clickSearchButtonToFind => 'Cliquez sur le bouton de recherche ci-dessus pour trouver des personnes à proximité.';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => 'Fonctionnalité en développement...';
	@override String get addedToDenylist => 'Ajouté à la liste de blocage.';
	@override String get groupAnnouncementPublish => 'Publier une annonce';
	@override String get pleaseEnterAnnouncementContent => 'Entrez le contenu de l\'annonce.';
	@override String get selectExpirationDateOptional => 'Sélectionner la date d\'expiration (facultatif)';
	@override String get groupAnnouncementDeleteConfirm => 'Confirmer la suppression de cette annonce ?';
	@override String get groupAnnouncementDelete => 'Supprimer';
	@override String get groupAnnouncementLoadFailed => 'Chargement de l\'annonce impossible. Réessayez plus tard.';
	@override String get groupAnnouncementPublishFailed => 'Publication de l\'annonce impossible';
	@override String get groupAnnouncementPublishSuccess => 'Annonce publiée';
	@override String get groupAnnouncementDeleteFailed => 'Suppression de l\'annonce impossible';
	@override String get groupAnnouncementDeleteSuccess => 'Annonce supprimée';
	@override String get privacyClearChatHistory => 'Effacer l\'historique de conversation';
	@override String get privacyClearChatHistoryConfirm => 'Confirmer l\'effacement de tout l\'historique de conversation ? Cette action est irréversible.';
	@override String get privacyLogoutAccountConfirm => 'Confirmer la suppression du compte ? Cette action supprimera définitivement votre compte et toutes vos données, et ne peut pas être annulée.';
	@override String get privacySettings => 'Paramètres de confidentialité';
	@override String get searchSettings => 'Paramètres de recherche';
	@override String get allowSearchByAccount => 'Autoriser la recherche par compte';
	@override String get allowSearchByAccountDesc => 'D\'autres utilisateurs peuvent vous trouver via votre compte.';
	@override String get allowAddByPhone => 'Autoriser l\'ajout par téléphone';
	@override String get allowAddByPhoneDesc => 'D\'autres utilisateurs peuvent vous ajouter comme ami via votre numéro de téléphone.';
	@override String get allowAddByQR => 'Autoriser l\'ajout par code QR';
	@override String get allowAddByQRDesc => 'D\'autres utilisateurs peuvent vous ajouter comme ami en scannant votre code QR.';
	@override String get statusSettings => 'Paramètres de statut';
	@override String get showOnlineStatus => 'Afficher le statut en ligne';
	@override String get showOnlineStatusDesc => 'Lorsqu\'il est désactivé, vos amis ne peuvent pas voir votre statut en ligne ni l\'heure de votre dernière connexion ; la distribution des messages n\'est pas affectée';
	@override String get allowNearbyVisible => 'Visible pour les personnes à proximité';
	@override String get dataSettings => 'Paramètres des données';
	@override String get clearChatRecords => 'Effacer les enregistrements de conversation';
	@override String get clearChatRecordsDesc => 'Effacer tous les enregistrements de conversation. Cette action est irréversible.';
	@override String get deleteAccountAction => 'Supprimer le compte';
	@override String get deleteAccountActionDesc => 'Supprimer définitivement le compte et toutes les données. Cette action est irréversible.';
	@override String get chatHistoryCleared => 'Historique de conversation effacé.';
	@override String get chatDeleteMessage => 'Supprimer le message';
	@override String get chatCopy => 'Copier';
	@override String get chatSaveImage => 'Enregistrer l\'image';
	@override String get chatDeleteLocalOnly => 'Supprimer uniquement localement';
	@override String get chatDeleteFailed => 'Échec de la suppression.';
	@override String get chatNetworkErrorDeleteLocal => 'Échec de la connexion réseau. Supprimer uniquement le message local ?';
	@override String get chatDeleteConfirm => 'Confirmer la suppression de ce message ? Cette action ne peut pas être annulée.';
	@override String get chatDeleteOnlyLocal => 'Supprimer uniquement pour vous. Toujours visible pour les autres.';
	@override String get chatDeleteAll => 'Supprimer pour tout le monde. Impossible à annuler.';
	@override String get chatInitFailed => 'Échec de l\'initialisation de la conversation.';
	@override String get cameraShootFailed => 'Échec de la prise de photo.';
	@override String get cameraCapture => 'Appareil photo';
	@override String get cameraModePhoto => 'Photo';
	@override String get cameraModeVideo => 'Vidéo';
	@override String get cameraRetake => 'Reprendre';
	@override String get cameraUse => 'Utiliser';
	@override String get cameraNoDevice => 'Aucun appareil disponible';
	@override String get avatarEditAvatar => 'Modifier l\'avatar';
	@override String get backgroundUseCustomColor => 'Utiliser une couleur personnalisée';
	@override String get backgroundOnlySolidColor => 'S\'applique uniquement aux arrière-plans de couleur unie.';
	@override String get backgroundSelectColor => 'Sélectionner la couleur.';
	@override String get profileShareProfile => 'Partager le profil';
	@override String get tagClearAllConfirm => 'Confirmer l\'effacement de toutes les étiquettes ?';
	@override String get tagClearAll => 'Confirmer l\'effacement';
	@override String get audioPlayFailed => 'Échec de la lecture.';
	@override String forcedOfflineByDevice({required Object device}) => 'Vous avez été déconnecté de force par l\'appareil [${device}].';
	@override String get loadingTagDataFailed => 'Échec du chargement des données des étiquettes.';
	@override String get pleaseEnterContent => 'Entrez le contenu.';
	@override String get comingSoon => 'Bientôt disponible.';
	@override String get backgroundTransparency => 'Transparence de l\'arrière-plan';
	@override String get defaultBackground => 'Arrière-plan par défaut';
	@override String get solidColorBackground => 'Arrière-plan de couleur unie';
	@override String get selectImageFailed => 'Échec de la sélection de l\'image.';
	@override String get locationSelectNotImplemented => 'Fonction de sélection d\'emplacement non implémentée.';
	@override String get selectLocationFailed => 'Échec de la sélection de l\'emplacement.';
	@override String get sendCardNotImplemented => 'Fonction d\'envoi de carte non implémentée.';
	@override String get voiceSendFailed => 'Échec de l\'envoi du message vocal.';
	@override String get featureNotImplemented => 'Fonctionnalité non implémentée.';
	@override String get sendCollectionNotImplemented => 'Fonction d\'envoi de collection non implémentée.';
	@override String get fileOpenNotImplemented => 'Fonction d\'ouverture de fichier non implémentée.';
	@override String get fileShareNotImplemented => 'Fonction de partage de fichier non implémentée.';
	@override String get retrySuccess => 'Nouvelle tentative réussie.';
	@override String get deleteSuccess => 'Suppression réussie.';
	@override String get localDeleteSuccess => 'Suppression locale réussie.';
	@override String get localDeleteFailed => 'Échec de la suppression locale.';
	@override String get revokeSuccess => 'Révocation réussie.';
	@override String get editContentCannotBeEmpty => 'Le contenu de l\'édition ne peut pas être vide.';
	@override String get editSuccess => 'Édition réussie.';
	@override String get enabled => 'Activé';
	@override String get disabled => 'Désactivé';
	@override String get fontSizeSettingUpdated => 'Paramètre de taille de police mis à jour.';
	@override String get fontSizeSetting => 'Paramètre de taille de police';
	@override String get fontTooSmallMayAffect => 'La police est trop petite et peut affecter la lecture.';
	@override String get dragSliderAdjustFontSize => 'Faire glisser le curseur pour ajuster la taille de la police.';
	@override String get personalInfo => 'Informations personnelles';
	@override String get nicknameNotSet => 'Surnom non défini';
	@override String get basicInfo => 'Informations de base';
	@override String get contactInfo => 'Coordonnées';
	@override String get editTags => 'Modifier les étiquettes';
	@override String get quickActions => 'Actions rapides';
	@override String get noNewFriendRequests => 'Aucune nouvelle demande d\'ami pour le moment.';
	@override String get pleaseEnterVerificationMessage => 'Entrez le message de vérification.';
	@override String get unknownRegion => 'Région inconnue.';
	@override String get noCommonGroups => 'Aucun groupe en commun.';
	@override String get noMoreInfo => 'Aucune autre information.';
	@override String get verificationMessage => 'Message de vérification';
	@override String burnEnabledMessage({required Object duration}) => 'Après activation : Les messages seront automatiquement détruits ${duration} après avoir été lus';
	@override String get burnDisabledMessage => 'Après désactivation : Les messages ne seront pas automatiquement détruits';
	@override String get noGroupAnnouncement => 'Aucune annonce de groupe.';
	@override String get featureComingSoon => 'Fonctionnalité bientôt disponible.';
	@override String get understood => 'Compris';
	@override String get noProblem => 'Aucun problème';
	@override String get onMyWay => 'J\'arrive';
	@override String get operationOptions => 'Options';
	@override String get copyTextContent => 'Copier le contenu du texte';
	@override String get shareWithOtherFriends => 'Partager avec d\'autres amis';
	@override String get addTagsToFavorites => 'Ajouter des étiquettes aux favoris';
	@override String get addRemarkToFavorites => 'Ajouter une remarque aux favoris';
	@override String get deleteThisCollection => 'Supprimer cette collection';
	@override String get changeSuccess => 'Modifié avec succès.';
	@override String get lengthOk => 'Longueur correcte';
	@override String get confirmNewPassword => 'Confirmer le nouveau mot de passe';
	@override String get validationPassed => 'Validation réussie.';
	@override String get momentsContentHint => 'Écrire quelque chose...';
	@override String get momentsAddMedia => 'Ajouter un média';
	@override String get momentsAllowUidsLabel => 'UIDs autorisés (séparés par virgule)';
	@override String get momentsNoData => 'Aucun moment';
	@override String get momentsDeleteConfirm => 'Supprimer ce moment ?';
	@override String get momentsDeleteCommentConfirm => 'Supprimer ce commentaire ?';
	@override String get momentsNotFound => 'Moment introuvable ou accès refusé';
	@override String get momentsContentOrMediaRequired => 'Renseignez du contenu ou un média';
	@override String get momentsPublishFailed => 'Échec de la publication';
	@override String get momentsAllowComment => 'Autoriser les commentaires';
	@override String get momentsNoComments => 'Aucun commentaire';
	@override String get momentsCommentFailed => 'Échec du commentaire. Réessayez plus tard.';
	@override String get momentsDeleteFailed => 'Échec de la suppression. Réessayez plus tard.';
	@override String get momentsReportSubmitted => 'Signalement envoyé';
	@override String get momentsReportFailed => 'Échec du signalement. Réessayez plus tard.';
	@override String get momentReportReasonSpam => 'Spam ou publicité';
	@override String get momentReportReasonHarassment => 'Harcèlement';
	@override String get momentReportReasonPorn => 'Contenu pornographique';
	@override String get momentReportReasonFraud => 'Fraude ou arnaque';
	@override String get momentReportReasonInfringement => 'Violation de droits';
	@override String get momentReportReasonOther => 'Autre';
	@override String get momentReportReasonPrompt => 'Sélectionner un motif';
	@override String get momentsLoadMoreComments => 'Charger plus de commentaires';
	@override String get momentsUploadFailed => 'Échec de l\'envoi du média. Réessayez plus tard.';
	@override String get saveFailed => 'Échec de l\'enregistrement.';
	@override String get confirm => 'Confirmer';
	@override String get success => 'Succès';
	@override String get personalDisplay => 'Affichage personnel';
	@override String get personalSignature => 'Signature personnelle';
	@override String get personalBackground => 'Arrière-plan personnel';
	@override String get expression => 'Emoji';
	@override String get extendedInfo => 'Informations étendues';
	@override String get profession => 'Profession';
	@override String get shareFailed => 'Échec du partage';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => 'Profil exporté au format ${param} et copié dans le presse-papiers';
	@override String get setRegion => 'Définir la région';
	@override String get deleteOperationAbnormal => 'Opération de suppression échouée. Veuillez réessayer.';
	@override String get revoking => 'Révocation en cours...';
	@override String get editing => 'Modification en cours...';
	@override String get messageIdCannotBeEmpty => 'L\'ID du message est vide. Impossible d\'effectuer l\'opération.';
	@override String get startRevokeMessageFlow => 'Démarrage du flux de révocation de message.';
	@override String get revokeMessageTracking => 'Suivi de la révocation de message.';
	@override String get useNewActionMechanism => 'Utilisation du nouveau mécanisme d\'action.';
	@override String get revokeMessageSendResult => 'Résultat de l\'envoi du message de révocation.';
	@override String get revokeRequestSendComplete => 'Demande de révocation envoyée.';
	@override String get revokeFailed => 'Échec de la révocation.';
	@override String get revokeMessageException => 'Exception lors de la révocation du message.';
	@override String get revokeOperationAbnormal => 'Opération de révocation anormale.';
	@override String get startEditMessageFlow => 'Démarrage du flux d\'édition de message.';
	@override String get editMessageTracking => 'Suivi de l\'édition de message.';
	@override String get newContent => 'Nouveau contenu';
	@override String get editMessageSendResult => 'Résultat de l\'envoi du message modifié.';
	@override String get editRequestSendComplete => 'Demande d\'édition envoyée.';
	@override String get editFailed => 'Échec de l\'édition.';
	@override String get editMessageException => 'Exception lors de l\'édition du message.';
	@override String get editOperationAbnormal => 'Opération d\'édition anormale.';
	@override String get error => 'Erreur';
	@override String get cannotOpenWebpage => 'Impossible d\'ouvrir la page web.';
	@override String get selectImageFailedWithError => 'Échec de la sélection de l\'image.';
	@override String get reactionAdded => 'Réaction ajoutée.';
	@override String get reactionCancelled => 'Réaction annulée.';
	@override String get retryFailedPleaseCheckNetwork => 'La tentative a échoué. Vérifiez votre connexion réseau.';
	@override String get retryAbnormal => 'Nouvelle tentative anormale.';
	@override String get deleteFailedPleaseTryAgain => 'Échec de la suppression. Réessayez.';
	@override String get deleteFailedPleaseCheckNetwork => 'La suppression a échoué. Vérifiez votre connexion réseau.';
	@override String get seconds => 'secondes';
	@override String get settingFailedPleaseTryAgain => 'Échec du paramétrage. Réessayez.';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => 'Suppression partielle réussie : ${success} réussi, ${fail} échoué.';
	@override String get recordingCancelled => 'Enregistrement annulé.';
	@override String get pullOfflineMessagesFailed => 'Échec de la récupération des messages hors ligne.';
	@override String get pullOfflineMessagesAbnormal => 'Récupération des messages hors ligne anormale.';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'La demande de déconnexion a échoué. Vérifiez votre connexion réseau.';
	@override String get permissionOnlySupportAndroidAndIos => 'Permission uniquement prise en charge sur Android et iOS.';
	@override String get retryingSend => 'Nouvelle tentative d\'envoi en cours...';
	@override String get quickReplyOk => 'D\'accord';
	@override String get quickReplyOkThanks => 'D\'accord, merci';
	@override String get noDetailedInfo => 'Cet utilisateur n\'a pas défini de signature personnelle et d\'autres informations détaillées.';
	@override String get noNewRegisteredUsers => 'Aucun nouvel utilisateur inscrit pour le moment. Veuillez revenir plus tard.';
	@override String get newRegisteredUsersTip => 'Les utilisateurs récemment inscrits sont affichés ici. Vous pouvez les ajouter comme amis.';
	@override String get notificationFriendRequest => 'Demande d\'ami';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} veut vous ajouter en ami';
	@override String get notificationGroupInvite => 'Invitation de groupe';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} vous invite à rejoindre le groupe ${groupName}';
	@override String get youRevokedMessage => 'Vous avez révoqué un message.';
	@override String get otherRevokedMessage => 'Votre interlocuteur a révoqué un message.';
	@override String get networkFailureTryAgain => 'Erreur réseau. Veuillez réessayer !';
	@override String get networkNotAvailable => 'Le réseau n\'est pas disponible pour le moment.';
	@override String get pleaseCheckNetworkConnection => 'Vérifiez votre connexion réseau.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => 'Aucun favori pour le moment. Allez ajouter des messages intéressants !';
	@override String get fontPreviewText => 'Ceci est le texte du corps. Vous pouvez voir comment différentes tailles de police apparaissent ici.';
	@override String get smaller => 'Plus petit';
	@override String currentFontScale({required Object param1, required Object param2}) => 'Actuel : ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => 'Valable jusqu\'au : ${time}';
	@override String get groupAlbumCreateFailed => 'Échec de la création. Réessayez plus tard.';
	@override String get groupAlbumDeleteTitle => 'Supprimer l\'album';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'Supprimer l\'album « ${name} » ?';
	@override String get groupAlbumDeleted => 'Album supprimé';
	@override String get groupAlbumDeleteFailed => 'Échec de la suppression. Réessayez plus tard.';
	@override String get groupAlbumRenameFailed => 'Échec de la modification. Réessayez plus tard.';
	@override String get groupAlbumUploadTooltip => 'Envoyer une image';
	@override String get groupAlbumDeleteTooltip => 'Supprimer l\'album';
	@override String get groupAlbumNoAlbum => 'Aucun album de groupe';
	@override String get groupAlbumPhotoReadFailed => 'Lecture de l\'image impossible. Réessayez.';
	@override String get groupAlbumPhotoUploaded => 'Image envoyée';
	@override String get groupAlbumPhotoUploadFailed => 'Échec de l\'envoi. Réessayez plus tard.';
	@override String groupAlbumUploadRetryFailed({required Object count}) => 'Réessayer ${count} photos échouées';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '${success} envoyées, ${fail} échecs';
	@override String get groupAlbumCreateTooltip => 'Créer un album';
	@override String get groupAlbumPhotoBatchDeleteTitle => 'Supprimer les images';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => 'Supprimer les ${count} images sélectionnées ?';
	@override String get groupAlbumPhotoDeleteFailed => 'Échec de la suppression. Réessayez plus tard.';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => '${count} images supprimées';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => '${success} supprimées, ${fail} échecs';
	@override String get groupAlbumPhotoDeleteTitle => 'Supprimer l\'image';
	@override String get groupAlbumPhotoDeleteConfirm => 'Supprimer cette image ?';
	@override String get groupAlbumPhotoDeleted => 'Image supprimée';
	@override String get groupAlbumPhotoBatchDeleteTooltip => 'Supprimer';
	@override String get groupAlbumPhotoExitSelection => 'Quitter la sélection';
	@override String get groupAlbumPhotoOpenFailed => 'Impossible d\'ouvrir le lien de l\'image';
	@override String get groupAlbumPhotoNotFound => 'Image introuvable ou supprimée';
	@override String get groupAlbumPhotoOpenExternal => 'Ouvrir dans l’application';
	@override String get groupAlbumPhotoCoverUpdated => 'Couverture de l\'album définie';
	@override String get groupAlbumPhotoCoverFailed => 'Échec de la couverture. Réessayez plus tard.';
	@override String get groupAlbumPhotoNext => 'Suivant';
	@override String get groupAlbumPhotoResolution => 'Résolution';
	@override String get groupAlbumPhotoUploader => 'Par';
	@override String get sectionDisplay => 'Affichage';
	@override String get sectionTheme => 'Thème';
	@override String get selectLanguage => 'Langue';
	@override String get completionSuggestions => 'Conseils :';
	@override String get sectionGeneral => 'Général';
	@override String get sectionPrivacySecurity => 'Confidentialité et sécurité';
	@override String get sectionHelpAbout => 'Aide et à propos';
	@override String get msgOnlyVisibleToParties => 'Message lisible uniquement par expéditeur et destinataire';
	@override String get msgNotEncrypted => 'Message non chiffré';
	@override String unreadCount({required Object count}) => '${count} non lus';
	@override String durationMinutes({required Object count}) => '${count} min';
	@override String durationSeconds({required Object count}) => '${count} s';
	@override String get rechargeAmountError => 'Montant entre 0.01 et 10000 yuan';
	@override String get rechargeSuccess => 'Rechargé';
	@override String get rechargeConfirm => 'Confirmer la recharge';
	@override String get transactionHistory2 => 'Transactions';
	@override String get noTransactionHistory => 'Aucune transaction';
	@override String get transactionTypeIncome => 'Recharge';
	@override String get transactionTypeExpense => 'Dépense';
	@override String get sectionLoginCredentials => 'Identifiants';
	@override String get channelInvitations => 'Invitations de canal';
	@override String get acceptInvitationFailed => 'Échec de l\'acceptation';
	@override String get rejectInvitationFailed => 'Échec du refus';
	@override String get invitationAccepted => 'Invitation acceptée';
	@override String get invitationRejected => 'Invitation refusée';
	@override String get invitationStatusPending => 'En attente';
	@override String get invitationStatusAccepted => 'Acceptée';
	@override String get invitationStatusRejected => 'Refusée';
	@override String get invitationStatusExpired => 'Expirée';
	@override String get invitationStatusCancelled => 'Annulée';
	@override String get invitationStatusUnknown => 'Inconnu';
	@override String get noReceivedInvitations => 'Aucune invitation reçue';
	@override String get noSentInvitations => 'Aucune invitation envoyée';
	@override String get processingDots => 'Traitement...';
	@override String get purchaseFailed => 'Échec de l\'achat. Réessayez plus tard.';
	@override String get purchaseSuccess => 'Acheté';
	@override String get insufficientBalanceTitle => 'Solde insuffisant';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => 'Solde : ${currency} ${balance}, requis : ${currency} ${price}. Rechargez d\'abord.';
	@override String get goRecharge => 'Recharger';
	@override String get noOrders => 'Aucune commande';
	@override String get orderDetailLoadFailed => 'Détails de la commande indisponibles';
	@override String orderNoLabel({required Object no}) => 'Commande n° : ${no}';
	@override String get orderStatusCancelled => 'Annulée';
	@override String get orderStatusUnknown => 'Inconnu';
	@override String get fileOpenFailed => 'Impossible d\'ouvrir ce fichier';
	@override String get e2eeLocalBackup => 'Sauvegarde locale';
	@override String get e2eeLocalBackupDesc => 'Exporter une sauvegarde chiffrée localement ou dans le cloud';
	@override String get e2eeDeleteKey => 'Supprimer la clé';
	@override String get e2eeDeleteKeyDesc => 'Supprimer la clé locale (irréversible)';
	@override String get e2eeCurrentKeyInfo => 'Clé actuelle';
	@override String get e2eeE2EEEnabled => 'E2EE activé';
	@override String get e2eeNoKeyDetected => 'Aucune clé E2EE détectée';
	@override String get e2eeNoKeyDesc => 'Générez d\'abord une paire de clés ou restaurez depuis une sauvegarde';
	@override String get e2eeAboutTitle => 'À propos de l\'E2EE';
	@override String get e2eeInfoPoint1 => '• Messages chiffrés avant l\'envoi, le serveur n\'en voit pas le contenu';
	@override String get e2eeInfoPoint2 => '• Après changement d\'appareil ou suppression de clé, les anciens messages peuvent être indéchiffrables';
	@override String get e2eeInfoPoint3 => '• Sauvegardez régulièrement vos clés pour éviter toute perte';
	@override String get e2eeExportBackup => 'Exporter la sauvegarde';
	@override String get e2eeExportBackupDesc => 'Créer une sauvegarde chiffrée';
	@override String get e2eeImportBackup => 'Importer la sauvegarde';
	@override String get e2eeImportBackupDesc => 'Restaurer la clé depuis une sauvegarde';
	@override String get e2eeGenerateKeyConfirm => 'Créer une nouvelle paire de clés E2EE ?';
	@override String get e2eeWarnOldMessagesLost => '• Anciens messages indéchiffrables';
	@override String get e2eeWarnNeedNewBackup => '• Nouvelle sauvegarde requise';
	@override String get e2eeConfirmGenerate => 'Générer';
	@override String get aiPlaintextConfirmTitle => 'Discussion en clair avec l\'assistant IA';
	@override String get aiPlaintextConfirmBody => 'Les messages et pièces jointes de cette discussion ne sont PAS chiffrés de bout en bout ; le serveur peut les lire.';
	@override String get aiPlaintextConfirmNote => 'Cet appareil mémorisera votre confirmation et redemandera si l\'identité ou la clé du correspondant change.';
	@override String get aiPlaintextConfirmOk => 'Compris, envoyer';
	@override String get aiPlaintextConfirmCancel => 'Annuler';
	@override String get e2eeDeleteKeyConfirm => 'Supprimer la clé actuelle ?';
	@override String get e2eeWarnCannotRestore => '• Suppression irréversible';
	@override String get e2eeWarnAllMsgsLost => '• Tous les messages E2EE indéchiffrables';
	@override String get e2eeConfirmDelete => 'Supprimer';
	@override String get e2eeKeyGeneratedSuccess => 'Clé générée';
	@override String e2eeDeviceIdInfo({required Object id}) => 'ID d\'appareil : ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'ID de clé : ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => 'Créée le : ${time}';
	@override String get e2eeImportantNote => 'Important';
	@override String get e2eeWarnOldMayNotDecrypt => '• Anciens messages potentiellement indéchiffrables';
	@override String get e2eeSuggestBackupNow => '• Exportez la sauvegarde maintenant';
	@override String get e2eeGoBackup => 'Sauvegarde';
	@override String get e2eeKeyGenerateFailed => 'Échec de la génération. Réessayez.';
	@override String get e2eeKeyDeleted => 'Clé supprimée';
	@override String get e2eeDeleteFailed => 'Échec de la suppression. Réessayez.';
	@override String get webFeatureNotification => 'Notifications bureau';
	@override String get webFeatureNotificationDesc => 'Recevez les nouveaux messages même en arrière-plan';
	@override String get webQRConfirmOnPhone => 'Confirmez sur le mobile';
	@override String get webQRLoginFailed => 'Échec de la connexion';
	@override String get webQRLoginSuccess => 'Connecté';
	@override String webQRExpiresIn({required Object seconds}) => 'Expire dans ${seconds} s';
	@override String get webQRStatusFailed => 'Échec de la connexion. Réessayez.';
	@override String get webQRStatusSuccess => 'Redirection...';
	@override String get webLoginEmptyError => 'Compte et mot de passe requis';
	@override String get webQRGenerateFailed => 'QR code indisponible';
	@override String get webQRTokenInvalid => 'Jeton de connexion invalide';
	@override String get e2eeErrNoRecipientKey => 'Clé de l\'appareil destinataire indisponible, message non envoyé';
	@override String get e2eeDecryptFailed => 'Message indéchiffrable';
	@override String get e2eeDecryptFailedReasons => 'Message indéchiffrable. Causes possibles :';
	@override String get e2eeDecryptReasonOtherDevice => '• Connexion sur un autre appareil';
	@override String get e2eeDecryptReasonKeyExpired => '• Clé d\'appareil expirée';
	@override String get e2eeDecryptReasonDataCorrupt => '• Données de l\'app corrompues';
	@override String get e2eeDecryptChooseSolution => 'Choisissez une solution :';
	@override String get e2eeDecryptRecreateHint => 'Remarque : après la recréation, votre correspondant doit récupérer votre nouvelle clé ; les messages chiffrés non encore distribués pendant le changement pourraient ne pas être renvoyés automatiquement. L\'historique des messages n\'est pas affecté.';
	@override String get e2eePeerKeyChanged => 'Le code de sécurité de ce contact a changé (il a peut-être réinstallé l\'application ou changé d\'appareil). Si la sécurité vous importe, vérifiez son identité par un autre canal.';
	@override String get e2eeDecryptActionRecreateKey => 'Recréer la clé (recommandé)';
	@override String get e2eeDecryptActionRelogin => 'Reconnexion';
	@override String get e2eeDecryptActionRemindLater => 'Plus tard';
	@override String get e2eeBackupExportTitle => 'Exporter la sauvegarde E2EE';
	@override String get e2eeBackupPwdCantRecover => '• Mot de passe irrécupérable, gardez-le en sécurité !';
	@override String get e2eeBackupStoreMultipleNote => '• Stockez la sauvegarde à plusieurs endroits (e-mail, cloud, USB)';
	@override String get e2eeBackupPwdLabel => 'Mot de passe *';
	@override String get e2eeBackupPwdHint => '12 caractères min, majuscules, minuscules, chiffres, symboles';
	@override String get e2eeBackupConfirmPwdLabel => 'Confirmer *';
	@override String get e2eeBackupConfirmPwdHint => 'Ressaisir le mot de passe';
	@override String get e2eeBackupNoteLabel => 'Note (facultatif)';
	@override String get e2eeBackupNoteHint => 'ex. Sauvegarde principale - jan. 2026';
	@override String get e2eeBackupPwdStrengthLabel => 'Robustesse';
	@override String get e2eeBackupPwdWeak => 'Faible';
	@override String get e2eeBackupPwdMedium => 'Moyenne';
	@override String get e2eeBackupPwdStrong => 'Forte';
	@override String get e2eeBackupPwdVeryStrong => 'Très forte';
	@override String get e2eeBackupGenerateBtn => 'Créer la sauvegarde';
	@override String get e2eeBackupFileGenerated => 'Sauvegarde créée !';
	@override String get e2eeBackupShareBtn => 'Partager par e-mail/cloud';
	@override String get e2eeBackupShareContent => 'Voici ma sauvegarde de clé E2EE Imboy. Gardez-la en sécurité, ne la partagez pas.';
	@override String get e2eeBackupErrPwdMismatch => 'Les mots de passe ne correspondent pas';
	@override String get e2eeBackupErrNoKeyData => 'Données de clé indisponibles';
	@override String get e2eeBackupErrExportFailed => 'Échec de l\'export. Réessayez.';
	@override String get e2eeBackupErrShareFailed => 'Échec du partage. Réessayez.';
	@override String get e2eeBackupExportSuccessTitle => 'Sauvegarde exportée';
	@override String get e2eeBackupExportSuccessBody => 'Sauvegarde de clé E2EE créée.';
	@override String get e2eeBackupImportantNoteColon => 'Important :';
	@override String get e2eeBackupKeepSafe => '• Sauvegarde et mot de passe en sécurité';
	@override String get e2eeBackupStoreMultipleLoc => '• Stockez à plusieurs endroits';
	@override String get e2eeBackupPwdCantRecoverNote => '• Mot de passe irrécupérable';
	@override String get e2eeBackupImportTitle => 'Importer la sauvegarde E2EE';
	@override String get e2eeBackupImportGuide => 'Instructions';
	@override String get e2eeBackupImportReplaceKey => '• La clé E2EE actuelle sera remplacée';
	@override String get e2eeBackupImportTrustedSource => '• N\'importez que des sources fiables';
	@override String get e2eeBackupSelectFile => 'Choisir le fichier';
	@override String get e2eeBackupSelectFileHint => 'Touchez pour choisir (.enc)';
	@override String get e2eeBackupInfoTitle => 'Infos sauvegarde';
	@override String get e2eeBackupVersionLabel => 'Version';
	@override String get e2eeBackupAlgorithmLabel => 'Algorithme';
	@override String get e2eeBackupFileSizeLabel => 'Taille';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} octets';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'Fichier : ${name}';
	@override String get e2eeBackupFileValid => '✓ Format valide';
	@override String get e2eeBackupImportPwdHint => 'Mot de passe de la sauvegarde';
	@override String get e2eeBackupImportBtn => 'Importer la clé';
	@override String get e2eeBackupErrSelectFile => 'Échec de la sélection. Réessayez.';
	@override String get e2eeBackupErrValidateFailed => 'Échec de la validation. Vérifiez le format.';
	@override String get e2eeBackupErrImportFailed => 'Échec de l\'import. Vérifiez le mot de passe.';
	@override String get e2eeBackupImportSuccessTitle => 'Importée';
	@override String get e2eeBackupImportSuccessBody => 'Clé E2EE restaurée !';
	@override String get e2eeBackupImportSuccessNote => 'Remarque : seules les sessions de groupe incluses dans cette sauvegarde et enregistrées avec succès permettent de lire l\'historique correspondant. L\'historique individuel ne peut pas être restauré, car les clés 1:1 ne sont pas sauvegardées entre appareils.';
	@override String get e2eeBackupHistoryGrantTitle => 'Restaurer les clés de groupe historiques';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'Cette action autorise séparément cet appareil à restaurer ${count} clés de groupe et à déchiffrer l\'historique uniquement dans la génération d\'adhésion et la plage de séquence de chaque clé. Les clés d\'identité sont déjà restaurées ; annuler ignore ces clés de groupe.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => 'Clés de groupe historiques : ${restored} autorisées et restaurées, ${omitted} omises';
	@override String get e2eeBackupErrAccountMismatch => 'Cette sauvegarde appartient à un autre compte ; restauration refusée';
	@override String get e2eeBackupErrStaleBackup => 'Cette sauvegarde est plus ancienne que la dernière restauration réussie sur cet appareil (rejeu possible) ; refusée';
	@override String get e2eeBackupRestorePartialTitle => 'Partiellement terminé';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'Clés E2EE restaurées ; l\'écriture des clés de groupe a été interrompue (${written}/${total} entrées). Réimportez la même sauvegarde pour reprendre — les écritures répétées sont sans danger';
	@override String get e2eeBackupSafetyNumberChangedNote => 'La clé d\'identité de cet appareil a changé, les numéros de sécurité avec vos contacts vont donc changer. Veuillez revérifier';
	@override String get e2eeBackupCreatedAtRow => 'Créée le';
	@override String get e2eeBackupCloudUploadBtn => 'Sauvegarder dans le cloud';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'Sauvegardé dans le cloud (version ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => 'Échec de la sauvegarde cloud, veuillez réessayer';
	@override String get e2eeBackupCloudRestoreTitle => 'Restaurer depuis la sauvegarde cloud';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'Sauvegarde cloud détectée (version ${version})';
	@override String get e2eeBackupCloudRestoreBtn => 'Restaurer depuis le cloud';
	@override String get e2eeBackupCloudRestoreConfirmNote => 'La restauration remplacera les clés E2EE actuelles de cet appareil';
	@override String get e2eeBackupCloudPwdHint => 'Saisissez la phrase secrète de sauvegarde';
	@override String get e2eeBackupErrNoCloudBackup => 'Aucune sauvegarde cloud';
	@override String get e2eeBackupErrCloudPwd => 'Phrase secrète incorrecte ou sauvegarde corrompue';
	@override String get e2eeBackupErrCloudRestoreFailed => 'Échec de la restauration cloud, veuillez réessayer';
	@override String get e2eeBackupUrlImportTitle => 'Ou importer depuis un lien';
	@override String get e2eeBackupUrlImportHint => 'Collez l\'URL du fichier de sauvegarde (HTTPS uniquement) ; il sera téléchargé et vérifié automatiquement';
	@override String get e2eeBackupUrlFieldLabel => 'URL du fichier de sauvegarde';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'Télécharger et vérifier';
	@override String get e2eeBackupUrlDownloading => 'Téléchargement…';
	@override String get e2eeBackupErrUrlInvalid => 'URL invalide, HTTPS uniquement';
	@override String get e2eeBackupErrUrlDownload => 'Échec du téléchargement, vérifiez l\'URL et le réseau';
	@override String get e2eeBackupErrUrlTimeout => 'Délai de téléchargement dépassé, réessayez';
	@override String get e2eeBackupErrUrlTls => 'Échec de la connexion sécurisée, impossible de vérifier le certificat du serveur';
	@override String get e2eeBackupErrUrlHttp => 'Le serveur a renvoyé une erreur';
	@override String get e2eeBackupErrUrlEmpty => 'Le serveur a renvoyé un contenu vide';
	@override String get e2eeBackupErrUrlTooLarge => 'Fichier trop volumineux (dépasse la limite de 10 Mo)';
	@override String get passwordEncryptFailed => 'Échec du chiffrement du mot de passe';
	@override String get initConfigTimeout => 'Délai dépassé : vérifiez le réseau ou le serveur';
	@override String initConfigNetworkError({required Object code}) => 'Erreur réseau ou serveur (HTTP ${code})';
	@override String get initConfigProtocolError => 'Protocole serveur erroné';
	@override String get initConfigFetchFailed => 'Configuration indisponible. Vérifiez le réseau.';
	@override String get saveFailedRetry => 'Échec de l\'enregistrement. Réessayez.';
	@override String get downloadFileNotFound => 'Fichier téléchargé introuvable. Réessayez.';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'Vérification échouée, retéléchargement (${retry}/${max})';
	@override String get downloadHashFailed => 'Vérifications multiples échouées. Vérifiez le réseau.';
	@override String get buttonBackHome => 'Accueil';
	@override String get featureNotEnabled => 'Fonction indisponible';
	@override String featureDisabledName({required Object name}) => 'Fonction ${name} indisponible';
	@override String get imageLoadFailed => 'Échec du chargement';
	@override String loadFailedWithError({required Object error}) => 'Échec : ${error}';
	@override String get webAudioNotSupported => 'Messages vocaux non supportés sur Web';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'Échec : ${error}';
	@override String get redPacket => 'Enveloppe rouge';
	@override String get transfer => 'Transfert';
	@override String get withdraw => 'Retrait';
	@override String get redPacketSend => 'Envoyer une enveloppe';
	@override String get redPacketDetail => 'Détails de l\'enveloppe';
	@override String get transferSend => 'Démarrer un transfert';
	@override String get greetingDefault => 'Bonne année';
	@override String transferAmountYuan({required Object amount}) => 'Transfert : ${amount} yuan';
	@override String get insufficientBalance => 'Solde insuffisant';
	@override String get withdrawSuccess => 'Retrait effectué';
	@override String get withdrawConfirm => 'Confirmer le retrait';
	@override String get withdrawFeeNotice => 'Les frais et le délai de réception dépendent du règlement effectif';
	@override String get withdrawAmountError => 'Montant minimum 0.01 yuan';
	@override String get withdrawAccountEmpty => 'Compte de retrait requis';
	@override String get withdrawMethod => 'Méthode de retrait';
	@override String get withdrawAmountLabel => 'Montant du retrait';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'Solde du portefeuille ￥${balance}';
	@override String get withdrawAccountHintAlipay => 'Compte de retrait (e-mail ou numéro de téléphone)';
	@override String get withdrawAccountHintWechat => 'Compte de retrait (identifiant WeChat)';
	@override String get withdrawAlipayFormatError => 'Veuillez saisir un e-mail ou un numéro de téléphone Alipay valide';
	@override String get withdrawWechatFormatError => 'Veuillez saisir un identifiant WeChat valide (6 à 20 caractères, commençant par une lettre)';
	@override String withdrawConfirmAmount({required Object amount}) => 'Montant du retrait : ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => 'Méthode de retrait : ${method}';
	@override String withdrawConfirmAccount({required Object account}) => 'Compte de retrait : ${account}';
	@override String get showPassword => 'Afficher le mot de passe';
	@override String get hidePassword => 'Masquer le mot de passe';
	@override String get turnOnFlashlight => 'Activer le flash';
	@override String get turnOffFlashlight => 'Désactiver le flash';
	@override String get pauseScan => 'Suspendre le scan';
	@override String get resumeScan => 'Reprendre le scan';
	@override String get enterFullscreen => 'Passer en plein écran';
	@override String get exitFullscreen => 'Quitter le plein écran';
	@override String get developer => 'Développeur';
	@override String get fontSizeOptionSmall => 'Petit';
	@override String get fontSizeOptionNormal => 'Standard';
	@override String get fontSizeOptionMedium => 'Moyen';
	@override String get fontSizeOptionLarge => 'Grand';
	@override String get fontSizeOptionExtraLarge => 'Très grand';
	@override String get fontSizeOptionHuge => 'Énorme';
	@override String get searchFailedRetry => 'Échec de la recherche, veuillez réessayer';
	@override String get searchDisabledTitle => 'Recherche de messages indisponible';
	@override String get searchDisabledByEncryption => 'Le chiffrement de bout en bout est activé : le serveur ne peut pas lire vos messages, la recherche en texte intégral est donc indisponible';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'Format vidéo non pris en charge, URI de la vidéo introuvable';
	@override String get amountMustPositive => 'Le montant doit être supérieur à 0';
	@override String get answer => 'Décrocher';
	@override String get collapse => 'Replier';
	@override String get complianceKeyChangedActionConfirm => 'Confirmer la rotation';
	@override String get complianceKeyChangedActionKeep => 'Pas maintenant';
	@override String get complianceKeyChangedBody => 'La clé publique d\'audit de conformité fournie par le serveur ne correspond pas à la valeur épinglée localement. S\'il s\'agit d\'une rotation de clés voulue par l\'administrateur, appuyez sur « Confirmer la rotation » ; sinon, n\'envoyez plus de messages chiffrés et contactez l\'administrateur pour vérification.';
	@override String get complianceKeyChangedTitle => 'La clé d\'audit de conformité a changé';
	@override String get declineCall => 'Refuser';
	@override String get e2eeErrPeerNotOnboarded => 'Votre correspondant ne s\'est encore connecté sur aucun appareil ; l\'envoi chiffré est impossible pour l\'instant. Réessayez une fois qu\'il sera connecté';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'Clé de récupération copiée ; le presse-papiers sera effacé automatiquement dans ${seconds} secondes, enregistrez-la sans tarder';
	@override String get e2eeErrAttachmentSeal => 'Échec du scellement de la pièce jointe chiffrée ; le fichier n\'a pas été téléversé. Veuillez réessayer plus tard';
	@override String get e2eeErrForwardPlaintextTarget => 'La conversation cible n\'est pas chiffrée de bout en bout, la pièce jointe chiffrée ne peut pas être transférée';
	@override String get e2eeErrForwardUndecryptable => 'La pièce jointe chiffrée d\'origine ne peut pas être déchiffrée sur cet appareil ; échec du transfert';
	@override String get e2eeRetryFailedMessages => 'Réessayer les messages dont le déchiffrement a échoué';
	@override String e2eeRetryFailedDone({required Object count}) => '${count} messages dont le déchiffrement a échoué ont été réessayés';
	@override String get e2eeRetryFailedNone => 'Aucun message à réessayer';
	@override String get e2eeModeStandard => 'Mode standard';
	@override String get e2eeModeCompliance => 'Chiffrement de conformité';
	@override String get e2eeModeStrict => 'Chiffrement de bout en bout';
	@override String get e2eeRecoveryKeySaveNote => 'Enregistrez immédiatement cette clé de récupération (capture d\'écran ou gestionnaire de mots de passe). Si vous oubliez votre phrase secrète, c\'est le seul moyen de déchiffrer la sauvegarde ; une fois perdue, la sauvegarde sera définitivement irrécupérable.';
	@override String get e2eeRecoveryKeyTitle => 'Clé de récupération';
	@override String get e2eeUseRecoveryKey => 'Générer une clé de récupération (secours en cas d\'oubli de la phrase secrète)';
	@override String get enterAmount => 'Veuillez saisir le montant';
	@override String get expandFull => 'Développer';
	@override String f2fEnteringGroup({required Object count}) => '${count} personnes ont rejoint le groupe';
	@override String get f2fSecretCode => 'Code secret';
	@override String get hoursAgo => 'h';
	@override String get initConfigDecryptFailed => 'Échec du déchiffrement de la configuration : la clé de sécurité de l\'application et celle du serveur ne correspondent pas. Mettez à jour l\'application ou contactez l\'administrateur';
	@override String get justNow => 'À l\'instant';
	@override String get me => 'Moi';
	@override String get minimize => 'Réduire';
	@override String get minutesAgo => 'min';
	@override String get momentsHasFailedUploads => 'Certains médias n\'ont pas pu être téléversés. Réessayez ou retirez-les avant de publier';
	@override String get noHistory => 'Aucun historique';
	@override String get noNewRegisteredUsersTitle => 'Aucun nouvel utilisateur inscrit';
	@override String get payReceiveSuccess => 'Paiement reçu avec succès !';
	@override String get purchaseConfirming => 'Paiement en cours de confirmation ; consultez l\'état de la commande plus tard';
	@override String get reconnecting => 'Réseau instable, reconnexion…';
	@override String get redPacketAmountTooSmall => 'Le montant total doit être au moins égal au nombre de parts × 0,01 CNY';
	@override String get redPacketBrand => 'Hongbao IMBoy';
	@override String get redPacketCount => 'Nombre de hongbao';
	@override String get redPacketCountEmpty => 'Veuillez saisir le nombre de hongbao';
	@override String get redPacketCountMin => 'Le nombre de hongbao doit être au moins égal à 1';
	@override String get redPacketCountUnit => 'hongbao';
	@override String get redPacketCurrentLucky => 'Actuel : hongbao à montant aléatoire';
	@override String get redPacketCurrentNormal => 'Actuel : hongbao à montant fixe';
	@override String get redPacketDialogSubtitle => 'Bonne fortune et grande prospérité !';
	@override String get redPacketDialogTitle => 'Un hongbao pour vous';
	@override String get redPacketFetchError => 'Anomalie lors de la récupération des détails du hongbao';
	@override String get redPacketFetchFailed => 'Échec de la récupération des détails du hongbao';
	@override String get redPacketGreetingLabel => 'Message / vœux';
	@override String get redPacketNotFound => 'Hongbao introuvable ou déjà supprimé';
	@override String redPacketReceiverLabel({required Object uid}) => 'Utilisateur : ${uid}';
	@override String get redPacketSingleAmount => 'Montant par hongbao';
	@override String get redPacketStuffLucky => 'Verser l\'argent et envoyer';
	@override String get redPacketStuffNormal => 'Déposer dans le portefeuille et envoyer';
	@override String get redPacketSwitchToLucky => 'Passer au hongbao à montant aléatoire';
	@override String get redPacketSwitchToNormal => 'Passer au hongbao à montant fixe';
	@override String get redPacketTotalAmount => 'Montant total';
	@override String get redPacketView => 'Voir le hongbao';
	@override String get switchCamera => 'Changer de caméra';
	@override String timeDaysShort({required Object count}) => '${count}j';
	@override String timeHoursShort({required Object count}) => '${count}h';
	@override String timeMinutesShort({required Object count}) => '${count}min';
	@override String get timeNowShort => 'maint.';
	@override String get transferAccepted => 'Reçu';
	@override String get transferAmountLabel => 'Montant du virement';
	@override String get transferConfirm => 'Confirmer le virement';
	@override String get transferDefaultRemark => 'Virement à un ami';
	@override String get transferMinAmountError => 'Le montant minimum d\'un virement est de 0,01 CNY';
	@override String get transferPending => 'En attente de confirmation';
	@override String get transferReceiving => 'Réception en cours...';
	@override String get transferRefunded => 'Remboursé';
	@override String get transferRemarkLabel => 'Note du virement';
	@override String get transferTapToReceive => 'Appuyez pour recevoir';
	@override String uploadPartialFailed({required Object count}) => 'Échec du téléversement de ${count} éléments';
	@override String get voiceSttConverting => 'Reconnaissance en cours...';
	@override String get voiceSttNotConfigured => 'La conversion en texte n\'est pas encore configurée';
	@override String get voiceSttPreviewTitle => 'Aperçu de la conversion voix en texte';
	@override String get retry => 'Réessayer';
	@override String get retrying => 'Nouvelle tentative…';
	@override String get denylistResultUnknown => 'Le résultat est inconnu. Vérifiez d’abord la liste de blocage.';
	@override String get denylistLocalNotSynced => 'Le serveur a traité la demande, mais l’état local n’est pas synchronisé.';
	@override String get friendConfirmResultUnknown => 'Le résultat de la confirmation est inconnu. Vérifiez d’abord votre relation.';
	@override String get legacyUploadRecoveryTitle => 'Récupérer la pièce jointe';
	@override String get legacyUploadRecoveryBody => 'Le suivi initial est conservé. Vérifiez d’abord la conversation ; si le message initial n’a pas été envoyé, choisissez un fichier pour un nouveau message.';
	@override String get legacyUploadSelectOriginal => 'Choisir un fichier et envoyer un nouveau message';
	@override String get legacyUploadOutboxCheck => 'Le message est peut-être déjà en attente. Vérifiez la conversation avant de le renvoyer.';
	@override String get legacyUploadRecoveryMismatch => 'Le fichier ne correspond pas ou la récupération est impossible.';
	@override String get legacyUploadRecoveryContinues => 'Pièce jointe récupérée ; traitement du message initial en cours.';
	@override String get legacyUploadReturnToOriginalPage => 'L’envoi est incomplet. Revenez à la page initiale, sélectionnez le fichier et validez.';
	@override String get f2fLocationRequired => 'Activez la localisation et son autorisation, puis réessayez avec vos amis à proximité.';
	@override String get f2fMemberHint => 'Touchez un avatar pour voir le profil et ajouter cet ami.';
	@override String get pleaseSelectLocation => 'Veuillez choisir un lieu';
	@override String get myLocation => 'Ma position';
	@override String get searchConversations => 'Conversations';
	@override String get webpageLoadProblem => 'Un problème est survenu lors du chargement du contenu. Veuillez réessayer.';
	@override String get webReadOnlySettingsHint => 'Lecture seule sur le Web. Modifiez ce réglage dans l’application.';
	@override String get legacyUploadCheckLocal => 'Vérifier l’état local d’envoi';
	@override String get textTooLarge => 'Le texte dépasse 64 KiB. Modifiez-le puis réessayez.';
	@override String get e2eeBackupDeviceKeySyncPending => 'Info : la synchronisation de l\'identité de l\'appareil n\'est pas terminée ; cet appareil peut momentanément être incapable de déchiffrer les nouveaux messages. Après une nouvelle connexion, la synchronisation se fera automatiquement';
	@override String get e2eeBackupSetupBlockedToast => 'Terminez d\'abord la configuration de la sauvegarde des clés';
	@override String get e2eeBackupSetupBody => 'Ce n\'est qu\'après avoir défini une phrase de récupération et téléversé la sauvegarde cloud que l\'historique chiffré pourra être retrouvé lors d\'un changement d\'appareil ou d\'une réinstallation ; sans sauvegarde, les messages de l\'historique seront indéchiffrables sur le nouvel appareil.';
	@override String get e2eeBackupSetupBusyHint => 'Chiffrement local et téléversement cloud en cours, patientez ; en cas de réseau faible, touchez « Plus tard » ci-dessous pour passer';
	@override String get e2eeBackupSetupLater => 'Plus tard (rappel au prochain démarrage)';
	@override String get e2eeBackupSetupLaterConfirmBody => 'Sans configuration, ces historiques chiffrés seront indéchiffrables et introuvables après un changement d\'appareil ou une réinstallation. Un rappel aura lieu au prochain démarrage.';
	@override String get e2eeBackupSetupLaterConfirmLeave => 'Ne pas configurer';
	@override String get e2eeBackupSetupLaterConfirmStay => 'Continuer la configuration';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'Ne pas configurer la sauvegarde ?';
	@override String get e2eeBackupSetupPostponedToast => 'Reporté ; un nouveau rappel aura lieu au prochain démarrage';
	@override String get e2eeBackupSetupPwdHint => 'Choisissez votre phrase de récupération, ou touchez ci-dessous pour générer une clé de récupération aléatoire';
	@override String get e2eeBackupSetupPwdTooShort => 'La phrase doit compter au moins 8 caractères';
	@override String get e2eeBackupSetupSavedNote => 'La phrase de récupération est stockée dans le stockage sécurisé de l\'appareil ; lors des futurs changements de clés, la sauvegarde sera retéléversée automatiquement, sans nouvelle saisie.';
	@override String get e2eeBackupSetupSubmit => 'Terminer et téléverser la sauvegarde cloud';
	@override String get e2eeBackupSetupTimeoutToast => 'Délai de téléversement dépassé ; vérifiez le réseau et réessayez, ou configurez plus tard';
	@override String get e2eeBackupSetupTitle => 'Protégez votre historique chiffré';
	@override String get e2eeBackupSetupUploading => 'Téléversement en cours…';
	@override String get e2eeBackupSetupWeakHint => 'Phrase courte ; 12 caractères ou plus sont recommandés, ou touchez « Générer une clé de récupération » ci-dessous pour utiliser une clé aléatoire';
	@override String get attachmentRecoveryUnavailable => 'Impossible de récupérer la pièce jointe d’origine. La tâche est conservée.';
	@override String get attachmentRecoveryContinue => 'Récupérer la pièce jointe sélectionnée';
	@override String get attachmentRecoveryCheckSubmission => 'Vérifiez sur la page d’origine si les modifications ont été envoyées.';
	@override String get attachmentRecoveryReselect => 'Sélectionnez à nouveau le fichier sur la page d’origine.';
}

// Path: complaint
class _Translations$complaint$fr_FR extends Translations$complaint$zh_CN {
	_Translations$complaint$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get complaint => 'Plainte';
	@override String get e2eeConsentTitle => 'Soumettre des preuves chiffrées';
	@override String get e2eeConsentBody => 'Ce message est chiffré de bout en bout ; le serveur ne peut pas en voir le contenu. Soumettre un extrait divulguera le texte clair sélectionné aux modérateurs pour examen. Êtes-vous d\'accord ?';
	@override String get e2eeConsentSubmit => 'Accepter et soumettre';
	@override String get e2eeConsentDecline => 'Signaler uniquement (sans contenu)';
}

// Path: complaintReason
class _Translations$complaintReason$fr_FR extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get spam => 'Spam';
	@override String get harassment => 'Harcèlement';
	@override String get inappropriate => 'Contenu inapproprié';
	@override String get other => 'Autre';
}

// Path: contact
class _Translations$contact$fr_FR extends Translations$contact$zh_CN {
	_Translations$contact$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'Bloqué';
	@override String get applyChanges => 'Redémarrez l\'application pour appliquer les modifications.';
	@override String get inputNewTag => 'Saisir une nouvelle étiquette...';
	@override String get denylist => 'Liste de blocage';
	@override String get denylistEmpty => 'Liste de blocage vide';
	@override String get favoriteGroupTagsEtc => 'Enregistrer les noms, noms de groupe, étiquettes, etc.';
	@override String get newFriend => 'Nouvel ami';
	@override String get recommendToFriend => 'Recommander à des amis';
	@override String get remark => 'Remarque';
	@override String get remarksTags => 'Remarques et étiquettes';
	@override String get selectAGroup => 'Sélectionner un groupe';
	@override String get selectFriends => 'Sélectionner des amis.';
	@override String get tags => 'Étiquettes';
	@override String get suggestedTags => 'Étiquettes suggérées';
	@override String get pleaseEnterRemark => 'Veuillez entrer la remarque.';
	@override String get enterRemark => 'Entrez la remarque.';
	@override String get pleaseEnterTags => 'Entrez les étiquettes.';
	@override String get momentsVisibilityFriends => 'Amis seulement';
	@override String tagLengthExceeded({required Object param}) => 'La longueur de l\'étiquette ne peut pas dépasser ${param} caractères.';
	@override String maxTagsExceeded({required Object param}) => 'Au maximum ${param} étiquettes autorisées.';
	@override String selectedTags({required Object param, required Object max}) => 'Étiquettes sélectionnées (${param}/${max}).';
	@override String get friendRequestSent => 'Envoyé';
	@override String get channelMaxTagsCount => '8 étiquettes maximum';
	@override String get tagInputHint => 'Étiquette...';
}

// Path: customerService
class _Translations$customerService$fr_FR extends Translations$customerService$zh_CN {
	_Translations$customerService$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get entryTitle => 'Espace support';
	@override String get entrySubtitle => 'Prendre en charge et traiter les conversations clients en attente';
	@override String get title => 'Espace support';
	@override String get tabQueued => 'En attente';
	@override String get tabActive => 'En cours';
	@override String get tabClosed => 'Clôturées';
	@override String get countUnavailable => '--';
	@override String get orgSelectorLabel => 'Organisation';
	@override String get noSeatTitle => 'Aucun poste disponible';
	@override String get noSeatHint => 'Vous n\'avez aucun poste de support actif. Contactez l\'administrateur de votre organisation';
	@override String get waitingJustNow => 'à l\'instant';
	@override String waitingMinutes({required Object n}) => '${n} min';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} h ${m} min';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} j ${h} h';
	@override String get sourceWidget => 'Web';
	@override String get sourceLabel => 'Source';
	@override String get queuedEmptyTitle => 'Aucune conversation en attente';
	@override String get queuedEmptyHint => 'Tirez pour rafraîchir — les nouvelles conversations apparaîtront ici';
	@override String get loadingMore => 'Chargement en cours…';
	@override String get loadMoreFailed => 'Échec du chargement. Faites défiler vers le haut pour réessayer';
	@override String get noMore => 'Plus de conversations';
	@override String get claimAction => 'Prendre en charge';
	@override String get claimSuccess => 'Prise en charge effectuée';
	@override String get claimConflict => 'Cette conversation a été prise en charge par un autre poste ou son état a changé. La file a été actualisée';
	@override String get claimOffboardingRequired => 'Passation de départ en cours ; la prise en charge est indisponible';
	@override String get claimForbidden => 'Le poste est suspendu ; la prise en charge est indisponible';
	@override String get claimFailed => 'Échec de la prise en charge. Réessayez plus tard';
	@override String get seatAtCapacity => 'La capacité du poste est atteinte (limite de conversations actives). Clôturez une conversation active ou demandez à un administrateur d\'ajuster la capacité';
	@override String get activeEmptyTitle => 'Aucune conversation en cours';
	@override String get activeEmptyHint => 'Prenez en charge une conversation depuis la file ; elle apparaîtra ici';
	@override String get closedEmptyTitle => 'Aucune conversation clôturée';
	@override String get closedEmptyHint => 'Les conversations clôturées sont archivées ici';
	@override String get loadFailedTitle => 'Échec du chargement';
	@override String get offlineHint => 'Réseau indisponible. Vérifiez votre connexion et réessayez';
	@override String get seatSuspendedNotice => 'Poste suspendu ; la file est en lecture seule';
	@override String get sessionTitle => 'Conversation support';
	@override String get channelUnavailable => 'Canal de messages momentanément indisponible ; en attente du rattachement de session côté serveur';
	@override String get visitorLabel => 'Client';
	@override String get seatLabel => 'Agent';
	@override String get inputHint => 'Saisissez une réponse…';
	@override String get attachAction => 'Joindre';
	@override String get attachUploaded => 'Pièce jointe téléversée';
	@override String get attachPreviewTitle => 'Aperçu de la pièce jointe (canal sécurisé d\'entreprise)';
	@override String get attachUnnamedFile => 'Pièce jointe';
	@override String attachStatusUnavailable({required Object size}) => 'Indisponible · ${size}';
	@override String get attachUnsupportedType => 'Type de fichier non pris en charge. Choisissez un autre fichier';
	@override String get attachBinaryNoPreview => 'Contenu binaire, aperçu indisponible';
	@override String get transferAction => 'Transférer';
	@override String get transferTitle => 'Transférer à un agent de l\'organisation';
	@override String get transferEmpty => 'Aucun poste support éligible dans l\'organisation';
	@override String get targetAvailable => 'Disponible';
	@override String get targetBusy => 'Occupé';
	@override String get transferConfirmTitle => 'Confirmer le transfert';
	@override String transferConfirmBody({required Object name}) => 'Transférer cette conversation à ${name} ? Vous ne la traiterez plus ensuite.';
	@override String get transferSuccess => 'Transfert effectué';
	@override String get transferConflict => 'L\'état de la conversation a changé. Actualisez, vérifiez puis confirmez à nouveau.';
	@override String get transferFailed => 'Échec du transfert. Réessayez plus tard';
	@override String get closeAction => 'Clôturer la conversation';
	@override String get closeTitle => 'Confirmer la clôture';
	@override String get closeBody => 'Après clôture, le client sera invité à évaluer ; la conversation passera en lecture seule.';
	@override String get closeReasonLabel => 'Motif (facultatif)';
	@override String closeReasonTooLong({required Object max}) => 'Le motif ne peut dépasser ${max} caractères';
	@override String get closeSuccess => 'Conversation clôturée';
	@override String get closeConflict => 'L\'état de la conversation a changé. Actualisez, vérifiez puis confirmez à nouveau.';
	@override String get closeFailed => 'Échec de la clôture. Réessayez plus tard';
	@override String get waitingRatingTitle => 'Clôturée — en attente de l\'évaluation du client';
	@override String get ratedTitle => 'Le client a évalué cette conversation';
	@override String ratingScoreLabel({required Object score}) => 'Évaluation du client : ${score} étoiles';
	@override String get ratingUnknownTitle => 'État de l\'évaluation inconnu';
	@override String ratingTimeLabel({required Object time}) => 'Évaluée à : ${time}';
	@override String get readOnlySuspended => 'Poste suspendu ; le canal est en lecture seule et la synchronisation en arrière-plan est arrêtée';
	@override String get offboardingRequired => 'Passation de départ en cours ; le traitement a été transféré et cette conversation est en lecture seule';
	@override String get closedReadonly => 'Conversation clôturée ; contenu en consultation seule';
	@override String get ratedReadonly => 'Conversation évaluée et terminée ; contenu en consultation seule';
	@override String get sendFailed => 'Échec de l\'envoi. Réessayez plus tard';
	@override String get sendConflict => 'L\'état de la session a changé ; le dernier état a été actualisé pour vous';
	@override String get attachUploadFailed => 'Échec du téléversement de la pièce jointe. Réessayez';
	@override String get transferredAway => 'Cette conversation a été transférée à un autre agent et est en lecture seule pour vous';
	@override String get presenceMenuLabel => 'État du poste';
	@override String get presenceUnavailable => 'État indisponible';
	@override String get seatDisabledNotice => 'Poste désactivé';
	@override String get presenceStatusOnline => 'En ligne';
	@override String get presenceStatusAway => 'Absent';
	@override String get presenceStatusBusy => 'Occupé';
	@override String get presenceStatusOffline => 'Hors ligne';
	@override String get presenceAwayAction => 'Se mettre en absent';
	@override String get presenceResumeAction => 'Reprendre en automatique';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} conversations';
	@override String unreadBadgeLabel({required Object n}) => '${n} non lus';
	@override String get actionDraftWarning => 'Un brouillon non envoyé existe ; confirmer cette action ne l\'enverra pas.';
	@override String get actionSendingWarning => 'Un message est en cours d\'envoi ; attendez l\'état final et vérifiez avant de confirmer.';
	@override String get actionUploadingWarning => 'Une pièce jointe est en cours de téléversement ; attendez l\'état final et vérifiez avant de confirmer.';
	@override String get actionUnconfirmedWarning => 'Des messages restent non confirmés ; vérifiez d\'abord leurs résultats, une action de session est impossible pour l\'instant.';
	@override String get attachSave => 'Enregistrer le fichier';
	@override String get attachSaved => 'Fichier enregistré';
	@override String get attachSaveFailed => 'Échec de l\'enregistrement. Vous pouvez réessayer.';
	@override String get attachPreparing => 'Préparation de la pièce jointe';
	@override String get attachPresigning => 'Demande d\'autorisation de téléversement';
	@override String attachUploading({required Object sent, required Object total}) => 'Téléversement des octets : ${sent} / ${total}';
	@override String get attachConfirming => 'Confirmation du fichier téléversé';
	@override String get attachCancelled => 'Pièce jointe annulée avant le téléversement';
	@override String get attachUnknown => 'Le résultat du téléversement n\'est pas totalement confirmé. Aucune relance automatique ni message envoyé.';
	@override String get attachRetry => 'Relancer le téléversement de la pièce jointe';
	@override String get attachCancel => 'Arrêter les étapes suivantes du téléversement';
	@override String get attachTooLarge => 'La pièce jointe doit être non vide et inférieure ou égale à 25 MiB.';
	@override String get attachPreviewTruncated => 'Seule une partie du texte est affichée ; l\'enregistrement conserve le fichier complet.';
	@override String get attachUploadedNotSent => 'La pièce jointe est téléversée mais l\'envoi du message n\'est pas confirmé. Vérifiez le résultat de l\'envoi plutôt que de téléverser à nouveau.';
	@override String get attachUploadStopped => 'Le téléversement est inachevé ; les étapes suivantes sont arrêtées. Vérifiez les autorisations et l\'état de la session avant de choisir un autre fichier.';
	@override String get newMessagesJump => 'Nouveaux messages · Aller au plus récent';
	@override late final _Translations$customerService$governance$fr_FR governance = _Translations$customerService$governance$fr_FR._(_root);
}

// Path: discovery
class _Translations$discovery$fr_FR extends Translations$discovery$zh_CN {
	_Translations$discovery$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => 'Trouver des personnes à proximité';
	@override String get moment => 'Moments';
	@override String get nearbyPeopleExplain => 'Les utilisateurs à proximité peuvent voir votre profil et vous envoyer des messages. Cela peut vous aider à trouver de nouveaux amis, mais peut aussi attirer trop d\'attention. Vous pouvez cesser de partager votre profil à tout moment.\nVotre numéro de téléphone sera masqué.';
	@override String get peopleNearby => 'Personnes à proximité';
	@override String get scanResult => 'Résultat du scan';
	@override String get myChannels => 'Mes canaux';
	@override String get otherUsersCanFindMe => 'D\'autres utilisateurs peuvent me trouver via la recherche.';
	@override String get momentsDenyUidsLabel => 'UIDs exclus (séparés par virgule)';
	@override String get moments => 'Fil d\'actualité';
	@override String get momentsWriteComment => 'Écrire un commentaire...';
	@override String get momentsVisibility => 'Visibilité';
	@override String get momentsVisibilityPublic => 'Public';
	@override String get momentsVisibilityPartial => 'Partiel';
	@override String get momentsVisibilityExclude => 'Exceptions';
	@override String get momentsDraftRestored => 'Brouillon précédent restauré';
	@override String get momentsFeedStale => 'Erreur réseau, affichage du cache';
	@override String get momentActionLike => 'J\'aime';
	@override String get momentActionCancelLike => 'Je n\'aime plus';
	@override String get momentActionComment => 'Commenter';
	@override String get momentActionDelete => 'Supprimer';
	@override String get momentActionReport => 'Signaler';
	@override String get momentActionCancel => 'Annuler';
	@override String momentLikedBy({required Object names}) => '${names} aiment ça';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} et ${count} autres aiment ça';
	@override String get momentContentPlaceholder => 'À quoi pensez-vous...';
	@override String get momentShowFull => 'Voir tout';
	@override String get momentCollapse => 'Réduire';
	@override String get momentsDraftKeepTitle => 'Conserver le brouillon ?';
	@override String get momentsDraftKeepMessage => 'Vous pourrez continuer la prochaine fois';
	@override String get momentsDraftDiscard => 'Ne pas conserver';
	@override String get momentsDraftKeep => 'Conserver';
	@override String get openChannel => 'Ouvrir le canal';
	@override String get paidChannelLocked => 'Contenu verrouillé (payant)';
	@override String get webQRScanned => 'Scanné';
	@override String get momentActionMore => 'Plus d\'actions';
	@override String momentAtCount({required Object count}) => '${count} personnes';
	@override String momentAtReminded({required Object name}) => 'A notifié ${name}';
	@override String momentAtRemindedMore({required Object name, required Object count}) => 'A notifié ${name} et ${count} autres personnes';
	@override String get momentAtWho => 'Qui avertir ?';
	@override String momentLikesCountOnly({required Object count}) => '${count} personnes ont aimé';
	@override String get momentLocation => 'Position';
	@override String get momentLocationNone => 'Ne pas afficher la position';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$fr_FR extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Annonces de l’entreprise';
	@override String get nextPage => 'Page suivante';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$fr_FR extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Application d\'entreprise';
	@override String get badgeAppDelegated => 'Envoyé par l\'application';
	@override String get badgeHumanDelegated => 'Humain via l\'app';
	@override String get badgeSystemSent => 'Notification système';
	@override String get originTitle => 'Origine du message';
	@override String get originSenderApplication => 'Envoyé par l\'application (Application)';
	@override String get originSenderHuman => 'Envoyé pour un humain (Human sender)';
	@override String get originSenderSystem => 'Envoyé par le système (System)';
	@override String originApplicationId({required Object id}) => 'Application source ${id}';
	@override String originSystemId({required Object id}) => 'Système source ${id}';
	@override String get originHosted => 'Hébergé par l\'entreprise (pas une discussion personnelle)';
	@override String get originLabelSender => 'Origine de l\'expéditeur';
	@override String get originLabelEncryption => 'Chiffrement';
	@override String get originNonE2ee => 'Non chiffré de bout en bout';
	@override String get originE2ee => 'Chiffré de bout en bout (humain direct)';
	@override String get originMismatchTitle => 'Origine incohérente';
	@override String get originMismatchHint => 'Ce message porte à la fois une origine d\'application d\'entreprise et une charge chiffrée de bout en bout. Il est affiché comme message d\'entreprise non chiffré, et non comme un message chiffré envoyé directement par un humain.';
	@override String get originUnrecognized => 'Marqueur d\'origine non reconnu ; affiché comme non chiffré';
	@override String get actionDetails => 'Détails';
	@override String get cardLinkBadge => 'Carte de lien';
	@override String get cardLinkOpen => 'Ouvrir le lien';
	@override String get cardActionBadge => 'Carte d\'action';
	@override String get cardActionOpen => 'Exécuter l\'action';
	@override String get cardActionUnavailable => 'Aucune action exécutable pour l\'instant';
	@override String get cardPayloadInvalid => 'Contenu de la carte indisponible';
	@override String get groupTitle => 'Groupe d\'entreprise';
	@override String get groupArchivedBadge => 'Archivé';
	@override String get groupActionArchive => 'Archiver';
	@override String get groupArchiveTitle => 'Archiver le groupe d\'entreprise';
	@override String get groupArchiveHint => 'L\'archivage est irréversible : le groupe devient invisible pour toutes les API d\'entreprise et ne peut pas être restauré.';
	@override String get groupActionRename => 'Renommer le groupe';
	@override String get groupRenameHint => 'Nouveau nom du groupe';
	@override String get groupMembersTitle => 'Membres et rôles';
	@override String get groupRoleMember => 'Membre';
	@override String get groupRoleGuest => 'Invité';
	@override String get groupRoleAdmin => 'Administrateur';
	@override String get groupRoleOwner => 'Propriétaire';
	@override String get groupRoleViceOwner => 'Propriétaire adjoint';
	@override String get groupRoleOwnerLocked => 'Le rôle de propriétaire ne peut être ni modifié ni attribué par une application';
	@override String get groupOverLimit => 'Le nombre de membres dépasse la limite de page ; chargement arrêté';
	@override String get groupEmpty => 'Aucun groupe d\'entreprise';
	@override String get directoryTitle => 'Recherche de membres';
	@override String get directoryHint => 'Rechercher par nom ou matricule';
	@override String get directoryEmpty => 'Aucun membre correspondant';
	@override String get directoryBounded => 'Annuaire borné : pagination uniquement, aucun export global';
	@override String get directoryLoadMore => 'Charger plus';
	@override String get directoryEnd => 'Fin de la liste';
	@override String get retentionTitle => 'Rétention des pièces jointes';
	@override String retentionUntil({required Object time}) => 'Conservé jusqu\'au ${time}';
	@override String get holdNone => 'Non gelé';
	@override String get holdHeld => 'Gelé';
	@override String holdReason({required Object reason}) => 'Motif du gel : ${reason}';
	@override String get purgeLive => 'Non purgé';
	@override String get purgePurged => 'Purgé';
	@override String get retentionNoDelete => 'Les enregistrements de gouvernance ne peuvent pas être supprimés';
	@override String get retentionExtendOnly => 'La rétention ne peut être que prolongée, jamais réduite';
	@override String get purgeBlockedHold => 'Un gel est actif ; purge bloquée';
	@override String get purgeBlockedRetention => 'La rétention n\'est pas échue ; purge bloquée';
	@override String get purgeBlockedPurged => 'Déjà purgé ; irréversible';
	@override String get actionRetry => 'Réessayer';
	@override String get actionSignIn => 'Se reconnecter';
	@override String get error400Title => 'Requête refusée';
	@override String get error400Hint => 'Le contenu soumis n\'est pas acceptable. Vérifiez puis réessayez.';
	@override String get error401Title => 'Session expirée';
	@override String get error401Hint => 'Veuillez vous reconnecter puis réessayer.';
	@override String get error403Title => 'Application désactivée';
	@override String get error403Hint => 'Cette application ou son organisation est désactivée. Contactez votre administrateur.';
	@override String get error403ScopeTitle => 'Portée insuffisante';
	@override String get error403ScopeHint => 'Les identifiants actuels ne disposent pas de la portée requise pour cette opération.';
	@override String get error403BoundaryTitle => 'Hors limite d\'entreprise';
	@override String get error403BoundaryHint => 'Cette ressource n\'appartient pas à l\'entreprise ou à l\'espace de travail de l\'application actuelle.';
	@override String get error404Title => 'Ressource introuvable';
	@override String get error404Hint => 'La ressource n\'existe pas ou se trouve hors de votre périmètre d\'entreprise.';
	@override String get error409Title => 'Conflit d\'opération';
	@override String get error409Hint => 'Envoi en double ou l\'état a changé. Actualisez puis réessayez.';
	@override String get error422IdentityTitle => 'Identité non mappée';
	@override String get error422IdentityHint => 'Ce membre n\'a pas encore d\'identité externe liée. Liez-la d\'abord.';
	@override String get error429Title => 'Trop de requêtes';
	@override String get error429Hint => 'Limite de débit de l\'API d\'entreprise atteinte. Réessayez plus tard.';
	@override String get error500Title => 'Erreur interne du service';
	@override String get error500Hint => 'Le service est temporairement indisponible. Réessayez plus tard.';
	@override String get error503Title => 'Service indisponible';
	@override String get error503Hint => 'Le portail de sécurité de l\'entreprise est fermé. Réessayez plus tard.';
	@override String get errorUnboundTitle => 'Aucun canal d\'entreprise lié dans cette version';
	@override String get errorUnboundHint => 'Les API de gouvernance d\'entreprise exigent un justificatif Root au niveau système, qui n\'est jamais embarqué dans le client. Demandez à l\'exploitant de lier un canal.';
	@override String get errorNetworkTitle => 'Réseau indisponible';
	@override String get errorNetworkHint => 'Vérifiez votre connexion puis réessayez.';
	@override String get errorUnknownTitle => 'Résultat inconnu';
	@override String get errorUnknownHint => 'Le service a renvoyé un résultat non reconnu. Réessayez plus tard.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$fr_FR extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => 'Connexion à l\'espace entreprise…';
	@override String get statusErrorTitle => 'Impossible de charger l\'OA';
	@override String get statusErrorHint => 'Erreur réseau ou service momentanément indisponible. Réessayez plus tard.';
	@override String get statusExpiredTitle => 'Connexion expirée';
	@override String get statusExpiredHint => 'Le code d\'authentification unique OA a expiré ou a déjà été utilisé. Veuillez vous reconnecter.';
	@override String get statusLoggedOutTitle => 'Déconnecté de l\'OA';
	@override String get statusLoggedOutHint => 'La session OA est terminée. Une nouvelle authentification unique est requise.';
	@override String get statusMismatchTitle => 'Navigation hors de l\'OA entreprise bloquée';
	@override String get statusMismatchHint => 'Une adresse non autorisée a été détectée. Le chargement a été arrêté pour protéger votre compte.';
	@override String statusMismatchBlockedHost({required Object host}) => 'Bloqué : ${host}';
	@override String get statusOa401Title => 'Session OA non autorisée';
	@override String get statusOa401Hint => 'Le service OA a renvoyé « non autorisé ». Veuillez vous reconnecter.';
	@override String get actionRetry => 'Réessayer';
	@override String get actionRestartSso => 'Se reconnecter';
	@override String get webviewSlotHint => 'Conteneur de page OA (intégration en W3)';
	@override String get badgeDelegated => 'Via OA';
	@override String get markerNoE2ee => 'Hébergé par l\'entreprise · non chiffré de bout en bout';
	@override String senderVia({required Object origin}) => 'envoyé via ${origin}';
	@override String get ssoIssuing => 'Demande du code d\'authentification unique…';
	@override String ssoCountdown({required Object seconds}) => 'Code valide ${seconds} secondes. Connectez-vous rapidement.';
	@override String get workbenchTitle => 'Espace de travail';
	@override String get inboundTitle => 'Connexion avec identité OA';
	@override String get startInbound => 'Vérifier votre identité avec OA';
	@override String get accountChoice => 'Associez un compte IMBoy existant ou créez explicitement un nouveau compte.';
	@override String get confirmLink => 'Confirmer l’association de ce compte';
	@override String get useExistingAccount => 'Se connecter à un compte IMBoy existant';
	@override String get confirmCreate => 'Confirmer la création d’un compte IMBoy';
	@override String get apps => 'Apps';
	@override String get ssoInboundTitle => 'Connexion avec un compte tiers';
	@override String get ssoStartInbound => 'Se connecter avec votre compte d\'entreprise';
}

// Path: error
class _Translations$error$fr_FR extends Translations$error$zh_CN {
	_Translations$error$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'Redémarrage requis';
	@override String get pleaseCheckNetwork => 'Vérifiez vos paramètres réseau.';
	@override String get networkTroubleshootingStep1 => '1. Ouvrez les paramètres du téléphone et gardez le Wi-Fi activé.';
	@override String get networkTroubleshootingStep2 => '2. Ouvrez les paramètres du téléphone - Général - Données cellulaires et gardez les données cellulaires activées.';
	@override String get networkTroubleshootingStep3 => '3. Si toujours impossible de se connecter au réseau, vérifiez si le Wi-Fi du téléphone a accès à Internet ou contactez l\'opérateur réseau.';
	@override String get suggestCheckNetwork => 'Il est suggéré de vérifier les paramètres réseau.';
	@override String get e2eeErrTimeout => 'Délai de chiffrement dépassé. Vérifiez le réseau et réessayez.';
	@override String get e2eeErrNetwork => 'Erreur réseau, échec du chiffrement, message non envoyé';
	@override String get e2eeErrPolicyNotReady => 'La stratégie de chiffrement de bout en bout n\'est pas encore prête, veuillez réessayer plus tard';
	@override String get liveRoomTitleRequired => 'Titre requis';
}

// Path: group
class _Translations$group$fr_FR extends Translations$group$zh_CN {
	_Translations$group$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => 'Entrer dans le même groupe que les amis à proximité';
	@override String get enterTheGroup => 'Rejoindre ce groupe';
	@override String get groupAlias => 'Mon surnom dans ce groupe';
	@override String get groupAlbum => 'Album de groupe';
	@override String get groupDissolve => 'Dissoudre le groupe';
	@override String get groupLeave => 'Quitter le groupe';
	@override String get groupMembers => 'Membres du groupe';
	@override String get groupName => 'Nom du groupe';
	@override String get mutualGroupsWithHer => 'Groupes communs avec lui/elle';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'Invité d\'honneur';
	@override String get setAdmin => 'Définir comme administrateur';
	@override String get selectGroup => 'Sélectionner un groupe.';
	@override String get sureToDissolveGroup => 'Confirmer la dissolution du groupe ?';
	@override String get sureToLeaveGroup => 'Confirmer le départ du groupe ?';
	@override String get groupAlbumNameHint => 'Nom de l\'album';
	@override String get groupAlbumRenameTitle => 'Renommer l\'album';
	@override String get groupAlbumRenamed => 'Album renommé';
	@override String get groupAlbumUnnamed => 'Album sans nom';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} images';
	@override String get groupAlbumPhotoIdMissing => 'ID d\'image manquant, détails indisponibles';
	@override String get groupAlbumPhotoListTitle => 'Images de l\'album';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '${count} sélectionnés';
	@override String get groupAlbumPhotoEmpty => 'Aucune image';
	@override String get groupAlbumPhotoUrlMissing => 'Adresse de l\'image manquante, ouverture impossible';
	@override String get groupAlbumPhotoUrlInvalid => 'Adresse de l\'image invalide';
	@override String get groupAlbumPhotoDetailTitle => 'Détails de l\'image';
	@override String get groupAlbumPhotoSetCover => 'Couverture';
	@override String get groupAlbumPhotoPrev => 'Précédent';
	@override String get groupAlbumPhotoLikeCount => 'J\'aime';
	@override String get groupAlbumPhotoCommentCount => 'Commentaires';
	@override String get groupAlbumPhotoMyLike => 'Mon J\'aime';
	@override String get groupAlbumPhotoIdLabel => 'ID d\'image';
	@override String get e2eeKeyManagement => 'Gestion des clés E2EE';
	@override String get e2eeKeyManagementSubtitle => 'Sauvegarder, restaurer et gérer les clés E2EE';
	@override String get e2eeTitle => 'Chiffrement de bout en bout';
	@override String get e2eeEnableConfirm => 'Une fois activé, les messages du groupe seront chiffrés de bout en bout et lisibles uniquement sur les appareils des membres. Cette action est irréversible. Activer ?';
	@override String get enterGroupChat => 'Entrer dans le groupe';
	@override String get groupCreated => 'Groupe créé';
	@override String get groupCreatedSuccess => 'Groupe créé avec succès. Complétez les informations du groupe ou entrez-y directement';
	@override String get groupInfo => 'Informations du groupe';
	@override String get groupMemberRoleLabel => 'Membre';
	@override String get moreActions => 'Plus d\'actions';
	@override String noMemberWithRole({required Object roleName}) => 'Aucun ${roleName} pour le moment';
	@override String get perfectionGroupInfo => 'Compléter les informations du groupe';
	@override String get touchContactAddMember => 'Touchez un contact pour l\'ajouter comme membre du groupe';
	@override String get transferAndLeave => 'Transférer et quitter';
	@override String get sureToTransferAndLeave => 'Vous allez transférer la propriété et quitter ce groupe. Continuer ?';
	@override String get transferredButLeaveFailed => 'Propriété transférée, mais la sortie a échoué. Veuillez réessayer';
	@override String get noEligibleSuccessor => 'Aucun membre disponible pour le transfert';
	@override String get searchLoadedMembers => 'Rechercher uniquement les membres chargés';
}

// Path: groupCategory
class _Translations$groupCategory$fr_FR extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Catégories de groupe';
	@override String get createCategory => 'Créer une catégorie';
	@override String get categoryName => 'Nom de la catégorie';
	@override String get noCategory => 'Aucune catégorie';
	@override String get deleteCategory => 'Supprimer la catégorie';
	@override String get deleteCategoryConfirm => 'Supprimer cette catégorie ? Les groupes seront conservés.';
	@override String get categoryDeleted => 'Catégorie supprimée';
	@override String get renameCategory => 'Renommer la catégorie';
	@override String get categoryRenamed => 'Catégorie renommée';
	@override String get renameFailed => 'Échec du renommage. Réessayez.';
	@override String get deleteFailed => 'Échec de la suppression. Réessayez.';
	@override String get categoryDetailTip => 'Les groupes de cette catégorie se gèrent depuis la liste des groupes via « Déplacer dans la catégorie »';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$fr_FR extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Découvrir des groupes';
	@override String get searchHint => 'Rechercher des groupes publics';
	@override String get allCategories => 'Tout';
	@override String get sortPopular => 'Populaires';
	@override String get sortNewest => 'Plus récents';
	@override String get emptyTitle => 'Aucun groupe public pour le moment. Revenez plus tard.';
	@override String get searchEmpty => 'Aucun groupe public correspondant';
}

// Path: groupList
class _Translations$groupList$fr_FR extends Translations$groupList$zh_CN {
	_Translations$groupList$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'Tout';
	@override String get attrOwner => 'Créés';
	@override String get attrManager => 'Gérés';
	@override String get attrJoin => 'Rejoints';
	@override String get refresh => 'Actualiser';
}

// Path: groupSchedule
class _Translations$groupSchedule$fr_FR extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Événements de groupe';
	@override String get createSchedule => 'Créer un événement';
	@override String get scheduleTitle => 'Titre de l\'événement';
	@override String get selectDate => 'Choisir la date';
	@override String get selectTime => 'Choisir l\'heure';
	@override String get location => 'Lieu';
	@override String get noSchedule => 'Aucun événement';
	@override String get startTime => 'Début';
	@override String get endTime => 'Fin';
	@override String get participants => 'Participants';
	@override String get statusCancelled => 'Annulé';
	@override String get statusInProgress => 'En cours';
	@override String get statusNotStarted => 'Pas commencé';
	@override String get statusEnded => 'Terminé';
	@override String get cancelSuccess => 'Événement annulé';
	@override String get cancelFailed => 'Échec de l\'annulation. Réessayez plus tard.';
	@override String get confirmAttend => 'Participer';
	@override String get declineAttend => 'Refuser';
	@override String get cancelSchedule => 'Annuler l\'événement';
	@override String get scheduleIdMissing => 'ID de l\'événement manquant, détails indisponibles';
	@override String get untitledSchedule => 'Événement sans titre';
	@override String get cardViewAndAttend => 'Voir les détails et confirmer';
	@override String allParticipants({required Object count}) => 'Tous les participants (${count})';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total} participants';
	@override String get cardViewDetail => 'Voir les détails';
	@override String get collapseParticipants => 'Réduire';
	@override String duration({required Object minutes}) => 'Durée prévue : ${minutes} minutes';
	@override String get hintToday => 'Aujourd\'hui';
	@override String get hintTomorrow => 'Demain';
	@override String get organizer => 'Organisateur';
	@override String get participantAttending => 'Participe';
	@override String get participantDeclined => 'Refusé';
	@override String get participantPending => 'En attente';
	@override String remindBefore({required Object minutes}) => 'Rappel ${minutes} minutes avant le début';
	@override String get sectionLater => 'Plus tard';
	@override String get sectionThisWeek => 'Cette semaine';
	@override String get sectionToday => 'Aujourd\'hui';
	@override String startsHint({required Object hint, required Object time}) => 'Commence ${hint} à ${time}';
}

// Path: groupTag
class _Translations$groupTag$fr_FR extends Translations$groupTag$zh_CN {
	_Translations$groupTag$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Étiquettes de groupe';
	@override String get addTag => 'Ajouter une étiquette';
	@override String get tagName => 'Nom de l\'étiquette';
	@override String get noTag => 'Aucune étiquette';
	@override String get removeTitle => 'Supprimer l\'étiquette';
	@override String get removeConfirm => 'Supprimer cette étiquette ?';
}

// Path: groupTask
class _Translations$groupTask$fr_FR extends Translations$groupTask$zh_CN {
	_Translations$groupTask$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tâches';
	@override String get createTask => 'Créer une tâche';
	@override String get editTask => 'Modifier la tâche';
	@override String get taskTitle => 'Titre de la tâche';
	@override String get taskDescription => 'Description';
	@override String get deadline => 'Échéance';
	@override String get noDeadline => 'Sans échéance';
	@override String get noTask => 'Aucune tâche';
	@override String get all => 'Toutes';
	@override String get pending => 'En cours';
	@override String get completed => 'Terminées';
	@override String get taskSubmitted => 'Tâche soumise';
	@override String get submitTask => 'Soumettre la tâche';
	@override String get overdue => 'En retard';
	@override String daysLeft({required Object days}) => 'Échéance dans ${days} j';
	@override String hoursLeft({required Object hours}) => 'Échéance dans ${hours} h';
	@override String get dueSoon => 'Échéance proche';
	@override String get submitFailed => 'Échec de l\'envoi. Réessayez plus tard.';
	@override String get pendingReview => 'En attente de validation';
	@override String get taskIdMissing => 'ID de tâche manquant, détails indisponibles';
	@override String get taskIdMissingSubmit => 'ID de tâche manquant, envoi impossible';
	@override String publishedAt({required Object time}) => 'Publié ${time}';
	@override String completedAt({required Object time}) => 'Terminé ${time}';
}

// Path: groupVote
class _Translations$groupVote$fr_FR extends Translations$groupVote$zh_CN {
	_Translations$groupVote$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sondage de groupe';
	@override String get createVote => 'Créer un sondage';
	@override String get voteTitle => 'Titre du sondage';
	@override String get noVote => 'Aucun sondage';
	@override String get voteEnded => 'Sondage terminé';
	@override String totalVotes({required Object count}) => '${count} votes au total';
	@override String get voteSuccess => 'Vote enregistré';
	@override String get cancelVoteSuccess => 'Vote retiré';
	@override String get eachOptionPerLine => 'Une option par ligne';
	@override String get statusInProgress => 'En cours';
	@override String get updateVote => 'Modifier le sondage';
	@override String get cancelMyVote => 'Retirer mon vote';
	@override String get voteIdMissing => 'ID du sondage manquant, détails indisponibles';
	@override String participantCount({required Object count}) => 'Participants : ${count}';
	@override String get singleChoice => 'Choix unique';
	@override String get multipleChoice => 'Choix multiple';
	@override String get endVote => 'Clôturer le vote';
	@override String get alreadyVoted => 'Voté';
	@override String selectedCount({required Object count}) => '${count} sélectionnés';
	@override String voteCount({required Object count}) => '${count} voix';
}

// Path: main
class _Translations$main$fr_FR extends Translations$main$zh_CN {
	_Translations$main$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => 'Actifs totaux';
	@override String get album => 'Album photo';
	@override String get appSize => 'Taille de l\'application';
	@override String get arSa => 'Arabe (Arabie saoudite)';
	@override String get audio => 'Son';
	@override String get barcodeFound => 'Code-barres trouvé !';
	@override String get botQianFan => 'Robot Qianfan';
	@override String get liveRoomWhipLabel => 'URL d\'émission WHIP';
	@override String get liveRoomWhepLabel => 'URL de réception WHEP';
	@override String get cache => 'Mémoire cache';
	@override String get camera => 'Appareil photo';
	@override String changeParam({required Object param}) => 'Modifier ${param}';
	@override String get chooseFromAlbum => 'Choisir depuis l\'album';
	@override String get clean => 'Nettoyer';
	@override String codeSentToParam({required Object param}) => 'Le code de vérification a été envoyé à ${param}.';
	@override String get collected => 'Ajouté aux favoris';
	@override String get completed => 'Terminé';
	@override String get copied => 'Copié';
	@override String get darkModel => 'Mode sombre';
	@override String get deDd => 'Allemand (Allemagne)';
	@override String get disable => 'Désactiver';
	@override String get enUs => 'Anglais (États-Unis)';
	@override String get enable => 'Activer';
	@override String get expired => 'Expiré';
	@override String get e2eeCollectRotating => 'Rotation des clés en cours, veuillez réessayer plus tard';
	@override String get e2eeCollectUnsupported => 'Le serveur ne prend pas encore en charge les favoris chiffrés de bout en bout, veuillez mettre à jour le serveur';
	@override String get favorites => 'Favoris';
	@override String get female => 'Femme';
	@override String get followSystem => 'Suivre le système';
	@override String get frFr => 'Français (France)';
	@override String get from => 'De';
	@override String get good => 'Très bien';
	@override String get hangup => 'Raccrocher';
	@override String get iAm => 'Je suis';
	@override String get itIt => 'Italien (Italie)';
	@override String get jaJp => 'Japonais (Japon)';
	@override String get keepSecret => 'Confidentiel';
	@override String get lastActiveTime => 'Dernière activité';
	@override String get lastSeenHide => 'Masquer le statut en ligne';
	@override String get lastSeenNever => 'Jamais connecté';
	@override String lastSeenWeeksAgo({required Object param}) => 'Connecté il y a ${param} semaines.';
	@override String lastSeenExactTime({required Object param}) => 'Dernière connexion : ${param}.';
	@override String get licenseAgreement => '« Accord de licence et de service »';
	@override String get loudspeaker => 'Haut-parleur';
	@override String get makeYourselfInvisible => 'Rendre invisible';
	@override String get makeYourselfVisible => 'Rendre visible';
	@override String get male => 'Homme';
	@override String get manage => 'Gérer';
	@override String get markStar => 'Favori';
	@override String get multiSelect => 'Sélection multiple';
	@override String get myFavorites => 'Mes favoris';
	@override String get myLive => 'Mon direct';
	@override String get name => 'Nom';
	@override String numUnit({required Object param}) => '${param} unités';
	@override String get openInBrowser => 'Ouvrir dans le navigateur';
	@override String get or => 'Ou';
	@override String get otherParty => 'Votre interlocuteur';
	@override String get packageSize => 'Taille du paquet';
	@override String get peerHasHungUp => 'Votre interlocuteur a raccroché.';
	@override String get play => 'Lire';
	@override String pleaseInputParam({required Object param}) => 'Entrez ${param}';
	@override String get pleaseSelect => 'Sélectionnez';
	@override String get quote => 'Citer';
	@override String get recentlyUsed => 'Récemment utilisé';
	@override String get releaseEnd => 'Relâcher pour terminer';
	@override String get memberDetail => 'Détails du membre';
	@override String get replied => 'Répondu';
	@override String get ringing => 'Sonnerie...';
	@override String get ruRu => 'Russe (Russie)';
	@override String selectedCount({required Object count}) => 'Sélectionné (${count})';
	@override String get selected => 'Sélectionné';
	@override String get sent => 'Envoyé';
	@override String get sentByMe => 'Envoyé par moi';
	@override String setParam({required Object param}) => 'Définir ${param}';
	@override String get setting => 'Paramètres';
	@override String get siginQ => 'Vous avez déjà un compte ?';
	@override String get source => 'Source';
	@override String get speakingTooShort => 'Durée d\'enregistrement trop courte.';
	@override String get speed => 'Vitesse';
	@override String get stillNeeded => 'Encore besoin de';
	@override String get storageSpace => 'Espace de stockage';
	@override String get text => 'Texte';
	@override String get thisWeek => 'Cette semaine';
	@override String get titleMine => 'Moi';
	@override String get tooBad => 'Trop mauvais';
	@override String get tryAgainQ => 'Voulez-vous réessayer ?';
	@override String get type => 'Type';
	@override String get unanswered => 'Sans réponse';
	@override String get unnamed => 'Sans nom';
	@override String get usedSpace => 'Espace utilisé';
	@override String get you => 'Vous';
	@override String get zhCn => 'Chinois simplifié';
	@override String get zhHant => 'Chinois traditionnel';
	@override String get bound => 'Lié';
	@override String get correct => 'Correcte';
	@override String get pendingInput => 'En attente de saisie';
	@override String get lengthCheck => 'Vérification de la longueur';
	@override String get bugReport => 'Rapport d\'erreur';
	@override String get deleting => 'Suppression en cours...';
	@override String get publish => 'Publier';
	@override String get privacyPolicy => 'Politique de confidentialité';
	@override String get termsOfService => 'Conditions d\'utilisation';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'Par défaut du système';
	@override String get gradientBlue => 'Dégradé bleu';
	@override String get gradientPurple => 'Dégradé violet';
	@override String get copiedToClipboard => 'Copié dans le presse-papiers.';
	@override String get destroyTime => 'Délai de destruction';
	@override String get previewEffect => 'Effet de prévisualisation';
	@override String get thisIsTitleText => 'Ceci est un texte de titre';
	@override String get thisIsAuxiliaryText => 'Ceci est un texte auxiliaire';
	@override String get toBeCompleted => 'À compléter';
	@override String get availableCount => 'Disponible';
	@override String get mostUsed => 'Les plus utilisés';
	@override String get school => 'École';
	@override String get hobbiesAndInterests => 'Loisirs et intérêts';
	@override String get interests => 'Centres d\'intérêt';
	@override String get selectFromAlbum => 'Sélectionner depuis l\'album';
	@override String get volumeUp => 'Augmenter le volume';
	@override String get volumeDown => 'Baisser le volume';
	@override String fastRewind({required Object seconds}) => 'Retour rapide de ${seconds} secondes';
	@override String get pleaseTryAgain => 'Réessayez.';
	@override String get secret => 'Confidentiel';
	@override String get takePhoto => 'Prendre une photo';
	@override String get deletingInProgressPleaseWait => 'Suppression en cours. Veuillez patienter...';
	@override String get collecting => 'Ajout aux favoris...';
	@override String get user => 'Utilisateur';
	@override String get recommended => 'Recommandé';
	@override String get larger => 'Plus grand';
	@override String get fillIn => 'Remplir';
	@override String get msgProtectedByComplianceKey => 'Message protégé par clé de conformité';
	@override String inviterLabel({required Object uid}) => 'Invité par : ${uid}';
	@override String inviteeLabel({required Object uid}) => 'Invité : ${uid}';
	@override String get mySentTab => 'Envoyées';
	@override String get reject => 'Refuser';
	@override String get myOrders => 'Commandes';
	@override String get purchaseUnlockHint => 'Après achat, accédez à l\'historique et aux nouveautés du canal.';
	@override String get payingDots => 'Paiement...';
	@override String get purchaseAndUnlock => 'Acheter et déverrouiller';
	@override String get orderDetail => 'Détails de la commande';
	@override String orderAmountLabel({required Object currency, required Object amount}) => 'Montant : ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => 'Prix : ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'Gestion des clés E2EE';
	@override String get e2eeRecoveryMethods => 'Méthodes de restauration';
	@override String get e2eeDangerousOps => 'Actions sensibles';
	@override String get e2eeKeyIdLabel => 'ID de clé';
	@override String get e2eeWarnIrreversible => '• Action irréversible';
	@override String get e2eeWarnNeedRestoreOrNew => '• Restaurer depuis une sauvegarde ou générer une nouvelle clé';
	@override String get gotIt => 'Compris';
	@override String get webQRLoggingIn => 'Connexion...';
	@override String get webQRExpired => 'QR code expiré';
	@override String get webQRRefresh => 'Actualiser le QR code';
	@override String get webSwitchToQR => 'Connexion par QR code';
	@override String get e2eeErrDefault => 'Échec E2EE, message non envoyé';
	@override String get e2eeErrPeerDeviceNotReady => 'L\'installation de sécurité n\'est pas terminée sur l\'appareil de certains membres, message non envoyé ; réessayez plus tard';
	@override String get liveRoomTitleLabel => 'Titre du live';
	@override String get liveRoomTitleHint => 'Titre du live';
	@override String get lightModel => 'Mode clair';
	@override String get complianceKeyInfoAlgorithm => 'Algorithme';
	@override String get complianceKeyInfoChangedWarning => '⚠️ La clé publique de conformité fournie par le serveur ne correspond pas à l\'épinglage local ! Si cette rotation n\'est pas voulue par l\'administrateur, contactez-le immédiatement et cessez d\'envoyer des messages chiffrés.';
	@override String get complianceKeyInfoFetchedAt => 'Récupérée le';
	@override String get complianceKeyInfoFingerprint => 'Empreinte de la clé publique';
	@override String get complianceKeyInfoHint => 'La clé d\'audit de conformité sert au double chiffrement du mode compliance_e2ee. Si l\'empreinte ci-dessus diffère de celle publiée par l\'administrateur, le serveur a peut-être été altéré.';
	@override String get complianceKeyInfoKeyId => 'ID de la clé';
	@override String get complianceKeyInfoLocalPin => 'Épinglage local (TOFU)';
	@override String get complianceKeyInfoPinnedAt => 'Épinglée le';
	@override String get complianceKeyInfoPinnedNone => 'Pas encore épinglée (épinglage automatique lors de la prochaine récupération)';
	@override String get complianceKeyInfoRefreshFailed => 'Échec de la récupération. Vérifiez le réseau et réessayez';
	@override String get complianceKeyInfoServerKey => 'Clé publique fournie par le serveur';
	@override String get complianceKeyInfoTitle => 'Clé d\'audit de conformité';
	@override String get e2eeErrComplianceChanged => 'La clé d\'audit de conformité a changé, message non envoyé. Confirmez la rotation puis réessayez';
	@override String get e2eeErrComplianceUnavailable => 'Clé de conformité momentanément indisponible, message non envoyé. Réessayez plus tard';
	@override String get e2eeErrComplianceExpired => 'La clé de conformité a expiré, veuillez contacter l\'administrateur';
	@override String get complianceKeyRotationConfirmed => 'Rotation de la clé de conformité confirmée, le message peut être renvoyé';
	@override String get complianceKeyRotationNoPending => 'Aucun changement de clé en attente de confirmation';
	@override String get e2eeErrDeviceNotReady => 'L\'initialisation de sécurité de cet appareil n\'est pas terminée. Déconnectez-vous, reconnectez-vous puis réessayez';
	@override String get e2eeErrProtocolMismatch => 'Configuration du protocole de chiffrement anormale. Mettez à jour l\'application puis réessayez';
	@override String get e2eeErrPeerSuiteUnsupported => 'L\'appareil du destinataire ne prend pas en charge la suite de chiffrement requise, message non envoyé. Demandez-lui de mettre à jour l\'application puis réessayez';
	@override String get e2eeErrSessionExportFailed => 'Échec de la génération de la clé de session de groupe. Réessayez plus tard';
	@override String get safetyNumberCopied => 'Copié';
	@override String get safetyNumberCopy => 'Copier';
	@override String get safetyNumberHint => 'Comparez le code de sécurité avec votre correspondant en personne ou par téléphone. S\'il correspond, vos communications ne sont pas interceptées par un intermédiaire ; dans le cas contraire, arrêtez immédiatement la conversation et vérifiez son identité par un autre canal. L\'état de vérification n\'est conservé que sur cet appareil.';
	@override String get safetyNumberMarkVerified => 'Marquer comme vérifié';
	@override String get safetyNumberMarkedVerified => 'Marqué comme vérifié';
	@override String get safetyNumberNoDevices => 'Votre correspondant n\'a pas encore activé le chiffrement de bout en bout';
	@override String get safetyNumberPeerDevice => 'Appareil du correspondant';
	@override String get safetyNumberReportRejected => 'Le serveur a rejeté cet événement de vérification (signature ou horodatage incorrect) ; non marqué';
	@override String get safetyNumberReportUnavailable => 'Informations d\'appareil indisponibles ; non signalé';
	@override String get safetyNumberVerified => '✓ Vérifié';
	@override String get safetyNumberNotVerified => 'Non vérifié';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} appareil(s)';
	@override String get safetyNumberReporting => 'Envoi du résultat de vérification...';
	@override String get safetyNumberTitle => 'Vérification du code de sécurité';
	@override String get safetyNumberVerifyFailed => 'Échec de la récupération du code de sécurité. Réessayez plus tard';
	@override String get complianceKeyNotConfigured => 'Aucune clé d\'audit de conformité configurée pour ce déploiement';
	@override String get mineContent => 'Mes contenus';
	@override String get mineCommonEntries => 'Accès rapide';
	@override String get mineManagementSupport => 'Gestion et assistance';
	@override String get mineSettingsSupport => 'Réglages et assistance';
	@override String get mineStorageUsage => 'Gérer le stockage';
}

// Path: mention
class _Translations$mention$fr_FR extends Translations$mention$zh_CN {
	_Translations$mention$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => 'Tout le monde';
	@override String get mentionAllHint => 'Notifier tous les membres du groupe';
	@override String get noMatchedMember => 'Aucun membre correspondant';
	@override String get title => '@Mentions';
	@override String get noMention => 'Aucune @mention';
	@override String get allRead => 'Tout marquer lu';
	@override String get mentionAllDenied => 'Seuls les administrateurs peuvent @tout';
	@override String get navInfoMissing => 'Position du message manquante, navigation impossible';
	@override String get pickButtonTooltip => 'Mentionner un membre';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$fr_FR extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'Terminé';
	@override String confirmWithCount({required Object count}) => 'Terminé (${count})';
	@override String selectedCount({required Object count}) => '${count} sélectionnés';
	@override String get emptyFriends => 'Aucun ami';
	@override String get tagLoadFailed => 'Échec du chargement des étiquettes';
	@override String get searchHint => 'Rechercher un ami';
}

// Path: momentNotify
class _Translations$momentNotify$fr_FR extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Interactions';
	@override String get emptyTitle => 'Aucune nouvelle notification';
	@override String get emptyHint => 'Les « J\'aime » et commentaires de vos amis s\'affichent ici';
	@override String get actionLike => 'a aimé votre moment';
	@override String get actionComment => 'a commenté';
	@override String get markAllRead => 'Tout marquer lu';
	@override String get clearAll => 'Tout effacer';
	@override String get clearConfirmTitle => 'Effacer toutes les notifications ?';
	@override String get clearConfirmMessage => 'Action irréversible';
	@override String get confirm => 'OK';
	@override String get cancel => 'Annuler';
	@override String get delete => 'Supprimer';
	@override String get loadFailed => 'Échec du chargement. Réessayez plus tard.';
}

// Path: organization
class _Translations$organization$fr_FR extends Translations$organization$zh_CN {
	_Translations$organization$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$fr_FR common = _Translations$organization$common$fr_FR._(_root);
	@override late final _Translations$organization$home$fr_FR home = _Translations$organization$home$fr_FR._(_root);
	@override late final _Translations$organization$detail$fr_FR detail = _Translations$organization$detail$fr_FR._(_root);
	@override late final _Translations$organization$members$fr_FR members = _Translations$organization$members$fr_FR._(_root);
	@override late final _Translations$organization$invitations$fr_FR invitations = _Translations$organization$invitations$fr_FR._(_root);
	@override late final _Translations$organization$departments$fr_FR departments = _Translations$organization$departments$fr_FR._(_root);
	@override late final _Translations$organization$picker$fr_FR picker = _Translations$organization$picker$fr_FR._(_root);
	@override late final _Translations$organization$inviteColleagues$fr_FR inviteColleagues = _Translations$organization$inviteColleagues$fr_FR._(_root);
	@override late final _Translations$organization$inviteQr$fr_FR inviteQr = _Translations$organization$inviteQr$fr_FR._(_root);
	@override late final _Translations$organization$directory$fr_FR directory = _Translations$organization$directory$fr_FR._(_root);
	@override late final _Translations$organization$memberDetail$fr_FR memberDetail = _Translations$organization$memberDetail$fr_FR._(_root);
	@override late final _Translations$organization$manage$fr_FR manage = _Translations$organization$manage$fr_FR._(_root);
	@override late final _Translations$organization$contactEntry$fr_FR contactEntry = _Translations$organization$contactEntry$fr_FR._(_root);
	@override late final _Translations$organization$hub$fr_FR hub = _Translations$organization$hub$fr_FR._(_root);
	@override late final _Translations$organization$wsMembers$fr_FR wsMembers = _Translations$organization$wsMembers$fr_FR._(_root);
	@override late final _Translations$organization$tools$fr_FR tools = _Translations$organization$tools$fr_FR._(_root);
	@override late final _Translations$organization$chart$fr_FR chart = _Translations$organization$chart$fr_FR._(_root);
	@override late final _Translations$organization$experienceUi$fr_FR experienceUi = _Translations$organization$experienceUi$fr_FR._(_root);
}

// Path: passport
class _Translations$passport$fr_FR extends Translations$passport$zh_CN {
	_Translations$passport$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'Afficher l\'historique de connexion';
	@override String get hintEmail => 'Veuillez entrer votre adresse e-mail';
	@override String get hintMobile => 'Veuillez entrer votre numéro de téléphone';
	@override String get hintPassword => 'Veuillez entrer le mot de passe';
	@override String get hintVerifyCode => 'Veuillez entrer le code de vérification';
	@override String get getVerifyCode => 'Obtenir le code';
	@override String get oneKeyLogin => 'Connexion en un clic';
	@override String get qrCodeExpired => 'QR code expiré, veuillez le scanner à nouveau';
	@override String get qrCodeUsed => 'Ce QR code a déjà été utilisé';
	@override String get qrConnecting => 'Connexion...';
	@override String get qrLoginAction => 'Confirmer la connexion';
	@override String get qrLoginCancelled => 'Connexion annulée';
	@override String get qrLoginCancelledByMe => 'Vous avez annulé la connexion';
	@override String get qrLoginConfirming => 'Connexion en cours...';
	@override String get qrLoginLoggedIn => 'Connecté';
	@override String get qrLoginSuccess => 'Connexion réussie';
	@override String get qrWebLoginDesc => 'Confirmez-vous la connexion à ce compte depuis le Web ?';
	@override String get qrWebLoginTitle => 'Confirmation de connexion Web';
	@override String get alipayNotSupportedWeb => 'Connexion Alipay non prise en charge sur le web';
	@override String get oneKeyNotSupportedWeb => 'Connexion en un clic non prise en charge sur le web';
	@override String get oneKeyInitFailed => 'Échec de l\'initialisation de la connexion en un clic, réessayez plus tard';
	@override String get oneKeyNoSimCard => 'Le réseau actuel n\'est pas pris en charge ou le téléphone n\'a pas de carte SIM';
	@override String get cannotGetScreenSize => 'Impossible d\'obtenir la taille de l\'écran';
	@override String get oneKeyFailedRetry => 'Échec de la connexion en un clic, vérifiez le réseau et réessayez';
}

// Path: splash
class _Translations$splash$fr_FR extends Translations$splash$zh_CN {
	_Translations$splash$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get slogan => 'Communiquez librement';
}

// Path: talkRecord
class _Translations$talkRecord$fr_FR extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => 'Préparation du transfert';
	@override String get uploadProgressUpload => 'Transfert audio';
	@override String get uploadProgressConfirm => 'Confirmation audio';
	@override String get uploadProgressSubmitting => 'Envoi pour enregistrement';
	@override String get uploadProgressCompleted => 'Envoyé ; traitement audio en attente';
	@override String get uploadProgressFailed => 'Transfert incomplet ; réessayez';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => 'Segments confirmés : ${confirmed}/${total}';
	@override String get aiServicesTitle => 'Services IA';
	@override String get aiServicesSubtitle => 'Utilisez vos propres comptes API. Les fournisseurs facturent l’utilisation.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Zhipu GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => 'Transcription audio et étiquettes temporaires de locuteurs';
	@override String get aiZhipuPurpose => 'Brouillons de synthèse, décisions et actions';
	@override String get aiConfigured => 'Configuré sur cet appareil';
	@override String get aiNotConfigured => 'Non configuré';
	@override String get aiLoading => 'Lecture de la configuration locale…';
	@override String get aiDeviceOnlyNotice => 'Les clés sont chiffrées uniquement pour ce compte sur cet appareil. Aucun envoi à IMBoy, sauvegarde cloud ou transfert vers un autre appareil. Saisissez-les à nouveau sur un nouvel appareil.';
	@override String get aiEnterprisePolicyNotice => 'Enregistrer une clé n’autorise pas le traitement externe. Les enregistrements d’entreprise nécessitent l’autorisation de la politique d’entreprise et un consentement pour chaque traitement.';
	@override String get aiMaxNotice => 'Utilise l’API générale Zhipu, facturée séparément. L’abonnement annuel Coding Plan Max ne couvre pas automatiquement cet usage. Les transcriptions seront envoyées à Zhipu.';
	@override String get aiAudioExternalNotice => 'La transcription envoie l’audio à MiniMax et peut être payante. Chaque requête est limitée à 500 secondes et 50 Mo ; le traitement vérifie et découpe l’audio.';
	@override String get aiValidationNotice => 'L’enregistrement ne valide pas la clé et n’envoie ni audio ni texte. Une validation réelle peut être payante et nécessite une confirmation distincte.';
	@override String get aiAccountChanged => 'Votre compte ou déploiement a changé. Revenez en arrière et rouvrez cette page. La saisie a été effacée.';
	@override String get aiCredentialChanged => 'La configuration locale a changé ou reste incomplète. Ressaisissez et enregistrez la clé, ou revenez en arrière pour réessayer.';
	@override String get aiInvalidKey => 'Saisissez 16 à 4096 caractères ASCII sans espaces, sauts de ligne ni caractères de contrôle.';
	@override String get aiStorageFailed => 'Impossible de lire ou d’écrire dans le stockage sécurisé. Configuration non confirmée. Réessayez ; aucun stockage en clair ne sera utilisé.';
	@override String get aiUnsupportedPlatform => 'Le stockage sécurisé n’est pas encore vérifié sur cette plateforme. L’enregistrement de clés est indisponible.';
	@override String get aiKeyPlaceholder => 'Saisir la clé API';
	@override String get aiReplacePlaceholder => 'Saisir une nouvelle clé API ; la clé existante n’est jamais préremplie';
	@override String get aiSaveAction => 'Enregistrer sur cet appareil';
	@override String get aiReplaceAction => 'Remplacer la clé locale';
	@override String get aiDeleteAction => 'Supprimer la clé locale';
	@override String get aiSaving => 'Enregistrement…';
	@override String get aiSaved => 'Enregistré sur cet appareil. La clé n’a pas été validée.';
	@override String get aiDeleted => 'Configuration locale supprimée. Les enregistrements et résultats existants sont conservés.';
	@override String get aiReplaceTitle => 'Remplacer la clé locale ?';
	@override String get aiReplaceNotice => 'Remplace uniquement la configuration de ce service pour ce compte sur cet appareil. Les autres comptes et enregistrements ne sont pas modifiés.';
	@override String get aiDeleteTitle => 'Supprimer la clé locale ?';
	@override String get aiDeleteNotice => 'Arrête les nouvelles requêtes à ce service. Les enregistrements et résultats sont conservés. Les requêtes déjà envoyées au fournisseur ne peuvent pas être rappelées.';
	@override String get aiCancel => 'Annuler';
	@override String get aiDoubaoTitle => 'Doubao Speech 2.0';
	@override String get aiDoubaoPurpose => 'Transcription audio et étiquettes temporaires des locuteurs';
	@override String get aiDoubaoExternalNotice => 'La transcription envoie l’audio à Volcengine Doubao Speech et peut entraîner des frais. Configurez une clé API sur cet appareil ; les clés MiniMax ne sont jamais réutilisées.';
	@override String get aiDoubaoPendingNotice => 'La transcription Doubao n’est pas encore raccordée. Seuls les paramètres locaux peuvent être enregistrés. Cela ne vérifie pas la connexion et n’active pas la transcription.';
	@override String get aiProviderPending => 'Le fournisseur traite encore la demande. Progression enregistrée. Reprenez plus tard pour consulter, sans renvoyer l’audio.';
	@override String get aiProviderCancel => 'Arrêter la transcription';
	@override String get aiProviderCancelNotice => 'Révoque les accès IMBoy à la source et aux opérations. L’arrêt du fournisseur ou le remboursement ne sont pas garantis.';
	@override String get aiProviderResubmit => 'Renvoyer l’audio';
	@override String get aiProviderResubmitNotice => 'Crée une nouvelle transcription avec un risque de double facturation. La demande initiale reste. Renvoyer et consentir à ce traitement ?';
	@override String get aiProviderCancelled => 'Transcription arrêtée. L’audio existant est conservé.';
	@override String get aiProviderResumePreparation => 'Continuer la préparation';
	@override String get aiProviderResumeNotice => 'La tâche initiale n’a pas été envoyée. Préparez à nouveau la source audio avec les autorisations et le consentement actuels.';
	@override String get actionDelete => 'Supprimer la note';
	@override String get actionExport => 'Exporter le texte';
	@override String get actionPendingIntegration => 'Cette action sera branchée dans une version ultérieure (partage/export/suppression seront ouverts après intégration des modules concernés) ; cette version n\'offre que le point d\'entrée.';
	@override String get actionShare => 'Gérer le partage';
	@override String get aiAsrOptionalNotice => 'La transcription IA est une fonction facultative. MiniMax est utilisable pour l\'instant. L\'enregistrement seul ne requiert aucune clé IA.';
	@override String get aiAsrProvider => 'Service de transcription';
	@override String get aiProcessSummarize => 'Résumé sur cet appareil / continuer';
	@override String get aiProcessTranscribe => 'Transcription sur cet appareil / continuer';
	@override String get aiProcessingBalance => 'Solde insuffisant chez le fournisseur. Progression conservée et arrêt ; aucun renvoi automatique.';
	@override String get aiProcessingComplete => 'Le résultat a été transmis ; vérifiez le texte original et le brouillon de résumé.';
	@override String get aiProcessingConsent => 'L\'app ne soumet et n\'interroge qu\'au premier plan. Après acceptation par le fournisseur, le traitement et la facturation peuvent se poursuivre hors de l\'app. À chaque étape, autorisations et consentement en cours sont revérifiés. Avec un identifiant de tâche fournisseur existant, seule l\'interrogation a lieu ; sans identifiant et sans résultat connu, tout est arrêté sans nouvelle soumission automatique. Les indications locales ne garantissent aucun plafond de frais du compte.';
	@override String get aiProcessingKeyInvalid => 'Clé refusée par le fournisseur. Vérifiez la configuration de cet appareil dans Réglages → Services IA ; arrêt, aucun renvoi automatique.';
	@override String get aiProcessingRunning => 'Traitement en cours sur cet appareil ; laissez cette page ouverte.';
	@override String get aiProcessingStopped => 'Traitement arrêté, l\'enregistrement est conservé. Vérifiez la clé, les autorisations, la configuration et les entrées de cet appareil ; si un envoi a eu lieu sans confirmation du résultat, aucun nouvel appel automatique n\'est effectué.';
	@override String get aiProcessingUnknown => 'Résultat inconnu chez le fournisseur, facturation possible. L\'envoi est arrêté ; les frais et l\'exécution d\'origine doivent être vérifiés manuellement, sans relance directe.';
	@override String get aiUnknownRecoveryConfirm => 'Vérifié ; j\'accepte un risque de double facturation';
	@override String get aiUnknownRecoveryIntents => 'Numéro de segment / identifiant de requête inconnu';
	@override String get aiUnknownRecoveryNotice => 'Le résultat et les frais des anciennes requêtes ci-dessous ne peuvent être vérifiés ; une facturation a peut-être déjà eu lieu. Après confirmation, une nouvelle exécution est créée pour la même tâche et seuls les segments non confirmés sont redemandés ; une double facturation est possible. Les faits et résultats inconnus d\'origine sont conservés. Annuler n\'envoie aucune requête de récupération.';
	@override String get aiUnknownRecoveryRun => 'Exécution d\'origine';
	@override String get aiUnknownRecoveryTitle => 'Vérifier l\'exécution inconnue et redemander';
	@override String get barControlsUnavailable => 'Les commandes d\'enregistrement sont fournies par le module dédié ; cette version n\'affiche qu\'un espace réservé';
	@override String get barExpandHint => 'Voir l\'état de l\'enregistrement';
	@override String get barInterrupted => 'Enregistrement interrompu · reprise manuelle requise';
	@override String get barOriginOrgFallback => 'Espace d\'entreprise';
	@override String get barOriginPersonal => 'Espace personnel';
	@override String get barOriginPrefix => 'de';
	@override String get barPaused => 'En pause, non compté dans la durée';
	@override String get barRecording => 'Enregistrement en cours · sauvegarde locale par segments';
	@override String get changeConfirmAction => 'Confirmer le changement';
	@override String get changeConfirmClearParticipants => 'Les sélections de participants non applicables au nouvel emplacement seront effacées';
	@override String get changeConfirmKeepTitle => 'Le titre et les notes renseignés seront conservés';
	@override String get changeConfirmRecheck => 'Le mode de traitement sera revérifié selon les capacités du nouvel emplacement';
	@override String changeConfirmTarget({required Object name}) => 'Sera enregistré dans : ${name}';
	@override String get changeConfirmTitle => 'Changer l\'emplacement d\'enregistrement';
	@override String get cleanupBlockedHoldBody => 'La note est supprimée ; la pièce jointe est protégée par un gel légal. Le nettoyage reprendra après la levée du gel.';
	@override String get cleanupBlockedHoldTitle => 'Protégé par un gel légal';
	@override String get cleanupBlockedRetentionBody => 'La note est supprimée ; la pièce jointe est protégée par des règles de conservation. Le nettoyage reprendra après expiration de la durée.';
	@override String get cleanupBlockedRetentionTitle => 'Durée de conservation non écoulée';
	@override String get cleanupCompleteBody => 'La note et les pièces jointes sont entièrement nettoyées.';
	@override String get cleanupCompleteTitle => 'Nettoyage terminé';
	@override String get cleanupFailedBody => 'Le nettoyage des pièces jointes est inachevé. Actualisez l\'état ; si les conditions sont remplies, le nettoyage peut être relancé.';
	@override String get cleanupFailedTitle => 'Échec du nettoyage';
	@override String get cleanupNoneBody => 'La note n\'est pas encore entrée dans le processus de nettoyage.';
	@override String get cleanupNoneTitle => 'Nettoyage non soumis';
	@override String get cleanupPendingBody => 'Soumis à la file de nettoyage ; l\'inscription en file ne signifie pas que les octets des pièces jointes sont déjà supprimés.';
	@override String get cleanupPendingTitle => 'Nettoyage en cours';
	@override String get cleanupProcessorUnconfirmed => 'La tâche de traitement est encore en arrêt ou en vérification ; la purge des copies audio temporaires n\'est pas confirmée. Actualisez pour voir l\'avancement.';
	@override String get cleanupRetainedBody => 'Certaines pièces jointes sont encore référencées par d\'autres usages légitimes et ne sont pas supprimées physiquement pour l\'instant.';
	@override String get cleanupRetainedTitle => 'Pièces jointes encore référencées';
	@override String get cleanupRetryAccepted => 'Relance soumise ; lecture du dernier état de nettoyage en cours. L\'inscription en file ne signifie pas que la pièce jointe est supprimée.';
	@override String get cleanupRetryAction => 'Relancer le nettoyage';
	@override String get cleanupRetryFailedBody => 'Échec de la relance du nettoyage. Réessayez plus tard.';
	@override String get cleanupRetryPartial => 'Seules les pièces jointes épuisées et autorisées au nettoyage sont relancées ; celles encore protégées sont conservées.';
	@override String get cleanupRetryProtected => 'La pièce jointe reste protégée par un gel, une conservation ou d\'autres références valides ; impossible de forcer le nettoyage.';
	@override String get cleanupRetryReconcile => 'Rapprocher la même requête de relance';
	@override String get cleanupRetryRefreshFailed => 'Impossible de lire le dernier état ; actualisez pour vérifier.';
	@override String get cleanupRetryUnavailable => 'Impossible de confirmer pour l\'instant l\'autorisation de relance du nettoyage ; actualisez l\'état.';
	@override String get cleanupRetryUnknown => 'Le résultat de la soumission n\'est pas encore confirmé. Actualisez d\'abord pour vérifier ; une nouvelle soumission réutilise la même requête.';
	@override String get cleanupRetryWaiting => 'Les conditions de relance ne sont pas encore remplies. Actualisez l\'état après expiration des capacités d\'envoi ou d\'autres références.';
	@override String get cleanupRetrying => 'Relance en cours…';
	@override String get cleanupUnknownBody => 'L\'état du nettoyage n\'a pas pu être obtenu ; actualisez pour réessayer.';
	@override String get cleanupUnknownTitle => 'État du nettoyage inconnu';
	@override String get cleanupWriteOutcomeUnknown => 'Le résultat d\'écriture des pièces jointes n\'est pas confirmé ; le nettoyage n\'est pas terminé. L\'état de protection est conservé et sera vérifié par l\'exploitation ; actualisez pour voir l\'avancement.';
	@override String collabParticipantsCount({required Object count}) => '${count} personnes sélectionnées';
	@override String get collabParticipantsEmpty => 'Aucun participant sélectionné';
	@override String get collabParticipantsLabel => 'Participants';
	@override String get collabParticipantsUnavailable => 'L\'annuaire des participants n\'est pas encore branché ; créez la note puis accordez le partage.';
	@override String get collabSectionSubtitle => 'Facultatif, réservé aux notes d\'entreprise';
	@override String get collabSectionTitle => 'Informations de collaboration';
	@override String get confirmProcessingUpload => 'Accepter le traitement et téléverser';
	@override String get contextOrgFallback => 'Entreprise actuelle';
	@override String get contextPersonal => 'Espace personnel';
	@override String get contextSectionTitle => 'Espace actuel';
	@override String get createRecord => 'Créer une note';
	@override String get deleteBackToList => 'Retour à la liste';
	@override String get deleteCleanupSectionTitle => 'État du nettoyage des pièces jointes';
	@override String get deleteConfirmAction => 'Supprimer';
	@override String get deleteConfirmBodyPoint1 => 'Après suppression, le contenu et le résumé de la note ne sont plus affichés.';
	@override String get deleteConfirmBodyPoint2 => 'La suppression révoque d\'abord l\'accès de tous ; les copies déjà exportées ou enregistrées ne peuvent être récupérées.';
	@override String get deleteConfirmBodyPoint3 => 'Les pièces jointes sont nettoyées selon les règles de conservation et les références ; soumettre le nettoyage ne supprime pas immédiatement les octets.';
	@override String get deleteConfirmDialogContent => 'Après suppression, le contenu n\'est plus affiché ; les copies déjà exportées ou enregistrées ne peuvent être récupérées.';
	@override String get deleteConfirmTitle => 'Supprimer cette note ?';
	@override String get deleteConflictHint => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.';
	@override String get deleteDeleting => 'Suppression en cours…';
	@override String get deleteFailedBody => 'Échec de la suppression. Réessayez plus tard.';
	@override String get deleteOnlyOwner => 'Seul le créateur peut supprimer la note.';
	@override String get deleteRefreshStatus => 'Actualiser l\'état du nettoyage';
	@override String get deleteStatusFixtureHint => 'Phase composant : l\'état de nettoyage provient d\'exemples de fixtures ; l\'avancement réel suivra après intégration.';
	@override String get deleteStatusNoContentHint => 'Le contenu de la note n\'est plus affiché.';
	@override String get deleteStatusTitle => 'Note supprimée';
	@override String get deleteTitle => 'Supprimer la note';
	@override String get detailNoSpeechBody => 'L\'enregistrement est conservé. Cet enregistrement ne contient aucune parole transcriptible.';
	@override String get detailNoSpeechTitle => 'Aucune parole transcriptible détectée';
	@override String get detailRecordOnlyBody => 'Aucune transcription demandée ; pas de texte ni de résumé pour l\'instant. L\'enregistrement reste écoutable ; la transcription peut être ajoutée après la réunion.';
	@override String get detailRecordOnlyTitle => 'Cette note ne contient que l\'enregistrement';
	@override String get detailTranscribeFailedBodyEditor => 'Échec de la transcription ; l\'enregistrement reste écoutable. Vous pouvez retenter la transcription.';
	@override String get detailTranscribeFailedBodyViewer => 'Échec de la transcription ; l\'enregistrement reste écoutable. Demandez au créateur de retenter.';
	@override String get detailTranscribeFailedTitle => 'Échec de la transcription';
	@override String get detailTranscribeRetry => 'Retenter la transcription';
	@override String get detailTranscribingBody => 'Le texte apparaîtra ici une fois généré ; aucune heure d\'achèvement estimée pendant le traitement.';
	@override String get detailTranscribingTitle => 'Transcription en cours';
	@override String get durationLabel => 'Durée';
	@override String get emptyNeverCreatedSubtitle => 'Après un échange en face à face, conservez ici l\'enregistrement et la transcription';
	@override String get emptyNeverCreatedTitle => 'Aucune note en face à face pour l\'instant';
	@override String get emptyNoMatchSubtitle => 'Aucun résultat avec les filtres ou mots-clés actuels ; ajustez puis réessayez';
	@override String get emptyNoMatchTitle => 'Aucune note correspondante';
	@override String get entrySubtitleOrg => 'Notes d\'équipe pour réunions et entretiens';
	@override String get entrySubtitlePersonal => 'Enregistrements et transcriptions des échanges en face à face';
	@override String get entryTitle => 'Notes en face à face';
	@override String get exportBlockedInstancePolicy => 'L\'export n\'est pas activé sur cette instance ; export impossible pour l\'instant.';
	@override String get exportBlockedNoGrant => 'Votre rôle actuel ne dispose pas du droit d\'export ; l\'export requiert l\'autorisation du créateur ou une politique permissive.';
	@override String get exportBlockedOrgPolicy => 'L\'export est désactivé par la politique d\'entreprise ; export impossible pour l\'instant.';
	@override String get exportBlockedUnknown => 'La politique d\'export actuelle n\'a pas pu être confirmée ; export impossible pour l\'instant.';
	@override String get exportCapabilitySectionTitle => 'Capacités d\'export';
	@override String get exportConflictHint => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.';
	@override String get exportDownload => 'Enregistrer le fichier exporté';
	@override String get exportDownloadCancelled => 'Enregistrement annulé ; vous pouvez réenregistrer.';
	@override String get exportDownloadFailed => 'Échec du téléchargement ou de l\'enregistrement, réessayez';
	@override String get exportDownloadReady => 'Fichier enregistré ; c\'est une copie indépendante, la révocation des droits ne supprimera pas cette copie.';
	@override String get exportDownloading => 'Téléchargement et préparation de l\'enregistrement…';
	@override String get exportExpiredBody => 'Le lien de téléchargement a expiré ; régénérez l\'export.';
	@override String get exportExpiredTitle => 'Export expiré';
	@override String exportExpiresAt({required Object date}) => 'Valide jusqu\'au ${date}';
	@override String get exportFailedBody => 'Échec de la génération de l\'export, réessayez.';
	@override String get exportFixtureHint => 'Phase composant : le lien de téléchargement est un exemple de fixture ; aucun fichier réel n\'est produit.';
	@override String get exportFormatHint => 'L\'export ne contient que le texte ; ni l\'audio ni les informations de participants non autorisées.';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => 'Format d\'export';
	@override String get exportFormatTxt => 'Texte brut .txt';
	@override String get exportGenerate => 'Générer l\'export';
	@override String get exportGenerating => 'Génération en cours…';
	@override String get exportIndependentCopyAck => 'Je comprends que la copie indépendante exportée ne peut être récupérée';
	@override String get exportIndependentCopyBody => 'L\'export produit une copie indépendante ; une fois générée, ni la suppression de la note ni la révocation des droits ne permettent de la récupérer.';
	@override String get exportIndependentCopyTitle => 'Avertissement de copie indépendante';
	@override String get exportQueuedBody => 'La demande de génération est soumise ; l\'inscription en file ne signifie pas que l\'export est terminé. Actualisez l\'état plus tard.';
	@override String get exportQueuedTitle => 'Export en file d\'attente';
	@override String get exportReadyBody => 'Le fichier exporté peut être téléchargé ; le lien est de courte durée et devra être régénéré après expiration.';
	@override String get exportReadyTitle => 'Export prêt';
	@override String get exportRefreshState => 'Actualiser l\'état';
	@override String get exportRegenerate => 'Régénérer';
	@override String exportRemaining({required Object minutes}) => 'Environ ${minutes} minutes restantes';
	@override String get exportTitle => 'Exporter le texte';
	@override String get fieldTitleLabel => 'Titre';
	@override String get fieldTitlePlaceholder => 'Facultatif, pour retrouver facilement plus tard';
	@override String get filterAll => 'Toutes';
	@override String get filterOwned => 'Créées par moi';
	@override String get filterShared => 'Partagées avec moi';
	@override String get grantEditCandidateEmpty => 'Aucun candidat autorisable';
	@override String get grantEditCandidateSearchHint => 'Rechercher un nom ou un compte';
	@override String get grantEditCandidateSection => 'Choisir la personne à autoriser';
	@override String get grantEditCandidatesUnavailable => 'L\'annuaire des candidats est momentanément indisponible ; réessayez plus tard.';
	@override String get grantEditConflict => 'Les autorisations ont été modifiées par d\'autres ; revenez, actualisez la liste puis réessayez. Vos réglages sont conservés.';
	@override String get grantEditExpiresHint => 'Facultatif ; après échéance, la personne perd automatiquement l\'accès.';
	@override String grantEditExpiresOn({required Object date}) => 'Expire le ${date}';
	@override String get grantEditExpiresSectionTitle => 'Date d\'expiration';
	@override String get grantEditExportBlockedOrg => 'L\'export est désactivé par la politique d\'entreprise et ne peut être activé dans l\'autorisation.';
	@override String get grantEditExportBlockedUnknown => 'La politique d\'export actuelle n\'a pas pu être confirmée ; export impossible à activer pour l\'instant.';
	@override String get grantEditExportSectionTitle => 'Autoriser l\'export';
	@override String get grantEditGranteeLabel => 'Bénéficiaire';
	@override String get grantEditRoleEditorHint => 'Peut relire le texte et les orateurs, modifier les notes partagées ; ne peut ni gérer le partage ni supprimer.';
	@override String get grantEditRoleSectionTitle => 'Rôle';
	@override String get grantEditRoleViewerHint => 'Peut consulter la note et réécouter l\'audio, sans modifier le contenu.';
	@override String get grantEditSave => 'Enregistrer l\'autorisation';
	@override String get grantEditSaveFailed => 'Échec de l\'enregistrement. Réessayez plus tard ; vos réglages sont conservés.';
	@override String get grantEditSaving => 'Traitement en cours…';
	@override String get grantEditTitle => 'Modifier l\'autorisation';
	@override String get grantEditTitleNew => 'Ajouter une autorisation';
	@override String get invalidBack => 'Retour';
	@override String get invalidBody => 'Ce contenu ne peut pas être affiché pour l\'instant : il n\'existe peut-être pas ou vous n\'avez pas les droits.';
	@override String get invalidTitle => 'Affichage impossible pour le moment';
	@override String get keepRecordingLocal => 'Ne rien faire et garder sur l\'appareil';
	@override String get listTitle => 'Notes en face à face';
	@override String get loadFailedAction => 'Réessayer';
	@override String get loadFailedTitle => 'Échec du chargement de la note';
	@override String get localDraftBadge => 'Brouillon local';
	@override String get markDefaultText => 'Point clé manuel';
	@override String get markPillPrefix => 'Point clé';
	@override String maxDurationHint({required Object minutes}) => 'Durée maximale par enregistrement : ${minutes} minutes';
	@override String get micDeniedMessage => 'Les notes en face à face nécessitent le micro pour enregistrer sur place. L\'autorisation est refusée ; réessayez ou activez-la dans les réglages système.';
	@override String get micDeniedTitle => 'Autorisation du microphone requise';
	@override String get micOpenSettings => 'Ouvrir les réglages';
	@override String get micRetry => 'Réessayer';
	@override String get microphoneStopUnconfirmed => 'L\'arrêt de l\'enregistrement n\'est pas confirmé ; retentez l\'arrêt. En cas d\'échec persistant, fermez l\'app et vérifiez l\'indicateur micro du système.';
	@override String get moreActionsCancel => 'Annuler';
	@override String get moreActionsTitle => 'Autres actions';
	@override String get notesCancel => 'Annuler';
	@override String get notesConflictHint => 'La note a été modifiée par d\'autres ; actualisez puis réessayez. Votre saisie est conservée.';
	@override String get notesEditAction => 'Modifier';
	@override String get notesEmpty => 'Aucune note complémentaire';
	@override String get notesFailedHint => 'Échec de l\'enregistrement. Réessayez plus tard ; votre saisie est conservée.';
	@override String get notesPlaceholder => 'Ajoutez conclusions de réunion, contexte, etc.';
	@override String get notesReadonlyHint => 'Partagée avec la note ; en lecture seule actuellement.';
	@override String get notesSave => 'Enregistrer la note';
	@override String get notesSavedHint => 'Note enregistrée';
	@override String get notesSharedHint => 'Partagée avec la note, visible par toute personne pouvant consulter la note.';
	@override String get notesTitle => 'Notes complémentaires partagées';
	@override String get noticeCheckbox => 'J\'ai informé les participants présents de cet enregistrement et de son traitement';
	@override String get noticeHint => 'Avant de démarrer, confirmez d\'abord que l\'information a été donnée';
	@override String get notificationRequiredMessage => 'Pour garder l\'enregistrement en arrière-plan visible, autorisez les notifications de l\'app et activez le canal de notification d\'enregistrement dans les réglages système. Revenez ensuite sur cette page pour réessayer ; cet enregistrement n\'a pas encore commencé.';
	@override String get notificationRequiredTitle => 'Activer les notifications d\'enregistrement';
	@override String get openNotificationSettings => 'Ouvrir les réglages de notification';
	@override String get participantsAddGuest => 'Ajouter un invité';
	@override String get participantsConflict => 'La liste a été actualisée avec le dernier contenu. Vérifiez puis modifiez à nouveau.';
	@override String get participantsGuestLabel => 'Nom ou étiquette de l\'invité';
	@override String get participantsInfoHint => 'Les participants servent uniquement à documenter les personnes réellement présentes ; ils ne partagent pas la note automatiquement et ne valident pas les orateurs.';
	@override String get participantsInvalid => 'Sélectionnez au plus 100 personnes ; les étiquettes d\'invité doivent compter 1 à 120 caractères et être uniques. Les éligibilités ont pu changer, vérifiez la liste.';
	@override String get participantsNoResults => 'Aucun contact ou collègue correspondant ; essayez une recherche.';
	@override String get participantsRemove => 'Retirer le participant';
	@override String get participantsSaveFailed => 'Le résultat de l\'enregistrement n\'a pas pu être confirmé ; votre sélection est conservée. Réessayez ou actualisez.';
	@override String get playbackPauseLabel => 'Pause';
	@override String get playbackPlayLabel => 'Lecture';
	@override String playbackProgressLabel({required Object position, required Object duration}) => 'Progression ${position} / ${duration}';
	@override String get playbackTicketFailed => 'Session de lecture indisponible, réessayez';
	@override String get playbackUnavailable => 'Aucun droit de réécoute';
	@override String get prepareTitle => 'Nouvelle note en face à face';
	@override String get processingReasonLoadFailed => 'Impossible de récupérer les capacités de traitement ; cet enregistrement sera traité en enregistrement seul.';
	@override String get processingReasonQuota => 'Quota de transcription momentanément indisponible ; seul l\'enregistrement est conservé, sans impact sur celui-ci.';
	@override String get processingReasonUnavailable => 'Aucun service de transcription configuré sur cette instance ; seul l\'enregistrement est conservé.';
	@override String get processingRecordOnly => 'Enregistrement seul';
	@override String get processingRecordOnlyHint => 'Ne conserve que l\'enregistrement, réécouter à tout moment ; la transcription peut être ajoutée ensuite depuis les détails.';
	@override String get processingRecoveryHint => 'L\'information de traitement ou la configuration du processeur a été mise à jour. Après confirmation, l\'envoi utilise la version actuelle ci-dessous et le mode de traitement initialement choisi ; l\'information historique donnée au démarrage n\'est pas modifiée.';
	@override String get processingRecoveryTitle => 'Confirmer le traitement de l\'enregistrement';
	@override String get processingRecoveryUnavailable => 'Le processeur est indisponible. L\'enregistrement reste sur l\'appareil et pourra être téléversé après rétablissement.';
	@override String get processingSectionTitle => 'Mode de traitement';
	@override String get processingSummarize => 'Transcrire et résumer';
	@override String get processingTranscribe => 'Transcrire en texte';
	@override String get recordingUnavailableMessage => 'Vérifiez l\'absence d\'enregistrement inachevé, l\'autorisation du microphone et l\'espace de stockage local. Les brouillons et segments existants sont conservés.';
	@override String get recordingUnavailableTitle => 'Impossible de démarrer l\'enregistrement pour l\'instant';
	@override String get resultBack => 'Retour';
	@override String get retentionPolicyLabel => 'Durée de conservation';
	@override String get retryRecordingUpload => 'Retenter le téléversement';
	@override String get returnToPlayback => 'Revenir à la position de lecture';
	@override String get roleEditor => 'Éditeur';
	@override String get roleEditorHint => 'Vous pouvez relire le texte et les orateurs, modifier les notes partagées ; le partage et la suppression relèvent du créateur.';
	@override String get roleOwner => 'Créateur';
	@override String get roleViewer => 'Lecteur';
	@override String get saveLocationEmpty => 'Aucun emplacement disponible';
	@override String get saveLocationOrgSection => 'Entreprises autorisées';
	@override String get saveLocationPersonalSection => 'Personnel';
	@override String get saveLocationTitle => 'Emplacement d\'enregistrement';
	@override String get saveLocationWorkspaceOptional => 'Sans espace de travail';
	@override String get saveToChangeAction => 'Changer';
	@override String get saveToSectionTitle => 'Enregistrer dans';
	@override String get searchHint => 'Rechercher des notes en face à face';
	@override String get segmentAdoptServer => 'Adopter la version du serveur';
	@override String get segmentConflictBody => 'Votre saisie est conservée ; comparez avec la dernière version du serveur puis renvoyez. Lors de l\'enregistrement, votre saisie prévaut.';
	@override String get segmentConflictTitle => 'Conflit de version : le texte a été modifié par d\'autres';
	@override String get segmentEditLabel => 'Corriger le texte';
	@override String get segmentEditPlaceholder => 'Modifier le texte transcrit';
	@override String get segmentEditTitle => 'Relire le segment';
	@override String get segmentHumanEditedPill => 'Révisé manuellement';
	@override String segmentListenLabel({required Object time}) => 'Réécouter ${time}';
	@override String get segmentOriginalLabel => 'Version d\'origine';
	@override String get segmentResubmit => 'Renvoyer';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => 'Intervention de ${speaker} à ${time}';
	@override String get segmentSave => 'Enregistrer la relecture';
	@override String get segmentSaveFailed => 'Échec de l\'enregistrement. Réessayez plus tard ; la saisie est conservée.';
	@override String segmentTimeLabel({required Object time}) => 'Point ${time}';
	@override String get shareAddEntryOrg => 'Ajouter des collègues';
	@override String get shareAddEntryPersonal => 'Ajouter un contact';
	@override String get shareAddHintOrg => 'Peut autoriser les collègues de l\'entreprise actuelle respectant les droits de l\'espace de travail';
	@override String get shareAddHintPersonal => 'Peut autoriser les contacts existants';
	@override String get shareAllowExportPill => 'Exportable';
	@override String get shareCardSendCancelled => 'Envoi annulé ; aucune nouvelle carte envoyée.';
	@override String get shareCardSendFailed => 'Échec de l\'envoi, réessayez';
	@override String get shareCardSendPending => 'Ajouté à la file d\'envoi, sans confirmation du serveur pour l\'instant ; vérifiez dans la conversation. Une relance ne créera pas de message en double.';
	@override String get shareCardSenderUnavailable => 'Impossible d\'ouvrir le sélecteur de conversation pour l\'instant ; revenez puis réessayez.';
	@override String get shareCardSending => 'Traitement en cours…';
	@override String get shareCardSent => 'Carte envoyée (exemple)';
	@override String get shareConflictHint => 'Les autorisations ont été modifiées par d\'autres ; actualisez puis réessayez.';
	@override String get shareEditorCannotManageAcl => 'Un éditeur ne peut ni gérer le partage ni supprimer la note ; contactez le créateur pour ajuster.';
	@override String get shareEmptyBody => 'Cette note n\'est visible que de vous par défaut ; seul un partage explicite permet la consultation et la réécoute.';
	@override String get shareEmptyTitle => 'Personne n\'est encore autorisé';
	@override String shareExpiresPill({required Object date}) => 'Valide jusqu\'au ${date}';
	@override String get shareGrantEditAction => 'Modifier';
	@override String get shareGrantRevokeAction => 'Révoquer';
	@override String get shareGrantRoleEditor => 'Peut relire et modifier';
	@override String get shareGrantRoleViewer => 'Peut consulter et réécouter';
	@override String get shareManageTitle => 'Gérer le partage';
	@override String get shareMyPermissionNone => 'Vous n\'avez actuellement aucune information d\'autorisation sur cette note ; le partage est géré par le créateur.';
	@override String get shareMyPermissionReadonly => 'Vous pouvez consulter et réécouter cette note ; le partage est géré par le créateur.';
	@override String get shareMyPermissionTitle => 'Mon autorisation';
	@override String get shareOwnerRowHint => 'Le créateur peut toujours consulter et gérer le partage';
	@override String get shareOwnerRowLabel => 'Moi · Créateur';
	@override String get shareRevokeConfirmAction => 'Révoquer';
	@override String get shareRevokeConfirmBody => 'L\'accès à la note d\'origine sera perdu. Les copies déjà exportées ou enregistrées ne peuvent être récupérées.';
	@override String shareRevokeConfirmTitle({required Object name}) => 'Révoquer l\'accès de ${name} ?';
	@override String get shareRevokeFailedBody => 'Échec de la révocation. Réessayez plus tard.';
	@override String get shareRevokeFailedTitle => 'Révocation impossible';
	@override String get shareRosterSectionTitle => 'Qui peut consulter';
	@override String get shareSaveFeedback => 'Autorisations enregistrées';
	@override String get shareSendCard => 'Envoyer la carte';
	@override String get shareSendCardHint => 'Génère une carte de note en face à face pour un collègue ; à l\'ouverture, ses droits s\'appliquent.';
	@override String get shareSendNeedsGrant => 'Ajoutez d\'abord une autorisation pour pouvoir envoyer la carte.';
	@override String shareVisibilityOfRecord({required Object visibility}) => 'Visibilité actuelle de la note : ${visibility}';
	@override String get shareVisibilityOwnerOnly => 'Visible de moi seul';
	@override String get shareVisibilitySectionTitle => 'Visibilité actuelle';
	@override String shareVisibilityShared({required Object count}) => 'Partagée avec ${count} personnes';
	@override String get speakerAnonymousPill => 'Anonyme';
	@override String get speakerAudition => 'Écouter l\'extrait';
	@override String get speakerClaimConflict => 'Cet orateur a été revendiqué par quelqu\'un d\'autre ; demandez au créateur de corriger manuellement.';
	@override String get speakerClaimSelf => 'C\'est moi';
	@override String get speakerDirectoryUnavailable => 'L\'annuaire des participants n\'est pas encore branché ; impossible de choisir un collègue pour l\'instant. Définissez d\'abord un nom d\'affichage.';
	@override String get speakerManualPill => 'Marqué manuellement';
	@override String get speakerMarkColleague => 'Marquer un collègue';
	@override String get speakerSelfClaimPill => 'Revendiqué par la personne';
	@override String get speakerSetName => 'Définir le nom d\'affichage';
	@override String get speakerSetNameConfirm => 'Enregistrer';
	@override String get speakerSetNameTitle => 'Définir le nom d\'affichage';
	@override String get speakerSourceHint => 'Cette attribution est un marquage manuel ou une revendication de la personne ; elle ne constitue pas une authentification d\'identité.';
	@override String get speakerUnknown => 'Orateur inconnu';
	@override String get speakersEntry => 'Relecture des orateurs';
	@override String get speakersScopeHint => 'Les réglages d\'orateurs ne s\'appliquent qu\'à cette note ; un marquage manuel n\'est pas une authentification et ne crée pas d\'empreinte vocale.';
	@override String get speakersTitle => 'Relecture des orateurs';
	@override String get startRecording => 'Démarrer l\'enregistrement';
	@override String get statusAssembling => 'Assemblage audio en cours';
	@override String get statusNoSpeech => 'Aucune parole transcriptible détectée';
	@override String get statusRecordOnly => 'Enregistrement seul';
	@override String get statusRecording => 'Enregistrement en cours';
	@override String get statusTranscribeFailed => 'Échec de la transcription, l\'enregistrement reste écoutable';
	@override String get statusTranscribeQueued => 'Transcription en file';
	@override String get statusTranscribeReady => 'Transcrite';
	@override String get statusTranscribeRunning => 'Transcription en cours';
	@override String get statusUploadFailed => 'Échec du téléversement, réessayez';
	@override String get statusUploading => 'Téléversement en cours';
	@override String get statusVerifying => 'Vérification du téléversement';
	@override String get summaryActionsTitle => 'Brouillon des tâches';
	@override String get summaryAssigneeUnset => 'Responsable non défini';
	@override String get summaryDecisionsTitle => 'Points clés discutés';
	@override String get summaryDraftBadge => 'Brouillon IA · À vérifier avant usage';
	@override String get summaryFailed => 'Échec du résumé. Réessayez plus tard.';
	@override String get summaryJumpToSource => 'Voir la source dans le texte';
	@override String get summaryNoSource => 'Pas encore de texte ; impossible de générer le résumé.';
	@override String get summaryNotGenerated => 'Texte généré ; le résumé n\'a pas encore été demandé.';
	@override String get summaryQueued => 'Résumé en file ; affiché une fois généré.';
	@override String get summaryRunning => 'Résumé en cours ; affiché une fois généré.';
	@override String get summarySectionTitle => 'Résumé';
	@override String get summaryStaleBanner => 'Texte ou attributions mis à jour ; le résumé peut être obsolète';
	@override String get summaryUnavailable => 'Aucun service de résumé configuré sur cette instance.';
	@override String get tabSummary => 'Résumé';
	@override String get tabTranscript => 'Transcription';
	@override String get transcriptEmpty => 'Aucun segment de transcription';
	@override String transcriptHitCount({required Object count}) => '${count} occurrences ; touchez un point pour réécouter à cet endroit';
	@override String get transcriptNoHit => 'Aucun segment trouvé';
	@override String get transcriptSearchHint => 'Rechercher dans le texte';
	@override String get transferBackToDetail => 'Retour aux détails';
	@override String get transferCandidateEmpty => 'Aucun collègue candidat';
	@override String get transferCandidateHint => 'Les candidats sont les collègues de l\'entreprise actuelle respectant les droits de l\'espace de travail ; l\'éligibilité finale est arbitrée par le serveur.';
	@override String get transferCandidateSectionTitle => 'Choisir le nouveau responsable';
	@override String get transferConfirmAction => 'Confirmer le transfert';
	@override String get transferConfirmKeepOff => 'Après transfert, vous ne conservez ni droit de consultation ni la gestion de cette note.';
	@override String get transferConfirmKeepOn => 'Après transfert, vous conservez un droit de consultation ; la gestion revient au nouveau responsable.';
	@override String transferConfirmTarget({required Object name}) => 'La responsabilité sera transférée à : ${name}';
	@override String get transferConfirmTitle => 'Confirmer le transfert de responsabilité ?';
	@override String get transferConflictHint => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.';
	@override String get transferCreatedByHint => 'La note du créateur reste inchangée ; cette action est indépendante des autorisations de partage.';
	@override String get transferFailedBody => 'Échec du transfert. Réessayez plus tard.';
	@override String get transferKeepDefaultHint => 'Par défaut, non conservé : après transfert, vous n\'aurez plus accès à cette note.';
	@override String get transferKeepOnHint => 'Si conservé, vous pouvez toujours consulter et réécouter ; le partage et la suppression relèvent du nouveau responsable.';
	@override String get transferKeepSectionTitle => 'Accès de l\'ancien responsable';
	@override String get transferKeepViewer => 'Conserver mon droit de consultation après transfert';
	@override String get transferOnlyOwner => 'Seul le responsable actuel peut transférer la responsabilité.';
	@override String get transferPersonalUnsupported => 'Le transfert de responsabilité n\'est pas pris en charge pour les notes personnelles.';
	@override String get transferScopeHint => 'Le transfert ne change que le responsable ; le rattachement (entreprise et espace de travail) reste inchangé.';
	@override String get transferSubmit => 'Transférer la responsabilité';
	@override String get transferSubmitting => 'Transfert en cours…';
	@override String get transferSuccessKeptAccess => 'Vous conservez un droit de consultation ; le partage est géré par le nouveau responsable.';
	@override String transferSuccessOwner({required Object name}) => 'Nouveau responsable : ${name}';
	@override String get transferSuccessScopeUnchanged => 'Le rattachement reste inchangé (entreprise et espace de travail).';
	@override String get transferSuccessTitle => 'Responsabilité transférée';
	@override String get transferTitle => 'Transférer la responsabilité';
	@override String get untitledRecord => 'Note sans titre';
	@override String get uploadNoticeHint => 'Confirmez l\'information actuelle d\'enregistrement. Cette confirmation vaut pour le téléversement présent ; elle ne réécrit pas la confirmation historique du début ni ne change l\'espace d\'enregistrement.';
	@override String get uploadNoticeTitle => 'Confirmer avant le téléversement';
	@override String get uploadRecording => 'Téléverser l\'enregistrement';
	@override String get visibilityOwnerOnly => 'Visible de moi seul';
	@override String get visibilityShared => 'Partagée';
}

// Path: welcome
class _Translations$welcome$fr_FR extends Translations$welcome$zh_CN {
	_Translations$welcome$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'Connexion simple';
	@override String get step1Desc => 'Profitez de la joie d\'une communication fluide. Partout, à tout moment.';
	@override String get step2Title => 'Sécurité et vie privée';
	@override String get step2Desc => 'Chiffrement de bout en bout Garde vos moments personnels strictement privés.';
	@override String get step3Title => 'Prêt à explorer ?';
	@override String get step3Desc => 'Rejoignez une communauté animée. Que la conversation commence !';
	@override String get next => 'Suivant';
	@override String get getStarted => 'Commencer';
	@override String get skip => 'Ignorer';
}

// Path: workspace
class _Translations$workspace$fr_FR extends Translations$workspace$zh_CN {
	_Translations$workspace$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get navOverview => 'Vue d\'ensemble';
	@override String get navProjects => 'Projets';
	@override String get navChannels => 'Canaux';
	@override String get navGroups => 'Groupes';
	@override String get pickerTitle => 'Mes espaces de travail';
	@override String get switchWorkspace => 'Changer d\'espace de travail';
	@override String get pickerEmptyTitle => 'Aucun espace de travail pour le moment';
	@override String get pickerEmptySubtitle => 'Créez un espace de travail et lancez la collaboration d\'équipe en 3 minutes (crée automatiquement le canal Announcements et le groupe General)';
	@override String get archivedBadge => 'Archivé';
	@override String get emptyNoWorkspace => 'Sélectionnez ou créez d\'abord un espace de travail';
	@override String get experienceModePersonal => 'Personnel';
	@override String get switchToPersonal => 'Passer en mode personnel';
	@override String get createTitle => 'Créer un espace de travail';
	@override String get createDesc => 'Une seule création automatise tout : l\'espace de travail, votre adhésion en tant que membre Owner, le canal Announcements et le groupe General. Tout réussit ou tout est annulé.';
	@override String get createNameLabel => 'Nom de l\'espace de travail';
	@override String get createNameHint => 'Ex. : groupe projet de refonte du site web';
	@override String get createNameRequired => 'Le nom de l\'espace de travail est requis';
	@override String get createSubmit => 'Créer';
	@override String get createEntry => 'Créer un espace de travail';
	@override String get createSuccess => 'Espace de travail créé avec succès';
	@override String get createIdempotentHit => 'Un espace de travail du même nom existe déjà, entrez-y directement';
	@override String get createTemplateTitle => 'Initialisation automatique à venir';
	@override String get createTemplateChannel => 'Canal Announcements (vous en devenez publieur et abonné)';
	@override String get createTemplateGroup => 'Groupe General (vous devenez membre du groupe)';
	@override String get createTemplateOwner => 'Vous devenez Owner de l\'espace de travail (membre de l\'espace de travail)';
	@override String get overviewTitle => 'Vue d\'ensemble';
	@override String get overviewResources => 'Résumé des ressources';
	@override String get overviewPinnedContent => 'Contenus épinglés des canaux';
	@override String get overviewPinnedEmpty => 'Aucun contenu épinglé dans les canaux pour le moment ; les annonces de groupe ne sont pas agrégées ici (elles appartiennent à chaque groupe)';
	@override String get overviewRecentFiles => 'Fichiers récents';
	@override String get overviewRecentFilesEmpty => 'Les fichiers récemment téléversés s\'afficheront ici ; vous pouvez aussi consulter les pièces jointes dans chaque canal';
	@override String get membersTitle => 'Membres de l\'espace de travail';
	@override String membersCountLabel({required Object count}) => '${count} membres';
	@override String get membersEmpty => 'Aucun membre dans l\'espace de travail';
	@override String get membersEmptySubtitle => 'Invitez des utilisateurs inscrits à devenir membres de l\'espace de travail (Owner / Member / Guest)';
	@override String get membersViewAll => 'Tout afficher';
	@override String get projectsEmptyTitle => 'Aucun projet pour le moment';
	@override String get projectsEmptySubtitle => 'Les projets servent à suivre des objectifs de livraison clairs ; cela vaut aussi pour les espaces de travail communautaires composés uniquement de canaux et de groupes';
	@override String get channelsEmptyTitle => 'Aucun canal d\'espace de travail pour le moment';
	@override String get channelsEmptySubtitle => 'Les canaux servent à publier du contenu en continu (annonces/documents) ; pour discuter, rendez-vous dans les groupes';
	@override String channelTileSubtitle({required Object count}) => '${count} abonnés';
	@override String get channelDetailTitle => 'Canal';
	@override String get groupsEmptyTitle => 'Vous n\'avez encore rejoint aucun groupe de l\'espace de travail';
	@override String get groupsEmptySubtitle => 'Les groupes sont l\'espace de discussion en temps réel de l\'espace de travail (seule entrée pour discuter)';
	@override String groupTileSubtitle({required Object count}) => '${count} membres du groupe';
	@override String get inviteTitle => 'Inviter des membres dans l\'espace de travail';
	@override String get inviteDesc => 'Seuls les utilisateurs inscrits peuvent être invités ; rejoindre l\'espace de travail n\'entraîne ni adhésion automatique aux groupes ni abonnement aux canaux — possibilité de rejoindre en même temps le groupe General et d\'envoyer une invitation au canal Announcements';
	@override String get inviteSearchHint => 'Rechercher par nom d\'utilisateur / ID utilisateur';
	@override String get inviteEntry => 'Inviter des membres dans l\'espace de travail';
	@override String get inviteJoinGroupOption => 'Rejoindre également le groupe General (devenir membre du groupe)';
	@override String get inviteSubscribeChannelOption => 'Envoyer également une invitation au canal Announcements';
	@override String get inviteOptionUnavailable => 'Ressource correspondante introuvable, option indisponible';
	@override String get inviteSubmit => 'Envoyer l\'invitation';
	@override String get inviteResultsTitle => 'Résultats (trois indépendants)';
	@override String get inviteResultWorkspace => 'Rejoindre l\'espace de travail (devenir membre de l\'espace de travail)';
	@override String get inviteResultGroup => 'Rejoindre le groupe General (devenir membre du groupe)';
	@override String get inviteResultChannel => 'Envoyer une invitation au canal Announcements (le destinataire devient abonné après acceptation)';
	@override String get resultIdle => 'Non exécuté';
	@override String get resultRunning => 'En cours';
	@override String get resultSuccess => 'Succès';
	@override String get resultFailed => 'Échec';
	@override String get joinEntry => 'Rejoindre un espace de travail';
	@override String get joinByTeamCode => 'Rejoindre un espace par code d\'équipe';
	@override String get joinTitle => 'Rejoindre un espace de travail';
	@override String get joinDesc => 'Saisissez le code d\'équipe pour rejoindre l\'espace de travail';
	@override String get joinCodeLabel => 'Code d\'équipe';
	@override String get joinCodeHint => '8 caractères (lettres majuscules ou chiffres)';
	@override String get joinSubmit => 'Rejoindre';
	@override String joinSuccess({required Object name}) => 'Vous avez rejoint « ${name} »';
	@override String get joinAlreadyMember => 'Vous êtes déjà dans cet espace de travail';
	@override String get joinInvalidCode => 'Code d\'équipe invalide ou non valable';
	@override String get joinExpiredCode => 'Code d\'équipe expiré';
	@override String get inviteCodeSectionTitle => 'Invitation par code d\'équipe';
	@override String get inviteCodeGenerate => 'Générer un code d\'équipe';
	@override String get inviteCodeCopy => 'Copier';
	@override String get inviteCodeRevoke => 'Révoquer';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => 'Valable jusqu\'au ${expiresAt}';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => 'Retirer le membre de l\'espace de travail ${name}';
	@override String get removeMemberDesc => 'Après le retrait, son accès à l\'espace de travail prend fin ; s\'il lui reste des tâches inachevées ou des projets dont il est responsable, le serveur renverra une liste de conflits et annulera ce retrait';
	@override String get removeMemberConfirm => 'Confirmer le retrait';
	@override String changeRoleTitle({required Object name}) => 'Modifier le rôle d\'espace de travail de ${name}';
	@override String transferTitle({required Object name}) => 'Transférer le rôle d\'Owner principal à ${name}';
	@override String get transferDesc => 'Après le transfert, vous deviendrez un membre ordinaire de l\'espace de travail (Member) et il obtiendra tous les droits de gouvernance';
	@override String get transferConfirm => 'Confirmer le transfert';
	@override String get governanceTitle => 'Gouvernance de l\'espace de travail';
	@override String get brandingEntry => 'Paramètres de marque (nom / Logo / couleur principale)';
	@override String get archiveEntry => 'Archiver l\'espace de travail';
	@override String get restoreEntry => 'Restaurer l\'espace de travail';
	@override String get archiveTitle => 'Archiver l\'espace de travail';
	@override String get archiveDesc => 'Après archivage, tous les membres passent en lecture seule (les écritures sont refusées par le serveur) ; restauration possible à tout moment';
	@override String get archiveConfirm => 'Confirmer l\'archivage';
	@override String get restoreTitle => 'Restaurer l\'espace de travail';
	@override String get restoreDesc => 'Après restauration, l\'espace de travail redevient accessible en lecture et en écriture';
	@override String get restoreConfirm => 'Confirmer la restauration';
	@override String get archivedBanner => 'Espace de travail archivé : le contenu reste consultable, les écritures sont désactivées ; l\'Owner peut restaurer depuis la page des membres';
	@override String get brandingTitle => 'Marque de l\'espace de travail';
	@override String get brandingNameLabel => 'Nom de marque';
	@override String get brandingLogoLabel => 'URL du Logo';
	@override String get brandingLogoHint => 'https://… (URL de l\'image du Logo de l\'espace de travail)';
	@override String get brandingColorLabel => 'Couleur principale primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => 'Seuls #RRGGBB / #AARRGGBB sont pris en charge ; une valeur invalide retombe sur la couleur du thème par défaut';
	@override String get brandingColorInvalid => 'Format de couleur principale invalide, seuls #RRGGBB / #AARRGGBB sont pris en charge';
	@override String get brandingSaved => 'Paramètres de marque enregistrés';
	@override String get brandingPreview => 'Aperçu de la couleur principale';
	@override String get brandingPreviewApplied => 'La couleur principale actuelle prendra effet dans l\'espace de travail';
	@override String get brandingPreviewFallback => 'Non défini ou valeur invalide : la couleur du thème par défaut est utilisée';
	@override String get projectCreateEntry => 'Nouveau projet';
	@override String get projectCreateTitle => 'Nouveau projet';
	@override String get projectNameLabel => 'Nom du projet';
	@override String get projectNameHint => 'Ex. : refonte du site web';
	@override String get projectNameRequired => 'Le nom du projet est requis';
	@override String get projectDescLabel => 'Description du projet (facultatif)';
	@override String get projectDescHint => 'Que doit livrer ce projet ?';
	@override String get projectSubmit => 'Créer';
	@override String get projectCreateSuccess => 'Projet créé avec succès';
	@override String get projectDetailTitle => 'Détails du projet';
	@override String get projectOwnerLabel => 'Responsable';
	@override String get projectStatusLabel => 'Statut';
	@override String get projectStatusActive => 'En cours';
	@override String get projectStatusDone => 'Terminé';
	@override String get projectMarkDone => 'Marquer comme terminé';
	@override String get projectReopen => 'Rouvrir le projet';
	@override String get projectStatusChanged => 'Statut du projet mis à jour';
	@override String get projectTasksSection => 'Tâches';
	@override String get taskNewEntry => 'Nouvelle tâche';
	@override String get taskFormCreateTitle => 'Nouvelle tâche';
	@override String get taskFormEditTitle => 'Modifier la tâche';
	@override String get taskTitleLabel => 'Titre de la tâche';
	@override String get taskTitleRequired => 'Le titre de la tâche est requis';
	@override String get taskAssigneeLabel => 'Responsable (membre de l\'espace de travail)';
	@override String get taskAssigneeNone => 'Ne pas affecter pour l\'instant';
	@override String get taskAssigneeRefresh => 'Actualiser les candidats responsables';
	@override String get taskSubmitCreate => 'Créer la tâche';
	@override String get taskSubmitSave => 'Enregistrer';
	@override String get taskCreatedToast => 'Tâche créée';
	@override String get taskExistingToast => 'Une tâche du même titre existe déjà, la tâche existante est utilisée directement';
	@override String get taskUpdatedToast => 'Tâche enregistrée';
	@override String get taskFilterAll => 'Tout';
	@override String get taskStatusTodo => 'À faire';
	@override String get taskStatusDoing => 'En cours';
	@override String get taskStatusReview => 'En revue';
	@override String get taskStatusDone => 'Terminé';
	@override String taskAdvanceTo({required Object status}) => 'Faire avancer vers « ${status} »';
	@override String taskFallbackMenuTitle({required Object title}) => 'Replacer ${title} à…';
	@override String taskStatusMovedToast({required Object status}) => 'Déplacé vers « ${status} »';
	@override String get taskEmptyTitle => 'Aucune tâche pour le moment';
	@override String get taskEmptySubtitle => 'Suivez l\'exécution en quatre états : à faire → en cours → en revue → terminé';
	@override String get projectsLoadMore => 'Charger plus';
	@override String get projectW2SectionTitle => 'Collaboration du projet';
	@override String get projectMembersEntry => 'Membres';
	@override String get projectMilestonesEntry => 'Jalons';
	@override String get projectChannelsEntry => 'Canaux du projet';
	@override String get projectInsightsEntry => 'Agrégation de contenus';
	@override String get projectNoPermission => 'Accès refusé : seuls les membres du projet, le responsable du projet ou l\'Owner de l\'espace de travail peuvent consulter';
	@override String get projectGuestReadonly => 'En tant qu\'invité (Guest), accès en lecture seule au projet';
	@override String get projectLoadMore => 'Charger plus';
	@override String get projectMembersTitle => 'Membres du projet';
	@override String get projectMemberEmptyTitle => 'Aucun membre du projet pour le moment';
	@override String get projectMemberEmptySubtitle => 'Le responsable du projet peut inviter des utilisateurs inscrits à rejoindre ce projet';
	@override String get projectMemberInviteTitle => 'Inviter des membres au projet';
	@override String get projectMemberInviteFieldHint => 'ID de l\'utilisateur inscrit à inviter';
	@override String get projectMemberInviteInvalidUid => 'Veuillez saisir un ID utilisateur valide';
	@override String get projectMemberInviteSubmit => 'Inviter';
	@override String get projectMemberInviteSuccess => 'Ajouté aux membres du projet';
	@override String get projectMemberInviteExisting => 'Cet utilisateur est déjà membre du projet';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'Retirer le membre du projet ${name}';
	@override String get projectMemberRemoveConfirmDesc => 'Après le retrait, l\'utilisateur perdra l\'accès au contenu de ce projet (réinvitation possible)';
	@override String get projectMemberRemoveSubmit => 'Retirer';
	@override String get projectMemberRemovedToast => 'Membre retiré';
	@override String get projectMemberAlreadyRemovedToast => 'Cet utilisateur n\'est plus membre du projet';
	@override String projectMemberTransferTitle({required Object name}) => 'Transférer la responsabilité du projet à ${name}';
	@override String get projectMemberTransferDesc => 'Après le transfert, il obtiendra le contrôle total de ce projet';
	@override String get projectMemberTransferConfirm => 'Confirmer le transfert';
	@override String get projectMemberTransferDoneToast => 'Responsable du projet transféré';
	@override String get projectMilestonesTitle => 'Jalons';
	@override String get projectMilestoneEmptyTitle => 'Aucun jalon pour le moment';
	@override String get projectMilestoneEmptySubtitle => 'Marquez les étapes clés du projet avec des jalons (planifié → atteint, sans retour arrière)';
	@override String get projectMilestoneCreateTitle => 'Nouveau jalon';
	@override String get projectMilestoneNameLabel => 'Nom';
	@override String get projectMilestoneNameRequired => 'Le nom du jalon est requis';
	@override String get projectMilestoneDueDateLabel => 'Date d\'échéance (YYYY-MM-DD, facultatif)';
	@override String get projectMilestoneDueDateInvalid => 'Le format de date doit être YYYY-MM-DD';
	@override String get projectMilestoneCreateSubmit => 'Créer';
	@override String get projectMilestoneCreatedToast => 'Jalon créé';
	@override String get projectMilestoneFilterAll => 'Tous';
	@override String get projectMilestoneFilterPlanned => 'Planifiés';
	@override String get projectMilestoneFilterReached => 'Atteints';
	@override String get projectMilestoneReach => 'Marquer comme atteint';
	@override String get projectMilestoneReachedToast => 'Jalon atteint';
	@override String get projectMilestoneAlreadyReachedToast => 'Ce jalon est déjà atteint';
	@override String get projectMilestoneReachedHint => 'Atteint (irréversible)';
	@override String get projectMilestoneDueLabel => 'Échéance';
	@override String get projectChannelsTitle => 'Canaux du projet';
	@override String get projectChannelEmptyTitle => 'Aucun canal associé pour le moment';
	@override String get projectChannelEmptySubtitle => 'Une fois un canal de l\'espace de travail associé, ses contenus épinglés et ses publications récentes sont agrégés dans ce projet';
	@override String get projectChannelLinkTitle => 'Sélectionner les canaux à associer';
	@override String get projectChannelNoCandidate => 'Aucun canal candidat à associer';
	@override String get projectChannelLinkedToast => 'Canal associé';
	@override String get projectChannelLinkExistingToast => 'Ce canal est déjà associé';
	@override String projectChannelUnlinkTitle({required Object name}) => 'Dissocier ${name}';
	@override String get projectChannelUnlinkDesc => 'Après la dissociation, le contenu de ce canal ne sera plus agrégé dans ce projet';
	@override String get projectChannelUnlinkSubmit => 'Dissocier';
	@override String get projectChannelUnlinkedToast => 'Dissocié';
	@override String get projectInsightsTabPinned => 'Messages épinglés';
	@override String get projectInsightsTabResources => 'Liens de ressources';
	@override String get projectInsightsTabActivity => 'Activité du projet';
	@override String get projectInsightsTabPosts => 'Publications liées';
	@override String get projectInsightsPinnedEmpty => 'Aucun contenu épinglé dans les canaux associés';
	@override String get projectInsightsResourcesEmpty => 'Aucun lien de ressource pour le projet';
	@override String get projectInsightsActivityEmpty => 'Aucune activité pour le projet';
	@override String get projectInsightsPostsEmpty => 'Aucune publication dans les canaux associés';
	@override String projectInsightsPostAuthor({required Object name}) => 'Publié par ${name}';
	@override String get advancedFeatures => 'Fonctions avancées';
	@override String get assistantEntry => 'Assistant IA';
	@override String get comingSoon => 'Bientôt disponible';
	@override String get createOrJoinEnterprise => 'Créer ou rejoindre une organisation';
	@override String get featureComingSoon => 'Fonctionnalité en développement';
	@override String get filterDm => 'Messages privés';
	@override String get filterEdit => 'Modifier';
	@override String get filterEmptyTitle => 'Aucune conversation correspondante';
	@override String get filterExternalChat => 'Discussions externes';
	@override String get filterFlagged => 'Marqués';
	@override String get filterInternalChat => 'Discussions internes';
	@override String get filterMentions => 'Mentions';
	@override String get filterUnread => 'Non lus';
	@override String get filterUnreadEmptyTitle => 'Aucune conversation non lue';
	@override String get myCard => 'Ma carte';
	@override String get orgUnverified => 'Non vérifiée';
	@override String get recordFaceChat => 'Enregistrer la discussion en face à face';
	@override String get smartSummary => 'Résumé intelligent';
	@override String get tabSchedule => 'Agenda';
	@override String get tabTodo => 'À faire';
	@override String get takeABreak => 'Faites une pause';
	@override String get todoEmptyTitle => 'Aucune tâche';
	@override String get contentProtectedPending => 'Contenu temporairement masqué, en attente de réautorisation';
	@override String get contentProtectedRetry => 'Revérifier';
	@override String get contentRevoked => 'Vous n\'avez plus accès à ce contenu d\'espace de travail';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$fr_FR extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get alipaySuccess => 'Paiement réussi';
	@override String get balanceSource => 'Solde du compte';
	@override String get confirmPay => 'Confirmer le paiement';
	@override String get energy => 'Paiement réussi : 5 g d\'énergie verte offerts';
	@override String get enterPassword => 'Veuillez saisir le mot de passe de paiement';
	@override String get huabei => 'Huabei en plusieurs fois';
	@override String get paymentAmount => 'Montant :';
	@override String get selectMethod => 'Choisir le mode de paiement';
	@override String get storeName => 'Boutique phare des technologies de l\'information';
}

// Path: chat.inbox
class _Translations$chat$inbox$fr_FR extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => 'Privés';
	@override String get searchHint => 'Rechercher un nom ou un message récent';
	@override String get searchHistory => 'Rechercher dans l’historique';
	@override String get unreadEmpty => 'Aucun message non lu ou en attente';
	@override String get emptyFilter => 'Aucune conversation dans cette catégorie';
	@override String get clearFilters => 'Voir tous les messages';
	@override String get channelLoadFailed => 'Impossible de charger les messages des canaux';
	@override String get notificationSettings => 'Paramètres de notification';
	@override String get channelOnly => 'Afficher uniquement dans Canaux';
	@override String get channelOnlyDescription => 'L’abonnement et les notifications sont conservés. Vous pouvez rétablir l’affichage dans Messages depuis Canaux.';
	@override String get restoreToInbox => 'Afficher dans Messages';
	@override String get actionFailed => 'Échec de l’action. Réessayez.';
	@override String get undo => 'Annuler';
	@override String get openChannels => 'Ouvrir Canaux';
	@override String get channelEmptyDescription => 'Actualisez vos abonnements ou rétablissez les canaux masqués depuis la page Canaux.';
}

// Path: customerService.governance
class _Translations$customerService$governance$fr_FR extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gouvernance du support';
	@override String get scopeNote => 'Volet de gouvernance d\'entreprise (owner/admin) ; un 403 côté serveur fait foi en matière d\'autorisation.';
	@override String get limitCardTitle => 'Quota de postes';
	@override String get limitUnlimited => 'Illimité';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} postes';
	@override String get limitAtCapacity => 'Quota atteint';
	@override String get limitAdjustAction => 'Ajuster le quota';
	@override String get limitAdjustTitle => 'Ajuster le quota de postes';
	@override String get limitInputLabel => 'Limite de postes (entier positif, vide = illimité)';
	@override String get limitClearAction => 'Effacer la limite (illimité)';
	@override String get limitInvalidInput => 'Saisissez un entier positif';
	@override String get limitSaved => 'Quota mis à jour';
	@override String get seatsSectionTitle => 'Postes';
	@override String get seatsEmpty => 'Aucun poste pour l\'instant';
	@override String get seatEnabledBadge => 'Activé';
	@override String get seatSuspendedBadge => 'Suspendu';
	@override String seatIdentityLabel({required Object identity}) => 'Poste ${identity}';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} conversations';
	@override String get seatLoadMore => 'Charger plus';
	@override String get suspendAction => 'Suspendre le poste';
	@override String get resumeAction => 'Réactiver le poste';
	@override String get suspendConfirmTitle => 'Suspendre ce poste ?';
	@override String get suspendConfirmBody => 'Un poste suspendu ne peut plus prendre de nouvelles sessions ; les sessions en cours ne sont pas affectées et la réactivation est possible à tout moment.';
	@override String get actionDone => 'Action appliquée';
	@override String get actionFailed => 'Échec de l\'action. Réessayez plus tard';
	@override String get errorForbidden => 'Accès refusé : la gouvernance du support est réservée aux owner/admin de l\'organisation';
	@override String get errorNoDefaultWorkspace => 'Aucun espace de travail par défaut défini pour l\'organisation ; le périmètre de gouvernance est indéterminé';
	@override String get errorLoadFailed => 'Échec du chargement';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg} (code ${code})';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'Quota de postes atteint : ${used}/${limit} utilisés, impossible d\'ajouter un poste (seat_limit_exceeded)';
	@override String get retry => 'Réessayer';
}

// Path: organization.common
class _Translations$organization$common$fr_FR extends Translations$organization$common$zh_CN {
	_Translations$organization$common$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'Plus d\'actions';
	@override String get rename => 'Renommer';
	@override String get close => 'Fermer';
	@override String get reload => 'Recharger';
	@override String get createFailed => 'Échec de la création';
	@override String get addFailed => 'Échec de l\'ajout';
	@override String get confirmArchive => 'Confirmer l\'archivage';
	@override String get forbidden403 => 'Vous n\'êtes pas autorisé à effectuer cette action (403)';
	@override String get noMembers => 'Aucun membre pour l\'instant';
	@override String get targetUidHint => 'UID de l\'utilisateur cible (nombre)';
	@override String get uidMustBePositive => 'L\'UID utilisateur doit être un entier positif';
	@override String get loading => 'Chargement…';
	@override String get loadMore => 'Charger plus';
	@override String get orgStatusPending => 'En cours d\'examen';
	@override String get orgStatusRejected => 'Examen non validé';
}

// Path: organization.home
class _Translations$organization$home$fr_FR extends Translations$organization$home$zh_CN {
	_Translations$organization$home$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get createOrg => 'Créer une organisation';
	@override String get orgNameLabel => 'Nom de l\'organisation (1-200 caractères)';
	@override String createFailedWith({required Object msg, required Object code}) => 'Échec de la création : ${msg} (${code})';
	@override String get createSubmittedPendingReview => 'Envoyé. En attente de validation par l\'équipe des opérations ; l\'entreprise pourra être utilisée normalement une fois validée';
	@override String get tabOrg => 'Organisations';
	@override String get myInvitations => 'Mes invitations';
	@override String get emptyHint => 'Vous n\'avez encore rejoint aucune organisation\nTirez vers le bas pour actualiser ou créez-en une en haut à droite';
}

// Path: organization.detail
class _Translations$organization$detail$fr_FR extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => 'Quitter l’organisation';
	@override String get leaveOrgBody => 'Vous perdrez l’accès à l’annuaire, aux groupes, aux canaux et aux fichiers. Les fichiers restent conservés. Une invitation est nécessaire pour revenir.';
	@override String get leaveFailed => 'Impossible de quitter';
	@override String get leaveOwnerHint => 'Transférez la propriété de l’organisation avant de quitter';
	@override String get leaveCleanupFailed => 'Vous avez quitté, mais les préférences locales n’ont pas pu être effacées. Redémarrez et vérifiez votre espace';
	@override String get title => 'Détails de l\'organisation';
	@override String get notFound => 'Organisation introuvable';
	@override String get archiveOrg => 'Archiver l\'organisation';
	@override String get archiveConfirmBody => 'Une fois archivée, l\'organisation passe en lecture seule ; toutes les écritures sont rejetées (fail-closed), seule la restauration (restore) peut la déverrouiller. Les membres et les données ne sont pas supprimés.';
	@override String get restoreOrg => 'Restaurer l\'organisation';
	@override String get restoreConfirmBody => 'Après restauration, l\'organisation revient à l\'état active et les écritures sont de nouveau ouvertes.';
	@override String get confirmRestore => 'Confirmer la restauration';
	@override String get restoreFailed => 'Échec de la restauration';
	@override String get archiveFailed => 'Échec de l\'archivage';
	@override String get renameOrgTitle => 'Renommer l\'organisation';
	@override String get renameOrgLabel => 'Nom de l\'organisation (1-200 caractères)';
	@override String get renameAction => 'Renommer';
	@override String get renameFailed => 'Échec du renommage';
	@override String get deletionPreflight => 'Précontrôle de suppression de compte';
	@override String get deletionPreflightDesc => 'Voir quels domaines dépendants bloquent la suppression de ce compte';
	@override String observedAt({required Object ts}) => 'Observé à : ${ts}';
	@override String factDomains({required Object domains}) => 'Domaines dépendants couverts : ${domains}';
	@override String get noBlockers => 'Aucun blocage';
	@override String get blockers => 'Blocages :';
	@override String get factUnavailable => 'Faits des domaines dépendants indisponibles, précontrôle de suppression refusé (fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => 'Échec du précontrôle : ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => 'Mon rôle : ${role} · Statut : ${status}';
	@override String get archivedBadge => 'Organisation archivée (lecture seule)';
	@override String get archivedHint => 'Toutes les écritures sont refusées pendant l\'archivage ; seule la restauration est disponible';
	@override String defaultWsSet({required Object id}) => 'Workspace par défaut : ${id}';
	@override String get defaultWsUnset => 'Workspace par défaut : non défini';
	@override String get defaultWsNote => 'Simple fait de pointage ; ne représente aucune appartenance à un workspace';
	@override String get memberList => 'Membres';
	@override String get memberListRestricted => 'Membres (visible par owner/admin uniquement)';
	@override String get invitationManage => 'Gestion des invitations';
	@override String get invitationManageRestricted => 'Gestion des invitations (owner/admin uniquement)';
	@override String get deptEntry => 'Annuaire des départements';
	@override String get deptEntryRestricted => 'Annuaire des départements (gestion réservée aux rôles autorisés)';
	@override String get more => 'Plus';
	@override String get archiveEntrySubtitle => 'Passe en lecture seule ; restaurable à tout moment';
	@override String get restoreEntrySubtitle => 'Retour à l\'état active';
}

// Path: organization.members
class _Translations$organization$members$fr_FR extends Translations$organization$members$zh_CN {
	_Translations$organization$members$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Membres';
	@override String loadMoreFailed({required Object err}) => 'Échec du chargement : ${err}';
	@override String get changeRole => 'Changer le rôle';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => 'Le rôle de « ${name} » passera de ${from} à ${to}.';
	@override String get confirmChange => 'Confirmer le changement';
	@override String get changeRoleFailed => 'Échec du changement de rôle';
	@override String get removeMember => 'Retirer le membre';
	@override String removeMemberBody({required Object name}) => '« ${name} » sera retiré de cette organisation. Son compte ne sera pas supprimé.';
	@override String get confirmRemove => 'Confirmer le retrait';
	@override String get removeFailed => 'Échec du retrait';
	@override String get transferOwner => 'Transférer la propriété';
	@override String transferOwnerBody({required Object name}) => 'Une organisation n\'a qu\'un seul owner (C04) : confirmez le transfert de la propriété à « ${name} ».\nVous serez rétrogradé au rang d\'admin/membre normal. Cette action affecte directement le contrôle de l\'organisation.';
	@override String get confirmTransfer => 'Confirmer le transfert';
	@override String get transferFailed => 'Échec du transfert';
	@override String get demoteToMember => 'Rétrograder en membre';
	@override String get promoteToAdmin => 'Promouvoir en admin';
	@override String transferOwnerTo({required Object name}) => 'Transférer la propriété à « ${name} »';
	@override String get ownerCannotChangeHere => 'L\'owner ne se change pas ici ; utilisez « Transférer la propriété »';
	@override String get viewDetail => 'Voir le profil';
	@override String get suspendMember => 'Suspendre le membre';
	@override String suspendBody({required Object name}) => 'Suspendre l\'accès de ${name} à cette organisation (immédiat ; compte personnel et autres organisations non concernés). Réversible à tout moment.';
	@override String get confirmSuspend => 'Confirmer la suspension';
	@override String get suspendFailed => 'Échec de la suspension';
	@override String get restoreMember => 'Rétablir le membre';
	@override String restoreBody({required Object name}) => 'Rétablir l\'accès de ${name} à cette organisation.';
	@override String get confirmRestoreMember => 'Confirmer le rétablissement';
	@override String get restoreFailed => 'Échec du rétablissement';
	@override String get offboardMember => 'Sortie (définitif)';
	@override String offboardBody({required Object name}) => '${name} quittera cette organisation : removed est un état final irréversible ; toute réintégration nécessite une nouvelle invitation.';
	@override String get confirmOffboard => 'Confirmer la sortie';
	@override String get offboardFailed => 'Échec de la sortie';
	@override String get empty => 'Aucun membre';
}

// Path: organization.invitations
class _Translations$organization$invitations$fr_FR extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'Inviter un membre';
	@override String get invitationCreated => 'Invitation créée';
	@override String get tokenOnceNotice => 'Le jeton de réception (token) ne s\'affiche qu\'une seule fois ; copiez-le immédiatement et transmettez-le hors bande :';
	@override String get tokenCopied => 'Jeton copié';
	@override String get copyToken => 'Copier le jeton';
	@override String inviteFailed({required Object msg, required Object code}) => 'Échec de l\'invitation : ${msg} (${code})';
	@override String get acceptTitle => 'Accepter l\'invitation';
	@override String acceptBody({required Object orgId}) => 'En acceptant, vous rejoindrez l\'organisation ${orgId}.\nL\'invitation est à usage unique ; l\'appartenance fait foi côté serveur.';
	@override String get confirmAccept => 'Accepter';
	@override String get acceptFailed => 'Échec de l\'acceptation';
	@override String get rejectTitle => 'Refuser l\'invitation';
	@override String get rejectBody => 'Une fois refusée, l\'invitation entre dans un état final et ne peut plus être acceptée.';
	@override String get confirmReject => 'Confirmer le refus';
	@override String get rejectFailed => 'Échec du refus';
	@override String get revokeTitle => 'Révoquer l\'invitation';
	@override String get revokeBody => 'Une fois révoquée, l\'invitation entre dans un état final et l\'utilisateur cible ne pourra plus l\'accepter avec le jeton.';
	@override String get confirmRevoke => 'Confirmer la révocation';
	@override String get revokeFailed => 'Échec de la révocation';
	@override String get myInvitations => 'Mes invitations';
	@override String get manageInvitations => 'Gestion des invitations';
	@override String get createInvitation => 'Créer une invitation';
	@override String get empty => 'Aucune invitation';
	@override String get emptyRecord => 'Aucun enregistrement d\'invitation';
	@override String orgLine({required Object orgId}) => 'Organisation ${orgId}';
	@override String invitationLine({required Object invitationId}) => 'Invitation ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => 'Cible ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => 'Touchez une invitation pour l\'accepter directement — aucun jeton requis ;\naprès acceptation, l\'appartenance fait foi côté serveur.';
	@override String get revokeAction => 'Révoquer';
	@override String get acceptAction => 'Accepter l\'invitation';
	@override String get rejectAction => 'Refuser';
}

// Path: organization.departments
class _Translations$organization$departments$fr_FR extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestion des services';
	@override String statusLine({required Object status}) => 'Statut : ${status}';
	@override String memberUidLine({required Object userId}) => 'Membre ${userId}';
	@override String get viewForbiddenDetail => 'Accès à ce département refusé (membres actifs de cette organisation uniquement)';
	@override String get viewForbidden => 'Accès refusé (membres actifs de cette organisation uniquement)';
	@override String loadFailedWith({required Object msg, required Object code}) => 'Échec du chargement du département : ${msg} (${code})';
	@override String loadFailed({required Object err}) => 'Échec du chargement du département : ${err}';
	@override String get createSubHere => 'Créer un sous-département ici';
	@override String get movePickParent => 'Déplacer (choisir un nouveau parent)';
	@override String get addMemberByUid => 'Ajouter un membre (par UID)';
	@override String get archiveDept => 'Archiver le département';
	@override String get createRootDept => 'Créer un département racine';
	@override String get deptNameLabel => 'Nom du département';
	@override String createUnder({required Object parent}) => 'Créer sous « ${parent} »';
	@override String get renameDept => 'Renommer le département';
	@override String get newNameLabel => 'Nouveau nom';
	@override String get renameFailed => 'Échec du renommage';
	@override String get moveDept => 'Déplacer le département';
	@override String get rootLevel => 'Racine de l’organisation';
	@override String get moveFailed => 'Échec du déplacement';
	@override String get addDeptMember => 'Ajouter un membre au département';
	@override String archiveConfirmBody({required Object name}) => 'Après archivage de « ${name} », le département passe en lecture seule (les appartenances sont conservées).';
	@override String get archiveFailed => 'Échec de l\'archivage';
	@override String get emptyWithHint => 'Aucun département — créez-en un en haut à droite';
	@override String get empty => 'Aucun département';
	@override String get emptySubtitle => 'Modèle multi-appartenance : un même membre peut appartenir à plusieurs départements ; les membres d\'un département doivent d\'abord être membres de cette organisation.';
	@override String get casConflictHint => 'Le département a été modifié simultanément ; l\'arborescence la plus récente a été rechargée, veuillez réessayer.';
	@override String expandNode({required Object name}) => 'Déplier "${name}"';
	@override String collapseNode({required Object name}) => 'Replier "${name}"';
	@override String removeMemberUid({required Object userId}) => 'Retirer le membre ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'Le membre ${userId} sera retiré de "${name}". Son adhésion à l\'organisation et ses rôles dans les autres départements ne sont pas affectés (modèle multi-appartenance).';
	@override String get removeMemberFailed => 'Échec du retrait du membre du département';
	@override String get confirmRemoveMember => 'Confirmer le retrait';
	@override String setDeptAdmin({required Object userId}) => 'Définir ${userId} comme admin du département';
	@override String unsetDeptAdmin({required Object userId}) => 'Retirer le rôle d\'admin de département à ${userId}';
	@override String get setAdminFailed => 'Échec de la définition de l\'admin du département';
	@override String get memberGovernActions => 'Actions de gouvernance des membres';
}

// Path: organization.picker
class _Translations$organization$picker$fr_FR extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Changer d\'entreprise';
	@override String get switchEnterprise => 'Changer d\'entreprise';
	@override String get switchFailed => 'Échec du changement';
	@override String get switchFailedRecovered => 'Échec du changement ; sélection précédente restaurée';
	@override String get noneSelected => 'Aucune entreprise sélectionnée';
	@override String get emptyHint => 'Vous n\'avez encore rejoint aucune entreprise.\nTouchez « Rejoindre une entreprise » ci-dessous et saisissez le code d\'invitation';
	@override String get joinEnterprise => 'Rejoindre une entreprise';
	@override String get joinOrgIdLabel => 'ID de l\'entreprise';
	@override String get joinOrgIdHint => 'Fourni par un administrateur de l\'entreprise (ID numérique)';
	@override String get joinOrgIdInvalid => 'Saisissez un ID d\'entreprise valide (numérique)';
	@override String get joinCodeLabel => 'Code d\'invitation de l\'entreprise';
	@override String get joinSubmit => 'Rejoindre';
	@override String get joinInvalidCode => 'Le code d\'invitation de l\'entreprise est invalide ou révoqué';
	@override String get joinExpiredCode => 'Le code d\'invitation de l\'entreprise a expiré';
	@override String joinFailed({required Object msg}) => 'Échec de l\'adhésion : ${msg}';
	@override String get joinScanQr => 'Rejoindre par QR code';
	@override String get joinCodeOnlyHint => 'Saisir le code d\'invitation à 8 caractères';
	@override String get joinConfirmTitle => 'Confirmer l\'adhésion';
	@override String joinConfirmWith({required Object name}) => 'Vous allez rejoindre « ${name} »';
	@override String joinConfirmWithRole({required Object name, required Object role}) => 'Rejoindre « ${name} » en tant que ${role} ?';
	@override String get joinRoleMember => 'Membre standard';
	@override String get joinRoleAdmin => 'Admin';
	@override String get joinConfirmSubmit => 'Confirmer';
	@override String get joinBack => 'Retour';
	@override String get joinQrHint => 'Visez le QR code d\'invitation d\'entreprise';
	@override String get joinQrInvalid => 'QR code d\'invitation d\'entreprise invalide';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$fr_FR extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inviter des collègues';
	@override String get tabInvite => 'Inviter';
	@override String get tabPossible => 'Collègues possibles';
	@override String get wechatInvite => 'Inviter via WeChat';
	@override String get wechatInviteHint => 'Envoyez le code d\'invitation à vos amis WeChat ; ils rejoignent via imboy';
	@override String get faceToFace => 'Inviter en personne';
	@override String get faceToFaceHint => 'Scannez le QR code ou saisissez le code d\'invitation';
	@override String get fromWechatGroup => 'Ajouter depuis des groupes WeChat';
	@override String get fromWechatGroupHint => 'Partagez le code d\'invitation dans un groupe WeChat';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] vous invite à rejoindre imboy\nCode d\'invitation : ${code} (valable 7 jours)\nRejoindre via le lien : ${inviteUrl}\nOuvrez l\'app imboy et saisissez le code dans Annuaire > Rejoindre l\'organisation';
	@override String get shareToWechat => 'Partager l\'invitation sur WeChat';
	@override String get copyInviteCode => 'Copier le code d\'invitation';
	@override String get codeValidityHint => 'Le code d\'invitation est valable 7 jours ; le régénérer invalide immédiatement l\'ancien';
	@override String get possibleLoadFailed => 'Échec du chargement des collègues possibles, veuillez réessayer';
	@override String get revokeFailed => 'Échec de la révocation, veuillez réessayer plus tard';
	@override String get guideCodeMissing => 'Aucun code d\'invitation actif ; demandez d\'abord à un administrateur d\'en générer un';
	@override String get possibleEmptyCta => 'Inviter des collègues';
	@override String get codeLoadFailed => 'Échec du chargement du code d\'invitation, veuillez réessayer';
	@override String get codeMissingHint => 'Aucun code d\'invitation actif ; générez-en un pour partager';
	@override String get generateCode => 'Générer un code';
	@override String get generateForbidden => 'Seuls les administrateurs peuvent générer le code d\'invitation';
	@override String get possibleEmpty => 'Aucun collègue en attente';
	@override String get possibleEmptyHint => 'Invitez vos collègues à rejoindre';
	@override String invitedBy({required Object name}) => 'Invité par ${name}';
	@override String invitedAt({required Object time}) => 'Invité le ${time}';
	@override String get revoke => 'Révoquer';
	@override String get revokeTitle => 'Révoquer l\'invitation';
	@override String revokeBody({required Object name}) => 'Révoquer l\'invitation de "${name}" ?';
	@override String get revoked => 'Invitation révoquée';
	@override String get groupStep1 => 'Partagez le code d\'invitation dans votre groupe WeChat';
	@override String get groupStep2 => 'Les collègues copient le code et ouvrent l\'app imboy';
	@override String get groupStep3 => 'Saisissez le code dans Annuaire > Rejoindre l\'organisation';
	@override String codeLabelWith({required Object code}) => 'Code d\'invitation : ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$fr_FR extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => 'QR code de l\'entreprise';
	@override String get title => 'Inviter des membres';
	@override String get entryHint => 'Montrez le QR code ou partagez le code ; l\'autre personne rejoint en scannant ou en saisissant';
	@override String get scanHint => 'L\'autre personne scanne ce code avec le scanner imboy pour rejoindre l\'entreprise';
	@override String get codeLabel => 'Code d\'invitation d\'entreprise';
	@override String expiresWith({required Object date}) => 'Valide jusqu\'au ${date}';
	@override String get generate => 'Générer un code d\'invitation';
	@override String get generateFirst => 'Aucun code actif. Un code généré est valable 7 jours ; l\'autre personne peut rejoindre en le scannant ou en le saisissant.';
	@override String get regenerate => 'Régénérer';
	@override String get regenerateTitle => 'Régénérer le code d\'invitation ?';
	@override String get regenerateBody => 'Le code actuel sera révoqué immédiatement ; les QR codes et codes déjà partagés cesseront de fonctionner.';
	@override String get generateFailed => 'Échec de la génération, réessayez plus tard';
	@override String get loadFailed => 'Échec du chargement du code d\'invitation';
	@override String get notAdmin => 'Seuls le propriétaire/admin de l\'entreprise peuvent gérer les codes d\'invitation';
	@override String get copyCode => 'Copier le code';
	@override String get copied => 'Code d\'invitation copié';
	@override String get inviteDisabledPending => 'L\'entreprise est en attente d\'examen ; les membres pourront être invités une fois celle-ci validée';
}

// Path: organization.directory
class _Translations$organization$directory$fr_FR extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => 'Membres de ce niveau';
	@override String get structureSection => 'Structure organisationnelle';
	@override String get title => 'Annuaire';
	@override String get deptSection => 'Départements';
	@override String get allMembersSection => 'Tous les membres';
	@override String get membersRestricted => 'La liste complète des membres n\'est visible que par les administrateurs de l\'entreprise ; ouvrez un département pour voir ses membres.';
	@override String get imProfileEntry => 'Voir le profil IM';
	@override String get myDepartmentsSection => 'Mes services';
	@override String get membersSection => 'Membres';
	@override String memberCountWith({required Object count}) => '${count} membres';
	@override String get searchHint => 'Rechercher des services ou des membres';
	@override String get emptyDepartments => 'Aucun sous-service';
	@override String get emptyMembers => 'Aucun membre';
	@override String get emptySearch => 'Aucun résultat';
	@override String get switchVerifyFailed => 'Organisation cible indisponible ou vous n’en êtes plus membre';
	@override String get switchShellFailed => 'Échec du chargement des espaces de la nouvelle organisation';
	@override String get inviteColleaguesRow => 'Inviter des collègues...';
	@override String memberTotal({required Object count}) => '${count} membres au total';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$fr_FR extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => 'Rôle dans l\'entreprise';
	@override String get roleRestricted => 'Visible uniquement par les administrateurs';
	@override String get accountLabel => 'Compte de connexion';
	@override String get joinedLabel => 'Date d\'adhésion';
	@override String get workspacesTitle => 'Espaces de travail autorisés';
	@override String get workspacesEmpty => 'Ce membre n\'a encore aucun espace de travail dans cette entreprise';
	@override String get workspacesFailed => 'Échec du chargement des espaces de travail autorisés';
}

// Path: organization.manage
class _Translations$organization$manage$fr_FR extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'Renommer l\'espace de travail';
	@override String renameWorkspaceTitle({required Object name}) => 'Renommer « ${name} »';
	@override String get wsMembersEntry => 'Gérer les membres';
	@override String get renameGroup => 'Renommer';
	@override String renameGroupTitle({required Object name}) => 'Renommer « ${name} »';
	@override String get groupGovernance => 'Membres et rôles';
	@override String get renameChannel => 'Renommer';
	@override String get channelAdmins => 'Administrateurs';
	@override String get channelSubscribersEntry => 'Abonnés';
	@override String get entry => 'Gestion de l\'entreprise';
	@override String get entryRestricted => 'Gestion de l\'entreprise (admins uniquement)';
	@override String get title => 'Gestion de l\'entreprise';
	@override String get orgNotFound => 'Entreprise introuvable ou non visible';
	@override String roleLine({required Object role}) => 'Mon rôle : ${role}';
	@override String get readOnlyHint => 'Consultation seule ; les actions de gestion sont réservées au propriétaire ou aux admins';
	@override String get workspaceOwnerHint => 'Seuls les espaces de travail que vous possédez sont affichés ; les actions au niveau de l\'entreprise (créer un espace, définir par défaut) nécessitent le propriétaire ou un admin.';
	@override String get forbiddenTitle => 'Aucune permission de gestion';
	@override String get forbiddenBody => 'La gestion de l\'entreprise est réservée au propriétaire et aux admins. Demandez à un admin de modifier votre rôle.';
	@override String get workspaceSection => 'Espaces de travail';
	@override String get createWorkspace => 'Créer un espace de travail';
	@override String get workspaceNameHint => 'Nom de l\'espace de travail';
	@override String get workspaceEmpty => 'Aucun espace de travail';
	@override String get workspaceEmptyHint => 'Vous n\'avez encore rejoint aucun espace de travail dans cette entreprise. Créez-en un via le bouton en haut à droite.';
	@override String get workspaceScopeNote => 'Seuls les espaces de travail que vous avez rejoints sont listés ; les autres espaces de l\'entreprise n\'apparaissent pas.';
	@override String get defaultBadge => 'Espace de travail par défaut';
	@override String get notDefaultBadge => 'Non par défaut';
	@override String get archivedBadge => 'Archivé';
	@override String get ownerBadge => 'Je suis propriétaire';
	@override String get memberBadge => 'Je suis membre';
	@override String get setDefault => 'Définir comme espace par défaut';
	@override String get archiveWorkspace => 'Archiver l\'espace de travail';
	@override String archiveWorkspaceTitle({required Object name}) => 'Archiver « ${name} » ?';
	@override String get archiveWorkspaceBody => 'Un espace archivé passe en lecture seule et ses groupes et canaux n\'acceptent plus d\'écriture. S\'il s\'agit de l\'espace par défaut, définissez d\'abord un remplaçant. L\'archivage est réversible.';
	@override String get restoreWorkspace => 'Restaurer l\'espace de travail';
	@override String get resourceSection => 'Groupes et canaux';
	@override String get resourceNeedsWorkspace => 'Un espace de travail est nécessaire avant de gérer les groupes et canaux.';
	@override String resourceLoadFailed({required Object err}) => 'Échec du chargement : ${err}';
	@override String get retry => 'Réessayer';
	@override String get groupSection => 'Groupes de l\'entreprise';
	@override String get createGroup => 'Créer un groupe';
	@override String get creationRecoveryUnavailable => 'Résultat inconnu, réessayez plus tard';
	@override String groupCreatedRenamePending({required Object gid}) => 'Groupe créé (ID : ${gid}) ; nom non enregistré';
	@override String get groupNameHint => 'Nom du groupe';
	@override String get groupEmpty => 'Aucun groupe d\'entreprise';
	@override String groupMembers({required Object count}) => '${count} membres';
	@override String get dissolveGroup => 'Dissoudre le groupe';
	@override String dissolveGroupTitle({required Object name}) => 'Dissoudre « ${name} » ?';
	@override String get dissolveGroupBody => 'La dissolution est irréversible : l\'adhésion prend fin, mais l\'historique des messages et les journaux d\'audit sont conservés.';
	@override String get channelSection => 'Canaux de l\'entreprise';
	@override String get createChannel => 'Créer un canal';
	@override String get channelNameHint => 'Nom du canal';
	@override String get channelPolicyNote => 'Les canaux d\'entreprise sont toujours gratuits et non publics : ils n\'apparaissent pas dans la découverte publique, les membres s\'abonnent via l\'espace de travail.';
	@override String get channelEmpty => 'Aucun canal d\'entreprise';
	@override String channelSubscribers({required Object count}) => '${count} abonnés';
	@override String get createChannelFailed => 'Échec de la création du canal';
	@override String get archiveChannel => 'Archiver le canal';
	@override String archiveChannelTitle({required Object name}) => 'Archiver « ${name} » ?';
	@override String get archiveChannelBody => 'Un canal archivé quitte toutes les surfaces publiques et n\'est plus visible des membres. L\'archivage est réversible.';
	@override String get restoreChannel => 'Restaurer';
	@override String get archivedChannelSection => 'Canaux archivés';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$fr_FR extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'Ouvrir l\'annuaire';
	@override String get loadFailed => 'Échec du chargement des informations de l\'organisation';
}

// Path: organization.hub
class _Translations$organization$hub$fr_FR extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get adminCsGovernance => 'Gouvernance du support';
	@override String get adminCsGovernanceDesc => 'Quota de postes · Activation/suspension des postes';
	@override String get sectionResources => 'Ressources de l\'organisation';
	@override String get sectionAdmin => 'Espace admin';
	@override String get zoneMembers => 'Membres';
	@override String get zoneMembersDesc => 'Annuaire · parcourir par département';
	@override String get zoneDepartments => 'Départements';
	@override String get zoneDepartmentsDesc => 'Répertoire et hiérarchie des départements';
	@override String get zoneGroups => 'Groupes';
	@override String get zoneGroupsDesc => 'Groupes d\'organisation · via la console d\'administration';
	@override String get zoneChannels => 'Canaux';
	@override String get zoneChannelsDesc => 'Canaux d\'organisation · via la console d\'administration';
	@override String get zoneTools => 'Outils';
	@override String get zoneToolsDesc => 'Espaces de travail · projets et collaboration';
	@override String get zoneOrgTools => 'Outils d\'entreprise';
	@override String get zoneOrgToolsDesc => 'Projets et tâches d\'espaces de travail autorisés dans cette entreprise';
	@override String get adminMembers => 'Gouvernance des membres';
	@override String get adminMembersDesc => 'Rôles · retirer des membres';
	@override String get adminInvitations => 'Gestion des invitations';
	@override String get adminInvitationsDesc => 'Créer et révoquer des invitations';
	@override String get adminManage => 'Administration';
	@override String get adminManageDesc => 'Espaces de travail · groupes · canaux';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$fr_FR extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'Membres de l\'espace · ${ws}';
	@override String get invite => 'Inviter des membres';
	@override String get inviteHint => 'Inviter via l\'assistant existant (propriétaire de l\'espace uniquement)';
	@override String get readOnlyHint => 'Vue en lecture seule ; les écritures sont réservées au propriétaire de l\'espace.';
	@override String memberCount({required Object count}) => 'Membres ${count}';
	@override String get notFound => 'Espace de travail introuvable ou non visible';
	@override String get roleOwner => 'Propriétaire';
	@override String get roleMember => 'Membre';
	@override String get roleGuest => 'Invité';
	@override String get changeRole => 'Changer le rôle';
	@override String get setRoleMember => 'Définir comme membre';
	@override String get setRoleGuest => 'Définir comme invité';
	@override String get transferOwner => 'Transférer le propriétaire';
	@override String transferOwnerTitle({required Object name}) => 'Transférer le propriétaire de « ${name} » ?';
	@override String get transferOwnerBody => 'Après le transfert, vous n\'êtes plus propriétaire ; les droits de gouvernance passent à l\'autre personne, qui peut retransférer.';
	@override String get removeMember => 'Retirer le membre';
	@override String removeTitle({required Object name}) => 'Retirer « ${name} » ?';
	@override String get removeBody => 'Le membre quitte cet espace ; s\'il possède encore des projets ou a des tâches ouvertes, le serveur refuse et liste les conflits.';
	@override String get archivedReadOnly => 'Espace archivé : les écritures de gouvernance sont désactivées par le serveur.';
}

// Path: organization.tools
class _Translations$organization$tools$fr_FR extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Outils d\'entreprise';
	@override String titleWithOrg({required Object name}) => '${name} · Outils d\'entreprise';
	@override String get scopeNote => 'Seuls les espaces de travail rejoints dans cette entreprise et leurs projets sont listés ; tâches et jalons sont dans le détail du projet.';
	@override String get archivedNote => 'Entreprise archivée : la zone outils est en lecture seule.';
	@override String get workspaceEmpty => 'Aucun espace rejoint';
	@override String get workspaceEmptyHint => 'Les espaces de cette entreprise que vous n\'avez pas rejoints n\'apparaissent pas ici.';
	@override String projectCount({required Object count}) => 'Projets ${count}';
	@override String get projectsEmpty => 'Aucun projet';
	@override String projectsError({required Object err}) => 'Échec du chargement des projets : ${err}';
	@override String get moreInWorkspaceShell => 'Parcourir tous les espaces';
	@override String get moreInWorkspaceShellHint => 'Ouvrir le sélecteur global d\'espaces (inter-entreprises).';
}

// Path: organization.chart
class _Translations$organization$chart$fr_FR extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => 'Zoom avant';
	@override String get zoomOut => 'Zoom arrière';
	@override String get fit => 'Ajuster à la fenêtre';
	@override String get expand => 'Développer les sous-services';
	@override String get collapse => 'Réduire les sous-services';
	@override String get gestureHint => 'Glisser pour déplacer · Pincer pour zoomer';
	@override String directMembers({required Object count}) => '${count} membres à ce niveau';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$fr_FR extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$fr_FR._(TranslationsFrFr root) : this._root = root, super.internal(root);

	final TranslationsFrFr _root; // ignore: unused_field

	// Translations
	@override String get cleanupRecordLabel => 'Notes';
	@override String get cleanupResourcesTruncated => 'Seuls les 20 premiers éléments sont affichés ; après traitement, actualisez pour vérifier le reste.';
	@override String get openPersonalTalkRecords => 'Voir les notes personnelles en face à face';
	@override String get talkRecordCleanupPendingBody => 'Les notes sont supprimées, le nettoyage des fichiers n\'est pas terminé. L\'avancement réel est consultable ; les règles de conservation ou protections de traitement ne peuvent pas être ignorées manuellement.';
	@override String get talkRecordCleanupPendingTitle => 'Les fichiers audio sont encore en cours de nettoyage';
	@override String get talkRecordOrganizationOwnerPendingBody => 'Transférez d\'abord la responsabilité des notes en face à face d\'entreprise. Le transfert ne lève pas automatiquement les références d\'identité historiques.';
	@override String get talkRecordOrganizationOwnerPendingTitle => 'Notes en face à face d\'entreprise non transférées';
	@override String get talkRecordPersonalPendingBody => 'Traitez d\'abord vos notes personnelles en face à face, puis revérifiez les conditions de suppression du compte.';
	@override String get talkRecordPersonalPendingTitle => 'Notes personnelles en face à face à traiter';
	@override String get talkRecordRetainedIdentityPendingBody => 'Des éléments historiques référencent encore cette identité ; la suppression du compte ne peut pas aboutir. Le transfert des notes ne garantit pas la levée de ces références.';
	@override String get talkRecordRetainedIdentityPendingTitle => 'Références d\'identité historiques à vérifier';
	@override String get unknownBlockerTitle => 'Des points restent à traiter';
	@override String get viewTalkRecordCleanup => 'Voir l\'avancement du nettoyage';
	@override String get switchSpace => 'Changer d\'espace';
	@override String get personalSpace => 'Espace personnel';
	@override String get enterpriseSpaces => 'Espaces d\'entreprise';
	@override String get currentSpace => 'Espace actuel';
	@override String get enterpriseInfo => 'Informations sur l\'entreprise';
	@override String get collaborationSpace => 'Espaces de collaboration';
	@override String get groupContent => 'Contenu des groupes';
	@override String get groupCollaboration => 'Collaboration de groupe';
	@override String get defaultWorkspace => 'Espace de travail par défaut';
	@override String get defaultAvailable => 'Configuré';
	@override String get defaultUnknown => 'Temporairement indisponible';
	@override String get defaultHint => 'Rejoignez l\'espace de travail correspondant pour y accéder ; le réglage par défaut n\'accorde pas l\'accès automatiquement.';
	@override String get accountCheck => 'Vérifications avant suppression du compte';
	@override String workspaceContext({required Object name}) => 'Espace de travail : ${name}';
	@override String get noIntro => 'Aucune description';
}

/// The flat map containing all translations for locale <fr-FR>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFrFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'Compte',
			'account.accountSecurity' => 'Sécurité du compte',
			'account.avatar' => 'Photo de profil',
			'account.accountSecurityEnhance' => 'Améliorer la sécurité du compte',
			'account.bindMobile' => 'Associer le numéro de téléphone',
			'account.bindMobileFor' => 'Utilisé pour la connexion, la récupération du mot de passe et la réception de notifications importantes.',
			'account.linkEmail' => 'Associer l\'adresse e-mail',
			'account.linkEmailFor' => 'Utilisé pour la connexion, l\'authentification et la réception des factures.',
			'account.codeSentToEmail' => 'Code envoyé par e-mail',
			'account.codeSentToMobile' => 'Code envoyé par SMS',
			'account.currentDevice' => 'Appareil actuel',
			'account.deviceAvailableSpace' => 'Espace disponible sur l\'appareil',
			'account.deviceList' => 'Liste des appareils',
			'account.deviceName' => 'Nom de l\'appareil',
			'account.deviceType' => 'Type d\'appareil',
			'account.deviceUsedSpace' => 'Espace utilisé sur l\'appareil',
			'account.email' => 'E-mail',
			'account.forgotPassword' => 'Mot de passe oublié ?',
			'account.gender' => 'Genre',
			'account.groupQrcode' => 'Code QR du groupe',
			'account.hintLoginAccount' => 'Compte/E-mail',
			'account.logOut' => 'Se déconnecter',
			'account.areYouSureLogOut' => 'Êtes-vous sûr de vouloir vous déconnecter ?',
			'account.login' => 'Se connecter',
			'account.loginDeviceManagement' => 'Gestion des appareils connectés',
			'account.loginEmail' => 'E-mail de connexion',
			'account.logoutAccount' => 'Supprimer le compte',
			'account.mobile' => 'Téléphone',
			'account.mobileQuickLogin' => 'Connexion rapide',
			'account.myAccount' => 'Mon compte',
			'account.myQrcode' => 'Mon code QR',
			'account.newPassword' => 'Nouveau mot de passe',
			'account.newlyRegisteredPeople' => 'Nouveaux inscrits',
			'account.nickname' => 'Surnom',
			'account.nicknameHint' => 'Entrez un surnom.',
			'account.password' => 'Mot de passe',
			'account.recoverPassword' => 'Récupérer le mot de passe',
			'account.birthday' => 'Date de naissance',
			'account.region' => 'Région',
			'account.retypePassword' => 'Ressaisir le mot de passe',
			'account.scanQrCode' => 'Scanner le code QR',
			'account.setNickname' => 'Définir le surnom',
			'account.signature' => 'Signature',
			'account.signup' => 'S\'inscrire',
			'account.sourceQrcode' => 'Ajouter via scan',
			'account.changeEmail' => 'Modifier l\'e-mail',
			'account.bindEmail' => 'Associer l\'e-mail',
			'account.currentEmail' => 'E-mail actuel',
			'account.setPassword' => 'Définir le mot de passe',
			'account.setLoginPassword' => 'Définir le mot de passe de connexion',
			'account.enhanceAccountSecurity' => 'Améliorer la sécurité du compte',
			'account.passwordLengthRequirement' => 'Le mot de passe doit contenir de 4 à 32 caractères.',
			'account.passwordMinLength' => ({required Object min}) => 'Le mot de passe doit contenir au moins ${min} caractères.',
			'account.pleaseEnterPassword' => 'Entrez le mot de passe.',
			'account.changeMobile' => 'Changer de numéro de téléphone',
			'account.currentMobile' => 'Numéro de téléphone actuel',
			'account.newMobile' => 'Nouveau numéro de téléphone',
			'account.enterMobileHint' => 'Entrez le numéro de téléphone',
			'account.privacyLogoutAccount' => 'Supprimer le compte',
			'account.wallet' => 'Portefeuille',
			'account.changeLoginPassword' => 'Modifier le mot de passe de connexion',
			'account.otherDevice' => 'Autre appareil',
			'account.loginPassword' => 'Mot de passe de connexion',
			'account.loginPasswordDesc' => 'Utilisé pour se connecter au compte IMBoy.',
			'account.oldPassword' => 'Ancien mot de passe',
			'account.enterOldPassword' => 'Entrez l\'ancien mot de passe.',
			'account.enterNewPassword' => 'Entrez le nouveau mot de passe.',
			'account.enterNewPasswordAgain' => 'Entrez à nouveau le nouveau mot de passe.',
			'account.myQRCode' => 'Mon code QR',
			'account.profile' => 'Profil',
			'account.setGender' => 'Définir le genre',
			'account.setBirthday' => 'Définir la date de naissance',
			'account.nicknameRules' => '• Longueur du surnom : 2-24 caractères • Ne peut pas contenir uniquement des espaces ou des émojis • Ne peut pas contenir de mots sensibles • Les modifications seront reflétées dans tous les chats',
			'account.refreshDeviceKey' => 'Actualiser la clé',
			'account.refreshDeviceKeyHint' => 'Si les messages ne se déchiffrent pas, actualisez la clé ici',
			'account.refreshingDeviceKey' => 'Actualisation de la clé...',
			'account.deviceKeyRefreshed' => 'Clé actualisée',
			'account.rechargeTitle' => 'Recharger',
			'account.rechargeAmountHint' => 'Montant (yuan), 0.01–10000',
			'account.rechargeAmountExample' => 'ex. 100',
			'account.e2eeDeviceIdLabel' => 'ID d\'appareil',
			'account.webQRLoginTitle' => 'Connexion par QR code',
			'account.webQRLoginHint' => 'Scannez le QR code avec l\'app ImBoy',
			'account.webSwitchToPassword' => 'Connexion par mot de passe',
			'account.webPasswordLoginTitle' => 'Connexion compte',
			'account.webAccountHint' => 'Compte/mobile/e-mail',
			'account.webPasswordHint' => 'Mot de passe',
			'account.pleaseRelogin' => 'Reconnectez-vous',
			'account.otherLoginMethods' => 'Autres méthodes de connexion',
			'account.alipaySim.alipaySuccess' => 'Paiement réussi',
			'account.alipaySim.balanceSource' => 'Solde du compte',
			'account.alipaySim.confirmPay' => 'Confirmer le paiement',
			'account.alipaySim.energy' => 'Paiement réussi : 5 g d\'énergie verte offerts',
			'account.alipaySim.enterPassword' => 'Veuillez saisir le mot de passe de paiement',
			'account.alipaySim.huabei' => 'Huabei en plusieurs fois',
			'account.alipaySim.paymentAmount' => 'Montant :',
			'account.alipaySim.selectMethod' => 'Choisir le mode de paiement',
			'account.alipaySim.storeName' => 'Boutique phare des technologies de l\'information',
			'account.logoutCancelRequest' => 'Retirer la demande de suppression du compte',
			'account.logoutCancelledNote' => 'Demande de suppression du compte retirée',
			'account.logoutPendingBanner' => ({required Object date}) => 'Demande de suppression soumise ; finalisation prévue le ${date}',
			'account.logoutPendingHeader' => 'Statut de la demande de suppression',
			'account.logoutRetainedHeader' => 'Conservation des données',
			'account.logoutRetainedNote' => 'Après la suppression : les journaux d\'audit et les enregistrements financiers sont conservés puis anonymisés conformément à la loi ; les groupes/espaces de travail/canaux que vous possédez seront transférés en priorité aux membres successeurs',
			'account.payCancelled' => 'Paiement annulé',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodComingSoon' => 'Ce mode de paiement sera bientôt disponible, restez à l\'écoute',
			'account.payMethodMock' => 'Paiement simulé (environnement de développement)',
			'account.payMethodTitle' => 'Choisir le mode de paiement',
			'account.payMethodWallet' => 'Solde du portefeuille',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.bindAlipay' => 'Lier Alipay',
			'account.unbindAlipay' => 'Délier',
			'account.confirmUnbindAlipay' => 'Confirmer la déliaison',
			'account.loginHistoryTitle' => 'Historique de connexion',
			'account.loginHistorySelected' => ({required Object account}) => 'Compte sélectionné : ${account}',
			'account.loginHistoryChooseToClear' => 'Sélectionnez un compte enregistré avant d’effacer ses données',
			'account.loginHistoryClear' => 'Effacer les données locales du compte sélectionné',
			'account.loginHistoryClearTitle' => 'Effacer les données locales de ce compte ?',
			'account.loginHistoryClearConfirm' => 'Confirmer l’effacement',
			'account.loginHistoryClearBody' => ({required Object account}) => 'Effacer toutes les données locales du compte « ${account} » sur cet appareil ? Vous devrez vous reconnecter après l’effacement. Le compte et ses données sur le serveur ne seront pas supprimés.',
			'account.loginHistoryClearFailed' => 'Nettoyage incomplet',
			'account.loginHistoryIdentityUnavailable' => 'Connectez-vous une fois à ce compte, puis déconnectez-vous et réessayez. Cette ancienne entrée ne permet pas d’identifier le compte avec certitude ; aucune donnée n’a été effacée.',
			'account.loginHistoryCleanupBusy' => 'Déconnectez-vous du compte actuel et attendez la fin de toute connexion ou opération de nettoyage avant de réessayer.',
			'account.loginHistorySharedData' => 'Ce compte partage des données locales avec un autre environnement de connexion et ne peut pas être nettoyé séparément pour le moment.',
			'account.loginHistoryOwnershipUnavailable' => 'Cet appareil contient d’anciennes données partagées dont le compte propriétaire ne peut pas être déterminé. Aucune donnée n’a été effacée. Pour préserver les autres comptes, traitez ces anciennes données avant de réessayer.',
			'account.switchAccount' => 'Changer de compte',
			'agent.plazaTitle' => 'Assistants IA',
			'agent.transparencyBanner' => 'Tous les membres ici sont des assistants IA, clairement identifiés. Dans les discussions chiffrées, il n\'y a que de vraies personnes.',
			'agent.searchHint' => 'Rechercher un assistant',
			'agent.emptyTitle' => 'Aucun assistant IA pour le moment. Revenez plus tard.',
			'agent.searchEmpty' => 'Aucun assistant correspondant',
			'agent.sendMessage' => 'Message',
			'agent.badgeAi' => 'IA',
			'agent.badgeOfficial' => 'Officiel',
			'agent.badgeAiA11y' => 'Assistant IA',
			'agent.badgeOfficialA11y' => 'Compte officiel',
			'agent.legacyBotGoPlaza' => 'Aller à la place des assistants',
			'agent.legacyBotMigrated' => 'Cette entrée de robot a été mise à niveau. Rendez-vous sur la place des assistants IA pour discuter avec vos assistants',
			'agentTask.title' => 'Tâches IA',
			'agentTask.working' => 'Exécution en cours',
			'agentTask.submitted' => 'Soumise',
			'agentTask.progress' => 'En cours',
			'agentTask.completed' => 'Terminée',
			'agentTask.failed' => 'Échec de l\'exécution',
			'agentTask.cancelled' => 'Annulée',
			'agentTask.awaitingApproval' => 'En attente d\'approbation',
			'agentTask.approve' => 'Approuver',
			'agentTask.reject' => 'Rejeter',
			'appeal.title' => 'Sanctions & recours',
			'appeal.actionsSection' => 'Sanctions me concernant',
			'appeal.actionsEmpty' => 'Aucune sanction',
			'appeal.appealsSection' => 'Mes recours',
			'appeal.appealsEmpty' => 'Aucun recours',
			'appeal.dialogTitle' => 'Faire un recours',
			'appeal.reasonPlaceholder' => 'Indiquez le motif (obligatoire)',
			'appeal.submit' => 'Envoyer',
			'appeal.submitFailed' => 'Échec de l\'envoi',
			'appeal.appealedTag' => 'Recours déposé',
			'appeal.appealableTag' => 'Recours possible',
			'appeal.actionWarning' => 'Avertissement',
			'appeal.actionGroupMute' => 'Muet du groupe',
			'appeal.actionGroupKick' => 'Exclu du groupe',
			'appeal.actionReject' => 'Contenu rejeté',
			'appeal.actionAccountRestrict' => 'Compte restreint',
			'appeal.actionContentRemoval' => 'Contenu supprimé',
			'appeal.statusPending' => 'En examen',
			'appeal.statusAccepted' => 'Annulée',
			'appeal.statusRejected' => 'Maintenue',
			'appeal.allClearTitle' => 'Tout est en ordre',
			'appeal.allClearSubtitle' => 'Aucune mesure prise à votre encontre, aucun recours nécessaire.',
			'attachmentManager.allChannels' => 'Tous les canaux',
			'attachmentManager.allGroups' => 'Tous les groupes',
			'attachmentManager.allPeople' => 'Tous les auteurs du téléversement',
			'attachmentManager.cacheAction' => 'Vider le cache temporaire',
			'attachmentManager.cacheConfirmBody' => 'Le cache temporaire de téléchargement et d\'aperçu sera vidé. L\'historique des discussions, les clés de chiffrement et les pièces jointes d\'entreprise dans le cloud ne seront pas supprimés. Certains contenus devront être téléchargés à nouveau lors d\'une prochaine consultation.',
			'attachmentManager.cacheConfirmTitle' => 'Vider le cache temporaire ?',
			'attachmentManager.cacheFailed' => 'Échec du vidage du cache. Réessayez plus tard',
			'attachmentManager.centerHint' => 'Recherche les pièces jointes des groupes, canaux et notes en face à face de l\'espace de travail actuel que vous êtes autorisé à consulter.',
			'attachmentManager.clearFilters' => 'Effacer les filtres',
			'attachmentManager.clearFiltersAction' => 'Effacer les filtres',
			'attachmentManager.dateRange' => 'Période',
			'attachmentManager.emptyHint' => 'Essayez d\'autres mots-clés ou filtres',
			'attachmentManager.emptyLocal' => 'Aucune pièce jointe consultable sur cet appareil',
			'attachmentManager.emptySearch' => 'Aucune pièce jointe correspondante trouvée',
			'attachmentManager.enterpriseBoundary' => 'Les pièces jointes marquées « Conservation d\'entreprise » sont conservées dans le cloud de l\'entreprise ; elles ne sont pas supprimées lors du vidage du cache de l\'appareil ou de l\'historique des discussions. Les droits d\'accès restent régis par ceux du groupe, du canal ou de la note en face à face d\'origine.',
			'attachmentManager.enterpriseHint' => 'Choisissez un groupe de l\'espace de travail actuel pour voir les fichiers du cloud.',
			'attachmentManager.enterpriseRetained' => 'Conservation d\'entreprise',
			'attachmentManager.enterpriseTitle' => 'Pièces jointes d\'entreprise',
			'attachmentManager.enterpriseUnmanaged' => 'Hors conservation',
			'attachmentManager.governanceAction' => 'Gouvernance des pièces jointes',
			'attachmentManager.governanceExtendAction' => 'Prolonger la conservation',
			'attachmentManager.governanceExtendUntil' => 'Prolonger jusqu\'au',
			'attachmentManager.governanceHoldAction' => 'Appliquer un gel légal',
			'attachmentManager.governanceHoldReason' => 'Motif du gel (200 caractères max)',
			'attachmentManager.governancePhysicalPending' => 'Une purge approuvée ne signifie pas que le fichier est déjà supprimé ; l\'avancement réel est visible dans l\'état de purge.',
			'attachmentManager.governancePurgeAction' => 'Approuver la purge',
			'attachmentManager.governancePurgeApproved' => 'Purge approuvée',
			'attachmentManager.governancePurgeConfirm' => 'Approuver la purge de cette pièce jointe ? Après approbation, l\'état de gouvernance est irréversible. La purge ne commencera que si toutes les conditions de protection (références, téléversement, traitement) sont remplies.',
			'attachmentManager.governanceRefreshConflict' => 'La version de l\'enregistrement a changé. Actualisez, vérifiez puis renvoyez.',
			'attachmentManager.governanceReleaseHoldAction' => 'Lever le gel légal',
			'attachmentManager.groupSource' => 'Pièces jointes de groupe',
			'attachmentManager.loadFailed' => 'Échec du chargement des pièces jointes. Réessayez',
			'attachmentManager.loadMore' => 'Charger plus',
			'attachmentManager.localOnly' => 'Index local des messages',
			'attachmentManager.moreFailed' => 'Impossible de charger davantage. Réessayez plus tard.',
			'attachmentManager.openSource' => 'Voir le message d\'origine',
			'attachmentManager.organizationCenterHint' => 'Recherche les pièces jointes de l\'entreprise auxquelles vous avez accès, y compris les notes en face à face non rattachées à un espace de travail.',
			'attachmentManager.personSearch' => 'Nom, compte ou numéro de l\'auteur du téléversement',
			'attachmentManager.personalBoundary' => 'Visible sur cet appareil ne signifie pas sauvegardé dans le cloud. Vider le cache conserve l\'index des messages ; après suppression de l\'historique des discussions, rien n\'est restauré automatiquement. Les contenus chiffrés exigent toujours des clés disponibles.',
			'attachmentManager.personalHint' => 'Recherche les pièces jointes d\'après l\'historique local des discussions. Touchez un fichier pour revenir au message d\'origine.',
			'attachmentManager.personalTitle' => 'Pièces jointes de l\'appareil',
			'attachmentManager.resultCount' => ({required Object count}) => '${count} pièces jointes au total',
			'attachmentManager.retryAction' => 'Réessayer',
			'attachmentManager.searchGroupsHint' => 'Rechercher des groupes',
			'attachmentManager.searchHint' => 'Rechercher un nom de pièce jointe',
			'attachmentManager.selectChannelTitle' => 'Choisir un canal',
			'attachmentManager.selectGroupTitle' => 'Choisir un groupe',
			'attachmentManager.sourceAll' => 'Toutes les sources',
			'attachmentManager.sourceChannels' => 'Canaux',
			'attachmentManager.sourceGroups' => 'Groupes',
			'attachmentManager.sourceTalkRecords' => 'Notes en face à face',
			'attachmentManager.storageHint' => 'Ici, vous gérez l\'occupation de l\'appareil ; pour rechercher et consulter les pièces jointes, utilisez les pièces jointes de l\'appareil.',
			'attachmentManager.talkRecordSourceHint' => 'Consultez les notes en face à face ; la lecture et l\'export restent régis par les droits sur la note.',
			'attachmentManager.title' => 'Pièces jointes',
			'attachmentManager.unavailableSource' => 'La conversation source n\'existe plus ; impossible d\'ouvrir la pièce jointe en toute sécurité',
			'billing.title' => 'Abonnements',
			'billing.planPeriodMonthly' => 'Mensuel',
			'billing.planPeriodYearly' => 'Annuel',
			'billing.subscribe' => 'S\'abonner',
			'billing.currentPlan' => 'Offre actuelle',
			'billing.noPlans' => 'Aucune offre disponible pour le moment. À venir',
			'billing.loadFailed' => 'Échec du chargement. Tirez pour réessayer',
			'billing.retry' => 'Réessayer',
			'billing.paySuccess' => 'Abonnement réussi',
			'billing.payFailed' => 'Paiement échoué',
			'billing.payCancelled' => 'Paiement annulé',
			'billing.payMethodTitle' => 'Choisir un moyen de paiement',
			'billing.payMethodMock' => 'Paiement test (développement uniquement)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'Ce moyen de paiement arrive bientôt',
			'billing.quotaUnlimited' => 'Illimité',
			'channel.composeLeaveImagesLost' => 'Les images sélectionnées ne seront pas enregistrées. Quitter quand même ?',
			'channel.title' => 'Canaux',
			'channel.loading' => 'Chargement...',
			'channel.subscribed' => 'Abonné',
			'channel.managed' => 'Géré',
			'channel.writeArticle' => 'Écrire une publication',
			'channel.discover' => 'Découvrir',
			'channel.create' => 'Créer un canal',
			'channel.creationRecoveryUnavailable' => 'Résultat de création inconnu, veuillez réessayer plus tard',
			'channel.searchHint' => 'Rechercher par nom ou ID',
			'channel.noResults' => 'Aucun canal trouvé',
			'channel.noRecommendedChannels' => 'Aucune chaîne recommandée Revenez plus tard',
			'channel.noSubscribedChannels' => 'Aucun canal abonné Découvrez plus de canaux',
			'channel.noManagedChannels' => 'Aucun canal géré Créez un canal pour commencer',
			'channel.subscribers' => 'abonnés',
			'channel.subscribe' => 'S\'abonner',
			'channel.subscribeSuccess' => 'Abonné avec succès',
			'channel.subscribeFailed' => 'Échec de l\'abonnement',
			'channel.unsubscribe' => 'Se désabonner',
			'channel.unsubscribeConfirm' => 'Se désabonner',
			'channel.unsubscribeConfirmDesc' => 'Voulez-vous vous désabonner ? Vous ne recevrez plus de messages.',
			'channel.share' => 'Partager',
			'channel.shareNotImplemented' => 'Fonctionnalité de partage bientôt disponible',
			'channel.nameLabel' => 'Nom du canal',
			'channel.nameHint' => 'Entrez le nom du canal',
			'channel.nameRequired' => 'Le nom du canal est requis',
			'channel.nameTooLong' => 'Le nom ne peut pas dépasser 50 caractères',
			'channel.descriptionLabel' => 'Description',
			'channel.descriptionHint' => 'Décrivez votre canal (optionnel)',
			'channel.customIdLabel' => 'ID personnalisé (optionnel)',
			'channel.customIdHint' => 'ex: mon_canal',
			'channel.customIdHelper' => 'Permet la recherche par ID',
			'channel.customIdInvalid' => 'Lettres, chiffres et underscores uniquement',
			'channel.customIdLength' => 'Doit contenir 4-30 caractères',
			'channel.typePublic' => 'Public',
			'channel.typePrivate' => 'Privé',
			'channel.typePublicDesc' => 'Tout le monde peut trouver et s\'abonner',
			'channel.typePrivateDesc' => 'Accessible uniquement par lien d\'invitation',
			'channel.createTips' => 'Après création, vous pourrez envoyer des messages à tous les abonnés. Seuls les admins peuvent publier.',
			'channel.today' => 'Aujourd\'hui',
			'channel.yesterday' => 'Hier',
			'channel.daysAgo' => 'jours',
			'channel.messages' => 'Messages',
			'channel.views' => 'Vues',
			'channel.editChannel' => 'Modifier le canal',
			'channel.editChannelNotImplemented' => 'Modification du canal bientôt disponible',
			'channel.manageAdmins' => 'Gérer les admins',
			'channel.manageAdminsNotImplemented' => 'Gestion des admins bientôt disponible',
			'channel.manageSubscribers' => 'Gérer les abonnés',
			'channel.manageSubscribersNotImplemented' => 'Gestion des abonnés bientôt disponible',
			'channel.deleteChannel' => 'Supprimer le canal',
			'channel.deleteChannelConfirm' => 'Êtes-vous sûr de vouloir supprimer ce canal ? Cette action est irréversible.',
			'channel.deleteChannelNotImplemented' => 'Suppression du canal bientôt disponible',
			'channel.channelDeleted' => 'Canal supprimé',
			'channel.deleteChannelFailed' => 'Échec de la suppression du canal',
			'channel.writeMessage' => 'Écrire un message...',
			'channel.publishFailed' => 'Échec de la publication',
			'channel.pinMessage' => 'Épingler le message',
			'channel.unpinMessage' => 'Désépingler',
			'channel.pinMessageNotImplemented' => 'Fonction épingler bientôt disponible',
			'channel.unpinMessageNotImplemented' => 'Fonction désépingler bientôt disponible',
			'channel.messagePinned' => 'Message épinglé',
			'channel.messageUnpinned' => 'Message désépinglé',
			'channel.deleteMessage' => 'Supprimer le message',
			'channel.deleteMessageConfirm' => 'Êtes-vous sûr de vouloir supprimer ce message ?',
			'channel.messageDeleted' => 'Message supprimé',
			'channel.addAdmin' => 'Ajouter un admin',
			'channel.addAdminSuccess' => 'Admin ajouté avec succès',
			'channel.addAdminFailed' => 'Échec de l\'ajout de l\'admin',
			'channel.removeAdmin' => 'Supprimer l\'admin',
			'channel.removeAdminConfirm' => 'Êtes-vous sûr de vouloir supprimer cet admin ?',
			'channel.removeAdminSuccess' => 'Admin supprimé',
			'channel.removeAdminFailed' => 'Échec de la suppression de l\'admin',
			'channel.changeRole' => 'Changer le rôle',
			'channel.updateRoleSuccess' => 'Rôle mis à jour avec succès',
			'channel.updateRoleFailed' => 'Échec de la mise à jour du rôle',
			'channel.selectFromContacts' => 'Depuis les contacts',
			'channel.searchContactsHint' => 'Rechercher pseudo ou compte',
			'channel.noContactsToAdd' => 'Tous les amis sont déjà administrateurs',
			'channel.selectRole' => 'Choisir un rôle',
			'channel.noAdmins' => 'Aucun admin',
			'channel.roleCreator' => 'Créateur',
			'channel.roleAdmin' => 'Admin',
			'channel.roleAdminDesc' => 'Gérer le canal',
			'channel.roleEditor' => 'Éditeur',
			'channel.roleEditorDesc' => 'Publier des messages',
			'channel.searchSubscribers' => 'Rechercher des abonnés',
			'channel.subscriberSearchHint' => 'Rechercher par nom ou ID',
			'channel.noSearchResults' => 'Aucun abonné correspondant trouvé',
			'channel.noSubscribers' => 'Aucun abonné',
			'channel.removeSubscriber' => 'Supprimer l\'abonné',
			'channel.removeSubscriberConfirm' => 'Êtes-vous sûr de vouloir supprimer cet abonné ?',
			'channel.removeSubscriberSuccess' => 'Abonné supprimé',
			'channel.removeSubscriberFailed' => 'Échec de la suppression de l\'abonné',
			'channel.subscribedAt' => 'Abonné le',
			'channel.viewProfile' => 'Voir le profil',
			'channel.inviteFromContacts' => 'Inviter des amis',
			'channel.inviteSearchHint' => 'Rechercher pseudo ou compte',
			'channel.noContactsToInvite' => 'Tous les amis déjà invités ou abonnés',
			'channel.inviteSuccess' => 'Invitation envoyée',
			'channel.inviteFailed' => 'Échec de l\'envoi de l\'invitation',
			'channel.updateSuccess' => 'Canal mis à jour avec succès',
			'channel.updateFailed' => 'Échec de la mise à jour du canal',
			'channel.typeCannotChange' => 'Ne peut pas être modifié après création',
			'channel.stats' => 'Statistiques',
			'channel.shareToChat' => 'Envoyer à un ami',
			'channel.qrcode' => 'QR Code du canal',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'QR Code valable ${days} jours (jusqu\'au ${date})',
			'channel.defaultName' => 'Canal sans nom',
			'channel.noMessagesManaged' => 'La chaîne n\'a pas encore publié de contenu',
			'channel.noMessagesManagedDesc' => 'En tant que propriétaire, vous pouvez publier le premier contenu ci-dessous',
			'channel.noMessagesVisitor' => 'Abonnez-vous pour voir le contenu de la chaîne',
			'channel.noMessagesVisitorDesc' => 'Le contenu de cette chaîne sera disponible après votre abonnement',
			'channel.noMessagesSubscribed' => 'La chaîne n\'a pas encore publié de contenu',
			'channel.noMessagesSubscribedDesc' => 'Abonnement réussi ! Attendez les prochaines publications de l\'auteur',
			'channel.continueEditing' => 'Continuer la modification',
			'channel.publishFirstContent' => 'Publier le premier contenu',
			'channel.noSubscribersDesc' => 'Aucun abonné pour le moment, partagez la chaîne avec vos amis',
			'channel.emoji' => 'Emoji',
			'channel.justNow' => 'À l\'instant',
			'channel.minutesAgo' => 'min',
			'channel.hoursAgo' => 'h',
			'channel.weeksAgo' => 'sem.',
			'channel.visibilityLabel' => 'Visibilité',
			'channel.accessTypeLabel' => 'Tarification',
			'channel.accessTypeFree' => 'Gratuit',
			'channel.accessTypePaid' => 'Payant',
			'channel.typePublicPaidDesc' => 'Tout le monde peut découvrir la chaîne et s\'abonner après achat',
			'channel.typePrivatePaidDesc' => 'Seuls les utilisateurs invités peuvent accéder à l\'achat et s\'abonner après paiement',
			'channel.addImage' => 'Ajouter une image',
			'channel.allCategories' => 'Tout',
			'channel.articleBodyHint' => 'Écrivez ici… gras, italique, titres, listes et autres formats pris en charge',
			'channel.cancelOrder' => 'Annuler la commande',
			'channel.cancelOrderConfirmMessage' => 'Voulez-vous vraiment annuler cette commande en attente de paiement ? Le paiement ne pourra plus être effectué ensuite.',
			'channel.cancelOrderConfirmTitle' => 'Confirmer l\'annulation de la commande',
			'channel.cancelOrderSuccess' => 'Commande annulée',
			'channel.channelNotFound' => 'Canal introuvable',
			'channel.comment' => 'Commenter',
			'channel.commentDeleteNoPermission' => 'Vous n\'avez pas le droit de supprimer ce commentaire',
			'channel.commentFailed' => 'Échec du commentaire',
			'channel.coverLabel' => 'Couverture',
			'channel.coverSet' => 'Définie comme couverture',
			'channel.deleteComment' => 'Supprimer le commentaire',
			'channel.deleteCommentConfirm' => 'Voulez-vous vraiment supprimer ce commentaire ?',
			'channel.formatBold' => 'Gras',
			'channel.formatHeading' => 'Titre',
			'channel.formatItalic' => 'Italique',
			'channel.formatLink' => 'Lien',
			'channel.formatList' => 'Liste',
			'channel.formatQuote' => 'Citation',
			'channel.formatStrikethrough' => 'Barré',
			'channel.like' => 'J\'aime',
			'channel.linkTextPlaceholder' => 'Texte du lien',
			'channel.myOrders' => 'Mes commandes',
			'channel.noComments' => 'Aucun commentaire',
			'channel.noOrders' => 'Aucun historique de commandes',
			'channel.orderAmount' => 'Montant',
			'channel.orderChannel' => 'Canal',
			'channel.orderContinuePay' => 'Poursuivre le paiement',
			'channel.orderCreatedAt' => 'Date de commande',
			'channel.orderDetail' => 'Détails de la commande',
			'channel.orderNo' => 'N° de commande',
			'channel.orderPaidAt' => 'Date de paiement',
			'channel.orderPaymentMethod' => 'Mode de paiement',
			'channel.orderStatusCancelled' => 'Annulée',
			'channel.orderStatusExpired' => 'Expirée',
			'channel.paywallUnavailable' => 'Fonctionnalités payantes indisponibles',
			'channel.paywallUnavailableHint' => 'Le contenu payant de cette chaîne n\'est pas encore disponible. Revenez plus tard.',
			'channel.orderStatusLabel' => 'Statut',
			'channel.orderStatusPaid' => 'Payée',
			'channel.orderStatusPending' => 'En attente de paiement',
			'channel.orderStatusRefunded' => 'Remboursée',
			'channel.orderStatusRefunding' => 'Remboursement en cours',
			'channel.orderSubscriptionPeriod' => 'Période d\'abonnement',
			'channel.orderValidUntil' => 'Valable jusqu\'au',
			'channel.payAlipay' => 'Alipay',
			'channel.payWallet' => 'Solde du portefeuille',
			'channel.payWechat' => 'WeChat Pay',
			'channel.preview' => 'Aperçu',
			'channel.publish' => 'Publier',
			'channel.readFull' => 'Lire la suite',
			'channel.refundApply' => 'Demander un remboursement',
			'channel.refundConfirmMessage' => 'Voulez-vous vraiment demander le remboursement de cette commande ? L\'abonnement sera annulé après remboursement.',
			'channel.refundConfirmTitle' => 'Confirmer le remboursement',
			'channel.refundSuccess' => 'Demande de remboursement soumise',
			'channel.reply' => 'Répondre',
			'channel.replyTo' => 'Répondre à',
			'channel.sortNewest' => 'Plus récents',
			'channel.sortPopular' => 'Populaires',
			'channel.titleOptional' => 'Titre (facultatif)',
			'channel.writeComment' => 'Écrire un commentaire...',
			'channel.info' => 'Informations de la chaîne',
			'channel.settings' => 'Paramètres de la chaîne',
			'channel.inviteAdmins' => 'Inviter des administrateurs',
			'channel.shareToMyStatus' => 'Partager sur mon statut',
			'channel.creator' => 'Créateur',
			'channel.admin' => 'Administrateur',
			'channel.editor' => 'Éditeur',
			'channel.privacyTitle' => 'Chaînes publiques et confidentialité',
			'channel.privacyDesc' => 'Tout le monde peut trouver et suivre cette chaîne. Votre numéro de téléphone reste totalement masqué pour les autres abonnés et les administrateurs.',
			'channel.aboutThisChannel' => 'À propos de cette chaîne',
			'channel.changePhoto' => 'Modifier la photo',
			'channel.addPhoto' => 'Ajouter une photo',
			'channel.addDescription' => 'Ajouter une description',
			'channel.channelCreated' => ({required Object name}) => 'Chaîne « ${name} » créée',
			'channel.startGrowing' => ({required Object name}) => 'Faites grandir « ${name} »',
			'channel.shareInviteText' => ({required Object name, required Object url}) => 'Venez suivre ma chaîne « ${name} » : ${url}',
			'channel.discussion' => 'Discussion',
			'channel.joinDiscussion' => 'Rejoindre la discussion',
			'channel.discussionIneligible' => 'Abonnez-vous à cette chaîne pour rejoindre son groupe de discussion',
			'channel.essence' => 'À la une',
			'channel.allPosts' => 'Toutes les publications',
			'channel.editPostTags' => 'Modifier les tags',
			'channel.linkTitle' => 'Lien du canal',
			'channel.copyLink' => 'Copier le lien',
			'channel.shareLink' => 'Partager le lien',
			'channel.linkAccessHint' => 'Le lien ouvre le canal. L’accès et l’abonnement restent soumis aux autorisations du canal. Les canaux d’entreprise sont réservés aux membres autorisés.',
			'channel.personalChannelLabel' => 'Canal personnel',
			'channel.enterpriseChannelLabel' => 'Canal interne de l’entreprise',
			'channel.subscribePending' => 'Abonné ; actualisation en cours',
			'channel.subscribeRefresh' => 'Actualiser l’abonnement',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '${count} nouvelles mises à jour',
			'channel.editLeaveUnsaved' => 'Les modifications ne sont pas enregistrées. Les abandonner et quitter ?',
			'channel.avatarNotUploaded' => 'La photo de profil n’a pas été envoyée. Réessayez ou restaurez-la avant d’enregistrer.',
			'channel.restoreAvatar' => 'Restaurer la photo',
			'chat.bankCard' => 'Carte bancaire',
			'chat.receivePayment' => 'Paiement et réception',
			'chat.alreadyMember' => 'Déjà membre',
			'chat.awaitingReply' => 'En attente de réponse',
			'chat.businessCard' => 'Carte de visite',
			'chat.busyTryAgainLater' => 'Votre interlocuteur est occupé. Réessayez plus tard.',
			'chat.later' => 'Plus tard',
			'chat.peerIsTyping' => ({required Object name}) => '${name} écrit...',
			'chat.chatHoldDownTalk' => 'Maintenez pour parler',
			'chat.chatMessage' => 'Message de conversation',
			'chat.chatSettingMute' => 'Ne pas déranger',
			'chat.chatSettingMuted' => 'Ne pas déranger activé',
			'chat.chatSettingUnmuted' => 'Ne pas déranger désactivé',
			'chat.chatStatusSending' => 'Envoi en cours',
			'chat.chatStatusSent' => 'Envoyé',
			'chat.chatStatusDelivered' => 'Livré',
			'chat.chatStatusSeen' => 'Lu',
			'chat.createGroupF2f' => 'Créer un groupe en face à face',
			'chat.displayProfile' => 'Afficher votre profil',
			'chat.file' => 'Fichier',
			'chat.unknownFile' => 'Fichier inconnu',
			'chat.fileSize' => 'Taille du fichier',
			'chat.forward' => 'Transférer',
			'chat.forwardTo' => 'Transférer à',
			'chat.forwardToFriend' => 'Transférer à un ami',
			'chat.forwardedToChats' => ({required Object count}) => 'Transféré à ${count} conversations',
			'chat.batchForwardTargetLimit' => ({required Object max}) => 'Sélectionnez au maximum ${max} conversations',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => 'Transfert ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => 'Transfert terminé : ${success} réussi(s), ${failed} échoué(s)',
			'chat.batchForwardRetryFailed' => 'Réessayer uniquement les échecs',
			'chat.batchForwardLimitMessages' => ({required Object max}) => 'Transférez au maximum ${max} messages',
			'chat.bundleTitle' => 'Historique de discussion',
			'chat.bundlePreview' => ({required Object count}) => '[Historique] ${count} messages',
			'chat.great' => 'Excellent',
			'chat.groupFile' => 'Fichiers du groupe',
			'chat.groupFileImagePreview' => 'Aperçu image',
			'chat.groupFileVideoPreview' => 'Aperçu vidéo',
			'chat.groupFileAudioPreview' => 'Aperçu audio',
			'chat.groupFileMediaPause' => 'Pause',
			'chat.groupFileMediaPlay' => 'Lire',
			'chat.groupFileUrlMissing' => 'Adresse du fichier manquante, ouverture impossible',
			'chat.groupFileUrlInvalid' => 'Adresse du fichier invalide',
			'chat.groupFilePreview' => 'Aperçu du fichier',
			'chat.groupFileUnnamed' => 'Fichier sans nom',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => '${category} : aucun fichier',
			'chat.groupFileEmpty' => 'Aucun fichier de groupe',
			'chat.groupFileCategoryDoc' => 'Document',
			'chat.groupFileCategoryImage' => 'Image',
			'chat.groupFileCategoryVideo' => 'Vidéo',
			'chat.groupFileCategoryAudio' => 'Audio',
			'chat.groupFileCategoryOther' => 'Autre',
			'chat.groupChat' => 'Conversation de groupe',
			'chat.image' => 'Photo',
			'chat.imageMessage' => '[Image]',
			'chat.initiateChat' => 'Initier une conversation de groupe',
			'chat.exportMyData' => 'Exporter mes données',
			'chat.exportDataDesc' => 'Exporter vos infos, contacts et historique de discussion',
			'chat.customMessage' => 'Message personnalisé',
			'chat.card' => 'Carte de visite',
			'chat.messageWasWithdrawn' => 'a retiré un message',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param} a retiré un message',
			'chat.offline' => 'Hors ligne',
			'chat.online' => 'En ligne',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param} existe déjà.',
			'chat.pin' => 'Épingler',
			'chat.pinned' => 'Épinglé',
			'chat.rating' => 'Évaluation',
			'chat.readAgreeParam' => ({required Object param}) => 'J\'ai lu et accepté ${param}',
			'chat.remindMeLater' => 'Me rappeler plus tard.',
			'chat.quickReplyManage' => 'Gérer les réponses rapides',
			'chat.quickReplyEmpty' => 'Aucune réponse rapide. Touchez en bas à droite pour ajouter',
			'chat.quickReplyDuplicate' => 'Contenu déjà existant',
			'chat.quickReplyMaxReached' => ({required Object max}) => 'Max. ${max} réponses',
			'chat.quickReplyHint' => 'Saisir le contenu...',
			'chat.muteMember' => 'Mettre le membre en sourdine',
			'chat.unmuteMember' => 'Retirer la mise en sourdine',
			'chat.muted' => 'En sourdine',
			'chat.mutedFor' => ({required Object label}) => 'Mu : ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} min',
			'chat.muteUnitHours' => ({required Object count}) => '${count} h',
			'chat.muteUnitDays' => ({required Object count}) => '${count} j',
			'chat.youAreMuted' => 'Vous avez été mis en sourdine',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'Vous êtes en sourdine, encore ${minutes} min.',
			'chat.repliedAt' => 'Répondu à',
			'chat.reply' => 'Répondre',
			'chat.resendCode' => 'Renvoyer le code',
			'chat.revoke' => 'Retirer',
			'chat.scanQrCodeBusinessCard' => 'Scanner la carte de visite QR',
			'chat.scanQrEntry' => 'Scanner le code QR',
			'chat.privateChat' => 'Conversation privée',
			'chat.sendFriendRequest' => 'Envoyer une demande d’ami',
			'chat.sendMsgRejected' => 'Message envoyé mais rejeté par votre interlocuteur.',
			'chat.sendMessage' => 'Envoyer un message',
			'chat.sendTo' => 'Envoyer à',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => 'Envoi en cours...',
			'chat.socialProfile' => 'Profil social',
			'chat.sureOpenTheFile' => 'Confirmer l\'ouverture du fichier ?',
			'chat.titleMessage' => 'Messages',
			'chat.unpin' => 'Désépingler',
			'chat.userData' => 'Données utilisateur',
			'chat.video' => 'Vidéo',
			'chat.videoMessage' => '[Vidéo]',
			'chat.viewAttachments' => 'Voir les pièces jointes.',
			'chat.viewLargeImage' => 'Voir en grand',
			'chat.voice' => 'Vocal',
			'chat.voiceMessage' => 'Message vocal',
			'chat.youWithdrewAMessage' => 'Vous avez révoqué un message.',
			'chat.formatCheck' => 'Vérification du format',
			'chat.featureRequest' => 'Demande de fonctionnalité',
			'chat.chatResend' => 'Renvoyer',
			'chat.profileExportProfile' => 'Exporter le profil',
			'chat.momentsSend' => 'Envoyer',
			'chat.loginExpiredMessage' => 'Connexion expirée. Veuillez vous reconnecter.',
			'chat.customImage' => 'Image personnalisée',
			'chat.burnAfterReading' => 'Détruire après lecture',
			'chat.goodReadability' => 'Bonne lisibilité',
			'chat.profileCompleteness' => 'Exhaustivité du profil',
			'chat.tagStatistics' => 'Statistiques des étiquettes',
			'chat.unsupportedMessageType' => 'Type de message non pris en charge.',
			'chat.passwordMismatch' => 'Les mots de passe ne correspondent pas.',
			'chat.pleaseTryAgainLater' => 'Réessayez plus tard.',
			'chat.historyUnavailable' => 'Historique des messages temporairement indisponible',
			'chat.historyUnavailableHint' => 'L\'archive d\'historique côté serveur est désactivée ou indisponible. Touchez Réessayer pour resynchroniser',
			'chat.momentsRecordVideo' => 'Filmer une vidéo',
			'chat.momentsVisibilityPrivate' => 'Privé',
			'chat.momentsMediaTooManyImages' => '9 images maximum',
			'chat.momentsMediaTooManyVideos' => '1 vidéo maximum',
			'chat.momentsMediaMixedImageAndVideo' => 'Images et vidéo impossibles ensemble',
			'chat.momentsReplyPrefix' => 'Répondre @',
			'chat.momentsReplySeparator' => '：',
			'chat.momentsReplyingTo' => 'Réponse à @{name}',
			'chat.sendNewMessage' => 'Envoyer un nouveau message',
			'chat.markRead' => 'Marquer comme lu',
			'chat.markUnread' => 'Marquer comme non lu',
			'chat.manualPendingBadge' => 'À traiter',
			'chat.cancelManualPending' => 'Annuler « à traiter »',
			'chat.manualPendingOff' => 'Non à traiter',
			'chat.manualPendingConflict' => ({required Object param}) => 'État actuel du serveur : ${param}',
			'chat.pleaseEnterSignature' => 'Saisissez votre signature',
			'chat.exportProfile' => 'Exporter le profil',
			'chat.setSignature' => 'Définir la signature',
			'chat.setAvatar' => 'Définir l\'avatar',
			'chat.fastForward' => ({required Object seconds}) => 'Avance rapide de ${seconds} secondes',
			'chat.messageId' => 'ID du message',
			'chat.chatType' => 'Type de conversation',
			'chat.deletingMessage' => 'Suppression en cours...',
			'chat.deletingLocalMessage' => 'Suppression du message local en cours...',
			'chat.quickReplyReceived' => 'Reçu',
			'chat.quickReplyThanks' => 'Merci',
			'chat.quickReplyWait' => 'Un instant',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} groupes',
			'chat.groupAlbumCreateTitle' => 'Créer un album de groupe',
			'chat.groupAlbumCreated' => 'Album créé',
			'chat.profileCompleted' => 'Profil complet !',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% complet',
			'chat.createdAtLabel' => ({required Object time}) => 'Créé : ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => 'Expire : ${time}',
			'chat.myReceivedTab' => 'Reçues',
			'chat.orderStatusLabel' => ({required Object status}) => 'Statut : ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => 'Créé : ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => 'Payé : ${time}',
			'chat.orderStatusPending' => 'À payer',
			'chat.orderStatusPaid' => 'Payée',
			'chat.orderStatusRefunded' => 'Remboursée',
			'chat.orderStatusExpired' => 'Expirée',
			'chat.defaultFileName' => 'Fichier',
			'chat.fileUrlInvalid' => 'Lien du fichier invalide',
			'chat.e2eeStatusAvailable' => 'Disponible',
			'chat.e2eeGenerateNewKey' => 'Générer une nouvelle clé',
			'chat.e2eeGenerateNewKeyDesc' => 'Créer une nouvelle paire de clés E2EE (anciens messages indéchiffrables)',
			'chat.e2eeActivated' => 'Actif',
			'chat.e2eeCreatedAtLabel' => 'Créée le',
			'chat.e2eeGeneratingKey' => 'Génération de la clé, patientez...',
			'chat.e2eeNewKeyGenerated' => 'Nouvelle paire de clés E2EE créée !',
			'chat.webFeatureMultiDevice' => 'Multi-appareils',
			'chat.webFeatureMultiDeviceDesc' => 'Basculez entre mobile et PC, synchronisation en temps réel',
			'chat.webFeatureE2EE' => 'E2EE',
			'chat.webFeatureE2EEDesc' => 'Tous les messages chiffrés de bout en bout pour votre vie privée',
			'chat.webFeatureFileTransfer' => 'Transfert de fichiers',
			'chat.webFeatureFileTransferDesc' => 'Glissez-déposez vos fichiers, tous formats',
			'chat.webQRStatusWaiting' => 'Ouvrir ImBoy > Messages > Scanner en haut à droite',
			'chat.webQRStatusScanned' => 'Sur le mobile, appuyez sur « Connexion »',
			'chat.webQRStatusVerifying' => 'Vérification...',
			'chat.webQRStatusExpired' => 'Actualisez et rescannez',
			'chat.e2eeErrInvalidFormat' => 'Format de message invalide, échec du chiffrement',
			'chat.e2eeRecreatingKey' => 'Recréation de la clé...',
			'chat.e2eeKeyRecreated' => 'Clé recréée',
			'chat.e2eeRecoveryNewDeviceTitle' => 'Nouvel appareil détecté',
			'chat.e2eeRecoveryNewDeviceBody' => 'Pour protéger vos messages, une nouvelle clé de chiffrement de bout en bout a été générée sur cet appareil.\nLes anciens messages ont été chiffrés avec la clé de l\'ancien appareil et ne seront visibles qu\'après restauration de la clé. Vous pouvez la restaurer via « Importer une sauvegarde locale ».',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'Message indéchiffrable',
			'chat.e2eeRecoveryDecryptFailedBody' => 'Ce message est chiffré avec la clé d\'un autre appareil.\n\nSi vous avez changé d\'appareil ou réinstallé l\'app, restaurez la clé pour lire les anciens messages.',
			'chat.e2eeRecoveryLater' => 'Plus tard',
			'chat.e2eeRecoveryGoRecover' => 'Restaurer',
			'chat.e2eeRecoveryBannerText' => 'Anciens messages chiffrés détectés. Restaurez la clé pour les afficher. Touchez pour restaurer.',
			'chat.liveRoomCreateTitle' => 'Créer un live',
			'chat.liveRoomCreating' => 'Création...',
			'chat.liveRoomWatch' => 'Regarder',
			'chat.switchToVoiceInput' => 'Passer à la saisie vocale',
			'chat.switchToKeyboardInput' => 'Passer à la saisie clavier',
			'chat.extraItems' => 'Suppléments',
			'chat.messageInputHint' => 'Écrire un message...',
			'chat.invalidMessageType' => '[Message non pris en charge]',
			'chat.alipayLoginInterrupted' => 'La connexion via Alipay a été interrompue par le système. Veuillez réessayer',
			'chat.burnReadBadge' => 'Éphémère',
			'chat.convertToText' => 'Convertir en texte',
			'chat.releaseConvertToText' => 'Relâchez pour convertir en texte',
			'chat.voiceReleaseCancel' => 'Relâchez pour annuler',
			'chat.voiceReleaseCancelSend' => 'Relâchez pour annuler l\'envoi',
			'chat.voiceSlideHint' => 'Glissez vers le haut : annuler / convertir en texte',
			'chat.encryptedMessagePlaceholder' => '[Message chiffré]',
			'chat.e2eeDecryptStoreUnavailable' => 'Le stockage chiffré est temporairement inaccessible ; ce message n\'a pas pu être déchiffré. Veuillez redémarrer l\'application et réessayer',
			'chat.invalidMessagePlaceholder' => '[Message invalide]',
			'chat.videoCallPlaceholder' => '[Appel vidéo]',
			'chat.voiceCallPlaceholder' => '[Appel audio]',
			'chat.notFriendCannotSend' => 'Pas amis, impossible d\'envoyer',
			'chat.inbox.filterDirect' => 'Privés',
			'chat.inbox.searchHint' => 'Rechercher un nom ou un message récent',
			'chat.inbox.searchHistory' => 'Rechercher dans l’historique',
			'chat.inbox.unreadEmpty' => 'Aucun message non lu ou en attente',
			'chat.inbox.emptyFilter' => 'Aucune conversation dans cette catégorie',
			'chat.inbox.clearFilters' => 'Voir tous les messages',
			'chat.inbox.channelLoadFailed' => 'Impossible de charger les messages des canaux',
			'chat.inbox.notificationSettings' => 'Paramètres de notification',
			'chat.inbox.channelOnly' => 'Afficher uniquement dans Canaux',
			'chat.inbox.channelOnlyDescription' => 'L’abonnement et les notifications sont conservés. Vous pouvez rétablir l’affichage dans Messages depuis Canaux.',
			'chat.inbox.restoreToInbox' => 'Afficher dans Messages',
			'chat.inbox.actionFailed' => 'Échec de l’action. Réessayez.',
			'chat.inbox.undo' => 'Annuler',
			'chat.inbox.openChannels' => 'Ouvrir Canaux',
			'chat.inbox.channelEmptyDescription' => 'Actualisez vos abonnements ou rétablissez les canaux masqués depuis la page Canaux.',
			'chat.multiSelect' => 'Sélectionner',
			'chat.multiSelectCount' => ({required Object count}) => '${count} sélectionnés',
			'chat.multiSelectLimit' => ({required Object count}) => 'Vous pouvez sélectionner jusqu\'à ${count} messages',
			'chat.multiSelectUnavailable' => 'Ce message ne peut pas être sélectionné',
			'chat.multiSelectCancel' => 'Annuler',
			'chat.multiSelectDeselectAll' => 'Tout désélectionner',
			'chat.multiSelectForwardEach' => 'Transférer séparément',
			'chat.multiSelectForwardBundle' => 'Transférer ensemble',
			'chat.multiSelectExport' => 'Exporter',
			'chat.exportE2eeConfirmTitle' => 'Exporter la conversation chiffrée',
			'chat.exportE2eeConfirmBody' => 'Le contenu exporté quittera l\'environnement chiffré. Toute personne obtenant le fichier pourra le lire.',
			'chat.exportConfirmOk' => 'Exporter quand même',
			'chat.exportConfirmCancel' => 'Annuler',
			'chat.exportShared' => 'Partagé',
			'chat.exportFailed' => 'Échec de l\'export',
			'chat.exportNothingToExport' => 'Aucun message à exporter',
			'chat.exportPlaceholderImage' => '[Image]',
			'chat.exportPlaceholderVoice' => '[Message vocal]',
			'chat.exportPlaceholderVideo' => '[Vidéo]',
			'chat.exportPlaceholderFile' => '[Fichier]',
			'chat.exportPlaceholderLocation' => '[Position]',
			'chat.exportPlaceholderExpression' => '[Sticker]',
			'chat.exportPlaceholderMessage' => '[Message]',
			'chat.exportLabelConversation' => 'Conversation',
			'chat.exportLabelExportedAt' => 'Exporté le',
			'chat.exportLabelCount' => 'Nombre',
			'chat.exportHtmlTitle' => 'Historique de chat IMBoy',
			'chat.exportHtmlLang' => 'fr-FR',
			'chat.unknownSender' => 'Expéditeur inconnu',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds} s',
			'chat.bundleInvalidOrEmpty' => 'Historique invalide ou vide',
			'chat.bundleForwardedBy' => ({required Object name}) => 'Transféré par ${name}',
			'chat.retrySubmitted' => 'Nouvel envoi demandé. En attente de confirmation.',
			'chat.retryAwaitingConfirmation' => 'Envoi non confirmé pour le moment. Ne renvoyez pas le message.',
			'chat.chatStatusOutcomeUnknown' => 'Tentative refusée ; résultat de livraison non confirmé',
			'chat.e2eeMsgBeforeDevice' => 'Ce message a été envoyé avant l\'ajout de cet appareil et ne peut pas y être affiché',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'Ce message a été chiffré sans cet appareil (p. ex. historique antérieur au changement d\'appareil) et ne peut pas être déchiffré ici ; les nouveaux messages envoyés et reçus sur cet appareil ne sont pas affectés',
			'common.about' => 'À propos',
			'common.aboutApp' => 'À propos de l\'application',
			'common.accept' => 'Accepter',
			'common.acceptFriendRequest' => 'Accepter la demande d\'ami',
			'common.addFriend' => 'Ajouter un ami',
			'common.dataNotFound' => 'Les données de cette page sont introuvables ou ont expiré',
			'common.smallChange' => 'Monnaie',
			'common.addTag' => 'Ajouter une étiquette',
			'common.addToContacts' => 'Ajouter aux contacts',
			'common.addToDenylist' => 'Ajouter à la liste de blocage',
			'common.added' => 'Ajouté',
			'common.addedToDenylistTips' => 'Ajouté à la liste de blocage. Vous ne recevrez plus de messages de cet utilisateur.',
			'common.all' => 'Tout',
			'common.allTime' => 'Toutes les périodes',
			'common.allTypes' => 'Tous les types',
			'common.allowSearchMe' => 'Autoriser la recherche de mon compte',
			'common.allowedBeSearched' => 'Nouveaux inscrits récents permettant d\'être recherchés',
			'common.appSizeTips' => 'Contient les fichiers nécessaires au fonctionnement de l\'application, y compris les fichiers APK, les sorties du compilateur optimisées et les bibliothèques natives décompressées.',
			'common.applyAddFriend' => 'Demander en ami',
			'common.awaitingVerification' => 'En attente de vérification',
			'common.buttonAccomplish' => 'Terminé',
			'common.buttonAdd' => 'Ajouter',
			'common.buttonBack' => 'Retour',
			'common.bindMobileAndEmailTips' => 'Liez votre numéro de téléphone et votre adresse e-mail pour renforcer la sécurité de votre compte.',
			'common.bindNow' => 'Associer maintenant',
			'common.buttonCancel' => 'Annuler',
			'common.buttonCreate' => 'Créer',
			'common.phoneInputHint' => 'Numéro de téléphone',
			'common.buttonMore' => 'Plus',
			'common.buttonRefresh' => 'Actualiser',
			'common.buttonClose' => 'Fermer',
			'common.buttonConfirm' => 'Confirmer',
			'common.buttonContinue' => 'Continuer',
			'common.buttonGotIt' => 'Compris',
			'common.buttonCopy' => 'Copier',
			'common.buttonDelete' => 'Supprimer',
			'common.buttonLogout' => 'Se déconnecter',
			'common.buttonOk' => 'OK',
			'common.buttonRetry' => 'Réessayer',
			'common.buttonSave' => 'Enregistrer',
			'common.buttonSelectFromAlbum' => 'Sélectionner depuis l\'album',
			'common.buttonSend' => 'Envoyer',
			'common.buttonTakingPictures' => 'Prendre une photo',
			'common.cacheTips' => 'Le cache est constitué de données temporaires générées lors de l\'utilisation de l\'application. Le nettoyage du cache n\'affectera pas votre utilisation normale.',
			'common.callDuration' => 'Durée de l\'appel',
			'common.callEnded' => 'Appel terminé',
			'common.calling' => 'Appel en cours',
			'common.returnToCall' => 'Revenir à l\'appel en cours',
			'common.callInProgressHint' => 'Un appel est déjà en cours',
			'common.networkUnstable' => 'Réseau instable',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => 'Succès',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'Réinitialiser',
			'common.clear' => 'Vider',
			'common.saveTag' => ({required Object count}) => 'Enregistrer l\'étiquette (${count})',
			'common.cancelLogoutBody' => 'Ce compte est en période de rétractation. Si vous vous connectez avec succès, cela sera considéré comme une annulation du processus de suppression. Pour continuer la suppression, ne vous connectez pas à IMBoy dans les 15 jours suivant la soumission de la demande de suppression.',
			'common.cancelLogoutTitle' => 'Voulez-vous mettre fin au processus de suppression ?',
			'common.cancelled' => 'Annulé',
			'common.chatSettingBackground' => 'Arrière-plan de conversation',
			'common.chatSettingPinnedSuccess' => 'Épinglé avec succès',
			'common.chatSettingUnpinnedSuccess' => 'Désépinglé',
			'common.chatSettings' => 'Paramètres de conversation',
			'common.chatStatusFailed' => 'Échec de l\'envoi',
			'common.chatErrorInDenylist' => 'Vous êtes sur leur liste noire',
			'common.checkForUpdates' => 'Vérifier les mises à jour',
			'common.clearAll' => 'Tout effacer',
			'common.clearChatRecord' => 'Effacer l\'historique de conversation',
			'common.complaintSuccess' => 'Signalement envoyé',
			'common.complaintFailed' => 'Échec du signalement. Réessayez plus tard.',
			'common.confirmDeleteChatRecord' => 'Êtes-vous sûr de vouloir supprimer l\'historique de conversation ?',
			'common.confirmRecoverSuccess' => 'Mot de passe modifié avec succès.',
			'common.contactSetting' => 'Paramètres de contact',
			'common.contactTags' => 'Étiquettes de contacts',
			'common.contactInfoNotSynced' => 'Contacts non synchronisés',
			'common.continueDownloading' => 'Continuer le téléchargement',
			'common.copy' => 'Copier',
			'common.createGroupF2fConfirmTips' => 'Ces amis rejoindront également la conversation de groupe.',
			'common.createGroupF2fTips' => 'Entrez les mêmes quatre chiffres que les amis à côté de vous pour rejoindre la même conversation de groupe.',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => 'Après suppression, impossible de récupérer. Êtes-vous sûr de vouloir supprimer cette collection ?',
			'common.deleteContact' => 'Supprimer le contact',
			'common.deleteForEveryone' => 'Supprimer le message pour tout le monde',
			'common.deleteForMe' => 'Supprimer mon message',
			'common.deleteTagTips' => 'Après suppression de l\'étiquette, les contacts de l\'étiquette ne seront pas supprimés.',
			'common.deleteThisDevice' => 'Supprimer cet appareil',
			'common.deleteThisDeviceTips' => 'Après suppression, une vérification de sécurité sera nécessaire lors de la prochaine connexion sur cet appareil.',
			'common.denylistNoteDesc' => 'Les utilisateurs bloqués ne peuvent pas vous envoyer de messages et ne peuvent pas voir votre activité. Cliquez sur l\'utilisateur pour voir les détails.',
			'common.denylistNoteTitle' => 'Description de la liste de blocage',
			'common.details' => 'Détails',
			'common.deviceDetails' => 'Détails de l\'appareil',
			'common.downloaded' => 'Téléchargé',
			'common.edit' => 'Modifier',
			'common.editTag' => 'Modifier l\'étiquette',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} est vide.',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} est invalide.',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => 'La longueur de ${param} doit être comprise entre ${min} et ${max}.',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => 'Mot de passe incorrect.',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} est requis.',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'Commentaires et suggestions',
			'common.feedbackContentRequired' => 'Le contenu du commentaire ne peut pas être vide.',
			'common.feedbackDetails' => 'Détails des commentaires et suggestions',
			'common.feedbackSuccessMsg' => 'Nous avons bien reçu vos commentaires et les traiterons dès que possible !',
			'common.followSystemTips' => 'Une fois activé, le mode sombre sera activé ou désactivé en suivant le système.',
			'common.themeBrowserLocalOnly' => 'Les réglages du thème sont enregistrés uniquement dans ce navigateur et ne sont pas synchronisés avec vos autres appareils.',
			'common.genderUpdateFailed' => 'Échec du paramétrage du genre. Réessayez.',
			'common.groupAnnouncement' => 'Annonce de groupe',
			'common.groupFileUploadSuccess' => 'Fichier envoyé',
			'common.groupFileUploadFailed' => 'Échec de l\'envoi. Réessayez plus tard.',
			'common.groupFileUploadRetry' => ({required Object name}) => 'Réessayer l\'envoi de « ${name} »',
			'common.groupFileDeleteSuccess' => 'Fichier supprimé',
			'common.groupFileDeleteFailed' => 'Échec de la suppression. Réessayez plus tard.',
			'common.groupFileUploadTooltip' => 'Envoyer un fichier',
			'common.groupFileSearch' => 'Rechercher dans les fichiers',
			'common.groupFileReadFailed' => 'Lecture du fichier impossible. Réessayez.',
			'common.groupFileDeleteTitle' => 'Supprimer le fichier',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'Supprimer le fichier « ${name} » ?',
			'common.groupFileImageLoadFailed' => 'Chargement de l\'image impossible',
			'common.groupFileOpenFailed' => 'Impossible d\'ouvrir le lien du fichier',
			'common.groupFileCategoryAll' => 'Tout',
			'common.groupFileSearchEmpty' => 'Aucun fichier correspondant',
			'common.groupFileAudioLoadFailed' => 'Chargement de l\'audio impossible',
			'common.groupFileAudioLoading' => 'Chargement de l\'audio...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'Ce code QR est valide pendant ${days} jours (avant ${date}). Il sera mis à jour lors de la prochaine visite.',
			'common.helpDocument' => 'Document d\'aide',
			'common.incomingCall' => ({required Object param}) => 'Appel entrant de ${param}.',
			'common.installNow' => 'Installer maintenant',
			'common.iosAppIdUnknown' => ({required Object param}) => 'Non disponible sur l\'AppStore ou AppID [${param}] n\'existe pas',
			'common.koKr' => 'Coréen (Corée)',
			'common.languageSetting' => 'Paramètres de langue',
			'common.lastActiveTips' => 'Lorsque l\'appareil est dans un état sécurisé, le temps de connexion sera automatiquement prolongé pour maintenir la réception en temps opportun des messages des amis, et le temps de dernière activité sera mis à jour.',
			'common.lastSeenJustNow' => 'Vient de se connecter',
			'common.lastSeenLongTimeAgo' => 'Connecté il y a longtemps',
			'common.lastSeenMonthsAgo' => ({required Object param}) => 'Connecté il y a ${param} mois.',
			'common.loadError' => 'Échec du chargement. Réessayez.',
			'common.loadMore' => 'Charger plus',
			'common.loading' => 'Chargement',
			'common.locationMessage' => 'Message de localisation',
			'common.loginDeviceManagementTips' => 'Votre compte s\'est connecté sur les appareils suivants. Vous pouvez supprimer des appareils. Après suppression, une vérification de sécurité sera nécessaire lors de la prochaine connexion sur cet appareil.',
			'common.logoutFailed' => 'Échec de la déconnexion',
			'common.messageCall' => 'Envoyer un message',
			'common.messageContent' => 'Contenu du message',
			'common.messageRevoked' => 'Message retiré',
			'common.quoteMessageNotAvailable' => 'Le message cité n\'est pas disponible.',
			'common.quoteMessageUnavailable' => 'Ce message a peut-être expiré ou ne figure pas dans votre historique accessible. Réessayez ou contactez son expéditeur.',
			'common.quoteMessageAuthorizationUnavailable' => 'L’accès à cet ancien message ne peut pas être vérifié actuellement. Réessayez plus tard ou contactez l’administrateur de la conversation.',
			'common.quoteMessageExpired' => 'Le message cité a expiré et ne peut pas être restauré. Demandez à l’expéditeur de confirmer son contenu.',
			'common.quoteMessageForbidden' => 'Vous n’avez pas accès à ce message cité. Contactez l’administrateur de la conversation pour vérifier vos autorisations.',
			'common.quoteMessageLoadFailed' => 'Le message cité n’a pas pu être chargé. Vérifiez votre connexion, puis appuyez à nouveau pour réessayer.',
			'common.quoteMessageUndecryptable' => 'Cet appareil ne peut pas déchiffrer le message cité. Réessayez ou demandez à son expéditeur de le renvoyer.',
			'common.microphone' => 'Micro',
			'common.microphonePermissionNotObtained' => 'Autorisation de microphone non obtenue.',
			'common.moreInfo' => 'Plus d\'informations',
			'common.nearbyPeopleTips' => 'Échangez des coordonnées avec des personnes à proximité et faites de nouveaux amis.',
			'common.needContinueWorkHard' => 'Doit continuer à travailler dur',
			'common.networkErrorWithAction' => ({required Object param}) => '${param} a échoué. Vérifiez votre connexion réseau.',
			'common.networkException' => 'Anomalie de connexion réseau.',
			'common.errorNetwork' => 'Erreur réseau.',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'Anomalie de l\'état du réseau. Nécessite d\'activer le réseau pour afficher les données.',
			'common.newVersionDetected' => 'Nouvelle version détectée',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => 'Nouvelle version détectée ${param}',
			'common.nextStep' => 'Suivant',
			'common.nicknameEmojiOnlyError' => 'Le surnom ne peut pas contenir uniquement des émojis.',
			'common.nicknameEmptyError' => 'Le surnom ne peut pas être vide.',
			'common.nicknameLengthError' => 'La longueur du surnom doit être comprise entre 2 et 24 caractères.',
			'common.nicknameSensitiveWordError' => 'Le surnom contient des mots sensibles. Réessayez.',
			'common.nicknameUpdateFailed' => 'Échec de la modification du surnom. Réessayez.',
			'common.nicknameWhitespaceError' => 'Le surnom ne peut pas contenir uniquement des espaces.',
			'common.noAvatar' => 'Pas d\'avatar',
			'common.noBarcodeFound' => 'Code-barres non trouvé !',
			'common.noContacts' => 'Aucun contact',
			'common.noConversationMessages' => 'Aucun message de conversation.',
			'common.noData' => 'Aucune donnée.',
			'common.noMembersInCurrentTag' => 'Aucun membre dans cette étiquette.',
			'common.noNewFriends' => 'Aucun nouvel ami.',
			'common.noPermission' => 'Aucune autorisation.',
			'common.noReply' => 'Aucune réponse.',
			'common.noUpdateDescription' => 'Aucune description de mise à jour.',
			'common.notAuthorizedLatLong' => 'Vous n\'avez pas autorisé l\'obtention de la longitude et de la latitude.',
			'common.notLoggedIn' => 'Non connecté',
			'common.notBad' => 'Pas mal',
			'common.notBound' => 'Non lié',
			'common.notFilled' => 'Non rempli',
			'common.notInstallAnyMapApp' => 'Vous n\'avez installé aucune application de carte.',
			'common.notReceiveCoeQ' => 'Vous n\'avez pas reçu le code de vérification ?',
			'common.notSet' => 'Non défini',
			'common.notTurnedLocationService' => 'Vous n\'avez pas activé le service de localisation.',
			'common.nowNewVersion' => 'Aucune nouvelle version détectée.',
			'common.offlineNotification' => 'Notification hors ligne',
			'common.operationFailedAgainLater' => 'Opération échouée. Réessayez plus tard.',
			'common.pauseDownloading' => 'Pause du téléchargement',
			'common.peerNoResponse' => 'Pas de réponse de votre interlocuteur...',
			'common.permissionAcquisitionFailed' => 'Échec de l\'obtention de l\'autorisation.',
			'common.personalCard' => 'Carte personnelle',
			'common.personalInformation' => 'Informations personnelles',
			'common.pinCodeFillTips' => 'Remplissez toutes les cases.',
			'common.profileSettings' => 'Paramètres du profil',
			'common.reEdit' => 'Modifier à nouveau',
			'common.regionSearchHint' => 'Rechercher par nom de région.',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => 'Sélection : ${region} (niveau ${level}). Vous pouvez terminer maintenant ou affiner davantage.',
			'common.releaseFingerCancelSending' => 'Relâchez le doigt pour annuler l\'envoi.',
			'common.removeContactFromTag' => 'Supprimer le contact de l\'étiquette.',
			'common.removeMember' => 'Supprimer le membre.',
			'common.atMentionYouTag' => '[@vous] ',
			'common.atMentionLeftMember' => '@membre parti',
			'common.muteNotifications' => 'Notifications en sourdine',
			'common.muteNotificationsHint' => 'Aucune notification, mais les messages non lus restent visibles dans la liste',
			'common.revokeExpired' => 'Plus de 2 minutes, rappel impossible',
			'common.quickReplyAddTitle' => 'Ajouter une réponse rapide',
			'common.quickReplyEditTitle' => 'Modifier la réponse rapide',
			'common.removeAdmin' => 'Retirer le rôle d\'admin',
			'common.setAdminConfirm' => 'Définir ce membre comme administrateur ?',
			'common.removeAdminConfirm' => 'Retirer le rôle d\'administrateur à ce membre ?',
			'common.unmuteMemberConfirm' => 'Retirer la mise en sourdine de ce membre ?',
			'common.kickMemberConfirm' => 'Supprimer ce membre du groupe ?',
			'common.setAdminSuccess' => 'Administrateur défini',
			'common.setAdminFailed' => 'Impossible de définir l\'administrateur',
			'common.removeAdminSuccess' => 'Administrateur retiré',
			'common.removeAdminFailed' => 'Impossible de retirer l\'administrateur',
			'common.muteMemberSuccess' => 'Membre mis en sourdine',
			'common.muteMemberFailed' => 'Échec de la mise en sourdine',
			'common.unmuteMemberSuccess' => 'Mise en sourdine retirée',
			'common.unmuteMemberFailed' => 'Impossible de retirer la mise en sourdine',
			'common.kickMemberSuccess' => 'Membre supprimé',
			'common.kickMemberFailed' => 'Impossible de supprimer le membre',
			'common.notMuted' => 'Non mis en sourdine',
			'common.muteDuration' => 'Durée de la mise en sourdine',
			'common.muteDuration1hour' => '1 heure',
			'common.muteDuration1day' => '1 jour',
			'common.muteDuration7days' => '7 jours',
			'common.muteDuration5min' => '5 min',
			'common.muteDuration10min' => '10 min',
			'common.muteDuration30min' => '30 min',
			'common.muteDuration30days' => '30 j',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} s',
			'common.throttleWarning' => 'Trop d\'actions. Réessayez plus tard.',
			'common.throttleRetryAfter' => ({required Object seconds}) => 'Trop d\'actions. Réessayez dans ${seconds} s.',
			'common.mutedCannotSend' => 'Envoi impossible pendant la sourdine',
			'common.resetFilters' => 'Réinitialiser les filtres',
			'common.saveQrCode' => 'Enregistrer le code QR',
			'common.saveSuccess' => 'Enregistré avec succès.',
			'common.scanQrcodeAddFriend' => 'Scannez le code QR ci-dessus pour m\'ajouter comme ami.',
			'common.search' => 'Rechercher',
			'common.searchScope' => 'Portée de la recherche',
			'common.searchAll' => 'Tous les messages',
			'common.searchChatContent' => 'Rechercher le contenu de la conversation',
			'common.searchChatRecord' => 'Rechercher l\'historique de conversation',
			'common.searchError' => 'Erreur de recherche.',
			'common.searchHint' => 'Entrez des mots-clés pour rechercher des messages.',
			'common.searchHistory' => 'Historique de recherche',
			'common.searchLocation' => 'Rechercher un lieu',
			'common.searchMessagesHint' => 'Rechercher dans la conversation',
			'common.searchNoFound' => 'Aucun résultat de recherche :(',
			'common.searchNoResults' => 'Aucun résultat de recherche.',
			'common.noSearchHistory' => 'Aucun historique de recherche.',
			'common.searchResults' => 'Résultats de recherche',
			'common.selectAll' => 'Tout sélectionner',
			'common.selectContacts' => 'Sélectionner des contacts.',
			'common.selectedRegion' => 'Région sélectionnée.',
			'common.sendMsgNotFriendTips' => 'Votre interlocuteur a activé la vérification des amis. Vous n\'êtes pas encore ami avec lui/elle. Veuillez d\'abord envoyer une demande de vérification d\'ami. Une fois la vérification réussie, vous pourrez chatter.',
			'common.share' => 'Partager',
			'common.slideUpCancelSending' => 'Faites glisser vers le haut pour annuler l\'envoi.',
			'common.storagePermissionNotObtained' => 'Autorisation de stockage non obtenue.',
			'common.submittedAt' => 'Soumis à',
			'common.sureDeleteData' => 'Confirmer la suppression ? Cette action est irréversible.',
			'common.sureDeleteGroupChatRecord' => 'Confirmer la suppression de l\'historique de conversation du groupe ?',
			'common.switchEnvironment' => 'Changer d\'environnement',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Il y a ${n} jour', other: 'Il y a ${n} jours', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Il y a ${n} heure', other: 'Il y a ${n} heures', ), 
			'common.timeJustNow' => 'À l\'instant',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(n, one: 'Il y a ${n} minute', other: 'Il y a ${n} minutes', ), 
			'common.tipConnectDesc' => 'Pas de réseau',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => 'Supprimer le contact "${param}" et supprimer simultanément l\'historique de conversation avec ce contact.',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'Occupe ${param1}% de l\'espace de stockage de l\'appareil (${param2}).',
			'common.tipDraft' => 'Brouillon',
			'common.tipFailed' => 'Opération échouée !',
			'common.tipSuccess' => 'Opération réussie !',
			'common.tipTips' => 'Conseils',
			'common.titleContact' => 'Contacts',
			'common.today' => 'Aujourd\'hui',
			'common.unknown' => 'Inconnu',
			'common.unknownMessage' => 'Message inconnu.',
			'common.updateLog' => 'Journal des mises à jour',
			'common.updateNow' => 'Mettre à jour maintenant',
			'common.uploading' => 'Téléversement en cours',
			'common.uploadSuccess' => 'Téléversé',
			'common.uploadFailed' => 'Échec du téléversement',
			'common.userDataTips' => 'Contient les fichiers nécessaires au fonctionnement de l\'application, ainsi que tous les enregistrements de données tels que les messages de conversation et les relations d\'amis.',
			'common.userDisabledOrDeleted' => 'Utilisateur désactivé ou supprimé.',
			'common.userNotExist' => 'L\'utilisateur n\'existe pas.',
			'common.version' => 'Version',
			'common.videoCall' => 'Appel vidéo',
			'common.viewAllGroupMember' => 'Voir tous les membres du groupe.',
			'common.voiceCall' => 'Appel vocal',
			'common.groupCall' => 'Appel de groupe',
			'common.callDisconnected' => 'Appel déconnecté',
			'common.connecting' => 'Connexion…',
			'common.voiceInputNotImplemented' => 'Fonction de saisie vocale non implémentée.',
			'common.waitingDownload' => 'En attente de téléchargement',
			'common.waitingPeerAccept' => 'En attente de l\'acceptation de votre interlocuteur...',
			'common.warning' => 'Attention :',
			'common.webpageLoading' => 'Chargement de la page web...',
			'common.yesterday' => 'Hier',
			'common.confirmRemoveFromDenylist' => 'Confirmer la suppression de cet utilisateur de la liste de blocage ?',
			'common.buttonRemove' => 'Retirer',
			'common.removedFromDenylist' => 'Retiré de la liste de blocage.',
			'common.newEmailAddress' => 'Nouvelle adresse e-mail',
			'common.emailAddress' => 'Adresse e-mail',
			'common.enterEmailAddress' => 'Entrez l’adresse e-mail',
			'common.getVerificationCode' => 'Obtenir le code de vérification',
			'common.confirmChange' => 'Confirmer le changement',
			'common.verificationCodeSentToEmail' => 'Le code de vérification sera envoyé à cet e-mail. Veuillez terminer la vérification dans le délai valide.',
			'common.verificationCodeSentToMobile' => 'Le code de vérification sera envoyé à ce téléphone. Veuillez terminer la vérification dans le délai valide.',
			'common.sendFailed' => 'Échec de l\'envoi.',
			'common.forceOffline' => 'Déconnecter',
			'common.forceDeviceOffline' => 'Forcer cet appareil à se déconnecter',
			'common.forceDeviceOfflineConfirm' => 'Une commande de déconnexion sera envoyée à cet appareil. Confirmer pour continuer ?',
			'common.confirmForceOffline' => 'Confirmer la déconnexion',
			'common.forceOfflineCommandSent' => 'Commande de déconnexion envoyée.',
			'common.feedbackSlogan' => 'Vos suggestions sont notre motivation pour nous améliorer.',
			'common.newFeedback' => 'Nouveau commentaire',
			'common.feedbackHistory' => 'Historique des commentaires',
			'common.confirmDelete' => 'Confirmer la suppression',
			'common.verificationCode' => 'Code de vérification',
			'common.feedbackContent' => 'Contenu du commentaire',
			'common.officialReply' => 'Réponse officielle',
			'common.setPasswordSecurityTips' => 'Pour améliorer la sécurité du compte et empêcher l\'impossibilité de se connecter en cas d\'impossibilité d\'obtenir le code de vérification, veuillez définir un mot de passe de connexion.',
			'common.locationHidden' => 'Votre emplacement a été masqué.',
			'common.locationVisible' => 'Votre emplacement a été affiché.',
			'common.noNearbyPeople' => 'Aucune personne à proximité pour le moment.',
			'common.clickSearchButtonToFind' => 'Cliquez sur le bouton de recherche ci-dessus pour trouver des personnes à proximité.',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => 'Fonctionnalité en développement...',
			'common.addedToDenylist' => 'Ajouté à la liste de blocage.',
			'common.groupAnnouncementPublish' => 'Publier une annonce',
			'common.pleaseEnterAnnouncementContent' => 'Entrez le contenu de l\'annonce.',
			'common.selectExpirationDateOptional' => 'Sélectionner la date d\'expiration (facultatif)',
			'common.groupAnnouncementDeleteConfirm' => 'Confirmer la suppression de cette annonce ?',
			'common.groupAnnouncementDelete' => 'Supprimer',
			'common.groupAnnouncementLoadFailed' => 'Chargement de l\'annonce impossible. Réessayez plus tard.',
			'common.groupAnnouncementPublishFailed' => 'Publication de l\'annonce impossible',
			'common.groupAnnouncementPublishSuccess' => 'Annonce publiée',
			'common.groupAnnouncementDeleteFailed' => 'Suppression de l\'annonce impossible',
			'common.groupAnnouncementDeleteSuccess' => 'Annonce supprimée',
			'common.privacyClearChatHistory' => 'Effacer l\'historique de conversation',
			'common.privacyClearChatHistoryConfirm' => 'Confirmer l\'effacement de tout l\'historique de conversation ? Cette action est irréversible.',
			'common.privacyLogoutAccountConfirm' => 'Confirmer la suppression du compte ? Cette action supprimera définitivement votre compte et toutes vos données, et ne peut pas être annulée.',
			'common.privacySettings' => 'Paramètres de confidentialité',
			'common.searchSettings' => 'Paramètres de recherche',
			'common.allowSearchByAccount' => 'Autoriser la recherche par compte',
			'common.allowSearchByAccountDesc' => 'D\'autres utilisateurs peuvent vous trouver via votre compte.',
			'common.allowAddByPhone' => 'Autoriser l\'ajout par téléphone',
			'common.allowAddByPhoneDesc' => 'D\'autres utilisateurs peuvent vous ajouter comme ami via votre numéro de téléphone.',
			'common.allowAddByQR' => 'Autoriser l\'ajout par code QR',
			'common.allowAddByQRDesc' => 'D\'autres utilisateurs peuvent vous ajouter comme ami en scannant votre code QR.',
			'common.statusSettings' => 'Paramètres de statut',
			'common.showOnlineStatus' => 'Afficher le statut en ligne',
			'common.showOnlineStatusDesc' => 'Lorsqu\'il est désactivé, vos amis ne peuvent pas voir votre statut en ligne ni l\'heure de votre dernière connexion ; la distribution des messages n\'est pas affectée',
			'common.allowNearbyVisible' => 'Visible pour les personnes à proximité',
			'common.dataSettings' => 'Paramètres des données',
			'common.clearChatRecords' => 'Effacer les enregistrements de conversation',
			'common.clearChatRecordsDesc' => 'Effacer tous les enregistrements de conversation. Cette action est irréversible.',
			'common.deleteAccountAction' => 'Supprimer le compte',
			'common.deleteAccountActionDesc' => 'Supprimer définitivement le compte et toutes les données. Cette action est irréversible.',
			'common.chatHistoryCleared' => 'Historique de conversation effacé.',
			'common.chatDeleteMessage' => 'Supprimer le message',
			'common.chatCopy' => 'Copier',
			'common.chatSaveImage' => 'Enregistrer l\'image',
			'common.chatDeleteLocalOnly' => 'Supprimer uniquement localement',
			'common.chatDeleteFailed' => 'Échec de la suppression.',
			'common.chatNetworkErrorDeleteLocal' => 'Échec de la connexion réseau. Supprimer uniquement le message local ?',
			'common.chatDeleteConfirm' => 'Confirmer la suppression de ce message ? Cette action ne peut pas être annulée.',
			'common.chatDeleteOnlyLocal' => 'Supprimer uniquement pour vous. Toujours visible pour les autres.',
			'common.chatDeleteAll' => 'Supprimer pour tout le monde. Impossible à annuler.',
			'common.chatInitFailed' => 'Échec de l\'initialisation de la conversation.',
			'common.cameraShootFailed' => 'Échec de la prise de photo.',
			'common.cameraCapture' => 'Appareil photo',
			'common.cameraModePhoto' => 'Photo',
			'common.cameraModeVideo' => 'Vidéo',
			'common.cameraRetake' => 'Reprendre',
			'common.cameraUse' => 'Utiliser',
			'common.cameraNoDevice' => 'Aucun appareil disponible',
			'common.avatarEditAvatar' => 'Modifier l\'avatar',
			'common.backgroundUseCustomColor' => 'Utiliser une couleur personnalisée',
			'common.backgroundOnlySolidColor' => 'S\'applique uniquement aux arrière-plans de couleur unie.',
			'common.backgroundSelectColor' => 'Sélectionner la couleur.',
			'common.profileShareProfile' => 'Partager le profil',
			'common.tagClearAllConfirm' => 'Confirmer l\'effacement de toutes les étiquettes ?',
			'common.tagClearAll' => 'Confirmer l\'effacement',
			'common.audioPlayFailed' => 'Échec de la lecture.',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'Vous avez été déconnecté de force par l\'appareil [${device}].',
			'common.loadingTagDataFailed' => 'Échec du chargement des données des étiquettes.',
			'common.pleaseEnterContent' => 'Entrez le contenu.',
			'common.comingSoon' => 'Bientôt disponible.',
			'common.backgroundTransparency' => 'Transparence de l\'arrière-plan',
			'common.defaultBackground' => 'Arrière-plan par défaut',
			'common.solidColorBackground' => 'Arrière-plan de couleur unie',
			'common.selectImageFailed' => 'Échec de la sélection de l\'image.',
			'common.locationSelectNotImplemented' => 'Fonction de sélection d\'emplacement non implémentée.',
			'common.selectLocationFailed' => 'Échec de la sélection de l\'emplacement.',
			'common.sendCardNotImplemented' => 'Fonction d\'envoi de carte non implémentée.',
			'common.voiceSendFailed' => 'Échec de l\'envoi du message vocal.',
			'common.featureNotImplemented' => 'Fonctionnalité non implémentée.',
			'common.sendCollectionNotImplemented' => 'Fonction d\'envoi de collection non implémentée.',
			'common.fileOpenNotImplemented' => 'Fonction d\'ouverture de fichier non implémentée.',
			'common.fileShareNotImplemented' => 'Fonction de partage de fichier non implémentée.',
			'common.retrySuccess' => 'Nouvelle tentative réussie.',
			'common.deleteSuccess' => 'Suppression réussie.',
			'common.localDeleteSuccess' => 'Suppression locale réussie.',
			'common.localDeleteFailed' => 'Échec de la suppression locale.',
			'common.revokeSuccess' => 'Révocation réussie.',
			'common.editContentCannotBeEmpty' => 'Le contenu de l\'édition ne peut pas être vide.',
			'common.editSuccess' => 'Édition réussie.',
			'common.enabled' => 'Activé',
			'common.disabled' => 'Désactivé',
			'common.fontSizeSettingUpdated' => 'Paramètre de taille de police mis à jour.',
			'common.fontSizeSetting' => 'Paramètre de taille de police',
			'common.fontTooSmallMayAffect' => 'La police est trop petite et peut affecter la lecture.',
			'common.dragSliderAdjustFontSize' => 'Faire glisser le curseur pour ajuster la taille de la police.',
			'common.personalInfo' => 'Informations personnelles',
			'common.nicknameNotSet' => 'Surnom non défini',
			'common.basicInfo' => 'Informations de base',
			'common.contactInfo' => 'Coordonnées',
			'common.editTags' => 'Modifier les étiquettes',
			'common.quickActions' => 'Actions rapides',
			'common.noNewFriendRequests' => 'Aucune nouvelle demande d\'ami pour le moment.',
			'common.pleaseEnterVerificationMessage' => 'Entrez le message de vérification.',
			'common.unknownRegion' => 'Région inconnue.',
			'common.noCommonGroups' => 'Aucun groupe en commun.',
			'common.noMoreInfo' => 'Aucune autre information.',
			'common.verificationMessage' => 'Message de vérification',
			'common.burnEnabledMessage' => ({required Object duration}) => 'Après activation : Les messages seront automatiquement détruits ${duration} après avoir été lus',
			'common.burnDisabledMessage' => 'Après désactivation : Les messages ne seront pas automatiquement détruits',
			'common.noGroupAnnouncement' => 'Aucune annonce de groupe.',
			'common.featureComingSoon' => 'Fonctionnalité bientôt disponible.',
			'common.understood' => 'Compris',
			'common.noProblem' => 'Aucun problème',
			'common.onMyWay' => 'J\'arrive',
			'common.operationOptions' => 'Options',
			'common.copyTextContent' => 'Copier le contenu du texte',
			'common.shareWithOtherFriends' => 'Partager avec d\'autres amis',
			'common.addTagsToFavorites' => 'Ajouter des étiquettes aux favoris',
			'common.addRemarkToFavorites' => 'Ajouter une remarque aux favoris',
			'common.deleteThisCollection' => 'Supprimer cette collection',
			'common.changeSuccess' => 'Modifié avec succès.',
			'common.lengthOk' => 'Longueur correcte',
			'common.confirmNewPassword' => 'Confirmer le nouveau mot de passe',
			'common.validationPassed' => 'Validation réussie.',
			'common.momentsContentHint' => 'Écrire quelque chose...',
			'common.momentsAddMedia' => 'Ajouter un média',
			'common.momentsAllowUidsLabel' => 'UIDs autorisés (séparés par virgule)',
			'common.momentsNoData' => 'Aucun moment',
			'common.momentsDeleteConfirm' => 'Supprimer ce moment ?',
			'common.momentsDeleteCommentConfirm' => 'Supprimer ce commentaire ?',
			'common.momentsNotFound' => 'Moment introuvable ou accès refusé',
			'common.momentsContentOrMediaRequired' => 'Renseignez du contenu ou un média',
			'common.momentsPublishFailed' => 'Échec de la publication',
			'common.momentsAllowComment' => 'Autoriser les commentaires',
			'common.momentsNoComments' => 'Aucun commentaire',
			'common.momentsCommentFailed' => 'Échec du commentaire. Réessayez plus tard.',
			'common.momentsDeleteFailed' => 'Échec de la suppression. Réessayez plus tard.',
			'common.momentsReportSubmitted' => 'Signalement envoyé',
			'common.momentsReportFailed' => 'Échec du signalement. Réessayez plus tard.',
			'common.momentReportReasonSpam' => 'Spam ou publicité',
			'common.momentReportReasonHarassment' => 'Harcèlement',
			'common.momentReportReasonPorn' => 'Contenu pornographique',
			'common.momentReportReasonFraud' => 'Fraude ou arnaque',
			'common.momentReportReasonInfringement' => 'Violation de droits',
			'common.momentReportReasonOther' => 'Autre',
			'common.momentReportReasonPrompt' => 'Sélectionner un motif',
			'common.momentsLoadMoreComments' => 'Charger plus de commentaires',
			'common.momentsUploadFailed' => 'Échec de l\'envoi du média. Réessayez plus tard.',
			'common.saveFailed' => 'Échec de l\'enregistrement.',
			'common.confirm' => 'Confirmer',
			'common.success' => 'Succès',
			'common.personalDisplay' => 'Affichage personnel',
			'common.personalSignature' => 'Signature personnelle',
			'common.personalBackground' => 'Arrière-plan personnel',
			'common.expression' => 'Emoji',
			'common.extendedInfo' => 'Informations étendues',
			'common.profession' => 'Profession',
			'common.shareFailed' => 'Échec du partage',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => 'Profil exporté au format ${param} et copié dans le presse-papiers',
			'common.setRegion' => 'Définir la région',
			'common.deleteOperationAbnormal' => 'Opération de suppression échouée. Veuillez réessayer.',
			'common.revoking' => 'Révocation en cours...',
			'common.editing' => 'Modification en cours...',
			'common.messageIdCannotBeEmpty' => 'L\'ID du message est vide. Impossible d\'effectuer l\'opération.',
			'common.startRevokeMessageFlow' => 'Démarrage du flux de révocation de message.',
			'common.revokeMessageTracking' => 'Suivi de la révocation de message.',
			'common.useNewActionMechanism' => 'Utilisation du nouveau mécanisme d\'action.',
			'common.revokeMessageSendResult' => 'Résultat de l\'envoi du message de révocation.',
			'common.revokeRequestSendComplete' => 'Demande de révocation envoyée.',
			'common.revokeFailed' => 'Échec de la révocation.',
			'common.revokeMessageException' => 'Exception lors de la révocation du message.',
			'common.revokeOperationAbnormal' => 'Opération de révocation anormale.',
			'common.startEditMessageFlow' => 'Démarrage du flux d\'édition de message.',
			'common.editMessageTracking' => 'Suivi de l\'édition de message.',
			'common.newContent' => 'Nouveau contenu',
			'common.editMessageSendResult' => 'Résultat de l\'envoi du message modifié.',
			'common.editRequestSendComplete' => 'Demande d\'édition envoyée.',
			'common.editFailed' => 'Échec de l\'édition.',
			'common.editMessageException' => 'Exception lors de l\'édition du message.',
			'common.editOperationAbnormal' => 'Opération d\'édition anormale.',
			'common.error' => 'Erreur',
			'common.cannotOpenWebpage' => 'Impossible d\'ouvrir la page web.',
			'common.selectImageFailedWithError' => 'Échec de la sélection de l\'image.',
			'common.reactionAdded' => 'Réaction ajoutée.',
			'common.reactionCancelled' => 'Réaction annulée.',
			'common.retryFailedPleaseCheckNetwork' => 'La tentative a échoué. Vérifiez votre connexion réseau.',
			'common.retryAbnormal' => 'Nouvelle tentative anormale.',
			'common.deleteFailedPleaseTryAgain' => 'Échec de la suppression. Réessayez.',
			'common.deleteFailedPleaseCheckNetwork' => 'La suppression a échoué. Vérifiez votre connexion réseau.',
			'common.seconds' => 'secondes',
			'common.settingFailedPleaseTryAgain' => 'Échec du paramétrage. Réessayez.',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => 'Suppression partielle réussie : ${success} réussi, ${fail} échoué.',
			'common.recordingCancelled' => 'Enregistrement annulé.',
			'common.pullOfflineMessagesFailed' => 'Échec de la récupération des messages hors ligne.',
			'common.pullOfflineMessagesAbnormal' => 'Récupération des messages hors ligne anormale.',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'La demande de déconnexion a échoué. Vérifiez votre connexion réseau.',
			'common.permissionOnlySupportAndroidAndIos' => 'Permission uniquement prise en charge sur Android et iOS.',
			'common.retryingSend' => 'Nouvelle tentative d\'envoi en cours...',
			'common.quickReplyOk' => 'D\'accord',
			'common.quickReplyOkThanks' => 'D\'accord, merci',
			'common.noDetailedInfo' => 'Cet utilisateur n\'a pas défini de signature personnelle et d\'autres informations détaillées.',
			'common.noNewRegisteredUsers' => 'Aucun nouvel utilisateur inscrit pour le moment. Veuillez revenir plus tard.',
			'common.newRegisteredUsersTip' => 'Les utilisateurs récemment inscrits sont affichés ici. Vous pouvez les ajouter comme amis.',
			'common.notificationFriendRequest' => 'Demande d\'ami',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} veut vous ajouter en ami',
			'common.notificationGroupInvite' => 'Invitation de groupe',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} vous invite à rejoindre le groupe ${groupName}',
			'common.youRevokedMessage' => 'Vous avez révoqué un message.',
			'common.otherRevokedMessage' => 'Votre interlocuteur a révoqué un message.',
			'common.networkFailureTryAgain' => 'Erreur réseau. Veuillez réessayer !',
			'common.networkNotAvailable' => 'Le réseau n\'est pas disponible pour le moment.',
			'common.pleaseCheckNetworkConnection' => 'Vérifiez votre connexion réseau.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => 'Aucun favori pour le moment. Allez ajouter des messages intéressants !',
			'common.fontPreviewText' => 'Ceci est le texte du corps. Vous pouvez voir comment différentes tailles de police apparaissent ici.',
			'common.smaller' => 'Plus petit',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => 'Actuel : ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => 'Valable jusqu\'au : ${time}',
			'common.groupAlbumCreateFailed' => 'Échec de la création. Réessayez plus tard.',
			'common.groupAlbumDeleteTitle' => 'Supprimer l\'album',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'Supprimer l\'album « ${name} » ?',
			'common.groupAlbumDeleted' => 'Album supprimé',
			'common.groupAlbumDeleteFailed' => 'Échec de la suppression. Réessayez plus tard.',
			'common.groupAlbumRenameFailed' => 'Échec de la modification. Réessayez plus tard.',
			'common.groupAlbumUploadTooltip' => 'Envoyer une image',
			'common.groupAlbumDeleteTooltip' => 'Supprimer l\'album',
			'common.groupAlbumNoAlbum' => 'Aucun album de groupe',
			'common.groupAlbumPhotoReadFailed' => 'Lecture de l\'image impossible. Réessayez.',
			'common.groupAlbumPhotoUploaded' => 'Image envoyée',
			'common.groupAlbumPhotoUploadFailed' => 'Échec de l\'envoi. Réessayez plus tard.',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => 'Réessayer ${count} photos échouées',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '${success} envoyées, ${fail} échecs',
			'common.groupAlbumCreateTooltip' => 'Créer un album',
			'common.groupAlbumPhotoBatchDeleteTitle' => 'Supprimer les images',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => 'Supprimer les ${count} images sélectionnées ?',
			'common.groupAlbumPhotoDeleteFailed' => 'Échec de la suppression. Réessayez plus tard.',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => '${count} images supprimées',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => '${success} supprimées, ${fail} échecs',
			'common.groupAlbumPhotoDeleteTitle' => 'Supprimer l\'image',
			'common.groupAlbumPhotoDeleteConfirm' => 'Supprimer cette image ?',
			'common.groupAlbumPhotoDeleted' => 'Image supprimée',
			'common.groupAlbumPhotoBatchDeleteTooltip' => 'Supprimer',
			'common.groupAlbumPhotoExitSelection' => 'Quitter la sélection',
			'common.groupAlbumPhotoOpenFailed' => 'Impossible d\'ouvrir le lien de l\'image',
			'common.groupAlbumPhotoNotFound' => 'Image introuvable ou supprimée',
			'common.groupAlbumPhotoOpenExternal' => 'Ouvrir dans l’application',
			'common.groupAlbumPhotoCoverUpdated' => 'Couverture de l\'album définie',
			'common.groupAlbumPhotoCoverFailed' => 'Échec de la couverture. Réessayez plus tard.',
			'common.groupAlbumPhotoNext' => 'Suivant',
			'common.groupAlbumPhotoResolution' => 'Résolution',
			'common.groupAlbumPhotoUploader' => 'Par',
			'common.sectionDisplay' => 'Affichage',
			'common.sectionTheme' => 'Thème',
			'common.selectLanguage' => 'Langue',
			'common.completionSuggestions' => 'Conseils :',
			'common.sectionGeneral' => 'Général',
			'common.sectionPrivacySecurity' => 'Confidentialité et sécurité',
			'common.sectionHelpAbout' => 'Aide et à propos',
			'common.msgOnlyVisibleToParties' => 'Message lisible uniquement par expéditeur et destinataire',
			'common.msgNotEncrypted' => 'Message non chiffré',
			'common.unreadCount' => ({required Object count}) => '${count} non lus',
			'common.durationMinutes' => ({required Object count}) => '${count} min',
			'common.durationSeconds' => ({required Object count}) => '${count} s',
			'common.rechargeAmountError' => 'Montant entre 0.01 et 10000 yuan',
			'common.rechargeSuccess' => 'Rechargé',
			'common.rechargeConfirm' => 'Confirmer la recharge',
			'common.transactionHistory2' => 'Transactions',
			'common.noTransactionHistory' => 'Aucune transaction',
			'common.transactionTypeIncome' => 'Recharge',
			'common.transactionTypeExpense' => 'Dépense',
			'common.sectionLoginCredentials' => 'Identifiants',
			'common.channelInvitations' => 'Invitations de canal',
			'common.acceptInvitationFailed' => 'Échec de l\'acceptation',
			'common.rejectInvitationFailed' => 'Échec du refus',
			'common.invitationAccepted' => 'Invitation acceptée',
			'common.invitationRejected' => 'Invitation refusée',
			'common.invitationStatusPending' => 'En attente',
			'common.invitationStatusAccepted' => 'Acceptée',
			'common.invitationStatusRejected' => 'Refusée',
			'common.invitationStatusExpired' => 'Expirée',
			'common.invitationStatusCancelled' => 'Annulée',
			'common.invitationStatusUnknown' => 'Inconnu',
			'common.noReceivedInvitations' => 'Aucune invitation reçue',
			'common.noSentInvitations' => 'Aucune invitation envoyée',
			'common.processingDots' => 'Traitement...',
			'common.purchaseFailed' => 'Échec de l\'achat. Réessayez plus tard.',
			'common.purchaseSuccess' => 'Acheté',
			'common.insufficientBalanceTitle' => 'Solde insuffisant',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => 'Solde : ${currency} ${balance}, requis : ${currency} ${price}. Rechargez d\'abord.',
			'common.goRecharge' => 'Recharger',
			'common.noOrders' => 'Aucune commande',
			'common.orderDetailLoadFailed' => 'Détails de la commande indisponibles',
			'common.orderNoLabel' => ({required Object no}) => 'Commande n° : ${no}',
			'common.orderStatusCancelled' => 'Annulée',
			'common.orderStatusUnknown' => 'Inconnu',
			'common.fileOpenFailed' => 'Impossible d\'ouvrir ce fichier',
			'common.e2eeLocalBackup' => 'Sauvegarde locale',
			'common.e2eeLocalBackupDesc' => 'Exporter une sauvegarde chiffrée localement ou dans le cloud',
			'common.e2eeDeleteKey' => 'Supprimer la clé',
			'common.e2eeDeleteKeyDesc' => 'Supprimer la clé locale (irréversible)',
			'common.e2eeCurrentKeyInfo' => 'Clé actuelle',
			'common.e2eeE2EEEnabled' => 'E2EE activé',
			'common.e2eeNoKeyDetected' => 'Aucune clé E2EE détectée',
			'common.e2eeNoKeyDesc' => 'Générez d\'abord une paire de clés ou restaurez depuis une sauvegarde',
			'common.e2eeAboutTitle' => 'À propos de l\'E2EE',
			'common.e2eeInfoPoint1' => '• Messages chiffrés avant l\'envoi, le serveur n\'en voit pas le contenu',
			'common.e2eeInfoPoint2' => '• Après changement d\'appareil ou suppression de clé, les anciens messages peuvent être indéchiffrables',
			'common.e2eeInfoPoint3' => '• Sauvegardez régulièrement vos clés pour éviter toute perte',
			'common.e2eeExportBackup' => 'Exporter la sauvegarde',
			'common.e2eeExportBackupDesc' => 'Créer une sauvegarde chiffrée',
			'common.e2eeImportBackup' => 'Importer la sauvegarde',
			'common.e2eeImportBackupDesc' => 'Restaurer la clé depuis une sauvegarde',
			'common.e2eeGenerateKeyConfirm' => 'Créer une nouvelle paire de clés E2EE ?',
			'common.e2eeWarnOldMessagesLost' => '• Anciens messages indéchiffrables',
			'common.e2eeWarnNeedNewBackup' => '• Nouvelle sauvegarde requise',
			'common.e2eeConfirmGenerate' => 'Générer',
			'common.aiPlaintextConfirmTitle' => 'Discussion en clair avec l\'assistant IA',
			'common.aiPlaintextConfirmBody' => 'Les messages et pièces jointes de cette discussion ne sont PAS chiffrés de bout en bout ; le serveur peut les lire.',
			'common.aiPlaintextConfirmNote' => 'Cet appareil mémorisera votre confirmation et redemandera si l\'identité ou la clé du correspondant change.',
			'common.aiPlaintextConfirmOk' => 'Compris, envoyer',
			'common.aiPlaintextConfirmCancel' => 'Annuler',
			'common.e2eeDeleteKeyConfirm' => 'Supprimer la clé actuelle ?',
			'common.e2eeWarnCannotRestore' => '• Suppression irréversible',
			'common.e2eeWarnAllMsgsLost' => '• Tous les messages E2EE indéchiffrables',
			'common.e2eeConfirmDelete' => 'Supprimer',
			'common.e2eeKeyGeneratedSuccess' => 'Clé générée',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'ID d\'appareil : ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'ID de clé : ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => 'Créée le : ${time}',
			'common.e2eeImportantNote' => 'Important',
			'common.e2eeWarnOldMayNotDecrypt' => '• Anciens messages potentiellement indéchiffrables',
			'common.e2eeSuggestBackupNow' => '• Exportez la sauvegarde maintenant',
			'common.e2eeGoBackup' => 'Sauvegarde',
			'common.e2eeKeyGenerateFailed' => 'Échec de la génération. Réessayez.',
			'common.e2eeKeyDeleted' => 'Clé supprimée',
			'common.e2eeDeleteFailed' => 'Échec de la suppression. Réessayez.',
			'common.webFeatureNotification' => 'Notifications bureau',
			'common.webFeatureNotificationDesc' => 'Recevez les nouveaux messages même en arrière-plan',
			'common.webQRConfirmOnPhone' => 'Confirmez sur le mobile',
			'common.webQRLoginFailed' => 'Échec de la connexion',
			'common.webQRLoginSuccess' => 'Connecté',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'Expire dans ${seconds} s',
			'common.webQRStatusFailed' => 'Échec de la connexion. Réessayez.',
			'common.webQRStatusSuccess' => 'Redirection...',
			'common.webLoginEmptyError' => 'Compte et mot de passe requis',
			'common.webQRGenerateFailed' => 'QR code indisponible',
			'common.webQRTokenInvalid' => 'Jeton de connexion invalide',
			'common.e2eeErrNoRecipientKey' => 'Clé de l\'appareil destinataire indisponible, message non envoyé',
			'common.e2eeDecryptFailed' => 'Message indéchiffrable',
			'common.e2eeDecryptFailedReasons' => 'Message indéchiffrable. Causes possibles :',
			'common.e2eeDecryptReasonOtherDevice' => '• Connexion sur un autre appareil',
			'common.e2eeDecryptReasonKeyExpired' => '• Clé d\'appareil expirée',
			'common.e2eeDecryptReasonDataCorrupt' => '• Données de l\'app corrompues',
			'common.e2eeDecryptChooseSolution' => 'Choisissez une solution :',
			'common.e2eeDecryptRecreateHint' => 'Remarque : après la recréation, votre correspondant doit récupérer votre nouvelle clé ; les messages chiffrés non encore distribués pendant le changement pourraient ne pas être renvoyés automatiquement. L\'historique des messages n\'est pas affecté.',
			'common.e2eePeerKeyChanged' => 'Le code de sécurité de ce contact a changé (il a peut-être réinstallé l\'application ou changé d\'appareil). Si la sécurité vous importe, vérifiez son identité par un autre canal.',
			'common.e2eeDecryptActionRecreateKey' => 'Recréer la clé (recommandé)',
			'common.e2eeDecryptActionRelogin' => 'Reconnexion',
			'common.e2eeDecryptActionRemindLater' => 'Plus tard',
			'common.e2eeBackupExportTitle' => 'Exporter la sauvegarde E2EE',
			'common.e2eeBackupPwdCantRecover' => '• Mot de passe irrécupérable, gardez-le en sécurité !',
			'common.e2eeBackupStoreMultipleNote' => '• Stockez la sauvegarde à plusieurs endroits (e-mail, cloud, USB)',
			'common.e2eeBackupPwdLabel' => 'Mot de passe *',
			'common.e2eeBackupPwdHint' => '12 caractères min, majuscules, minuscules, chiffres, symboles',
			'common.e2eeBackupConfirmPwdLabel' => 'Confirmer *',
			'common.e2eeBackupConfirmPwdHint' => 'Ressaisir le mot de passe',
			'common.e2eeBackupNoteLabel' => 'Note (facultatif)',
			'common.e2eeBackupNoteHint' => 'ex. Sauvegarde principale - jan. 2026',
			'common.e2eeBackupPwdStrengthLabel' => 'Robustesse',
			'common.e2eeBackupPwdWeak' => 'Faible',
			'common.e2eeBackupPwdMedium' => 'Moyenne',
			'common.e2eeBackupPwdStrong' => 'Forte',
			'common.e2eeBackupPwdVeryStrong' => 'Très forte',
			'common.e2eeBackupGenerateBtn' => 'Créer la sauvegarde',
			'common.e2eeBackupFileGenerated' => 'Sauvegarde créée !',
			'common.e2eeBackupShareBtn' => 'Partager par e-mail/cloud',
			'common.e2eeBackupShareContent' => 'Voici ma sauvegarde de clé E2EE Imboy. Gardez-la en sécurité, ne la partagez pas.',
			'common.e2eeBackupErrPwdMismatch' => 'Les mots de passe ne correspondent pas',
			'common.e2eeBackupErrNoKeyData' => 'Données de clé indisponibles',
			'common.e2eeBackupErrExportFailed' => 'Échec de l\'export. Réessayez.',
			'common.e2eeBackupErrShareFailed' => 'Échec du partage. Réessayez.',
			'common.e2eeBackupExportSuccessTitle' => 'Sauvegarde exportée',
			'common.e2eeBackupExportSuccessBody' => 'Sauvegarde de clé E2EE créée.',
			'common.e2eeBackupImportantNoteColon' => 'Important :',
			'common.e2eeBackupKeepSafe' => '• Sauvegarde et mot de passe en sécurité',
			'common.e2eeBackupStoreMultipleLoc' => '• Stockez à plusieurs endroits',
			'common.e2eeBackupPwdCantRecoverNote' => '• Mot de passe irrécupérable',
			'common.e2eeBackupImportTitle' => 'Importer la sauvegarde E2EE',
			'common.e2eeBackupImportGuide' => 'Instructions',
			'common.e2eeBackupImportReplaceKey' => '• La clé E2EE actuelle sera remplacée',
			'common.e2eeBackupImportTrustedSource' => '• N\'importez que des sources fiables',
			'common.e2eeBackupSelectFile' => 'Choisir le fichier',
			'common.e2eeBackupSelectFileHint' => 'Touchez pour choisir (.enc)',
			'common.e2eeBackupInfoTitle' => 'Infos sauvegarde',
			'common.e2eeBackupVersionLabel' => 'Version',
			'common.e2eeBackupAlgorithmLabel' => 'Algorithme',
			'common.e2eeBackupFileSizeLabel' => 'Taille',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} octets',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'Fichier : ${name}',
			'common.e2eeBackupFileValid' => '✓ Format valide',
			'common.e2eeBackupImportPwdHint' => 'Mot de passe de la sauvegarde',
			'common.e2eeBackupImportBtn' => 'Importer la clé',
			'common.e2eeBackupErrSelectFile' => 'Échec de la sélection. Réessayez.',
			'common.e2eeBackupErrValidateFailed' => 'Échec de la validation. Vérifiez le format.',
			'common.e2eeBackupErrImportFailed' => 'Échec de l\'import. Vérifiez le mot de passe.',
			'common.e2eeBackupImportSuccessTitle' => 'Importée',
			'common.e2eeBackupImportSuccessBody' => 'Clé E2EE restaurée !',
			'common.e2eeBackupImportSuccessNote' => 'Remarque : seules les sessions de groupe incluses dans cette sauvegarde et enregistrées avec succès permettent de lire l\'historique correspondant. L\'historique individuel ne peut pas être restauré, car les clés 1:1 ne sont pas sauvegardées entre appareils.',
			'common.e2eeBackupHistoryGrantTitle' => 'Restaurer les clés de groupe historiques',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'Cette action autorise séparément cet appareil à restaurer ${count} clés de groupe et à déchiffrer l\'historique uniquement dans la génération d\'adhésion et la plage de séquence de chaque clé. Les clés d\'identité sont déjà restaurées ; annuler ignore ces clés de groupe.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => 'Clés de groupe historiques : ${restored} autorisées et restaurées, ${omitted} omises',
			'common.e2eeBackupErrAccountMismatch' => 'Cette sauvegarde appartient à un autre compte ; restauration refusée',
			'common.e2eeBackupErrStaleBackup' => 'Cette sauvegarde est plus ancienne que la dernière restauration réussie sur cet appareil (rejeu possible) ; refusée',
			'common.e2eeBackupRestorePartialTitle' => 'Partiellement terminé',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'Clés E2EE restaurées ; l\'écriture des clés de groupe a été interrompue (${written}/${total} entrées). Réimportez la même sauvegarde pour reprendre — les écritures répétées sont sans danger',
			'common.e2eeBackupSafetyNumberChangedNote' => 'La clé d\'identité de cet appareil a changé, les numéros de sécurité avec vos contacts vont donc changer. Veuillez revérifier',
			'common.e2eeBackupCreatedAtRow' => 'Créée le',
			'common.e2eeBackupCloudUploadBtn' => 'Sauvegarder dans le cloud',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'Sauvegardé dans le cloud (version ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => 'Échec de la sauvegarde cloud, veuillez réessayer',
			'common.e2eeBackupCloudRestoreTitle' => 'Restaurer depuis la sauvegarde cloud',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'Sauvegarde cloud détectée (version ${version})',
			'common.e2eeBackupCloudRestoreBtn' => 'Restaurer depuis le cloud',
			'common.e2eeBackupCloudRestoreConfirmNote' => 'La restauration remplacera les clés E2EE actuelles de cet appareil',
			'common.e2eeBackupCloudPwdHint' => 'Saisissez la phrase secrète de sauvegarde',
			'common.e2eeBackupErrNoCloudBackup' => 'Aucune sauvegarde cloud',
			'common.e2eeBackupErrCloudPwd' => 'Phrase secrète incorrecte ou sauvegarde corrompue',
			'common.e2eeBackupErrCloudRestoreFailed' => 'Échec de la restauration cloud, veuillez réessayer',
			'common.e2eeBackupUrlImportTitle' => 'Ou importer depuis un lien',
			'common.e2eeBackupUrlImportHint' => 'Collez l\'URL du fichier de sauvegarde (HTTPS uniquement) ; il sera téléchargé et vérifié automatiquement',
			'common.e2eeBackupUrlFieldLabel' => 'URL du fichier de sauvegarde',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'Télécharger et vérifier',
			'common.e2eeBackupUrlDownloading' => 'Téléchargement…',
			'common.e2eeBackupErrUrlInvalid' => 'URL invalide, HTTPS uniquement',
			'common.e2eeBackupErrUrlDownload' => 'Échec du téléchargement, vérifiez l\'URL et le réseau',
			'common.e2eeBackupErrUrlTimeout' => 'Délai de téléchargement dépassé, réessayez',
			'common.e2eeBackupErrUrlTls' => 'Échec de la connexion sécurisée, impossible de vérifier le certificat du serveur',
			'common.e2eeBackupErrUrlHttp' => 'Le serveur a renvoyé une erreur',
			'common.e2eeBackupErrUrlEmpty' => 'Le serveur a renvoyé un contenu vide',
			'common.e2eeBackupErrUrlTooLarge' => 'Fichier trop volumineux (dépasse la limite de 10 Mo)',
			'common.passwordEncryptFailed' => 'Échec du chiffrement du mot de passe',
			'common.initConfigTimeout' => 'Délai dépassé : vérifiez le réseau ou le serveur',
			'common.initConfigNetworkError' => ({required Object code}) => 'Erreur réseau ou serveur (HTTP ${code})',
			'common.initConfigProtocolError' => 'Protocole serveur erroné',
			'common.initConfigFetchFailed' => 'Configuration indisponible. Vérifiez le réseau.',
			'common.saveFailedRetry' => 'Échec de l\'enregistrement. Réessayez.',
			'common.downloadFileNotFound' => 'Fichier téléchargé introuvable. Réessayez.',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'Vérification échouée, retéléchargement (${retry}/${max})',
			'common.downloadHashFailed' => 'Vérifications multiples échouées. Vérifiez le réseau.',
			'common.buttonBackHome' => 'Accueil',
			'common.featureNotEnabled' => 'Fonction indisponible',
			'common.featureDisabledName' => ({required Object name}) => 'Fonction ${name} indisponible',
			'common.imageLoadFailed' => 'Échec du chargement',
			'common.loadFailedWithError' => ({required Object error}) => 'Échec : ${error}',
			'common.webAudioNotSupported' => 'Messages vocaux non supportés sur Web',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'Échec : ${error}',
			'common.redPacket' => 'Enveloppe rouge',
			'common.transfer' => 'Transfert',
			'common.withdraw' => 'Retrait',
			'common.redPacketSend' => 'Envoyer une enveloppe',
			'common.redPacketDetail' => 'Détails de l\'enveloppe',
			'common.transferSend' => 'Démarrer un transfert',
			'common.greetingDefault' => 'Bonne année',
			'common.transferAmountYuan' => ({required Object amount}) => 'Transfert : ${amount} yuan',
			'common.insufficientBalance' => 'Solde insuffisant',
			'common.withdrawSuccess' => 'Retrait effectué',
			'common.withdrawConfirm' => 'Confirmer le retrait',
			'common.withdrawFeeNotice' => 'Les frais et le délai de réception dépendent du règlement effectif',
			'common.withdrawAmountError' => 'Montant minimum 0.01 yuan',
			'common.withdrawAccountEmpty' => 'Compte de retrait requis',
			'common.withdrawMethod' => 'Méthode de retrait',
			'common.withdrawAmountLabel' => 'Montant du retrait',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'Solde du portefeuille ￥${balance}',
			'common.withdrawAccountHintAlipay' => 'Compte de retrait (e-mail ou numéro de téléphone)',
			'common.withdrawAccountHintWechat' => 'Compte de retrait (identifiant WeChat)',
			'common.withdrawAlipayFormatError' => 'Veuillez saisir un e-mail ou un numéro de téléphone Alipay valide',
			'common.withdrawWechatFormatError' => 'Veuillez saisir un identifiant WeChat valide (6 à 20 caractères, commençant par une lettre)',
			'common.withdrawConfirmAmount' => ({required Object amount}) => 'Montant du retrait : ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => 'Méthode de retrait : ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => 'Compte de retrait : ${account}',
			'common.showPassword' => 'Afficher le mot de passe',
			'common.hidePassword' => 'Masquer le mot de passe',
			'common.turnOnFlashlight' => 'Activer le flash',
			'common.turnOffFlashlight' => 'Désactiver le flash',
			'common.pauseScan' => 'Suspendre le scan',
			'common.resumeScan' => 'Reprendre le scan',
			'common.enterFullscreen' => 'Passer en plein écran',
			'common.exitFullscreen' => 'Quitter le plein écran',
			'common.developer' => 'Développeur',
			'common.fontSizeOptionSmall' => 'Petit',
			'common.fontSizeOptionNormal' => 'Standard',
			'common.fontSizeOptionMedium' => 'Moyen',
			'common.fontSizeOptionLarge' => 'Grand',
			'common.fontSizeOptionExtraLarge' => 'Très grand',
			'common.fontSizeOptionHuge' => 'Énorme',
			'common.searchFailedRetry' => 'Échec de la recherche, veuillez réessayer',
			'common.searchDisabledTitle' => 'Recherche de messages indisponible',
			'common.searchDisabledByEncryption' => 'Le chiffrement de bout en bout est activé : le serveur ne peut pas lire vos messages, la recherche en texte intégral est donc indisponible',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'Format vidéo non pris en charge, URI de la vidéo introuvable',
			'common.amountMustPositive' => 'Le montant doit être supérieur à 0',
			'common.answer' => 'Décrocher',
			'common.collapse' => 'Replier',
			'common.complianceKeyChangedActionConfirm' => 'Confirmer la rotation',
			'common.complianceKeyChangedActionKeep' => 'Pas maintenant',
			'common.complianceKeyChangedBody' => 'La clé publique d\'audit de conformité fournie par le serveur ne correspond pas à la valeur épinglée localement. S\'il s\'agit d\'une rotation de clés voulue par l\'administrateur, appuyez sur « Confirmer la rotation » ; sinon, n\'envoyez plus de messages chiffrés et contactez l\'administrateur pour vérification.',
			'common.complianceKeyChangedTitle' => 'La clé d\'audit de conformité a changé',
			'common.declineCall' => 'Refuser',
			'common.e2eeErrPeerNotOnboarded' => 'Votre correspondant ne s\'est encore connecté sur aucun appareil ; l\'envoi chiffré est impossible pour l\'instant. Réessayez une fois qu\'il sera connecté',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'Clé de récupération copiée ; le presse-papiers sera effacé automatiquement dans ${seconds} secondes, enregistrez-la sans tarder',
			'common.e2eeErrAttachmentSeal' => 'Échec du scellement de la pièce jointe chiffrée ; le fichier n\'a pas été téléversé. Veuillez réessayer plus tard',
			'common.e2eeErrForwardPlaintextTarget' => 'La conversation cible n\'est pas chiffrée de bout en bout, la pièce jointe chiffrée ne peut pas être transférée',
			'common.e2eeErrForwardUndecryptable' => 'La pièce jointe chiffrée d\'origine ne peut pas être déchiffrée sur cet appareil ; échec du transfert',
			'common.e2eeRetryFailedMessages' => 'Réessayer les messages dont le déchiffrement a échoué',
			'common.e2eeRetryFailedDone' => ({required Object count}) => '${count} messages dont le déchiffrement a échoué ont été réessayés',
			'common.e2eeRetryFailedNone' => 'Aucun message à réessayer',
			'common.e2eeModeStandard' => 'Mode standard',
			'common.e2eeModeCompliance' => 'Chiffrement de conformité',
			'common.e2eeModeStrict' => 'Chiffrement de bout en bout',
			'common.e2eeRecoveryKeySaveNote' => 'Enregistrez immédiatement cette clé de récupération (capture d\'écran ou gestionnaire de mots de passe). Si vous oubliez votre phrase secrète, c\'est le seul moyen de déchiffrer la sauvegarde ; une fois perdue, la sauvegarde sera définitivement irrécupérable.',
			'common.e2eeRecoveryKeyTitle' => 'Clé de récupération',
			'common.e2eeUseRecoveryKey' => 'Générer une clé de récupération (secours en cas d\'oubli de la phrase secrète)',
			'common.enterAmount' => 'Veuillez saisir le montant',
			'common.expandFull' => 'Développer',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count} personnes ont rejoint le groupe',
			'common.f2fSecretCode' => 'Code secret',
			'common.hoursAgo' => 'h',
			'common.initConfigDecryptFailed' => 'Échec du déchiffrement de la configuration : la clé de sécurité de l\'application et celle du serveur ne correspondent pas. Mettez à jour l\'application ou contactez l\'administrateur',
			'common.justNow' => 'À l\'instant',
			'common.me' => 'Moi',
			'common.minimize' => 'Réduire',
			'common.minutesAgo' => 'min',
			'common.momentsHasFailedUploads' => 'Certains médias n\'ont pas pu être téléversés. Réessayez ou retirez-les avant de publier',
			'common.noHistory' => 'Aucun historique',
			'common.noNewRegisteredUsersTitle' => 'Aucun nouvel utilisateur inscrit',
			'common.payReceiveSuccess' => 'Paiement reçu avec succès !',
			'common.purchaseConfirming' => 'Paiement en cours de confirmation ; consultez l\'état de la commande plus tard',
			'common.reconnecting' => 'Réseau instable, reconnexion…',
			'common.redPacketAmountTooSmall' => 'Le montant total doit être au moins égal au nombre de parts × 0,01 CNY',
			'common.redPacketBrand' => 'Hongbao IMBoy',
			'common.redPacketCount' => 'Nombre de hongbao',
			'common.redPacketCountEmpty' => 'Veuillez saisir le nombre de hongbao',
			'common.redPacketCountMin' => 'Le nombre de hongbao doit être au moins égal à 1',
			'common.redPacketCountUnit' => 'hongbao',
			'common.redPacketCurrentLucky' => 'Actuel : hongbao à montant aléatoire',
			'common.redPacketCurrentNormal' => 'Actuel : hongbao à montant fixe',
			'common.redPacketDialogSubtitle' => 'Bonne fortune et grande prospérité !',
			'common.redPacketDialogTitle' => 'Un hongbao pour vous',
			'common.redPacketFetchError' => 'Anomalie lors de la récupération des détails du hongbao',
			'common.redPacketFetchFailed' => 'Échec de la récupération des détails du hongbao',
			'common.redPacketGreetingLabel' => 'Message / vœux',
			'common.redPacketNotFound' => 'Hongbao introuvable ou déjà supprimé',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'Utilisateur : ${uid}',
			'common.redPacketSingleAmount' => 'Montant par hongbao',
			'common.redPacketStuffLucky' => 'Verser l\'argent et envoyer',
			'common.redPacketStuffNormal' => 'Déposer dans le portefeuille et envoyer',
			'common.redPacketSwitchToLucky' => 'Passer au hongbao à montant aléatoire',
			'common.redPacketSwitchToNormal' => 'Passer au hongbao à montant fixe',
			'common.redPacketTotalAmount' => 'Montant total',
			'common.redPacketView' => 'Voir le hongbao',
			'common.switchCamera' => 'Changer de caméra',
			'common.timeDaysShort' => ({required Object count}) => '${count}j',
			'common.timeHoursShort' => ({required Object count}) => '${count}h',
			'common.timeMinutesShort' => ({required Object count}) => '${count}min',
			'common.timeNowShort' => 'maint.',
			'common.transferAccepted' => 'Reçu',
			'common.transferAmountLabel' => 'Montant du virement',
			'common.transferConfirm' => 'Confirmer le virement',
			'common.transferDefaultRemark' => 'Virement à un ami',
			'common.transferMinAmountError' => 'Le montant minimum d\'un virement est de 0,01 CNY',
			'common.transferPending' => 'En attente de confirmation',
			'common.transferReceiving' => 'Réception en cours...',
			'common.transferRefunded' => 'Remboursé',
			'common.transferRemarkLabel' => 'Note du virement',
			'common.transferTapToReceive' => 'Appuyez pour recevoir',
			'common.uploadPartialFailed' => ({required Object count}) => 'Échec du téléversement de ${count} éléments',
			'common.voiceSttConverting' => 'Reconnaissance en cours...',
			'common.voiceSttNotConfigured' => 'La conversion en texte n\'est pas encore configurée',
			'common.voiceSttPreviewTitle' => 'Aperçu de la conversion voix en texte',
			'common.retry' => 'Réessayer',
			'common.retrying' => 'Nouvelle tentative…',
			'common.denylistResultUnknown' => 'Le résultat est inconnu. Vérifiez d’abord la liste de blocage.',
			'common.denylistLocalNotSynced' => 'Le serveur a traité la demande, mais l’état local n’est pas synchronisé.',
			'common.friendConfirmResultUnknown' => 'Le résultat de la confirmation est inconnu. Vérifiez d’abord votre relation.',
			'common.legacyUploadRecoveryTitle' => 'Récupérer la pièce jointe',
			'common.legacyUploadRecoveryBody' => 'Le suivi initial est conservé. Vérifiez d’abord la conversation ; si le message initial n’a pas été envoyé, choisissez un fichier pour un nouveau message.',
			'common.legacyUploadSelectOriginal' => 'Choisir un fichier et envoyer un nouveau message',
			'common.legacyUploadOutboxCheck' => 'Le message est peut-être déjà en attente. Vérifiez la conversation avant de le renvoyer.',
			'common.legacyUploadRecoveryMismatch' => 'Le fichier ne correspond pas ou la récupération est impossible.',
			'common.legacyUploadRecoveryContinues' => 'Pièce jointe récupérée ; traitement du message initial en cours.',
			'common.legacyUploadReturnToOriginalPage' => 'L’envoi est incomplet. Revenez à la page initiale, sélectionnez le fichier et validez.',
			'common.f2fLocationRequired' => 'Activez la localisation et son autorisation, puis réessayez avec vos amis à proximité.',
			'common.f2fMemberHint' => 'Touchez un avatar pour voir le profil et ajouter cet ami.',
			'common.pleaseSelectLocation' => 'Veuillez choisir un lieu',
			'common.myLocation' => 'Ma position',
			'common.searchConversations' => 'Conversations',
			'common.webpageLoadProblem' => 'Un problème est survenu lors du chargement du contenu. Veuillez réessayer.',
			'common.webReadOnlySettingsHint' => 'Lecture seule sur le Web. Modifiez ce réglage dans l’application.',
			'common.legacyUploadCheckLocal' => 'Vérifier l’état local d’envoi',
			'common.textTooLarge' => 'Le texte dépasse 64 KiB. Modifiez-le puis réessayez.',
			'common.e2eeBackupDeviceKeySyncPending' => 'Info : la synchronisation de l\'identité de l\'appareil n\'est pas terminée ; cet appareil peut momentanément être incapable de déchiffrer les nouveaux messages. Après une nouvelle connexion, la synchronisation se fera automatiquement',
			'common.e2eeBackupSetupBlockedToast' => 'Terminez d\'abord la configuration de la sauvegarde des clés',
			'common.e2eeBackupSetupBody' => 'Ce n\'est qu\'après avoir défini une phrase de récupération et téléversé la sauvegarde cloud que l\'historique chiffré pourra être retrouvé lors d\'un changement d\'appareil ou d\'une réinstallation ; sans sauvegarde, les messages de l\'historique seront indéchiffrables sur le nouvel appareil.',
			'common.e2eeBackupSetupBusyHint' => 'Chiffrement local et téléversement cloud en cours, patientez ; en cas de réseau faible, touchez « Plus tard » ci-dessous pour passer',
			'common.e2eeBackupSetupLater' => 'Plus tard (rappel au prochain démarrage)',
			'common.e2eeBackupSetupLaterConfirmBody' => 'Sans configuration, ces historiques chiffrés seront indéchiffrables et introuvables après un changement d\'appareil ou une réinstallation. Un rappel aura lieu au prochain démarrage.',
			'common.e2eeBackupSetupLaterConfirmLeave' => 'Ne pas configurer',
			'common.e2eeBackupSetupLaterConfirmStay' => 'Continuer la configuration',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'Ne pas configurer la sauvegarde ?',
			'common.e2eeBackupSetupPostponedToast' => 'Reporté ; un nouveau rappel aura lieu au prochain démarrage',
			'common.e2eeBackupSetupPwdHint' => 'Choisissez votre phrase de récupération, ou touchez ci-dessous pour générer une clé de récupération aléatoire',
			'common.e2eeBackupSetupPwdTooShort' => 'La phrase doit compter au moins 8 caractères',
			'common.e2eeBackupSetupSavedNote' => 'La phrase de récupération est stockée dans le stockage sécurisé de l\'appareil ; lors des futurs changements de clés, la sauvegarde sera retéléversée automatiquement, sans nouvelle saisie.',
			'common.e2eeBackupSetupSubmit' => 'Terminer et téléverser la sauvegarde cloud',
			'common.e2eeBackupSetupTimeoutToast' => 'Délai de téléversement dépassé ; vérifiez le réseau et réessayez, ou configurez plus tard',
			'common.e2eeBackupSetupTitle' => 'Protégez votre historique chiffré',
			'common.e2eeBackupSetupUploading' => 'Téléversement en cours…',
			'common.e2eeBackupSetupWeakHint' => 'Phrase courte ; 12 caractères ou plus sont recommandés, ou touchez « Générer une clé de récupération » ci-dessous pour utiliser une clé aléatoire',
			'common.attachmentRecoveryUnavailable' => 'Impossible de récupérer la pièce jointe d’origine. La tâche est conservée.',
			'common.attachmentRecoveryContinue' => 'Récupérer la pièce jointe sélectionnée',
			'common.attachmentRecoveryCheckSubmission' => 'Vérifiez sur la page d’origine si les modifications ont été envoyées.',
			'common.attachmentRecoveryReselect' => 'Sélectionnez à nouveau le fichier sur la page d’origine.',
			'complaint.complaint' => 'Plainte',
			'complaint.e2eeConsentTitle' => 'Soumettre des preuves chiffrées',
			'complaint.e2eeConsentBody' => 'Ce message est chiffré de bout en bout ; le serveur ne peut pas en voir le contenu. Soumettre un extrait divulguera le texte clair sélectionné aux modérateurs pour examen. Êtes-vous d\'accord ?',
			'complaint.e2eeConsentSubmit' => 'Accepter et soumettre',
			'complaint.e2eeConsentDecline' => 'Signaler uniquement (sans contenu)',
			'complaintReason.spam' => 'Spam',
			'complaintReason.harassment' => 'Harcèlement',
			'complaintReason.inappropriate' => 'Contenu inapproprié',
			'complaintReason.other' => 'Autre',
			'contact.blocked' => 'Bloqué',
			'contact.applyChanges' => 'Redémarrez l\'application pour appliquer les modifications.',
			'contact.inputNewTag' => 'Saisir une nouvelle étiquette...',
			'contact.denylist' => 'Liste de blocage',
			'contact.denylistEmpty' => 'Liste de blocage vide',
			'contact.favoriteGroupTagsEtc' => 'Enregistrer les noms, noms de groupe, étiquettes, etc.',
			'contact.newFriend' => 'Nouvel ami',
			'contact.recommendToFriend' => 'Recommander à des amis',
			'contact.remark' => 'Remarque',
			'contact.remarksTags' => 'Remarques et étiquettes',
			'contact.selectAGroup' => 'Sélectionner un groupe',
			'contact.selectFriends' => 'Sélectionner des amis.',
			'contact.tags' => 'Étiquettes',
			'contact.suggestedTags' => 'Étiquettes suggérées',
			'contact.pleaseEnterRemark' => 'Veuillez entrer la remarque.',
			'contact.enterRemark' => 'Entrez la remarque.',
			'contact.pleaseEnterTags' => 'Entrez les étiquettes.',
			'contact.momentsVisibilityFriends' => 'Amis seulement',
			'contact.tagLengthExceeded' => ({required Object param}) => 'La longueur de l\'étiquette ne peut pas dépasser ${param} caractères.',
			'contact.maxTagsExceeded' => ({required Object param}) => 'Au maximum ${param} étiquettes autorisées.',
			'contact.selectedTags' => ({required Object param, required Object max}) => 'Étiquettes sélectionnées (${param}/${max}).',
			'contact.friendRequestSent' => 'Envoyé',
			'contact.channelMaxTagsCount' => '8 étiquettes maximum',
			'contact.tagInputHint' => 'Étiquette...',
			'customerService.entryTitle' => 'Espace support',
			'customerService.entrySubtitle' => 'Prendre en charge et traiter les conversations clients en attente',
			'customerService.title' => 'Espace support',
			'customerService.tabQueued' => 'En attente',
			'customerService.tabActive' => 'En cours',
			'customerService.tabClosed' => 'Clôturées',
			'customerService.countUnavailable' => '--',
			'customerService.orgSelectorLabel' => 'Organisation',
			'customerService.noSeatTitle' => 'Aucun poste disponible',
			'customerService.noSeatHint' => 'Vous n\'avez aucun poste de support actif. Contactez l\'administrateur de votre organisation',
			'customerService.waitingJustNow' => 'à l\'instant',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} min',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} h ${m} min',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} j ${h} h',
			'customerService.sourceWidget' => 'Web',
			'customerService.sourceLabel' => 'Source',
			'customerService.queuedEmptyTitle' => 'Aucune conversation en attente',
			'customerService.queuedEmptyHint' => 'Tirez pour rafraîchir — les nouvelles conversations apparaîtront ici',
			'customerService.loadingMore' => 'Chargement en cours…',
			'customerService.loadMoreFailed' => 'Échec du chargement. Faites défiler vers le haut pour réessayer',
			'customerService.noMore' => 'Plus de conversations',
			'customerService.claimAction' => 'Prendre en charge',
			'customerService.claimSuccess' => 'Prise en charge effectuée',
			'customerService.claimConflict' => 'Cette conversation a été prise en charge par un autre poste ou son état a changé. La file a été actualisée',
			'customerService.claimOffboardingRequired' => 'Passation de départ en cours ; la prise en charge est indisponible',
			'customerService.claimForbidden' => 'Le poste est suspendu ; la prise en charge est indisponible',
			'customerService.claimFailed' => 'Échec de la prise en charge. Réessayez plus tard',
			'customerService.seatAtCapacity' => 'La capacité du poste est atteinte (limite de conversations actives). Clôturez une conversation active ou demandez à un administrateur d\'ajuster la capacité',
			'customerService.activeEmptyTitle' => 'Aucune conversation en cours',
			'customerService.activeEmptyHint' => 'Prenez en charge une conversation depuis la file ; elle apparaîtra ici',
			'customerService.closedEmptyTitle' => 'Aucune conversation clôturée',
			'customerService.closedEmptyHint' => 'Les conversations clôturées sont archivées ici',
			'customerService.loadFailedTitle' => 'Échec du chargement',
			'customerService.offlineHint' => 'Réseau indisponible. Vérifiez votre connexion et réessayez',
			'customerService.seatSuspendedNotice' => 'Poste suspendu ; la file est en lecture seule',
			'customerService.sessionTitle' => 'Conversation support',
			'customerService.channelUnavailable' => 'Canal de messages momentanément indisponible ; en attente du rattachement de session côté serveur',
			'customerService.visitorLabel' => 'Client',
			'customerService.seatLabel' => 'Agent',
			'customerService.inputHint' => 'Saisissez une réponse…',
			'customerService.attachAction' => 'Joindre',
			'customerService.attachUploaded' => 'Pièce jointe téléversée',
			'customerService.attachPreviewTitle' => 'Aperçu de la pièce jointe (canal sécurisé d\'entreprise)',
			'customerService.attachUnnamedFile' => 'Pièce jointe',
			'customerService.attachStatusUnavailable' => ({required Object size}) => 'Indisponible · ${size}',
			'customerService.attachUnsupportedType' => 'Type de fichier non pris en charge. Choisissez un autre fichier',
			'customerService.attachBinaryNoPreview' => 'Contenu binaire, aperçu indisponible',
			'customerService.transferAction' => 'Transférer',
			'customerService.transferTitle' => 'Transférer à un agent de l\'organisation',
			'customerService.transferEmpty' => 'Aucun poste support éligible dans l\'organisation',
			'customerService.targetAvailable' => 'Disponible',
			'customerService.targetBusy' => 'Occupé',
			'customerService.transferConfirmTitle' => 'Confirmer le transfert',
			'customerService.transferConfirmBody' => ({required Object name}) => 'Transférer cette conversation à ${name} ? Vous ne la traiterez plus ensuite.',
			'customerService.transferSuccess' => 'Transfert effectué',
			'customerService.transferConflict' => 'L\'état de la conversation a changé. Actualisez, vérifiez puis confirmez à nouveau.',
			'customerService.transferFailed' => 'Échec du transfert. Réessayez plus tard',
			'customerService.closeAction' => 'Clôturer la conversation',
			'customerService.closeTitle' => 'Confirmer la clôture',
			'customerService.closeBody' => 'Après clôture, le client sera invité à évaluer ; la conversation passera en lecture seule.',
			'customerService.closeReasonLabel' => 'Motif (facultatif)',
			'customerService.closeReasonTooLong' => ({required Object max}) => 'Le motif ne peut dépasser ${max} caractères',
			'customerService.closeSuccess' => 'Conversation clôturée',
			'customerService.closeConflict' => 'L\'état de la conversation a changé. Actualisez, vérifiez puis confirmez à nouveau.',
			'customerService.closeFailed' => 'Échec de la clôture. Réessayez plus tard',
			'customerService.waitingRatingTitle' => 'Clôturée — en attente de l\'évaluation du client',
			'customerService.ratedTitle' => 'Le client a évalué cette conversation',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'Évaluation du client : ${score} étoiles',
			'customerService.ratingUnknownTitle' => 'État de l\'évaluation inconnu',
			'customerService.ratingTimeLabel' => ({required Object time}) => 'Évaluée à : ${time}',
			'customerService.readOnlySuspended' => 'Poste suspendu ; le canal est en lecture seule et la synchronisation en arrière-plan est arrêtée',
			'customerService.offboardingRequired' => 'Passation de départ en cours ; le traitement a été transféré et cette conversation est en lecture seule',
			'customerService.closedReadonly' => 'Conversation clôturée ; contenu en consultation seule',
			'customerService.ratedReadonly' => 'Conversation évaluée et terminée ; contenu en consultation seule',
			'customerService.sendFailed' => 'Échec de l\'envoi. Réessayez plus tard',
			'customerService.sendConflict' => 'L\'état de la session a changé ; le dernier état a été actualisé pour vous',
			'customerService.attachUploadFailed' => 'Échec du téléversement de la pièce jointe. Réessayez',
			'customerService.transferredAway' => 'Cette conversation a été transférée à un autre agent et est en lecture seule pour vous',
			'customerService.presenceMenuLabel' => 'État du poste',
			'customerService.presenceUnavailable' => 'État indisponible',
			'customerService.seatDisabledNotice' => 'Poste désactivé',
			'customerService.presenceStatusOnline' => 'En ligne',
			'customerService.presenceStatusAway' => 'Absent',
			'customerService.presenceStatusBusy' => 'Occupé',
			'customerService.presenceStatusOffline' => 'Hors ligne',
			'customerService.presenceAwayAction' => 'Se mettre en absent',
			'customerService.presenceResumeAction' => 'Reprendre en automatique',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} conversations',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '${n} non lus',
			'customerService.actionDraftWarning' => 'Un brouillon non envoyé existe ; confirmer cette action ne l\'enverra pas.',
			'customerService.actionSendingWarning' => 'Un message est en cours d\'envoi ; attendez l\'état final et vérifiez avant de confirmer.',
			'customerService.actionUploadingWarning' => 'Une pièce jointe est en cours de téléversement ; attendez l\'état final et vérifiez avant de confirmer.',
			'customerService.actionUnconfirmedWarning' => 'Des messages restent non confirmés ; vérifiez d\'abord leurs résultats, une action de session est impossible pour l\'instant.',
			'customerService.attachSave' => 'Enregistrer le fichier',
			'customerService.attachSaved' => 'Fichier enregistré',
			'customerService.attachSaveFailed' => 'Échec de l\'enregistrement. Vous pouvez réessayer.',
			'customerService.attachPreparing' => 'Préparation de la pièce jointe',
			'customerService.attachPresigning' => 'Demande d\'autorisation de téléversement',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'Téléversement des octets : ${sent} / ${total}',
			'customerService.attachConfirming' => 'Confirmation du fichier téléversé',
			'customerService.attachCancelled' => 'Pièce jointe annulée avant le téléversement',
			'customerService.attachUnknown' => 'Le résultat du téléversement n\'est pas totalement confirmé. Aucune relance automatique ni message envoyé.',
			'customerService.attachRetry' => 'Relancer le téléversement de la pièce jointe',
			'customerService.attachCancel' => 'Arrêter les étapes suivantes du téléversement',
			'customerService.attachTooLarge' => 'La pièce jointe doit être non vide et inférieure ou égale à 25 MiB.',
			'customerService.attachPreviewTruncated' => 'Seule une partie du texte est affichée ; l\'enregistrement conserve le fichier complet.',
			'customerService.attachUploadedNotSent' => 'La pièce jointe est téléversée mais l\'envoi du message n\'est pas confirmé. Vérifiez le résultat de l\'envoi plutôt que de téléverser à nouveau.',
			'customerService.attachUploadStopped' => 'Le téléversement est inachevé ; les étapes suivantes sont arrêtées. Vérifiez les autorisations et l\'état de la session avant de choisir un autre fichier.',
			'customerService.newMessagesJump' => 'Nouveaux messages · Aller au plus récent',
			'customerService.governance.title' => 'Gouvernance du support',
			'customerService.governance.scopeNote' => 'Volet de gouvernance d\'entreprise (owner/admin) ; un 403 côté serveur fait foi en matière d\'autorisation.',
			'customerService.governance.limitCardTitle' => 'Quota de postes',
			'customerService.governance.limitUnlimited' => 'Illimité',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} postes',
			'customerService.governance.limitAtCapacity' => 'Quota atteint',
			'customerService.governance.limitAdjustAction' => 'Ajuster le quota',
			'customerService.governance.limitAdjustTitle' => 'Ajuster le quota de postes',
			'customerService.governance.limitInputLabel' => 'Limite de postes (entier positif, vide = illimité)',
			'customerService.governance.limitClearAction' => 'Effacer la limite (illimité)',
			'customerService.governance.limitInvalidInput' => 'Saisissez un entier positif',
			'customerService.governance.limitSaved' => 'Quota mis à jour',
			'customerService.governance.seatsSectionTitle' => 'Postes',
			'customerService.governance.seatsEmpty' => 'Aucun poste pour l\'instant',
			'customerService.governance.seatEnabledBadge' => 'Activé',
			'customerService.governance.seatSuspendedBadge' => 'Suspendu',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'Poste ${identity}',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} conversations',
			'customerService.governance.seatLoadMore' => 'Charger plus',
			'customerService.governance.suspendAction' => 'Suspendre le poste',
			'customerService.governance.resumeAction' => 'Réactiver le poste',
			'customerService.governance.suspendConfirmTitle' => 'Suspendre ce poste ?',
			'customerService.governance.suspendConfirmBody' => 'Un poste suspendu ne peut plus prendre de nouvelles sessions ; les sessions en cours ne sont pas affectées et la réactivation est possible à tout moment.',
			'customerService.governance.actionDone' => 'Action appliquée',
			'customerService.governance.actionFailed' => 'Échec de l\'action. Réessayez plus tard',
			'customerService.governance.errorForbidden' => 'Accès refusé : la gouvernance du support est réservée aux owner/admin de l\'organisation',
			'customerService.governance.errorNoDefaultWorkspace' => 'Aucun espace de travail par défaut défini pour l\'organisation ; le périmètre de gouvernance est indéterminé',
			'customerService.governance.errorLoadFailed' => 'Échec du chargement',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg} (code ${code})',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'Quota de postes atteint : ${used}/${limit} utilisés, impossible d\'ajouter un poste (seat_limit_exceeded)',
			'customerService.governance.retry' => 'Réessayer',
			'discovery.findNearbyPeople' => 'Trouver des personnes à proximité',
			'discovery.moment' => 'Moments',
			'discovery.nearbyPeopleExplain' => 'Les utilisateurs à proximité peuvent voir votre profil et vous envoyer des messages. Cela peut vous aider à trouver de nouveaux amis, mais peut aussi attirer trop d\'attention. Vous pouvez cesser de partager votre profil à tout moment.\nVotre numéro de téléphone sera masqué.',
			'discovery.peopleNearby' => 'Personnes à proximité',
			'discovery.scanResult' => 'Résultat du scan',
			'discovery.myChannels' => 'Mes canaux',
			'discovery.otherUsersCanFindMe' => 'D\'autres utilisateurs peuvent me trouver via la recherche.',
			'discovery.momentsDenyUidsLabel' => 'UIDs exclus (séparés par virgule)',
			'discovery.moments' => 'Fil d\'actualité',
			'discovery.momentsWriteComment' => 'Écrire un commentaire...',
			'discovery.momentsVisibility' => 'Visibilité',
			'discovery.momentsVisibilityPublic' => 'Public',
			'discovery.momentsVisibilityPartial' => 'Partiel',
			'discovery.momentsVisibilityExclude' => 'Exceptions',
			'discovery.momentsDraftRestored' => 'Brouillon précédent restauré',
			'discovery.momentsFeedStale' => 'Erreur réseau, affichage du cache',
			'discovery.momentActionLike' => 'J\'aime',
			'discovery.momentActionCancelLike' => 'Je n\'aime plus',
			'discovery.momentActionComment' => 'Commenter',
			'discovery.momentActionDelete' => 'Supprimer',
			'discovery.momentActionReport' => 'Signaler',
			'discovery.momentActionCancel' => 'Annuler',
			'discovery.momentLikedBy' => ({required Object names}) => '${names} aiment ça',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} et ${count} autres aiment ça',
			'discovery.momentContentPlaceholder' => 'À quoi pensez-vous...',
			'discovery.momentShowFull' => 'Voir tout',
			'discovery.momentCollapse' => 'Réduire',
			'discovery.momentsDraftKeepTitle' => 'Conserver le brouillon ?',
			'discovery.momentsDraftKeepMessage' => 'Vous pourrez continuer la prochaine fois',
			'discovery.momentsDraftDiscard' => 'Ne pas conserver',
			'discovery.momentsDraftKeep' => 'Conserver',
			'discovery.openChannel' => 'Ouvrir le canal',
			'discovery.paidChannelLocked' => 'Contenu verrouillé (payant)',
			'discovery.webQRScanned' => 'Scanné',
			'discovery.momentActionMore' => 'Plus d\'actions',
			'discovery.momentAtCount' => ({required Object count}) => '${count} personnes',
			'discovery.momentAtReminded' => ({required Object name}) => 'A notifié ${name}',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => 'A notifié ${name} et ${count} autres personnes',
			'discovery.momentAtWho' => 'Qui avertir ?',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count} personnes ont aimé',
			'discovery.momentLocation' => 'Position',
			'discovery.momentLocationNone' => 'Ne pas afficher la position',
			'enterpriseAnnouncements.title' => 'Annonces de l’entreprise',
			'enterpriseAnnouncements.nextPage' => 'Page suivante',
			'enterpriseApp.title' => 'Application d\'entreprise',
			'enterpriseApp.badgeAppDelegated' => 'Envoyé par l\'application',
			'enterpriseApp.badgeHumanDelegated' => 'Humain via l\'app',
			'enterpriseApp.badgeSystemSent' => 'Notification système',
			'enterpriseApp.originTitle' => 'Origine du message',
			'enterpriseApp.originSenderApplication' => 'Envoyé par l\'application (Application)',
			'enterpriseApp.originSenderHuman' => 'Envoyé pour un humain (Human sender)',
			'enterpriseApp.originSenderSystem' => 'Envoyé par le système (System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => 'Application source ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => 'Système source ${id}',
			'enterpriseApp.originHosted' => 'Hébergé par l\'entreprise (pas une discussion personnelle)',
			'enterpriseApp.originLabelSender' => 'Origine de l\'expéditeur',
			'enterpriseApp.originLabelEncryption' => 'Chiffrement',
			'enterpriseApp.originNonE2ee' => 'Non chiffré de bout en bout',
			'enterpriseApp.originE2ee' => 'Chiffré de bout en bout (humain direct)',
			'enterpriseApp.originMismatchTitle' => 'Origine incohérente',
			'enterpriseApp.originMismatchHint' => 'Ce message porte à la fois une origine d\'application d\'entreprise et une charge chiffrée de bout en bout. Il est affiché comme message d\'entreprise non chiffré, et non comme un message chiffré envoyé directement par un humain.',
			'enterpriseApp.originUnrecognized' => 'Marqueur d\'origine non reconnu ; affiché comme non chiffré',
			'enterpriseApp.actionDetails' => 'Détails',
			'enterpriseApp.cardLinkBadge' => 'Carte de lien',
			'enterpriseApp.cardLinkOpen' => 'Ouvrir le lien',
			'enterpriseApp.cardActionBadge' => 'Carte d\'action',
			'enterpriseApp.cardActionOpen' => 'Exécuter l\'action',
			'enterpriseApp.cardActionUnavailable' => 'Aucune action exécutable pour l\'instant',
			'enterpriseApp.cardPayloadInvalid' => 'Contenu de la carte indisponible',
			'enterpriseApp.groupTitle' => 'Groupe d\'entreprise',
			'enterpriseApp.groupArchivedBadge' => 'Archivé',
			'enterpriseApp.groupActionArchive' => 'Archiver',
			'enterpriseApp.groupArchiveTitle' => 'Archiver le groupe d\'entreprise',
			'enterpriseApp.groupArchiveHint' => 'L\'archivage est irréversible : le groupe devient invisible pour toutes les API d\'entreprise et ne peut pas être restauré.',
			'enterpriseApp.groupActionRename' => 'Renommer le groupe',
			'enterpriseApp.groupRenameHint' => 'Nouveau nom du groupe',
			'enterpriseApp.groupMembersTitle' => 'Membres et rôles',
			'enterpriseApp.groupRoleMember' => 'Membre',
			'enterpriseApp.groupRoleGuest' => 'Invité',
			'enterpriseApp.groupRoleAdmin' => 'Administrateur',
			'enterpriseApp.groupRoleOwner' => 'Propriétaire',
			'enterpriseApp.groupRoleViceOwner' => 'Propriétaire adjoint',
			'enterpriseApp.groupRoleOwnerLocked' => 'Le rôle de propriétaire ne peut être ni modifié ni attribué par une application',
			'enterpriseApp.groupOverLimit' => 'Le nombre de membres dépasse la limite de page ; chargement arrêté',
			'enterpriseApp.groupEmpty' => 'Aucun groupe d\'entreprise',
			'enterpriseApp.directoryTitle' => 'Recherche de membres',
			'enterpriseApp.directoryHint' => 'Rechercher par nom ou matricule',
			'enterpriseApp.directoryEmpty' => 'Aucun membre correspondant',
			'enterpriseApp.directoryBounded' => 'Annuaire borné : pagination uniquement, aucun export global',
			'enterpriseApp.directoryLoadMore' => 'Charger plus',
			'enterpriseApp.directoryEnd' => 'Fin de la liste',
			'enterpriseApp.retentionTitle' => 'Rétention des pièces jointes',
			'enterpriseApp.retentionUntil' => ({required Object time}) => 'Conservé jusqu\'au ${time}',
			'enterpriseApp.holdNone' => 'Non gelé',
			'enterpriseApp.holdHeld' => 'Gelé',
			'enterpriseApp.holdReason' => ({required Object reason}) => 'Motif du gel : ${reason}',
			'enterpriseApp.purgeLive' => 'Non purgé',
			'enterpriseApp.purgePurged' => 'Purgé',
			'enterpriseApp.retentionNoDelete' => 'Les enregistrements de gouvernance ne peuvent pas être supprimés',
			'enterpriseApp.retentionExtendOnly' => 'La rétention ne peut être que prolongée, jamais réduite',
			'enterpriseApp.purgeBlockedHold' => 'Un gel est actif ; purge bloquée',
			'enterpriseApp.purgeBlockedRetention' => 'La rétention n\'est pas échue ; purge bloquée',
			'enterpriseApp.purgeBlockedPurged' => 'Déjà purgé ; irréversible',
			'enterpriseApp.actionRetry' => 'Réessayer',
			'enterpriseApp.actionSignIn' => 'Se reconnecter',
			'enterpriseApp.error400Title' => 'Requête refusée',
			'enterpriseApp.error400Hint' => 'Le contenu soumis n\'est pas acceptable. Vérifiez puis réessayez.',
			'enterpriseApp.error401Title' => 'Session expirée',
			'enterpriseApp.error401Hint' => 'Veuillez vous reconnecter puis réessayer.',
			'enterpriseApp.error403Title' => 'Application désactivée',
			'enterpriseApp.error403Hint' => 'Cette application ou son organisation est désactivée. Contactez votre administrateur.',
			'enterpriseApp.error403ScopeTitle' => 'Portée insuffisante',
			'enterpriseApp.error403ScopeHint' => 'Les identifiants actuels ne disposent pas de la portée requise pour cette opération.',
			'enterpriseApp.error403BoundaryTitle' => 'Hors limite d\'entreprise',
			'enterpriseApp.error403BoundaryHint' => 'Cette ressource n\'appartient pas à l\'entreprise ou à l\'espace de travail de l\'application actuelle.',
			'enterpriseApp.error404Title' => 'Ressource introuvable',
			'enterpriseApp.error404Hint' => 'La ressource n\'existe pas ou se trouve hors de votre périmètre d\'entreprise.',
			'enterpriseApp.error409Title' => 'Conflit d\'opération',
			'enterpriseApp.error409Hint' => 'Envoi en double ou l\'état a changé. Actualisez puis réessayez.',
			'enterpriseApp.error422IdentityTitle' => 'Identité non mappée',
			'enterpriseApp.error422IdentityHint' => 'Ce membre n\'a pas encore d\'identité externe liée. Liez-la d\'abord.',
			'enterpriseApp.error429Title' => 'Trop de requêtes',
			'enterpriseApp.error429Hint' => 'Limite de débit de l\'API d\'entreprise atteinte. Réessayez plus tard.',
			'enterpriseApp.error500Title' => 'Erreur interne du service',
			'enterpriseApp.error500Hint' => 'Le service est temporairement indisponible. Réessayez plus tard.',
			'enterpriseApp.error503Title' => 'Service indisponible',
			'enterpriseApp.error503Hint' => 'Le portail de sécurité de l\'entreprise est fermé. Réessayez plus tard.',
			'enterpriseApp.errorUnboundTitle' => 'Aucun canal d\'entreprise lié dans cette version',
			'enterpriseApp.errorUnboundHint' => 'Les API de gouvernance d\'entreprise exigent un justificatif Root au niveau système, qui n\'est jamais embarqué dans le client. Demandez à l\'exploitant de lier un canal.',
			'enterpriseApp.errorNetworkTitle' => 'Réseau indisponible',
			'enterpriseApp.errorNetworkHint' => 'Vérifiez votre connexion puis réessayez.',
			'enterpriseApp.errorUnknownTitle' => 'Résultat inconnu',
			'enterpriseApp.errorUnknownHint' => 'Le service a renvoyé un résultat non reconnu. Réessayez plus tard.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => 'Connexion à l\'espace entreprise…',
			'enterpriseOa.statusErrorTitle' => 'Impossible de charger l\'OA',
			'enterpriseOa.statusErrorHint' => 'Erreur réseau ou service momentanément indisponible. Réessayez plus tard.',
			'enterpriseOa.statusExpiredTitle' => 'Connexion expirée',
			'enterpriseOa.statusExpiredHint' => 'Le code d\'authentification unique OA a expiré ou a déjà été utilisé. Veuillez vous reconnecter.',
			'enterpriseOa.statusLoggedOutTitle' => 'Déconnecté de l\'OA',
			'enterpriseOa.statusLoggedOutHint' => 'La session OA est terminée. Une nouvelle authentification unique est requise.',
			'enterpriseOa.statusMismatchTitle' => 'Navigation hors de l\'OA entreprise bloquée',
			'enterpriseOa.statusMismatchHint' => 'Une adresse non autorisée a été détectée. Le chargement a été arrêté pour protéger votre compte.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'Bloqué : ${host}',
			'enterpriseOa.statusOa401Title' => 'Session OA non autorisée',
			'enterpriseOa.statusOa401Hint' => 'Le service OA a renvoyé « non autorisé ». Veuillez vous reconnecter.',
			'enterpriseOa.actionRetry' => 'Réessayer',
			'enterpriseOa.actionRestartSso' => 'Se reconnecter',
			'enterpriseOa.webviewSlotHint' => 'Conteneur de page OA (intégration en W3)',
			'enterpriseOa.badgeDelegated' => 'Via OA',
			'enterpriseOa.markerNoE2ee' => 'Hébergé par l\'entreprise · non chiffré de bout en bout',
			'enterpriseOa.senderVia' => ({required Object origin}) => 'envoyé via ${origin}',
			'enterpriseOa.ssoIssuing' => 'Demande du code d\'authentification unique…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'Code valide ${seconds} secondes. Connectez-vous rapidement.',
			'enterpriseOa.workbenchTitle' => 'Espace de travail',
			'enterpriseOa.inboundTitle' => 'Connexion avec identité OA',
			'enterpriseOa.startInbound' => 'Vérifier votre identité avec OA',
			'enterpriseOa.accountChoice' => 'Associez un compte IMBoy existant ou créez explicitement un nouveau compte.',
			'enterpriseOa.confirmLink' => 'Confirmer l’association de ce compte',
			'enterpriseOa.useExistingAccount' => 'Se connecter à un compte IMBoy existant',
			'enterpriseOa.confirmCreate' => 'Confirmer la création d’un compte IMBoy',
			'enterpriseOa.apps' => 'Apps',
			'enterpriseOa.ssoInboundTitle' => 'Connexion avec un compte tiers',
			'enterpriseOa.ssoStartInbound' => 'Se connecter avec votre compte d\'entreprise',
			'error.restartRequired' => 'Redémarrage requis',
			'error.pleaseCheckNetwork' => 'Vérifiez vos paramètres réseau.',
			'error.networkTroubleshootingStep1' => '1. Ouvrez les paramètres du téléphone et gardez le Wi-Fi activé.',
			'error.networkTroubleshootingStep2' => '2. Ouvrez les paramètres du téléphone - Général - Données cellulaires et gardez les données cellulaires activées.',
			'error.networkTroubleshootingStep3' => '3. Si toujours impossible de se connecter au réseau, vérifiez si le Wi-Fi du téléphone a accès à Internet ou contactez l\'opérateur réseau.',
			'error.suggestCheckNetwork' => 'Il est suggéré de vérifier les paramètres réseau.',
			'error.e2eeErrTimeout' => 'Délai de chiffrement dépassé. Vérifiez le réseau et réessayez.',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => 'Erreur réseau, échec du chiffrement, message non envoyé',
			'error.e2eeErrPolicyNotReady' => 'La stratégie de chiffrement de bout en bout n\'est pas encore prête, veuillez réessayer plus tard',
			'error.liveRoomTitleRequired' => 'Titre requis',
			'group.enterSameGroup' => 'Entrer dans le même groupe que les amis à proximité',
			'group.enterTheGroup' => 'Rejoindre ce groupe',
			'group.groupAlias' => 'Mon surnom dans ce groupe',
			'group.groupAlbum' => 'Album de groupe',
			'group.groupDissolve' => 'Dissoudre le groupe',
			'group.groupLeave' => 'Quitter le groupe',
			'group.groupMembers' => 'Membres du groupe',
			'group.groupName' => 'Nom du groupe',
			'group.mutualGroupsWithHer' => 'Groupes communs avec lui/elle',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'Invité d\'honneur',
			'group.setAdmin' => 'Définir comme administrateur',
			'group.selectGroup' => 'Sélectionner un groupe.',
			'group.sureToDissolveGroup' => 'Confirmer la dissolution du groupe ?',
			'group.sureToLeaveGroup' => 'Confirmer le départ du groupe ?',
			'group.groupAlbumNameHint' => 'Nom de l\'album',
			'group.groupAlbumRenameTitle' => 'Renommer l\'album',
			'group.groupAlbumRenamed' => 'Album renommé',
			'group.groupAlbumUnnamed' => 'Album sans nom',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} images',
			'group.groupAlbumPhotoIdMissing' => 'ID d\'image manquant, détails indisponibles',
			'group.groupAlbumPhotoListTitle' => 'Images de l\'album',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '${count} sélectionnés',
			'group.groupAlbumPhotoEmpty' => 'Aucune image',
			'group.groupAlbumPhotoUrlMissing' => 'Adresse de l\'image manquante, ouverture impossible',
			'group.groupAlbumPhotoUrlInvalid' => 'Adresse de l\'image invalide',
			'group.groupAlbumPhotoDetailTitle' => 'Détails de l\'image',
			'group.groupAlbumPhotoSetCover' => 'Couverture',
			'group.groupAlbumPhotoPrev' => 'Précédent',
			'group.groupAlbumPhotoLikeCount' => 'J\'aime',
			'group.groupAlbumPhotoCommentCount' => 'Commentaires',
			'group.groupAlbumPhotoMyLike' => 'Mon J\'aime',
			'group.groupAlbumPhotoIdLabel' => 'ID d\'image',
			'group.e2eeKeyManagement' => 'Gestion des clés E2EE',
			'group.e2eeKeyManagementSubtitle' => 'Sauvegarder, restaurer et gérer les clés E2EE',
			'group.e2eeTitle' => 'Chiffrement de bout en bout',
			'group.e2eeEnableConfirm' => 'Une fois activé, les messages du groupe seront chiffrés de bout en bout et lisibles uniquement sur les appareils des membres. Cette action est irréversible. Activer ?',
			'group.enterGroupChat' => 'Entrer dans le groupe',
			'group.groupCreated' => 'Groupe créé',
			'group.groupCreatedSuccess' => 'Groupe créé avec succès. Complétez les informations du groupe ou entrez-y directement',
			'group.groupInfo' => 'Informations du groupe',
			'group.groupMemberRoleLabel' => 'Membre',
			'group.moreActions' => 'Plus d\'actions',
			'group.noMemberWithRole' => ({required Object roleName}) => 'Aucun ${roleName} pour le moment',
			'group.perfectionGroupInfo' => 'Compléter les informations du groupe',
			'group.touchContactAddMember' => 'Touchez un contact pour l\'ajouter comme membre du groupe',
			'group.transferAndLeave' => 'Transférer et quitter',
			'group.sureToTransferAndLeave' => 'Vous allez transférer la propriété et quitter ce groupe. Continuer ?',
			'group.transferredButLeaveFailed' => 'Propriété transférée, mais la sortie a échoué. Veuillez réessayer',
			'group.noEligibleSuccessor' => 'Aucun membre disponible pour le transfert',
			'group.searchLoadedMembers' => 'Rechercher uniquement les membres chargés',
			'groupCategory.title' => 'Catégories de groupe',
			'groupCategory.createCategory' => 'Créer une catégorie',
			'groupCategory.categoryName' => 'Nom de la catégorie',
			'groupCategory.noCategory' => 'Aucune catégorie',
			'groupCategory.deleteCategory' => 'Supprimer la catégorie',
			'groupCategory.deleteCategoryConfirm' => 'Supprimer cette catégorie ? Les groupes seront conservés.',
			'groupCategory.categoryDeleted' => 'Catégorie supprimée',
			'groupCategory.renameCategory' => 'Renommer la catégorie',
			'groupCategory.categoryRenamed' => 'Catégorie renommée',
			'groupCategory.renameFailed' => 'Échec du renommage. Réessayez.',
			'groupCategory.deleteFailed' => 'Échec de la suppression. Réessayez.',
			'groupCategory.categoryDetailTip' => 'Les groupes de cette catégorie se gèrent depuis la liste des groupes via « Déplacer dans la catégorie »',
			'groupDiscovery.title' => 'Découvrir des groupes',
			'groupDiscovery.searchHint' => 'Rechercher des groupes publics',
			'groupDiscovery.allCategories' => 'Tout',
			'groupDiscovery.sortPopular' => 'Populaires',
			'groupDiscovery.sortNewest' => 'Plus récents',
			'groupDiscovery.emptyTitle' => 'Aucun groupe public pour le moment. Revenez plus tard.',
			'groupDiscovery.searchEmpty' => 'Aucun groupe public correspondant',
			'groupList.attrAll' => 'Tout',
			'groupList.attrOwner' => 'Créés',
			'groupList.attrManager' => 'Gérés',
			'groupList.attrJoin' => 'Rejoints',
			'groupList.refresh' => 'Actualiser',
			'groupSchedule.title' => 'Événements de groupe',
			'groupSchedule.createSchedule' => 'Créer un événement',
			'groupSchedule.scheduleTitle' => 'Titre de l\'événement',
			'groupSchedule.selectDate' => 'Choisir la date',
			'groupSchedule.selectTime' => 'Choisir l\'heure',
			'groupSchedule.location' => 'Lieu',
			'groupSchedule.noSchedule' => 'Aucun événement',
			'groupSchedule.startTime' => 'Début',
			'groupSchedule.endTime' => 'Fin',
			'groupSchedule.participants' => 'Participants',
			'groupSchedule.statusCancelled' => 'Annulé',
			'groupSchedule.statusInProgress' => 'En cours',
			'groupSchedule.statusNotStarted' => 'Pas commencé',
			'groupSchedule.statusEnded' => 'Terminé',
			'groupSchedule.cancelSuccess' => 'Événement annulé',
			'groupSchedule.cancelFailed' => 'Échec de l\'annulation. Réessayez plus tard.',
			'groupSchedule.confirmAttend' => 'Participer',
			'groupSchedule.declineAttend' => 'Refuser',
			'groupSchedule.cancelSchedule' => 'Annuler l\'événement',
			'groupSchedule.scheduleIdMissing' => 'ID de l\'événement manquant, détails indisponibles',
			'groupSchedule.untitledSchedule' => 'Événement sans titre',
			'groupSchedule.cardViewAndAttend' => 'Voir les détails et confirmer',
			'groupSchedule.allParticipants' => ({required Object count}) => 'Tous les participants (${count})',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total} participants',
			'groupSchedule.cardViewDetail' => 'Voir les détails',
			'groupSchedule.collapseParticipants' => 'Réduire',
			'groupSchedule.duration' => ({required Object minutes}) => 'Durée prévue : ${minutes} minutes',
			'groupSchedule.hintToday' => 'Aujourd\'hui',
			'groupSchedule.hintTomorrow' => 'Demain',
			'groupSchedule.organizer' => 'Organisateur',
			'groupSchedule.participantAttending' => 'Participe',
			'groupSchedule.participantDeclined' => 'Refusé',
			'groupSchedule.participantPending' => 'En attente',
			'groupSchedule.remindBefore' => ({required Object minutes}) => 'Rappel ${minutes} minutes avant le début',
			'groupSchedule.sectionLater' => 'Plus tard',
			'groupSchedule.sectionThisWeek' => 'Cette semaine',
			'groupSchedule.sectionToday' => 'Aujourd\'hui',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => 'Commence ${hint} à ${time}',
			'groupTag.title' => 'Étiquettes de groupe',
			'groupTag.addTag' => 'Ajouter une étiquette',
			'groupTag.tagName' => 'Nom de l\'étiquette',
			'groupTag.noTag' => 'Aucune étiquette',
			'groupTag.removeTitle' => 'Supprimer l\'étiquette',
			'groupTag.removeConfirm' => 'Supprimer cette étiquette ?',
			'groupTask.title' => 'Tâches',
			'groupTask.createTask' => 'Créer une tâche',
			'groupTask.editTask' => 'Modifier la tâche',
			'groupTask.taskTitle' => 'Titre de la tâche',
			'groupTask.taskDescription' => 'Description',
			'groupTask.deadline' => 'Échéance',
			'groupTask.noDeadline' => 'Sans échéance',
			'groupTask.noTask' => 'Aucune tâche',
			'groupTask.all' => 'Toutes',
			'groupTask.pending' => 'En cours',
			'groupTask.completed' => 'Terminées',
			'groupTask.taskSubmitted' => 'Tâche soumise',
			'groupTask.submitTask' => 'Soumettre la tâche',
			'groupTask.overdue' => 'En retard',
			'groupTask.daysLeft' => ({required Object days}) => 'Échéance dans ${days} j',
			'groupTask.hoursLeft' => ({required Object hours}) => 'Échéance dans ${hours} h',
			'groupTask.dueSoon' => 'Échéance proche',
			'groupTask.submitFailed' => 'Échec de l\'envoi. Réessayez plus tard.',
			'groupTask.pendingReview' => 'En attente de validation',
			'groupTask.taskIdMissing' => 'ID de tâche manquant, détails indisponibles',
			'groupTask.taskIdMissingSubmit' => 'ID de tâche manquant, envoi impossible',
			'groupTask.publishedAt' => ({required Object time}) => 'Publié ${time}',
			'groupTask.completedAt' => ({required Object time}) => 'Terminé ${time}',
			'groupVote.title' => 'Sondage de groupe',
			'groupVote.createVote' => 'Créer un sondage',
			'groupVote.voteTitle' => 'Titre du sondage',
			'groupVote.noVote' => 'Aucun sondage',
			'groupVote.voteEnded' => 'Sondage terminé',
			'groupVote.totalVotes' => ({required Object count}) => '${count} votes au total',
			'groupVote.voteSuccess' => 'Vote enregistré',
			'groupVote.cancelVoteSuccess' => 'Vote retiré',
			'groupVote.eachOptionPerLine' => 'Une option par ligne',
			'groupVote.statusInProgress' => 'En cours',
			'groupVote.updateVote' => 'Modifier le sondage',
			'groupVote.cancelMyVote' => 'Retirer mon vote',
			'groupVote.voteIdMissing' => 'ID du sondage manquant, détails indisponibles',
			'groupVote.participantCount' => ({required Object count}) => 'Participants : ${count}',
			'groupVote.singleChoice' => 'Choix unique',
			'groupVote.multipleChoice' => 'Choix multiple',
			'groupVote.endVote' => 'Clôturer le vote',
			'groupVote.alreadyVoted' => 'Voté',
			'groupVote.selectedCount' => ({required Object count}) => '${count} sélectionnés',
			'groupVote.voteCount' => ({required Object count}) => '${count} voix',
			'main.totalAssets' => 'Actifs totaux',
			'main.album' => 'Album photo',
			'main.appSize' => 'Taille de l\'application',
			'main.arSa' => 'Arabe (Arabie saoudite)',
			'main.audio' => 'Son',
			'main.barcodeFound' => 'Code-barres trouvé !',
			'main.botQianFan' => 'Robot Qianfan',
			'main.liveRoomWhipLabel' => 'URL d\'émission WHIP',
			'main.liveRoomWhepLabel' => 'URL de réception WHEP',
			'main.cache' => 'Mémoire cache',
			'main.camera' => 'Appareil photo',
			'main.changeParam' => ({required Object param}) => 'Modifier ${param}',
			'main.chooseFromAlbum' => 'Choisir depuis l\'album',
			'main.clean' => 'Nettoyer',
			'main.codeSentToParam' => ({required Object param}) => 'Le code de vérification a été envoyé à ${param}.',
			'main.collected' => 'Ajouté aux favoris',
			'main.completed' => 'Terminé',
			'main.copied' => 'Copié',
			'main.darkModel' => 'Mode sombre',
			'main.deDd' => 'Allemand (Allemagne)',
			'main.disable' => 'Désactiver',
			'main.enUs' => 'Anglais (États-Unis)',
			'main.enable' => 'Activer',
			'main.expired' => 'Expiré',
			'main.e2eeCollectRotating' => 'Rotation des clés en cours, veuillez réessayer plus tard',
			'main.e2eeCollectUnsupported' => 'Le serveur ne prend pas encore en charge les favoris chiffrés de bout en bout, veuillez mettre à jour le serveur',
			'main.favorites' => 'Favoris',
			'main.female' => 'Femme',
			'main.followSystem' => 'Suivre le système',
			'main.frFr' => 'Français (France)',
			'main.from' => 'De',
			'main.good' => 'Très bien',
			'main.hangup' => 'Raccrocher',
			'main.iAm' => 'Je suis',
			'main.itIt' => 'Italien (Italie)',
			'main.jaJp' => 'Japonais (Japon)',
			'main.keepSecret' => 'Confidentiel',
			'main.lastActiveTime' => 'Dernière activité',
			'main.lastSeenHide' => 'Masquer le statut en ligne',
			'main.lastSeenNever' => 'Jamais connecté',
			'main.lastSeenWeeksAgo' => ({required Object param}) => 'Connecté il y a ${param} semaines.',
			'main.lastSeenExactTime' => ({required Object param}) => 'Dernière connexion : ${param}.',
			'main.licenseAgreement' => '« Accord de licence et de service »',
			'main.loudspeaker' => 'Haut-parleur',
			'main.makeYourselfInvisible' => 'Rendre invisible',
			'main.makeYourselfVisible' => 'Rendre visible',
			'main.male' => 'Homme',
			'main.manage' => 'Gérer',
			'main.markStar' => 'Favori',
			'main.multiSelect' => 'Sélection multiple',
			'main.myFavorites' => 'Mes favoris',
			'main.myLive' => 'Mon direct',
			'main.name' => 'Nom',
			'main.numUnit' => ({required Object param}) => '${param} unités',
			'main.openInBrowser' => 'Ouvrir dans le navigateur',
			'main.or' => 'Ou',
			'main.otherParty' => 'Votre interlocuteur',
			'main.packageSize' => 'Taille du paquet',
			'main.peerHasHungUp' => 'Votre interlocuteur a raccroché.',
			'main.play' => 'Lire',
			'main.pleaseInputParam' => ({required Object param}) => 'Entrez ${param}',
			'main.pleaseSelect' => 'Sélectionnez',
			'main.quote' => 'Citer',
			'main.recentlyUsed' => 'Récemment utilisé',
			'main.releaseEnd' => 'Relâcher pour terminer',
			'main.memberDetail' => 'Détails du membre',
			'main.replied' => 'Répondu',
			'main.ringing' => 'Sonnerie...',
			'main.ruRu' => 'Russe (Russie)',
			'main.selectedCount' => ({required Object count}) => 'Sélectionné (${count})',
			'main.selected' => 'Sélectionné',
			'main.sent' => 'Envoyé',
			'main.sentByMe' => 'Envoyé par moi',
			'main.setParam' => ({required Object param}) => 'Définir ${param}',
			'main.setting' => 'Paramètres',
			'main.siginQ' => 'Vous avez déjà un compte ?',
			'main.source' => 'Source',
			'main.speakingTooShort' => 'Durée d\'enregistrement trop courte.',
			'main.speed' => 'Vitesse',
			'main.stillNeeded' => 'Encore besoin de',
			'main.storageSpace' => 'Espace de stockage',
			'main.text' => 'Texte',
			'main.thisWeek' => 'Cette semaine',
			'main.titleMine' => 'Moi',
			'main.tooBad' => 'Trop mauvais',
			'main.tryAgainQ' => 'Voulez-vous réessayer ?',
			'main.type' => 'Type',
			'main.unanswered' => 'Sans réponse',
			'main.unnamed' => 'Sans nom',
			'main.usedSpace' => 'Espace utilisé',
			'main.you' => 'Vous',
			'main.zhCn' => 'Chinois simplifié',
			'main.zhHant' => 'Chinois traditionnel',
			'main.bound' => 'Lié',
			'main.correct' => 'Correcte',
			'main.pendingInput' => 'En attente de saisie',
			'main.lengthCheck' => 'Vérification de la longueur',
			'main.bugReport' => 'Rapport d\'erreur',
			'main.deleting' => 'Suppression en cours...',
			'main.publish' => 'Publier',
			'main.privacyPolicy' => 'Politique de confidentialité',
			'main.termsOfService' => 'Conditions d\'utilisation',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'Par défaut du système',
			'main.gradientBlue' => 'Dégradé bleu',
			'main.gradientPurple' => 'Dégradé violet',
			'main.copiedToClipboard' => 'Copié dans le presse-papiers.',
			'main.destroyTime' => 'Délai de destruction',
			'main.previewEffect' => 'Effet de prévisualisation',
			'main.thisIsTitleText' => 'Ceci est un texte de titre',
			'main.thisIsAuxiliaryText' => 'Ceci est un texte auxiliaire',
			'main.toBeCompleted' => 'À compléter',
			'main.availableCount' => 'Disponible',
			'main.mostUsed' => 'Les plus utilisés',
			'main.school' => 'École',
			'main.hobbiesAndInterests' => 'Loisirs et intérêts',
			'main.interests' => 'Centres d\'intérêt',
			'main.selectFromAlbum' => 'Sélectionner depuis l\'album',
			'main.volumeUp' => 'Augmenter le volume',
			'main.volumeDown' => 'Baisser le volume',
			'main.fastRewind' => ({required Object seconds}) => 'Retour rapide de ${seconds} secondes',
			'main.pleaseTryAgain' => 'Réessayez.',
			'main.secret' => 'Confidentiel',
			'main.takePhoto' => 'Prendre une photo',
			'main.deletingInProgressPleaseWait' => 'Suppression en cours. Veuillez patienter...',
			'main.collecting' => 'Ajout aux favoris...',
			'main.user' => 'Utilisateur',
			'main.recommended' => 'Recommandé',
			'main.larger' => 'Plus grand',
			'main.fillIn' => 'Remplir',
			'main.msgProtectedByComplianceKey' => 'Message protégé par clé de conformité',
			'main.inviterLabel' => ({required Object uid}) => 'Invité par : ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => 'Invité : ${uid}',
			'main.mySentTab' => 'Envoyées',
			'main.reject' => 'Refuser',
			'main.myOrders' => 'Commandes',
			'main.purchaseUnlockHint' => 'Après achat, accédez à l\'historique et aux nouveautés du canal.',
			'main.payingDots' => 'Paiement...',
			'main.purchaseAndUnlock' => 'Acheter et déverrouiller',
			'main.orderDetail' => 'Détails de la commande',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => 'Montant : ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => 'Prix : ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'Gestion des clés E2EE',
			'main.e2eeRecoveryMethods' => 'Méthodes de restauration',
			'main.e2eeDangerousOps' => 'Actions sensibles',
			'main.e2eeKeyIdLabel' => 'ID de clé',
			'main.e2eeWarnIrreversible' => '• Action irréversible',
			'main.e2eeWarnNeedRestoreOrNew' => '• Restaurer depuis une sauvegarde ou générer une nouvelle clé',
			'main.gotIt' => 'Compris',
			'main.webQRLoggingIn' => 'Connexion...',
			'main.webQRExpired' => 'QR code expiré',
			'main.webQRRefresh' => 'Actualiser le QR code',
			'main.webSwitchToQR' => 'Connexion par QR code',
			'main.e2eeErrDefault' => 'Échec E2EE, message non envoyé',
			'main.e2eeErrPeerDeviceNotReady' => 'L\'installation de sécurité n\'est pas terminée sur l\'appareil de certains membres, message non envoyé ; réessayez plus tard',
			'main.liveRoomTitleLabel' => 'Titre du live',
			'main.liveRoomTitleHint' => 'Titre du live',
			'main.lightModel' => 'Mode clair',
			'main.complianceKeyInfoAlgorithm' => 'Algorithme',
			'main.complianceKeyInfoChangedWarning' => '⚠️ La clé publique de conformité fournie par le serveur ne correspond pas à l\'épinglage local ! Si cette rotation n\'est pas voulue par l\'administrateur, contactez-le immédiatement et cessez d\'envoyer des messages chiffrés.',
			'main.complianceKeyInfoFetchedAt' => 'Récupérée le',
			'main.complianceKeyInfoFingerprint' => 'Empreinte de la clé publique',
			'main.complianceKeyInfoHint' => 'La clé d\'audit de conformité sert au double chiffrement du mode compliance_e2ee. Si l\'empreinte ci-dessus diffère de celle publiée par l\'administrateur, le serveur a peut-être été altéré.',
			'main.complianceKeyInfoKeyId' => 'ID de la clé',
			'main.complianceKeyInfoLocalPin' => 'Épinglage local (TOFU)',
			'main.complianceKeyInfoPinnedAt' => 'Épinglée le',
			'main.complianceKeyInfoPinnedNone' => 'Pas encore épinglée (épinglage automatique lors de la prochaine récupération)',
			'main.complianceKeyInfoRefreshFailed' => 'Échec de la récupération. Vérifiez le réseau et réessayez',
			'main.complianceKeyInfoServerKey' => 'Clé publique fournie par le serveur',
			'main.complianceKeyInfoTitle' => 'Clé d\'audit de conformité',
			'main.e2eeErrComplianceChanged' => 'La clé d\'audit de conformité a changé, message non envoyé. Confirmez la rotation puis réessayez',
			'main.e2eeErrComplianceUnavailable' => 'Clé de conformité momentanément indisponible, message non envoyé. Réessayez plus tard',
			'main.e2eeErrComplianceExpired' => 'La clé de conformité a expiré, veuillez contacter l\'administrateur',
			'main.complianceKeyRotationConfirmed' => 'Rotation de la clé de conformité confirmée, le message peut être renvoyé',
			'main.complianceKeyRotationNoPending' => 'Aucun changement de clé en attente de confirmation',
			'main.e2eeErrDeviceNotReady' => 'L\'initialisation de sécurité de cet appareil n\'est pas terminée. Déconnectez-vous, reconnectez-vous puis réessayez',
			'main.e2eeErrProtocolMismatch' => 'Configuration du protocole de chiffrement anormale. Mettez à jour l\'application puis réessayez',
			'main.e2eeErrPeerSuiteUnsupported' => 'L\'appareil du destinataire ne prend pas en charge la suite de chiffrement requise, message non envoyé. Demandez-lui de mettre à jour l\'application puis réessayez',
			'main.e2eeErrSessionExportFailed' => 'Échec de la génération de la clé de session de groupe. Réessayez plus tard',
			'main.safetyNumberCopied' => 'Copié',
			'main.safetyNumberCopy' => 'Copier',
			'main.safetyNumberHint' => 'Comparez le code de sécurité avec votre correspondant en personne ou par téléphone. S\'il correspond, vos communications ne sont pas interceptées par un intermédiaire ; dans le cas contraire, arrêtez immédiatement la conversation et vérifiez son identité par un autre canal. L\'état de vérification n\'est conservé que sur cet appareil.',
			'main.safetyNumberMarkVerified' => 'Marquer comme vérifié',
			'main.safetyNumberMarkedVerified' => 'Marqué comme vérifié',
			'main.safetyNumberNoDevices' => 'Votre correspondant n\'a pas encore activé le chiffrement de bout en bout',
			'main.safetyNumberPeerDevice' => 'Appareil du correspondant',
			'main.safetyNumberReportRejected' => 'Le serveur a rejeté cet événement de vérification (signature ou horodatage incorrect) ; non marqué',
			'main.safetyNumberReportUnavailable' => 'Informations d\'appareil indisponibles ; non signalé',
			'main.safetyNumberVerified' => '✓ Vérifié',
			'main.safetyNumberNotVerified' => 'Non vérifié',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} appareil(s)',
			'main.safetyNumberReporting' => 'Envoi du résultat de vérification...',
			'main.safetyNumberTitle' => 'Vérification du code de sécurité',
			'main.safetyNumberVerifyFailed' => 'Échec de la récupération du code de sécurité. Réessayez plus tard',
			'main.complianceKeyNotConfigured' => 'Aucune clé d\'audit de conformité configurée pour ce déploiement',
			'main.mineContent' => 'Mes contenus',
			'main.mineCommonEntries' => 'Accès rapide',
			'main.mineManagementSupport' => 'Gestion et assistance',
			'main.mineSettingsSupport' => 'Réglages et assistance',
			'main.mineStorageUsage' => 'Gérer le stockage',
			'mention.mentionAll' => 'Tout le monde',
			'mention.mentionAllHint' => 'Notifier tous les membres du groupe',
			'mention.noMatchedMember' => 'Aucun membre correspondant',
			'mention.title' => '@Mentions',
			'mention.noMention' => 'Aucune @mention',
			'mention.allRead' => 'Tout marquer lu',
			'mention.mentionAllDenied' => 'Seuls les administrateurs peuvent @tout',
			'mention.navInfoMissing' => 'Position du message manquante, navigation impossible',
			'mention.pickButtonTooltip' => 'Mentionner un membre',
			'momentFriendPicker.confirm' => 'Terminé',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => 'Terminé (${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '${count} sélectionnés',
			'momentFriendPicker.emptyFriends' => 'Aucun ami',
			'momentFriendPicker.tagLoadFailed' => 'Échec du chargement des étiquettes',
			'momentFriendPicker.searchHint' => 'Rechercher un ami',
			'momentNotify.title' => 'Interactions',
			'momentNotify.emptyTitle' => 'Aucune nouvelle notification',
			'momentNotify.emptyHint' => 'Les « J\'aime » et commentaires de vos amis s\'affichent ici',
			'momentNotify.actionLike' => 'a aimé votre moment',
			'momentNotify.actionComment' => 'a commenté',
			'momentNotify.markAllRead' => 'Tout marquer lu',
			'momentNotify.clearAll' => 'Tout effacer',
			'momentNotify.clearConfirmTitle' => 'Effacer toutes les notifications ?',
			'momentNotify.clearConfirmMessage' => 'Action irréversible',
			'momentNotify.confirm' => 'OK',
			'momentNotify.cancel' => 'Annuler',
			'momentNotify.delete' => 'Supprimer',
			'momentNotify.loadFailed' => 'Échec du chargement. Réessayez plus tard.',
			'organization.common.moreActions' => 'Plus d\'actions',
			'organization.common.rename' => 'Renommer',
			'organization.common.close' => 'Fermer',
			'organization.common.reload' => 'Recharger',
			'organization.common.createFailed' => 'Échec de la création',
			'organization.common.addFailed' => 'Échec de l\'ajout',
			'organization.common.confirmArchive' => 'Confirmer l\'archivage',
			'organization.common.forbidden403' => 'Vous n\'êtes pas autorisé à effectuer cette action (403)',
			'organization.common.noMembers' => 'Aucun membre pour l\'instant',
			'organization.common.targetUidHint' => 'UID de l\'utilisateur cible (nombre)',
			'organization.common.uidMustBePositive' => 'L\'UID utilisateur doit être un entier positif',
			'organization.common.loading' => 'Chargement…',
			'organization.common.loadMore' => 'Charger plus',
			'organization.common.orgStatusPending' => 'En cours d\'examen',
			'organization.common.orgStatusRejected' => 'Examen non validé',
			'organization.home.createOrg' => 'Créer une organisation',
			'organization.home.orgNameLabel' => 'Nom de l\'organisation (1-200 caractères)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => 'Échec de la création : ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => 'Envoyé. En attente de validation par l\'équipe des opérations ; l\'entreprise pourra être utilisée normalement une fois validée',
			'organization.home.tabOrg' => 'Organisations',
			'organization.home.myInvitations' => 'Mes invitations',
			'organization.home.emptyHint' => 'Vous n\'avez encore rejoint aucune organisation\nTirez vers le bas pour actualiser ou créez-en une en haut à droite',
			'organization.detail.leaveOrg' => 'Quitter l’organisation',
			'organization.detail.leaveOrgBody' => 'Vous perdrez l’accès à l’annuaire, aux groupes, aux canaux et aux fichiers. Les fichiers restent conservés. Une invitation est nécessaire pour revenir.',
			'organization.detail.leaveFailed' => 'Impossible de quitter',
			'organization.detail.leaveOwnerHint' => 'Transférez la propriété de l’organisation avant de quitter',
			'organization.detail.leaveCleanupFailed' => 'Vous avez quitté, mais les préférences locales n’ont pas pu être effacées. Redémarrez et vérifiez votre espace',
			'organization.detail.title' => 'Détails de l\'organisation',
			'organization.detail.notFound' => 'Organisation introuvable',
			'organization.detail.archiveOrg' => 'Archiver l\'organisation',
			'organization.detail.archiveConfirmBody' => 'Une fois archivée, l\'organisation passe en lecture seule ; toutes les écritures sont rejetées (fail-closed), seule la restauration (restore) peut la déverrouiller. Les membres et les données ne sont pas supprimés.',
			'organization.detail.restoreOrg' => 'Restaurer l\'organisation',
			'organization.detail.restoreConfirmBody' => 'Après restauration, l\'organisation revient à l\'état active et les écritures sont de nouveau ouvertes.',
			'organization.detail.confirmRestore' => 'Confirmer la restauration',
			'organization.detail.restoreFailed' => 'Échec de la restauration',
			'organization.detail.archiveFailed' => 'Échec de l\'archivage',
			'organization.detail.renameOrgTitle' => 'Renommer l\'organisation',
			'organization.detail.renameOrgLabel' => 'Nom de l\'organisation (1-200 caractères)',
			'organization.detail.renameAction' => 'Renommer',
			'organization.detail.renameFailed' => 'Échec du renommage',
			'organization.detail.deletionPreflight' => 'Précontrôle de suppression de compte',
			'organization.detail.deletionPreflightDesc' => 'Voir quels domaines dépendants bloquent la suppression de ce compte',
			'organization.detail.observedAt' => ({required Object ts}) => 'Observé à : ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => 'Domaines dépendants couverts : ${domains}',
			'organization.detail.noBlockers' => 'Aucun blocage',
			'organization.detail.blockers' => 'Blocages :',
			'organization.detail.factUnavailable' => 'Faits des domaines dépendants indisponibles, précontrôle de suppression refusé (fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => 'Échec du précontrôle : ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => 'Mon rôle : ${role} · Statut : ${status}',
			'organization.detail.archivedBadge' => 'Organisation archivée (lecture seule)',
			'organization.detail.archivedHint' => 'Toutes les écritures sont refusées pendant l\'archivage ; seule la restauration est disponible',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'Workspace par défaut : ${id}',
			'organization.detail.defaultWsUnset' => 'Workspace par défaut : non défini',
			'organization.detail.defaultWsNote' => 'Simple fait de pointage ; ne représente aucune appartenance à un workspace',
			'organization.detail.memberList' => 'Membres',
			'organization.detail.memberListRestricted' => 'Membres (visible par owner/admin uniquement)',
			'organization.detail.invitationManage' => 'Gestion des invitations',
			'organization.detail.invitationManageRestricted' => 'Gestion des invitations (owner/admin uniquement)',
			'organization.detail.deptEntry' => 'Annuaire des départements',
			'organization.detail.deptEntryRestricted' => 'Annuaire des départements (gestion réservée aux rôles autorisés)',
			'organization.detail.more' => 'Plus',
			'organization.detail.archiveEntrySubtitle' => 'Passe en lecture seule ; restaurable à tout moment',
			'organization.detail.restoreEntrySubtitle' => 'Retour à l\'état active',
			'organization.members.title' => 'Membres',
			'organization.members.loadMoreFailed' => ({required Object err}) => 'Échec du chargement : ${err}',
			'organization.members.changeRole' => 'Changer le rôle',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => 'Le rôle de « ${name} » passera de ${from} à ${to}.',
			'organization.members.confirmChange' => 'Confirmer le changement',
			'organization.members.changeRoleFailed' => 'Échec du changement de rôle',
			'organization.members.removeMember' => 'Retirer le membre',
			'organization.members.removeMemberBody' => ({required Object name}) => '« ${name} » sera retiré de cette organisation. Son compte ne sera pas supprimé.',
			'organization.members.confirmRemove' => 'Confirmer le retrait',
			'organization.members.removeFailed' => 'Échec du retrait',
			'organization.members.transferOwner' => 'Transférer la propriété',
			'organization.members.transferOwnerBody' => ({required Object name}) => 'Une organisation n\'a qu\'un seul owner (C04) : confirmez le transfert de la propriété à « ${name} ».\nVous serez rétrogradé au rang d\'admin/membre normal. Cette action affecte directement le contrôle de l\'organisation.',
			'organization.members.confirmTransfer' => 'Confirmer le transfert',
			'organization.members.transferFailed' => 'Échec du transfert',
			'organization.members.demoteToMember' => 'Rétrograder en membre',
			'organization.members.promoteToAdmin' => 'Promouvoir en admin',
			'organization.members.transferOwnerTo' => ({required Object name}) => 'Transférer la propriété à « ${name} »',
			'organization.members.ownerCannotChangeHere' => 'L\'owner ne se change pas ici ; utilisez « Transférer la propriété »',
			'organization.members.viewDetail' => 'Voir le profil',
			'organization.members.suspendMember' => 'Suspendre le membre',
			'organization.members.suspendBody' => ({required Object name}) => 'Suspendre l\'accès de ${name} à cette organisation (immédiat ; compte personnel et autres organisations non concernés). Réversible à tout moment.',
			'organization.members.confirmSuspend' => 'Confirmer la suspension',
			'organization.members.suspendFailed' => 'Échec de la suspension',
			'organization.members.restoreMember' => 'Rétablir le membre',
			'organization.members.restoreBody' => ({required Object name}) => 'Rétablir l\'accès de ${name} à cette organisation.',
			'organization.members.confirmRestoreMember' => 'Confirmer le rétablissement',
			'organization.members.restoreFailed' => 'Échec du rétablissement',
			'organization.members.offboardMember' => 'Sortie (définitif)',
			'organization.members.offboardBody' => ({required Object name}) => '${name} quittera cette organisation : removed est un état final irréversible ; toute réintégration nécessite une nouvelle invitation.',
			'organization.members.confirmOffboard' => 'Confirmer la sortie',
			'organization.members.offboardFailed' => 'Échec de la sortie',
			'organization.members.empty' => 'Aucun membre',
			'organization.invitations.inviteMember' => 'Inviter un membre',
			'organization.invitations.invitationCreated' => 'Invitation créée',
			'organization.invitations.tokenOnceNotice' => 'Le jeton de réception (token) ne s\'affiche qu\'une seule fois ; copiez-le immédiatement et transmettez-le hors bande :',
			'organization.invitations.tokenCopied' => 'Jeton copié',
			'organization.invitations.copyToken' => 'Copier le jeton',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => 'Échec de l\'invitation : ${msg} (${code})',
			'organization.invitations.acceptTitle' => 'Accepter l\'invitation',
			'organization.invitations.acceptBody' => ({required Object orgId}) => 'En acceptant, vous rejoindrez l\'organisation ${orgId}.\nL\'invitation est à usage unique ; l\'appartenance fait foi côté serveur.',
			'organization.invitations.confirmAccept' => 'Accepter',
			'organization.invitations.acceptFailed' => 'Échec de l\'acceptation',
			'organization.invitations.rejectTitle' => 'Refuser l\'invitation',
			'organization.invitations.rejectBody' => 'Une fois refusée, l\'invitation entre dans un état final et ne peut plus être acceptée.',
			'organization.invitations.confirmReject' => 'Confirmer le refus',
			'organization.invitations.rejectFailed' => 'Échec du refus',
			'organization.invitations.revokeTitle' => 'Révoquer l\'invitation',
			'organization.invitations.revokeBody' => 'Une fois révoquée, l\'invitation entre dans un état final et l\'utilisateur cible ne pourra plus l\'accepter avec le jeton.',
			'organization.invitations.confirmRevoke' => 'Confirmer la révocation',
			'organization.invitations.revokeFailed' => 'Échec de la révocation',
			'organization.invitations.myInvitations' => 'Mes invitations',
			'organization.invitations.manageInvitations' => 'Gestion des invitations',
			'organization.invitations.createInvitation' => 'Créer une invitation',
			'organization.invitations.empty' => 'Aucune invitation',
			'organization.invitations.emptyRecord' => 'Aucun enregistrement d\'invitation',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => 'Organisation ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => 'Invitation ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => 'Cible ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => 'Touchez une invitation pour l\'accepter directement — aucun jeton requis ;\naprès acceptation, l\'appartenance fait foi côté serveur.',
			'organization.invitations.revokeAction' => 'Révoquer',
			'organization.invitations.acceptAction' => 'Accepter l\'invitation',
			'organization.invitations.rejectAction' => 'Refuser',
			'organization.departments.title' => 'Gestion des services',
			'organization.departments.statusLine' => ({required Object status}) => 'Statut : ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'Membre ${userId}',
			'organization.departments.viewForbiddenDetail' => 'Accès à ce département refusé (membres actifs de cette organisation uniquement)',
			'organization.departments.viewForbidden' => 'Accès refusé (membres actifs de cette organisation uniquement)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => 'Échec du chargement du département : ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => 'Échec du chargement du département : ${err}',
			'organization.departments.createSubHere' => 'Créer un sous-département ici',
			'organization.departments.movePickParent' => 'Déplacer (choisir un nouveau parent)',
			'organization.departments.addMemberByUid' => 'Ajouter un membre (par UID)',
			'organization.departments.archiveDept' => 'Archiver le département',
			'organization.departments.createRootDept' => 'Créer un département racine',
			'organization.departments.deptNameLabel' => 'Nom du département',
			'organization.departments.createUnder' => ({required Object parent}) => 'Créer sous « ${parent} »',
			'organization.departments.renameDept' => 'Renommer le département',
			'organization.departments.newNameLabel' => 'Nouveau nom',
			'organization.departments.renameFailed' => 'Échec du renommage',
			'organization.departments.moveDept' => 'Déplacer le département',
			'organization.departments.rootLevel' => 'Racine de l’organisation',
			'organization.departments.moveFailed' => 'Échec du déplacement',
			'organization.departments.addDeptMember' => 'Ajouter un membre au département',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => 'Après archivage de « ${name} », le département passe en lecture seule (les appartenances sont conservées).',
			'organization.departments.archiveFailed' => 'Échec de l\'archivage',
			'organization.departments.emptyWithHint' => 'Aucun département — créez-en un en haut à droite',
			'organization.departments.empty' => 'Aucun département',
			'organization.departments.emptySubtitle' => 'Modèle multi-appartenance : un même membre peut appartenir à plusieurs départements ; les membres d\'un département doivent d\'abord être membres de cette organisation.',
			'organization.departments.casConflictHint' => 'Le département a été modifié simultanément ; l\'arborescence la plus récente a été rechargée, veuillez réessayer.',
			'organization.departments.expandNode' => ({required Object name}) => 'Déplier "${name}"',
			'organization.departments.collapseNode' => ({required Object name}) => 'Replier "${name}"',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'Retirer le membre ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'Le membre ${userId} sera retiré de "${name}". Son adhésion à l\'organisation et ses rôles dans les autres départements ne sont pas affectés (modèle multi-appartenance).',
			'organization.departments.removeMemberFailed' => 'Échec du retrait du membre du département',
			'organization.departments.confirmRemoveMember' => 'Confirmer le retrait',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => 'Définir ${userId} comme admin du département',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => 'Retirer le rôle d\'admin de département à ${userId}',
			'organization.departments.setAdminFailed' => 'Échec de la définition de l\'admin du département',
			'organization.departments.memberGovernActions' => 'Actions de gouvernance des membres',
			'organization.picker.title' => 'Changer d\'entreprise',
			'organization.picker.switchEnterprise' => 'Changer d\'entreprise',
			'organization.picker.switchFailed' => 'Échec du changement',
			'organization.picker.switchFailedRecovered' => 'Échec du changement ; sélection précédente restaurée',
			'organization.picker.noneSelected' => 'Aucune entreprise sélectionnée',
			'organization.picker.emptyHint' => 'Vous n\'avez encore rejoint aucune entreprise.\nTouchez « Rejoindre une entreprise » ci-dessous et saisissez le code d\'invitation',
			'organization.picker.joinEnterprise' => 'Rejoindre une entreprise',
			'organization.picker.joinOrgIdLabel' => 'ID de l\'entreprise',
			'organization.picker.joinOrgIdHint' => 'Fourni par un administrateur de l\'entreprise (ID numérique)',
			'organization.picker.joinOrgIdInvalid' => 'Saisissez un ID d\'entreprise valide (numérique)',
			'organization.picker.joinCodeLabel' => 'Code d\'invitation de l\'entreprise',
			'organization.picker.joinSubmit' => 'Rejoindre',
			'organization.picker.joinInvalidCode' => 'Le code d\'invitation de l\'entreprise est invalide ou révoqué',
			'organization.picker.joinExpiredCode' => 'Le code d\'invitation de l\'entreprise a expiré',
			'organization.picker.joinFailed' => ({required Object msg}) => 'Échec de l\'adhésion : ${msg}',
			'organization.picker.joinScanQr' => 'Rejoindre par QR code',
			'organization.picker.joinCodeOnlyHint' => 'Saisir le code d\'invitation à 8 caractères',
			'organization.picker.joinConfirmTitle' => 'Confirmer l\'adhésion',
			'organization.picker.joinConfirmWith' => ({required Object name}) => 'Vous allez rejoindre « ${name} »',
			'organization.picker.joinConfirmWithRole' => ({required Object name, required Object role}) => 'Rejoindre « ${name} » en tant que ${role} ?',
			'organization.picker.joinRoleMember' => 'Membre standard',
			'organization.picker.joinRoleAdmin' => 'Admin',
			'organization.picker.joinConfirmSubmit' => 'Confirmer',
			'organization.picker.joinBack' => 'Retour',
			'organization.picker.joinQrHint' => 'Visez le QR code d\'invitation d\'entreprise',
			'organization.picker.joinQrInvalid' => 'QR code d\'invitation d\'entreprise invalide',
			'organization.inviteColleagues.title' => 'Inviter des collègues',
			'organization.inviteColleagues.tabInvite' => 'Inviter',
			'organization.inviteColleagues.tabPossible' => 'Collègues possibles',
			'organization.inviteColleagues.wechatInvite' => 'Inviter via WeChat',
			'organization.inviteColleagues.wechatInviteHint' => 'Envoyez le code d\'invitation à vos amis WeChat ; ils rejoignent via imboy',
			'organization.inviteColleagues.faceToFace' => 'Inviter en personne',
			'organization.inviteColleagues.faceToFaceHint' => 'Scannez le QR code ou saisissez le code d\'invitation',
			'organization.inviteColleagues.fromWechatGroup' => 'Ajouter depuis des groupes WeChat',
			'organization.inviteColleagues.fromWechatGroupHint' => 'Partagez le code d\'invitation dans un groupe WeChat',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] vous invite à rejoindre imboy\nCode d\'invitation : ${code} (valable 7 jours)\nRejoindre via le lien : ${inviteUrl}\nOuvrez l\'app imboy et saisissez le code dans Annuaire > Rejoindre l\'organisation',
			'organization.inviteColleagues.shareToWechat' => 'Partager l\'invitation sur WeChat',
			'organization.inviteColleagues.copyInviteCode' => 'Copier le code d\'invitation',
			'organization.inviteColleagues.codeValidityHint' => 'Le code d\'invitation est valable 7 jours ; le régénérer invalide immédiatement l\'ancien',
			'organization.inviteColleagues.possibleLoadFailed' => 'Échec du chargement des collègues possibles, veuillez réessayer',
			'organization.inviteColleagues.revokeFailed' => 'Échec de la révocation, veuillez réessayer plus tard',
			'organization.inviteColleagues.guideCodeMissing' => 'Aucun code d\'invitation actif ; demandez d\'abord à un administrateur d\'en générer un',
			'organization.inviteColleagues.possibleEmptyCta' => 'Inviter des collègues',
			'organization.inviteColleagues.codeLoadFailed' => 'Échec du chargement du code d\'invitation, veuillez réessayer',
			'organization.inviteColleagues.codeMissingHint' => 'Aucun code d\'invitation actif ; générez-en un pour partager',
			'organization.inviteColleagues.generateCode' => 'Générer un code',
			'organization.inviteColleagues.generateForbidden' => 'Seuls les administrateurs peuvent générer le code d\'invitation',
			'organization.inviteColleagues.possibleEmpty' => 'Aucun collègue en attente',
			'organization.inviteColleagues.possibleEmptyHint' => 'Invitez vos collègues à rejoindre',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => 'Invité par ${name}',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => 'Invité le ${time}',
			'organization.inviteColleagues.revoke' => 'Révoquer',
			'organization.inviteColleagues.revokeTitle' => 'Révoquer l\'invitation',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => 'Révoquer l\'invitation de "${name}" ?',
			'organization.inviteColleagues.revoked' => 'Invitation révoquée',
			'organization.inviteColleagues.groupStep1' => 'Partagez le code d\'invitation dans votre groupe WeChat',
			'organization.inviteColleagues.groupStep2' => 'Les collègues copient le code et ouvrent l\'app imboy',
			'organization.inviteColleagues.groupStep3' => 'Saisissez le code dans Annuaire > Rejoindre l\'organisation',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => 'Code d\'invitation : ${code}',
			'organization.inviteQr.orgQrcode' => 'QR code de l\'entreprise',
			'organization.inviteQr.title' => 'Inviter des membres',
			'organization.inviteQr.entryHint' => 'Montrez le QR code ou partagez le code ; l\'autre personne rejoint en scannant ou en saisissant',
			'organization.inviteQr.scanHint' => 'L\'autre personne scanne ce code avec le scanner imboy pour rejoindre l\'entreprise',
			'organization.inviteQr.codeLabel' => 'Code d\'invitation d\'entreprise',
			'organization.inviteQr.expiresWith' => ({required Object date}) => 'Valide jusqu\'au ${date}',
			'organization.inviteQr.generate' => 'Générer un code d\'invitation',
			'organization.inviteQr.generateFirst' => 'Aucun code actif. Un code généré est valable 7 jours ; l\'autre personne peut rejoindre en le scannant ou en le saisissant.',
			'organization.inviteQr.regenerate' => 'Régénérer',
			'organization.inviteQr.regenerateTitle' => 'Régénérer le code d\'invitation ?',
			'organization.inviteQr.regenerateBody' => 'Le code actuel sera révoqué immédiatement ; les QR codes et codes déjà partagés cesseront de fonctionner.',
			'organization.inviteQr.generateFailed' => 'Échec de la génération, réessayez plus tard',
			'organization.inviteQr.loadFailed' => 'Échec du chargement du code d\'invitation',
			'organization.inviteQr.notAdmin' => 'Seuls le propriétaire/admin de l\'entreprise peuvent gérer les codes d\'invitation',
			'organization.inviteQr.copyCode' => 'Copier le code',
			'organization.inviteQr.copied' => 'Code d\'invitation copié',
			'organization.inviteQr.inviteDisabledPending' => 'L\'entreprise est en attente d\'examen ; les membres pourront être invités une fois celle-ci validée',
			'organization.directory.currentMembersSection' => 'Membres de ce niveau',
			'organization.directory.structureSection' => 'Structure organisationnelle',
			'organization.directory.title' => 'Annuaire',
			'organization.directory.deptSection' => 'Départements',
			'organization.directory.allMembersSection' => 'Tous les membres',
			'organization.directory.membersRestricted' => 'La liste complète des membres n\'est visible que par les administrateurs de l\'entreprise ; ouvrez un département pour voir ses membres.',
			'organization.directory.imProfileEntry' => 'Voir le profil IM',
			'organization.directory.myDepartmentsSection' => 'Mes services',
			'organization.directory.membersSection' => 'Membres',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} membres',
			'organization.directory.searchHint' => 'Rechercher des services ou des membres',
			'organization.directory.emptyDepartments' => 'Aucun sous-service',
			'organization.directory.emptyMembers' => 'Aucun membre',
			'organization.directory.emptySearch' => 'Aucun résultat',
			'organization.directory.switchVerifyFailed' => 'Organisation cible indisponible ou vous n’en êtes plus membre',
			'organization.directory.switchShellFailed' => 'Échec du chargement des espaces de la nouvelle organisation',
			'organization.directory.inviteColleaguesRow' => 'Inviter des collègues...',
			'organization.directory.memberTotal' => ({required Object count}) => '${count} membres au total',
			'organization.memberDetail.roleLabel' => 'Rôle dans l\'entreprise',
			'organization.memberDetail.roleRestricted' => 'Visible uniquement par les administrateurs',
			'organization.memberDetail.accountLabel' => 'Compte de connexion',
			'organization.memberDetail.joinedLabel' => 'Date d\'adhésion',
			'organization.memberDetail.workspacesTitle' => 'Espaces de travail autorisés',
			'organization.memberDetail.workspacesEmpty' => 'Ce membre n\'a encore aucun espace de travail dans cette entreprise',
			'organization.memberDetail.workspacesFailed' => 'Échec du chargement des espaces de travail autorisés',
			'organization.manage.renameWorkspace' => 'Renommer l\'espace de travail',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => 'Renommer « ${name} »',
			'organization.manage.wsMembersEntry' => 'Gérer les membres',
			'organization.manage.renameGroup' => 'Renommer',
			'organization.manage.renameGroupTitle' => ({required Object name}) => 'Renommer « ${name} »',
			'organization.manage.groupGovernance' => 'Membres et rôles',
			'organization.manage.renameChannel' => 'Renommer',
			'organization.manage.channelAdmins' => 'Administrateurs',
			'organization.manage.channelSubscribersEntry' => 'Abonnés',
			'organization.manage.entry' => 'Gestion de l\'entreprise',
			'organization.manage.entryRestricted' => 'Gestion de l\'entreprise (admins uniquement)',
			'organization.manage.title' => 'Gestion de l\'entreprise',
			'organization.manage.orgNotFound' => 'Entreprise introuvable ou non visible',
			'organization.manage.roleLine' => ({required Object role}) => 'Mon rôle : ${role}',
			'organization.manage.readOnlyHint' => 'Consultation seule ; les actions de gestion sont réservées au propriétaire ou aux admins',
			'organization.manage.workspaceOwnerHint' => 'Seuls les espaces de travail que vous possédez sont affichés ; les actions au niveau de l\'entreprise (créer un espace, définir par défaut) nécessitent le propriétaire ou un admin.',
			'organization.manage.forbiddenTitle' => 'Aucune permission de gestion',
			'organization.manage.forbiddenBody' => 'La gestion de l\'entreprise est réservée au propriétaire et aux admins. Demandez à un admin de modifier votre rôle.',
			'organization.manage.workspaceSection' => 'Espaces de travail',
			'organization.manage.createWorkspace' => 'Créer un espace de travail',
			'organization.manage.workspaceNameHint' => 'Nom de l\'espace de travail',
			'organization.manage.workspaceEmpty' => 'Aucun espace de travail',
			'organization.manage.workspaceEmptyHint' => 'Vous n\'avez encore rejoint aucun espace de travail dans cette entreprise. Créez-en un via le bouton en haut à droite.',
			'organization.manage.workspaceScopeNote' => 'Seuls les espaces de travail que vous avez rejoints sont listés ; les autres espaces de l\'entreprise n\'apparaissent pas.',
			'organization.manage.defaultBadge' => 'Espace de travail par défaut',
			'organization.manage.notDefaultBadge' => 'Non par défaut',
			'organization.manage.archivedBadge' => 'Archivé',
			'organization.manage.ownerBadge' => 'Je suis propriétaire',
			'organization.manage.memberBadge' => 'Je suis membre',
			'organization.manage.setDefault' => 'Définir comme espace par défaut',
			'organization.manage.archiveWorkspace' => 'Archiver l\'espace de travail',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => 'Archiver « ${name} » ?',
			'organization.manage.archiveWorkspaceBody' => 'Un espace archivé passe en lecture seule et ses groupes et canaux n\'acceptent plus d\'écriture. S\'il s\'agit de l\'espace par défaut, définissez d\'abord un remplaçant. L\'archivage est réversible.',
			'organization.manage.restoreWorkspace' => 'Restaurer l\'espace de travail',
			'organization.manage.resourceSection' => 'Groupes et canaux',
			'organization.manage.resourceNeedsWorkspace' => 'Un espace de travail est nécessaire avant de gérer les groupes et canaux.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => 'Échec du chargement : ${err}',
			'organization.manage.retry' => 'Réessayer',
			'organization.manage.groupSection' => 'Groupes de l\'entreprise',
			'organization.manage.createGroup' => 'Créer un groupe',
			'organization.manage.creationRecoveryUnavailable' => 'Résultat inconnu, réessayez plus tard',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'Groupe créé (ID : ${gid}) ; nom non enregistré',
			'organization.manage.groupNameHint' => 'Nom du groupe',
			'organization.manage.groupEmpty' => 'Aucun groupe d\'entreprise',
			'organization.manage.groupMembers' => ({required Object count}) => '${count} membres',
			'organization.manage.dissolveGroup' => 'Dissoudre le groupe',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => 'Dissoudre « ${name} » ?',
			'organization.manage.dissolveGroupBody' => 'La dissolution est irréversible : l\'adhésion prend fin, mais l\'historique des messages et les journaux d\'audit sont conservés.',
			'organization.manage.channelSection' => 'Canaux de l\'entreprise',
			'organization.manage.createChannel' => 'Créer un canal',
			'organization.manage.channelNameHint' => 'Nom du canal',
			'organization.manage.channelPolicyNote' => 'Les canaux d\'entreprise sont toujours gratuits et non publics : ils n\'apparaissent pas dans la découverte publique, les membres s\'abonnent via l\'espace de travail.',
			'organization.manage.channelEmpty' => 'Aucun canal d\'entreprise',
			'organization.manage.channelSubscribers' => ({required Object count}) => '${count} abonnés',
			'organization.manage.createChannelFailed' => 'Échec de la création du canal',
			'organization.manage.archiveChannel' => 'Archiver le canal',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => 'Archiver « ${name} » ?',
			'organization.manage.archiveChannelBody' => 'Un canal archivé quitte toutes les surfaces publiques et n\'est plus visible des membres. L\'archivage est réversible.',
			'organization.manage.restoreChannel' => 'Restaurer',
			'organization.manage.archivedChannelSection' => 'Canaux archivés',
			'organization.contactEntry.browserEntry' => 'Ouvrir l\'annuaire',
			'organization.contactEntry.loadFailed' => 'Échec du chargement des informations de l\'organisation',
			'organization.hub.adminCsGovernance' => 'Gouvernance du support',
			'organization.hub.adminCsGovernanceDesc' => 'Quota de postes · Activation/suspension des postes',
			'organization.hub.sectionResources' => 'Ressources de l\'organisation',
			'organization.hub.sectionAdmin' => 'Espace admin',
			'organization.hub.zoneMembers' => 'Membres',
			'organization.hub.zoneMembersDesc' => 'Annuaire · parcourir par département',
			'organization.hub.zoneDepartments' => 'Départements',
			'organization.hub.zoneDepartmentsDesc' => 'Répertoire et hiérarchie des départements',
			'organization.hub.zoneGroups' => 'Groupes',
			'organization.hub.zoneGroupsDesc' => 'Groupes d\'organisation · via la console d\'administration',
			'organization.hub.zoneChannels' => 'Canaux',
			'organization.hub.zoneChannelsDesc' => 'Canaux d\'organisation · via la console d\'administration',
			'organization.hub.zoneTools' => 'Outils',
			'organization.hub.zoneToolsDesc' => 'Espaces de travail · projets et collaboration',
			'organization.hub.zoneOrgTools' => 'Outils d\'entreprise',
			'organization.hub.zoneOrgToolsDesc' => 'Projets et tâches d\'espaces de travail autorisés dans cette entreprise',
			'organization.hub.adminMembers' => 'Gouvernance des membres',
			'organization.hub.adminMembersDesc' => 'Rôles · retirer des membres',
			'organization.hub.adminInvitations' => 'Gestion des invitations',
			'organization.hub.adminInvitationsDesc' => 'Créer et révoquer des invitations',
			'organization.hub.adminManage' => 'Administration',
			'organization.hub.adminManageDesc' => 'Espaces de travail · groupes · canaux',
			'organization.wsMembers.title' => ({required Object ws}) => 'Membres de l\'espace · ${ws}',
			'organization.wsMembers.invite' => 'Inviter des membres',
			'organization.wsMembers.inviteHint' => 'Inviter via l\'assistant existant (propriétaire de l\'espace uniquement)',
			'organization.wsMembers.readOnlyHint' => 'Vue en lecture seule ; les écritures sont réservées au propriétaire de l\'espace.',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'Membres ${count}',
			'organization.wsMembers.notFound' => 'Espace de travail introuvable ou non visible',
			'organization.wsMembers.roleOwner' => 'Propriétaire',
			'organization.wsMembers.roleMember' => 'Membre',
			'organization.wsMembers.roleGuest' => 'Invité',
			'organization.wsMembers.changeRole' => 'Changer le rôle',
			'organization.wsMembers.setRoleMember' => 'Définir comme membre',
			'organization.wsMembers.setRoleGuest' => 'Définir comme invité',
			'organization.wsMembers.transferOwner' => 'Transférer le propriétaire',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => 'Transférer le propriétaire de « ${name} » ?',
			'organization.wsMembers.transferOwnerBody' => 'Après le transfert, vous n\'êtes plus propriétaire ; les droits de gouvernance passent à l\'autre personne, qui peut retransférer.',
			'organization.wsMembers.removeMember' => 'Retirer le membre',
			'organization.wsMembers.removeTitle' => ({required Object name}) => 'Retirer « ${name} » ?',
			'organization.wsMembers.removeBody' => 'Le membre quitte cet espace ; s\'il possède encore des projets ou a des tâches ouvertes, le serveur refuse et liste les conflits.',
			'organization.wsMembers.archivedReadOnly' => 'Espace archivé : les écritures de gouvernance sont désactivées par le serveur.',
			'organization.tools.title' => 'Outils d\'entreprise',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · Outils d\'entreprise',
			'organization.tools.scopeNote' => 'Seuls les espaces de travail rejoints dans cette entreprise et leurs projets sont listés ; tâches et jalons sont dans le détail du projet.',
			'organization.tools.archivedNote' => 'Entreprise archivée : la zone outils est en lecture seule.',
			'organization.tools.workspaceEmpty' => 'Aucun espace rejoint',
			'organization.tools.workspaceEmptyHint' => 'Les espaces de cette entreprise que vous n\'avez pas rejoints n\'apparaissent pas ici.',
			'organization.tools.projectCount' => ({required Object count}) => 'Projets ${count}',
			'organization.tools.projectsEmpty' => 'Aucun projet',
			'organization.tools.projectsError' => ({required Object err}) => 'Échec du chargement des projets : ${err}',
			'organization.tools.moreInWorkspaceShell' => 'Parcourir tous les espaces',
			'organization.tools.moreInWorkspaceShellHint' => 'Ouvrir le sélecteur global d\'espaces (inter-entreprises).',
			'organization.chart.zoomIn' => 'Zoom avant',
			'organization.chart.zoomOut' => 'Zoom arrière',
			'organization.chart.fit' => 'Ajuster à la fenêtre',
			'organization.chart.expand' => 'Développer les sous-services',
			'organization.chart.collapse' => 'Réduire les sous-services',
			'organization.chart.gestureHint' => 'Glisser pour déplacer · Pincer pour zoomer',
			'organization.chart.directMembers' => ({required Object count}) => '${count} membres à ce niveau',
			'organization.experienceUi.cleanupRecordLabel' => 'Notes',
			'organization.experienceUi.cleanupResourcesTruncated' => 'Seuls les 20 premiers éléments sont affichés ; après traitement, actualisez pour vérifier le reste.',
			'organization.experienceUi.openPersonalTalkRecords' => 'Voir les notes personnelles en face à face',
			'organization.experienceUi.talkRecordCleanupPendingBody' => 'Les notes sont supprimées, le nettoyage des fichiers n\'est pas terminé. L\'avancement réel est consultable ; les règles de conservation ou protections de traitement ne peuvent pas être ignorées manuellement.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => 'Les fichiers audio sont encore en cours de nettoyage',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => 'Transférez d\'abord la responsabilité des notes en face à face d\'entreprise. Le transfert ne lève pas automatiquement les références d\'identité historiques.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => 'Notes en face à face d\'entreprise non transférées',
			'organization.experienceUi.talkRecordPersonalPendingBody' => 'Traitez d\'abord vos notes personnelles en face à face, puis revérifiez les conditions de suppression du compte.',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => 'Notes personnelles en face à face à traiter',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => 'Des éléments historiques référencent encore cette identité ; la suppression du compte ne peut pas aboutir. Le transfert des notes ne garantit pas la levée de ces références.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => 'Références d\'identité historiques à vérifier',
			'organization.experienceUi.unknownBlockerTitle' => 'Des points restent à traiter',
			'organization.experienceUi.viewTalkRecordCleanup' => 'Voir l\'avancement du nettoyage',
			'organization.experienceUi.switchSpace' => 'Changer d\'espace',
			'organization.experienceUi.personalSpace' => 'Espace personnel',
			'organization.experienceUi.enterpriseSpaces' => 'Espaces d\'entreprise',
			'organization.experienceUi.currentSpace' => 'Espace actuel',
			'organization.experienceUi.enterpriseInfo' => 'Informations sur l\'entreprise',
			'organization.experienceUi.collaborationSpace' => 'Espaces de collaboration',
			'organization.experienceUi.groupContent' => 'Contenu des groupes',
			'organization.experienceUi.groupCollaboration' => 'Collaboration de groupe',
			'organization.experienceUi.defaultWorkspace' => 'Espace de travail par défaut',
			'organization.experienceUi.defaultAvailable' => 'Configuré',
			'organization.experienceUi.defaultUnknown' => 'Temporairement indisponible',
			'organization.experienceUi.defaultHint' => 'Rejoignez l\'espace de travail correspondant pour y accéder ; le réglage par défaut n\'accorde pas l\'accès automatiquement.',
			'organization.experienceUi.accountCheck' => 'Vérifications avant suppression du compte',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'Espace de travail : ${name}',
			'organization.experienceUi.noIntro' => 'Aucune description',
			'passport.loginHistoryToggle' => 'Afficher l\'historique de connexion',
			'passport.hintEmail' => 'Veuillez entrer votre adresse e-mail',
			'passport.hintMobile' => 'Veuillez entrer votre numéro de téléphone',
			'passport.hintPassword' => 'Veuillez entrer le mot de passe',
			'passport.hintVerifyCode' => 'Veuillez entrer le code de vérification',
			'passport.getVerifyCode' => 'Obtenir le code',
			'passport.oneKeyLogin' => 'Connexion en un clic',
			'passport.qrCodeExpired' => 'QR code expiré, veuillez le scanner à nouveau',
			'passport.qrCodeUsed' => 'Ce QR code a déjà été utilisé',
			'passport.qrConnecting' => 'Connexion...',
			'passport.qrLoginAction' => 'Confirmer la connexion',
			'passport.qrLoginCancelled' => 'Connexion annulée',
			'passport.qrLoginCancelledByMe' => 'Vous avez annulé la connexion',
			'passport.qrLoginConfirming' => 'Connexion en cours...',
			'passport.qrLoginLoggedIn' => 'Connecté',
			'passport.qrLoginSuccess' => 'Connexion réussie',
			'passport.qrWebLoginDesc' => 'Confirmez-vous la connexion à ce compte depuis le Web ?',
			'passport.qrWebLoginTitle' => 'Confirmation de connexion Web',
			'passport.alipayNotSupportedWeb' => 'Connexion Alipay non prise en charge sur le web',
			'passport.oneKeyNotSupportedWeb' => 'Connexion en un clic non prise en charge sur le web',
			'passport.oneKeyInitFailed' => 'Échec de l\'initialisation de la connexion en un clic, réessayez plus tard',
			'passport.oneKeyNoSimCard' => 'Le réseau actuel n\'est pas pris en charge ou le téléphone n\'a pas de carte SIM',
			'passport.cannotGetScreenSize' => 'Impossible d\'obtenir la taille de l\'écran',
			'passport.oneKeyFailedRetry' => 'Échec de la connexion en un clic, vérifiez le réseau et réessayez',
			'splash.slogan' => 'Communiquez librement',
			'talkRecord.uploadProgressRegister' => 'Préparation du transfert',
			'talkRecord.uploadProgressUpload' => 'Transfert audio',
			'talkRecord.uploadProgressConfirm' => 'Confirmation audio',
			'talkRecord.uploadProgressSubmitting' => 'Envoi pour enregistrement',
			'talkRecord.uploadProgressCompleted' => 'Envoyé ; traitement audio en attente',
			'talkRecord.uploadProgressFailed' => 'Transfert incomplet ; réessayez',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => 'Segments confirmés : ${confirmed}/${total}',
			'talkRecord.aiServicesTitle' => 'Services IA',
			'talkRecord.aiServicesSubtitle' => 'Utilisez vos propres comptes API. Les fournisseurs facturent l’utilisation.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Zhipu GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => 'Transcription audio et étiquettes temporaires de locuteurs',
			'talkRecord.aiZhipuPurpose' => 'Brouillons de synthèse, décisions et actions',
			'talkRecord.aiConfigured' => 'Configuré sur cet appareil',
			'talkRecord.aiNotConfigured' => 'Non configuré',
			'talkRecord.aiLoading' => 'Lecture de la configuration locale…',
			'talkRecord.aiDeviceOnlyNotice' => 'Les clés sont chiffrées uniquement pour ce compte sur cet appareil. Aucun envoi à IMBoy, sauvegarde cloud ou transfert vers un autre appareil. Saisissez-les à nouveau sur un nouvel appareil.',
			'talkRecord.aiEnterprisePolicyNotice' => 'Enregistrer une clé n’autorise pas le traitement externe. Les enregistrements d’entreprise nécessitent l’autorisation de la politique d’entreprise et un consentement pour chaque traitement.',
			'talkRecord.aiMaxNotice' => 'Utilise l’API générale Zhipu, facturée séparément. L’abonnement annuel Coding Plan Max ne couvre pas automatiquement cet usage. Les transcriptions seront envoyées à Zhipu.',
			'talkRecord.aiAudioExternalNotice' => 'La transcription envoie l’audio à MiniMax et peut être payante. Chaque requête est limitée à 500 secondes et 50 Mo ; le traitement vérifie et découpe l’audio.',
			'talkRecord.aiValidationNotice' => 'L’enregistrement ne valide pas la clé et n’envoie ni audio ni texte. Une validation réelle peut être payante et nécessite une confirmation distincte.',
			'talkRecord.aiAccountChanged' => 'Votre compte ou déploiement a changé. Revenez en arrière et rouvrez cette page. La saisie a été effacée.',
			'talkRecord.aiCredentialChanged' => 'La configuration locale a changé ou reste incomplète. Ressaisissez et enregistrez la clé, ou revenez en arrière pour réessayer.',
			'talkRecord.aiInvalidKey' => 'Saisissez 16 à 4096 caractères ASCII sans espaces, sauts de ligne ni caractères de contrôle.',
			'talkRecord.aiStorageFailed' => 'Impossible de lire ou d’écrire dans le stockage sécurisé. Configuration non confirmée. Réessayez ; aucun stockage en clair ne sera utilisé.',
			'talkRecord.aiUnsupportedPlatform' => 'Le stockage sécurisé n’est pas encore vérifié sur cette plateforme. L’enregistrement de clés est indisponible.',
			'talkRecord.aiKeyPlaceholder' => 'Saisir la clé API',
			'talkRecord.aiReplacePlaceholder' => 'Saisir une nouvelle clé API ; la clé existante n’est jamais préremplie',
			'talkRecord.aiSaveAction' => 'Enregistrer sur cet appareil',
			'talkRecord.aiReplaceAction' => 'Remplacer la clé locale',
			'talkRecord.aiDeleteAction' => 'Supprimer la clé locale',
			'talkRecord.aiSaving' => 'Enregistrement…',
			'talkRecord.aiSaved' => 'Enregistré sur cet appareil. La clé n’a pas été validée.',
			'talkRecord.aiDeleted' => 'Configuration locale supprimée. Les enregistrements et résultats existants sont conservés.',
			'talkRecord.aiReplaceTitle' => 'Remplacer la clé locale ?',
			'talkRecord.aiReplaceNotice' => 'Remplace uniquement la configuration de ce service pour ce compte sur cet appareil. Les autres comptes et enregistrements ne sont pas modifiés.',
			'talkRecord.aiDeleteTitle' => 'Supprimer la clé locale ?',
			'talkRecord.aiDeleteNotice' => 'Arrête les nouvelles requêtes à ce service. Les enregistrements et résultats sont conservés. Les requêtes déjà envoyées au fournisseur ne peuvent pas être rappelées.',
			'talkRecord.aiCancel' => 'Annuler',
			'talkRecord.aiDoubaoTitle' => 'Doubao Speech 2.0',
			'talkRecord.aiDoubaoPurpose' => 'Transcription audio et étiquettes temporaires des locuteurs',
			'talkRecord.aiDoubaoExternalNotice' => 'La transcription envoie l’audio à Volcengine Doubao Speech et peut entraîner des frais. Configurez une clé API sur cet appareil ; les clés MiniMax ne sont jamais réutilisées.',
			'talkRecord.aiDoubaoPendingNotice' => 'La transcription Doubao n’est pas encore raccordée. Seuls les paramètres locaux peuvent être enregistrés. Cela ne vérifie pas la connexion et n’active pas la transcription.',
			'talkRecord.aiProviderPending' => 'Le fournisseur traite encore la demande. Progression enregistrée. Reprenez plus tard pour consulter, sans renvoyer l’audio.',
			'talkRecord.aiProviderCancel' => 'Arrêter la transcription',
			'talkRecord.aiProviderCancelNotice' => 'Révoque les accès IMBoy à la source et aux opérations. L’arrêt du fournisseur ou le remboursement ne sont pas garantis.',
			'talkRecord.aiProviderResubmit' => 'Renvoyer l’audio',
			'talkRecord.aiProviderResubmitNotice' => 'Crée une nouvelle transcription avec un risque de double facturation. La demande initiale reste. Renvoyer et consentir à ce traitement ?',
			'talkRecord.aiProviderCancelled' => 'Transcription arrêtée. L’audio existant est conservé.',
			'talkRecord.aiProviderResumePreparation' => 'Continuer la préparation',
			'talkRecord.aiProviderResumeNotice' => 'La tâche initiale n’a pas été envoyée. Préparez à nouveau la source audio avec les autorisations et le consentement actuels.',
			'talkRecord.actionDelete' => 'Supprimer la note',
			'talkRecord.actionExport' => 'Exporter le texte',
			'talkRecord.actionPendingIntegration' => 'Cette action sera branchée dans une version ultérieure (partage/export/suppression seront ouverts après intégration des modules concernés) ; cette version n\'offre que le point d\'entrée.',
			'talkRecord.actionShare' => 'Gérer le partage',
			'talkRecord.aiAsrOptionalNotice' => 'La transcription IA est une fonction facultative. MiniMax est utilisable pour l\'instant. L\'enregistrement seul ne requiert aucune clé IA.',
			'talkRecord.aiAsrProvider' => 'Service de transcription',
			'talkRecord.aiProcessSummarize' => 'Résumé sur cet appareil / continuer',
			'talkRecord.aiProcessTranscribe' => 'Transcription sur cet appareil / continuer',
			'talkRecord.aiProcessingBalance' => 'Solde insuffisant chez le fournisseur. Progression conservée et arrêt ; aucun renvoi automatique.',
			'talkRecord.aiProcessingComplete' => 'Le résultat a été transmis ; vérifiez le texte original et le brouillon de résumé.',
			'talkRecord.aiProcessingConsent' => 'L\'app ne soumet et n\'interroge qu\'au premier plan. Après acceptation par le fournisseur, le traitement et la facturation peuvent se poursuivre hors de l\'app. À chaque étape, autorisations et consentement en cours sont revérifiés. Avec un identifiant de tâche fournisseur existant, seule l\'interrogation a lieu ; sans identifiant et sans résultat connu, tout est arrêté sans nouvelle soumission automatique. Les indications locales ne garantissent aucun plafond de frais du compte.',
			'talkRecord.aiProcessingKeyInvalid' => 'Clé refusée par le fournisseur. Vérifiez la configuration de cet appareil dans Réglages → Services IA ; arrêt, aucun renvoi automatique.',
			'talkRecord.aiProcessingRunning' => 'Traitement en cours sur cet appareil ; laissez cette page ouverte.',
			'talkRecord.aiProcessingStopped' => 'Traitement arrêté, l\'enregistrement est conservé. Vérifiez la clé, les autorisations, la configuration et les entrées de cet appareil ; si un envoi a eu lieu sans confirmation du résultat, aucun nouvel appel automatique n\'est effectué.',
			'talkRecord.aiProcessingUnknown' => 'Résultat inconnu chez le fournisseur, facturation possible. L\'envoi est arrêté ; les frais et l\'exécution d\'origine doivent être vérifiés manuellement, sans relance directe.',
			'talkRecord.aiUnknownRecoveryConfirm' => 'Vérifié ; j\'accepte un risque de double facturation',
			'talkRecord.aiUnknownRecoveryIntents' => 'Numéro de segment / identifiant de requête inconnu',
			'talkRecord.aiUnknownRecoveryNotice' => 'Le résultat et les frais des anciennes requêtes ci-dessous ne peuvent être vérifiés ; une facturation a peut-être déjà eu lieu. Après confirmation, une nouvelle exécution est créée pour la même tâche et seuls les segments non confirmés sont redemandés ; une double facturation est possible. Les faits et résultats inconnus d\'origine sont conservés. Annuler n\'envoie aucune requête de récupération.',
			'talkRecord.aiUnknownRecoveryRun' => 'Exécution d\'origine',
			'talkRecord.aiUnknownRecoveryTitle' => 'Vérifier l\'exécution inconnue et redemander',
			'talkRecord.barControlsUnavailable' => 'Les commandes d\'enregistrement sont fournies par le module dédié ; cette version n\'affiche qu\'un espace réservé',
			'talkRecord.barExpandHint' => 'Voir l\'état de l\'enregistrement',
			'talkRecord.barInterrupted' => 'Enregistrement interrompu · reprise manuelle requise',
			'talkRecord.barOriginOrgFallback' => 'Espace d\'entreprise',
			'talkRecord.barOriginPersonal' => 'Espace personnel',
			'talkRecord.barOriginPrefix' => 'de',
			'talkRecord.barPaused' => 'En pause, non compté dans la durée',
			'talkRecord.barRecording' => 'Enregistrement en cours · sauvegarde locale par segments',
			'talkRecord.changeConfirmAction' => 'Confirmer le changement',
			'talkRecord.changeConfirmClearParticipants' => 'Les sélections de participants non applicables au nouvel emplacement seront effacées',
			'talkRecord.changeConfirmKeepTitle' => 'Le titre et les notes renseignés seront conservés',
			'talkRecord.changeConfirmRecheck' => 'Le mode de traitement sera revérifié selon les capacités du nouvel emplacement',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => 'Sera enregistré dans : ${name}',
			'talkRecord.changeConfirmTitle' => 'Changer l\'emplacement d\'enregistrement',
			'talkRecord.cleanupBlockedHoldBody' => 'La note est supprimée ; la pièce jointe est protégée par un gel légal. Le nettoyage reprendra après la levée du gel.',
			'talkRecord.cleanupBlockedHoldTitle' => 'Protégé par un gel légal',
			'talkRecord.cleanupBlockedRetentionBody' => 'La note est supprimée ; la pièce jointe est protégée par des règles de conservation. Le nettoyage reprendra après expiration de la durée.',
			'talkRecord.cleanupBlockedRetentionTitle' => 'Durée de conservation non écoulée',
			'talkRecord.cleanupCompleteBody' => 'La note et les pièces jointes sont entièrement nettoyées.',
			'talkRecord.cleanupCompleteTitle' => 'Nettoyage terminé',
			'talkRecord.cleanupFailedBody' => 'Le nettoyage des pièces jointes est inachevé. Actualisez l\'état ; si les conditions sont remplies, le nettoyage peut être relancé.',
			'talkRecord.cleanupFailedTitle' => 'Échec du nettoyage',
			'talkRecord.cleanupNoneBody' => 'La note n\'est pas encore entrée dans le processus de nettoyage.',
			'talkRecord.cleanupNoneTitle' => 'Nettoyage non soumis',
			'talkRecord.cleanupPendingBody' => 'Soumis à la file de nettoyage ; l\'inscription en file ne signifie pas que les octets des pièces jointes sont déjà supprimés.',
			'talkRecord.cleanupPendingTitle' => 'Nettoyage en cours',
			'talkRecord.cleanupProcessorUnconfirmed' => 'La tâche de traitement est encore en arrêt ou en vérification ; la purge des copies audio temporaires n\'est pas confirmée. Actualisez pour voir l\'avancement.',
			'talkRecord.cleanupRetainedBody' => 'Certaines pièces jointes sont encore référencées par d\'autres usages légitimes et ne sont pas supprimées physiquement pour l\'instant.',
			'talkRecord.cleanupRetainedTitle' => 'Pièces jointes encore référencées',
			'talkRecord.cleanupRetryAccepted' => 'Relance soumise ; lecture du dernier état de nettoyage en cours. L\'inscription en file ne signifie pas que la pièce jointe est supprimée.',
			'talkRecord.cleanupRetryAction' => 'Relancer le nettoyage',
			'talkRecord.cleanupRetryFailedBody' => 'Échec de la relance du nettoyage. Réessayez plus tard.',
			'talkRecord.cleanupRetryPartial' => 'Seules les pièces jointes épuisées et autorisées au nettoyage sont relancées ; celles encore protégées sont conservées.',
			'talkRecord.cleanupRetryProtected' => 'La pièce jointe reste protégée par un gel, une conservation ou d\'autres références valides ; impossible de forcer le nettoyage.',
			'talkRecord.cleanupRetryReconcile' => 'Rapprocher la même requête de relance',
			'talkRecord.cleanupRetryRefreshFailed' => 'Impossible de lire le dernier état ; actualisez pour vérifier.',
			'talkRecord.cleanupRetryUnavailable' => 'Impossible de confirmer pour l\'instant l\'autorisation de relance du nettoyage ; actualisez l\'état.',
			'talkRecord.cleanupRetryUnknown' => 'Le résultat de la soumission n\'est pas encore confirmé. Actualisez d\'abord pour vérifier ; une nouvelle soumission réutilise la même requête.',
			'talkRecord.cleanupRetryWaiting' => 'Les conditions de relance ne sont pas encore remplies. Actualisez l\'état après expiration des capacités d\'envoi ou d\'autres références.',
			'talkRecord.cleanupRetrying' => 'Relance en cours…',
			'talkRecord.cleanupUnknownBody' => 'L\'état du nettoyage n\'a pas pu être obtenu ; actualisez pour réessayer.',
			'talkRecord.cleanupUnknownTitle' => 'État du nettoyage inconnu',
			'talkRecord.cleanupWriteOutcomeUnknown' => 'Le résultat d\'écriture des pièces jointes n\'est pas confirmé ; le nettoyage n\'est pas terminé. L\'état de protection est conservé et sera vérifié par l\'exploitation ; actualisez pour voir l\'avancement.',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '${count} personnes sélectionnées',
			'talkRecord.collabParticipantsEmpty' => 'Aucun participant sélectionné',
			'talkRecord.collabParticipantsLabel' => 'Participants',
			'talkRecord.collabParticipantsUnavailable' => 'L\'annuaire des participants n\'est pas encore branché ; créez la note puis accordez le partage.',
			'talkRecord.collabSectionSubtitle' => 'Facultatif, réservé aux notes d\'entreprise',
			'talkRecord.collabSectionTitle' => 'Informations de collaboration',
			'talkRecord.confirmProcessingUpload' => 'Accepter le traitement et téléverser',
			'talkRecord.contextOrgFallback' => 'Entreprise actuelle',
			'talkRecord.contextPersonal' => 'Espace personnel',
			'talkRecord.contextSectionTitle' => 'Espace actuel',
			'talkRecord.createRecord' => 'Créer une note',
			'talkRecord.deleteBackToList' => 'Retour à la liste',
			'talkRecord.deleteCleanupSectionTitle' => 'État du nettoyage des pièces jointes',
			'talkRecord.deleteConfirmAction' => 'Supprimer',
			'talkRecord.deleteConfirmBodyPoint1' => 'Après suppression, le contenu et le résumé de la note ne sont plus affichés.',
			'talkRecord.deleteConfirmBodyPoint2' => 'La suppression révoque d\'abord l\'accès de tous ; les copies déjà exportées ou enregistrées ne peuvent être récupérées.',
			'talkRecord.deleteConfirmBodyPoint3' => 'Les pièces jointes sont nettoyées selon les règles de conservation et les références ; soumettre le nettoyage ne supprime pas immédiatement les octets.',
			'talkRecord.deleteConfirmDialogContent' => 'Après suppression, le contenu n\'est plus affiché ; les copies déjà exportées ou enregistrées ne peuvent être récupérées.',
			'talkRecord.deleteConfirmTitle' => 'Supprimer cette note ?',
			'talkRecord.deleteConflictHint' => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.',
			'talkRecord.deleteDeleting' => 'Suppression en cours…',
			'talkRecord.deleteFailedBody' => 'Échec de la suppression. Réessayez plus tard.',
			'talkRecord.deleteOnlyOwner' => 'Seul le créateur peut supprimer la note.',
			'talkRecord.deleteRefreshStatus' => 'Actualiser l\'état du nettoyage',
			'talkRecord.deleteStatusFixtureHint' => 'Phase composant : l\'état de nettoyage provient d\'exemples de fixtures ; l\'avancement réel suivra après intégration.',
			'talkRecord.deleteStatusNoContentHint' => 'Le contenu de la note n\'est plus affiché.',
			'talkRecord.deleteStatusTitle' => 'Note supprimée',
			'talkRecord.deleteTitle' => 'Supprimer la note',
			'talkRecord.detailNoSpeechBody' => 'L\'enregistrement est conservé. Cet enregistrement ne contient aucune parole transcriptible.',
			'talkRecord.detailNoSpeechTitle' => 'Aucune parole transcriptible détectée',
			'talkRecord.detailRecordOnlyBody' => 'Aucune transcription demandée ; pas de texte ni de résumé pour l\'instant. L\'enregistrement reste écoutable ; la transcription peut être ajoutée après la réunion.',
			'talkRecord.detailRecordOnlyTitle' => 'Cette note ne contient que l\'enregistrement',
			'talkRecord.detailTranscribeFailedBodyEditor' => 'Échec de la transcription ; l\'enregistrement reste écoutable. Vous pouvez retenter la transcription.',
			'talkRecord.detailTranscribeFailedBodyViewer' => 'Échec de la transcription ; l\'enregistrement reste écoutable. Demandez au créateur de retenter.',
			'talkRecord.detailTranscribeFailedTitle' => 'Échec de la transcription',
			'talkRecord.detailTranscribeRetry' => 'Retenter la transcription',
			'talkRecord.detailTranscribingBody' => 'Le texte apparaîtra ici une fois généré ; aucune heure d\'achèvement estimée pendant le traitement.',
			'talkRecord.detailTranscribingTitle' => 'Transcription en cours',
			'talkRecord.durationLabel' => 'Durée',
			'talkRecord.emptyNeverCreatedSubtitle' => 'Après un échange en face à face, conservez ici l\'enregistrement et la transcription',
			'talkRecord.emptyNeverCreatedTitle' => 'Aucune note en face à face pour l\'instant',
			'talkRecord.emptyNoMatchSubtitle' => 'Aucun résultat avec les filtres ou mots-clés actuels ; ajustez puis réessayez',
			'talkRecord.emptyNoMatchTitle' => 'Aucune note correspondante',
			'talkRecord.entrySubtitleOrg' => 'Notes d\'équipe pour réunions et entretiens',
			'talkRecord.entrySubtitlePersonal' => 'Enregistrements et transcriptions des échanges en face à face',
			'talkRecord.entryTitle' => 'Notes en face à face',
			'talkRecord.exportBlockedInstancePolicy' => 'L\'export n\'est pas activé sur cette instance ; export impossible pour l\'instant.',
			'talkRecord.exportBlockedNoGrant' => 'Votre rôle actuel ne dispose pas du droit d\'export ; l\'export requiert l\'autorisation du créateur ou une politique permissive.',
			'talkRecord.exportBlockedOrgPolicy' => 'L\'export est désactivé par la politique d\'entreprise ; export impossible pour l\'instant.',
			'talkRecord.exportBlockedUnknown' => 'La politique d\'export actuelle n\'a pas pu être confirmée ; export impossible pour l\'instant.',
			'talkRecord.exportCapabilitySectionTitle' => 'Capacités d\'export',
			'talkRecord.exportConflictHint' => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.',
			'talkRecord.exportDownload' => 'Enregistrer le fichier exporté',
			'talkRecord.exportDownloadCancelled' => 'Enregistrement annulé ; vous pouvez réenregistrer.',
			'talkRecord.exportDownloadFailed' => 'Échec du téléchargement ou de l\'enregistrement, réessayez',
			'talkRecord.exportDownloadReady' => 'Fichier enregistré ; c\'est une copie indépendante, la révocation des droits ne supprimera pas cette copie.',
			'talkRecord.exportDownloading' => 'Téléchargement et préparation de l\'enregistrement…',
			'talkRecord.exportExpiredBody' => 'Le lien de téléchargement a expiré ; régénérez l\'export.',
			'talkRecord.exportExpiredTitle' => 'Export expiré',
			'talkRecord.exportExpiresAt' => ({required Object date}) => 'Valide jusqu\'au ${date}',
			'talkRecord.exportFailedBody' => 'Échec de la génération de l\'export, réessayez.',
			'talkRecord.exportFixtureHint' => 'Phase composant : le lien de téléchargement est un exemple de fixture ; aucun fichier réel n\'est produit.',
			'talkRecord.exportFormatHint' => 'L\'export ne contient que le texte ; ni l\'audio ni les informations de participants non autorisées.',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => 'Format d\'export',
			'talkRecord.exportFormatTxt' => 'Texte brut .txt',
			'talkRecord.exportGenerate' => 'Générer l\'export',
			'talkRecord.exportGenerating' => 'Génération en cours…',
			'talkRecord.exportIndependentCopyAck' => 'Je comprends que la copie indépendante exportée ne peut être récupérée',
			'talkRecord.exportIndependentCopyBody' => 'L\'export produit une copie indépendante ; une fois générée, ni la suppression de la note ni la révocation des droits ne permettent de la récupérer.',
			'talkRecord.exportIndependentCopyTitle' => 'Avertissement de copie indépendante',
			'talkRecord.exportQueuedBody' => 'La demande de génération est soumise ; l\'inscription en file ne signifie pas que l\'export est terminé. Actualisez l\'état plus tard.',
			'talkRecord.exportQueuedTitle' => 'Export en file d\'attente',
			'talkRecord.exportReadyBody' => 'Le fichier exporté peut être téléchargé ; le lien est de courte durée et devra être régénéré après expiration.',
			'talkRecord.exportReadyTitle' => 'Export prêt',
			'talkRecord.exportRefreshState' => 'Actualiser l\'état',
			'talkRecord.exportRegenerate' => 'Régénérer',
			'talkRecord.exportRemaining' => ({required Object minutes}) => 'Environ ${minutes} minutes restantes',
			'talkRecord.exportTitle' => 'Exporter le texte',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => 'Titre',
			'talkRecord.fieldTitlePlaceholder' => 'Facultatif, pour retrouver facilement plus tard',
			'talkRecord.filterAll' => 'Toutes',
			'talkRecord.filterOwned' => 'Créées par moi',
			'talkRecord.filterShared' => 'Partagées avec moi',
			'talkRecord.grantEditCandidateEmpty' => 'Aucun candidat autorisable',
			'talkRecord.grantEditCandidateSearchHint' => 'Rechercher un nom ou un compte',
			'talkRecord.grantEditCandidateSection' => 'Choisir la personne à autoriser',
			'talkRecord.grantEditCandidatesUnavailable' => 'L\'annuaire des candidats est momentanément indisponible ; réessayez plus tard.',
			'talkRecord.grantEditConflict' => 'Les autorisations ont été modifiées par d\'autres ; revenez, actualisez la liste puis réessayez. Vos réglages sont conservés.',
			'talkRecord.grantEditExpiresHint' => 'Facultatif ; après échéance, la personne perd automatiquement l\'accès.',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => 'Expire le ${date}',
			'talkRecord.grantEditExpiresSectionTitle' => 'Date d\'expiration',
			'talkRecord.grantEditExportBlockedOrg' => 'L\'export est désactivé par la politique d\'entreprise et ne peut être activé dans l\'autorisation.',
			'talkRecord.grantEditExportBlockedUnknown' => 'La politique d\'export actuelle n\'a pas pu être confirmée ; export impossible à activer pour l\'instant.',
			'talkRecord.grantEditExportSectionTitle' => 'Autoriser l\'export',
			'talkRecord.grantEditGranteeLabel' => 'Bénéficiaire',
			'talkRecord.grantEditRoleEditorHint' => 'Peut relire le texte et les orateurs, modifier les notes partagées ; ne peut ni gérer le partage ni supprimer.',
			'talkRecord.grantEditRoleSectionTitle' => 'Rôle',
			'talkRecord.grantEditRoleViewerHint' => 'Peut consulter la note et réécouter l\'audio, sans modifier le contenu.',
			'talkRecord.grantEditSave' => 'Enregistrer l\'autorisation',
			'talkRecord.grantEditSaveFailed' => 'Échec de l\'enregistrement. Réessayez plus tard ; vos réglages sont conservés.',
			'talkRecord.grantEditSaving' => 'Traitement en cours…',
			'talkRecord.grantEditTitle' => 'Modifier l\'autorisation',
			'talkRecord.grantEditTitleNew' => 'Ajouter une autorisation',
			'talkRecord.invalidBack' => 'Retour',
			'talkRecord.invalidBody' => 'Ce contenu ne peut pas être affiché pour l\'instant : il n\'existe peut-être pas ou vous n\'avez pas les droits.',
			'talkRecord.invalidTitle' => 'Affichage impossible pour le moment',
			'talkRecord.keepRecordingLocal' => 'Ne rien faire et garder sur l\'appareil',
			'talkRecord.listTitle' => 'Notes en face à face',
			'talkRecord.loadFailedAction' => 'Réessayer',
			'talkRecord.loadFailedTitle' => 'Échec du chargement de la note',
			'talkRecord.localDraftBadge' => 'Brouillon local',
			'talkRecord.markDefaultText' => 'Point clé manuel',
			'talkRecord.markPillPrefix' => 'Point clé',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => 'Durée maximale par enregistrement : ${minutes} minutes',
			'talkRecord.micDeniedMessage' => 'Les notes en face à face nécessitent le micro pour enregistrer sur place. L\'autorisation est refusée ; réessayez ou activez-la dans les réglages système.',
			'talkRecord.micDeniedTitle' => 'Autorisation du microphone requise',
			'talkRecord.micOpenSettings' => 'Ouvrir les réglages',
			'talkRecord.micRetry' => 'Réessayer',
			'talkRecord.microphoneStopUnconfirmed' => 'L\'arrêt de l\'enregistrement n\'est pas confirmé ; retentez l\'arrêt. En cas d\'échec persistant, fermez l\'app et vérifiez l\'indicateur micro du système.',
			'talkRecord.moreActionsCancel' => 'Annuler',
			'talkRecord.moreActionsTitle' => 'Autres actions',
			'talkRecord.notesCancel' => 'Annuler',
			'talkRecord.notesConflictHint' => 'La note a été modifiée par d\'autres ; actualisez puis réessayez. Votre saisie est conservée.',
			'talkRecord.notesEditAction' => 'Modifier',
			'talkRecord.notesEmpty' => 'Aucune note complémentaire',
			'talkRecord.notesFailedHint' => 'Échec de l\'enregistrement. Réessayez plus tard ; votre saisie est conservée.',
			'talkRecord.notesPlaceholder' => 'Ajoutez conclusions de réunion, contexte, etc.',
			'talkRecord.notesReadonlyHint' => 'Partagée avec la note ; en lecture seule actuellement.',
			'talkRecord.notesSave' => 'Enregistrer la note',
			'talkRecord.notesSavedHint' => 'Note enregistrée',
			'talkRecord.notesSharedHint' => 'Partagée avec la note, visible par toute personne pouvant consulter la note.',
			'talkRecord.notesTitle' => 'Notes complémentaires partagées',
			'talkRecord.noticeCheckbox' => 'J\'ai informé les participants présents de cet enregistrement et de son traitement',
			'talkRecord.noticeHint' => 'Avant de démarrer, confirmez d\'abord que l\'information a été donnée',
			'talkRecord.notificationRequiredMessage' => 'Pour garder l\'enregistrement en arrière-plan visible, autorisez les notifications de l\'app et activez le canal de notification d\'enregistrement dans les réglages système. Revenez ensuite sur cette page pour réessayer ; cet enregistrement n\'a pas encore commencé.',
			'talkRecord.notificationRequiredTitle' => 'Activer les notifications d\'enregistrement',
			'talkRecord.openNotificationSettings' => 'Ouvrir les réglages de notification',
			'talkRecord.participantsAddGuest' => 'Ajouter un invité',
			'talkRecord.participantsConflict' => 'La liste a été actualisée avec le dernier contenu. Vérifiez puis modifiez à nouveau.',
			'talkRecord.participantsGuestLabel' => 'Nom ou étiquette de l\'invité',
			'talkRecord.participantsInfoHint' => 'Les participants servent uniquement à documenter les personnes réellement présentes ; ils ne partagent pas la note automatiquement et ne valident pas les orateurs.',
			'talkRecord.participantsInvalid' => 'Sélectionnez au plus 100 personnes ; les étiquettes d\'invité doivent compter 1 à 120 caractères et être uniques. Les éligibilités ont pu changer, vérifiez la liste.',
			'talkRecord.participantsNoResults' => 'Aucun contact ou collègue correspondant ; essayez une recherche.',
			'talkRecord.participantsRemove' => 'Retirer le participant',
			'talkRecord.participantsSaveFailed' => 'Le résultat de l\'enregistrement n\'a pas pu être confirmé ; votre sélection est conservée. Réessayez ou actualisez.',
			'talkRecord.playbackPauseLabel' => 'Pause',
			'talkRecord.playbackPlayLabel' => 'Lecture',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => 'Progression ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => 'Session de lecture indisponible, réessayez',
			'talkRecord.playbackUnavailable' => 'Aucun droit de réécoute',
			'talkRecord.prepareTitle' => 'Nouvelle note en face à face',
			'talkRecord.processingReasonLoadFailed' => 'Impossible de récupérer les capacités de traitement ; cet enregistrement sera traité en enregistrement seul.',
			'talkRecord.processingReasonQuota' => 'Quota de transcription momentanément indisponible ; seul l\'enregistrement est conservé, sans impact sur celui-ci.',
			'talkRecord.processingReasonUnavailable' => 'Aucun service de transcription configuré sur cette instance ; seul l\'enregistrement est conservé.',
			'talkRecord.processingRecordOnly' => 'Enregistrement seul',
			'talkRecord.processingRecordOnlyHint' => 'Ne conserve que l\'enregistrement, réécouter à tout moment ; la transcription peut être ajoutée ensuite depuis les détails.',
			'talkRecord.processingRecoveryHint' => 'L\'information de traitement ou la configuration du processeur a été mise à jour. Après confirmation, l\'envoi utilise la version actuelle ci-dessous et le mode de traitement initialement choisi ; l\'information historique donnée au démarrage n\'est pas modifiée.',
			'talkRecord.processingRecoveryTitle' => 'Confirmer le traitement de l\'enregistrement',
			'talkRecord.processingRecoveryUnavailable' => 'Le processeur est indisponible. L\'enregistrement reste sur l\'appareil et pourra être téléversé après rétablissement.',
			'talkRecord.processingSectionTitle' => 'Mode de traitement',
			'talkRecord.processingSummarize' => 'Transcrire et résumer',
			'talkRecord.processingTranscribe' => 'Transcrire en texte',
			'talkRecord.recordingUnavailableMessage' => 'Vérifiez l\'absence d\'enregistrement inachevé, l\'autorisation du microphone et l\'espace de stockage local. Les brouillons et segments existants sont conservés.',
			'talkRecord.recordingUnavailableTitle' => 'Impossible de démarrer l\'enregistrement pour l\'instant',
			'talkRecord.resultBack' => 'Retour',
			'talkRecord.retentionPolicyLabel' => 'Durée de conservation',
			'talkRecord.retryRecordingUpload' => 'Retenter le téléversement',
			'talkRecord.returnToPlayback' => 'Revenir à la position de lecture',
			'talkRecord.roleEditor' => 'Éditeur',
			'talkRecord.roleEditorHint' => 'Vous pouvez relire le texte et les orateurs, modifier les notes partagées ; le partage et la suppression relèvent du créateur.',
			'talkRecord.roleOwner' => 'Créateur',
			'talkRecord.roleViewer' => 'Lecteur',
			'talkRecord.saveLocationEmpty' => 'Aucun emplacement disponible',
			'talkRecord.saveLocationOrgSection' => 'Entreprises autorisées',
			'talkRecord.saveLocationPersonalSection' => 'Personnel',
			'talkRecord.saveLocationTitle' => 'Emplacement d\'enregistrement',
			'talkRecord.saveLocationWorkspaceOptional' => 'Sans espace de travail',
			'talkRecord.saveToChangeAction' => 'Changer',
			'talkRecord.saveToSectionTitle' => 'Enregistrer dans',
			'talkRecord.searchHint' => 'Rechercher des notes en face à face',
			'talkRecord.segmentAdoptServer' => 'Adopter la version du serveur',
			'talkRecord.segmentConflictBody' => 'Votre saisie est conservée ; comparez avec la dernière version du serveur puis renvoyez. Lors de l\'enregistrement, votre saisie prévaut.',
			'talkRecord.segmentConflictTitle' => 'Conflit de version : le texte a été modifié par d\'autres',
			'talkRecord.segmentEditLabel' => 'Corriger le texte',
			'talkRecord.segmentEditPlaceholder' => 'Modifier le texte transcrit',
			'talkRecord.segmentEditTitle' => 'Relire le segment',
			'talkRecord.segmentHumanEditedPill' => 'Révisé manuellement',
			'talkRecord.segmentListenLabel' => ({required Object time}) => 'Réécouter ${time}',
			'talkRecord.segmentOriginalLabel' => 'Version d\'origine',
			'talkRecord.segmentResubmit' => 'Renvoyer',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => 'Intervention de ${speaker} à ${time}',
			'talkRecord.segmentSave' => 'Enregistrer la relecture',
			'talkRecord.segmentSaveFailed' => 'Échec de l\'enregistrement. Réessayez plus tard ; la saisie est conservée.',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => 'Point ${time}',
			'talkRecord.shareAddEntryOrg' => 'Ajouter des collègues',
			'talkRecord.shareAddEntryPersonal' => 'Ajouter un contact',
			'talkRecord.shareAddHintOrg' => 'Peut autoriser les collègues de l\'entreprise actuelle respectant les droits de l\'espace de travail',
			'talkRecord.shareAddHintPersonal' => 'Peut autoriser les contacts existants',
			'talkRecord.shareAllowExportPill' => 'Exportable',
			'talkRecord.shareCardSendCancelled' => 'Envoi annulé ; aucune nouvelle carte envoyée.',
			'talkRecord.shareCardSendFailed' => 'Échec de l\'envoi, réessayez',
			'talkRecord.shareCardSendPending' => 'Ajouté à la file d\'envoi, sans confirmation du serveur pour l\'instant ; vérifiez dans la conversation. Une relance ne créera pas de message en double.',
			'talkRecord.shareCardSenderUnavailable' => 'Impossible d\'ouvrir le sélecteur de conversation pour l\'instant ; revenez puis réessayez.',
			'talkRecord.shareCardSending' => 'Traitement en cours…',
			'talkRecord.shareCardSent' => 'Carte envoyée (exemple)',
			'talkRecord.shareConflictHint' => 'Les autorisations ont été modifiées par d\'autres ; actualisez puis réessayez.',
			'talkRecord.shareEditorCannotManageAcl' => 'Un éditeur ne peut ni gérer le partage ni supprimer la note ; contactez le créateur pour ajuster.',
			'talkRecord.shareEmptyBody' => 'Cette note n\'est visible que de vous par défaut ; seul un partage explicite permet la consultation et la réécoute.',
			'talkRecord.shareEmptyTitle' => 'Personne n\'est encore autorisé',
			'talkRecord.shareExpiresPill' => ({required Object date}) => 'Valide jusqu\'au ${date}',
			'talkRecord.shareGrantEditAction' => 'Modifier',
			'talkRecord.shareGrantRevokeAction' => 'Révoquer',
			'talkRecord.shareGrantRoleEditor' => 'Peut relire et modifier',
			'talkRecord.shareGrantRoleViewer' => 'Peut consulter et réécouter',
			'talkRecord.shareManageTitle' => 'Gérer le partage',
			'talkRecord.shareMyPermissionNone' => 'Vous n\'avez actuellement aucune information d\'autorisation sur cette note ; le partage est géré par le créateur.',
			'talkRecord.shareMyPermissionReadonly' => 'Vous pouvez consulter et réécouter cette note ; le partage est géré par le créateur.',
			'talkRecord.shareMyPermissionTitle' => 'Mon autorisation',
			'talkRecord.shareOwnerRowHint' => 'Le créateur peut toujours consulter et gérer le partage',
			'talkRecord.shareOwnerRowLabel' => 'Moi · Créateur',
			'talkRecord.shareRevokeConfirmAction' => 'Révoquer',
			'talkRecord.shareRevokeConfirmBody' => 'L\'accès à la note d\'origine sera perdu. Les copies déjà exportées ou enregistrées ne peuvent être récupérées.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => 'Révoquer l\'accès de ${name} ?',
			'talkRecord.shareRevokeFailedBody' => 'Échec de la révocation. Réessayez plus tard.',
			'talkRecord.shareRevokeFailedTitle' => 'Révocation impossible',
			'talkRecord.shareRosterSectionTitle' => 'Qui peut consulter',
			'talkRecord.shareSaveFeedback' => 'Autorisations enregistrées',
			'talkRecord.shareSendCard' => 'Envoyer la carte',
			'talkRecord.shareSendCardHint' => 'Génère une carte de note en face à face pour un collègue ; à l\'ouverture, ses droits s\'appliquent.',
			'talkRecord.shareSendNeedsGrant' => 'Ajoutez d\'abord une autorisation pour pouvoir envoyer la carte.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => 'Visibilité actuelle de la note : ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => 'Visible de moi seul',
			'talkRecord.shareVisibilitySectionTitle' => 'Visibilité actuelle',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => 'Partagée avec ${count} personnes',
			'talkRecord.speakerAnonymousPill' => 'Anonyme',
			'talkRecord.speakerAudition' => 'Écouter l\'extrait',
			'talkRecord.speakerClaimConflict' => 'Cet orateur a été revendiqué par quelqu\'un d\'autre ; demandez au créateur de corriger manuellement.',
			'talkRecord.speakerClaimSelf' => 'C\'est moi',
			'talkRecord.speakerDirectoryUnavailable' => 'L\'annuaire des participants n\'est pas encore branché ; impossible de choisir un collègue pour l\'instant. Définissez d\'abord un nom d\'affichage.',
			'talkRecord.speakerManualPill' => 'Marqué manuellement',
			'talkRecord.speakerMarkColleague' => 'Marquer un collègue',
			'talkRecord.speakerSelfClaimPill' => 'Revendiqué par la personne',
			'talkRecord.speakerSetName' => 'Définir le nom d\'affichage',
			'talkRecord.speakerSetNameConfirm' => 'Enregistrer',
			'talkRecord.speakerSetNameTitle' => 'Définir le nom d\'affichage',
			'talkRecord.speakerSourceHint' => 'Cette attribution est un marquage manuel ou une revendication de la personne ; elle ne constitue pas une authentification d\'identité.',
			'talkRecord.speakerUnknown' => 'Orateur inconnu',
			'talkRecord.speakersEntry' => 'Relecture des orateurs',
			'talkRecord.speakersScopeHint' => 'Les réglages d\'orateurs ne s\'appliquent qu\'à cette note ; un marquage manuel n\'est pas une authentification et ne crée pas d\'empreinte vocale.',
			'talkRecord.speakersTitle' => 'Relecture des orateurs',
			'talkRecord.startRecording' => 'Démarrer l\'enregistrement',
			'talkRecord.statusAssembling' => 'Assemblage audio en cours',
			'talkRecord.statusNoSpeech' => 'Aucune parole transcriptible détectée',
			'talkRecord.statusRecordOnly' => 'Enregistrement seul',
			'talkRecord.statusRecording' => 'Enregistrement en cours',
			'talkRecord.statusTranscribeFailed' => 'Échec de la transcription, l\'enregistrement reste écoutable',
			'talkRecord.statusTranscribeQueued' => 'Transcription en file',
			'talkRecord.statusTranscribeReady' => 'Transcrite',
			'talkRecord.statusTranscribeRunning' => 'Transcription en cours',
			'talkRecord.statusUploadFailed' => 'Échec du téléversement, réessayez',
			'talkRecord.statusUploading' => 'Téléversement en cours',
			'talkRecord.statusVerifying' => 'Vérification du téléversement',
			'talkRecord.summaryActionsTitle' => 'Brouillon des tâches',
			'talkRecord.summaryAssigneeUnset' => 'Responsable non défini',
			'talkRecord.summaryDecisionsTitle' => 'Points clés discutés',
			'talkRecord.summaryDraftBadge' => 'Brouillon IA · À vérifier avant usage',
			'talkRecord.summaryFailed' => 'Échec du résumé. Réessayez plus tard.',
			'talkRecord.summaryJumpToSource' => 'Voir la source dans le texte',
			'talkRecord.summaryNoSource' => 'Pas encore de texte ; impossible de générer le résumé.',
			'talkRecord.summaryNotGenerated' => 'Texte généré ; le résumé n\'a pas encore été demandé.',
			'talkRecord.summaryQueued' => 'Résumé en file ; affiché une fois généré.',
			'talkRecord.summaryRunning' => 'Résumé en cours ; affiché une fois généré.',
			'talkRecord.summarySectionTitle' => 'Résumé',
			'talkRecord.summaryStaleBanner' => 'Texte ou attributions mis à jour ; le résumé peut être obsolète',
			'talkRecord.summaryUnavailable' => 'Aucun service de résumé configuré sur cette instance.',
			'talkRecord.tabSummary' => 'Résumé',
			'talkRecord.tabTranscript' => 'Transcription',
			'talkRecord.transcriptEmpty' => 'Aucun segment de transcription',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '${count} occurrences ; touchez un point pour réécouter à cet endroit',
			'talkRecord.transcriptNoHit' => 'Aucun segment trouvé',
			'talkRecord.transcriptSearchHint' => 'Rechercher dans le texte',
			'talkRecord.transferBackToDetail' => 'Retour aux détails',
			'talkRecord.transferCandidateEmpty' => 'Aucun collègue candidat',
			'talkRecord.transferCandidateHint' => 'Les candidats sont les collègues de l\'entreprise actuelle respectant les droits de l\'espace de travail ; l\'éligibilité finale est arbitrée par le serveur.',
			'talkRecord.transferCandidateSectionTitle' => 'Choisir le nouveau responsable',
			'talkRecord.transferConfirmAction' => 'Confirmer le transfert',
			'talkRecord.transferConfirmKeepOff' => 'Après transfert, vous ne conservez ni droit de consultation ni la gestion de cette note.',
			'talkRecord.transferConfirmKeepOn' => 'Après transfert, vous conservez un droit de consultation ; la gestion revient au nouveau responsable.',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => 'La responsabilité sera transférée à : ${name}',
			'talkRecord.transferConfirmTitle' => 'Confirmer le transfert de responsabilité ?',
			'talkRecord.transferConflictHint' => 'La note a été modifiée par d\'autres ; actualisez puis réessayez.',
			'talkRecord.transferCreatedByHint' => 'La note du créateur reste inchangée ; cette action est indépendante des autorisations de partage.',
			'talkRecord.transferFailedBody' => 'Échec du transfert. Réessayez plus tard.',
			'talkRecord.transferKeepDefaultHint' => 'Par défaut, non conservé : après transfert, vous n\'aurez plus accès à cette note.',
			'talkRecord.transferKeepOnHint' => 'Si conservé, vous pouvez toujours consulter et réécouter ; le partage et la suppression relèvent du nouveau responsable.',
			'talkRecord.transferKeepSectionTitle' => 'Accès de l\'ancien responsable',
			'talkRecord.transferKeepViewer' => 'Conserver mon droit de consultation après transfert',
			'talkRecord.transferOnlyOwner' => 'Seul le responsable actuel peut transférer la responsabilité.',
			'talkRecord.transferPersonalUnsupported' => 'Le transfert de responsabilité n\'est pas pris en charge pour les notes personnelles.',
			'talkRecord.transferScopeHint' => 'Le transfert ne change que le responsable ; le rattachement (entreprise et espace de travail) reste inchangé.',
			'talkRecord.transferSubmit' => 'Transférer la responsabilité',
			'talkRecord.transferSubmitting' => 'Transfert en cours…',
			'talkRecord.transferSuccessKeptAccess' => 'Vous conservez un droit de consultation ; le partage est géré par le nouveau responsable.',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => 'Nouveau responsable : ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => 'Le rattachement reste inchangé (entreprise et espace de travail).',
			'talkRecord.transferSuccessTitle' => 'Responsabilité transférée',
			'talkRecord.transferTitle' => 'Transférer la responsabilité',
			'talkRecord.untitledRecord' => 'Note sans titre',
			'talkRecord.uploadNoticeHint' => 'Confirmez l\'information actuelle d\'enregistrement. Cette confirmation vaut pour le téléversement présent ; elle ne réécrit pas la confirmation historique du début ni ne change l\'espace d\'enregistrement.',
			'talkRecord.uploadNoticeTitle' => 'Confirmer avant le téléversement',
			'talkRecord.uploadRecording' => 'Téléverser l\'enregistrement',
			'talkRecord.visibilityOwnerOnly' => 'Visible de moi seul',
			'talkRecord.visibilityShared' => 'Partagée',
			'welcome.step1Title' => 'Connexion simple',
			'welcome.step1Desc' => 'Profitez de la joie d\'une communication fluide. Partout, à tout moment.',
			'welcome.step2Title' => 'Sécurité et vie privée',
			'welcome.step2Desc' => 'Chiffrement de bout en bout Garde vos moments personnels strictement privés.',
			'welcome.step3Title' => 'Prêt à explorer ?',
			'welcome.step3Desc' => 'Rejoignez une communauté animée. Que la conversation commence !',
			'welcome.next' => 'Suivant',
			'welcome.getStarted' => 'Commencer',
			'welcome.skip' => 'Ignorer',
			'workspace.navOverview' => 'Vue d\'ensemble',
			'workspace.navProjects' => 'Projets',
			'workspace.navChannels' => 'Canaux',
			'workspace.navGroups' => 'Groupes',
			'workspace.pickerTitle' => 'Mes espaces de travail',
			'workspace.switchWorkspace' => 'Changer d\'espace de travail',
			'workspace.pickerEmptyTitle' => 'Aucun espace de travail pour le moment',
			'workspace.pickerEmptySubtitle' => 'Créez un espace de travail et lancez la collaboration d\'équipe en 3 minutes (crée automatiquement le canal Announcements et le groupe General)',
			'workspace.archivedBadge' => 'Archivé',
			'workspace.emptyNoWorkspace' => 'Sélectionnez ou créez d\'abord un espace de travail',
			'workspace.experienceModePersonal' => 'Personnel',
			'workspace.switchToPersonal' => 'Passer en mode personnel',
			'workspace.createTitle' => 'Créer un espace de travail',
			'workspace.createDesc' => 'Une seule création automatise tout : l\'espace de travail, votre adhésion en tant que membre Owner, le canal Announcements et le groupe General. Tout réussit ou tout est annulé.',
			'workspace.createNameLabel' => 'Nom de l\'espace de travail',
			'workspace.createNameHint' => 'Ex. : groupe projet de refonte du site web',
			'workspace.createNameRequired' => 'Le nom de l\'espace de travail est requis',
			'workspace.createSubmit' => 'Créer',
			'workspace.createEntry' => 'Créer un espace de travail',
			'workspace.createSuccess' => 'Espace de travail créé avec succès',
			'workspace.createIdempotentHit' => 'Un espace de travail du même nom existe déjà, entrez-y directement',
			'workspace.createTemplateTitle' => 'Initialisation automatique à venir',
			'workspace.createTemplateChannel' => 'Canal Announcements (vous en devenez publieur et abonné)',
			'workspace.createTemplateGroup' => 'Groupe General (vous devenez membre du groupe)',
			'workspace.createTemplateOwner' => 'Vous devenez Owner de l\'espace de travail (membre de l\'espace de travail)',
			'workspace.overviewTitle' => 'Vue d\'ensemble',
			'workspace.overviewResources' => 'Résumé des ressources',
			'workspace.overviewPinnedContent' => 'Contenus épinglés des canaux',
			'workspace.overviewPinnedEmpty' => 'Aucun contenu épinglé dans les canaux pour le moment ; les annonces de groupe ne sont pas agrégées ici (elles appartiennent à chaque groupe)',
			'workspace.overviewRecentFiles' => 'Fichiers récents',
			'workspace.overviewRecentFilesEmpty' => 'Les fichiers récemment téléversés s\'afficheront ici ; vous pouvez aussi consulter les pièces jointes dans chaque canal',
			'workspace.membersTitle' => 'Membres de l\'espace de travail',
			'workspace.membersCountLabel' => ({required Object count}) => '${count} membres',
			'workspace.membersEmpty' => 'Aucun membre dans l\'espace de travail',
			'workspace.membersEmptySubtitle' => 'Invitez des utilisateurs inscrits à devenir membres de l\'espace de travail (Owner / Member / Guest)',
			'workspace.membersViewAll' => 'Tout afficher',
			'workspace.projectsEmptyTitle' => 'Aucun projet pour le moment',
			'workspace.projectsEmptySubtitle' => 'Les projets servent à suivre des objectifs de livraison clairs ; cela vaut aussi pour les espaces de travail communautaires composés uniquement de canaux et de groupes',
			'workspace.channelsEmptyTitle' => 'Aucun canal d\'espace de travail pour le moment',
			'workspace.channelsEmptySubtitle' => 'Les canaux servent à publier du contenu en continu (annonces/documents) ; pour discuter, rendez-vous dans les groupes',
			'workspace.channelTileSubtitle' => ({required Object count}) => '${count} abonnés',
			'workspace.channelDetailTitle' => 'Canal',
			'workspace.groupsEmptyTitle' => 'Vous n\'avez encore rejoint aucun groupe de l\'espace de travail',
			'workspace.groupsEmptySubtitle' => 'Les groupes sont l\'espace de discussion en temps réel de l\'espace de travail (seule entrée pour discuter)',
			'workspace.groupTileSubtitle' => ({required Object count}) => '${count} membres du groupe',
			'workspace.inviteTitle' => 'Inviter des membres dans l\'espace de travail',
			'workspace.inviteDesc' => 'Seuls les utilisateurs inscrits peuvent être invités ; rejoindre l\'espace de travail n\'entraîne ni adhésion automatique aux groupes ni abonnement aux canaux — possibilité de rejoindre en même temps le groupe General et d\'envoyer une invitation au canal Announcements',
			'workspace.inviteSearchHint' => 'Rechercher par nom d\'utilisateur / ID utilisateur',
			'workspace.inviteEntry' => 'Inviter des membres dans l\'espace de travail',
			'workspace.inviteJoinGroupOption' => 'Rejoindre également le groupe General (devenir membre du groupe)',
			'workspace.inviteSubscribeChannelOption' => 'Envoyer également une invitation au canal Announcements',
			'workspace.inviteOptionUnavailable' => 'Ressource correspondante introuvable, option indisponible',
			'workspace.inviteSubmit' => 'Envoyer l\'invitation',
			'workspace.inviteResultsTitle' => 'Résultats (trois indépendants)',
			'workspace.inviteResultWorkspace' => 'Rejoindre l\'espace de travail (devenir membre de l\'espace de travail)',
			'workspace.inviteResultGroup' => 'Rejoindre le groupe General (devenir membre du groupe)',
			'workspace.inviteResultChannel' => 'Envoyer une invitation au canal Announcements (le destinataire devient abonné après acceptation)',
			'workspace.resultIdle' => 'Non exécuté',
			'workspace.resultRunning' => 'En cours',
			'workspace.resultSuccess' => 'Succès',
			'workspace.resultFailed' => 'Échec',
			'workspace.joinEntry' => 'Rejoindre un espace de travail',
			'workspace.joinByTeamCode' => 'Rejoindre un espace par code d\'équipe',
			'workspace.joinTitle' => 'Rejoindre un espace de travail',
			'workspace.joinDesc' => 'Saisissez le code d\'équipe pour rejoindre l\'espace de travail',
			'workspace.joinCodeLabel' => 'Code d\'équipe',
			'workspace.joinCodeHint' => '8 caractères (lettres majuscules ou chiffres)',
			'workspace.joinSubmit' => 'Rejoindre',
			'workspace.joinSuccess' => ({required Object name}) => 'Vous avez rejoint « ${name} »',
			'workspace.joinAlreadyMember' => 'Vous êtes déjà dans cet espace de travail',
			'workspace.joinInvalidCode' => 'Code d\'équipe invalide ou non valable',
			'workspace.joinExpiredCode' => 'Code d\'équipe expiré',
			'workspace.inviteCodeSectionTitle' => 'Invitation par code d\'équipe',
			'workspace.inviteCodeGenerate' => 'Générer un code d\'équipe',
			'workspace.inviteCodeCopy' => 'Copier',
			'workspace.inviteCodeRevoke' => 'Révoquer',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => 'Valable jusqu\'au ${expiresAt}',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => 'Retirer le membre de l\'espace de travail ${name}',
			'workspace.removeMemberDesc' => 'Après le retrait, son accès à l\'espace de travail prend fin ; s\'il lui reste des tâches inachevées ou des projets dont il est responsable, le serveur renverra une liste de conflits et annulera ce retrait',
			'workspace.removeMemberConfirm' => 'Confirmer le retrait',
			'workspace.changeRoleTitle' => ({required Object name}) => 'Modifier le rôle d\'espace de travail de ${name}',
			'workspace.transferTitle' => ({required Object name}) => 'Transférer le rôle d\'Owner principal à ${name}',
			'workspace.transferDesc' => 'Après le transfert, vous deviendrez un membre ordinaire de l\'espace de travail (Member) et il obtiendra tous les droits de gouvernance',
			'workspace.transferConfirm' => 'Confirmer le transfert',
			'workspace.governanceTitle' => 'Gouvernance de l\'espace de travail',
			'workspace.brandingEntry' => 'Paramètres de marque (nom / Logo / couleur principale)',
			'workspace.archiveEntry' => 'Archiver l\'espace de travail',
			'workspace.restoreEntry' => 'Restaurer l\'espace de travail',
			'workspace.archiveTitle' => 'Archiver l\'espace de travail',
			'workspace.archiveDesc' => 'Après archivage, tous les membres passent en lecture seule (les écritures sont refusées par le serveur) ; restauration possible à tout moment',
			'workspace.archiveConfirm' => 'Confirmer l\'archivage',
			'workspace.restoreTitle' => 'Restaurer l\'espace de travail',
			'workspace.restoreDesc' => 'Après restauration, l\'espace de travail redevient accessible en lecture et en écriture',
			'workspace.restoreConfirm' => 'Confirmer la restauration',
			'workspace.archivedBanner' => 'Espace de travail archivé : le contenu reste consultable, les écritures sont désactivées ; l\'Owner peut restaurer depuis la page des membres',
			'workspace.brandingTitle' => 'Marque de l\'espace de travail',
			'workspace.brandingNameLabel' => 'Nom de marque',
			'workspace.brandingLogoLabel' => 'URL du Logo',
			'workspace.brandingLogoHint' => 'https://… (URL de l\'image du Logo de l\'espace de travail)',
			'workspace.brandingColorLabel' => 'Couleur principale primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => 'Seuls #RRGGBB / #AARRGGBB sont pris en charge ; une valeur invalide retombe sur la couleur du thème par défaut',
			'workspace.brandingColorInvalid' => 'Format de couleur principale invalide, seuls #RRGGBB / #AARRGGBB sont pris en charge',
			'workspace.brandingSaved' => 'Paramètres de marque enregistrés',
			'workspace.brandingPreview' => 'Aperçu de la couleur principale',
			'workspace.brandingPreviewApplied' => 'La couleur principale actuelle prendra effet dans l\'espace de travail',
			'workspace.brandingPreviewFallback' => 'Non défini ou valeur invalide : la couleur du thème par défaut est utilisée',
			'workspace.projectCreateEntry' => 'Nouveau projet',
			'workspace.projectCreateTitle' => 'Nouveau projet',
			'workspace.projectNameLabel' => 'Nom du projet',
			'workspace.projectNameHint' => 'Ex. : refonte du site web',
			'workspace.projectNameRequired' => 'Le nom du projet est requis',
			'workspace.projectDescLabel' => 'Description du projet (facultatif)',
			'workspace.projectDescHint' => 'Que doit livrer ce projet ?',
			'workspace.projectSubmit' => 'Créer',
			'workspace.projectCreateSuccess' => 'Projet créé avec succès',
			'workspace.projectDetailTitle' => 'Détails du projet',
			'workspace.projectOwnerLabel' => 'Responsable',
			'workspace.projectStatusLabel' => 'Statut',
			'workspace.projectStatusActive' => 'En cours',
			'workspace.projectStatusDone' => 'Terminé',
			'workspace.projectMarkDone' => 'Marquer comme terminé',
			'workspace.projectReopen' => 'Rouvrir le projet',
			'workspace.projectStatusChanged' => 'Statut du projet mis à jour',
			'workspace.projectTasksSection' => 'Tâches',
			'workspace.taskNewEntry' => 'Nouvelle tâche',
			'workspace.taskFormCreateTitle' => 'Nouvelle tâche',
			'workspace.taskFormEditTitle' => 'Modifier la tâche',
			'workspace.taskTitleLabel' => 'Titre de la tâche',
			'workspace.taskTitleRequired' => 'Le titre de la tâche est requis',
			'workspace.taskAssigneeLabel' => 'Responsable (membre de l\'espace de travail)',
			'workspace.taskAssigneeNone' => 'Ne pas affecter pour l\'instant',
			'workspace.taskAssigneeRefresh' => 'Actualiser les candidats responsables',
			'workspace.taskSubmitCreate' => 'Créer la tâche',
			'workspace.taskSubmitSave' => 'Enregistrer',
			'workspace.taskCreatedToast' => 'Tâche créée',
			'workspace.taskExistingToast' => 'Une tâche du même titre existe déjà, la tâche existante est utilisée directement',
			'workspace.taskUpdatedToast' => 'Tâche enregistrée',
			'workspace.taskFilterAll' => 'Tout',
			'workspace.taskStatusTodo' => 'À faire',
			'workspace.taskStatusDoing' => 'En cours',
			'workspace.taskStatusReview' => 'En revue',
			'workspace.taskStatusDone' => 'Terminé',
			'workspace.taskAdvanceTo' => ({required Object status}) => 'Faire avancer vers « ${status} »',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => 'Replacer ${title} à…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => 'Déplacé vers « ${status} »',
			'workspace.taskEmptyTitle' => 'Aucune tâche pour le moment',
			'workspace.taskEmptySubtitle' => 'Suivez l\'exécution en quatre états : à faire → en cours → en revue → terminé',
			'workspace.projectsLoadMore' => 'Charger plus',
			'workspace.projectW2SectionTitle' => 'Collaboration du projet',
			'workspace.projectMembersEntry' => 'Membres',
			'workspace.projectMilestonesEntry' => 'Jalons',
			'workspace.projectChannelsEntry' => 'Canaux du projet',
			'workspace.projectInsightsEntry' => 'Agrégation de contenus',
			'workspace.projectNoPermission' => 'Accès refusé : seuls les membres du projet, le responsable du projet ou l\'Owner de l\'espace de travail peuvent consulter',
			'workspace.projectGuestReadonly' => 'En tant qu\'invité (Guest), accès en lecture seule au projet',
			'workspace.projectLoadMore' => 'Charger plus',
			'workspace.projectMembersTitle' => 'Membres du projet',
			'workspace.projectMemberEmptyTitle' => 'Aucun membre du projet pour le moment',
			'workspace.projectMemberEmptySubtitle' => 'Le responsable du projet peut inviter des utilisateurs inscrits à rejoindre ce projet',
			'workspace.projectMemberInviteTitle' => 'Inviter des membres au projet',
			'workspace.projectMemberInviteFieldHint' => 'ID de l\'utilisateur inscrit à inviter',
			'workspace.projectMemberInviteInvalidUid' => 'Veuillez saisir un ID utilisateur valide',
			'workspace.projectMemberInviteSubmit' => 'Inviter',
			'workspace.projectMemberInviteSuccess' => 'Ajouté aux membres du projet',
			'workspace.projectMemberInviteExisting' => 'Cet utilisateur est déjà membre du projet',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'Retirer le membre du projet ${name}',
			'workspace.projectMemberRemoveConfirmDesc' => 'Après le retrait, l\'utilisateur perdra l\'accès au contenu de ce projet (réinvitation possible)',
			'workspace.projectMemberRemoveSubmit' => 'Retirer',
			'workspace.projectMemberRemovedToast' => 'Membre retiré',
			'workspace.projectMemberAlreadyRemovedToast' => 'Cet utilisateur n\'est plus membre du projet',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'Transférer la responsabilité du projet à ${name}',
			'workspace.projectMemberTransferDesc' => 'Après le transfert, il obtiendra le contrôle total de ce projet',
			'workspace.projectMemberTransferConfirm' => 'Confirmer le transfert',
			'workspace.projectMemberTransferDoneToast' => 'Responsable du projet transféré',
			'workspace.projectMilestonesTitle' => 'Jalons',
			'workspace.projectMilestoneEmptyTitle' => 'Aucun jalon pour le moment',
			'workspace.projectMilestoneEmptySubtitle' => 'Marquez les étapes clés du projet avec des jalons (planifié → atteint, sans retour arrière)',
			'workspace.projectMilestoneCreateTitle' => 'Nouveau jalon',
			'workspace.projectMilestoneNameLabel' => 'Nom',
			'workspace.projectMilestoneNameRequired' => 'Le nom du jalon est requis',
			'workspace.projectMilestoneDueDateLabel' => 'Date d\'échéance (YYYY-MM-DD, facultatif)',
			'workspace.projectMilestoneDueDateInvalid' => 'Le format de date doit être YYYY-MM-DD',
			'workspace.projectMilestoneCreateSubmit' => 'Créer',
			'workspace.projectMilestoneCreatedToast' => 'Jalon créé',
			'workspace.projectMilestoneFilterAll' => 'Tous',
			'workspace.projectMilestoneFilterPlanned' => 'Planifiés',
			'workspace.projectMilestoneFilterReached' => 'Atteints',
			'workspace.projectMilestoneReach' => 'Marquer comme atteint',
			'workspace.projectMilestoneReachedToast' => 'Jalon atteint',
			'workspace.projectMilestoneAlreadyReachedToast' => 'Ce jalon est déjà atteint',
			'workspace.projectMilestoneReachedHint' => 'Atteint (irréversible)',
			'workspace.projectMilestoneDueLabel' => 'Échéance',
			'workspace.projectChannelsTitle' => 'Canaux du projet',
			'workspace.projectChannelEmptyTitle' => 'Aucun canal associé pour le moment',
			'workspace.projectChannelEmptySubtitle' => 'Une fois un canal de l\'espace de travail associé, ses contenus épinglés et ses publications récentes sont agrégés dans ce projet',
			'workspace.projectChannelLinkTitle' => 'Sélectionner les canaux à associer',
			'workspace.projectChannelNoCandidate' => 'Aucun canal candidat à associer',
			'workspace.projectChannelLinkedToast' => 'Canal associé',
			'workspace.projectChannelLinkExistingToast' => 'Ce canal est déjà associé',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => 'Dissocier ${name}',
			'workspace.projectChannelUnlinkDesc' => 'Après la dissociation, le contenu de ce canal ne sera plus agrégé dans ce projet',
			'workspace.projectChannelUnlinkSubmit' => 'Dissocier',
			'workspace.projectChannelUnlinkedToast' => 'Dissocié',
			'workspace.projectInsightsTabPinned' => 'Messages épinglés',
			'workspace.projectInsightsTabResources' => 'Liens de ressources',
			'workspace.projectInsightsTabActivity' => 'Activité du projet',
			'workspace.projectInsightsTabPosts' => 'Publications liées',
			'workspace.projectInsightsPinnedEmpty' => 'Aucun contenu épinglé dans les canaux associés',
			'workspace.projectInsightsResourcesEmpty' => 'Aucun lien de ressource pour le projet',
			'workspace.projectInsightsActivityEmpty' => 'Aucune activité pour le projet',
			'workspace.projectInsightsPostsEmpty' => 'Aucune publication dans les canaux associés',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => 'Publié par ${name}',
			'workspace.advancedFeatures' => 'Fonctions avancées',
			'workspace.assistantEntry' => 'Assistant IA',
			'workspace.comingSoon' => 'Bientôt disponible',
			'workspace.createOrJoinEnterprise' => 'Créer ou rejoindre une organisation',
			'workspace.featureComingSoon' => 'Fonctionnalité en développement',
			'workspace.filterDm' => 'Messages privés',
			'workspace.filterEdit' => 'Modifier',
			'workspace.filterEmptyTitle' => 'Aucune conversation correspondante',
			'workspace.filterExternalChat' => 'Discussions externes',
			'workspace.filterFlagged' => 'Marqués',
			'workspace.filterInternalChat' => 'Discussions internes',
			'workspace.filterMentions' => 'Mentions',
			'workspace.filterUnread' => 'Non lus',
			'workspace.filterUnreadEmptyTitle' => 'Aucune conversation non lue',
			'workspace.myCard' => 'Ma carte',
			'workspace.orgUnverified' => 'Non vérifiée',
			'workspace.recordFaceChat' => 'Enregistrer la discussion en face à face',
			'workspace.smartSummary' => 'Résumé intelligent',
			'workspace.tabSchedule' => 'Agenda',
			'workspace.tabTodo' => 'À faire',
			'workspace.takeABreak' => 'Faites une pause',
			'workspace.todoEmptyTitle' => 'Aucune tâche',
			'workspace.contentProtectedPending' => 'Contenu temporairement masqué, en attente de réautorisation',
			'workspace.contentProtectedRetry' => 'Revérifier',
			'workspace.contentRevoked' => 'Vous n\'avez plus accès à ce contenu d\'espace de travail',
			_ => null,
		};
	}
}
