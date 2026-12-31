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
class TranslationsItIt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsItIt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.itIt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it-IT>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsItIt _root = this; // ignore: unused_field

	@override 
	TranslationsItIt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsItIt(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$it_IT account = _Translations$account$it_IT._(_root);
	@override late final _Translations$agent$it_IT agent = _Translations$agent$it_IT._(_root);
	@override late final _Translations$agentTask$it_IT agentTask = _Translations$agentTask$it_IT._(_root);
	@override late final _Translations$appeal$it_IT appeal = _Translations$appeal$it_IT._(_root);
	@override late final _Translations$attachmentManager$it_IT attachmentManager = _Translations$attachmentManager$it_IT._(_root);
	@override late final _Translations$billing$it_IT billing = _Translations$billing$it_IT._(_root);
	@override late final _Translations$channel$it_IT channel = _Translations$channel$it_IT._(_root);
	@override late final _Translations$chat$it_IT chat = _Translations$chat$it_IT._(_root);
	@override late final _Translations$common$it_IT common = _Translations$common$it_IT._(_root);
	@override late final _Translations$complaint$it_IT complaint = _Translations$complaint$it_IT._(_root);
	@override late final _Translations$complaintReason$it_IT complaintReason = _Translations$complaintReason$it_IT._(_root);
	@override late final _Translations$contact$it_IT contact = _Translations$contact$it_IT._(_root);
	@override late final _Translations$customerService$it_IT customerService = _Translations$customerService$it_IT._(_root);
	@override late final _Translations$discovery$it_IT discovery = _Translations$discovery$it_IT._(_root);
	@override late final _Translations$enterpriseAnnouncements$it_IT enterpriseAnnouncements = _Translations$enterpriseAnnouncements$it_IT._(_root);
	@override late final _Translations$enterpriseApp$it_IT enterpriseApp = _Translations$enterpriseApp$it_IT._(_root);
	@override late final _Translations$enterpriseOa$it_IT enterpriseOa = _Translations$enterpriseOa$it_IT._(_root);
	@override late final _Translations$error$it_IT error = _Translations$error$it_IT._(_root);
	@override late final _Translations$group$it_IT group = _Translations$group$it_IT._(_root);
	@override late final _Translations$groupCategory$it_IT groupCategory = _Translations$groupCategory$it_IT._(_root);
	@override late final _Translations$groupDiscovery$it_IT groupDiscovery = _Translations$groupDiscovery$it_IT._(_root);
	@override late final _Translations$groupList$it_IT groupList = _Translations$groupList$it_IT._(_root);
	@override late final _Translations$groupSchedule$it_IT groupSchedule = _Translations$groupSchedule$it_IT._(_root);
	@override late final _Translations$groupTag$it_IT groupTag = _Translations$groupTag$it_IT._(_root);
	@override late final _Translations$groupTask$it_IT groupTask = _Translations$groupTask$it_IT._(_root);
	@override late final _Translations$groupVote$it_IT groupVote = _Translations$groupVote$it_IT._(_root);
	@override late final _Translations$main$it_IT main = _Translations$main$it_IT._(_root);
	@override late final _Translations$mention$it_IT mention = _Translations$mention$it_IT._(_root);
	@override late final _Translations$momentFriendPicker$it_IT momentFriendPicker = _Translations$momentFriendPicker$it_IT._(_root);
	@override late final _Translations$momentNotify$it_IT momentNotify = _Translations$momentNotify$it_IT._(_root);
	@override late final _Translations$organization$it_IT organization = _Translations$organization$it_IT._(_root);
	@override late final _Translations$passport$it_IT passport = _Translations$passport$it_IT._(_root);
	@override late final _Translations$splash$it_IT splash = _Translations$splash$it_IT._(_root);
	@override late final _Translations$talkRecord$it_IT talkRecord = _Translations$talkRecord$it_IT._(_root);
	@override late final _Translations$welcome$it_IT welcome = _Translations$welcome$it_IT._(_root);
	@override late final _Translations$workspace$it_IT workspace = _Translations$workspace$it_IT._(_root);
}

// Path: account
class _Translations$account$it_IT extends Translations$account$zh_CN {
	_Translations$account$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get account => 'Account';
	@override String get accountSecurity => 'Sicurezza account';
	@override String get avatar => 'Avatar';
	@override String get accountSecurityEnhance => 'Migliora la sicurezza dell\'account';
	@override String get bindMobile => 'Collega numero di telefono';
	@override String get bindMobileFor => 'Usato per accedere, recuperare la password e ricevere notifiche importanti';
	@override String get linkEmail => 'Collega email';
	@override String get linkEmailFor => 'Usato per accedere, verificare l\'identità e ricevere bollette';
	@override String get codeSentToEmail => 'Codice di verifica inviato all\'email';
	@override String get codeSentToMobile => 'Codice di verifica inviato al telefono';
	@override String get currentDevice => 'Dispositivo corrente';
	@override String get deviceAvailableSpace => 'Spazio disponibile dispositivo';
	@override String get deviceList => 'Lista dispositivi';
	@override String get deviceName => 'Nome dispositivo';
	@override String get deviceType => 'Tipo dispositivo';
	@override String get deviceUsedSpace => 'Spazio utilizzato dispositivo';
	@override String get email => 'Email';
	@override String get forgotPassword => 'Password dimenticata?';
	@override String get gender => 'Genere';
	@override String get groupQrcode => 'Codice QR gruppo';
	@override String get hintLoginAccount => 'Account/Email';
	@override String get logOut => 'Disconnetti';
	@override String get areYouSureLogOut => 'Sei sicuro di volerti disconnettere?';
	@override String get login => 'Accedi';
	@override String get loginDeviceManagement => 'Gestione dispositivi di accesso';
	@override String get loginEmail => 'Email di accesso';
	@override String get logoutAccount => 'Disattiva account';
	@override String get mobile => 'Cellulare';
	@override String get mobileQuickLogin => 'Accesso rapido';
	@override String get myAccount => 'Il mio account';
	@override String get myQrcode => 'Il mio codice QR';
	@override String get newPassword => 'Nuova password';
	@override String get newlyRegisteredPeople => 'Persone appena registrate';
	@override String get nickname => 'Nickname';
	@override String get nicknameHint => 'Inserisci nickname';
	@override String get password => 'Password';
	@override String get recoverPassword => 'Recupera password';
	@override String get birthday => 'Compleanno';
	@override String get region => 'Regione';
	@override String get retypePassword => 'Reinserisci password';
	@override String get scanQrCode => 'Scansiona codice QR';
	@override String get setNickname => 'Imposta nickname';
	@override String get signature => 'Firma';
	@override String get signup => 'Registrati';
	@override String get sourceQrcode => 'Aggiungi scansionando';
	@override String get changeEmail => 'Modifica email';
	@override String get bindEmail => 'Collega email';
	@override String get currentEmail => 'Email attuale';
	@override String get setPassword => 'Imposta password';
	@override String get setLoginPassword => 'Imposta password di accesso';
	@override String get enhanceAccountSecurity => 'Migliora sicurezza account';
	@override String get passwordLengthRequirement => 'La lunghezza della password è di 4-32 caratteri arbitrari';
	@override String passwordMinLength({required Object min}) => 'La password deve essere di almeno ${min} caratteri';
	@override String get pleaseEnterPassword => 'Inserisci password';
	@override String get changeMobile => 'Cambia numero di telefono';
	@override String get currentMobile => 'Numero di telefono attuale';
	@override String get newMobile => 'Nuovo numero di telefono';
	@override String get enterMobileHint => 'Inserisci numero di telefono';
	@override String get privacyLogoutAccount => 'Disattiva account';
	@override String get wallet => 'Portafoglio';
	@override String get changeLoginPassword => 'Modifica password di accesso';
	@override String get otherDevice => 'Altro dispositivo';
	@override String get loginPassword => 'Password di accesso';
	@override String get loginPasswordDesc => 'Usata per accedere all\'account IMBoy';
	@override String get oldPassword => 'Vecchia password';
	@override String get enterOldPassword => 'Inserisci la vecchia password';
	@override String get enterNewPassword => 'Inserisci nuova password';
	@override String get enterNewPasswordAgain => 'Inserisci di nuovo la nuova password';
	@override String get myQRCode => 'Il mio codice QR';
	@override String get profile => 'Profilo';
	@override String get setGender => 'Imposta genere';
	@override String get setBirthday => 'Imposta compleanno';
	@override String get nicknameRules => '• Lunghezza nickname: 2-24 caratteri • Non può contenere solo spazi bianchi o emoji • Non può contenere parole sensibili • Le modifiche saranno riflesse in tutte le chat';
	@override String get refreshDeviceKey => 'Aggiorna chiave dispositivo';
	@override String get refreshDeviceKeyHint => 'Se i messaggi non si decifrano, aggiorna la chiave qui';
	@override String get refreshingDeviceKey => 'Aggiornamento chiave...';
	@override String get deviceKeyRefreshed => 'Chiave aggiornata';
	@override String get rechargeTitle => 'Ricarica';
	@override String get rechargeAmountHint => 'Importo (yuan), 0.01–10000';
	@override String get rechargeAmountExample => 'es. 100';
	@override String get e2eeDeviceIdLabel => 'ID dispositivo';
	@override String get webQRLoginTitle => 'Accesso via QR code';
	@override String get webQRLoginHint => 'Scansiona il QR code con l\'app ImBoy';
	@override String get webSwitchToPassword => 'Accesso con password';
	@override String get webPasswordLoginTitle => 'Accesso account';
	@override String get webAccountHint => 'Account/mobile/email';
	@override String get webPasswordHint => 'Password';
	@override String get pleaseRelogin => 'Riaccedi';
	@override String get otherLoginMethods => 'Altri metodi di accesso';
	@override late final _Translations$account$alipaySim$it_IT alipaySim = _Translations$account$alipaySim$it_IT._(_root);
	@override String get logoutCancelledNote => 'Richiesta di disattivazione ritirata';
	@override String logoutPendingBanner({required Object date}) => 'Richiesta di disattivazione inviata, completamento previsto per il ${date}';
	@override String get logoutPendingHeader => 'Stato della richiesta di disattivazione';
	@override String get logoutCancelRequest => 'Annulla richiesta di disattivazione';
	@override String get logoutRetainedHeader => 'Informativa sulla conservazione dei dati';
	@override String get logoutRetainedNote => 'Al termine dell\'eliminazione: i log di audit e i record finanziari verranno conservati per obbligo di legge e anonimizzati; i gruppi/aree di lavoro/canali di tua proprietà saranno trasferiti prioritariamente ai membri successori';
	@override String get payCancelled => 'Pagamento annullato';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodComingSoon => 'Questo metodo di pagamento sarà disponibile a breve, restate sintonizzati';
	@override String get payMethodMock => 'Pagamento simulato (ambiente di sviluppo)';
	@override String get payMethodTitle => 'Seleziona metodo di pagamento';
	@override String get payMethodWallet => 'Saldo del portafoglio';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get bindAlipay => 'Collega Alipay';
	@override String get unbindAlipay => 'Scollega';
	@override String get confirmUnbindAlipay => 'Conferma scollegamento';
	@override String get loginHistoryTitle => 'Cronologia degli accessi';
	@override String loginHistorySelected({required Object account}) => 'Account selezionato: ${account}';
	@override String get loginHistoryChooseToClear => 'Seleziona un account salvato prima di cancellarne i dati';
	@override String get loginHistoryClear => 'Cancella i dati locali dell’account selezionato';
	@override String get loginHistoryClearTitle => 'Cancellare i dati locali di questo account?';
	@override String get loginHistoryClearConfirm => 'Conferma pulizia';
	@override String loginHistoryClearBody({required Object account}) => 'Cancellare tutti i dati locali dell’account «${account}» su questo dispositivo? Dopo la pulizia dovrai accedere di nuovo. L’account e i suoi dati sul server non verranno eliminati.';
	@override String get loginHistoryClearFailed => 'Pulizia non completata';
	@override String get loginHistoryIdentityUnavailable => 'Accedi una volta a questo account, poi esci e riprova. Questa vecchia voce non consente di identificare l’account con certezza, quindi nessun dato è stato cancellato.';
	@override String get loginHistoryCleanupBusy => 'Esci dall’account attuale e attendi la fine di eventuali operazioni di accesso o pulizia, poi riprova.';
	@override String get loginHistorySharedData => 'Questo account condivide dati locali con un altro ambiente di accesso e al momento non può essere ripulito separatamente.';
	@override String get loginHistoryOwnershipUnavailable => 'Questo dispositivo contiene vecchi dati condivisi che non possono essere associati con certezza a un account. Nessun dato è stato cancellato. Per non compromettere altri account, risolvi prima la situazione dei vecchi dati e riprova.';
	@override String get switchAccount => 'Cambia account';
}

// Path: agent
class _Translations$agent$it_IT extends Translations$agent$zh_CN {
	_Translations$agent$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'Assistenti IA';
	@override String get transparencyBanner => 'Tutti i membri qui sono assistenti IA, chiaramente identificati. Nelle chat crittografate ci sono solo persone reali.';
	@override String get searchHint => 'Cerca assistenti';
	@override String get emptyTitle => 'Nessun assistente IA al momento. Torna più tardi.';
	@override String get searchEmpty => 'Nessun assistente corrispondente';
	@override String get sendMessage => 'Messaggio';
	@override String get badgeAi => 'IA';
	@override String get badgeOfficial => 'Ufficiale';
	@override String get badgeAiA11y => 'Assistente IA';
	@override String get badgeOfficialA11y => 'Account ufficiale';
	@override String get legacyBotGoPlaza => 'Vai alla piazza degli assistenti IA';
	@override String get legacyBotMigrated => 'L\'ingresso di questo bot è stato aggiornato: vai alla piazza degli assistenti IA per parlare con gli assistenti';
}

// Path: agentTask
class _Translations$agentTask$it_IT extends Translations$agentTask$zh_CN {
	_Translations$agentTask$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Attività IA';
	@override String get working => 'In esecuzione';
	@override String get submitted => 'Inviato';
	@override String get progress => 'In corso';
	@override String get completed => 'Completata';
	@override String get failed => 'Non riuscita';
	@override String get cancelled => 'Annullata';
	@override String get awaitingApproval => 'In attesa di approvazione';
	@override String get approve => 'Approva';
	@override String get reject => 'Rifiuta';
}

// Path: appeal
class _Translations$appeal$it_IT extends Translations$appeal$zh_CN {
	_Translations$appeal$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sanzioni e ricorsi';
	@override String get actionsSection => 'Sanzioni su di me';
	@override String get actionsEmpty => 'Nessuna sanzione';
	@override String get appealsSection => 'I miei ricorsi';
	@override String get appealsEmpty => 'Nessun ricorso';
	@override String get dialogTitle => 'Presenta ricorso';
	@override String get reasonPlaceholder => 'Indica il motivo (obbligatorio)';
	@override String get submit => 'Invia';
	@override String get submitFailed => 'Invio non riuscito';
	@override String get appealedTag => 'Ricorso presentato';
	@override String get appealableTag => 'Ricorso possibile';
	@override String get actionWarning => 'Avvertimento';
	@override String get actionGroupMute => 'Silenzio di gruppo';
	@override String get actionGroupKick => 'Rimosso dal gruppo';
	@override String get actionReject => 'Contenuto respinto';
	@override String get actionAccountRestrict => 'Account limitato';
	@override String get actionContentRemoval => 'Contenuto rimosso';
	@override String get statusPending => 'In revisione';
	@override String get statusAccepted => 'Annullata';
	@override String get statusRejected => 'Confermata';
	@override String get allClearTitle => 'Tutto in ordine';
	@override String get allClearSubtitle => 'Nessuna azione nei tuoi confronti, nessun ricorso necessario.';
}

// Path: attachmentManager
class _Translations$attachmentManager$it_IT extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get allChannels => 'Tutti i canali';
	@override String get allGroups => 'Tutti i gruppi';
	@override String get allPeople => 'Tutti gli autori del caricamento';
	@override String get cacheAction => 'Svuota la cache temporanea';
	@override String get cacheConfirmBody => 'Verrà svuotata la cache temporanea di download e anteprima. Cronologia chat, chiavi di cifratura e allegati aziendali nel cloud non verranno eliminati. Alcuni contenuti dovranno essere riscaricati alla prossima visualizzazione.';
	@override String get cacheConfirmTitle => 'Svuotare la cache temporanea?';
	@override String get cacheFailed => 'Svuotamento della cache non riuscito. Riprova più tardi';
	@override String get centerHint => 'Cerca gli allegati di gruppi, canali e note face-to-face dell\'area di lavoro attuale che sei autorizzato a vedere.';
	@override String get clearFilters => 'Azzera i filtri';
	@override String get clearFiltersAction => 'Azzera i filtri';
	@override String get dateRange => 'Periodo';
	@override String get emptyHint => 'Prova a modificare parole chiave o filtri';
	@override String get emptyLocal => 'Nessun allegato consultabile su questo dispositivo';
	@override String get emptySearch => 'Nessun allegato corrispondente trovato';
	@override String get enterpriseBoundary => 'Gli allegati contrassegnati «Conservazione aziendale» restano nel cloud aziendale e non vengono eliminati svuotando la cache del dispositivo o la cronologia chat. I diritti di visualizzazione restano quelli del gruppo, del canale o della nota face-to-face di origine.';
	@override String get enterpriseHint => 'Scegli un gruppo dell\'area di lavoro attuale per vedere i file nel cloud.';
	@override String get enterpriseRetained => 'Conservazione aziendale';
	@override String get enterpriseTitle => 'Allegati aziendali';
	@override String get enterpriseUnmanaged => 'Fuori conservazione';
	@override String get governanceAction => 'Governance degli allegati';
	@override String get governanceExtendAction => 'Estendi la conservazione';
	@override String get governanceExtendUntil => 'Estendi fino al';
	@override String get governanceHoldAction => 'Applica blocco legale';
	@override String get governanceHoldReason => 'Motivo del blocco (max 200 caratteri)';
	@override String get governancePhysicalPending => 'Un\'eliminazione approvata non significa che il file sia già rimosso; l\'avanzamento reale è visibile nello stato di pulizia.';
	@override String get governancePurgeAction => 'Approva la pulizia';
	@override String get governancePurgeApproved => 'Pulizia approvata';
	@override String get governancePurgeConfirm => 'Approvare la pulizia di questo allegato? Dopo l\'approvazione lo stato di governance è irreversibile. La pulizia inizierà solo se saranno soddisfatte tutte le condizioni di protezione (riferimenti, caricamento, elaborazione).';
	@override String get governanceRefreshConflict => 'La versione del record è cambiata. Aggiorna, verifica e invia di nuovo.';
	@override String get governanceReleaseHoldAction => 'Revoca il blocco legale';
	@override String get groupSource => 'Allegati di gruppo';
	@override String get loadFailed => 'Caricamento degli allegati non riuscito. Riprova';
	@override String get loadMore => 'Carica altri';
	@override String get localOnly => 'Indice locale dei messaggi';
	@override String get moreFailed => 'Impossibile caricare altri allegati. Riprova più tardi.';
	@override String get openSource => 'Vedi il messaggio di origine';
	@override String get organizationCenterHint => 'Cerca gli allegati dell\'azienda che sei autorizzato a vedere, incluse le note face-to-face non assegnate a un\'area di lavoro.';
	@override String get personSearch => 'Nome, account o numero dell\'autore del caricamento';
	@override String get personalBoundary => 'Visibile su questo dispositivo non significa salvato nel cloud. Svuotare la cache conserva l\'indice dei messaggi; dopo l\'eliminazione della cronologia chat nulla viene ripristinato automaticamente. I contenuti cifrati richiedono comunque chiavi disponibili.';
	@override String get personalHint => 'Trova gli allegati in base alla cronologia chat locale. Tocca un file per tornare al messaggio di origine.';
	@override String get personalTitle => 'Allegati sul dispositivo';
	@override String resultCount({required Object count}) => '${count} allegati in totale';
	@override String get retryAction => 'Riprova';
	@override String get searchGroupsHint => 'Cerca gruppi';
	@override String get searchHint => 'Cerca nome allegato';
	@override String get selectChannelTitle => 'Scegli canale';
	@override String get selectGroupTitle => 'Scegli gruppo';
	@override String get sourceAll => 'Tutte le origini';
	@override String get sourceChannels => 'Canali';
	@override String get sourceGroups => 'Gruppi';
	@override String get sourceTalkRecords => 'Note face-to-face';
	@override String get storageHint => 'Qui gestisci lo spazio del dispositivo; per cercare e vedere gli allegati usa gli allegati sul dispositivo.';
	@override String get talkRecordSourceHint => 'Consulta le note face-to-face; riproduzione ed esportazione restano regolati dai diritti sulla nota.';
	@override String get title => 'Allegati';
	@override String get unavailableSource => 'La conversazione di origine non esiste più; impossibile aprire l\'allegato in sicurezza';
}

// Path: billing
class _Translations$billing$it_IT extends Translations$billing$zh_CN {
	_Translations$billing$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Abbonamenti';
	@override String get planPeriodMonthly => 'Mensile';
	@override String get planPeriodYearly => 'Annuale';
	@override String get subscribe => 'Abbonati ora';
	@override String get currentPlan => 'Piano attuale';
	@override String get noPlans => 'Nessun piano ancora disponibile. A breve';
	@override String get loadFailed => 'Caricamento non riuscito. Scorri per riprovare';
	@override String get retry => 'Riprova';
	@override String get paySuccess => 'Abbonamento riuscito';
	@override String get payFailed => 'Pagamento non riuscito';
	@override String get payCancelled => 'Pagamento annullato';
	@override String get payMethodTitle => 'Scegli un metodo di pagamento';
	@override String get payMethodMock => 'Pagamento di test (solo sviluppo)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'Questo metodo di pagamento sarà disponibile a breve';
	@override String get quotaUnlimited => 'Illimitato';
}

// Path: channel
class _Translations$channel$it_IT extends Translations$channel$zh_CN {
	_Translations$channel$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => 'Le immagini selezionate non verranno salvate. Uscire comunque?';
	@override String get title => 'Canali';
	@override String get loading => 'Caricamento...';
	@override String get subscribed => 'Iscritto';
	@override String get managed => 'Gestito';
	@override String get writeArticle => 'Scrivi un post';
	@override String get discover => 'Scopri';
	@override String get create => 'Crea canale';
	@override String get creationRecoveryUnavailable => 'Risultato della creazione sconosciuto, riprova più tardi';
	@override String get searchHint => 'Cerca per nome o ID';
	@override String get noResults => 'Nessun canale trovato';
	@override String get noRecommendedChannels => 'Nessun canale consigliato Controlla più tardi';
	@override String get noSubscribedChannels => 'Nessun canale sottoscritto Scopri altri canali';
	@override String get noManagedChannels => 'Nessun canale gestito Crea un canale per iniziare';
	@override String get subscribers => 'iscritti';
	@override String get subscribe => 'Iscriviti';
	@override String get subscribeSuccess => 'Iscritto con successo';
	@override String get subscribeFailed => 'Iscrizione fallita';
	@override String get unsubscribe => 'Disiscriviti';
	@override String get unsubscribeConfirm => 'Disiscriviti';
	@override String get unsubscribeConfirmDesc => 'Vuoi disiscriverti? Non riceverai più messaggi.';
	@override String get share => 'Condividi';
	@override String get shareNotImplemented => 'Funzione condivisione prossimamente';
	@override String get nameLabel => 'Nome canale';
	@override String get nameHint => 'Inserisci nome canale';
	@override String get nameRequired => 'Nome canale obbligatorio';
	@override String get nameTooLong => 'Il nome non può superare 50 caratteri';
	@override String get descriptionLabel => 'Descrizione';
	@override String get descriptionHint => 'Descrivi il tuo canale (opzionale)';
	@override String get customIdLabel => 'ID personalizzato (opzionale)';
	@override String get customIdHint => 'es: mio_canale';
	@override String get customIdHelper => 'Permette ricerca per ID';
	@override String get customIdInvalid => 'Solo lettere, numeri e underscore';
	@override String get customIdLength => 'Deve essere 4-30 caratteri';
	@override String get typePublic => 'Pubblico';
	@override String get typePrivate => 'Privato';
	@override String get typePublicDesc => 'Tutti possono trovare e iscriversi';
	@override String get typePrivateDesc => 'Accessibile solo tramite link invito';
	@override String get createTips => 'Dopo la creazione potrai inviare messaggi a tutti gli iscritti. Solo gli admin possono pubblicare.';
	@override String get today => 'Oggi';
	@override String get yesterday => 'Ieri';
	@override String get daysAgo => 'giorni fa';
	@override String get messages => 'Messaggi';
	@override String get views => 'Visualizzazioni';
	@override String get editChannel => 'Modifica canale';
	@override String get editChannelNotImplemented => 'Modifica canale disponibile a breve';
	@override String get manageAdmins => 'Gestisci amministratori';
	@override String get manageAdminsNotImplemented => 'Gestione amministratori disponibile a breve';
	@override String get manageSubscribers => 'Gestisci iscritti';
	@override String get manageSubscribersNotImplemented => 'Gestione iscritti disponibile a breve';
	@override String get deleteChannel => 'Elimina canale';
	@override String get deleteChannelConfirm => 'Sei sicuro di voler eliminare questo canale? Questa azione è irreversibile.';
	@override String get deleteChannelNotImplemented => 'Eliminazione canale disponibile a breve';
	@override String get channelDeleted => 'Canale eliminato';
	@override String get deleteChannelFailed => 'Eliminazione canale fallita';
	@override String get writeMessage => 'Scrivi un messaggio...';
	@override String get publishFailed => 'Pubblicazione fallita';
	@override String get pinMessage => 'Fissa messaggio';
	@override String get unpinMessage => 'Rimuovi fissaggio';
	@override String get pinMessageNotImplemented => 'Funzione fissaggio disponibile a breve';
	@override String get unpinMessageNotImplemented => 'Rimozione fissaggio disponibile a breve';
	@override String get messagePinned => 'Messaggio fissato';
	@override String get messageUnpinned => 'Fissaggio rimosso';
	@override String get deleteMessage => 'Elimina messaggio';
	@override String get deleteMessageConfirm => 'Sei sicuro di voler eliminare questo messaggio?';
	@override String get messageDeleted => 'Messaggio eliminato';
	@override String get addAdmin => 'Aggiungi amministratore';
	@override String get addAdminSuccess => 'Amministratore aggiunto con successo';
	@override String get addAdminFailed => 'Impossibile aggiungere amministratore';
	@override String get removeAdmin => 'Rimuovi amministratore';
	@override String get removeAdminConfirm => 'Sei sicuro di voler rimuovere questo amministratore?';
	@override String get removeAdminSuccess => 'Amministratore rimosso';
	@override String get removeAdminFailed => 'Impossibile rimuovere amministratore';
	@override String get changeRole => 'Cambia ruolo';
	@override String get updateRoleSuccess => 'Ruolo aggiornato con successo';
	@override String get updateRoleFailed => 'Impossibile aggiornare ruolo';
	@override String get selectFromContacts => 'Dai contatti';
	@override String get searchContactsHint => 'Cerca nickname o account';
	@override String get noContactsToAdd => 'Tutti gli amici sono già amministratori';
	@override String get selectRole => 'Scegli ruolo';
	@override String get noAdmins => 'Nessun amministratore';
	@override String get roleCreator => 'Creatore';
	@override String get roleAdmin => 'Amministratore';
	@override String get roleAdminDesc => 'Gestisci il canale';
	@override String get roleEditor => 'Editore';
	@override String get roleEditorDesc => 'Pubblica messaggi';
	@override String get searchSubscribers => 'Cerca iscritti';
	@override String get subscriberSearchHint => 'Cerca per nome o ID';
	@override String get noSearchResults => 'Nessun iscritto trovato';
	@override String get noSubscribers => 'Nessun iscritto';
	@override String get removeSubscriber => 'Rimuovi iscritto';
	@override String get removeSubscriberConfirm => 'Sei sicuro di voler rimuovere questo iscritto?';
	@override String get removeSubscriberSuccess => 'Iscritto rimosso';
	@override String get removeSubscriberFailed => 'Impossibile rimuovere iscritto';
	@override String get subscribedAt => 'Iscritto il';
	@override String get viewProfile => 'Vedi profilo';
	@override String get inviteFromContacts => 'Invita amici';
	@override String get inviteSearchHint => 'Cerca nickname o account';
	@override String get noContactsToInvite => 'Tutti gli amici già invitati o iscritti';
	@override String get inviteSuccess => 'Invito inviato';
	@override String get inviteFailed => 'Invito fallito';
	@override String get updateSuccess => 'Canale aggiornato con successo';
	@override String get updateFailed => 'Impossibile aggiornare canale';
	@override String get typeCannotChange => 'Non può essere modificato dopo la creazione';
	@override String get stats => 'Statistiche';
	@override String get shareToChat => 'Invia a un amico';
	@override String get qrcode => 'Codice QR del canale';
	@override String qrcodeTips({required Object days, required Object date}) => 'Codice QR valido per ${days} giorni (fino al ${date})';
	@override String get defaultName => 'Canale senza nome';
	@override String get noMessagesManaged => 'Il canale non ha ancora pubblicato contenuti';
	@override String get noMessagesManagedDesc => 'In quanto proprietario del canale, puoi pubblicare il primo contenuto qui sotto';
	@override String get noMessagesVisitor => 'Iscriviti per vedere i contenuti del canale';
	@override String get noMessagesVisitorDesc => 'I contenuti del canale saranno disponibili dopo l\'iscrizione';
	@override String get noMessagesSubscribed => 'Il canale non ha ancora pubblicato contenuti';
	@override String get noMessagesSubscribedDesc => 'Iscrizione completata! Attendi i nuovi contenuti dell\'autore';
	@override String get continueEditing => 'Continua a modificare';
	@override String get publishFirstContent => 'Pubblica il primo contenuto';
	@override String get noSubscribersDesc => 'Nessun iscritto, condividi il canale con i tuoi amici';
	@override String get emoji => 'Emoji';
	@override String get justNow => 'Proprio ora';
	@override String get minutesAgo => 'min fa';
	@override String get hoursAgo => 'ore fa';
	@override String get weeksAgo => 'settimane fa';
	@override String get visibilityLabel => 'Visibilità';
	@override String get accessTypeLabel => 'Prezzo';
	@override String get accessTypeFree => 'Gratuito';
	@override String get accessTypePaid => 'A pagamento';
	@override String get typePublicPaidDesc => 'Chiunque può scoprire il canale e abbonarsi dopo l\'acquisto';
	@override String get typePrivatePaidDesc => 'Solo gli utenti invitati possono accedere all\'acquisto e abbonarsi dopo il pagamento';
	@override String get addImage => 'Aggiungi immagine';
	@override String get allCategories => 'Tutte';
	@override String get articleBodyHint => 'Scrivi qualcosa… sono supportati grassetto, corsivo, titoli, elenchi e altri formati';
	@override String get cancelOrder => 'Annulla ordine';
	@override String get cancelOrderConfirmMessage => 'Vuoi davvero annullare questo ordine in attesa di pagamento? Dopo l\'annullamento non sarà più possibile pagare.';
	@override String get cancelOrderConfirmTitle => 'Conferma annullamento ordine';
	@override String get cancelOrderSuccess => 'Ordine annullato';
	@override String get channelNotFound => 'Canale inesistente';
	@override String get comment => 'Commento';
	@override String get commentDeleteNoPermission => 'Non hai il permesso di eliminare questo commento';
	@override String get commentFailed => 'Commento non riuscito';
	@override String get coverLabel => 'Copertina';
	@override String get coverSet => 'Impostata come copertina';
	@override String get deleteComment => 'Elimina commento';
	@override String get deleteCommentConfirm => 'Vuoi eliminare questo commento?';
	@override String get formatBold => 'Grassetto';
	@override String get formatHeading => 'Titolo';
	@override String get formatItalic => 'Corsivo';
	@override String get formatLink => 'Link';
	@override String get formatList => 'Elenco';
	@override String get formatQuote => 'Citazione';
	@override String get formatStrikethrough => 'Barrato';
	@override String get like => 'Mi piace';
	@override String get linkTextPlaceholder => 'Testo del link';
	@override String get myOrders => 'I miei ordini';
	@override String get noComments => 'Nessun commento per ora';
	@override String get noOrders => 'Nessun ordine registrato per ora';
	@override String get orderAmount => 'Importo';
	@override String get orderChannel => 'Canale';
	@override String get orderContinuePay => 'Continua il pagamento';
	@override String get orderCreatedAt => 'Data dell\'ordine';
	@override String get orderDetail => 'Dettagli ordine';
	@override String get orderNo => 'N. ordine';
	@override String get orderPaidAt => 'Data del pagamento';
	@override String get orderPaymentMethod => 'Metodo di pagamento';
	@override String get orderStatusCancelled => 'Annullato';
	@override String get orderStatusExpired => 'Scaduto';
	@override String get paywallUnavailable => 'Funzioni a pagamento non disponibili';
	@override String get paywallUnavailableHint => 'I contenuti a pagamento di questo canale non sono ancora disponibili. Riprova più tardi.';
	@override String get orderStatusLabel => 'Stato';
	@override String get orderStatusPaid => 'Pagato';
	@override String get orderStatusPending => 'In attesa di pagamento';
	@override String get orderStatusRefunded => 'Rimborsato';
	@override String get orderStatusRefunding => 'Rimborso in corso';
	@override String get orderSubscriptionPeriod => 'Periodo di iscrizione';
	@override String get orderValidUntil => 'Valido fino al';
	@override String get payAlipay => 'Alipay';
	@override String get payWallet => 'Saldo del portafoglio';
	@override String get payWechat => 'WeChat Pay';
	@override String get preview => 'Anteprima';
	@override String get publish => 'Pubblica';
	@override String get readFull => 'Leggi tutto';
	@override String get refundApply => 'Richiedi rimborso';
	@override String get refundConfirmMessage => 'Vuoi richiedere il rimborso di questo ordine? Dopo il rimborso l\'iscrizione verrà annullata.';
	@override String get refundConfirmTitle => 'Conferma rimborso';
	@override String get refundSuccess => 'Richiesta di rimborso inviata';
	@override String get reply => 'Rispondi';
	@override String get replyTo => 'Risposta a';
	@override String get sortNewest => 'Più recenti';
	@override String get sortPopular => 'Popolari';
	@override String get titleOptional => 'Titolo (opzionale)';
	@override String get writeComment => 'Scrivi un commento...';
	@override String get info => 'Info canale';
	@override String get settings => 'Impostazioni canale';
	@override String get inviteAdmins => 'Invita amministratori';
	@override String get shareToMyStatus => 'Condividi al mio stato';
	@override String get creator => 'Creatore';
	@override String get admin => 'Amministratore';
	@override String get editor => 'Editore';
	@override String get privacyTitle => 'Canali pubblici e privacy';
	@override String get privacyDesc => 'Chiunque può trovare e seguire questo canale. Il tuo numero di telefono resta completamente nascosto agli altri iscritti e agli amministratori.';
	@override String get aboutThisChannel => 'Info su questo canale';
	@override String get changePhoto => 'Modifica foto';
	@override String get addPhoto => 'Aggiungi foto';
	@override String get addDescription => 'Aggiungi descrizione';
	@override String channelCreated({required Object name}) => 'Canale "${name}" creato';
	@override String startGrowing({required Object name}) => 'Fai crescere "${name}"';
	@override String shareInviteText({required Object name, required Object url}) => 'Venite a seguire il mio canale "${name}": ${url}';
	@override String get discussion => 'Discussione';
	@override String get joinDiscussion => 'Partecipa alla discussione';
	@override String get discussionIneligible => 'Iscriviti a questo canale per unirti al suo gruppo di discussione';
	@override String get essence => 'In evidenza';
	@override String get allPosts => 'Tutti i post';
	@override String get editPostTags => 'Modifica tag';
	@override String get linkTitle => 'Link del canale';
	@override String get copyLink => 'Copia link';
	@override String get shareLink => 'Condividi link';
	@override String get linkAccessHint => 'Il link apre il canale. Accesso e iscrizione restano soggetti alle autorizzazioni del canale. I canali aziendali sono riservati ai membri autorizzati.';
	@override String get personalChannelLabel => 'Canale personale';
	@override String get enterpriseChannelLabel => 'Canale aziendale interno';
	@override String get subscribePending => 'Iscrizione riuscita; aggiornamento in corso';
	@override String get subscribeRefresh => 'Aggiorna iscrizione';
	@override String unseenUpdatesBanner({required Object count}) => '${count} nuovi aggiornamenti';
	@override String get editLeaveUnsaved => 'Le modifiche non sono salvate. Scartarle e uscire?';
	@override String get avatarNotUploaded => 'La foto del profilo non è stata caricata. Riprova o ripristinala prima di salvare.';
	@override String get restoreAvatar => 'Ripristina foto';
}

// Path: chat
class _Translations$chat$it_IT extends Translations$chat$zh_CN {
	_Translations$chat$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get bankCard => 'Carta bancaria';
	@override String get receivePayment => 'Ricevi & Paga';
	@override String get alreadyMember => 'Già membro';
	@override String get awaitingReply => 'In attesa di risposta';
	@override String get businessCard => 'Biglietto da visita';
	@override String get busyTryAgainLater => 'L\'altra parte è occupata, riprova più tardi';
	@override String get later => 'Più tardi';
	@override String peerIsTyping({required Object name}) => '${name} sta scrivendo...';
	@override String get chatHoldDownTalk => 'Tieni premuto per parlare';
	@override String get chatMessage => 'Messaggio della chat';
	@override String get chatSettingMute => 'Non disturbare';
	@override String get chatSettingMuted => 'Non disturbare attivato';
	@override String get chatSettingUnmuted => 'Non disturbare disattivato';
	@override String get chatStatusSending => 'Invio in corso';
	@override String get chatStatusSent => 'Inviato';
	@override String get chatStatusDelivered => 'Consegnato';
	@override String get chatStatusSeen => 'Visualizzato';
	@override String get createGroupF2f => 'Crea gruppo faccia a faccia';
	@override String get displayProfile => 'Mostra il tuo profilo';
	@override String get file => 'File';
	@override String get unknownFile => 'File sconosciuto';
	@override String get fileSize => 'Dimensione file';
	@override String get forward => 'Inoltra';
	@override String get forwardTo => 'Inoltra a';
	@override String get forwardToFriend => 'Inoltra ad amico';
	@override String forwardedToChats({required Object count}) => 'Inoltrato a ${count} chat';
	@override String batchForwardTargetLimit({required Object max}) => 'Seleziona al massimo ${max} chat';
	@override String batchForwardProgress({required Object completed, required Object total}) => 'Inoltro ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => 'Inoltro completato: ${success} riusciti, ${failed} falliti';
	@override String get batchForwardRetryFailed => 'Riprova solo i falliti';
	@override String batchForwardLimitMessages({required Object max}) => 'Inoltra al massimo ${max} messaggi';
	@override String get bundleTitle => 'Cronologia chat';
	@override String bundlePreview({required Object count}) => '[Cronologia] ${count} messaggi';
	@override String get great => 'Eccellente';
	@override String get groupFile => 'File del gruppo';
	@override String get groupFileImagePreview => 'Anteprima immagine';
	@override String get groupFileVideoPreview => 'Anteprima video';
	@override String get groupFileAudioPreview => 'Anteprima audio';
	@override String get groupFileMediaPause => 'Pausa';
	@override String get groupFileMediaPlay => 'Riproduci';
	@override String get groupFileUrlMissing => 'Indirizzo file mancante, apertura impossibile';
	@override String get groupFileUrlInvalid => 'Indirizzo file non valido';
	@override String get groupFilePreview => 'Anteprima file';
	@override String get groupFileUnnamed => 'File senza nome';
	@override String groupFileCategoryEmpty({required Object category}) => '${category}: nessun file';
	@override String get groupFileEmpty => 'Nessun file di gruppo';
	@override String get groupFileCategoryDoc => 'Documento';
	@override String get groupFileCategoryImage => 'Immagine';
	@override String get groupFileCategoryVideo => 'Video';
	@override String get groupFileCategoryAudio => 'Audio';
	@override String get groupFileCategoryOther => 'Altro';
	@override String get groupChat => 'Chat di gruppo';
	@override String get image => 'Immagine';
	@override String get imageMessage => '[Immagine]';
	@override String get initiateChat => 'Avvia una chat di gruppo';
	@override String get exportMyData => 'Esporta i miei dati';
	@override String get exportDataDesc => 'Esporta info, contatti e cronologia chat';
	@override String get customMessage => 'Messaggio personalizzato';
	@override String get card => 'Biglietto da visita';
	@override String get messageWasWithdrawn => 'Ha revocato un messaggio';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param} ha revocato un messaggio';
	@override String get offline => 'Offline';
	@override String get online => 'Online';
	@override String paramAlreadyExist({required Object param}) => '${param} esiste già';
	@override String get pin => 'Fissa';
	@override String get pinned => 'Fissata';
	@override String get rating => 'Valutazione';
	@override String readAgreeParam({required Object param}) => 'Ho letto e accetto ${param}';
	@override String get remindMeLater => 'Ricordamelo dopo';
	@override String get quickReplyManage => 'Gestisci risposte rapide';
	@override String get quickReplyEmpty => 'Nessuna risposta rapida. Tocca in basso a destra per aggiungere';
	@override String get quickReplyDuplicate => 'Contenuto già esistente';
	@override String quickReplyMaxReached({required Object max}) => 'Max. ${max} risposte';
	@override String get quickReplyHint => 'Inserisci contenuto...';
	@override String get muteMember => 'Silenzia il membro';
	@override String get unmuteMember => 'Rimuovi il silenzio';
	@override String get muted => 'Silenziato';
	@override String mutedFor({required Object label}) => 'Silenziato: ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} min';
	@override String muteUnitHours({required Object count}) => '${count} h';
	@override String muteUnitDays({required Object count}) => '${count} gg';
	@override String get youAreMuted => 'Sei stato silenziato';
	@override String youAreMutedWithTime({required Object minutes}) => 'Sei silenziato, ancora ${minutes} min.';
	@override String get repliedAt => 'Risposto il';
	@override String get reply => 'Rispondi';
	@override String get resendCode => 'Invia di nuovo codice';
	@override String get revoke => 'Revoca';
	@override String get scanQrCodeBusinessCard => 'Scansiona scheda codice QR';
	@override String get scanQrEntry => 'Scansiona codice QR';
	@override String get privateChat => 'Chat privata';
	@override String get sendFriendRequest => 'Invia richiesta amicizia';
	@override String get sendMsgRejected => 'Messaggio inviato ma rifiutato dall\'altra parte.';
	@override String get sendMessage => 'Invia messaggio';
	@override String get sendTo => 'Invia a';
	@override String get send => _root.common.buttonSend;
	@override String get sending => 'Invio in corso...';
	@override String get socialProfile => 'Profilo social';
	@override String get sureOpenTheFile => 'Sei sicuro di voler aprire il file?';
	@override String get titleMessage => 'Messaggi';
	@override String get unpin => 'Rimuovi fissaggio';
	@override String get userData => 'Dati utente';
	@override String get video => 'Video';
	@override String get videoMessage => '[Video]';
	@override String get viewAttachments => 'Visualizza allegati';
	@override String get viewLargeImage => 'Vedi ingrandito';
	@override String get voice => 'Voce';
	@override String get voiceMessage => 'Messaggio vocale';
	@override String get youWithdrewAMessage => 'Hai revocato un messaggio';
	@override String get formatCheck => 'Controllo formato';
	@override String get featureRequest => 'Richiesta funzionalità';
	@override String get chatResend => 'Invia di nuovo';
	@override String get profileExportProfile => 'Esporta profilo';
	@override String get momentsSend => 'Invia';
	@override String get loginExpiredMessage => 'Sessione scaduta, accedi di nuovo';
	@override String get customImage => 'Immagine personalizzata';
	@override String get burnAfterReading => 'Distruggi dopo la lettura';
	@override String get goodReadability => 'Buona leggibilità';
	@override String get profileCompleteness => 'Completezza profilo';
	@override String get tagStatistics => 'Statistiche tag';
	@override String get unsupportedMessageType => 'Tipo di messaggio non supportato';
	@override String get passwordMismatch => 'Le password non corrispondono';
	@override String get pleaseTryAgainLater => 'Riprova più tardi';
	@override String get historyUnavailable => 'Cronologia messaggi temporaneamente non disponibile';
	@override String get historyUnavailableHint => 'L\'archivio cronologico sul server è disabilitato o non disponibile. Tocca Riprova per risincronizzare';
	@override String get momentsRecordVideo => 'Registra video';
	@override String get momentsVisibilityPrivate => 'Privato';
	@override String get momentsMediaTooManyImages => 'Massimo 9 immagini';
	@override String get momentsMediaTooManyVideos => 'Massimo 1 video';
	@override String get momentsMediaMixedImageAndVideo => 'Immagini e video non insieme';
	@override String get momentsReplyPrefix => 'Rispondi @';
	@override String get momentsReplySeparator => '：';
	@override String get momentsReplyingTo => 'Risposta a @{name}';
	@override String get sendNewMessage => 'Invia nuovo messaggio';
	@override String get markRead => 'Segna come letto';
	@override String get markUnread => 'Segna come non letto';
	@override String get manualPendingBadge => 'In sospeso';
	@override String get cancelManualPending => 'Annulla in sospeso';
	@override String get manualPendingOff => 'Non in sospeso';
	@override String manualPendingConflict({required Object param}) => 'Stato attuale del server: ${param}';
	@override String get pleaseEnterSignature => 'Inserisci la tua firma';
	@override String get exportProfile => 'Esporta profilo';
	@override String get setSignature => 'Imposta firma';
	@override String get setAvatar => 'Imposta avatar';
	@override String fastForward({required Object seconds}) => 'Avanti veloce ${seconds} secondi';
	@override String get messageId => 'ID messaggio';
	@override String get chatType => 'Tipo di chat';
	@override String get deletingMessage => 'Eliminazione in corso...';
	@override String get deletingLocalMessage => 'Eliminazione messaggio locale in corso...';
	@override String get quickReplyReceived => 'Ricevuto';
	@override String get quickReplyThanks => 'Grazie';
	@override String get quickReplyWait => 'Attendi';
	@override String groupCategoryGroupCount({required Object count}) => '${count} gruppi';
	@override String get groupAlbumCreateTitle => 'Crea album di gruppo';
	@override String get groupAlbumCreated => 'Album creato';
	@override String get profileCompleted => 'Profilo completo !';
	@override String profileProgress({required Object percent}) => '${percent}% completo';
	@override String createdAtLabel({required Object time}) => 'Creato: ${time}';
	@override String expiredAtLabel({required Object time}) => 'Scade: ${time}';
	@override String get myReceivedTab => 'Ricevuti';
	@override String orderStatusLabel({required Object status}) => 'Stato: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => 'Creato: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => 'Pagato: ${time}';
	@override String get orderStatusPending => 'Da pagare';
	@override String get orderStatusPaid => 'Pagato';
	@override String get orderStatusRefunded => 'Rimborsato';
	@override String get orderStatusExpired => 'Scaduto';
	@override String get defaultFileName => 'File';
	@override String get fileUrlInvalid => 'Link file non valido';
	@override String get e2eeStatusAvailable => 'Disponibile';
	@override String get e2eeGenerateNewKey => 'Genera nuova chiave';
	@override String get e2eeGenerateNewKeyDesc => 'Crea una nuova coppia di chiavi E2EE (messaggi precedenti indecifrabili)';
	@override String get e2eeActivated => 'Attivo';
	@override String get e2eeCreatedAtLabel => 'Creato il';
	@override String get e2eeGeneratingKey => 'Generazione chiave, attendi...';
	@override String get e2eeNewKeyGenerated => 'Nuova coppia di chiavi E2EE creata !';
	@override String get webFeatureMultiDevice => 'Multi-dispositivo';
	@override String get webFeatureMultiDeviceDesc => 'Passa da mobile a PC, sincronizzazione in tempo reale';
	@override String get webFeatureE2EE => 'E2EE';
	@override String get webFeatureE2EEDesc => 'Tutti i messaggi cifrati end-to-end per la privacy';
	@override String get webFeatureFileTransfer => 'Trasferimento file';
	@override String get webFeatureFileTransferDesc => 'Trascina i file, tutti i formati';
	@override String get webQRStatusWaiting => 'Apri ImBoy > Messaggi > Scansiona in alto a destra';
	@override String get webQRStatusScanned => 'Sul mobile, tocca « Accedi »';
	@override String get webQRStatusVerifying => 'Verifica...';
	@override String get webQRStatusExpired => 'Aggiorna e scansiona di nuovo';
	@override String get e2eeErrInvalidFormat => 'Formato messaggio non valido, cifratura fallita';
	@override String get e2eeRecreatingKey => 'Ricreazione chiave...';
	@override String get e2eeKeyRecreated => 'Chiave ricreata';
	@override String get e2eeRecoveryNewDeviceTitle => 'Nuovo dispositivo rilevato';
	@override String get e2eeRecoveryNewDeviceBody => 'Per proteggere i messaggi, su questo dispositivo è stata generata una nuova chiave di crittografia end-to-end.\nI messaggi precedenti sono stati crittografati con la chiave del vecchio dispositivo e saranno visibili solo dopo il ripristino della chiave. Puoi ripristinarla tramite "Importa backup locale".';
	@override String get e2eeRecoveryDecryptFailedTitle => 'Messaggio indecifrabile';
	@override String get e2eeRecoveryDecryptFailedBody => 'Questo messaggio è cifrato con la chiave di un altro dispositivo.\n\nSe hai cambiato dispositivo o reinstallato l\'app, ripristina la chiave per leggere i vecchi messaggi.';
	@override String get e2eeRecoveryLater => 'Più tardi';
	@override String get e2eeRecoveryGoRecover => 'Ripristina';
	@override String get e2eeRecoveryBannerText => 'Rilevati vecchi messaggi cifrati. Ripristina la chiave per visualizzarli. Tocca per ripristinare.';
	@override String get liveRoomCreateTitle => 'Crea live';
	@override String get liveRoomCreating => 'Creazione...';
	@override String get liveRoomWatch => 'Guarda';
	@override String get switchToVoiceInput => 'Passa all\'input vocale';
	@override String get switchToKeyboardInput => 'Passa all\'input da tastiera';
	@override String get extraItems => 'Extra';
	@override String get messageInputHint => 'Scrivi un messaggio...';
	@override String get invalidMessageType => '[Messaggio non supportato]';
	@override String get alipayLoginInterrupted => 'Il flusso di accesso Alipay è stato interrotto dal sistema, riprova';
	@override String get burnReadBadge => 'Dopo lettura';
	@override String get convertToText => 'Converti in testo';
	@override String get releaseConvertToText => 'Rilascia per convertire in testo';
	@override String get voiceReleaseCancel => 'Rilascia per annullare';
	@override String get voiceReleaseCancelSend => 'Rilascia per annullare l\'invio';
	@override String get voiceSlideHint => 'Scorri su per annullare / convertire in testo';
	@override String get encryptedMessagePlaceholder => '[Messaggio crittografato]';
	@override String get e2eeDecryptStoreUnavailable => 'L\'archivio crittografato è temporaneamente inaccessibile, impossibile decifrare questo messaggio. Riavvia l\'app e riprova';
	@override String get invalidMessagePlaceholder => '[Messaggio non valido]';
	@override String get videoCallPlaceholder => '[Videochiamata]';
	@override String get voiceCallPlaceholder => '[Chiamata vocale]';
	@override String get notFriendCannotSend => 'Non amici, invio impossibile';
	@override late final _Translations$chat$inbox$it_IT inbox = _Translations$chat$inbox$it_IT._(_root);
	@override String get multiSelect => 'Seleziona';
	@override String multiSelectCount({required Object count}) => '${count} selezionati';
	@override String multiSelectLimit({required Object count}) => 'Puoi selezionare al massimo ${count} messaggi';
	@override String get multiSelectUnavailable => 'Questo messaggio non può essere selezionato';
	@override String get multiSelectCancel => 'Annulla';
	@override String get multiSelectDeselectAll => 'Deseleziona tutto';
	@override String get multiSelectForwardEach => 'Inoltra separatamente';
	@override String get multiSelectForwardBundle => 'Inoltra insieme';
	@override String get multiSelectExport => 'Esporta';
	@override String get exportE2eeConfirmTitle => 'Esporta conversazione crittografata';
	@override String get exportE2eeConfirmBody => 'Il contenuto esportato uscirà dall\'ambiente crittografato. Chiunque ottenga il file potrà leggerlo.';
	@override String get exportConfirmOk => 'Esporta comunque';
	@override String get exportConfirmCancel => 'Annulla';
	@override String get exportShared => 'Condiviso';
	@override String get exportFailed => 'Esportazione non riuscita';
	@override String get exportNothingToExport => 'Nessun messaggio da esportare';
	@override String get exportPlaceholderImage => '[Immagine]';
	@override String get exportPlaceholderVoice => '[Messaggio vocale]';
	@override String get exportPlaceholderVideo => '[Video]';
	@override String get exportPlaceholderFile => '[File]';
	@override String get exportPlaceholderLocation => '[Posizione]';
	@override String get exportPlaceholderExpression => '[Sticker]';
	@override String get exportPlaceholderMessage => '[Messaggio]';
	@override String get exportLabelConversation => 'Conversazione';
	@override String get exportLabelExportedAt => 'Esportato il';
	@override String get exportLabelCount => 'Numero';
	@override String get exportHtmlTitle => 'Cronologia chat IMBoy';
	@override String get exportHtmlLang => 'it-IT';
	@override String get unknownSender => 'Mittente sconosciuto';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds} s';
	@override String get bundleInvalidOrEmpty => 'Cronologia non valida o vuota';
	@override String bundleForwardedBy({required Object name}) => 'Inoltrato da ${name}';
	@override String get retrySubmitted => 'Nuovo invio richiesto. In attesa di conferma.';
	@override String get retryAwaitingConfirmation => 'Invio non ancora confermato. Non inviare di nuovo.';
	@override String get chatStatusOutcomeUnknown => 'Tentativo rifiutato; consegna da verificare';
	@override String get e2eeMsgBeforeDevice => 'Questo messaggio è stato inviato prima dell\'aggiunta di questo dispositivo e non può essere mostrato su di esso';
	@override String get e2eeMsgBeforeDeviceTapHint => 'Il messaggio è stato cifrato senza questo dispositivo (es. cronologia precedente al cambio) e non può essere decifrato qui; i nuovi messaggi inviati e ricevuti su questo dispositivo non sono interessati';
}

// Path: common
class _Translations$common$it_IT extends Translations$common$zh_CN {
	_Translations$common$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get about => 'Informazioni';
	@override String get aboutApp => 'Informazioni sull\'app';
	@override String get accept => 'Accetta';
	@override String get acceptFriendRequest => 'Approva la richiesta di amicizia';
	@override String get addFriend => 'Aggiungi amico';
	@override String get dataNotFound => 'I dati di questa pagina non esistono o sono scaduti';
	@override String get smallChange => 'Spiccioli';
	@override String get addTag => 'Aggiungi tag';
	@override String get addToContacts => 'Aggiungi ai contatti';
	@override String get addToDenylist => 'Aggiungi alla lista bloccati';
	@override String get added => 'Aggiunto';
	@override String get addedToDenylistTips => 'Aggiunto alla lista bloccati, non riceverai più messaggi da questo utente';
	@override String get all => 'Tutto';
	@override String get allTime => 'Sempre';
	@override String get allTypes => 'Tutti i tipi';
	@override String get allowSearchMe => 'Consenti di cercarmi';
	@override String get allowedBeSearched => 'Amici recentemente registrati e che consentono di essere trovati';
	@override String get appSizeTips => 'Include file necessari per l\'esecuzione dell\'APP, inclusi file APK, output del compilatore ottimizzato e librerie native decompresso.';
	@override String get applyAddFriend => 'Richiedi amicizia';
	@override String get awaitingVerification => 'In attesa di verifica';
	@override String get buttonAccomplish => 'Completa';
	@override String get buttonAdd => 'Aggiungi';
	@override String get buttonBack => 'Indietro';
	@override String get bindMobileAndEmailTips => 'Collega numero di telefono ed email per rendere il tuo account più sicuro';
	@override String get bindNow => 'Collega ora';
	@override String get buttonCancel => 'Annulla';
	@override String get buttonCreate => 'Crea';
	@override String get phoneInputHint => 'Numero di telefono';
	@override String get buttonMore => 'Altro';
	@override String get buttonRefresh => 'Aggiorna';
	@override String get buttonClose => 'Chiudi';
	@override String get buttonConfirm => 'Conferma';
	@override String get buttonContinue => 'Continua';
	@override String get buttonGotIt => 'Ho capito';
	@override String get buttonCopy => 'Copia';
	@override String get buttonDelete => 'Elimina';
	@override String get buttonLogout => 'Disconnetti';
	@override String get buttonOk => 'OK';
	@override String get buttonRetry => 'Riprova';
	@override String get buttonSave => 'Salva';
	@override String get buttonSelectFromAlbum => 'Seleziona dalla galleria';
	@override String get buttonSend => 'Invia';
	@override String get buttonTakingPictures => 'Scatta foto';
	@override String get cacheTips => 'La cache è dati temporanei generati durante l\'uso dell\'APP, pulire la cache non influirà sull\'utilizzo normale.';
	@override String get callDuration => 'Durata della chiamata';
	@override String get callEnded => 'Chiamata terminata';
	@override String get calling => 'In chiamata';
	@override String get returnToCall => 'Torna alla chiamata in corso';
	@override String get callInProgressHint => 'Una chiamata è già in corso';
	@override String get networkUnstable => 'Rete instabile';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => 'Operazione riuscita';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'Reimposta';
	@override String get clear => 'Cancella';
	@override String saveTag({required Object count}) => 'Salva tag (${count})';
	@override String get cancelLogoutBody => 'Questo account è nel periodo di riflessione per la disattivazione. Se l\'accesso ha successo, verrà considerato come terminazione del processo di disattivazione. Per continuare la disattivazione, non accedere a IMBoy entro 15 giorni dalla presentazione della richiesta di disattivazione.';
	@override String get cancelLogoutTitle => 'Terminare il processo di disattivazione?';
	@override String get cancelled => 'Annullato';
	@override String get chatSettingBackground => 'Sfondo della chat';
	@override String get chatSettingPinnedSuccess => 'Chat fissata in cima';
	@override String get chatSettingUnpinnedSuccess => 'Fissaggio della chat rimosso';
	@override String get chatSettings => 'Impostazioni della chat';
	@override String get chatStatusFailed => 'Non riuscito';
	@override String get chatErrorInDenylist => 'Sei nella loro lista nera';
	@override String get checkForUpdates => 'Controlla aggiornamenti';
	@override String get clearAll => 'Cancella tutto';
	@override String get clearChatRecord => 'Cancella cronologia della chat';
	@override String get complaintSuccess => 'Segnalazione inviata';
	@override String get complaintFailed => 'Segnalazione fallita. Riprova più tardi.';
	@override String get confirmDeleteChatRecord => 'Sei sicuro di voler eliminare la cronologia della chat?';
	@override String get confirmRecoverSuccess => 'Password modificata con successo.';
	@override String get contactSetting => 'Impostazioni contatti';
	@override String get contactTags => 'Tag contatti';
	@override String get contactInfoNotSynced => 'Contatti non sincronizzati';
	@override String get continueDownloading => 'Continua download';
	@override String get copy => 'Copia';
	@override String get createGroupF2fConfirmTips => 'Questi amici entreranno anche nella chat di gruppo';
	@override String get createGroupF2fTips => 'Inserisci gli stessi quattro numeri con gli amici vicini per entrare nella stessa chat di gruppo';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => 'Dopo l\'eliminazione non può essere recuperato, sei sicuro di voler eliminare questa raccolta?';
	@override String get deleteContact => 'Elimina contatto';
	@override String get deleteForEveryone => 'Elimina messaggio per tutti';
	@override String get deleteForMe => 'Elimina il mio messaggio';
	@override String get deleteTagTips => 'Dopo l\'eliminazione del tag, i contatti nel tag non verranno eliminati';
	@override String get deleteThisDevice => 'Elimina questo dispositivo';
	@override String get deleteThisDeviceTips => 'Dopo l\'eliminazione, la prossima volta che accedi su questo dispositivo sarà richiesta la verifica di sicurezza.';
	@override String get denylistNoteDesc => 'Gli utenti bloccati non possono inviarti messaggi né visualizzare i tuoi momenti. Tocca l\'utente per visualizzare i dettagli.';
	@override String get denylistNoteTitle => 'Spiegazione lista bloccati';
	@override String get details => 'Dettagli';
	@override String get deviceDetails => 'Dettagli dispositivo';
	@override String get downloaded => 'Scaricato';
	@override String get edit => 'Modifica';
	@override String get editTag => 'Modifica tag';
	@override String errorEmptyDirectory({required Object param}) => '${param} è vuoto';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} non è valido';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => 'La lunghezza di ${param} deve essere compresa tra ${min} e ${max}';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => 'Password errata';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} è obbligatorio';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'Feedback';
	@override String get feedbackContentRequired => 'Il contenuto del feedback non può essere vuoto';
	@override String get feedbackDetails => 'Dettagli feedback';
	@override String get feedbackSuccessMsg => 'Abbiamo ricevuto il tuo feedback, lo gestiremo il prima possibile!';
	@override String get followSystemTips => 'Dopo l\'attivazione, seguirà il sistema per attivare o disattivare la modalità scura';
	@override String get themeBrowserLocalOnly => 'Le impostazioni del tema vengono salvate solo in questo browser e non sono sincronizzate con gli altri dispositivi.';
	@override String get genderUpdateFailed => 'Impostazione genere non riuscita, riprova';
	@override String get groupAnnouncement => 'Annuncio gruppo';
	@override String get groupFileUploadSuccess => 'File caricato';
	@override String get groupFileUploadFailed => 'Caricamento fallito. Riprova più tardi.';
	@override String groupFileUploadRetry({required Object name}) => 'Riprova il caricamento di «${name}»';
	@override String get groupFileDeleteSuccess => 'File eliminato';
	@override String get groupFileDeleteFailed => 'Eliminazione fallita. Riprova più tardi.';
	@override String get groupFileUploadTooltip => 'Carica file';
	@override String get groupFileSearch => 'Cerca nei file';
	@override String get groupFileReadFailed => 'Lettura del file fallita. Riprova.';
	@override String get groupFileDeleteTitle => 'Elimina file';
	@override String groupFileDeleteConfirm({required Object name}) => 'Eliminare il file « ${name} » ?';
	@override String get groupFileImageLoadFailed => 'Caricamento immagine fallito';
	@override String get groupFileOpenFailed => 'Impossibile aprire il link del file';
	@override String get groupFileCategoryAll => 'Tutto';
	@override String get groupFileSearchEmpty => 'Nessun file corrispondente';
	@override String get groupFileAudioLoadFailed => 'Caricamento audio fallito';
	@override String get groupFileAudioLoading => 'Caricamento audio...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'Questo codice QR è valido per ${days} giorni (prima di ${date}), verrà aggiornato rientrando';
	@override String get helpDocument => 'Documento di aiuto';
	@override String incomingCall({required Object param}) => 'Chiamata in arrivo da ${param}';
	@override String get installNow => 'Installa ora';
	@override String iosAppIdUnknown({required Object param}) => 'Non disponibile su AppStore o AppID [${param}] inesistente';
	@override String get koKr => 'Coreano (Corea)';
	@override String get languageSetting => 'Impostazioni lingua';
	@override String get lastActiveTips => 'Quando il dispositivo è in uno stato sicuro, estenderà automaticamente il tempo di accesso per mantenere la ricezione tempestiva dei messaggi degli amici, aggiornando così l\'orario attività recente.';
	@override String get lastSeenJustNow => 'Appena online';
	@override String get lastSeenLongTimeAgo => 'Online molto tempo fa';
	@override String lastSeenMonthsAgo({required Object param}) => 'Online ${param} mesi fa';
	@override String get loadError => 'Caricamento non riuscito, riprova';
	@override String get loadMore => 'Carica altro';
	@override String get loading => 'Caricamento in corso';
	@override String get locationMessage => 'Messaggio posizione';
	@override String get loginDeviceManagementTips => 'Il tuo account ha effettuato l\'accesso sui seguenti dispositivi, puoi eliminare i dispositivi, dopo l\'eliminazione sarà richiesta la verifica di sicurezza quando accedi su quel dispositivo.';
	@override String get logoutFailed => 'Disconnessione fallita';
	@override String get messageCall => 'Invia messaggio';
	@override String get messageContent => 'Contenuto messaggio';
	@override String get messageRevoked => 'Messaggio revocato';
	@override String get quoteMessageNotAvailable => 'Il messaggio citato non è disponibile';
	@override String get quoteMessageUnavailable => 'Il messaggio citato potrebbe essere scaduto o non essere nella cronologia accessibile. Riprova o contatta il mittente.';
	@override String get quoteMessageAuthorizationUnavailable => 'Al momento non è possibile verificare l’accesso a questo messaggio precedente. Riprova più tardi o contatta l’amministratore della conversazione.';
	@override String get quoteMessageExpired => 'Il messaggio citato è scaduto e non può essere ripristinato. Chiedi al mittente di confermarne il contenuto.';
	@override String get quoteMessageForbidden => 'Non hai accesso a questo messaggio citato. Contatta l’amministratore della conversazione per verificare le autorizzazioni.';
	@override String get quoteMessageLoadFailed => 'Impossibile caricare il messaggio citato. Controlla la connessione e tocca di nuovo per riprovare.';
	@override String get quoteMessageUndecryptable => 'Questo dispositivo non può decifrare il messaggio citato. Riprova o chiedi al mittente di inviarlo di nuovo.';
	@override String get microphone => 'Microfono';
	@override String get microphonePermissionNotObtained => 'Permesso microfono non ottenuto';
	@override String get moreInfo => 'Più informazioni';
	@override String get nearbyPeopleTips => 'Scambia contatti con persone nelle vicinanze, fai nuove amicizie';
	@override String get needContinueWorkHard => 'Devi continuare a lavorare sodo';
	@override String networkErrorWithAction({required Object param}) => '${param} non riuscito, controlla la connessione di rete';
	@override String get networkException => 'Eccezione di rete';
	@override String get errorNetwork => 'Errore di rete';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'Rete non disponibile. Attiva la connessione per visualizzare i dati.';
	@override String get newVersionDetected => 'Nuova versione rilevata';
	@override String newVersionDetectedWithVersion({required Object param}) => 'Nuova versione rilevata ${param}';
	@override String get nextStep => 'Prossimo passo';
	@override String get nicknameEmojiOnlyError => 'Il nickname non può contenere solo emoji';
	@override String get nicknameEmptyError => 'Il nickname non può essere vuoto';
	@override String get nicknameLengthError => 'La lunghezza del nickname dovrebbe essere compresa tra 2-24 caratteri';
	@override String get nicknameSensitiveWordError => 'Il nickname contiene parole sensibili, inseriscine un altro';
	@override String get nicknameUpdateFailed => 'Modifica nickname non riuscita, riprova';
	@override String get nicknameWhitespaceError => 'Il nickname non può contenere solo spazi bianchi';
	@override String get noAvatar => 'Nessun avatar';
	@override String get noBarcodeFound => 'Codice a barre non trovato!';
	@override String get noContacts => 'Nessun contatto';
	@override String get noConversationMessages => 'Nessun messaggio di conversazione';
	@override String get noData => 'Nessun dato';
	@override String get noMembersInCurrentTag => 'Nessun membro nel tag corrente';
	@override String get noNewFriends => 'Nessun nuovo amico';
	@override String get noPermission => 'Nessun permesso';
	@override String get noReply => 'Nessuna risposta';
	@override String get noUpdateDescription => 'Nessuna descrizione aggiornamento';
	@override String get notAuthorizedLatLong => 'Non hai ancora autorizzato l\'ottenimento di latitudine e longitudine';
	@override String get notLoggedIn => 'Non connesso';
	@override String get notBad => 'Non male';
	@override String get notBound => 'Non collegato';
	@override String get notFilled => 'Non compilato';
	@override String get notInstallAnyMapApp => 'Non hai installato nessuna app mappe';
	@override String get notReceiveCoeQ => 'Non hai ricevuto il codice di verifica?';
	@override String get notSet => 'Non impostato';
	@override String get notTurnedLocationService => 'Non hai ancora attivato il servizio di localizzazione';
	@override String get nowNewVersion => 'Nessuna nuova versione rilevata';
	@override String get offlineNotification => 'Notifica offline';
	@override String get operationFailedAgainLater => 'Operazione non riuscita, riprova più tardi';
	@override String get pauseDownloading => 'Metti in pausa download';
	@override String get peerNoResponse => 'L\'altra parte non risponde...';
	@override String get permissionAcquisitionFailed => 'Ottenimento permesso non riuscito';
	@override String get personalCard => 'Scheda personale';
	@override String get personalInformation => 'Informazioni personali';
	@override String get pinCodeFillTips => 'Compila tutte le caselle';
	@override String get profileSettings => 'Impostazioni profilo';
	@override String get reEdit => 'Modifica di nuovo';
	@override String get regionSearchHint => 'Cerca per nome regione';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => 'Selezionato: ${region} (livello ${level}). Puoi completare ora o continuare a scendere di livello.';
	@override String get releaseFingerCancelSending => 'Rilascia il dito per annullare l\'invio';
	@override String get removeContactFromTag => 'Rimuovi contatto dal tag';
	@override String get removeMember => 'Rimuovi membro';
	@override String get atMentionYouTag => '[@te] ';
	@override String get atMentionLeftMember => '@membro uscito';
	@override String get muteNotifications => 'Notifiche silenziate';
	@override String get muteNotificationsHint => 'Nessuna notifica, ma i messaggi non letti restano visibili nella lista';
	@override String get revokeExpired => 'Più di 2 minuti, revoca impossibile';
	@override String get quickReplyAddTitle => 'Aggiungi risposta rapida';
	@override String get quickReplyEditTitle => 'Modifica risposta rapida';
	@override String get removeAdmin => 'Rimuovi amministratore';
	@override String get setAdminConfirm => 'Impostare questo membro come amministratore?';
	@override String get removeAdminConfirm => 'Rimuovere il ruolo di amministratore a questo membro?';
	@override String get unmuteMemberConfirm => 'Rimuovere il silenzio a questo membro?';
	@override String get kickMemberConfirm => 'Rimuovere questo membro dal gruppo?';
	@override String get setAdminSuccess => 'Amministratore impostato';
	@override String get setAdminFailed => 'Impossibile impostare l\'amministratore';
	@override String get removeAdminSuccess => 'Amministratore rimosso';
	@override String get removeAdminFailed => 'Impossibile rimuovere l\'amministratore';
	@override String get muteMemberSuccess => 'Membro silenziato';
	@override String get muteMemberFailed => 'Impossibile silenziare il membro';
	@override String get unmuteMemberSuccess => 'Silenzio rimosso';
	@override String get unmuteMemberFailed => 'Impossibile rimuovere il silenzio';
	@override String get kickMemberSuccess => 'Membro rimosso';
	@override String get kickMemberFailed => 'Impossibile rimuovere il membro';
	@override String get notMuted => 'Non silenziato';
	@override String get muteDuration => 'Durata del silenzio';
	@override String get muteDuration1hour => '1 ora';
	@override String get muteDuration1day => '1 giorno';
	@override String get muteDuration7days => '7 giorni';
	@override String get muteDuration5min => '5 min';
	@override String get muteDuration10min => '10 min';
	@override String get muteDuration30min => '30 min';
	@override String get muteDuration30days => '30 gg';
	@override String muteUnitSeconds({required Object count}) => '${count} s';
	@override String get throttleWarning => 'Troppe azioni. Riprova più tardi.';
	@override String throttleRetryAfter({required Object seconds}) => 'Troppe azioni. Riprova tra ${seconds} s.';
	@override String get mutedCannotSend => 'Impossibile inviare durante il mutismo';
	@override String get resetFilters => 'Reimposta filtri';
	@override String get saveQrCode => 'Salva codice QR';
	@override String get saveSuccess => 'Salvato con successo';
	@override String get scanQrcodeAddFriend => 'Scansiona il codice QR sopra per aggiungermi come amico';
	@override String get search => 'Cerca';
	@override String get searchScope => 'Ambito di ricerca';
	@override String get searchAll => 'Tutti i messaggi';
	@override String get searchChatContent => 'Cerca contenuto della chat';
	@override String get searchChatRecord => 'Cerca cronologia della chat';
	@override String get searchError => 'Errore ricerca';
	@override String get searchHint => 'Inserisci parole chiave per cercare messaggi';
	@override String get searchHistory => 'Cronologia ricerca';
	@override String get searchLocation => 'Cerca posizione';
	@override String get searchMessagesHint => 'Cerca nella chat';
	@override String get searchNoFound => 'Risultato ricerca vuoto :(';
	@override String get searchNoResults => 'Nessun risultato ricerca';
	@override String get noSearchHistory => 'Nessuna cronologia ricerca';
	@override String get searchResults => 'Risultati ricerca';
	@override String get selectAll => 'Seleziona tutto';
	@override String get selectContacts => 'Seleziona contatti';
	@override String get selectedRegion => 'Regione selezionata';
	@override String get sendMsgNotFriendTips => 'L\'altra parte ha attivato la verifica amicizia, non sei ancora suo/lei amico/a. Invia prima la richiesta di verifica amicizia, solo dopo che l\'altra parte ha approvato potrai chattare.';
	@override String get share => 'Condividi';
	@override String get slideUpCancelSending => 'Scorri verso l\'alto per annullare l\'invio';
	@override String get storagePermissionNotObtained => 'Permesso storage non ottenuto';
	@override String get submittedAt => 'Inviato il';
	@override String get sureDeleteData => 'Confermi l\'eliminazione? Dopo l\'eliminazione non può essere recuperato.';
	@override String get sureDeleteGroupChatRecord => 'Sei sicuro di voler eliminare la cronologia della chat del gruppo?';
	@override String get switchEnvironment => 'Cambia ambiente';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n,
		one: '${n} giorno fa',
		other: '${n} giorni fa',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n,
		one: '${n} ora fa',
		other: '${n} ore fa',
	);
	@override String get timeJustNow => 'Proprio ora';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n,
		one: '${n} minuto fa',
		other: '${n} minuti fa',
	);
	@override String get tipConnectDesc => 'Nessuna rete';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => 'Elimina il contatto "${param}", contemporaneamente elimina la cronologia chat con questo contatto';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'Occupa ${param1}% dello spazio del dispositivo (${param2})';
	@override String get tipDraft => 'Bozza';
	@override String get tipFailed => 'Operazione non riuscita!';
	@override String get tipSuccess => 'Operazione riuscita!';
	@override String get tipTips => 'Suggerimenti';
	@override String get titleContact => 'Contatti';
	@override String get today => 'Oggi';
	@override String get unknown => 'Sconosciuto';
	@override String get unknownMessage => 'Messaggio sconosciuto';
	@override String get updateLog => 'Registro aggiornamenti';
	@override String get updateNow => 'Aggiorna ora';
	@override String get uploading => 'Caricamento in corso';
	@override String get uploadSuccess => 'Caricato';
	@override String get uploadFailed => 'Caricamento non riuscito';
	@override String get userDataTips => 'Include file necessari per l\'esecuzione dell\'APP e tutti i dati registrati come messaggi chat, relazioni amicizia ecc.';
	@override String get userDisabledOrDeleted => 'Utente disabilitato o eliminato';
	@override String get userNotExist => 'L\'utente non esiste';
	@override String get version => 'Versione';
	@override String get videoCall => 'Videochiamata';
	@override String get viewAllGroupMember => 'Vedi tutti i membri del gruppo';
	@override String get voiceCall => 'Chiamata vocale';
	@override String get groupCall => 'Chiamata di gruppo';
	@override String get callDisconnected => 'Chiamata disconnessa';
	@override String get connecting => 'Connessione…';
	@override String get voiceInputNotImplemented => 'Funzione input vocale non ancora implementata';
	@override String get waitingDownload => 'In attesa di download';
	@override String get waitingPeerAccept => 'In attesa che l\'altra parte accetti l\'invito...';
	@override String get warning => 'Avviso:';
	@override String get webpageLoading => 'Caricamento pagina web...';
	@override String get yesterday => 'Ieri';
	@override String get confirmRemoveFromDenylist => 'Sei sicuro di voler rimuovere questo utente dalla lista bloccati?';
	@override String get buttonRemove => 'Rimuovi';
	@override String get removedFromDenylist => 'Rimosso dalla lista bloccati';
	@override String get newEmailAddress => 'Nuovo indirizzo email';
	@override String get emailAddress => 'Indirizzo email';
	@override String get enterEmailAddress => 'Inserisci indirizzo email';
	@override String get getVerificationCode => 'Ottieni codice di verifica';
	@override String get confirmChange => 'Conferma modifica';
	@override String get verificationCodeSentToEmail => 'Il codice di verifica sarà inviato a questa email, completa la verifica entro il periodo di validità';
	@override String get verificationCodeSentToMobile => 'Il codice di verifica sarà inviato a questo numero di telefono, completa la verifica entro il periodo di validità';
	@override String get sendFailed => 'Invio non riuscito';
	@override String get forceOffline => 'Disconnetti';
	@override String get forceDeviceOffline => 'Metti questo dispositivo offline';
	@override String get forceDeviceOfflineConfirm => 'Verrà inviato un comando offline a questo dispositivo, confermi di continuare?';
	@override String get confirmForceOffline => 'Conferma offline';
	@override String get forceOfflineCommandSent => 'Comando offline inviato';
	@override String get feedbackSlogan => 'I tuoi suggerimenti sono la nostra forza trainante per migliorare';
	@override String get newFeedback => 'Nuovo feedback';
	@override String get feedbackHistory => 'Cronologia feedback';
	@override String get confirmDelete => 'Conferma eliminazione';
	@override String get verificationCode => 'Codice di verifica';
	@override String get feedbackContent => 'Contenuto feedback';
	@override String get officialReply => 'Risposta ufficiale';
	@override String get setPasswordSecurityTips => 'Per migliorare la sicurezza dell\'account e impedire l\'impossibilità di accedere a causa dell\'impossibilità di ottenere il codice di verifica, impostare la password di accesso.';
	@override String get locationHidden => 'La tua posizione è stata nascosta';
	@override String get locationVisible => 'La tua posizione è stata mostrata';
	@override String get noNearbyPeople => 'Nessuna persona nelle vicinanze';
	@override String get clickSearchButtonToFind => 'Tocca il pulsante ricerca sopra per trovare persone nelle vicinanze';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => 'Funzionalità in sviluppo...';
	@override String get addedToDenylist => 'Aggiunto alla lista bloccati';
	@override String get groupAnnouncementPublish => 'Pubblica annuncio';
	@override String get pleaseEnterAnnouncementContent => 'Inserisci contenuto annuncio';
	@override String get selectExpirationDateOptional => 'Seleziona data di scadenza (opzionale)';
	@override String get groupAnnouncementDeleteConfirm => 'Sei sicuro di voler eliminare questo annuncio?';
	@override String get groupAnnouncementDelete => 'Elimina';
	@override String get groupAnnouncementLoadFailed => 'Caricamento annuncio fallito. Riprova più tardi.';
	@override String get groupAnnouncementPublishFailed => 'Pubblicazione annuncio fallita';
	@override String get groupAnnouncementPublishSuccess => 'Annuncio pubblicato';
	@override String get groupAnnouncementDeleteFailed => 'Eliminazione annuncio fallita';
	@override String get groupAnnouncementDeleteSuccess => 'Annuncio eliminato';
	@override String get privacyClearChatHistory => 'Cancella cronologia delle chat';
	@override String get privacyClearChatHistoryConfirm => 'Sei sicuro di voler cancellare tutta la cronologia delle chat? Questa azione non può essere annullata.';
	@override String get privacyLogoutAccountConfirm => 'Sei sicuro di voler disattivare l\'account? Questa azione eliminerà permanentemente il tuo account e tutti i dati e non può essere annullata.';
	@override String get privacySettings => 'Impostazioni privacy';
	@override String get searchSettings => 'Impostazioni ricerca';
	@override String get allowSearchByAccount => 'Consenti ricerca per account';
	@override String get allowSearchByAccountDesc => 'Altri utenti possono trovarti tramite il tuo account';
	@override String get allowAddByPhone => 'Consenti aggiunta per numero di telefono';
	@override String get allowAddByPhoneDesc => 'Altri utenti possono aggiungerti come amico tramite il tuo numero di telefono';
	@override String get allowAddByQR => 'Consenti aggiunta per codice QR';
	@override String get allowAddByQRDesc => 'Altri utenti possono aggiungerti come amico scansionando il tuo codice QR';
	@override String get statusSettings => 'Impostazioni stato';
	@override String get showOnlineStatus => 'Mostra stato online';
	@override String get showOnlineStatusDesc => 'Se disattivato, gli amici non possono vedere il tuo stato online o l\'ultimo accesso; la consegna dei messaggi non è influenzata';
	@override String get allowNearbyVisible => 'Visibile alle persone nelle vicinanze';
	@override String get dataSettings => 'Impostazioni dati';
	@override String get clearChatRecords => 'Cancella cronologia delle chat';
	@override String get clearChatRecordsDesc => 'Cancella tutta la cronologia delle chat, questa azione non può essere annullata';
	@override String get deleteAccountAction => 'Disattiva account';
	@override String get deleteAccountActionDesc => 'Elimina permanentemente l\'account e tutti i dati, questa azione non può essere annullata';
	@override String get chatHistoryCleared => 'Cronologia delle chat cancellata';
	@override String get chatDeleteMessage => 'Elimina messaggio';
	@override String get chatCopy => 'Copia';
	@override String get chatSaveImage => 'Salva immagine';
	@override String get chatDeleteLocalOnly => 'Elimina solo localmente';
	@override String get chatDeleteFailed => 'Eliminazione non riuscita';
	@override String get chatNetworkErrorDeleteLocal => 'Connessione di rete non riuscita, eliminare solo il messaggio locale?';
	@override String get chatDeleteConfirm => 'Sei sicuro di voler eliminare questo messaggio? Questa azione non può essere annullata.';
	@override String get chatDeleteOnlyLocal => 'Elimina solo per te, ancora visibile agli altri';
	@override String get chatDeleteAll => 'Elimina per tutti, non può essere annullato';
	@override String get chatInitFailed => 'Inizializzazione chat non riuscita';
	@override String get cameraShootFailed => 'Foto non riuscita';
	@override String get cameraCapture => 'Fotocamera';
	@override String get cameraModePhoto => 'Foto';
	@override String get cameraModeVideo => 'Video';
	@override String get cameraRetake => 'Riprova';
	@override String get cameraUse => 'Usa';
	@override String get cameraNoDevice => 'Nessuna fotocamera disponibile';
	@override String get avatarEditAvatar => 'Modifica avatar';
	@override String get backgroundUseCustomColor => 'Usa colore personalizzato';
	@override String get backgroundOnlySolidColor => 'Applicabile solo per sfondi a colori solidi';
	@override String get backgroundSelectColor => 'Seleziona colore';
	@override String get profileShareProfile => 'Condividi profilo';
	@override String get tagClearAllConfirm => 'Sei sicuro di voler cancellare tutti i tag?';
	@override String get tagClearAll => 'Conferma cancellazione';
	@override String get audioPlayFailed => 'Riproduzione non riuscita';
	@override String forcedOfflineByDevice({required Object device}) => 'Sei stato disconnesso forzatamente dal dispositivo [${device}]';
	@override String get loadingTagDataFailed => 'Caricamento dati tag non riuscito';
	@override String get pleaseEnterContent => 'Inserisci contenuto';
	@override String get comingSoon => 'Prossimamente';
	@override String get backgroundTransparency => 'Trasparenza sfondo';
	@override String get defaultBackground => 'Sfondo predefinito';
	@override String get solidColorBackground => 'Sfondo a colori solidi';
	@override String get selectImageFailed => 'Selezione immagine non riuscita';
	@override String get locationSelectNotImplemented => 'Funzione di selezione posizione non ancora implementata';
	@override String get selectLocationFailed => 'Selezione posizione non riuscita';
	@override String get sendCardNotImplemented => 'Funzione di invio scheda non ancora implementata';
	@override String get voiceSendFailed => 'Invio vocale non riuscito';
	@override String get featureNotImplemented => 'Funzionalità non ancora implementata';
	@override String get sendCollectionNotImplemented => 'Funzione di invio raccolta non ancora implementata';
	@override String get fileOpenNotImplemented => 'Funzione di apertura file non ancora implementata';
	@override String get fileShareNotImplemented => 'Funzione di condivisione file non ancora implementata';
	@override String get retrySuccess => 'Ritentativo riuscito';
	@override String get deleteSuccess => 'Eliminazione riuscita';
	@override String get localDeleteSuccess => 'Eliminazione locale riuscita';
	@override String get localDeleteFailed => 'Eliminazione locale non riuscita';
	@override String get revokeSuccess => 'Revocato con successo';
	@override String get editContentCannotBeEmpty => 'Il contenuto della modifica non può essere vuoto';
	@override String get editSuccess => 'Modificato con successo';
	@override String get enabled => 'Attivato';
	@override String get disabled => 'Disattivato';
	@override String get fontSizeSettingUpdated => 'Impostazione dimensione font aggiornata';
	@override String get fontSizeSetting => 'Impostazione dimensione font';
	@override String get fontTooSmallMayAffect => 'Il font è troppo piccolo e potrebbe influire sulla lettura';
	@override String get dragSliderAdjustFontSize => 'Trascina il cursore per regolare la dimensione del font';
	@override String get personalInfo => 'Informazioni personali';
	@override String get nicknameNotSet => 'Nickname non impostato';
	@override String get basicInfo => 'Informazioni base';
	@override String get contactInfo => 'Informazioni contatto';
	@override String get editTags => 'Modifica tag';
	@override String get quickActions => 'Azioni rapide';
	@override String get noNewFriendRequests => 'Nessuna nuova richiesta di amicizia per ora';
	@override String get pleaseEnterVerificationMessage => 'Inserisci messaggio di verifica';
	@override String get unknownRegion => 'Regione sconosciuta';
	@override String get noCommonGroups => 'Nessun gruppo in comune';
	@override String get noMoreInfo => 'Nessun\'altra informazione';
	@override String get verificationMessage => 'Messaggio di verifica';
	@override String burnEnabledMessage({required Object duration}) => 'Dopo l\'attivazione: I messaggi verranno distrutti automaticamente ${duration} dopo essere stati letti';
	@override String get burnDisabledMessage => 'Dopo la disattivazione: I messaggi non verranno distrutti automaticamente';
	@override String get noGroupAnnouncement => 'Nessun annuncio di gruppo';
	@override String get featureComingSoon => 'Funzionalità prossimamente';
	@override String get understood => 'Capito';
	@override String get noProblem => 'Nessun problema';
	@override String get onMyWay => 'Sto arrivando';
	@override String get operationOptions => 'Opzioni operazione';
	@override String get copyTextContent => 'Copia contenuto testo';
	@override String get shareWithOtherFriends => 'Condividi con altri amici';
	@override String get addTagsToFavorites => 'Aggiungi tag ai preferiti';
	@override String get addRemarkToFavorites => 'Aggiungi nota ai preferiti';
	@override String get deleteThisCollection => 'Elimina questa raccolta';
	@override String get changeSuccess => 'Modificato con successo';
	@override String get lengthOk => 'Lunghezza OK';
	@override String get confirmNewPassword => 'Conferma nuova password';
	@override String get validationPassed => 'Convalida superata';
	@override String get momentsContentHint => 'Scrivi qualcosa...';
	@override String get momentsAddMedia => 'Aggiungi media';
	@override String get momentsAllowUidsLabel => 'UID visibili (separati da virgola)';
	@override String get momentsNoData => 'Nessun momento';
	@override String get momentsDeleteConfirm => 'Eliminare questo momento ?';
	@override String get momentsDeleteCommentConfirm => 'Eliminare questo commento ?';
	@override String get momentsNotFound => 'Momento inesistente o accesso negato';
	@override String get momentsContentOrMediaRequired => 'Inserisci contenuto o un media';
	@override String get momentsPublishFailed => 'Pubblicazione fallita';
	@override String get momentsAllowComment => 'Consenti commenti';
	@override String get momentsNoComments => 'Nessun commento';
	@override String get momentsCommentFailed => 'Commento fallito. Riprova più tardi.';
	@override String get momentsDeleteFailed => 'Eliminazione fallita. Riprova più tardi.';
	@override String get momentsReportSubmitted => 'Segnalazione inviata';
	@override String get momentsReportFailed => 'Segnalazione fallita. Riprova più tardi.';
	@override String get momentReportReasonSpam => 'Spam o pubblicità';
	@override String get momentReportReasonHarassment => 'Molestie';
	@override String get momentReportReasonPorn => 'Pornografia';
	@override String get momentReportReasonFraud => 'Frode o truffa';
	@override String get momentReportReasonInfringement => 'Violazione del copyright';
	@override String get momentReportReasonOther => 'Altro';
	@override String get momentReportReasonPrompt => 'Seleziona un motivo';
	@override String get momentsLoadMoreComments => 'Carica altri commenti';
	@override String get momentsUploadFailed => 'Caricamento media fallito. Riprova più tardi.';
	@override String get saveFailed => 'Salvataggio non riuscito';
	@override String get confirm => 'Conferma';
	@override String get success => 'Successo';
	@override String get personalDisplay => 'Visualizzazione personale';
	@override String get personalSignature => 'Firma personale';
	@override String get personalBackground => 'Sfondo personale';
	@override String get expression => 'Emoji';
	@override String get extendedInfo => 'Info estese';
	@override String get profession => 'Professione';
	@override String get shareFailed => 'Condivisione non riuscita';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => 'Profilo esportato in formato ${param} e copiato negli appunti';
	@override String get setRegion => 'Imposta regione';
	@override String get deleteOperationAbnormal => 'Operazione di eliminazione non riuscita, riprova';
	@override String get revoking => 'Revoca in corso...';
	@override String get editing => 'Modifica in corso...';
	@override String get messageIdCannotBeEmpty => 'L\'ID del messaggio è vuoto, impossibile eseguire l\'operazione';
	@override String get startRevokeMessageFlow => 'Avvio flusso revoca messaggio';
	@override String get revokeMessageTracking => 'Tracciamento revoca messaggio';
	@override String get useNewActionMechanism => 'Uso nuovo meccanismo azione';
	@override String get revokeMessageSendResult => 'Risultato invio revoca messaggio';
	@override String get revokeRequestSendComplete => 'Invio richiesta revoca completato';
	@override String get revokeFailed => 'Revoca non riuscita';
	@override String get revokeMessageException => 'Eccezione revoca messaggio';
	@override String get revokeOperationAbnormal => 'Operazione di revoca anomala';
	@override String get startEditMessageFlow => 'Avvio flusso modifica messaggio';
	@override String get editMessageTracking => 'Tracciamento modifica messaggio';
	@override String get newContent => 'Nuovo contenuto';
	@override String get editMessageSendResult => 'Risultato invio modifica messaggio';
	@override String get editRequestSendComplete => 'Invio richiesta modifica completato';
	@override String get editFailed => 'Modifica non riuscita';
	@override String get editMessageException => 'Eccezione modifica messaggio';
	@override String get editOperationAbnormal => 'Operazione di modifica anomala';
	@override String get error => 'Errore';
	@override String get cannotOpenWebpage => 'Impossibile aprire la pagina web';
	@override String get selectImageFailedWithError => 'Selezione immagine non riuscita';
	@override String get reactionAdded => 'Reazione aggiunta';
	@override String get reactionCancelled => 'Reazione cancellata';
	@override String get retryFailedPleaseCheckNetwork => 'Nuovo tentativo fallito, controlla la connessione di rete';
	@override String get retryAbnormal => 'Ritentativo anomalo';
	@override String get deleteFailedPleaseTryAgain => 'Eliminazione non riuscita, riprova';
	@override String get deleteFailedPleaseCheckNetwork => 'Eliminazione non riuscita, controlla la connessione di rete';
	@override String get seconds => 'secondi';
	@override String get settingFailedPleaseTryAgain => 'Impostazione non riuscita, riprova';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => 'Eliminazione parziale riuscita: ${success} riusciti, ${fail} non riusciti';
	@override String get recordingCancelled => 'Registrazione cancellata';
	@override String get pullOfflineMessagesFailed => 'Recupero messaggi offline non riuscito';
	@override String get pullOfflineMessagesAbnormal => 'Recupero messaggi offline anomalo';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'Richiesta di logout non riuscita, controlla la connessione di rete';
	@override String get permissionOnlySupportAndroidAndIos => 'Il permesso supporta solo Android e iOS';
	@override String get retryingSend => 'Ritentativo invio in corso...';
	@override String get quickReplyOk => 'OK';
	@override String get quickReplyOkThanks => 'OK, grazie';
	@override String get noDetailedInfo => 'Questo utente non ha impostato la firma personale e altre informazioni dettagliate';
	@override String get noNewRegisteredUsers => 'Nessun nuovo utente registrato al momento Riprova più tardi';
	@override String get newRegisteredUsersTip => 'Gli utenti registrati di recente sono mostrati qui, puoi aggiungerli come amici';
	@override String get notificationFriendRequest => 'Richiesta di amicizia';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} vuole aggiungerti come amico';
	@override String get notificationGroupInvite => 'Invito di gruppo';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} ti invita a unirti al gruppo ${groupName}';
	@override String get youRevokedMessage => 'Hai revocato un messaggio';
	@override String get otherRevokedMessage => 'L\'altra parte ha revocato un messaggio';
	@override String get networkFailureTryAgain => 'Errore di rete, riprova!';
	@override String get networkNotAvailable => 'Rete attualmente non disponibile.';
	@override String get pleaseCheckNetworkConnection => 'Controlla la tua connessione di rete.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => 'Nessun preferito per ora. Vai a salvare qualche messaggio interessante!';
	@override String get fontPreviewText => 'Questo è il testo del corpo. Puoi vedere qui l\'effetto di diverse dimensioni del font.';
	@override String get smaller => 'Più piccolo';
	@override String currentFontScale({required Object param1, required Object param2}) => 'Attuale: ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => 'Valido fino al: ${time}';
	@override String get groupAlbumCreateFailed => 'Creazione fallita. Riprova più tardi.';
	@override String get groupAlbumDeleteTitle => 'Elimina album';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'Eliminare l\'album « ${name} » ?';
	@override String get groupAlbumDeleted => 'Album eliminato';
	@override String get groupAlbumDeleteFailed => 'Eliminazione fallita. Riprova più tardi.';
	@override String get groupAlbumRenameFailed => 'Modifica fallita. Riprova più tardi.';
	@override String get groupAlbumUploadTooltip => 'Carica immagine';
	@override String get groupAlbumDeleteTooltip => 'Elimina album';
	@override String get groupAlbumNoAlbum => 'Nessun album di gruppo';
	@override String get groupAlbumPhotoReadFailed => 'Lettura immagine fallita. Riprova.';
	@override String get groupAlbumPhotoUploaded => 'Immagine caricata';
	@override String get groupAlbumPhotoUploadFailed => 'Caricamento fallito. Riprova più tardi.';
	@override String groupAlbumUploadRetryFailed({required Object count}) => 'Riprova ${count} foto non caricate';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '${success} caricate, ${fail} non riuscite';
	@override String get groupAlbumCreateTooltip => 'Crea album';
	@override String get groupAlbumPhotoBatchDeleteTitle => 'Elimina immagini';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => 'Eliminare le ${count} immagini selezionate ?';
	@override String get groupAlbumPhotoDeleteFailed => 'Eliminazione fallita. Riprova più tardi.';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => '${count} immagini eliminate';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => '${success} eliminate, ${fail} fallite';
	@override String get groupAlbumPhotoDeleteTitle => 'Elimina immagine';
	@override String get groupAlbumPhotoDeleteConfirm => 'Eliminare questa immagine ?';
	@override String get groupAlbumPhotoDeleted => 'Immagine eliminata';
	@override String get groupAlbumPhotoBatchDeleteTooltip => 'Elimina';
	@override String get groupAlbumPhotoExitSelection => 'Esci dalla selezione';
	@override String get groupAlbumPhotoOpenFailed => 'Impossibile aprire il link dell\'immagine';
	@override String get groupAlbumPhotoNotFound => 'Immagine inesistente o eliminata';
	@override String get groupAlbumPhotoOpenExternal => 'Apri nell’app';
	@override String get groupAlbumPhotoCoverUpdated => 'Copertina album impostata';
	@override String get groupAlbumPhotoCoverFailed => 'Impostazione copertina fallita. Riprova più tardi.';
	@override String get groupAlbumPhotoNext => 'Successivo';
	@override String get groupAlbumPhotoResolution => 'Risoluzione';
	@override String get groupAlbumPhotoUploader => 'Caricato da';
	@override String get sectionDisplay => 'Visualizzazione';
	@override String get sectionTheme => 'Tema';
	@override String get selectLanguage => 'Lingua';
	@override String get completionSuggestions => 'Suggerimenti :';
	@override String get sectionGeneral => 'Generale';
	@override String get sectionPrivacySecurity => 'Privacy e sicurezza';
	@override String get sectionHelpAbout => 'Aiuto e info';
	@override String get msgOnlyVisibleToParties => 'Messaggio leggibile solo da mittente e destinatario';
	@override String get msgNotEncrypted => 'Messaggio non cifrato';
	@override String unreadCount({required Object count}) => '${count} non letti';
	@override String durationMinutes({required Object count}) => '${count} min';
	@override String durationSeconds({required Object count}) => '${count} s';
	@override String get rechargeAmountError => 'Importo tra 0.01 e 10000 yuan';
	@override String get rechargeSuccess => 'Ricaricato';
	@override String get rechargeConfirm => 'Conferma ricarica';
	@override String get transactionHistory2 => 'Transazioni';
	@override String get noTransactionHistory => 'Nessuna transazione';
	@override String get transactionTypeIncome => 'Ricarica';
	@override String get transactionTypeExpense => 'Spesa';
	@override String get sectionLoginCredentials => 'Credenziali';
	@override String get channelInvitations => 'Inviti canale';
	@override String get acceptInvitationFailed => 'Accettazione fallita';
	@override String get rejectInvitationFailed => 'Rifiuto fallito';
	@override String get invitationAccepted => 'Invito accettato';
	@override String get invitationRejected => 'Invito rifiutato';
	@override String get invitationStatusPending => 'In attesa';
	@override String get invitationStatusAccepted => 'Accettato';
	@override String get invitationStatusRejected => 'Rifiutato';
	@override String get invitationStatusExpired => 'Scaduto';
	@override String get invitationStatusCancelled => 'Annullato';
	@override String get invitationStatusUnknown => 'Sconosciuto';
	@override String get noReceivedInvitations => 'Nessun invito ricevuto';
	@override String get noSentInvitations => 'Nessun invito inviato';
	@override String get processingDots => 'In elaborazione...';
	@override String get purchaseFailed => 'Acquisto fallito. Riprova più tardi.';
	@override String get purchaseSuccess => 'Acquistato';
	@override String get insufficientBalanceTitle => 'Saldo insufficiente';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => 'Saldo: ${currency} ${balance}, richiesto: ${currency} ${price}. Ricarica prima.';
	@override String get goRecharge => 'Ricarica';
	@override String get noOrders => 'Nessun ordine';
	@override String get orderDetailLoadFailed => 'Dettagli ordine non disponibili';
	@override String orderNoLabel({required Object no}) => 'Ordine n°: ${no}';
	@override String get orderStatusCancelled => 'Annullato';
	@override String get orderStatusUnknown => 'Sconosciuto';
	@override String get fileOpenFailed => 'Impossibile aprire questo file';
	@override String get e2eeLocalBackup => 'Backup locale';
	@override String get e2eeLocalBackupDesc => 'Esporta un backup cifrato in locale o nel cloud';
	@override String get e2eeDeleteKey => 'Elimina chiave';
	@override String get e2eeDeleteKeyDesc => 'Elimina la chiave locale (irreversibile)';
	@override String get e2eeCurrentKeyInfo => 'Chiave attuale';
	@override String get e2eeE2EEEnabled => 'E2EE attivo';
	@override String get e2eeNoKeyDetected => 'Nessuna chiave E2EE rilevata';
	@override String get e2eeNoKeyDesc => 'Genera prima una coppia di chiavi o ripristina da backup';
	@override String get e2eeAboutTitle => 'Informazioni su E2EE';
	@override String get e2eeInfoPoint1 => '• Messaggi cifrati prima dell\'invio, il server non ne vede il contenuto';
	@override String get e2eeInfoPoint2 => '• Dopo cambio dispositivo o eliminazione chiave, i vecchi messaggi potrebbero essere indecifrabili';
	@override String get e2eeInfoPoint3 => '• Esegui regolarmente il backup delle chiavi per evitare perdite';
	@override String get e2eeExportBackup => 'Esporta backup';
	@override String get e2eeExportBackupDesc => 'Crea un backup cifrato';
	@override String get e2eeImportBackup => 'Importa backup';
	@override String get e2eeImportBackupDesc => 'Ripristina la chiave da un backup';
	@override String get e2eeGenerateKeyConfirm => 'Creare una nuova coppia di chiavi E2EE ?';
	@override String get e2eeWarnOldMessagesLost => '• Vecchi messaggi indecifrabili';
	@override String get e2eeWarnNeedNewBackup => '• Nuovo backup richiesto';
	@override String get e2eeConfirmGenerate => 'Genera';
	@override String get aiPlaintextConfirmTitle => 'Chat in chiaro con l\'assistente IA';
	@override String get aiPlaintextConfirmBody => 'Messaggi e allegati in questa chat NON sono cifrati end-to-end; il server può leggerli.';
	@override String get aiPlaintextConfirmNote => 'Questo dispositivo ricorderà la conferma e chiederà di nuovo se l\'identità o la chiave del contatto cambia.';
	@override String get aiPlaintextConfirmOk => 'Ho capito, invia';
	@override String get aiPlaintextConfirmCancel => 'Annulla';
	@override String get e2eeDeleteKeyConfirm => 'Eliminare la chiave attuale ?';
	@override String get e2eeWarnCannotRestore => '• Eliminazione irreversibile';
	@override String get e2eeWarnAllMsgsLost => '• Tutti i messaggi E2EE indecifrabili';
	@override String get e2eeConfirmDelete => 'Elimina';
	@override String get e2eeKeyGeneratedSuccess => 'Chiave generata';
	@override String e2eeDeviceIdInfo({required Object id}) => 'ID dispositivo: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'ID chiave: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => 'Creato il: ${time}';
	@override String get e2eeImportantNote => 'Importante';
	@override String get e2eeWarnOldMayNotDecrypt => '• Vecchi messaggi potrebbero essere indecifrabili';
	@override String get e2eeSuggestBackupNow => '• Esporta il backup ora';
	@override String get e2eeGoBackup => 'Backup';
	@override String get e2eeKeyGenerateFailed => 'Generazione fallita. Riprova.';
	@override String get e2eeKeyDeleted => 'Chiave eliminata';
	@override String get e2eeDeleteFailed => 'Eliminazione fallita. Riprova.';
	@override String get webFeatureNotification => 'Notifiche desktop';
	@override String get webFeatureNotificationDesc => 'Ricevi i nuovi messaggi anche in background';
	@override String get webQRConfirmOnPhone => 'Conferma sul mobile';
	@override String get webQRLoginFailed => 'Accesso fallito';
	@override String get webQRLoginSuccess => 'Connesso';
	@override String webQRExpiresIn({required Object seconds}) => 'Scade tra ${seconds} s';
	@override String get webQRStatusFailed => 'Accesso fallito. Riprova.';
	@override String get webQRStatusSuccess => 'Reindirizzamento...';
	@override String get webLoginEmptyError => 'Account e password richiesti';
	@override String get webQRGenerateFailed => 'QR code non disponibile';
	@override String get webQRTokenInvalid => 'Token di accesso non valido';
	@override String get e2eeErrNoRecipientKey => 'Chiave dispositivo destinatario non disponibile, messaggio non inviato';
	@override String get e2eeDecryptFailed => 'Messaggio indecifrabile';
	@override String get e2eeDecryptFailedReasons => 'Messaggio indecifrabile. Cause possibili :';
	@override String get e2eeDecryptReasonOtherDevice => '• Accesso su altro dispositivo';
	@override String get e2eeDecryptReasonKeyExpired => '• Chiave dispositivo scaduta';
	@override String get e2eeDecryptReasonDataCorrupt => '• Dati app corrotti';
	@override String get e2eeDecryptChooseSolution => 'Scegli una soluzione :';
	@override String get e2eeDecryptRecreateHint => 'Nota: dopo la ricreazione, l\'altra persona deve recuperare la tua nuova chiave; i messaggi crittografati non ancora consegnati durante il cambio potrebbero non essere reinviati automaticamente. La cronologia dei messaggi non è interessata.';
	@override String get e2eePeerKeyChanged => 'Il codice di sicurezza di questo contatto è cambiato (potrebbe aver reinstallato l\'app o cambiato dispositivo). Se la sicurezza è importante per te, verifica la sua identità tramite un altro canale.';
	@override String get e2eeDecryptActionRecreateKey => 'Ricrea chiave (consigliato)';
	@override String get e2eeDecryptActionRelogin => 'Nuovo accesso';
	@override String get e2eeDecryptActionRemindLater => 'Più tardi';
	@override String get e2eeBackupExportTitle => 'Esporta backup E2EE';
	@override String get e2eeBackupPwdCantRecover => '• Password irreversibile, conservala con cura !';
	@override String get e2eeBackupStoreMultipleNote => '• Conserva il backup in più posti (email, cloud, USB)';
	@override String get e2eeBackupPwdLabel => 'Password *';
	@override String get e2eeBackupPwdHint => 'Min. 12 caratteri, maiusc/minusc, numeri, simboli';
	@override String get e2eeBackupConfirmPwdLabel => 'Conferma *';
	@override String get e2eeBackupConfirmPwdHint => 'Reinserisci la password';
	@override String get e2eeBackupNoteLabel => 'Nota (facoltativo)';
	@override String get e2eeBackupNoteHint => 'es. Backup principale - gen. 2026';
	@override String get e2eeBackupPwdStrengthLabel => 'Robustezza';
	@override String get e2eeBackupPwdWeak => 'Debole';
	@override String get e2eeBackupPwdMedium => 'Media';
	@override String get e2eeBackupPwdStrong => 'Forte';
	@override String get e2eeBackupPwdVeryStrong => 'Molto forte';
	@override String get e2eeBackupGenerateBtn => 'Crea backup';
	@override String get e2eeBackupFileGenerated => 'Backup creato !';
	@override String get e2eeBackupShareBtn => 'Condividi via email/cloud';
	@override String get e2eeBackupShareContent => 'Questo è il mio backup della chiave E2EE Imboy. Conservalo con cura, non condividerlo.';
	@override String get e2eeBackupErrPwdMismatch => 'Le password non corrispondono';
	@override String get e2eeBackupErrNoKeyData => 'Dati chiave non disponibili';
	@override String get e2eeBackupErrExportFailed => 'Esportazione fallita. Riprova.';
	@override String get e2eeBackupErrShareFailed => 'Condivisione fallita. Riprova.';
	@override String get e2eeBackupExportSuccessTitle => 'Backup esportato';
	@override String get e2eeBackupExportSuccessBody => 'Backup chiave E2EE creato.';
	@override String get e2eeBackupImportantNoteColon => 'Importante:';
	@override String get e2eeBackupKeepSafe => '• Backup e password al sicuro';
	@override String get e2eeBackupStoreMultipleLoc => '• Conserva in più posti';
	@override String get e2eeBackupPwdCantRecoverNote => '• Password irreversibile';
	@override String get e2eeBackupImportTitle => 'Importa backup E2EE';
	@override String get e2eeBackupImportGuide => 'Istruzioni';
	@override String get e2eeBackupImportReplaceKey => '• La chiave E2EE attuale sarà sostituita';
	@override String get e2eeBackupImportTrustedSource => '• Importa solo da fonti affidabili';
	@override String get e2eeBackupSelectFile => 'Scegli file';
	@override String get e2eeBackupSelectFileHint => 'Tocca per scegliere (.enc)';
	@override String get e2eeBackupInfoTitle => 'Info backup';
	@override String get e2eeBackupVersionLabel => 'Versione';
	@override String get e2eeBackupAlgorithmLabel => 'Algoritmo';
	@override String get e2eeBackupFileSizeLabel => 'Dimensione';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} byte';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'File: ${name}';
	@override String get e2eeBackupFileValid => '✓ Formato valido';
	@override String get e2eeBackupImportPwdHint => 'Password del backup';
	@override String get e2eeBackupImportBtn => 'Importa chiave';
	@override String get e2eeBackupErrSelectFile => 'Selezione fallita. Riprova.';
	@override String get e2eeBackupErrValidateFailed => 'Validazione fallita. Controlla il formato.';
	@override String get e2eeBackupErrImportFailed => 'Importazione fallita. Controlla la password.';
	@override String get e2eeBackupImportSuccessTitle => 'Importata';
	@override String get e2eeBackupImportSuccessBody => 'Chiave E2EE ripristinata !';
	@override String get e2eeBackupImportSuccessNote => 'Nota: solo le sessioni di gruppo incluse in questo backup e salvate correttamente consentono di leggere la cronologia corrispondente. La cronologia individuale non è recuperabile perché le chiavi 1:1 non vengono salvate tra dispositivi.';
	@override String get e2eeBackupHistoryGrantTitle => 'Ripristina chiavi di gruppo storiche';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'Questa azione autorizza separatamente il dispositivo a ripristinare ${count} chiavi di gruppo e a decifrare la cronologia solo entro la generazione di appartenenza e l\'intervallo di sequenza di ogni chiave. Le chiavi identità sono già ripristinate; annullando queste chiavi di gruppo vengono ignorate.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => 'Chiavi di gruppo storiche: ${restored} autorizzate e ripristinate, ${omitted} omesse';
	@override String get e2eeBackupErrAccountMismatch => 'Questo backup appartiene a un altro account; ripristino rifiutato';
	@override String get e2eeBackupErrStaleBackup => 'Questo backup è più vecchio dell\'ultimo ripristino riuscito su questo dispositivo (possibile replay); rifiutato';
	@override String get e2eeBackupRestorePartialTitle => 'Completato parzialmente';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'Chiavi E2EE ripristinate; la scrittura delle chiavi di gruppo è stata interrotta (${written}/${total} voci). Reimporta lo stesso backup per riprendere — le scritture ripetute sono sicure';
	@override String get e2eeBackupSafetyNumberChangedNote => 'La chiave di identità di questo dispositivo è cambiata, quindi i numeri di sicurezza con i tuoi contatti cambieranno. Verifica di nuovo';
	@override String get e2eeBackupCreatedAtRow => 'Creato il';
	@override String get e2eeBackupCloudUploadBtn => 'Backup su cloud';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'Backup su cloud completato (versione ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => 'Backup su cloud non riuscito, riprova';
	@override String get e2eeBackupCloudRestoreTitle => 'Ripristina dal backup cloud';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'Backup cloud rilevato (versione ${version})';
	@override String get e2eeBackupCloudRestoreBtn => 'Ripristina dal cloud';
	@override String get e2eeBackupCloudRestoreConfirmNote => 'Il ripristino sovrascriverà le chiavi E2EE attuali di questo dispositivo';
	@override String get e2eeBackupCloudPwdHint => 'Inserisci la passphrase di backup';
	@override String get e2eeBackupErrNoCloudBackup => 'Nessun backup cloud';
	@override String get e2eeBackupErrCloudPwd => 'Passphrase errata o backup danneggiato';
	@override String get e2eeBackupErrCloudRestoreFailed => 'Ripristino cloud non riuscito, riprova';
	@override String get e2eeBackupUrlImportTitle => 'Oppure importa da un link';
	@override String get e2eeBackupUrlImportHint => 'Incolla l\'URL del file di backup (solo HTTPS); verrà scaricato e verificato automaticamente';
	@override String get e2eeBackupUrlFieldLabel => 'URL del file di backup';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'Scarica e verifica';
	@override String get e2eeBackupUrlDownloading => 'Download in corso…';
	@override String get e2eeBackupErrUrlInvalid => 'URL non valido, solo HTTPS';
	@override String get e2eeBackupErrUrlDownload => 'Download non riuscito, controlla URL e rete';
	@override String get e2eeBackupErrUrlTimeout => 'Timeout del download, riprova';
	@override String get e2eeBackupErrUrlTls => 'Connessione sicura non riuscita, impossibile verificare il certificato del server';
	@override String get e2eeBackupErrUrlHttp => 'Il server ha restituito un errore';
	@override String get e2eeBackupErrUrlEmpty => 'Il server ha restituito contenuto vuoto';
	@override String get e2eeBackupErrUrlTooLarge => 'File troppo grande (supera il limite di 10 MB)';
	@override String get passwordEncryptFailed => 'Cifratura password fallita';
	@override String get initConfigTimeout => 'Timeout: controlla la rete o il server';
	@override String initConfigNetworkError({required Object code}) => 'Errore di rete o server (HTTP ${code})';
	@override String get initConfigProtocolError => 'Protocollo server errato';
	@override String get initConfigFetchFailed => 'Configurazione non disponibile. Controlla la rete.';
	@override String get saveFailedRetry => 'Salvataggio fallito. Riprova.';
	@override String get downloadFileNotFound => 'File scaricato inesistente. Riprova.';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'Verifica fallita, riscaricamento (${retry}/${max})';
	@override String get downloadHashFailed => 'Verifiche multiple fallite. Controlla la rete.';
	@override String get buttonBackHome => 'Home';
	@override String get featureNotEnabled => 'Funzione non disponibile';
	@override String featureDisabledName({required Object name}) => 'Funzione ${name} non disponibile';
	@override String get imageLoadFailed => 'Caricamento fallito';
	@override String loadFailedWithError({required Object error}) => 'Errore: ${error}';
	@override String get webAudioNotSupported => 'Messaggi vocali non supportati sul Web';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'Errore: ${error}';
	@override String get redPacket => 'Busta rossa';
	@override String get transfer => 'Bonifico';
	@override String get withdraw => 'Preleva';
	@override String get redPacketSend => 'Invia busta';
	@override String get redPacketDetail => 'Dettagli busta';
	@override String get transferSend => 'Avvia bonifico';
	@override String get greetingDefault => 'Buon anno';
	@override String transferAmountYuan({required Object amount}) => 'Inviato: ${amount} yuan';
	@override String get insufficientBalance => 'Saldo insufficiente';
	@override String get withdrawSuccess => 'Prelievo riuscito';
	@override String get withdrawConfirm => 'Conferma prelievo';
	@override String get withdrawFeeNotice => 'Commissioni e tempi di accredito dipendono dal regolamento effettivo';
	@override String get withdrawAmountError => 'Importo minimo 0.01 yuan';
	@override String get withdrawAccountEmpty => 'Conto di prelievo richiesto';
	@override String get withdrawMethod => 'Metodo di prelievo';
	@override String get withdrawAmountLabel => 'Importo del prelievo';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'Saldo del portafoglio ￥${balance}';
	@override String get withdrawAccountHintAlipay => 'Conto di prelievo (e-mail o numero di telefono)';
	@override String get withdrawAccountHintWechat => 'Conto di prelievo (ID WeChat)';
	@override String get withdrawAlipayFormatError => 'Inserisci un\'e-mail o un numero di telefono Alipay valido';
	@override String get withdrawWechatFormatError => 'Inserisci un ID WeChat valido (6-20 caratteri, che inizia con una lettera)';
	@override String withdrawConfirmAmount({required Object amount}) => 'Importo del prelievo: ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => 'Metodo di prelievo: ${method}';
	@override String withdrawConfirmAccount({required Object account}) => 'Conto di prelievo: ${account}';
	@override String get showPassword => 'Mostra password';
	@override String get hidePassword => 'Nascondi password';
	@override String get turnOnFlashlight => 'Accendi il flash';
	@override String get turnOffFlashlight => 'Spegni il flash';
	@override String get pauseScan => 'Metti in pausa la scansione';
	@override String get resumeScan => 'Riprendi la scansione';
	@override String get enterFullscreen => 'Attiva schermo intero';
	@override String get exitFullscreen => 'Esci da schermo intero';
	@override String get developer => 'Sviluppatore';
	@override String get fontSizeOptionSmall => 'Piccolo';
	@override String get fontSizeOptionNormal => 'Standard';
	@override String get fontSizeOptionMedium => 'Medio';
	@override String get fontSizeOptionLarge => 'Grande';
	@override String get fontSizeOptionExtraLarge => 'Molto grande';
	@override String get fontSizeOptionHuge => 'Enorme';
	@override String get searchFailedRetry => 'Ricerca non riuscita, riprova';
	@override String get searchDisabledTitle => 'Ricerca messaggi non disponibile';
	@override String get searchDisabledByEncryption => 'La crittografia end-to-end è attiva: il server non può leggere i messaggi, quindi la ricerca full-text non è disponibile';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'Formato video non supportato, URI del video non trovato';
	@override String get amountMustPositive => 'L\'importo deve essere maggiore di 0';
	@override String get answer => 'Rispondi';
	@override String get collapse => 'Comprimi';
	@override String get complianceKeyChangedActionConfirm => 'Conferma rotazione';
	@override String get complianceKeyChangedActionKeep => 'Non confermare per ora';
	@override String get complianceKeyChangedBody => 'La chiave pubblica di audit di conformità distribuita dal server non corrisponde al valore bloccato localmente. Se si tratta di una rotazione della chiave intenzionale dell\'amministratore, tocca «Conferma rotazione»; in caso contrario non continuare a inviare messaggi cifrati e contatta l\'amministratore per una verifica.';
	@override String get complianceKeyChangedTitle => 'La chiave di audit di conformità è cambiata';
	@override String get declineCall => 'Rifiuta';
	@override String get e2eeErrPeerNotOnboarded => 'L\'altro non ha ancora effettuato l\'accesso da nessun dispositivo, impossibile inviare in cifratura per ora; attendi che l\'altro effettui l\'accesso e riprova';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'Chiave di recupero copiata, gli appunti verranno cancellati automaticamente tra ${seconds} secondi, salvala al più presto';
	@override String get e2eeErrAttachmentSeal => 'Impossibile sigillare l\'allegato crittografato, il file non è stato caricato. Riprova più tardi';
	@override String get e2eeErrForwardPlaintextTarget => 'La chat di destinazione non è cifrata end-to-end, l\'allegato cifrato non può essere inoltrato';
	@override String get e2eeErrForwardUndecryptable => 'Impossibile decifrare l\'allegato cifrato originale su questo dispositivo; inoltro non riuscito';
	@override String get e2eeRetryFailedMessages => 'Riprova i messaggi non decifrati';
	@override String e2eeRetryFailedDone({required Object count}) => 'Ritentata la decifratura di ${count} messaggi';
	@override String get e2eeRetryFailedNone => 'Nessun messaggio da riprovare';
	@override String get e2eeModeStandard => 'Modalità standard';
	@override String get e2eeModeCompliance => 'Crittografia di conformità';
	@override String get e2eeModeStrict => 'Crittografia end-to-end';
	@override String get e2eeRecoveryKeySaveNote => 'Salva subito questa chiave di recupero (screenshot o conservala in un gestore di password). Se dimentichi la passphrase è l\'unico strumento per decifrare il backup; se la perdi, il backup non sarà più recuperabile.';
	@override String get e2eeRecoveryKeyTitle => 'Chiave di recupero';
	@override String get e2eeUseRecoveryKey => 'Genera chiave di recupero (strumento di riserva in caso di passphrase dimenticata)';
	@override String get enterAmount => 'Inserisci l\'importo';
	@override String get expandFull => 'Espandi';
	@override String f2fEnteringGroup({required Object count}) => '${count} persone si sono unite alla chat di gruppo';
	@override String get f2fSecretCode => 'Codice segreto';
	@override String get hoursAgo => 'ore fa';
	@override String get initConfigDecryptFailed => 'Decifratura della configurazione non riuscita: la chiave di sicurezza dell\'app non corrisponde a quella del server, aggiorna l\'app o contatta l\'amministratore';
	@override String get justNow => 'Proprio ora';
	@override String get me => 'Io';
	@override String get minimize => 'Riduci a icona';
	@override String get minutesAgo => 'minuti fa';
	@override String get momentsHasFailedUploads => 'Ci sono media il cui caricamento non è riuscito, riprova o rimuovili prima di pubblicare';
	@override String get noHistory => 'Nessuna cronologia per ora';
	@override String get noNewRegisteredUsersTitle => 'Nessun nuovo utente registrato per ora';
	@override String get payReceiveSuccess => 'Ricezione riuscita!';
	@override String get purchaseConfirming => 'Pagamento in fase di conferma, controlla lo stato dell\'ordine più tardi';
	@override String get reconnecting => 'Connessione debole, riconnessione in corso…';
	@override String get redPacketAmountTooSmall => 'L\'importo totale deve essere almeno pari al numero di buste × 0,01 yuan';
	@override String get redPacketBrand => 'Busta rossa IMBoy';
	@override String get redPacketCount => 'Numero di buste';
	@override String get redPacketCountEmpty => 'Inserisci il numero di buste';
	@override String get redPacketCountMin => 'Il numero di buste deve essere almeno 1';
	@override String get redPacketCountUnit => 'pz';
	@override String get redPacketCurrentLucky => 'Attuale: busta fortunata';
	@override String get redPacketCurrentNormal => 'Attuale: busta normale';
	@override String get redPacketDialogSubtitle => 'Buona fortuna e tanta prosperità';
	@override String get redPacketDialogTitle => 'Ti ho inviato una busta rossa';
	@override String get redPacketFetchError => 'Errore nel recupero dei dettagli della busta';
	@override String get redPacketFetchFailed => 'Impossibile recuperare i dettagli della busta';
	@override String get redPacketGreetingLabel => 'Messaggio / auguri';
	@override String get redPacketNotFound => 'La busta rossa non esiste o è stata eliminata';
	@override String redPacketReceiverLabel({required Object uid}) => 'Utente: ${uid}';
	@override String get redPacketSingleAmount => 'Importo per busta';
	@override String get redPacketStuffLucky => 'Invia busta fortunata';
	@override String get redPacketStuffNormal => 'Invia dal portafoglio';
	@override String get redPacketSwitchToLucky => 'Passa a busta fortunata';
	@override String get redPacketSwitchToNormal => 'Passa a busta normale';
	@override String get redPacketTotalAmount => 'Importo totale';
	@override String get redPacketView => 'Vedi busta rossa';
	@override String get switchCamera => 'Cambia fotocamera';
	@override String timeDaysShort({required Object count}) => '${count}g';
	@override String timeHoursShort({required Object count}) => '${count}h';
	@override String timeMinutesShort({required Object count}) => '${count}m';
	@override String get timeNowShort => 'adesso';
	@override String get transferAccepted => 'Ricevuto';
	@override String get transferAmountLabel => 'Importo del bonifico';
	@override String get transferConfirm => 'Conferma bonifico';
	@override String get transferDefaultRemark => 'Bonifico a un amico';
	@override String get transferMinAmountError => 'L\'importo minimo del bonifico è 0,01 yuan';
	@override String get transferPending => 'In attesa di conferma dell\'altro';
	@override String get transferReceiving => 'Ricezione in corso...';
	@override String get transferRefunded => 'Restituito';
	@override String get transferRemarkLabel => 'Note del bonifico';
	@override String get transferTapToReceive => 'Tocca per ricevere';
	@override String uploadPartialFailed({required Object count}) => 'Caricamento non riuscito per ${count} elementi';
	@override String get voiceSttConverting => 'Riconoscimento in corso...';
	@override String get voiceSttNotConfigured => 'La conversione in testo non è ancora configurata';
	@override String get voiceSttPreviewTitle => 'Anteprima di conversione vocale in testo';
	@override String get retry => 'Riprova';
	@override String get retrying => 'Riprovo…';
	@override String get denylistResultUnknown => 'Il risultato è sconosciuto. Controlla prima l’elenco dei blocchi.';
	@override String get denylistLocalNotSynced => 'Il server ha elaborato la richiesta, ma lo stato locale non è sincronizzato.';
	@override String get friendConfirmResultUnknown => 'Il risultato della conferma è sconosciuto. Controlla prima la relazione.';
	@override String get legacyUploadRecoveryTitle => 'Recupera allegato';
	@override String get legacyUploadRecoveryBody => 'Il record originale viene conservato. Controlla prima la chat; se il messaggio originale non è stato inviato, scegli un file per un nuovo messaggio.';
	@override String get legacyUploadSelectOriginal => 'Scegli file e invia nuovo messaggio';
	@override String get legacyUploadOutboxCheck => 'Il messaggio potrebbe essere già in coda. Controlla la chat prima di reinviarlo.';
	@override String get legacyUploadRecoveryMismatch => 'Il file non corrisponde o il recupero non è disponibile.';
	@override String get legacyUploadRecoveryContinues => 'Allegato recuperato; elaborazione del messaggio originale in corso.';
	@override String get legacyUploadReturnToOriginalPage => 'Il caricamento è incompleto. Torna alla pagina originale, seleziona il file e invia.';
	@override String get f2fLocationRequired => 'Attiva il permesso e i servizi di localizzazione e riprova con gli amici vicini.';
	@override String get f2fMemberHint => 'Tocca un avatar per vedere il profilo e aggiungere la persona agli amici.';
	@override String get pleaseSelectLocation => 'Seleziona una posizione';
	@override String get myLocation => 'La mia posizione';
	@override String get searchConversations => 'Conversazioni';
	@override String get webpageLoadProblem => 'Si è verificato un problema nel caricamento della pagina. Riprova.';
	@override String get webReadOnlySettingsHint => 'Sul Web è disponibile solo la lettura. Modifica questa impostazione nell’app.';
	@override String get legacyUploadCheckLocal => 'Controlla stato di invio locale';
	@override String get textTooLarge => 'Il testo supera 64 KiB. Modificalo e riprova.';
	@override String get e2eeBackupDeviceKeySyncPending => 'Nota: la sincronizzazione dell\'identità del dispositivo non è completata; questo dispositivo potrebbe momentaneamente non decifrare i nuovi messaggi. Dopo un nuovo accesso la sincronizzazione si completerà automaticamente';
	@override String get e2eeBackupSetupBlockedToast => 'Completa prima la configurazione del backup delle chiavi';
	@override String get e2eeBackupSetupBody => 'Solo dopo aver impostato una frase di recupero e caricato il backup nel cloud sarà possibile ritrovare la cronologia chat cifrata a cambio dispositivo o reinstallazione; senza backup, i messaggi della cronologia saranno indecifrabili sul nuovo dispositivo.';
	@override String get e2eeBackupSetupBusyHint => 'Cifratura locale e caricamento sul cloud in corso, attendi; con rete debole puoi toccare «Più tardi» qui sotto per saltare';
	@override String get e2eeBackupSetupLater => 'Più tardi (verrà ricordato al prossimo avvio)';
	@override String get e2eeBackupSetupLaterConfirmBody => 'Senza configurazione, questa cronologia chat cifrata sarà indecifrabile e irreperibile dopo un cambio dispositivo o una reinstallazione. Al prossimo avvio verrai ricordato di nuovo.';
	@override String get e2eeBackupSetupLaterConfirmLeave => 'Non configurare';
	@override String get e2eeBackupSetupLaterConfirmStay => 'Continua la configurazione';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'Non configurare il backup?';
	@override String get e2eeBackupSetupPostponedToast => 'Rinviato; al prossimo avvio verrai ricordato di nuovo';
	@override String get e2eeBackupSetupPwdHint => 'Scegli la tua frase di recupero, oppure tocca qui sotto per generare una chiave di recupero casuale';
	@override String get e2eeBackupSetupPwdTooShort => 'La frase deve avere almeno 8 caratteri';
	@override String get e2eeBackupSetupSavedNote => 'La frase di recupero è salvata nell\'archivio sicuro del dispositivo; ai futuri cambi delle chiavi il backup sarà ricaricato automaticamente, senza reinserirla.';
	@override String get e2eeBackupSetupSubmit => 'Completa e carica il backup nel cloud';
	@override String get e2eeBackupSetupTimeoutToast => 'Timeout del caricamento; controlla la rete e riprova, oppure configura più tardi';
	@override String get e2eeBackupSetupTitle => 'Proteggi la tua cronologia cifrata';
	@override String get e2eeBackupSetupUploading => 'Caricamento in corso…';
	@override String get e2eeBackupSetupWeakHint => 'Frase breve; sono consigliati almeno 12 caratteri, oppure tocca «Genera chiave di recupero» qui sotto per usare una chiave casuale';
	@override String get attachmentRecoveryUnavailable => 'Impossibile recuperare l’allegato originale. L’attività è stata conservata.';
	@override String get attachmentRecoveryContinue => 'Recupera l’allegato selezionato';
	@override String get attachmentRecoveryCheckSubmission => 'Controlla nella pagina originale se le modifiche sono state inviate.';
	@override String get attachmentRecoveryReselect => 'Seleziona nuovamente il file nella pagina originale.';
}

// Path: complaint
class _Translations$complaint$it_IT extends Translations$complaint$zh_CN {
	_Translations$complaint$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get complaint => 'Reclamo';
	@override String get e2eeConsentTitle => 'Invia prove crittografate';
	@override String get e2eeConsentBody => 'Questo messaggio è cifrato end-to-end; il server non può vederne il contenuto. Inviare un estratto renderà visibile il testo selezionato ai moderatori per la revisione. Acconsenti?';
	@override String get e2eeConsentSubmit => 'Acconsenti e invia';
	@override String get e2eeConsentDecline => 'Solo segnala (senza contenuto)';
}

// Path: complaintReason
class _Translations$complaintReason$it_IT extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get spam => 'Spam';
	@override String get harassment => 'Molestie';
	@override String get inappropriate => 'Contenuto inappropriato';
	@override String get other => 'Altro';
}

// Path: contact
class _Translations$contact$it_IT extends Translations$contact$zh_CN {
	_Translations$contact$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'Bloccato';
	@override String get applyChanges => 'Riavvia l’app per applicare le modifiche.';
	@override String get inputNewTag => 'Inserisci nuovo tag...';
	@override String get denylist => 'Lista bloccati';
	@override String get denylistEmpty => 'Lista bloccati vuota';
	@override String get favoriteGroupTagsEtc => 'Raccolta nomi, nomi gruppo, tag ecc.';
	@override String get newFriend => 'Nuovo amico';
	@override String get recommendToFriend => 'Consiglialo agli amici';
	@override String get remark => 'Nota';
	@override String get remarksTags => 'Note e tag';
	@override String get selectAGroup => 'Seleziona un gruppo';
	@override String get selectFriends => 'Seleziona amici';
	@override String get tags => 'Tag';
	@override String get suggestedTags => 'Tag suggeriti';
	@override String get pleaseEnterRemark => 'Inserisci nota';
	@override String get enterRemark => 'Inserisci nome nota';
	@override String get pleaseEnterTags => 'Inserisci tag';
	@override String get momentsVisibilityFriends => 'Solo amici';
	@override String tagLengthExceeded({required Object param}) => 'La lunghezza del tag non può superare i ${param} caratteri';
	@override String maxTagsExceeded({required Object param}) => 'Massimo ${param} tag consentiti';
	@override String selectedTags({required Object param, required Object max}) => 'Tag selezionati (${param}/${max})';
	@override String get friendRequestSent => 'Inviato';
	@override String get channelMaxTagsCount => 'Massimo 8 tag';
	@override String get tagInputHint => 'Tag...';
}

// Path: customerService
class _Translations$customerService$it_IT extends Translations$customerService$zh_CN {
	_Translations$customerService$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get entryTitle => 'Area supporto';
	@override String get entrySubtitle => 'Prendi in carico e gestisci le conversazioni clienti in attesa';
	@override String get title => 'Area supporto';
	@override String get tabQueued => 'In attesa';
	@override String get tabActive => 'In gestione';
	@override String get tabClosed => 'Chiuse';
	@override String get countUnavailable => '--';
	@override String get orgSelectorLabel => 'Organizzazione';
	@override String get noSeatTitle => 'Nessuna postazione disponibile';
	@override String get noSeatHint => 'Non hai postazioni di assistenza attive. Contatta l\'amministratore della tua organizzazione';
	@override String get waitingJustNow => 'proprio ora';
	@override String waitingMinutes({required Object n}) => '${n} min';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} h ${m} min';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} g ${h} h';
	@override String get sourceWidget => 'Web';
	@override String get sourceLabel => 'Origine';
	@override String get queuedEmptyTitle => 'Nessuna conversazione in attesa';
	@override String get queuedEmptyHint => 'Trascina per aggiornare: le nuove conversazioni compariranno qui';
	@override String get loadingMore => 'Caricamento altri…';
	@override String get loadMoreFailed => 'Caricamento non riuscito. Scorri verso l\'alto per riprovare';
	@override String get noMore => 'Nessun\'altra conversazione';
	@override String get claimAction => 'Prendi in carico';
	@override String get claimSuccess => 'Preso in carico';
	@override String get claimConflict => 'Questa conversazione è stata presa in carico da un\'altra postazione o il suo stato è cambiato. La coda è stata aggiornata';
	@override String get claimOffboardingRequired => 'Passaggio di consegne in corso; la presa in carico non è disponibile';
	@override String get claimForbidden => 'Postazione sospesa; la presa in carico non è disponibile';
	@override String get claimFailed => 'Presa in carico non riuscita. Riprova più tardi';
	@override String get seatAtCapacity => 'Capacità della postazione esaurita (limite di conversazioni attive raggiunto). Chiudi una conversazione attiva o chiedi a un admin di aumentare il limite';
	@override String get activeEmptyTitle => 'Nessuna conversazione in gestione';
	@override String get activeEmptyHint => 'Prendi in carico una conversazione dalla coda e comparirà qui';
	@override String get closedEmptyTitle => 'Nessuna conversazione chiusa';
	@override String get closedEmptyHint => 'Le conversazioni chiuse vengono archiviate qui';
	@override String get loadFailedTitle => 'Caricamento non riuscito';
	@override String get offlineHint => 'Rete non disponibile. Controlla la connessione e riprova';
	@override String get seatSuspendedNotice => 'Postazione sospesa; la coda è in sola lettura';
	@override String get sessionTitle => 'Conversazione di assistenza';
	@override String get channelUnavailable => 'Canale messaggi momentaneamente non disponibile; in attesa del collegamento della sessione lato server';
	@override String get visitorLabel => 'Cliente';
	@override String get seatLabel => 'Operatore';
	@override String get inputHint => 'Scrivi una risposta…';
	@override String get attachAction => 'Allega';
	@override String get attachUploaded => 'Allegato caricato';
	@override String get attachPreviewTitle => 'Anteprima allegato (canale sicuro aziendale)';
	@override String get attachUnnamedFile => 'Allegato';
	@override String attachStatusUnavailable({required Object size}) => 'Non disponibile · ${size}';
	@override String get attachUnsupportedType => 'Tipo di file non supportato. Scegli un altro file';
	@override String get attachBinaryNoPreview => 'Contenuto binario, anteprima non disponibile';
	@override String get transferAction => 'Trasferisci';
	@override String get transferTitle => 'Trasferisci a un operatore della stessa azienda';
	@override String get transferEmpty => 'Nessuna postazione di assistenza trasferibile in azienda';
	@override String get targetAvailable => 'Disponibile';
	@override String get targetBusy => 'Occupato';
	@override String get transferConfirmTitle => 'Conferma trasferimento';
	@override String transferConfirmBody({required Object name}) => 'Trasferire questa conversazione a ${name}? Non la gestirai più.';
	@override String get transferSuccess => 'Trasferita';
	@override String get transferConflict => 'Lo stato della conversazione è cambiato. Aggiorna, verifica e conferma di nuovo.';
	@override String get transferFailed => 'Trasferimento non riuscito. Riprova più tardi';
	@override String get closeAction => 'Chiudi conversazione';
	@override String get closeTitle => 'Conferma chiusura';
	@override String get closeBody => 'Dopo la chiusura, al cliente verrà chiesto di valutare; la conversazione diventa di sola lettura.';
	@override String get closeReasonLabel => 'Motivo (facoltativo)';
	@override String closeReasonTooLong({required Object max}) => 'Il motivo non può superare ${max} caratteri';
	@override String get closeSuccess => 'Conversazione chiusa';
	@override String get closeConflict => 'Lo stato della conversazione è cambiato. Aggiorna, verifica e conferma di nuovo.';
	@override String get closeFailed => 'Chiusura non riuscita. Riprova più tardi';
	@override String get waitingRatingTitle => 'Chiusa — in attesa della valutazione del cliente';
	@override String get ratedTitle => 'Il cliente ha valutato questa conversazione';
	@override String ratingScoreLabel({required Object score}) => 'Valutazione del cliente: ${score} stelle';
	@override String get ratingUnknownTitle => 'Stato della valutazione sconosciuto';
	@override String ratingTimeLabel({required Object time}) => 'Valutata alle: ${time}';
	@override String get readOnlySuspended => 'Postazione sospesa; il canale è in sola lettura e la sincronizzazione in background è stata arrestata';
	@override String get offboardingRequired => 'Passaggio di consegne in corso; la gestione è stata trasferita e questa conversazione è in sola lettura';
	@override String get closedReadonly => 'Conversazione chiusa; contenuto solo visibile';
	@override String get ratedReadonly => 'Conversazione valutata e conclusa; contenuto solo visibile';
	@override String get sendFailed => 'Invio non riuscito. Riprova più tardi';
	@override String get sendConflict => 'Lo stato della sessione è cambiato; lo stato più recente è stato aggiornato per te';
	@override String get attachUploadFailed => 'Caricamento dell\'allegato non riuscito. Riprova';
	@override String get transferredAway => 'Questa conversazione è stata trasferita a un altro operatore ed è in sola lettura per te';
	@override String get presenceMenuLabel => 'Stato postazione';
	@override String get presenceUnavailable => 'Stato non disponibile';
	@override String get seatDisabledNotice => 'Postazione disabilitata';
	@override String get presenceStatusOnline => 'Online';
	@override String get presenceStatusAway => 'Assente';
	@override String get presenceStatusBusy => 'Occupato';
	@override String get presenceStatusOffline => 'Offline';
	@override String get presenceAwayAction => 'Imposta assente';
	@override String get presenceResumeAction => 'Riprendi automatico';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} conversazioni';
	@override String unreadBadgeLabel({required Object n}) => '${n} non letti';
	@override String get actionDraftWarning => 'C\'è una bozza non inviata; confermare questa azione non la invierà.';
	@override String get actionSendingWarning => 'Un messaggio è in fase di invio; attendi l\'esito finale e verifica prima di confermare.';
	@override String get actionUploadingWarning => 'Un allegato è in caricamento; attendi l\'esito finale e verifica prima di confermare.';
	@override String get actionUnconfirmedWarning => 'Restano messaggi non confermati; verifica prima i risultati, ora non è possibile inviare azioni di sessione.';
	@override String get attachSave => 'Salva file';
	@override String get attachSaved => 'File salvato';
	@override String get attachSaveFailed => 'Salvataggio non riuscito. Puoi riprovare.';
	@override String get attachPreparing => 'Preparazione dell\'allegato';
	@override String get attachPresigning => 'Richiesta dell\'autorizzazione di caricamento';
	@override String attachUploading({required Object sent, required Object total}) => 'Caricamento byte: ${sent} / ${total}';
	@override String get attachConfirming => 'Conferma del file caricato';
	@override String get attachCancelled => 'Allegato annullato prima del caricamento';
	@override String get attachUnknown => 'L\'esito del caricamento non è del tutto confermato. Nessun nuovo tentativo automatico né messaggio inviato.';
	@override String get attachRetry => 'Riprova caricamento dell\'allegato';
	@override String get attachCancel => 'Interrompi i passaggi successivi del caricamento';
	@override String get attachTooLarge => 'L\'allegato non deve essere vuoto e non può superare 25 MiB.';
	@override String get attachPreviewTruncated => 'È mostrata solo parte del testo; il salvataggio conserva il file completo.';
	@override String get attachUploadedNotSent => 'L\'allegato è caricato, ma l\'invio del messaggio non è confermato. Verifica l\'esito dell\'invio invece di ricaricare.';
	@override String get attachUploadStopped => 'Il caricamento non è completato; i passaggi successivi sono stati arrestati. Verifica autorizzazioni e stato della sessione prima di scegliere di nuovo il file.';
	@override String get newMessagesJump => 'Nuovi messaggi · Vai ai più recenti';
	@override late final _Translations$customerService$governance$it_IT governance = _Translations$customerService$governance$it_IT._(_root);
}

// Path: discovery
class _Translations$discovery$it_IT extends Translations$discovery$zh_CN {
	_Translations$discovery$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => 'Trova persone nelle vicinanze';
	@override String get moment => 'Momenti';
	@override String get nearbyPeopleExplain => 'Gli utenti nelle vicinanze possono visualizzare il tuo profilo e inviarti messaggi. Questo potrebbe aiutarti a trovare nuovi amici, ma potrebbe anche attirare troppa attenzione. Puoi smettere di condividere il tuo profilo in qualsiasi momento.\nIl tuo numero di telefono verrà nascosto.';
	@override String get peopleNearby => 'Persone nelle vicinanze';
	@override String get scanResult => 'Risultato scansione';
	@override String get myChannels => 'I miei canali';
	@override String get otherUsersCanFindMe => 'Altri utenti possono trovarmi tramite ricerca';
	@override String get momentsDenyUidsLabel => 'UID esclusi (separati da virgola)';
	@override String get moments => 'Momenti';
	@override String get momentsWriteComment => 'Scrivi un commento...';
	@override String get momentsVisibility => 'Visibilità';
	@override String get momentsVisibilityPublic => 'Pubblico';
	@override String get momentsVisibilityPartial => 'Parziale';
	@override String get momentsVisibilityExclude => 'Eccezioni';
	@override String get momentsDraftRestored => 'Bozza precedente ripristinata';
	@override String get momentsFeedStale => 'Errore di rete, mostra contenuti in cache';
	@override String get momentActionLike => 'Mi piace';
	@override String get momentActionCancelLike => 'Non mi piace più';
	@override String get momentActionComment => 'Commenta';
	@override String get momentActionDelete => 'Elimina';
	@override String get momentActionReport => 'Segnala';
	@override String get momentActionCancel => 'Annulla';
	@override String momentLikedBy({required Object names}) => 'A ${names} piace';
	@override String momentAndOthersLiked({required Object names, required Object count}) => 'A ${names} e altri ${count} piace';
	@override String get momentContentPlaceholder => 'A cosa stai pensando...';
	@override String get momentShowFull => 'Mostra tutto';
	@override String get momentCollapse => 'Comprimi';
	@override String get momentsDraftKeepTitle => 'Conservare la bozza?';
	@override String get momentsDraftKeepMessage => 'Potrai continuare la prossima volta';
	@override String get momentsDraftDiscard => 'Non conservare';
	@override String get momentsDraftKeep => 'Conserva';
	@override String get openChannel => 'Apri canale';
	@override String get paidChannelLocked => 'Contenuto bloccato (a pagamento)';
	@override String get webQRScanned => 'Scansionato';
	@override String get momentActionMore => 'Altre azioni';
	@override String momentAtCount({required Object count}) => '${count} persone';
	@override String momentAtReminded({required Object name}) => 'Ha avvisato ${name}';
	@override String momentAtRemindedMore({required Object name, required Object count}) => 'Ha avvisato ${name} e altri ${count}';
	@override String get momentAtWho => 'Chi avvisare';
	@override String momentLikesCountOnly({required Object count}) => 'Piace a ${count} persone';
	@override String get momentLocation => 'Posizione';
	@override String get momentLocationNone => 'Non mostrare la posizione';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$it_IT extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Annunci aziendali';
	@override String get nextPage => 'Pagina successiva';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$it_IT extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'App aziendale';
	@override String get badgeAppDelegated => 'Inviato dall\'app';
	@override String get badgeHumanDelegated => 'Umano tramite app';
	@override String get badgeSystemSent => 'Notifica di sistema';
	@override String get originTitle => 'Origine del messaggio';
	@override String get originSenderApplication => 'Inviato dall\'applicazione (Application)';
	@override String get originSenderHuman => 'Inviato per conto di una persona (Human sender)';
	@override String get originSenderSystem => 'Inviato dal sistema (System)';
	@override String originApplicationId({required Object id}) => 'Applicazione di origine ${id}';
	@override String originSystemId({required Object id}) => 'Sistema di origine ${id}';
	@override String get originHosted => 'Ospitato dall\'azienda (non una chat personale)';
	@override String get originLabelSender => 'Origine del mittente';
	@override String get originLabelEncryption => 'Cifratura';
	@override String get originNonE2ee => 'Non cifrato end-to-end';
	@override String get originE2ee => 'Cifrato end-to-end (umano diretto)';
	@override String get originMismatchTitle => 'Origine incoerente';
	@override String get originMismatchHint => 'Questo messaggio porta sia un\'origine applicativa aziendale sia un payload cifrato end-to-end. Viene mostrato come messaggio aziendale non cifrato, non come messaggio cifrato inviato direttamente da una persona.';
	@override String get originUnrecognized => 'Marcatore di origine non riconosciuto; mostrato come non cifrato';
	@override String get actionDetails => 'Dettagli';
	@override String get cardLinkBadge => 'Scheda link';
	@override String get cardLinkOpen => 'Apri link';
	@override String get cardActionBadge => 'Scheda azione';
	@override String get cardActionOpen => 'Esegui azione';
	@override String get cardActionUnavailable => 'Nessuna azione eseguibile per ora';
	@override String get cardPayloadInvalid => 'Contenuto della scheda non disponibile';
	@override String get groupTitle => 'Gruppo aziendale';
	@override String get groupArchivedBadge => 'Archiviato';
	@override String get groupActionArchive => 'Archivia';
	@override String get groupArchiveTitle => 'Archivia gruppo aziendale';
	@override String get groupArchiveHint => 'L\'archiviazione è irreversibile: il gruppo diventa invisibile a tutte le API aziendali e non può essere ripristinato.';
	@override String get groupActionRename => 'Rinomina gruppo';
	@override String get groupRenameHint => 'Nuovo nome del gruppo';
	@override String get groupMembersTitle => 'Membri e ruoli';
	@override String get groupRoleMember => 'Membro';
	@override String get groupRoleGuest => 'Ospite';
	@override String get groupRoleAdmin => 'Amministratore';
	@override String get groupRoleOwner => 'Proprietario';
	@override String get groupRoleViceOwner => 'Vice proprietario';
	@override String get groupRoleOwnerLocked => 'Il ruolo di proprietario non può essere modificato né assegnato da un\'applicazione';
	@override String get groupOverLimit => 'Il numero di membri supera il limite di pagina; caricamento interrotto';
	@override String get groupEmpty => 'Nessun gruppo aziendale';
	@override String get directoryTitle => 'Ricerca membri';
	@override String get directoryHint => 'Cerca per nome o matricola';
	@override String get directoryEmpty => 'Nessun membro corrispondente';
	@override String get directoryBounded => 'Rubrica limitata: solo a pagine, nessuna esportazione completa';
	@override String get directoryLoadMore => 'Carica altro';
	@override String get directoryEnd => 'Fine elenco';
	@override String get retentionTitle => 'Conservazione allegati';
	@override String retentionUntil({required Object time}) => 'Conservato fino a ${time}';
	@override String get holdNone => 'Non bloccato';
	@override String get holdHeld => 'Bloccato';
	@override String holdReason({required Object reason}) => 'Motivo del blocco: ${reason}';
	@override String get purgeLive => 'Non eliminato';
	@override String get purgePurged => 'Eliminato';
	@override String get retentionNoDelete => 'I record di governance non possono essere eliminati';
	@override String get retentionExtendOnly => 'La conservazione può solo essere prolungata, mai ridotta';
	@override String get purgeBlockedHold => 'Un blocco è attivo; eliminazione impedita';
	@override String get purgeBlockedRetention => 'La conservazione non è scaduta; eliminazione impedita';
	@override String get purgeBlockedPurged => 'Già eliminato; non reversibile';
	@override String get actionRetry => 'Riprova';
	@override String get actionSignIn => 'Accedi di nuovo';
	@override String get error400Title => 'Richiesta rifiutata';
	@override String get error400Hint => 'Il contenuto inviato non è accettabile. Verifica e riprova.';
	@override String get error401Title => 'Sessione scaduta';
	@override String get error401Hint => 'Accedi di nuovo e riprova.';
	@override String get error403Title => 'Applicazione disattivata';
	@override String get error403Hint => 'Questa applicazione o la sua organizzazione è disattivata. Contatta l\'amministratore.';
	@override String get error403ScopeTitle => 'Ambito insufficiente';
	@override String get error403ScopeHint => 'Le credenziali attuali non hanno l\'ambito richiesto per questa operazione.';
	@override String get error403BoundaryTitle => 'Fuori dal confine aziendale';
	@override String get error403BoundaryHint => 'Questa risorsa non appartiene all\'azienda o allo workspace dell\'applicazione corrente.';
	@override String get error404Title => 'Risorsa non trovata';
	@override String get error404Hint => 'La risorsa non esiste o è fuori dal tuo ambito aziendale accessibile.';
	@override String get error409Title => 'Conflitto di operazione';
	@override String get error409Hint => 'Invio duplicato o stato cambiato. Aggiorna e riprova.';
	@override String get error422IdentityTitle => 'Identità non mappata';
	@override String get error422IdentityHint => 'Questo membro non ha ancora un\'identità esterna collegata. Collega prima l\'identità.';
	@override String get error429Title => 'Troppe richieste';
	@override String get error429Hint => 'Limite di frequenza dell\'API aziendale raggiunto. Riprova più tardi.';
	@override String get error500Title => 'Errore interno del servizio';
	@override String get error500Hint => 'Il servizio è temporaneamente anomalo. Riprova più tardi.';
	@override String get error503Title => 'Servizio non disponibile';
	@override String get error503Hint => 'Il gate di sicurezza aziendale è chiuso. Riprova più tardi.';
	@override String get errorUnboundTitle => 'Questa build non ha un canale aziendale collegato';
	@override String get errorUnboundHint => 'Le API di governance aziendale richiedono una credenziale Root a livello di sistema, che non è mai inclusa nel client. Chiedi al responsabile del deployment di collegare un canale.';
	@override String get errorNetworkTitle => 'Rete non disponibile';
	@override String get errorNetworkHint => 'Controlla la connessione e riprova.';
	@override String get errorUnknownTitle => 'Risultato sconosciuto';
	@override String get errorUnknownHint => 'Il servizio ha restituito un risultato non riconosciuto. Riprova più tardi.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$it_IT extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => 'Connessione all\'area aziendale…';
	@override String get statusErrorTitle => 'Impossibile caricare l\'OA';
	@override String get statusErrorHint => 'Errore di rete o servizio temporaneamente non disponibile. Riprova più tardi.';
	@override String get statusExpiredTitle => 'Accesso scaduto';
	@override String get statusExpiredHint => 'Il codice di single sign-on OA è scaduto o è già stato utilizzato. Accedi di nuovo.';
	@override String get statusLoggedOutTitle => 'Disconnesso dall\'OA';
	@override String get statusLoggedOutHint => 'La sessione OA è terminata. È necessario un nuovo single sign-on.';
	@override String get statusMismatchTitle => 'Navigazione fuori dall\'OA aziendale bloccata';
	@override String get statusMismatchHint => 'È stato rilevato un indirizzo non autorizzato. Il caricamento è stato interrotto per proteggere l\'account.';
	@override String statusMismatchBlockedHost({required Object host}) => 'Bloccato: ${host}';
	@override String get statusOa401Title => 'Sessione OA non autorizzata';
	@override String get statusOa401Hint => 'Il servizio OA ha restituito „non autorizzato“. Accedi di nuovo.';
	@override String get actionRetry => 'Riprova';
	@override String get actionRestartSso => 'Accedi di nuovo';
	@override String get webviewSlotHint => 'Contenitore pagina OA (integrazione in W3)';
	@override String get badgeDelegated => 'Tramite OA';
	@override String get markerNoE2ee => 'Gestito dall\'azienda · non crittografato end-to-end';
	@override String senderVia({required Object origin}) => 'inviato tramite ${origin}';
	@override String get ssoIssuing => 'Richiesta del codice SSO…';
	@override String ssoCountdown({required Object seconds}) => 'Codice valido per ${seconds} secondi. Accedi presto.';
	@override String get workbenchTitle => 'Area di lavoro';
	@override String get inboundTitle => 'Accesso con identità OA';
	@override String get startInbound => 'Verifica identità con OA';
	@override String get accountChoice => 'Collega un account IMBoy esistente o crea esplicitamente un nuovo account.';
	@override String get confirmLink => 'Conferma il collegamento di questo account';
	@override String get useExistingAccount => 'Accedi a un account IMBoy esistente';
	@override String get confirmCreate => 'Conferma la creazione di un account IMBoy';
	@override String get apps => 'App';
	@override String get ssoInboundTitle => 'Accesso con account di terzi';
	@override String get ssoStartInbound => 'Accedi con l\'account aziendale';
}

// Path: error
class _Translations$error$it_IT extends Translations$error$zh_CN {
	_Translations$error$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'Riavvio richiesto';
	@override String get pleaseCheckNetwork => 'Controlla le impostazioni di rete.';
	@override String get networkTroubleshootingStep1 => '1. Apri impostazioni telefono e mantieni l\'interruttore Wi-Fi attivo.';
	@override String get networkTroubleshootingStep2 => '2. Apri impostazioni telefono - Generale - Dati cellulare e mantieni l\'interruttore Dati cellulare attivo.';
	@override String get networkTroubleshootingStep3 => '3. Se ancora impossibile connettersi alla rete, verifica se il Wi-Fi connesso dal telefono ha accesso a Internet o contatta l\'operatore di rete.';
	@override String get suggestCheckNetwork => 'Si consiglia di controllare le impostazioni di rete.';
	@override String get e2eeErrTimeout => 'Timeout cifratura. Controlla la rete e riprova.';
	@override String get e2eeErrNetwork => 'Errore di rete, cifratura fallita, messaggio non inviato';
	@override String get e2eeErrPolicyNotReady => 'I criteri di crittografia end-to-end non sono ancora pronti, riprova più tardi';
	@override String get liveRoomTitleRequired => 'Titolo richiesto';
}

// Path: group
class _Translations$group$it_IT extends Translations$group$zh_CN {
	_Translations$group$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => 'Entra nella stessa chat di gruppo con gli amici vicini';
	@override String get enterTheGroup => 'Entra nel gruppo';
	@override String get groupAlias => 'Il mio nickname nel gruppo';
	@override String get groupAlbum => 'Album di gruppo';
	@override String get groupDissolve => 'Sciogli gruppo';
	@override String get groupLeave => 'Esci dal gruppo';
	@override String get groupMembers => 'Membri gruppo';
	@override String get groupName => 'Nome gruppo';
	@override String get mutualGroupsWithHer => 'Gruppi comuni con lui/lei';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'Ospite d\'onore';
	@override String get setAdmin => 'Imposta come amministratore';
	@override String get selectGroup => 'Seleziona una chat di gruppo';
	@override String get sureToDissolveGroup => 'Sei sicuro di voler sciogliere questo gruppo?';
	@override String get sureToLeaveGroup => 'Sei sicuro di voler uscire da questo gruppo?';
	@override String get groupAlbumNameHint => 'Nome album';
	@override String get groupAlbumRenameTitle => 'Rinomina album';
	@override String get groupAlbumRenamed => 'Album rinominato';
	@override String get groupAlbumUnnamed => 'Album senza nome';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} immagini';
	@override String get groupAlbumPhotoIdMissing => 'ID immagine mancante, dettagli non disponibili';
	@override String get groupAlbumPhotoListTitle => 'Immagini album';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '${count} selezionati';
	@override String get groupAlbumPhotoEmpty => 'Nessuna immagine';
	@override String get groupAlbumPhotoUrlMissing => 'Indirizzo immagine mancante, apertura impossibile';
	@override String get groupAlbumPhotoUrlInvalid => 'Indirizzo immagine non valido';
	@override String get groupAlbumPhotoDetailTitle => 'Dettagli immagine';
	@override String get groupAlbumPhotoSetCover => 'Copertina';
	@override String get groupAlbumPhotoPrev => 'Precedente';
	@override String get groupAlbumPhotoLikeCount => 'Mi piace';
	@override String get groupAlbumPhotoCommentCount => 'Commenti';
	@override String get groupAlbumPhotoMyLike => 'Il mio Mi piace';
	@override String get groupAlbumPhotoIdLabel => 'ID immagine';
	@override String get e2eeKeyManagement => 'Gestione chiavi E2EE';
	@override String get e2eeKeyManagementSubtitle => 'Backup, ripristino e gestione chiavi E2EE';
	@override String get e2eeTitle => 'Crittografia end-to-end';
	@override String get e2eeEnableConfirm => 'Una volta attivata, i messaggi del gruppo saranno crittografati end-to-end e leggibili solo sui dispositivi dei membri. L\'operazione è irreversibile. Attivare?';
	@override String get enterGroupChat => 'Entra nella chat di gruppo';
	@override String get groupCreated => 'Chat di gruppo creata';
	@override String get groupCreatedSuccess => 'Chat di gruppo creata con successo, ti invitiamo a completare le informazioni del gruppo o a entrare direttamente';
	@override String get groupInfo => 'Info chat di gruppo';
	@override String get groupMemberRoleLabel => 'Membro';
	@override String get moreActions => 'Altre azioni';
	@override String noMemberWithRole({required Object roleName}) => 'Nessun ${roleName} per ora';
	@override String get perfectionGroupInfo => 'Completa le info del gruppo';
	@override String get touchContactAddMember => 'Tocca un contatto per aggiungerlo come membro del gruppo';
	@override String get transferAndLeave => 'Trasferisci e esci';
	@override String get sureToTransferAndLeave => 'Trasferirai la proprietà e uscirai dal gruppo. Continuare?';
	@override String get transferredButLeaveFailed => 'Proprietà trasferita, ma uscita non riuscita. Riprova';
	@override String get noEligibleSuccessor => 'Nessun membro disponibile per il trasferimento';
	@override String get searchLoadedMembers => 'Cerca solo tra i membri caricati';
}

// Path: groupCategory
class _Translations$groupCategory$it_IT extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Categorie di gruppo';
	@override String get createCategory => 'Crea categoria';
	@override String get categoryName => 'Nome categoria';
	@override String get noCategory => 'Nessuna categoria';
	@override String get deleteCategory => 'Elimina categoria';
	@override String get deleteCategoryConfirm => 'Eliminare questa categoria ? I gruppi saranno mantenuti.';
	@override String get categoryDeleted => 'Categoria eliminata';
	@override String get renameCategory => 'Rinomina categoria';
	@override String get categoryRenamed => 'Categoria rinominata';
	@override String get renameFailed => 'Ridenominazione fallita. Riprova.';
	@override String get deleteFailed => 'Eliminazione fallita. Riprova.';
	@override String get categoryDetailTip => 'I gruppi di questa categoria si gestiscono dalla lista gruppi tramite « Sposta in categoria »';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$it_IT extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Scopri gruppi';
	@override String get searchHint => 'Cerca gruppi pubblici';
	@override String get allCategories => 'Tutte';
	@override String get sortPopular => 'Popolari';
	@override String get sortNewest => 'Più recenti';
	@override String get emptyTitle => 'Nessun gruppo pubblico per ora, torna a trovarci più tardi';
	@override String get searchEmpty => 'Nessun gruppo pubblico corrispondente';
}

// Path: groupList
class _Translations$groupList$it_IT extends Translations$groupList$zh_CN {
	_Translations$groupList$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'Tutto';
	@override String get attrOwner => 'Creati';
	@override String get attrManager => 'Gestiti';
	@override String get attrJoin => 'Uniti';
	@override String get refresh => 'Aggiorna';
}

// Path: groupSchedule
class _Translations$groupSchedule$it_IT extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Eventi di gruppo';
	@override String get createSchedule => 'Crea evento';
	@override String get scheduleTitle => 'Titolo evento';
	@override String get selectDate => 'Scegli data';
	@override String get selectTime => 'Scegli ora';
	@override String get location => 'Luogo';
	@override String get noSchedule => 'Nessun evento';
	@override String get startTime => 'Inizio';
	@override String get endTime => 'Fine';
	@override String get participants => 'Partecipanti';
	@override String get statusCancelled => 'Annullato';
	@override String get statusInProgress => 'In corso';
	@override String get statusNotStarted => 'Non iniziato';
	@override String get statusEnded => 'Terminato';
	@override String get cancelSuccess => 'Evento annullato';
	@override String get cancelFailed => 'Annullamento fallito. Riprova più tardi.';
	@override String get confirmAttend => 'Partecipa';
	@override String get declineAttend => 'Rifiuta';
	@override String get cancelSchedule => 'Annulla evento';
	@override String get scheduleIdMissing => 'ID evento mancante, dettagli non disponibili';
	@override String get untitledSchedule => 'Evento senza titolo';
	@override String get cardViewAndAttend => 'Vedi dettagli e conferma';
	@override String allParticipants({required Object count}) => 'Tutti i partecipanti (${count})';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total} partecipano';
	@override String get cardViewDetail => 'Vedi dettagli';
	@override String get collapseParticipants => 'Comprimi';
	@override String duration({required Object minutes}) => 'Durata prevista: ${minutes} minuti';
	@override String get hintToday => 'Oggi';
	@override String get hintTomorrow => 'Domani';
	@override String get organizer => 'Organizzatore';
	@override String get participantAttending => 'Partecipa';
	@override String get participantDeclined => 'Rifiutato';
	@override String get participantPending => 'In attesa';
	@override String remindBefore({required Object minutes}) => 'Promemoria ${minutes} minuti prima dell\'inizio';
	@override String get sectionLater => 'Più tardi';
	@override String get sectionThisWeek => 'Questa settimana';
	@override String get sectionToday => 'Oggi';
	@override String startsHint({required Object hint, required Object time}) => 'Inizia ${hint} alle ${time}';
}

// Path: groupTag
class _Translations$groupTag$it_IT extends Translations$groupTag$zh_CN {
	_Translations$groupTag$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tag di gruppo';
	@override String get addTag => 'Aggiungi tag';
	@override String get tagName => 'Nome tag';
	@override String get noTag => 'Nessun tag';
	@override String get removeTitle => 'Rimuovi tag';
	@override String get removeConfirm => 'Rimuovere questo tag ?';
}

// Path: groupTask
class _Translations$groupTask$it_IT extends Translations$groupTask$zh_CN {
	_Translations$groupTask$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Attività';
	@override String get createTask => 'Crea attività';
	@override String get editTask => 'Modifica attività';
	@override String get taskTitle => 'Titolo dell\'attività';
	@override String get taskDescription => 'Descrizione';
	@override String get deadline => 'Scadenza';
	@override String get noDeadline => 'Senza scadenza';
	@override String get noTask => 'Nessuna attività';
	@override String get all => 'Tutte';
	@override String get pending => 'In corso';
	@override String get completed => 'Completate';
	@override String get taskSubmitted => 'Attività inviata';
	@override String get submitTask => 'Invia attività';
	@override String get overdue => 'In ritardo';
	@override String daysLeft({required Object days}) => 'Scadenza tra ${days} gg';
	@override String hoursLeft({required Object hours}) => 'Scadenza tra ${hours} h';
	@override String get dueSoon => 'Scadenza vicina';
	@override String get submitFailed => 'Invio fallito. Riprova più tardi.';
	@override String get pendingReview => 'In attesa di revisione';
	@override String get taskIdMissing => 'ID attività mancante, dettagli non disponibili';
	@override String get taskIdMissingSubmit => 'ID attività mancante, invio impossibile';
	@override String publishedAt({required Object time}) => 'Pubblicato ${time}';
	@override String completedAt({required Object time}) => 'Completato ${time}';
}

// Path: groupVote
class _Translations$groupVote$it_IT extends Translations$groupVote$zh_CN {
	_Translations$groupVote$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sondaggio di gruppo';
	@override String get createVote => 'Crea sondaggio';
	@override String get voteTitle => 'Titolo sondaggio';
	@override String get noVote => 'Nessun sondaggio';
	@override String get voteEnded => 'Sondaggio chiuso';
	@override String totalVotes({required Object count}) => '${count} voti in totale';
	@override String get voteSuccess => 'Voto registrato';
	@override String get cancelVoteSuccess => 'Voto ritirato';
	@override String get eachOptionPerLine => 'Un\'opzione per riga';
	@override String get statusInProgress => 'In corso';
	@override String get updateVote => 'Modifica sondaggio';
	@override String get cancelMyVote => 'Ritira il mio voto';
	@override String get voteIdMissing => 'ID sondaggio mancante, dettagli non disponibili';
	@override String participantCount({required Object count}) => 'Partecipanti: ${count}';
	@override String get singleChoice => 'Scelta singola';
	@override String get multipleChoice => 'Scelta multipla';
	@override String get endVote => 'Chiudi il voto';
	@override String get alreadyVoted => 'Votato';
	@override String selectedCount({required Object count}) => '${count} selezionati';
	@override String voteCount({required Object count}) => '${count} voti';
}

// Path: main
class _Translations$main$it_IT extends Translations$main$zh_CN {
	_Translations$main$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => 'Attivi totali';
	@override String get album => 'Foto';
	@override String get appSize => 'Dimensione app';
	@override String get arSa => 'Arabo (Arabia Saudita)';
	@override String get audio => 'Audio';
	@override String get barcodeFound => 'Codice a barre trovato!';
	@override String get botQianFan => 'Robot Qianfan';
	@override String get liveRoomWhipLabel => 'URL di trasmissione WHIP';
	@override String get liveRoomWhepLabel => 'URL di ricezione WHEP';
	@override String get cache => 'Cache';
	@override String get camera => 'Fotocamera';
	@override String changeParam({required Object param}) => 'Modifica ${param}';
	@override String get chooseFromAlbum => 'Scegli dalla galleria';
	@override String get clean => 'Pulisci';
	@override String codeSentToParam({required Object param}) => 'Codice di verifica inviato a ${param}';
	@override String get collected => 'Raccolto';
	@override String get completed => 'Completato';
	@override String get copied => 'Copiato';
	@override String get darkModel => 'Modalità scura';
	@override String get deDd => 'Tedesco (Germania)';
	@override String get disable => 'Disabilita';
	@override String get enUs => 'Inglese (Stati Uniti)';
	@override String get enable => 'Abilita';
	@override String get expired => 'Scaduto';
	@override String get e2eeCollectRotating => 'Rotazione delle chiavi in corso, riprova più tardi';
	@override String get e2eeCollectUnsupported => 'Il server non supporta ancora i preferiti crittografati end-to-end, aggiorna il server';
	@override String get favorites => 'Preferiti';
	@override String get female => 'Donna';
	@override String get followSystem => 'Segui sistema';
	@override String get frFr => 'Francese (Francia)';
	@override String get from => 'Da';
	@override String get good => 'Ottimo';
	@override String get hangup => 'Riaggancia';
	@override String get iAm => 'Io sono';
	@override String get itIt => 'Italiano (Italia)';
	@override String get jaJp => 'Giapponese (Giappone)';
	@override String get keepSecret => 'Segreto';
	@override String get lastActiveTime => 'Orario attività recente';
	@override String get lastSeenHide => 'Nascondi stato online';
	@override String get lastSeenNever => 'Mai online';
	@override String lastSeenWeeksAgo({required Object param}) => 'Online ${param} settimane fa';
	@override String lastSeenExactTime({required Object param}) => 'Online l\'ultima volta ${param}';
	@override String get licenseAgreement => '«Accordo di licenza software e servizi»';
	@override String get loudspeaker => 'Altoparlante';
	@override String get makeYourselfInvisible => 'Renditi invisibile';
	@override String get makeYourselfVisible => 'Renditi visibile';
	@override String get male => 'Uomo';
	@override String get manage => 'Gestisci';
	@override String get markStar => 'Preferito';
	@override String get multiSelect => 'Selezione multipla';
	@override String get myFavorites => 'I miei preferiti';
	@override String get myLive => 'Il mio live';
	@override String get name => 'Nome';
	@override String numUnit({required Object param}) => '${param} elementi';
	@override String get openInBrowser => 'Apri nel browser';
	@override String get or => 'Oppure';
	@override String get otherParty => 'Altra parte';
	@override String get packageSize => 'Dimensione pacchetto';
	@override String get peerHasHungUp => 'L\'altra parte ha riagganciato';
	@override String get play => 'Riproduci';
	@override String pleaseInputParam({required Object param}) => 'Inserisci ${param}';
	@override String get pleaseSelect => 'Seleziona';
	@override String get quote => 'Cita';
	@override String get recentlyUsed => 'Usato di recente';
	@override String get releaseEnd => 'Rilascia per finire';
	@override String get memberDetail => 'Dettagli del membro';
	@override String get replied => 'Risposto';
	@override String get ringing => 'Sta squillando...';
	@override String get ruRu => 'Russo (Russia)';
	@override String selectedCount({required Object count}) => 'Selezionato (${count})';
	@override String get selected => 'Selezionato';
	@override String get sent => 'Inviato';
	@override String get sentByMe => 'Inviato da me';
	@override String setParam({required Object param}) => 'Imposta ${param}';
	@override String get setting => 'Impostazioni';
	@override String get siginQ => 'Hai già un account?';
	@override String get source => 'Fonte';
	@override String get speakingTooShort => 'Messaggio vocale troppo breve';
	@override String get speed => 'Velocità';
	@override String get stillNeeded => 'Ancora necessario';
	@override String get storageSpace => 'Spazio di archiviazione';
	@override String get text => 'Testo';
	@override String get thisWeek => 'Questa settimana';
	@override String get titleMine => 'Io';
	@override String get tooBad => 'Troppo brutto';
	@override String get tryAgainQ => 'Vuoi riprovare?';
	@override String get type => 'Tipo';
	@override String get unanswered => 'Senza risposta';
	@override String get unnamed => 'Senza nome';
	@override String get usedSpace => 'Spazio utilizzato';
	@override String get you => 'Tu';
	@override String get zhCn => 'Cinese semplificato';
	@override String get zhHant => 'Cinese tradizionale';
	@override String get bound => 'Collegato';
	@override String get correct => 'Corretto';
	@override String get pendingInput => 'In attesa di input';
	@override String get lengthCheck => 'Controllo lunghezza';
	@override String get bugReport => 'Segnalazione errore';
	@override String get deleting => 'Eliminazione in corso...';
	@override String get publish => 'Pubblica';
	@override String get privacyPolicy => 'Informativa sulla privacy';
	@override String get termsOfService => 'Termini di servizio';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'Predefinito di sistema';
	@override String get gradientBlue => 'Blu sfumato';
	@override String get gradientPurple => 'Viola sfumato';
	@override String get copiedToClipboard => 'Copiato negli appunti';
	@override String get destroyTime => 'Tempo di distruzione';
	@override String get previewEffect => 'Effetto anteprima';
	@override String get thisIsTitleText => 'Questo è testo titolo';
	@override String get thisIsAuxiliaryText => 'Questo è testo ausiliario';
	@override String get toBeCompleted => 'Da completare';
	@override String get availableCount => 'Disponibile';
	@override String get mostUsed => 'Più usati';
	@override String get school => 'Scuola';
	@override String get hobbiesAndInterests => 'Hobby & Interessi';
	@override String get interests => 'Interessi';
	@override String get selectFromAlbum => 'Seleziona dalla galleria';
	@override String get volumeUp => 'Volume su';
	@override String get volumeDown => 'Volume giù';
	@override String fastRewind({required Object seconds}) => 'Indietro veloce ${seconds} secondi';
	@override String get pleaseTryAgain => 'Riprova';
	@override String get secret => 'Segreto';
	@override String get takePhoto => 'Scatta foto';
	@override String get deletingInProgressPleaseWait => 'Eliminazione in corso, attendere...';
	@override String get collecting => 'Raccolta in corso...';
	@override String get user => 'Utente';
	@override String get recommended => 'Consigliato';
	@override String get larger => 'Più grande';
	@override String get fillIn => 'Compila';
	@override String get msgProtectedByComplianceKey => 'Messaggio protetto da chiave di conformità';
	@override String inviterLabel({required Object uid}) => 'Invitato da: ${uid}';
	@override String inviteeLabel({required Object uid}) => 'Invitato: ${uid}';
	@override String get mySentTab => 'Inviati';
	@override String get reject => 'Rifiuta';
	@override String get myOrders => 'Ordini';
	@override String get purchaseUnlockHint => 'Dopo l\'acquisto, accedi allo storico e agli aggiornamenti del canale.';
	@override String get payingDots => 'Pagamento...';
	@override String get purchaseAndUnlock => 'Acquista e sblocca';
	@override String get orderDetail => 'Dettagli ordine';
	@override String orderAmountLabel({required Object currency, required Object amount}) => 'Importo: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => 'Prezzo: ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'Gestione chiavi E2EE';
	@override String get e2eeRecoveryMethods => 'Metodi di ripristino';
	@override String get e2eeDangerousOps => 'Operazioni sensibili';
	@override String get e2eeKeyIdLabel => 'ID chiave';
	@override String get e2eeWarnIrreversible => '• Operazione irreversibile';
	@override String get e2eeWarnNeedRestoreOrNew => '• Ripristina da backup o genera una nuova chiave';
	@override String get gotIt => 'Capito';
	@override String get webQRLoggingIn => 'Accesso...';
	@override String get webQRExpired => 'QR code scaduto';
	@override String get webQRRefresh => 'Aggiorna QR code';
	@override String get webSwitchToQR => 'Accesso via QR code';
	@override String get e2eeErrDefault => 'E2EE fallito, messaggio non inviato';
	@override String get e2eeErrPeerDeviceNotReady => 'La configurazione di sicurezza del dispositivo di alcuni membri non è completata, messaggio non inviato; riprova più tardi';
	@override String get liveRoomTitleLabel => 'Titolo live';
	@override String get liveRoomTitleHint => 'Titolo live';
	@override String get lightModel => 'Modalità chiara';
	@override String get complianceKeyInfoAlgorithm => 'Algoritmo';
	@override String get complianceKeyInfoChangedWarning => '⚠️ La chiave pubblica di conformità distribuita dal server non corrisponde al pin locale! Se non si tratta di una rotazione intenzionale dell\'amministratore, contatta subito l\'amministratore e smetti di inviare messaggi cifrati.';
	@override String get complianceKeyInfoFetchedAt => 'Ora di recupero';
	@override String get complianceKeyInfoFingerprint => 'Impronta della chiave pubblica';
	@override String get complianceKeyInfoHint => 'La chiave di audit di conformità è usata per la doppia cifratura della modalità compliance_e2ee. Se l\'impronta sopra non corrisponde a quella pubblicata dall\'amministratore, il server potrebbe essere stato manomesso.';
	@override String get complianceKeyInfoKeyId => 'ID chiave';
	@override String get complianceKeyInfoLocalPin => 'Pin locale (TOFU)';
	@override String get complianceKeyInfoPinnedAt => 'Ora del pin';
	@override String get complianceKeyInfoPinnedNone => 'Non ancora bloccato (verrà bloccato automaticamente al prossimo recupero)';
	@override String get complianceKeyInfoRefreshFailed => 'Recupero non riuscito, controlla la rete e riprova';
	@override String get complianceKeyInfoServerKey => 'Chiave pubblica distribuita dal server';
	@override String get complianceKeyInfoTitle => 'Chiave di audit di conformità';
	@override String get e2eeErrComplianceChanged => 'La chiave di audit di conformità è cambiata, messaggio non inviato; conferma la rotazione e riprova';
	@override String get e2eeErrComplianceUnavailable => 'Chiave di conformità temporaneamente non disponibile, messaggio non inviato; riprova più tardi';
	@override String get e2eeErrComplianceExpired => 'La chiave di conformità è scaduta, contatta l\'amministratore';
	@override String get complianceKeyRotationConfirmed => 'Rotazione della chiave di conformità confermata, puoi inviare nuovamente il messaggio';
	@override String get complianceKeyRotationNoPending => 'Nessuna modifica della chiave in attesa di conferma';
	@override String get e2eeErrDeviceNotReady => 'Questo dispositivo non ha completato l\'inizializzazione di sicurezza; esci, accedi di nuovo e riprova';
	@override String get e2eeErrProtocolMismatch => 'Configurazione del protocollo di cifratura anomala; aggiorna l\'app e riprova';
	@override String get e2eeErrPeerSuiteUnsupported => 'Il dispositivo del destinatario non supporta la suite di cifratura richiesta, messaggio non inviato. Chiedi di aggiornare l\'app e riprova';
	@override String get e2eeErrSessionExportFailed => 'Generazione della chiave di sessione di gruppo non riuscita; riprova più tardi';
	@override String get safetyNumberCopied => 'Copiato';
	@override String get safetyNumberCopy => 'Copia';
	@override String get safetyNumberHint => 'Confronta il codice di sicurezza con l\'altro di persona o al telefono. Se corrisponde, le vostre comunicazioni non sono intercettate da un attacco man-in-the-middle; se non corrisponde, interrompi subito la conversazione e verifica l\'identità dell\'altro tramite un altro canale. Lo stato di verifica è salvato solo su questo dispositivo.';
	@override String get safetyNumberMarkVerified => 'Segna come verificato';
	@override String get safetyNumberMarkedVerified => 'Segnato come verificato';
	@override String get safetyNumberNoDevices => 'L\'altro non ha ancora attivato la crittografia end-to-end';
	@override String get safetyNumberPeerDevice => 'Dispositivo dell\'altro';
	@override String get safetyNumberReportRejected => 'Il server ha rifiutato l\'evento di verifica (firma/validità non corrispondenti), non segnato';
	@override String get safetyNumberReportUnavailable => 'Impossibile ottenere le informazioni del dispositivo, non riportato';
	@override String get safetyNumberVerified => '✓ Verificato';
	@override String get safetyNumberNotVerified => 'Non verificato';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} dispositivo/i';
	@override String get safetyNumberReporting => 'Invio del risultato della verifica in corso...';
	@override String get safetyNumberTitle => 'Verifica del codice di sicurezza';
	@override String get safetyNumberVerifyFailed => 'Impossibile ottenere il codice di sicurezza, riprova più tardi';
	@override String get complianceKeyNotConfigured => 'Nessuna chiave di audit di conformità configurata per questo deployment';
	@override String get mineContent => 'I miei contenuti';
	@override String get mineCommonEntries => 'Accesso rapido';
	@override String get mineManagementSupport => 'Gestione e assistenza';
	@override String get mineSettingsSupport => 'Impostazioni e assistenza';
	@override String get mineStorageUsage => 'Gestisci spazio';
}

// Path: mention
class _Translations$mention$it_IT extends Translations$mention$zh_CN {
	_Translations$mention$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => 'Tutti';
	@override String get mentionAllHint => 'Notifica tutti i membri del gruppo';
	@override String get noMatchedMember => 'Nessun membro corrispondente';
	@override String get title => '@Menzioni';
	@override String get noMention => 'Nessuna @menzione';
	@override String get allRead => 'Segna tutto letto';
	@override String get mentionAllDenied => 'Solo gli amministratori possono @tutti';
	@override String get navInfoMissing => 'Posizione messaggio mancante, navigazione impossibile';
	@override String get pickButtonTooltip => 'Menziona membro';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$it_IT extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'Fatto';
	@override String confirmWithCount({required Object count}) => 'Fatto (${count})';
	@override String selectedCount({required Object count}) => '${count} selezionati';
	@override String get emptyFriends => 'Nessun amico';
	@override String get tagLoadFailed => 'Caricamento tag fallito';
	@override String get searchHint => 'Cerca amico';
}

// Path: momentNotify
class _Translations$momentNotify$it_IT extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Interazioni';
	@override String get emptyTitle => 'Nessuna nuova notifica';
	@override String get emptyHint => 'I « Mi piace » e i commenti degli amici appaiono qui';
	@override String get actionLike => 'ha messo mi piace al tuo momento';
	@override String get actionComment => 'ha commentato';
	@override String get markAllRead => 'Segna tutto letto';
	@override String get clearAll => 'Cancella tutto';
	@override String get clearConfirmTitle => 'Cancellare tutte le notifiche ?';
	@override String get clearConfirmMessage => 'Operazione irreversibile';
	@override String get confirm => 'OK';
	@override String get cancel => 'Annulla';
	@override String get delete => 'Elimina';
	@override String get loadFailed => 'Caricamento fallito. Riprova più tardi.';
}

// Path: organization
class _Translations$organization$it_IT extends Translations$organization$zh_CN {
	_Translations$organization$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$it_IT common = _Translations$organization$common$it_IT._(_root);
	@override late final _Translations$organization$home$it_IT home = _Translations$organization$home$it_IT._(_root);
	@override late final _Translations$organization$detail$it_IT detail = _Translations$organization$detail$it_IT._(_root);
	@override late final _Translations$organization$members$it_IT members = _Translations$organization$members$it_IT._(_root);
	@override late final _Translations$organization$invitations$it_IT invitations = _Translations$organization$invitations$it_IT._(_root);
	@override late final _Translations$organization$departments$it_IT departments = _Translations$organization$departments$it_IT._(_root);
	@override late final _Translations$organization$picker$it_IT picker = _Translations$organization$picker$it_IT._(_root);
	@override late final _Translations$organization$inviteColleagues$it_IT inviteColleagues = _Translations$organization$inviteColleagues$it_IT._(_root);
	@override late final _Translations$organization$inviteQr$it_IT inviteQr = _Translations$organization$inviteQr$it_IT._(_root);
	@override late final _Translations$organization$directory$it_IT directory = _Translations$organization$directory$it_IT._(_root);
	@override late final _Translations$organization$memberDetail$it_IT memberDetail = _Translations$organization$memberDetail$it_IT._(_root);
	@override late final _Translations$organization$manage$it_IT manage = _Translations$organization$manage$it_IT._(_root);
	@override late final _Translations$organization$contactEntry$it_IT contactEntry = _Translations$organization$contactEntry$it_IT._(_root);
	@override late final _Translations$organization$hub$it_IT hub = _Translations$organization$hub$it_IT._(_root);
	@override late final _Translations$organization$wsMembers$it_IT wsMembers = _Translations$organization$wsMembers$it_IT._(_root);
	@override late final _Translations$organization$tools$it_IT tools = _Translations$organization$tools$it_IT._(_root);
	@override late final _Translations$organization$chart$it_IT chart = _Translations$organization$chart$it_IT._(_root);
	@override late final _Translations$organization$experienceUi$it_IT experienceUi = _Translations$organization$experienceUi$it_IT._(_root);
}

// Path: passport
class _Translations$passport$it_IT extends Translations$passport$zh_CN {
	_Translations$passport$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'Mostra cronologia accessi';
	@override String get hintEmail => 'Inserisci email';
	@override String get hintMobile => 'Inserisci numero di telefono';
	@override String get hintPassword => 'Inserisci password';
	@override String get hintVerifyCode => 'Inserisci codice di verifica';
	@override String get getVerifyCode => 'Ottieni codice';
	@override String get oneKeyLogin => 'Accesso rapido';
	@override String get qrCodeExpired => 'Codice QR scaduto, scansiona di nuovo';
	@override String get qrCodeUsed => 'Questo codice QR è già stato usato';
	@override String get qrConnecting => 'Connessione in corso...';
	@override String get qrLoginAction => 'Conferma accesso';
	@override String get qrLoginCancelled => 'Accesso annullato';
	@override String get qrLoginCancelledByMe => 'Accesso annullato';
	@override String get qrLoginConfirming => 'Accesso in corso...';
	@override String get qrLoginLoggedIn => 'Accesso effettuato';
	@override String get qrLoginSuccess => 'Accesso riuscito';
	@override String get qrWebLoginDesc => 'Conferma se accedere a questo account dal client Web';
	@override String get qrWebLoginTitle => 'Conferma accesso dal Web';
	@override String get alipayNotSupportedWeb => 'Login Alipay non supportato sul web';
	@override String get oneKeyNotSupportedWeb => 'Login one-tap non supportato sul web';
	@override String get oneKeyInitFailed => 'Inizializzazione del login one-tap non riuscita, riprova più tardi';
	@override String get oneKeyNoSimCard => 'Rete non supportata o telefono senza SIM';
	@override String get cannotGetScreenSize => 'Impossibile ottenere le dimensioni dello schermo';
	@override String get oneKeyFailedRetry => 'Login one-tap non riuscito, controlla la rete e riprova';
}

// Path: splash
class _Translations$splash$it_IT extends Translations$splash$zh_CN {
	_Translations$splash$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get slogan => 'Parla liberamente, comunica con facilità';
}

// Path: talkRecord
class _Translations$talkRecord$it_IT extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => 'Preparazione del caricamento';
	@override String get uploadProgressUpload => 'Caricamento audio';
	@override String get uploadProgressConfirm => 'Conferma audio';
	@override String get uploadProgressSubmitting => 'Invio del salvataggio';
	@override String get uploadProgressCompleted => 'Inviato; elaborazione audio in attesa';
	@override String get uploadProgressFailed => 'Caricamento incompleto; riprova';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => 'Parti confermate: ${confirmed}/${total}';
	@override String get aiServicesTitle => 'Servizi IA';
	@override String get aiServicesSubtitle => 'Usa i tuoi account API. I fornitori addebitano i costi di utilizzo.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Zhipu GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => 'Trascrizione audio ed etichette temporanee dei parlanti';
	@override String get aiZhipuPurpose => 'Bozze di riepiloghi, decisioni e azioni';
	@override String get aiConfigured => 'Configurato su questo dispositivo';
	@override String get aiNotConfigured => 'Non configurato';
	@override String get aiLoading => 'Lettura della configurazione locale…';
	@override String get aiDeviceOnlyNotice => 'Le chiavi sono cifrate solo per questo account su questo dispositivo. Nessun invio a IMBoy, backup cloud o trasferimento su altri dispositivi. Reinseriscile su un nuovo dispositivo.';
	@override String get aiEnterprisePolicyNotice => 'Salvare una chiave non autorizza l’elaborazione esterna. Le registrazioni aziendali richiedono l’autorizzazione dei criteri aziendali e il consenso per ogni elaborazione.';
	@override String get aiMaxNotice => 'Usa l’API generale Zhipu, fatturata separatamente. L’abbonamento annuale Coding Plan Max non copre automaticamente questo utilizzo. Le trascrizioni saranno inviate a Zhipu.';
	@override String get aiAudioExternalNotice => 'La trascrizione invia l’audio a MiniMax e può comportare costi. Ogni richiesta è limitata a 500 secondi e 50 MB; il processo controlla e suddivide l’audio.';
	@override String get aiValidationNotice => 'Il salvataggio non verifica la chiave e non invia audio o testo. Una verifica reale può comportare costi e richiede una conferma separata.';
	@override String get aiAccountChanged => 'L’account o l’installazione è cambiato. Torna indietro e riapri la pagina. Il testo inserito è stato cancellato.';
	@override String get aiCredentialChanged => 'La configurazione locale è cambiata o è incompleta. Reinserisci e salva la chiave oppure torna indietro e riprova.';
	@override String get aiInvalidKey => 'Inserisci da 16 a 4096 caratteri ASCII senza spazi, ritorni a capo o caratteri di controllo.';
	@override String get aiStorageFailed => 'Impossibile leggere o scrivere nell’archivio sicuro. Configurazione non confermata. Riprova; non verrà usato testo in chiaro.';
	@override String get aiUnsupportedPlatform => 'L’archivio sicuro non è ancora verificato su questa piattaforma. Non è possibile salvare chiavi.';
	@override String get aiKeyPlaceholder => 'Inserisci la chiave API';
	@override String get aiReplacePlaceholder => 'Inserisci una nuova chiave API; quella salvata non viene mai precompilata';
	@override String get aiSaveAction => 'Salva su questo dispositivo';
	@override String get aiReplaceAction => 'Sostituisci la chiave locale';
	@override String get aiDeleteAction => 'Elimina la chiave locale';
	@override String get aiSaving => 'Salvataggio…';
	@override String get aiSaved => 'Salvato su questo dispositivo. La chiave non è stata verificata.';
	@override String get aiDeleted => 'Configurazione locale eliminata. Registrazioni e risultati esistenti restano disponibili.';
	@override String get aiReplaceTitle => 'Sostituire la chiave locale?';
	@override String get aiReplaceNotice => 'Sostituisce solo la configurazione di questo servizio per l’account corrente su questo dispositivo. Altri account e registrazioni restano invariati.';
	@override String get aiDeleteTitle => 'Eliminare la chiave locale?';
	@override String get aiDeleteNotice => 'Interrompe le nuove richieste a questo servizio. Registrazioni e risultati restano disponibili. Le richieste già inviate al fornitore non possono essere richiamate.';
	@override String get aiCancel => 'Annulla';
	@override String get aiDoubaoTitle => 'Doubao Speech 2.0';
	@override String get aiDoubaoPurpose => 'Trascrizione audio ed etichette temporanee dei parlanti';
	@override String get aiDoubaoExternalNotice => 'La trascrizione invia audio a Volcengine Doubao Speech e può comportare costi. Configura una chiave API sul dispositivo; le chiavi MiniMax non vengono riutilizzate.';
	@override String get aiDoubaoPendingNotice => 'La trascrizione Doubao non è ancora collegata. Puoi solo salvare le impostazioni del dispositivo. Il salvataggio non verifica la connessione né abilita la trascrizione.';
	@override String get aiProviderPending => 'Il fornitore sta elaborando. Avanzamento salvato. Riprendi per consultare il risultato senza reinviare audio.';
	@override String get aiProviderCancel => 'Interrompi trascrizione';
	@override String get aiProviderCancelNotice => 'Revoca accesso alla sorgente e operazioni IMBoy. Non garantisce arresto del fornitore o rimborso.';
	@override String get aiProviderResubmit => 'Invia audio di nuovo';
	@override String get aiProviderResubmitNotice => 'Crea una nuova trascrizione e può causare costi duplicati. La richiesta originale resta. Reinviare e acconsentire al trattamento?';
	@override String get aiProviderCancelled => 'Trascrizione interrotta. Audio esistente conservato.';
	@override String get aiProviderResumePreparation => 'Continua la preparazione';
	@override String get aiProviderResumeNotice => 'L’attività originale non è stata inviata. Prepara nuovamente la sorgente audio con permessi e consenso attuali.';
	@override String get actionDelete => 'Elimina la nota';
	@override String get actionExport => 'Esporta il testo';
	@override String get actionPendingIntegration => 'Questa azione sarà collegata in una versione successiva (condivisione/esportazione/eliminazione verranno aperte dopo l\'integrazione dei moduli competenti); questa build offre solo il punto di ingresso.';
	@override String get actionShare => 'Gestisci condivisione';
	@override String get aiAsrOptionalNotice => 'La trascrizione IA è una funzione facoltativa. Attualmente è utilizzabile MiniMax. Per la sola registrazione non serve alcuna chiave IA.';
	@override String get aiAsrProvider => 'Servizio di trascrizione';
	@override String get aiProcessSummarize => 'Riepilogo su questo dispositivo / continua';
	@override String get aiProcessTranscribe => 'Trascrizione su questo dispositivo / continua';
	@override String get aiProcessingBalance => 'Credito insufficiente dal fornitore. Avanzamento salvato e arrestato; nessun nuovo invio automatico.';
	@override String get aiProcessingComplete => 'Il risultato è stato inviato; verifica il testo originale e la bozza di riepilogo.';
	@override String get aiProcessingConsent => 'L\'app invia e interroga solo in primo piano. Dopo l\'accettazione del fornitore, elaborazione e fatturazione possono continuare fuori dall\'app. A ogni passaggio vengono riverificati permessi e consenso attuale. Con un ID attività del fornitore esistente si interroga soltanto; senza ID e con esito ignoto ci si ferma, senza nuovi invii automatici. Gli avvisi locali non garantiscono alcun tetto di spesa dell\'account.';
	@override String get aiProcessingKeyInvalid => 'Chiave rifiutata dal fornitore. Verifica la configurazione di questo dispositivo in Impostazioni → Servizi IA; arrestato, nessun nuovo invio automatico.';
	@override String get aiProcessingRunning => 'Elaborazione in corso su questo dispositivo; tieni aperta questa pagina.';
	@override String get aiProcessingStopped => 'Elaborazione arrestata, la registrazione resta salvata. Verifica chiave, permessi, configurazione e input di questo dispositivo; se un invio è già avvenuto senza conferma dell\'esito, non verrà richiamato di nuovo in automatico.';
	@override String get aiProcessingUnknown => 'Esito ignoto dal fornitore, possibile addebito già avvenuto. Gli invii sono stati arrestati; spese ed esecuzione originale vanno verificate manualmente, senza ripetizione diretta.';
	@override String get aiUnknownRecoveryConfirm => 'Verificato; accetto il possibile doppio addebito';
	@override String get aiUnknownRecoveryIntents => 'Numero blocco / ID richiesta sconosciuto';
	@override String get aiUnknownRecoveryNotice => 'L\'esito e i costi delle vecchie richieste seguenti non sono verificabili; potrebbero essere già stati addebitati. Dopo la conferma verrà creata una nuova esecuzione per la stessa attività e verranno richiesti solo i blocchi non confermati; è possibile un doppio addebito. I fatti e gli esiti sconosciuti originali restano conservati. Annullare non invia alcuna richiesta di recupero.';
	@override String get aiUnknownRecoveryRun => 'Esecuzione originale';
	@override String get aiUnknownRecoveryTitle => 'Verifica l\'esecuzione sconosciuta e richiedi di nuovo';
	@override String get barControlsUnavailable => 'I comandi di registrazione sono forniti dal modulo dedicato; questa build mostra solo un segnaposto';
	@override String get barExpandHint => 'Vedi lo stato della registrazione';
	@override String get barInterrupted => 'Registrazione interrotta · ripresa manuale necessaria';
	@override String get barOriginOrgFallback => 'Spazio aziendale';
	@override String get barOriginPersonal => 'Spazio personale';
	@override String get barOriginPrefix => 'da';
	@override String get barPaused => 'In pausa, non conta nella durata';
	@override String get barRecording => 'Registrazione in corso · salvataggio locale a segmenti';
	@override String get changeConfirmAction => 'Conferma modifica';
	@override String get changeConfirmClearParticipants => 'Le selezioni di partecipanti non applicabili alla nuova posizione verranno svuotate';
	@override String get changeConfirmKeepTitle => 'Titolo e note compilati verranno conservati';
	@override String get changeConfirmRecheck => 'La modalità di elaborazione sarà riverificata in base alle capacità della nuova posizione';
	@override String changeConfirmTarget({required Object name}) => 'Verrà salvato in: ${name}';
	@override String get changeConfirmTitle => 'Cambia posizione di salvataggio';
	@override String get cleanupBlockedHoldBody => 'La nota è stata eliminata; l\'allegato è protetto da un blocco legale. La pulizia riprenderà dopo la revoca del blocco.';
	@override String get cleanupBlockedHoldTitle => 'Protetto da blocco legale';
	@override String get cleanupBlockedRetentionBody => 'La nota è stata eliminata; l\'allegato è protetto da regole di conservazione. La pulizia riprenderà alla scadenza del periodo.';
	@override String get cleanupBlockedRetentionTitle => 'Periodo di conservazione non scaduto';
	@override String get cleanupCompleteBody => 'Nota e allegati sono stati puliti completamente.';
	@override String get cleanupCompleteTitle => 'Pulizia completata';
	@override String get cleanupFailedBody => 'La pulizia degli allegati è incompleta. Aggiorna lo stato; a condizioni soddisfatte la pulizia può essere ritentata.';
	@override String get cleanupFailedTitle => 'Pulizia non riuscita';
	@override String get cleanupNoneBody => 'La nota non è ancora entrata nel processo di pulizia.';
	@override String get cleanupNoneTitle => 'Pulizia non inviata';
	@override String get cleanupPendingBody => 'Inviata alla coda di pulizia; l\'accodamento non significa che i byte degli allegati siano già eliminati.';
	@override String get cleanupPendingTitle => 'Pulizia in corso';
	@override String get cleanupProcessorUnconfirmed => 'L\'attività di elaborazione è ancora in arresto o in verifica; non è confermato che le copie audio temporanee siano pulite. Aggiorna per vedere l\'avanzamento.';
	@override String get cleanupRetainedBody => 'Alcuni allegati sono ancora riferiti da altri usi legittimi e non vengono eliminati fisicamente per ora.';
	@override String get cleanupRetainedTitle => 'Allegati ancora riferiti da altri usi';
	@override String get cleanupRetryAccepted => 'Nuovo tentativo inviato; lettura dell\'ultimo stato di pulizia in corso. L\'accodamento non significa che l\'allegato sia eliminato.';
	@override String get cleanupRetryAction => 'Ritenta la pulizia';
	@override String get cleanupRetryFailedBody => 'Nuovo tentativo di pulizia non riuscito. Riprova più tardi.';
	@override String get cleanupRetryPartial => 'Verranno ritentati solo gli allegati con tentativi esauriti e pulizia consentita; quelli ancora protetti restano conservati.';
	@override String get cleanupRetryProtected => 'L\'allegato è ancora protetto da blocco, conservazione o altri riferimenti validi; impossibile forzare la pulizia.';
	@override String get cleanupRetryReconcile => 'Riconcilia la stessa richiesta di tentativo';
	@override String get cleanupRetryRefreshFailed => 'Impossibile leggere l\'ultimo stato; aggiorna e verifica.';
	@override String get cleanupRetryUnavailable => 'Impossibile confermare al momento i permessi di ritento della pulizia; aggiorna lo stato.';
	@override String get cleanupRetryUnknown => 'L\'esito dell\'invio non è ancora confermato. Aggiorna prima e verifica; un nuovo invio riutilizza la stessa richiesta.';
	@override String get cleanupRetryWaiting => 'Le condizioni per ritentare non sono ancora soddisfatte. Aggiorna lo stato dopo la scadenza delle capacità di caricamento o di altri riferimenti.';
	@override String get cleanupRetrying => 'Nuovo tentativo in corso…';
	@override String get cleanupUnknownBody => 'Non è stato possibile ottenere lo stato della pulizia; aggiorna per riprovare.';
	@override String get cleanupUnknownTitle => 'Stato della pulizia sconosciuto';
	@override String get cleanupWriteOutcomeUnknown => 'L\'esito di scrittura degli allegati non è confermato; la pulizia non è completata. Lo stato di protezione resta e sarà verificato dall\'operatività; aggiorna per vedere l\'avanzamento.';
	@override String collabParticipantsCount({required Object count}) => '${count} persone selezionate';
	@override String get collabParticipantsEmpty => 'Nessun partecipante selezionato';
	@override String get collabParticipantsLabel => 'Partecipanti';
	@override String get collabParticipantsUnavailable => 'L\'elenco partecipanti non è ancora collegato; crea la nota e poi concedi la condivisione.';
	@override String get collabSectionSubtitle => 'Facoltativo, valido solo per le note aziendali';
	@override String get collabSectionTitle => 'Informazioni di collaborazione';
	@override String get confirmProcessingUpload => 'Acconsenti all\'elaborazione e carica';
	@override String get contextOrgFallback => 'Azienda attuale';
	@override String get contextPersonal => 'Spazio personale';
	@override String get contextSectionTitle => 'Spazio attuale';
	@override String get createRecord => 'Nuova nota';
	@override String get deleteBackToList => 'Torna all\'elenco';
	@override String get deleteCleanupSectionTitle => 'Stato pulizia allegati';
	@override String get deleteConfirmAction => 'Elimina';
	@override String get deleteConfirmBodyPoint1 => 'Dopo l\'eliminazione, contenuto e riepilogo della nota non saranno più mostrati.';
	@override String get deleteConfirmBodyPoint2 => 'L\'eliminazione revoca prima l\'accesso di tutti; le copie già esportate o salvate non sono recuperabili.';
	@override String get deleteConfirmBodyPoint3 => 'Gli allegati vengono puliti secondo regole di conservazione e riferimenti; inviare la pulizia non elimina subito i byte.';
	@override String get deleteConfirmDialogContent => 'Dopo l\'eliminazione il contenuto non sarà più mostrato; le copie già esportate o salvate non sono recuperabili.';
	@override String get deleteConfirmTitle => 'Eliminare questa nota?';
	@override String get deleteConflictHint => 'La nota è stata aggiornata da altri; aggiorna e riprova.';
	@override String get deleteDeleting => 'Eliminazione in corso…';
	@override String get deleteFailedBody => 'Eliminazione non riuscita. Riprova più tardi.';
	@override String get deleteOnlyOwner => 'Solo il creatore può eliminare la nota.';
	@override String get deleteRefreshStatus => 'Aggiorna stato pulizia';
	@override String get deleteStatusFixtureHint => 'Fase componente: lo stato di pulizia deriva da esempi fixture; l\'avanzamento reale arriverà dopo l\'integrazione.';
	@override String get deleteStatusNoContentHint => 'Il contenuto della nota non è più mostrato.';
	@override String get deleteStatusTitle => 'Nota eliminata';
	@override String get deleteTitle => 'Elimina la nota';
	@override String get detailNoSpeechBody => 'La registrazione è conservata. Questa registrazione non contiene voce trascrivibile.';
	@override String get detailNoSpeechTitle => 'Nessuna voce trascrivibile rilevata';
	@override String get detailRecordOnlyBody => 'Nessuna trascrizione richiesta; niente testo né riepilogo per ora. La registrazione resta ascoltabile; la trascrizione si può aggiungere dopo la riunione.';
	@override String get detailRecordOnlyTitle => 'Questa nota contiene solo la registrazione';
	@override String get detailTranscribeFailedBodyEditor => 'Trascrizione non riuscita; la registrazione resta ascoltabile. Puoi ritentare la trascrizione.';
	@override String get detailTranscribeFailedBodyViewer => 'Trascrizione non riuscita; la registrazione resta ascoltabile. Chiedi al creatore di ritentare.';
	@override String get detailTranscribeFailedTitle => 'Trascrizione non riuscita';
	@override String get detailTranscribeRetry => 'Ritenta trascrizione';
	@override String get detailTranscribingBody => 'Il testo comparirà qui una volta generato; durante l\'elaborazione non è mostrata un\'ora di completamento stimata.';
	@override String get detailTranscribingTitle => 'Trascrizione in corso';
	@override String get durationLabel => 'Durata';
	@override String get emptyNeverCreatedSubtitle => 'Dopo un colloquio diretto, salva qui registrazione e trascrizione';
	@override String get emptyNeverCreatedTitle => 'Ancora nessuna nota face-to-face';
	@override String get emptyNoMatchSubtitle => 'Nessun risultato con i filtri o le parole cercate; modifica e riprova';
	@override String get emptyNoMatchTitle => 'Nessuna nota corrispondente';
	@override String get entrySubtitleOrg => 'Registrazioni di team per riunioni e colloqui';
	@override String get entrySubtitlePersonal => 'Registrazioni e trascrizioni dei colloqui diretti';
	@override String get entryTitle => 'Note face-to-face';
	@override String get exportBlockedInstancePolicy => 'L\'esportazione non è attiva su questa istanza; impossibile esportare al momento.';
	@override String get exportBlockedNoGrant => 'Il tuo ruolo attuale non ha il permesso di esportare; serve l\'autorizzazione del creatore o una politica che lo consenta.';
	@override String get exportBlockedOrgPolicy => 'L\'esportazione è disattivata dalla politica aziendale; impossibile esportare al momento.';
	@override String get exportBlockedUnknown => 'Impossibile confermare la politica di esportazione attuale; impossibile esportare al momento.';
	@override String get exportCapabilitySectionTitle => 'Capacità di esportazione';
	@override String get exportConflictHint => 'La nota è stata aggiornata da altri; aggiorna e riprova.';
	@override String get exportDownload => 'Salva il file esportato';
	@override String get exportDownloadCancelled => 'Salvataggio annullato; puoi salvare di nuovo.';
	@override String get exportDownloadFailed => 'Download o salvataggio non riuscito, riprova';
	@override String get exportDownloadReady => 'File salvato; è una copia indipendente, la revoca dei permessi non elimina questa copia.';
	@override String get exportDownloading => 'Download e preparazione del salvataggio in corso…';
	@override String get exportExpiredBody => 'Il link di download è scaduto; rigenera l\'esportazione.';
	@override String get exportExpiredTitle => 'Esportazione scaduta';
	@override String exportExpiresAt({required Object date}) => 'Valido fino al ${date}';
	@override String get exportFailedBody => 'Generazione dell\'esportazione non riuscita, riprova.';
	@override String get exportFixtureHint => 'Fase componente: il link di download è un esempio fixture e non produce file reali.';
	@override String get exportFormatHint => 'L\'esportazione contiene solo testo; nessun audio né informazioni di partecipanti non autorizzati.';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => 'Formato di esportazione';
	@override String get exportFormatTxt => 'Testo semplice .txt';
	@override String get exportGenerate => 'Genera esportazione';
	@override String get exportGenerating => 'Generazione in corso…';
	@override String get exportIndependentCopyAck => 'Ho capito che la copia indipendente esportata non è recuperabile';
	@override String get exportIndependentCopyBody => 'L\'esportazione genera una copia indipendente; una volta creata, né l\'eliminazione della nota né la revoca dei permessi permettono di recuperarla.';
	@override String get exportIndependentCopyTitle => 'Avviso sulla copia indipendente';
	@override String get exportQueuedBody => 'La richiesta di generazione è stata inviata; l\'accodamento non significa che l\'esportazione sia completata. Aggiorna lo stato più tardi.';
	@override String get exportQueuedTitle => 'Esportazione in coda';
	@override String get exportReadyBody => 'Il file esportato è scaricabile; il link è valido per poco e andrà rigenerato alla scadenza.';
	@override String get exportReadyTitle => 'Esportazione pronta';
	@override String get exportRefreshState => 'Aggiorna stato';
	@override String get exportRegenerate => 'Rigenera';
	@override String exportRemaining({required Object minutes}) => 'Circa ${minutes} minuti rimanenti';
	@override String get exportTitle => 'Esporta il testo';
	@override String get fieldTitleLabel => 'Titolo';
	@override String get fieldTitlePlaceholder => 'Facoltativo, per ritrovarla facilmente';
	@override String get filterAll => 'Tutte';
	@override String get filterOwned => 'Create da me';
	@override String get filterShared => 'Condivise con me';
	@override String get grantEditCandidateEmpty => 'Nessun candidato autorizzabile';
	@override String get grantEditCandidateSearchHint => 'Cerca nome o account';
	@override String get grantEditCandidateSection => 'Scegli la persona da autorizzare';
	@override String get grantEditCandidatesUnavailable => 'L\'elenco dei candidati non è disponibile al momento; riprova più tardi.';
	@override String get grantEditConflict => 'Le autorizzazioni sono state aggiornate da altri; torna indietro, aggiorna l\'elenco e riprova. Le tue impostazioni sono conservate.';
	@override String get grantEditExpiresHint => 'Facoltativo; alla scadenza la persona perde l\'accesso automaticamente.';
	@override String grantEditExpiresOn({required Object date}) => 'Scade il ${date}';
	@override String get grantEditExpiresSectionTitle => 'Data di scadenza';
	@override String get grantEditExportBlockedOrg => 'L\'esportazione è disattivata dalla politica aziendale e non può essere attivata nell\'autorizzazione.';
	@override String get grantEditExportBlockedUnknown => 'Impossibile confermare la politica di esportazione attuale; impossibile attivare l\'esportazione al momento.';
	@override String get grantEditExportSectionTitle => 'Consenti esportazione';
	@override String get grantEditGranteeLabel => 'Beneficiario';
	@override String get grantEditRoleEditorHint => 'Può revisionare testo e oratori e modificare le note condivise; non può gestire la condivisione né eliminare.';
	@override String get grantEditRoleSectionTitle => 'Ruolo';
	@override String get grantEditRoleViewerHint => 'Può consultare la nota e riascoltare l\'audio, senza modificarne il contenuto.';
	@override String get grantEditSave => 'Salva autorizzazione';
	@override String get grantEditSaveFailed => 'Salvataggio non riuscito. Riprova più tardi; le tue impostazioni sono conservate.';
	@override String get grantEditSaving => 'Elaborazione in corso…';
	@override String get grantEditTitle => 'Modifica autorizzazione';
	@override String get grantEditTitleNew => 'Aggiungi autorizzazione';
	@override String get invalidBack => 'Indietro';
	@override String get invalidBody => 'Questo contenuto non è visualizzabile al momento: potrebbe non esistere o non hai i permessi.';
	@override String get invalidTitle => 'Momentaneamente non visualizzabile';
	@override String get keepRecordingLocal => 'Non fare nulla e conserva sul dispositivo';
	@override String get listTitle => 'Note face-to-face';
	@override String get loadFailedAction => 'Riprova';
	@override String get loadFailedTitle => 'Caricamento della nota non riuscito';
	@override String get localDraftBadge => 'Bozza locale';
	@override String get markDefaultText => 'Punto chiave manuale';
	@override String get markPillPrefix => 'Punto chiave';
	@override String maxDurationHint({required Object minutes}) => 'Durata massima per registrazione: ${minutes} minuti';
	@override String get micDeniedMessage => 'Le note face-to-face richiedono il microfono per registrare sul posto. Il permesso è attualmente negato; riprova o attivalo nelle impostazioni di sistema.';
	@override String get micDeniedTitle => 'Permesso microfono richiesto';
	@override String get micOpenSettings => 'Vai alle impostazioni';
	@override String get micRetry => 'Riprova';
	@override String get microphoneStopUnconfirmed => 'L\'arresto della registrazione non è confermato; ritenta l\'arresto. Se fallisce ancora, chiudi l\'app e controlla l\'indicatore microfono di sistema.';
	@override String get moreActionsCancel => 'Annulla';
	@override String get moreActionsTitle => 'Altre azioni';
	@override String get notesCancel => 'Annulla';
	@override String get notesConflictHint => 'La nota è stata aggiornata da altri; aggiorna e riprova. Il testo inserito è conservato.';
	@override String get notesEditAction => 'Modifica';
	@override String get notesEmpty => 'Ancora nessuna nota integrativa';
	@override String get notesFailedHint => 'Salvataggio non riuscito. Riprova più tardi; il testo inserito è conservato.';
	@override String get notesPlaceholder => 'Aggiungi conclusioni, contesto, ecc.';
	@override String get notesReadonlyHint => 'Condivisa con la nota; attualmente in sola lettura.';
	@override String get notesSave => 'Salva nota';
	@override String get notesSavedHint => 'Nota salvata';
	@override String get notesSharedHint => 'Condivisa con la nota, visibile a chi può consultare la nota.';
	@override String get notesTitle => 'Note integrative condivise';
	@override String get noticeCheckbox => 'Ho informato i presenti di questa registrazione e della sua modalità di elaborazione';
	@override String get noticeHint => 'Prima di avviare la registrazione conferma di aver informato';
	@override String get notificationRequiredMessage => 'Per mantenere visibile la registrazione in background, consenti le notifiche dell\'app e attiva il canale notifiche di registrazione nelle impostazioni di sistema. Poi torna su questa pagina e riprova; questa registrazione non è ancora iniziata.';
	@override String get notificationRequiredTitle => 'Attiva le notifiche di registrazione';
	@override String get openNotificationSettings => 'Vai alle impostazioni delle notifiche';
	@override String get participantsAddGuest => 'Aggiungi ospite';
	@override String get participantsConflict => 'L\'elenco è stato aggiornato con il contenuto più recente. Verifica e modifica di nuovo.';
	@override String get participantsGuestLabel => 'Nome o etichetta dell\'ospite';
	@override String get participantsInfoHint => 'I partecipanti servono solo a documentare i presenti effettivi; non condividono la nota automaticamente e non certificano gli oratori.';
	@override String get participantsInvalid => 'Seleziona al massimo 100 persone; le etichette ospite devono avere 1–120 caratteri ed essere uniche. Le idoneità potrebbero essere cambiate, controlla l\'elenco.';
	@override String get participantsNoResults => 'Nessun contatto o collega corrispondente; prova a cercare.';
	@override String get participantsRemove => 'Rimuovi partecipante';
	@override String get participantsSaveFailed => 'Impossibile confermare il salvataggio; la selezione è conservata. Riprova o aggiorna.';
	@override String get playbackPauseLabel => 'Pausa';
	@override String get playbackPlayLabel => 'Riproduci';
	@override String playbackProgressLabel({required Object position, required Object duration}) => 'Avanzamento ${position} / ${duration}';
	@override String get playbackTicketFailed => 'Sessione di riproduzione non disponibile, riprova';
	@override String get playbackUnavailable => 'Nessun permesso di riascolto';
	@override String get prepareTitle => 'Nuova nota face-to-face';
	@override String get processingReasonLoadFailed => 'Impossibile ottenere le capacità di elaborazione; questa registrazione sarà trattata come sola registrazione.';
	@override String get processingReasonQuota => 'Quota di trascrizione momentaneamente non disponibile; verrà salvata solo la registrazione, che resta invariata.';
	@override String get processingReasonUnavailable => 'Nessun servizio di trascrizione configurato su questa istanza; verrà salvata solo la registrazione.';
	@override String get processingRecordOnly => 'Solo registrazione';
	@override String get processingRecordOnlyHint => 'Conserva solo la registrazione, riascoltabile in ogni momento; dopo la riunione puoi aggiungere la trascrizione dai dettagli.';
	@override String get processingRecoveryHint => 'L\'informativa di elaborazione o la configurazione del processore è stata aggiornata. Dopo la conferma, il caricamento userà la versione attuale qui sotto e la modalità scelta in origine; l\'informativa storica all\'avvio non cambia.';
	@override String get processingRecoveryTitle => 'Conferma l\'elaborazione della registrazione';
	@override String get processingRecoveryUnavailable => 'Processore non disponibile. La registrazione resta sul dispositivo e potrà essere caricata dopo il ripristino.';
	@override String get processingSectionTitle => 'Modalità di elaborazione';
	@override String get processingSummarize => 'Trascrivi e riassumi';
	@override String get processingTranscribe => 'Trascrivi in testo';
	@override String get recordingUnavailableMessage => 'Verifica che non ci siano registrazioni in sospeso, il permesso del microfono e lo spazio locale. Bozze e segmenti esistenti sono conservati.';
	@override String get recordingUnavailableTitle => 'Impossibile avviare la registrazione al momento';
	@override String get resultBack => 'Indietro';
	@override String get retentionPolicyLabel => 'Periodo di conservazione';
	@override String get retryRecordingUpload => 'Ritenta caricamento';
	@override String get returnToPlayback => 'Torna alla posizione di riproduzione';
	@override String get roleEditor => 'Editor';
	@override String get roleEditorHint => 'Puoi revisionare testo e oratori e modificare le note condivise; condivisione ed eliminazione sono gestite dal creatore.';
	@override String get roleOwner => 'Creatore';
	@override String get roleViewer => 'Lettore';
	@override String get saveLocationEmpty => 'Nessuna posizione di salvataggio disponibile';
	@override String get saveLocationOrgSection => 'Aziende autorizzate';
	@override String get saveLocationPersonalSection => 'Personale';
	@override String get saveLocationTitle => 'Posizione di salvataggio';
	@override String get saveLocationWorkspaceOptional => 'Senza area di lavoro';
	@override String get saveToChangeAction => 'Cambia';
	@override String get saveToSectionTitle => 'Salva in';
	@override String get searchHint => 'Cerca note face-to-face';
	@override String get segmentAdoptServer => 'Adotta la versione del server';
	@override String get segmentConflictBody => 'Il tuo testo è conservato; confrontalo con l\'ultima versione del server e invia di nuovo. Al salvataggio prevale il tuo testo.';
	@override String get segmentConflictTitle => 'Conflitto di versione: il testo è stato modificato da altri';
	@override String get segmentEditLabel => 'Correggi il testo';
	@override String get segmentEditPlaceholder => 'Modifica il testo trascritto';
	@override String get segmentEditTitle => 'Revisione del segmento';
	@override String get segmentHumanEditedPill => 'Revisionato manualmente';
	@override String segmentListenLabel({required Object time}) => 'Riascolta ${time}';
	@override String get segmentOriginalLabel => 'Versione originale';
	@override String get segmentResubmit => 'Invia di nuovo';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => 'Intervento di ${speaker} alle ${time}';
	@override String get segmentSave => 'Salva revisione';
	@override String get segmentSaveFailed => 'Salvataggio non riuscito. Riprova più tardi; il testo è conservato.';
	@override String segmentTimeLabel({required Object time}) => 'Punto ${time}';
	@override String get shareAddEntryOrg => 'Aggiungi colleghi';
	@override String get shareAddEntryPersonal => 'Aggiungi contatto';
	@override String get shareAddHintOrg => 'Puoi autorizzare colleghi dell\'azienda attuale conformi ai permessi dell\'area di lavoro';
	@override String get shareAddHintPersonal => 'Puoi autorizzare i contatti esistenti';
	@override String get shareAllowExportPill => 'Esportabile';
	@override String get shareCardSendCancelled => 'Invio annullato; nessuna nuova card inviata.';
	@override String get shareCardSendFailed => 'Invio non riuscito, riprova';
	@override String get shareCardSendPending => 'Aggiunto alla coda di invio, ancora senza conferma del server; verifica nella conversazione. Un ritento non creerà messaggi duplicati.';
	@override String get shareCardSenderUnavailable => 'Impossibile aprire il selettore conversazioni al momento; torna indietro e riprova.';
	@override String get shareCardSending => 'Elaborazione in corso…';
	@override String get shareCardSent => 'Card inviata (esempio)';
	@override String get shareConflictHint => 'Le autorizzazioni sono state aggiornate da altri; aggiorna e riprova.';
	@override String get shareEditorCannotManageAcl => 'Un editor non può gestire la condivisione né eliminare la nota; per modifiche contatta il creatore.';
	@override String get shareEmptyBody => 'Questa nota è visibile solo a te per impostazione predefinita; solo un\'autorizzazione esplicita consente consultazione e riascolto.';
	@override String get shareEmptyTitle => 'Nessuno ancora autorizzato';
	@override String shareExpiresPill({required Object date}) => 'Valida fino al ${date}';
	@override String get shareGrantEditAction => 'Modifica';
	@override String get shareGrantRevokeAction => 'Revoca';
	@override String get shareGrantRoleEditor => 'Può revisionare e modificare';
	@override String get shareGrantRoleViewer => 'Può consultare e riascoltare';
	@override String get shareManageTitle => 'Gestisci condivisione';
	@override String get shareMyPermissionNone => 'Non hai informazioni di autorizzazione su questa nota; la condivisione è gestita dal creatore.';
	@override String get shareMyPermissionReadonly => 'Puoi consultare e riascoltare questa nota; la condivisione è gestita dal creatore.';
	@override String get shareMyPermissionTitle => 'Il mio permesso';
	@override String get shareOwnerRowHint => 'Il creatore può sempre consultare e gestire la condivisione';
	@override String get shareOwnerRowLabel => 'Io · Creatore';
	@override String get shareRevokeConfirmAction => 'Revoca';
	@override String get shareRevokeConfirmBody => 'Non sarà più possibile accedere alla nota originale. Le copie già esportate o salvate non sono recuperabili.';
	@override String shareRevokeConfirmTitle({required Object name}) => 'Revocare l\'accesso di ${name}?';
	@override String get shareRevokeFailedBody => 'Revoca non riuscita. Riprova più tardi.';
	@override String get shareRevokeFailedTitle => 'Revoca non riuscita';
	@override String get shareRosterSectionTitle => 'Chi può consultare';
	@override String get shareSaveFeedback => 'Permessi salvati';
	@override String get shareSendCard => 'Invia card';
	@override String get shareSendCardHint => 'Genera una card della nota face-to-face per un collega; all\'apertura valgono i suoi permessi.';
	@override String get shareSendNeedsGrant => 'Aggiungi prima un\'autorizzazione per poter inviare la card.';
	@override String shareVisibilityOfRecord({required Object visibility}) => 'Visibilità attuale della nota: ${visibility}';
	@override String get shareVisibilityOwnerOnly => 'Visibile solo a me';
	@override String get shareVisibilitySectionTitle => 'Visibilità attuale';
	@override String shareVisibilityShared({required Object count}) => 'Condivisa con ${count} persone';
	@override String get speakerAnonymousPill => 'Anonimo';
	@override String get speakerAudition => 'Ascolta il frammento';
	@override String get speakerClaimConflict => 'Questo oratore è già stato rivendicato da altri; chiedi al creatore di correggere manualmente.';
	@override String get speakerClaimSelf => 'Sono io';
	@override String get speakerDirectoryUnavailable => 'L\'elenco partecipanti non è ancora collegato; non è possibile scegliere colleghi al momento. Puoi prima impostare un nome visualizzato.';
	@override String get speakerManualPill => 'Contrassegnato manualmente';
	@override String get speakerMarkColleague => 'Contrassegna collega';
	@override String get speakerSelfClaimPill => 'Auto-dichiarato';
	@override String get speakerSetName => 'Imposta nome visualizzato';
	@override String get speakerSetNameConfirm => 'Salva';
	@override String get speakerSetNameTitle => 'Imposta nome visualizzato';
	@override String get speakerSourceHint => 'Questa attribuzione è un contrassegno manuale o un\'autodichiarazione; non costituisce autenticazione dell\'identità.';
	@override String get speakerUnknown => 'Oratore sconosciuto';
	@override String get speakersEntry => 'Revisione oratori';
	@override String get speakersScopeHint => 'Le impostazioni oratore valgono solo per questa nota; il contrassegno manuale non è autenticazione e non crea profili vocali.';
	@override String get speakersTitle => 'Revisione oratori';
	@override String get startRecording => 'Avvia registrazione';
	@override String get statusAssembling => 'Assemblaggio audio in corso';
	@override String get statusNoSpeech => 'Nessuna voce trascrivibile rilevata';
	@override String get statusRecordOnly => 'Solo registrazione';
	@override String get statusRecording => 'Registrazione in corso';
	@override String get statusTranscribeFailed => 'Trascrizione non riuscita, la registrazione resta ascoltabile';
	@override String get statusTranscribeQueued => 'Trascrizione in coda';
	@override String get statusTranscribeReady => 'Trascritta';
	@override String get statusTranscribeRunning => 'Trascrizione in corso';
	@override String get statusUploadFailed => 'Caricamento non riuscito, riprova';
	@override String get statusUploading => 'Caricamento in corso';
	@override String get statusVerifying => 'Verifica del caricamento';
	@override String get summaryActionsTitle => 'Bozza delle attività';
	@override String get summaryAssigneeUnset => 'Responsabile non definito';
	@override String get summaryDecisionsTitle => 'Punti chiave discussi';
	@override String get summaryDraftBadge => 'Bozza IA · Verifica prima dell\'uso';
	@override String get summaryFailed => 'Generazione del riepilogo non riuscita. Riprova più tardi.';
	@override String get summaryJumpToSource => 'Vedi la fonte nel testo';
	@override String get summaryNoSource => 'Ancora nessun testo; impossibile generare il riepilogo.';
	@override String get summaryNotGenerated => 'Testo generato; il riepilogo non è ancora stato richiesto.';
	@override String get summaryQueued => 'Riepilogo in coda; mostrato una volta generato.';
	@override String get summaryRunning => 'Riepilogo in corso; mostrato una volta generato.';
	@override String get summarySectionTitle => 'Riepilogo';
	@override String get summaryStaleBanner => 'Testo o attribuzioni aggiornati; il riepilogo potrebbe non essere aggiornato';
	@override String get summaryUnavailable => 'Nessun servizio di riepilogo configurato su questa istanza.';
	@override String get tabSummary => 'Riepilogo';
	@override String get tabTranscript => 'Trascrizione';
	@override String get transcriptEmpty => 'Ancora nessun segmento di trascrizione';
	@override String transcriptHitCount({required Object count}) => '${count} occorrenze; tocca un punto per riascoltare lì';
	@override String get transcriptNoHit => 'Nessun segmento trovato';
	@override String get transcriptSearchHint => 'Cerca nel testo';
	@override String get transferBackToDetail => 'Torna ai dettagli';
	@override String get transferCandidateEmpty => 'Nessun collega candidato idoneo';
	@override String get transferCandidateHint => 'I candidati sono colleghi dell\'azienda attuale conformi ai permessi dell\'area di lavoro; l\'idoneità finale è decisa dal server.';
	@override String get transferCandidateSectionTitle => 'Scegli il nuovo responsabile';
	@override String get transferConfirmAction => 'Conferma trasferimento';
	@override String get transferConfirmKeepOff => 'Dopo il trasferimento non conserverai né il permesso di consultazione né la gestione di questa nota.';
	@override String get transferConfirmKeepOn => 'Dopo il trasferimento conservi il permesso di consultazione; la gestione passa al nuovo responsabile.';
	@override String transferConfirmTarget({required Object name}) => 'La responsabilità sarà trasferita a: ${name}';
	@override String get transferConfirmTitle => 'Confermare il trasferimento di responsabilità?';
	@override String get transferConflictHint => 'La nota è stata aggiornata da altri; aggiorna e riprova.';
	@override String get transferCreatedByHint => 'La nota del creatore resta invariata; questa azione è indipendente dai permessi di condivisione.';
	@override String get transferFailedBody => 'Trasferimento non riuscito. Riprova più tardi.';
	@override String get transferKeepDefaultHint => 'Per impostazione predefinita non conservato: dopo il trasferimento non potrai più accedere a questa nota.';
	@override String get transferKeepOnHint => 'Se conservato, potrai continuare a consultare e riascoltare; condivisione ed eliminazione sono gestite dal nuovo responsabile.';
	@override String get transferKeepSectionTitle => 'Accesso del responsabile precedente';
	@override String get transferKeepViewer => 'Conserva il mio permesso di consultazione dopo il trasferimento';
	@override String get transferOnlyOwner => 'Solo il responsabile attuale può trasferire la responsabilità.';
	@override String get transferPersonalUnsupported => 'Il trasferimento di responsabilità non è supportato per le note personali.';
	@override String get transferScopeHint => 'Il trasferimento cambia solo il responsabile; l\'appartenenza (azienda e area di lavoro) resta invariata.';
	@override String get transferSubmit => 'Trasferisci responsabilità';
	@override String get transferSubmitting => 'Trasferimento in corso…';
	@override String get transferSuccessKeptAccess => 'Conservi il permesso di consultazione; la condivisione è gestita dal nuovo responsabile.';
	@override String transferSuccessOwner({required Object name}) => 'Nuovo responsabile: ${name}';
	@override String get transferSuccessScopeUnchanged => 'L\'appartenenza resta invariata (azienda e area di lavoro).';
	@override String get transferSuccessTitle => 'Responsabilità trasferita';
	@override String get transferTitle => 'Trasferisci responsabilità';
	@override String get untitledRecord => 'Nota senza titolo';
	@override String get uploadNoticeHint => 'Conferma l\'informativa attuale della registrazione. Questa conferma vale per il caricamento attuale; non riscrive la conferma storica dell\'avvio né cambia lo spazio di salvataggio.';
	@override String get uploadNoticeTitle => 'Conferma prima del caricamento';
	@override String get uploadRecording => 'Carica registrazione';
	@override String get visibilityOwnerOnly => 'Visibile solo a me';
	@override String get visibilityShared => 'Condivisa';
}

// Path: welcome
class _Translations$welcome$it_IT extends Translations$welcome$zh_CN {
	_Translations$welcome$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'Connessione semplice';
	@override String get step1Desc => 'Sperimenta la gioia di una comunicazione senza intoppi. In qualsiasi momento, ovunque.';
	@override String get step2Title => 'Sicuro e privato';
	@override String get step2Desc => 'Crittografia end-to-end Mantiene i tuoi momenti personali strettamente tuoi.';
	@override String get step3Title => 'Pronto a esplorare?';
	@override String get step3Desc => 'Unisciti a una comunità vibrante. Iniziamo la conversazione!';
	@override String get next => 'Avanti';
	@override String get getStarted => 'Inizia';
	@override String get skip => 'Salta';
}

// Path: workspace
class _Translations$workspace$it_IT extends Translations$workspace$zh_CN {
	_Translations$workspace$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get archiveConfirm => 'Conferma archiviazione';
	@override String get archiveDesc => 'Dopo l\'archiviazione tutti saranno in sola lettura (le operazioni di scrittura saranno rifiutate dal server); è possibile ripristinare in qualsiasi momento';
	@override String get archiveEntry => 'Archivia area di lavoro';
	@override String get archiveTitle => 'Archivia area di lavoro';
	@override String get archivedBadge => 'Archiviata';
	@override String get archivedBanner => 'Area di lavoro archiviata: i contenuti sono consultabili, le operazioni di scrittura sono disabilitate; l\'Owner può ripristinarla dalla pagina membri';
	@override String get brandingColorHelper => 'Sono supportati solo #RRGGBB / #AARRGGBB; i valori non validi ricadono sul colore del tema predefinito';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorInvalid => 'Formato del colore principale non corretto, sono supportati solo #RRGGBB / #AARRGGBB';
	@override String get brandingColorLabel => 'Colore principale (primaryColor)';
	@override String get brandingEntry => 'Impostazioni brand (nome / logo / colore principale)';
	@override String get brandingLogoHint => 'https://… (URL dell\'immagine del logo dell\'area di lavoro)';
	@override String get brandingLogoLabel => 'URL del logo';
	@override String get brandingNameLabel => 'Nome del brand';
	@override String get brandingPreview => 'Anteprima colore principale';
	@override String get brandingPreviewApplied => 'Il colore principale attuale sarà applicato all\'interno dell\'area di lavoro';
	@override String get brandingPreviewFallback => 'Valore non impostato o non valido, uso del colore del tema predefinito';
	@override String get brandingSaved => 'Impostazioni del brand salvate';
	@override String get brandingTitle => 'Brand dell\'area di lavoro';
	@override String changeRoleTitle({required Object name}) => 'Modifica il ruolo nell\'area di lavoro di ${name}';
	@override String get channelDetailTitle => 'Canale';
	@override String channelTileSubtitle({required Object count}) => '${count} iscritti';
	@override String get channelsEmptySubtitle => 'I canali servono a pubblicare contenuti in modo continuativo (annunci/materiali); per discutere vai ai gruppi';
	@override String get channelsEmptyTitle => 'Nessun canale nell\'area di lavoro per ora';
	@override String get createDesc => 'Con una sola creazione, automaticamente: area di lavoro, tu (come Owner, membro dell\'area di lavoro), canale Announcements e gruppo General. Tutto riesce o tutto viene annullato.';
	@override String get createEntry => 'Crea area di lavoro';
	@override String get createIdempotentHit => 'Esiste già un\'area di lavoro con questo nome, accesso diretto';
	@override String get createNameHint => 'Ad es.: Team rifacimento sito web';
	@override String get createNameLabel => 'Nome area di lavoro';
	@override String get createNameRequired => 'Il nome dell\'area di lavoro non può essere vuoto';
	@override String get createSubmit => 'Crea';
	@override String get createSuccess => 'Area di lavoro creata con successo';
	@override String get createTemplateChannel => 'Canale Announcements (diventerai editore e iscritto del canale)';
	@override String get createTemplateGroup => 'Gruppo General (diventerai membro del gruppo)';
	@override String get createTemplateOwner => 'Diventerai Owner dell\'area di lavoro (membro dell\'area di lavoro)';
	@override String get createTemplateTitle => 'Verrà inizializzato automaticamente';
	@override String get createTitle => 'Crea area di lavoro';
	@override String get emptyNoWorkspace => 'Seleziona o crea prima un\'area di lavoro';
	@override String get experienceModePersonal => 'Personale';
	@override String get governanceTitle => 'Governance dell\'area di lavoro';
	@override String groupTileSubtitle({required Object count}) => '${count} membri del gruppo';
	@override String get groupsEmptySubtitle => 'I gruppi sono gli spazi di discussione in tempo reale dell\'area di lavoro (unico punto d\'accesso alla chat)';
	@override String get groupsEmptyTitle => 'Non fai ancora parte di nessun gruppo dell\'area di lavoro';
	@override String get inviteCodeCopy => 'Copia';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => 'Valido fino a ${expiresAt}';
	@override String get inviteCodeGenerate => 'Genera codice team';
	@override String get inviteCodeRevoke => 'Revoca';
	@override String get inviteCodeSectionTitle => 'Invito con codice team';
	@override String get inviteDesc => 'Sono invitabili solo utenti registrati; entrare nell\'area di lavoro non aggiunge automaticamente a gruppi né iscrive ai canali — puoi far entrare contemporaneamente nel gruppo General e inviare l\'invito al canale Announcements';
	@override String get inviteEntry => 'Invita membri nell\'area di lavoro';
	@override String get inviteJoinGroupOption => 'Entra anche nel gruppo General (diventa membro del gruppo)';
	@override String get inviteOptionUnavailable => 'Risorsa corrispondente non trovata, opzione non disponibile';
	@override String get inviteResultChannel => 'Invito al canale Announcements inviato (dopo l\'accettazione diventa iscritto)';
	@override String get inviteResultGroup => 'Ingresso nel gruppo General (diventa membro del gruppo)';
	@override String get inviteResultWorkspace => 'Ingresso nell\'area di lavoro (diventa membro dell\'area di lavoro)';
	@override String get inviteResultsTitle => 'Risultati (tre operazioni indipendenti)';
	@override String get inviteSearchHint => 'Cerca per nome utente / ID utente';
	@override String get inviteSubmit => 'Invia invito';
	@override String get inviteSubscribeChannelOption => 'Invia anche l\'invito al canale Announcements';
	@override String get inviteTitle => 'Invita membri nell\'area di lavoro';
	@override String get joinAlreadyMember => 'Sei già in questa area di lavoro';
	@override String get joinCodeHint => '8 caratteri tra lettere maiuscole o numeri';
	@override String get joinCodeLabel => 'Codice team';
	@override String get joinDesc => 'Inserisci il codice team per entrare nell\'area di lavoro';
	@override String get joinEntry => 'Entra nell\'area di lavoro';
	@override String get joinByTeamCode => 'Unisciti a uno workspace con codice team';
	@override String get joinExpiredCode => 'Codice team scaduto';
	@override String get joinInvalidCode => 'Codice team non valido o non più utilizzabile';
	@override String get joinSubmit => 'Entra';
	@override String joinSuccess({required Object name}) => 'Sei entrato in «${name}»';
	@override String get joinTitle => 'Entra nell\'area di lavoro';
	@override String membersCountLabel({required Object count}) => '${count} membri';
	@override String get membersEmpty => 'Nessun membro dell\'area di lavoro per ora';
	@override String get membersEmptySubtitle => 'Invita utenti registrati a diventare membri dell\'area di lavoro (Owner / Member / Guest)';
	@override String get membersTitle => 'Membri dell\'area di lavoro';
	@override String get membersViewAll => 'Vedi tutti';
	@override String get navChannels => 'Canali';
	@override String get navGroups => 'Gruppi';
	@override String get navOverview => 'Panoramica';
	@override String get navProjects => 'Progetti';
	@override String get overviewPinnedContent => 'Contenuti in evidenza dei canali';
	@override String get overviewPinnedEmpty => 'Nessun contenuto in evidenza nei canali; gli annunci dei gruppi non vengono aggregati qui (gli annunci appartengono ai singoli gruppi)';
	@override String get overviewRecentFiles => 'File recenti';
	@override String get overviewRecentFilesEmpty => 'I file caricati di recente verranno mostrati qui; puoi vedere gli allegati anche all\'interno dei singoli canali';
	@override String get overviewResources => 'Riepilogo risorse';
	@override String get overviewTitle => 'Panoramica';
	@override String get pickerEmptySubtitle => 'Crea un\'area di lavoro e avvia la collaborazione del team in 3 minuti (canale Announcements e gruppo General creati automaticamente)';
	@override String get pickerEmptyTitle => 'Nessuna area di lavoro per ora';
	@override String get pickerTitle => 'Le mie aree di lavoro';
	@override String get projectChannelEmptySubtitle => 'Dopo aver collegato un canale dell\'area di lavoro, i suoi contenuti in evidenza e i post recenti verranno aggregati in questo progetto';
	@override String get projectChannelEmptyTitle => 'Nessun canale collegato per ora';
	@override String get projectChannelLinkExistingToast => 'Questo canale è già collegato';
	@override String get projectChannelLinkTitle => 'Seleziona i canali da collegare';
	@override String get projectChannelLinkedToast => 'Canale collegato';
	@override String get projectChannelNoCandidate => 'Nessun canale candidato collegabile';
	@override String get projectChannelUnlinkDesc => 'Dopo lo scollegamento i contenuti del canale non verranno più aggregati in questo progetto';
	@override String get projectChannelUnlinkSubmit => 'Scollega';
	@override String projectChannelUnlinkTitle({required Object name}) => 'Scollega ${name}';
	@override String get projectChannelUnlinkedToast => 'Scollegato';
	@override String get projectChannelsEntry => 'Canali del progetto';
	@override String get projectChannelsTitle => 'Canali del progetto';
	@override String get projectCreateEntry => 'Nuovo progetto';
	@override String get projectCreateSuccess => 'Progetto creato con successo';
	@override String get projectCreateTitle => 'Nuovo progetto';
	@override String get projectDescHint => 'Cosa deve consegnare questo progetto?';
	@override String get projectDescLabel => 'Descrizione del progetto (opzionale)';
	@override String get projectDetailTitle => 'Dettagli progetto';
	@override String get projectGuestReadonly => 'Come Ospite (Guest) il progetto è in sola lettura';
	@override String get projectInsightsActivityEmpty => 'Nessuna attività per questo progetto';
	@override String get projectInsightsEntry => 'Aggregazione contenuti';
	@override String get projectInsightsPinnedEmpty => 'I canali collegati non hanno contenuti in evidenza per ora';
	@override String projectInsightsPostAuthor({required Object name}) => 'Pubblicato da ${name}';
	@override String get projectInsightsPostsEmpty => 'I canali collegati non hanno post per ora';
	@override String get projectInsightsResourcesEmpty => 'Nessun link alle risorse per questo progetto';
	@override String get projectInsightsTabActivity => 'Attività del progetto';
	@override String get projectInsightsTabPinned => 'Messaggi in evidenza';
	@override String get projectInsightsTabPosts => 'Post correlati';
	@override String get projectInsightsTabResources => 'Link alle risorse';
	@override String get projectLoadMore => 'Carica altro';
	@override String get projectMarkDone => 'Segna come completato';
	@override String get projectMemberAlreadyRemovedToast => 'Questo utente non è più tra i membri del progetto';
	@override String get projectMemberEmptySubtitle => 'Il responsabile del progetto può invitare utenti registrati a unirsi a questo progetto';
	@override String get projectMemberEmptyTitle => 'Nessun membro del progetto per ora';
	@override String get projectMemberInviteExisting => 'Questo utente è già membro del progetto';
	@override String get projectMemberInviteFieldHint => 'ID dell\'utente registrato da invitare';
	@override String get projectMemberInviteInvalidUid => 'Inserisci un ID utente valido';
	@override String get projectMemberInviteSubmit => 'Invita';
	@override String get projectMemberInviteSuccess => 'Aggiunto ai membri del progetto';
	@override String get projectMemberInviteTitle => 'Invita membri nel progetto';
	@override String get projectMemberRemoveConfirmDesc => 'Dopo la rimozione l\'utente perderà l\'accesso ai contenuti di questo progetto (potrà essere invitato di nuovo)';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'Rimuovi il membro del progetto ${name}';
	@override String get projectMemberRemoveSubmit => 'Rimuovi';
	@override String get projectMemberRemovedToast => 'Rimosso';
	@override String get projectMemberTransferConfirm => 'Conferma trasferimento';
	@override String get projectMemberTransferDesc => 'Dopo il trasferimento l\'altro otterrà il pieno controllo di gestione di questo progetto';
	@override String get projectMemberTransferDoneToast => 'Responsabilità del progetto trasferita';
	@override String projectMemberTransferTitle({required Object name}) => 'Trasferisci la responsabilità del progetto a ${name}';
	@override String get projectMembersEntry => 'Membri';
	@override String get projectMembersTitle => 'Membri del progetto';
	@override String get projectMilestoneAlreadyReachedToast => 'Questa milestone è già stata raggiunta';
	@override String get projectMilestoneCreateSubmit => 'Crea';
	@override String get projectMilestoneCreateTitle => 'Nuova milestone';
	@override String get projectMilestoneCreatedToast => 'Milestone creata';
	@override String get projectMilestoneDueDateInvalid => 'Il formato della data deve essere YYYY-MM-DD';
	@override String get projectMilestoneDueDateLabel => 'Data di scadenza (YYYY-MM-DD, opzionale)';
	@override String get projectMilestoneDueLabel => 'Scadenza';
	@override String get projectMilestoneEmptySubtitle => 'Contrassegna i nodi chiave del progetto con le milestone (pianificata → raggiunta, a senso unico)';
	@override String get projectMilestoneEmptyTitle => 'Nessuna milestone per ora';
	@override String get projectMilestoneFilterAll => 'Tutte';
	@override String get projectMilestoneFilterPlanned => 'Pianificate';
	@override String get projectMilestoneFilterReached => 'Raggiunte';
	@override String get projectMilestoneNameLabel => 'Nome';
	@override String get projectMilestoneNameRequired => 'Il nome della milestone non può essere vuoto';
	@override String get projectMilestoneReach => 'Segna come raggiunta';
	@override String get projectMilestoneReachedHint => 'Raggiunta (non è possibile tornare indietro)';
	@override String get projectMilestoneReachedToast => 'Milestone raggiunta';
	@override String get projectMilestonesEntry => 'Milestone';
	@override String get projectMilestonesTitle => 'Milestone';
	@override String get projectNameHint => 'Ad es.: Rifacimento sito web';
	@override String get projectNameLabel => 'Nome progetto';
	@override String get projectNameRequired => 'Il nome del progetto non può essere vuoto';
	@override String get projectNoPermission => 'Nessun permesso: visibile solo ai membri del progetto, al responsabile del progetto o all\'Owner dell\'area di lavoro';
	@override String get projectOwnerLabel => 'Responsabile';
	@override String get projectReopen => 'Riapri progetto';
	@override String get projectStatusActive => 'In corso';
	@override String get projectStatusChanged => 'Stato del progetto aggiornato';
	@override String get projectStatusDone => 'Completato';
	@override String get projectStatusLabel => 'Stato';
	@override String get projectSubmit => 'Crea';
	@override String get projectTasksSection => 'Attività';
	@override String get projectW2SectionTitle => 'Collaborazione progetto';
	@override String get projectsEmptySubtitle => 'I progetti servono a monitorare obiettivi di consegna chiari; valgono anche per le aree di lavoro comunitarie con soli canali e gruppi';
	@override String get projectsEmptyTitle => 'Nessun progetto per ora';
	@override String get projectsLoadMore => 'Carica altro';
	@override String get removeMemberConfirm => 'Conferma rimozione';
	@override String get removeMemberDesc => 'Dopo la rimozione perderà subito l\'accesso all\'area di lavoro; se ha ancora attività non completate o progetti a sua responsabilità, il server restituirà un elenco di conflitti e annullerà la rimozione';
	@override String removeMemberTitle({required Object name}) => 'Rimuovi il membro dell\'area di lavoro ${name}';
	@override String get restoreConfirm => 'Conferma ripristino';
	@override String get restoreDesc => 'Dopo il ripristino l\'area di lavoro tornerà in lettura e scrittura';
	@override String get restoreEntry => 'Ripristina area di lavoro';
	@override String get restoreTitle => 'Ripristina area di lavoro';
	@override String get resultFailed => 'Non riuscito';
	@override String get resultIdle => 'Non eseguito';
	@override String get resultRunning => 'In corso';
	@override String get resultSuccess => 'Riuscito';
	@override String get roleGuest => 'Guest';
	@override String get roleMember => 'Member';
	@override String get roleOwner => 'Owner';
	@override String get switchToPersonal => 'Passa a personale';
	@override String get switchWorkspace => 'Cambia area di lavoro';
	@override String taskAdvanceTo({required Object status}) => 'Avanza a «${status}»';
	@override String get taskAssigneeLabel => 'Responsabile (membro dell\'area di lavoro)';
	@override String get taskAssigneeNone => 'Non assegnare per ora';
	@override String get taskAssigneeRefresh => 'Aggiorna i candidati responsabili';
	@override String get taskCreatedToast => 'Attività creata';
	@override String get taskEmptySubtitle => 'Monitora l\'esecuzione con quattro stati: da fare → in corso → in revisione → completata';
	@override String get taskEmptyTitle => 'Nessuna attività per ora';
	@override String get taskExistingToast => 'Esiste già un\'attività con lo stesso titolo, verrà usata quella esistente';
	@override String taskFallbackMenuTitle({required Object title}) => 'Riporta "${title}" a…';
	@override String get taskFilterAll => 'Tutte';
	@override String get taskFormCreateTitle => 'Nuova attività';
	@override String get taskFormEditTitle => 'Modifica attività';
	@override String get taskNewEntry => 'Nuova attività';
	@override String get taskStatusDoing => 'In corso';
	@override String get taskStatusDone => 'Completata';
	@override String taskStatusMovedToast({required Object status}) => 'Spostata a «${status}»';
	@override String get taskStatusReview => 'In revisione';
	@override String get taskStatusTodo => 'Da fare';
	@override String get taskSubmitCreate => 'Crea attività';
	@override String get taskSubmitSave => 'Salva';
	@override String get taskTitleLabel => 'Titolo attività';
	@override String get taskTitleRequired => 'Il titolo dell\'attività non può essere vuoto';
	@override String get taskUpdatedToast => 'Attività salvata';
	@override String get transferConfirm => 'Conferma trasferimento';
	@override String get transferDesc => 'Dopo il trasferimento diventerai un normale membro dell\'area di lavoro (Member) e l\'altro otterrà tutti i poteri di governance';
	@override String transferTitle({required Object name}) => 'Trasferisci il ruolo di Owner principale a ${name}';
	@override String get advancedFeatures => 'Funzioni avanzate';
	@override String get assistantEntry => 'Assistente IA';
	@override String get comingSoon => 'In arrivo';
	@override String get createOrJoinEnterprise => 'Crea o entra in un\'organizzazione';
	@override String get featureComingSoon => 'Funzionalità in sviluppo';
	@override String get filterDm => 'Messaggi diretti';
	@override String get filterEdit => 'Modifica';
	@override String get filterEmptyTitle => 'Nessuna conversazione corrispondente';
	@override String get filterExternalChat => 'Chat esterni';
	@override String get filterFlagged => 'Contrassegnati';
	@override String get filterInternalChat => 'Chat interni';
	@override String get filterMentions => 'Menzioni';
	@override String get filterUnread => 'Non letti';
	@override String get filterUnreadEmptyTitle => 'Nessuna conversazione non letta';
	@override String get myCard => 'La mia card';
	@override String get orgUnverified => 'Non verificata';
	@override String get recordFaceChat => 'Registra chat faccia a faccia';
	@override String get smartSummary => 'Riepilogo intelligente';
	@override String get tabSchedule => 'Agenda';
	@override String get tabTodo => 'Da fare';
	@override String get takeABreak => 'Fai una pausa';
	@override String get todoEmptyTitle => 'Nessuna attività';
	@override String get contentProtectedPending => 'Contenuto temporaneamente nascosto, in attesa di riautorizzazione';
	@override String get contentProtectedRetry => 'Verifica di nuovo';
	@override String get contentRevoked => 'Non hai più accesso a questo contenuto dell\'area di lavoro';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$it_IT extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get alipaySuccess => 'Pagamento riuscito';
	@override String get balanceSource => 'Saldo del conto';
	@override String get confirmPay => 'Conferma pagamento';
	@override String get energy => 'Pagamento riuscito: ottieni 5g di energia verde';
	@override String get enterPassword => 'Inserisci la password di pagamento';
	@override String get huabei => 'Pagamento a rate Huabei';
	@override String get paymentAmount => 'Importo: ';
	@override String get selectMethod => 'Seleziona metodo di pagamento';
	@override String get storeName => 'Negozio flagship di tecnologia dell\'informazione';
}

// Path: chat.inbox
class _Translations$chat$inbox$it_IT extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => 'Privati';
	@override String get searchHint => 'Cerca nomi o ultimi messaggi';
	@override String get searchHistory => 'Cerca nella cronologia dei messaggi';
	@override String get unreadEmpty => 'Nessun messaggio non letto o in sospeso';
	@override String get emptyFilter => 'Nessuna conversazione in questa categoria';
	@override String get clearFilters => 'Mostra tutti i messaggi';
	@override String get channelLoadFailed => 'Impossibile caricare i messaggi dei canali';
	@override String get notificationSettings => 'Impostazioni notifiche';
	@override String get channelOnly => 'Mostra solo in Canali';
	@override String get channelOnlyDescription => 'Iscrizione e notifiche restano attive. Puoi ripristinare la visualizzazione in Messaggi dalla pagina Canali.';
	@override String get restoreToInbox => 'Mostra in Messaggi';
	@override String get actionFailed => 'Operazione non riuscita. Riprova.';
	@override String get undo => 'Annulla';
	@override String get openChannels => 'Apri Canali';
	@override String get channelEmptyDescription => 'Aggiorna le iscrizioni o ripristina i canali nascosti dalla pagina Canali.';
}

// Path: customerService.governance
class _Translations$customerService$governance$it_IT extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Governance dell\'assistenza';
	@override String get scopeNote => 'Questa è la superficie di governance aziendale (owner/admin); un 403 del server è la decisione definitiva sui permessi.';
	@override String get limitCardTitle => 'Quota postazioni';
	@override String get limitUnlimited => 'Illimitata';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} postazioni';
	@override String get limitAtCapacity => 'Quota raggiunta';
	@override String get limitAdjustAction => 'Modifica quota';
	@override String get limitAdjustTitle => 'Modifica quota postazioni';
	@override String get limitInputLabel => 'Limite postazioni (intero positivo, vuoto = illimitato)';
	@override String get limitClearAction => 'Rimuovi limite (illimitato)';
	@override String get limitInvalidInput => 'Inserisci un intero positivo';
	@override String get limitSaved => 'Quota aggiornata';
	@override String get seatsSectionTitle => 'Postazioni';
	@override String get seatsEmpty => 'Ancora nessuna postazione';
	@override String get seatEnabledBadge => 'Attiva';
	@override String get seatSuspendedBadge => 'Sospesa';
	@override String seatIdentityLabel({required Object identity}) => 'Postazione ${identity}';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} conversazioni';
	@override String get seatLoadMore => 'Carica altri';
	@override String get suspendAction => 'Sospendi postazione';
	@override String get resumeAction => 'Riattiva postazione';
	@override String get suspendConfirmTitle => 'Sospendere questa postazione?';
	@override String get suspendConfirmBody => 'Le postazioni sospese non possono prendere nuove sessioni; quelle in corso restano invariate e si può riattivare in qualsiasi momento.';
	@override String get actionDone => 'Azione applicata';
	@override String get actionFailed => 'Azione non riuscita. Riprova più tardi';
	@override String get errorForbidden => 'Accesso negato: la governance dell\'assistenza è riservata a owner/admin dell\'organizzazione';
	@override String get errorNoDefaultWorkspace => 'Nessuna area di lavoro predefinita impostata per l\'organizzazione; l\'ambito della governance è indeterminato';
	@override String get errorLoadFailed => 'Caricamento non riuscito';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg} (codice ${code})';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'Quota postazioni esaurita: ${used}/${limit} in uso, impossibile aggiungere postazioni (seat_limit_exceeded)';
	@override String get retry => 'Riprova';
}

// Path: organization.common
class _Translations$organization$common$it_IT extends Translations$organization$common$zh_CN {
	_Translations$organization$common$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'Altre azioni';
	@override String get rename => 'Rinomina';
	@override String get close => 'Chiudi';
	@override String get reload => 'Ricarica';
	@override String get createFailed => 'Creazione non riuscita';
	@override String get addFailed => 'Aggiunta non riuscita';
	@override String get confirmArchive => 'Conferma archiviazione';
	@override String get forbidden403 => 'Non sei autorizzato a eseguire questa azione (403)';
	@override String get noMembers => 'Nessun membro';
	@override String get targetUidHint => 'UID dell\'altro utente (numerico)';
	@override String get uidMustBePositive => 'L\'UID utente deve essere un intero positivo';
	@override String get loading => 'Caricamento…';
	@override String get loadMore => 'Carica altri';
	@override String get orgStatusPending => 'In revisione';
	@override String get orgStatusRejected => 'Revisione non superata';
}

// Path: organization.home
class _Translations$organization$home$it_IT extends Translations$organization$home$zh_CN {
	_Translations$organization$home$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get createOrg => 'Crea organizzazione';
	@override String get orgNameLabel => 'Nome organizzazione (1-200 caratteri)';
	@override String createFailedWith({required Object msg, required Object code}) => 'Creazione non riuscita: ${msg} (${code})';
	@override String get createSubmittedPendingReview => 'Inviato. In attesa di revisione da parte del team operativo; l\'azienda potrà essere utilizzata normalmente una volta approvata';
	@override String get tabOrg => 'Organizzazioni';
	@override String get myInvitations => 'I miei inviti';
	@override String get emptyHint => 'Non hai ancora aderito a nessuna organizzazione\nTrascina in basso per aggiornare o tocca in alto a destra per crearne una';
}

// Path: organization.detail
class _Translations$organization$detail$it_IT extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => 'Lascia organizzazione';
	@override String get leaveOrgBody => 'L’uscita revoca l’accesso a directory, gruppi, canali e file. I file vengono conservati. Per rientrare serve un invito.';
	@override String get leaveFailed => 'Uscita non riuscita';
	@override String get leaveOwnerHint => 'Trasferisci la proprietà dell’organizzazione prima di uscire';
	@override String get leaveCleanupFailed => 'Uscita completata, ma le preferenze locali non sono state cancellate. Riavvia e verifica lo spazio';
	@override String get title => 'Dettagli organizzazione';
	@override String get notFound => 'Organizzazione non trovata';
	@override String get archiveOrg => 'Archivia organizzazione';
	@override String get archiveConfirmBody => 'Dopo l\'archiviazione l\'organizzazione passa in sola lettura; ogni operazione di scrittura viene rifiutata (fail-closed), solo il ripristino (restore) la sblocca. Membri e dati non vengono eliminati.';
	@override String get restoreOrg => 'Ripristina organizzazione';
	@override String get restoreConfirmBody => 'Dopo il ripristino l\'organizzazione torna allo stato active e le scritture vengono riaperte.';
	@override String get confirmRestore => 'Conferma ripristino';
	@override String get restoreFailed => 'Ripristino non riuscito';
	@override String get archiveFailed => 'Archiviazione non riuscita';
	@override String get renameOrgTitle => 'Rinomina organizzazione';
	@override String get renameOrgLabel => 'Nome organizzazione (1-200 caratteri)';
	@override String get renameAction => 'Rinomina';
	@override String get renameFailed => 'Rinomina non riuscita';
	@override String get deletionPreflight => 'Preverifica eliminazione account';
	@override String get deletionPreflightDesc => 'Vedi quali domini dipendenti bloccano l\'eliminazione di questo account';
	@override String observedAt({required Object ts}) => 'Osservato alle: ${ts}';
	@override String factDomains({required Object domains}) => 'Domini dipendenti coperti: ${domains}';
	@override String get noBlockers => 'Nessun blocco';
	@override String get blockers => 'Blocchi:';
	@override String get factUnavailable => 'Fatti dei domini dipendenti non disponibili, preverifica di eliminazione rifiutata (fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => 'Preverifica non riuscita: ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => 'Il mio ruolo: ${role} · Stato: ${status}';
	@override String get archivedBadge => 'Organizzazione archiviata (sola lettura)';
	@override String get archivedHint => 'Durante l\'archiviazione ogni scrittura viene rifiutata; è disponibile solo il ripristino';
	@override String defaultWsSet({required Object id}) => 'Workspace predefinito: ${id}';
	@override String get defaultWsUnset => 'Workspace predefinito: non impostato';
	@override String get defaultWsNote => 'Solo un fatto di puntamento; non rappresenta alcuna appartenenza al workspace';
	@override String get memberList => 'Membri';
	@override String get memberListRestricted => 'Membri (visibili solo a owner/admin)';
	@override String get invitationManage => 'Gestione inviti';
	@override String get invitationManageRestricted => 'Gestione inviti (solo owner/admin)';
	@override String get deptEntry => 'Elenco dipartimenti';
	@override String get deptEntryRestricted => 'Elenco dipartimenti (gestione solo per i ruoli autorizzati)';
	@override String get more => 'Altro';
	@override String get archiveEntrySubtitle => 'Passa in sola lettura; ripristinabile in qualsiasi momento';
	@override String get restoreEntrySubtitle => 'Torna a active';
}

// Path: organization.members
class _Translations$organization$members$it_IT extends Translations$organization$members$zh_CN {
	_Translations$organization$members$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Membri';
	@override String loadMoreFailed({required Object err}) => 'Caricamento di altri elementi non riuscito: ${err}';
	@override String get changeRole => 'Cambia ruolo';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => 'Il ruolo di «${name}» passerà da ${from} a ${to}.';
	@override String get confirmChange => 'Conferma modifica';
	@override String get changeRoleFailed => 'Modifica del ruolo non riuscita';
	@override String get removeMember => 'Rimuovi membro';
	@override String removeMemberBody({required Object name}) => '«${name}» verrà rimosso da questa organizzazione. Il suo account non verrà eliminato.';
	@override String get confirmRemove => 'Conferma rimozione';
	@override String get removeFailed => 'Rimozione non riuscita';
	@override String get transferOwner => 'Trasferisci proprietà';
	@override String transferOwnerBody({required Object name}) => 'Un\'organizzazione ha un solo owner (C04): conferma di rendere «${name}» proprietario.\nVerrai degradato ad admin/membro normale. Questa operazione incide direttamente sul controllo dell\'organizzazione.';
	@override String get confirmTransfer => 'Conferma trasferimento';
	@override String get transferFailed => 'Trasferimento non riuscito';
	@override String get demoteToMember => 'Degrada a membro';
	@override String get promoteToAdmin => 'Promuovi ad admin';
	@override String transferOwnerTo({required Object name}) => 'Trasferisci la proprietà a «${name}»';
	@override String get ownerCannotChangeHere => 'L\'owner non si cambia qui; usa «Trasferisci proprietà»';
	@override String get viewDetail => 'Vedi profilo';
	@override String get suspendMember => 'Sospendi membro';
	@override String suspendBody({required Object name}) => 'Sospendi l\'accesso di ${name} a questa organizzazione (immediato; account personale e altre organizzazioni non interessati). Ripristinabile in qualsiasi momento.';
	@override String get confirmSuspend => 'Conferma sospensione';
	@override String get suspendFailed => 'Sospensione non riuscita';
	@override String get restoreMember => 'Ripristina membro';
	@override String restoreBody({required Object name}) => 'Ripristina l\'accesso di ${name} a questa organizzazione.';
	@override String get confirmRestoreMember => 'Conferma ripristino';
	@override String get restoreFailed => 'Ripristino non riuscito';
	@override String get offboardMember => 'Uscita (definitiva)';
	@override String offboardBody({required Object name}) => '${name} uscirà da questa organizzazione: removed è uno stato finale irreversibile; rientrare richiede un nuovo invito.';
	@override String get confirmOffboard => 'Conferma uscita';
	@override String get offboardFailed => 'Uscita non riuscita';
	@override String get empty => 'Nessun membro';
}

// Path: organization.invitations
class _Translations$organization$invitations$it_IT extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'Invita membro';
	@override String get invitationCreated => 'Invito creato';
	@override String get tokenOnceNotice => 'Il token di ritiro viene mostrato una sola volta; copialo subito e consegnalo al destinatario fuori dall\'app:';
	@override String get tokenCopied => 'Token copiato';
	@override String get copyToken => 'Copia token';
	@override String inviteFailed({required Object msg, required Object code}) => 'Invito non riuscito: ${msg} (${code})';
	@override String get acceptTitle => 'Accetta invito';
	@override String acceptBody({required Object orgId}) => 'Accettando entrerai nell\'organizzazione ${orgId}.\nL\'invito è monouso; l\'appartenenza fa fede lato server.';
	@override String get confirmAccept => 'Accetta';
	@override String get acceptFailed => 'Accettazione non riuscita';
	@override String get rejectTitle => 'Rifiuta invito';
	@override String get rejectBody => 'Una volta rifiutato, l\'invito entra in stato terminale e non può più essere accettato.';
	@override String get confirmReject => 'Conferma rifiuto';
	@override String get rejectFailed => 'Rifiuto non riuscito';
	@override String get revokeTitle => 'Revoca invito';
	@override String get revokeBody => 'Una volta revocato, l\'invito entra in stato terminale e l\'utente destinatario non potrà più accettarlo con il token.';
	@override String get confirmRevoke => 'Conferma revoca';
	@override String get revokeFailed => 'Revoca non riuscita';
	@override String get myInvitations => 'I miei inviti';
	@override String get manageInvitations => 'Gestione inviti';
	@override String get createInvitation => 'Crea invito';
	@override String get empty => 'Nessun invito';
	@override String get emptyRecord => 'Nessun record di invito';
	@override String orgLine({required Object orgId}) => 'Organizzazione ${orgId}';
	@override String invitationLine({required Object invitationId}) => 'Invito ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => 'Destinatario ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => 'Tocca un invito per accettarlo direttamente: nessun token richiesto;\ndopo l\'accettazione l\'appartenenza fa fede lato server.';
	@override String get revokeAction => 'Revoca';
	@override String get acceptAction => 'Accetta invito';
	@override String get rejectAction => 'Rifiuta';
}

// Path: organization.departments
class _Translations$organization$departments$it_IT extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gestione dei reparti';
	@override String statusLine({required Object status}) => 'Stato: ${status}';
	@override String memberUidLine({required Object userId}) => 'Membro ${userId}';
	@override String get viewForbiddenDetail => 'Non hai accesso a questo dipartimento (solo membri attivi di questa organizzazione)';
	@override String get viewForbidden => 'Nessun accesso (solo membri attivi di questa organizzazione)';
	@override String loadFailedWith({required Object msg, required Object code}) => 'Caricamento del dipartimento non riuscito: ${msg} (${code})';
	@override String loadFailed({required Object err}) => 'Caricamento del dipartimento non riuscito: ${err}';
	@override String get createSubHere => 'Crea qui un sottodipartimento';
	@override String get movePickParent => 'Sposta (scegli nuovo dipartimento padre)';
	@override String get addMemberByUid => 'Aggiungi membro (per UID)';
	@override String get archiveDept => 'Archivia dipartimento';
	@override String get createRootDept => 'Crea dipartimento radice';
	@override String get deptNameLabel => 'Nome dipartimento';
	@override String createUnder({required Object parent}) => 'Crea sotto «${parent}»';
	@override String get renameDept => 'Rinomina dipartimento';
	@override String get newNameLabel => 'Nuovo nome';
	@override String get renameFailed => 'Rinomina non riuscita';
	@override String get moveDept => 'Sposta dipartimento';
	@override String get rootLevel => 'Radice dell’organizzazione';
	@override String get moveFailed => 'Spostamento non riuscito';
	@override String get addDeptMember => 'Aggiungi membro del dipartimento';
	@override String archiveConfirmBody({required Object name}) => 'Dopo l\'archiviazione di «${name}», il dipartimento passa in sola lettura (le appartenenze vengono conservate).';
	@override String get archiveFailed => 'Archiviazione non riuscita';
	@override String get emptyWithHint => 'Nessun dipartimento: tocca in alto a destra per crearne uno';
	@override String get empty => 'Nessun dipartimento';
	@override String get emptySubtitle => 'Modello di appartenenza multipla: uno stesso membro può appartenere a più dipartimenti; i membri di un dipartimento devono prima essere membri di questa organizzazione.';
	@override String get casConflictHint => 'Il dipartimento è stato modificato contemporaneamente; l\'albero più recente è stato ricaricato, riprova.';
	@override String expandNode({required Object name}) => 'Espandi "${name}"';
	@override String collapseNode({required Object name}) => 'Comprimi "${name}"';
	@override String removeMemberUid({required Object userId}) => 'Rimuovi il membro ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'Il membro ${userId} sarà rimosso da "${name}". La sua adesione all\'organizzazione e i ruoli negli altri dipartimenti non sono interessati (modello di appartenenza multipla).';
	@override String get removeMemberFailed => 'Rimozione del membro dal dipartimento non riuscita';
	@override String get confirmRemoveMember => 'Conferma rimozione';
	@override String setDeptAdmin({required Object userId}) => 'Imposta ${userId} come amministratore del dipartimento';
	@override String unsetDeptAdmin({required Object userId}) => 'Revoca l\'amministratore del dipartimento a ${userId}';
	@override String get setAdminFailed => 'Impostazione dell\'amministratore del dipartimento non riuscita';
	@override String get memberGovernActions => 'Azioni di governance dei membri';
}

// Path: organization.picker
class _Translations$organization$picker$it_IT extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cambia azienda';
	@override String get switchEnterprise => 'Cambia azienda';
	@override String get switchFailed => 'Cambio non riuscito';
	@override String get switchFailedRecovered => 'Cambio non riuscito; selezione precedente ripristinata';
	@override String get noneSelected => 'Nessuna azienda selezionata';
	@override String get emptyHint => 'Non hai ancora aderito ad alcuna azienda.\nTocca «Partecipa a un\'azienda» qui sotto e inserisci il codice invito';
	@override String get joinEnterprise => 'Partecipa a un\'azienda';
	@override String get joinOrgIdLabel => 'ID azienda';
	@override String get joinOrgIdHint => 'Fornito da un amministratore dell\'azienda (ID numerico)';
	@override String get joinOrgIdInvalid => 'Inserisci un ID azienda valido (numerico)';
	@override String get joinCodeLabel => 'Codice invito dell\'azienda';
	@override String get joinSubmit => 'Partecipa';
	@override String get joinInvalidCode => 'Il codice invito dell\'azienda non è valido o è stato revocato';
	@override String get joinExpiredCode => 'Il codice invito dell\'azienda è scaduto';
	@override String joinFailed({required Object msg}) => 'Adesione non riuscita: ${msg}';
	@override String get joinScanQr => 'Unisciti con QR code';
	@override String get joinCodeOnlyHint => 'Inserisci il codice di invito a 8 caratteri';
	@override String get joinConfirmTitle => 'Conferma adesione';
	@override String joinConfirmWith({required Object name}) => 'Stai per entrare in "${name}"';
	@override String joinConfirmWithRole({required Object name, required Object role}) => 'Entrare in "${name}" come ${role}?';
	@override String get joinRoleMember => 'Membro standard';
	@override String get joinRoleAdmin => 'Admin';
	@override String get joinConfirmSubmit => 'Conferma';
	@override String get joinBack => 'Indietro';
	@override String get joinQrHint => 'Inquadra il QR code di invito dell\'azienda';
	@override String get joinQrInvalid => 'QR code di invito azienda non valido';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$it_IT extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Invita colleghi';
	@override String get tabInvite => 'Invita';
	@override String get tabPossible => 'Possibili colleghi';
	@override String get wechatInvite => 'Invita via WeChat';
	@override String get wechatInviteHint => 'Invia il codice invito agli amici WeChat; entrano via imboy';
	@override String get faceToFace => 'Invita di persona';
	@override String get faceToFaceHint => 'Scansiona il QR code o inserisci il codice invito';
	@override String get fromWechatGroup => 'Aggiungi da gruppi WeChat';
	@override String get fromWechatGroupHint => 'Condividi il codice invito in un gruppo WeChat';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] ti invita a unirti a imboy\nCodice invito: ${code} (valido 7 giorni)\nUnisciti tramite il link: ${inviteUrl}\nApri l\'app imboy e inserisci il codice in Rubrica > Unisciti all\'organizzazione';
	@override String get shareToWechat => 'Condividi l\'invito su WeChat';
	@override String get copyInviteCode => 'Copia codice invito';
	@override String get codeValidityHint => 'Il codice invito è valido 7 giorni; rigenerarlo invalida subito il vecchio';
	@override String get possibleLoadFailed => 'Caricamento dei possibili colleghi non riuscito, riprova';
	@override String get revokeFailed => 'Revoca non riuscita, riprova più tardi';
	@override String get guideCodeMissing => 'Nessun codice invito attivo; chiedi prima a un amministratore di generarne uno';
	@override String get possibleEmptyCta => 'Invita colleghi';
	@override String get codeLoadFailed => 'Caricamento del codice invito non riuscito, riprova';
	@override String get codeMissingHint => 'Nessun codice invito attivo; generalo per condividere';
	@override String get generateCode => 'Genera codice';
	@override String get generateForbidden => 'Solo gli amministratori possono generare il codice invito';
	@override String get possibleEmpty => 'Nessun collega in attesa';
	@override String get possibleEmptyHint => 'Invita i tuoi colleghi a unirsi';
	@override String invitedBy({required Object name}) => 'Invitato da ${name}';
	@override String invitedAt({required Object time}) => 'Invitato il ${time}';
	@override String get revoke => 'Revoca';
	@override String get revokeTitle => 'Revoca invito';
	@override String revokeBody({required Object name}) => 'Revocare l\'invito di "${name}"?';
	@override String get revoked => 'Invito revocato';
	@override String get groupStep1 => 'Condividi il codice invito nel tuo gruppo WeChat';
	@override String get groupStep2 => 'I colleghi copiano il codice e aprono l\'app imboy';
	@override String get groupStep3 => 'Inserisci il codice in Rubrica > Unisciti all\'organizzazione';
	@override String codeLabelWith({required Object code}) => 'Codice invito: ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$it_IT extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => 'QR code aziendale';
	@override String get title => 'Invita membri';
	@override String get entryHint => 'Mostra il QR code o condividi il codice; gli altri entrano scansionando o digitando';
	@override String get scanHint => 'Gli altri scansionano questo codice con lo scanner imboy per entrare nell\'azienda';
	@override String get codeLabel => 'Codice di invito azienda';
	@override String expiresWith({required Object date}) => 'Valido fino al ${date}';
	@override String get generate => 'Genera codice di invito';
	@override String get generateFirst => 'Nessun codice attivo. Un codice generato è valido 7 giorni; si entra scansionando o digitando.';
	@override String get regenerate => 'Rigenera';
	@override String get regenerateTitle => 'Rigenerare il codice di invito?';
	@override String get regenerateBody => 'Il codice attuale verrà revocato immediatamente; QR code e codici già condivisi smetteranno di funzionare.';
	@override String get generateFailed => 'Generazione non riuscita, riprova più tardi';
	@override String get loadFailed => 'Caricamento del codice di invito non riuscito';
	@override String get notAdmin => 'Solo il proprietario/admin dell\'azienda può gestire i codici di invito';
	@override String get copyCode => 'Copia codice';
	@override String get copied => 'Codice di invito copiato';
	@override String get inviteDisabledPending => 'L\'azienda è in attesa di revisione; i membri potranno essere invitati solo dopo l\'approvazione';
}

// Path: organization.directory
class _Translations$organization$directory$it_IT extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => 'Membri di questo livello';
	@override String get structureSection => 'Struttura organizzativa';
	@override String get title => 'Rubrica';
	@override String get deptSection => 'Dipartimenti';
	@override String get allMembersSection => 'Tutti i membri';
	@override String get membersRestricted => 'L\'elenco completo dei membri è visibile solo agli amministratori dell\'azienda; apri un dipartimento per vedere i suoi membri.';
	@override String get imProfileEntry => 'Visualizza profilo IM';
	@override String get myDepartmentsSection => 'I miei reparti';
	@override String get membersSection => 'Membri';
	@override String memberCountWith({required Object count}) => '${count} membri';
	@override String get searchHint => 'Cerca reparti o membri';
	@override String get emptyDepartments => 'Nessun sotto-reparto';
	@override String get emptyMembers => 'Nessun membro';
	@override String get emptySearch => 'Nessun risultato';
	@override String get switchVerifyFailed => 'Organizzazione di destinazione non disponibile o non più membro';
	@override String get switchShellFailed => 'Caricamento degli spazi di lavoro della nuova organizzazione non riuscito';
	@override String get inviteColleaguesRow => 'Invita colleghi...';
	@override String memberTotal({required Object count}) => '${count} membri in totale';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$it_IT extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => 'Ruolo aziendale';
	@override String get roleRestricted => 'Visibile solo agli amministratori aziendali';
	@override String get accountLabel => 'Account di accesso';
	@override String get joinedLabel => 'Data di adesione';
	@override String get workspacesTitle => 'Workspace autorizzati';
	@override String get workspacesEmpty => 'Questo membro non ha ancora workspace in questa azienda';
	@override String get workspacesFailed => 'Caricamento dei workspace autorizzati non riuscito';
}

// Path: organization.manage
class _Translations$organization$manage$it_IT extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'Rinomina workspace';
	@override String renameWorkspaceTitle({required Object name}) => 'Rinomina "${name}"';
	@override String get wsMembersEntry => 'Gestisci membri';
	@override String get renameGroup => 'Rinomina';
	@override String renameGroupTitle({required Object name}) => 'Rinomina "${name}"';
	@override String get groupGovernance => 'Membri e ruoli';
	@override String get renameChannel => 'Rinomina';
	@override String get channelAdmins => 'Amministratori';
	@override String get channelSubscribersEntry => 'Abbonati';
	@override String get entry => 'Gestione dell\'azienda';
	@override String get entryRestricted => 'Gestione dell\'azienda (solo amministratori)';
	@override String get title => 'Gestione dell\'azienda';
	@override String get orgNotFound => 'Azienda non trovata o non visibile';
	@override String roleLine({required Object role}) => 'Il mio ruolo: ${role}';
	@override String get readOnlyHint => 'Dati aziendali in sola lettura; le azioni di gestione spettano a proprietario o amministratori';
	@override String get workspaceOwnerHint => 'Qui sono elencati solo gli spazi di lavoro che possiedi; le azioni a livello aziendale (creare spazio, impostare predefinito) richiedono il proprietario o un amministratore.';
	@override String get forbiddenTitle => 'Nessun permesso di gestione';
	@override String get forbiddenBody => 'La gestione dell\'azienda è riservata al proprietario e agli amministratori. Chiedi a un amministratore di modificare il tuo ruolo.';
	@override String get workspaceSection => 'Spazi di lavoro';
	@override String get createWorkspace => 'Crea spazio di lavoro';
	@override String get workspaceNameHint => 'Nome dello spazio di lavoro';
	@override String get workspaceEmpty => 'Nessuno spazio di lavoro';
	@override String get workspaceEmptyHint => 'Non hai ancora aderito ad alcuno spazio di lavoro di questa azienda. Creane uno dal pulsante in alto a destra.';
	@override String get workspaceScopeNote => 'Sono elencati solo gli spazi di lavoro a cui hai aderito; gli altri della stessa azienda non compaiono.';
	@override String get defaultBadge => 'Spazio di lavoro predefinito';
	@override String get notDefaultBadge => 'Non predefinito';
	@override String get archivedBadge => 'Archiviato';
	@override String get ownerBadge => 'Sono il proprietario';
	@override String get memberBadge => 'Sono un membro';
	@override String get setDefault => 'Imposta come spazio predefinito';
	@override String get archiveWorkspace => 'Archivia spazio di lavoro';
	@override String archiveWorkspaceTitle({required Object name}) => 'Archiviare 「${name}」?';
	@override String get archiveWorkspaceBody => 'Uno spazio archiviato diventa di sola lettura e i suoi gruppi e canali non accettano più scritture. Se è lo spazio predefinito, indica prima un sostituto. L\'archiviazione è reversibile.';
	@override String get restoreWorkspace => 'Ripristina spazio di lavoro';
	@override String get resourceSection => 'Gruppi e canali';
	@override String get resourceNeedsWorkspace => 'Per gestire gruppi e canali serve prima uno spazio di lavoro.';
	@override String resourceLoadFailed({required Object err}) => 'Caricamento non riuscito: ${err}';
	@override String get retry => 'Riprova';
	@override String get groupSection => 'Gruppi dell\'azienda';
	@override String get createGroup => 'Crea gruppo';
	@override String get creationRecoveryUnavailable => 'Esito della creazione sconosciuto, riprova più tardi';
	@override String groupCreatedRenamePending({required Object gid}) => 'Gruppo creato (ID: ${gid}); nome non salvato';
	@override String get groupNameHint => 'Nome del gruppo';
	@override String get groupEmpty => 'Nessun gruppo dell\'azienda';
	@override String groupMembers({required Object count}) => '${count} membri';
	@override String get dissolveGroup => 'Sciogli il gruppo';
	@override String dissolveGroupTitle({required Object name}) => 'Sciogliere 「${name}」?';
	@override String get dissolveGroupBody => 'Lo scioglimento è irreversibile: l\'adesione termina, ma la cronologia dei messaggi e i registri di audit restano.';
	@override String get channelSection => 'Canali dell\'azienda';
	@override String get createChannel => 'Crea canale';
	@override String get channelNameHint => 'Nome del canale';
	@override String get channelPolicyNote => 'I canali aziendali sono sempre gratuiti e non pubblici: non compaiono nella ricerca pubblica e i membri si iscrivono tramite lo spazio di lavoro.';
	@override String get channelEmpty => 'Nessun canale dell\'azienda';
	@override String channelSubscribers({required Object count}) => '${count} iscritti';
	@override String get createChannelFailed => 'Creazione del canale non riuscita';
	@override String get archiveChannel => 'Archivia canale';
	@override String archiveChannelTitle({required Object name}) => 'Archiviare 「${name}」?';
	@override String get archiveChannelBody => 'Un canale archiviato esce da tutte le superfici pubbliche e non è più visibile ai membri. L\'archiviazione è reversibile.';
	@override String get restoreChannel => 'Ripristina';
	@override String get archivedChannelSection => 'Canali archiviati';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$it_IT extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'Apri rubrica';
	@override String get loadFailed => 'Caricamento informazioni organizzazione non riuscito';
}

// Path: organization.hub
class _Translations$organization$hub$it_IT extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get adminCsGovernance => 'Governance dell\'assistenza';
	@override String get adminCsGovernanceDesc => 'Quota postazioni · Attiva/sospendi postazioni';
	@override String get sectionResources => 'Risorse dell\'organizzazione';
	@override String get sectionAdmin => 'Area admin';
	@override String get zoneMembers => 'Membri';
	@override String get zoneMembersDesc => 'Rubrica · sfoglia per reparto';
	@override String get zoneDepartments => 'Reparti';
	@override String get zoneDepartmentsDesc => 'Elenco e gerarchia dei reparti';
	@override String get zoneGroups => 'Gruppi';
	@override String get zoneGroupsDesc => 'Gruppi aziendali · via console di amministrazione';
	@override String get zoneChannels => 'Canali';
	@override String get zoneChannelsDesc => 'Canali aziendali · via console di amministrazione';
	@override String get zoneTools => 'Strumenti';
	@override String get zoneToolsDesc => 'Workspace · progetti e collaborazione';
	@override String get zoneOrgTools => 'Strumenti aziendali';
	@override String get zoneOrgToolsDesc => 'Progetti e attività degli workspace autorizzati in questa azienda';
	@override String get adminMembers => 'Gestione membri';
	@override String get adminMembersDesc => 'Ruoli · rimozione membri';
	@override String get adminInvitations => 'Gestione inviti';
	@override String get adminInvitationsDesc => 'Crea e revoca inviti';
	@override String get adminManage => 'Amministrazione';
	@override String get adminManageDesc => 'Workspace · gruppi · canali';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$it_IT extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'Membri dello workspace · ${ws}';
	@override String get invite => 'Invita membri';
	@override String get inviteHint => 'Invita tramite la procedura esistente (solo proprietario dello workspace)';
	@override String get readOnlyHint => 'Vista di sola lettura; le azioni di scrittura spettano al proprietario dello workspace.';
	@override String memberCount({required Object count}) => 'Membri ${count}';
	@override String get notFound => 'Workspace inesistente o non visibile';
	@override String get roleOwner => 'Proprietario';
	@override String get roleMember => 'Membro';
	@override String get roleGuest => 'Ospite';
	@override String get changeRole => 'Cambia ruolo';
	@override String get setRoleMember => 'Imposta come membro';
	@override String get setRoleGuest => 'Imposta come ospite';
	@override String get transferOwner => 'Trasferisci proprietario';
	@override String transferOwnerTitle({required Object name}) => 'Trasferire il proprietario di "${name}"?';
	@override String get transferOwnerBody => 'Dopo il trasferimento non sei più proprietario; i diritti di gestione passano all\'altra persona, che può ritrasferirli.';
	@override String get removeMember => 'Rimuovi membro';
	@override String removeTitle({required Object name}) => 'Rimuovere "${name}"?';
	@override String get removeBody => 'Il membro lascia lo workspace; se possiede ancora progetti o ha attività aperte, il server rifiuta ed elenca i conflitti.';
	@override String get archivedReadOnly => 'Workspace archiviato: le scritture di gestione sono disattivate dal server.';
}

// Path: organization.tools
class _Translations$organization$tools$it_IT extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Strumenti aziendali';
	@override String titleWithOrg({required Object name}) => '${name} · Strumenti aziendali';
	@override String get scopeNote => 'Vengono elencati solo gli workspace di questa azienda a cui sei iscritto e i relativi progetti; attività e traguardi sono nel dettaglio del progetto.';
	@override String get archivedNote => 'Azienda archiviata: l\'area strumenti è di sola lettura.';
	@override String get workspaceEmpty => 'Nessuno workspace iscritto';
	@override String get workspaceEmptyHint => 'Gli workspace di questa azienda a cui non sei iscritto non compaiono qui.';
	@override String projectCount({required Object count}) => 'Progetti ${count}';
	@override String get projectsEmpty => 'Nessun progetto';
	@override String projectsError({required Object err}) => 'Caricamento progetti non riuscito: ${err}';
	@override String get moreInWorkspaceShell => 'Sfoglia tutti gli workspace';
	@override String get moreInWorkspaceShellHint => 'Apri il selettore globale degli workspace (tra aziende).';
}

// Path: organization.chart
class _Translations$organization$chart$it_IT extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => 'Ingrandisci';
	@override String get zoomOut => 'Riduci';
	@override String get fit => 'Adatta alla finestra';
	@override String get expand => 'Espandi i reparti subordinati';
	@override String get collapse => 'Comprimi i reparti subordinati';
	@override String get gestureHint => 'Trascina per spostarti · Pizzica per lo zoom';
	@override String directMembers({required Object count}) => '${count} membri di questo livello';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$it_IT extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$it_IT._(TranslationsItIt root) : this._root = root, super.internal(root);

	final TranslationsItIt _root; // ignore: unused_field

	// Translations
	@override String get cleanupRecordLabel => 'Note';
	@override String get cleanupResourcesTruncated => 'Sono mostrati solo i primi 20 elementi; dopo la lavorazione aggiorna e verifica il resto.';
	@override String get openPersonalTalkRecords => 'Vedi le note face-to-face personali';
	@override String get talkRecordCleanupPendingBody => 'Le note sono eliminate, la pulizia dei file non è completata. L\'avanzamento reale è consultabile; regole di conservazione e protezioni di elaborazione non possono essere saltate manualmente.';
	@override String get talkRecordCleanupPendingTitle => 'Pulizia dei file audio ancora in corso';
	@override String get talkRecordOrganizationOwnerPendingBody => 'Trasferisci prima la responsabilità delle note face-to-face aziendali. Il trasferimento non rimuove automaticamente i riferimenti storici di identità.';
	@override String get talkRecordOrganizationOwnerPendingTitle => 'Note face-to-face aziendali non ancora trasferite';
	@override String get talkRecordPersonalPendingBody => 'Gestisci prima le note face-to-face personali, poi riverifica le condizioni di eliminazione dell\'account.';
	@override String get talkRecordPersonalPendingTitle => 'Note face-to-face personali da gestire';
	@override String get talkRecordRetainedIdentityPendingBody => 'Elementi storici fanno ancora riferimento a questa identità; l\'eliminazione dell\'account non può completarsi. Il trasferimento delle note non garantisce la rimozione di tali riferimenti.';
	@override String get talkRecordRetainedIdentityPendingTitle => 'Riferimenti storici di identità da verificare';
	@override String get unknownBlockerTitle => 'Restano punti da gestire';
	@override String get viewTalkRecordCleanup => 'Vedi avanzamento della pulizia';
	@override String get switchSpace => 'Cambia spazio';
	@override String get personalSpace => 'Spazio personale';
	@override String get enterpriseSpaces => 'Spazi aziendali';
	@override String get currentSpace => 'Spazio attuale';
	@override String get enterpriseInfo => 'Informazioni aziendali';
	@override String get collaborationSpace => 'Spazi di collaborazione';
	@override String get groupContent => 'Contenuti dei gruppi';
	@override String get groupCollaboration => 'Collaborazione di gruppo';
	@override String get defaultWorkspace => 'Area di lavoro predefinita';
	@override String get defaultAvailable => 'Configurata';
	@override String get defaultUnknown => 'Temporaneamente non disponibile';
	@override String get defaultHint => 'Potrai accedere dopo essere entrato nell\'area di lavoro corrispondente; l\'impostazione predefinita non concede l\'accesso automaticamente.';
	@override String get accountCheck => 'Controlli prima dell\'eliminazione dell\'account';
	@override String workspaceContext({required Object name}) => 'Area di lavoro: ${name}';
	@override String get noIntro => 'Nessuna descrizione';
}

/// The flat map containing all translations for locale <it-IT>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsItIt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'Account',
			'account.accountSecurity' => 'Sicurezza account',
			'account.avatar' => 'Avatar',
			'account.accountSecurityEnhance' => 'Migliora la sicurezza dell\'account',
			'account.bindMobile' => 'Collega numero di telefono',
			'account.bindMobileFor' => 'Usato per accedere, recuperare la password e ricevere notifiche importanti',
			'account.linkEmail' => 'Collega email',
			'account.linkEmailFor' => 'Usato per accedere, verificare l\'identità e ricevere bollette',
			'account.codeSentToEmail' => 'Codice di verifica inviato all\'email',
			'account.codeSentToMobile' => 'Codice di verifica inviato al telefono',
			'account.currentDevice' => 'Dispositivo corrente',
			'account.deviceAvailableSpace' => 'Spazio disponibile dispositivo',
			'account.deviceList' => 'Lista dispositivi',
			'account.deviceName' => 'Nome dispositivo',
			'account.deviceType' => 'Tipo dispositivo',
			'account.deviceUsedSpace' => 'Spazio utilizzato dispositivo',
			'account.email' => 'Email',
			'account.forgotPassword' => 'Password dimenticata?',
			'account.gender' => 'Genere',
			'account.groupQrcode' => 'Codice QR gruppo',
			'account.hintLoginAccount' => 'Account/Email',
			'account.logOut' => 'Disconnetti',
			'account.areYouSureLogOut' => 'Sei sicuro di volerti disconnettere?',
			'account.login' => 'Accedi',
			'account.loginDeviceManagement' => 'Gestione dispositivi di accesso',
			'account.loginEmail' => 'Email di accesso',
			'account.logoutAccount' => 'Disattiva account',
			'account.mobile' => 'Cellulare',
			'account.mobileQuickLogin' => 'Accesso rapido',
			'account.myAccount' => 'Il mio account',
			'account.myQrcode' => 'Il mio codice QR',
			'account.newPassword' => 'Nuova password',
			'account.newlyRegisteredPeople' => 'Persone appena registrate',
			'account.nickname' => 'Nickname',
			'account.nicknameHint' => 'Inserisci nickname',
			'account.password' => 'Password',
			'account.recoverPassword' => 'Recupera password',
			'account.birthday' => 'Compleanno',
			'account.region' => 'Regione',
			'account.retypePassword' => 'Reinserisci password',
			'account.scanQrCode' => 'Scansiona codice QR',
			'account.setNickname' => 'Imposta nickname',
			'account.signature' => 'Firma',
			'account.signup' => 'Registrati',
			'account.sourceQrcode' => 'Aggiungi scansionando',
			'account.changeEmail' => 'Modifica email',
			'account.bindEmail' => 'Collega email',
			'account.currentEmail' => 'Email attuale',
			'account.setPassword' => 'Imposta password',
			'account.setLoginPassword' => 'Imposta password di accesso',
			'account.enhanceAccountSecurity' => 'Migliora sicurezza account',
			'account.passwordLengthRequirement' => 'La lunghezza della password è di 4-32 caratteri arbitrari',
			'account.passwordMinLength' => ({required Object min}) => 'La password deve essere di almeno ${min} caratteri',
			'account.pleaseEnterPassword' => 'Inserisci password',
			'account.changeMobile' => 'Cambia numero di telefono',
			'account.currentMobile' => 'Numero di telefono attuale',
			'account.newMobile' => 'Nuovo numero di telefono',
			'account.enterMobileHint' => 'Inserisci numero di telefono',
			'account.privacyLogoutAccount' => 'Disattiva account',
			'account.wallet' => 'Portafoglio',
			'account.changeLoginPassword' => 'Modifica password di accesso',
			'account.otherDevice' => 'Altro dispositivo',
			'account.loginPassword' => 'Password di accesso',
			'account.loginPasswordDesc' => 'Usata per accedere all\'account IMBoy',
			'account.oldPassword' => 'Vecchia password',
			'account.enterOldPassword' => 'Inserisci la vecchia password',
			'account.enterNewPassword' => 'Inserisci nuova password',
			'account.enterNewPasswordAgain' => 'Inserisci di nuovo la nuova password',
			'account.myQRCode' => 'Il mio codice QR',
			'account.profile' => 'Profilo',
			'account.setGender' => 'Imposta genere',
			'account.setBirthday' => 'Imposta compleanno',
			'account.nicknameRules' => '• Lunghezza nickname: 2-24 caratteri • Non può contenere solo spazi bianchi o emoji • Non può contenere parole sensibili • Le modifiche saranno riflesse in tutte le chat',
			'account.refreshDeviceKey' => 'Aggiorna chiave dispositivo',
			'account.refreshDeviceKeyHint' => 'Se i messaggi non si decifrano, aggiorna la chiave qui',
			'account.refreshingDeviceKey' => 'Aggiornamento chiave...',
			'account.deviceKeyRefreshed' => 'Chiave aggiornata',
			'account.rechargeTitle' => 'Ricarica',
			'account.rechargeAmountHint' => 'Importo (yuan), 0.01–10000',
			'account.rechargeAmountExample' => 'es. 100',
			'account.e2eeDeviceIdLabel' => 'ID dispositivo',
			'account.webQRLoginTitle' => 'Accesso via QR code',
			'account.webQRLoginHint' => 'Scansiona il QR code con l\'app ImBoy',
			'account.webSwitchToPassword' => 'Accesso con password',
			'account.webPasswordLoginTitle' => 'Accesso account',
			'account.webAccountHint' => 'Account/mobile/email',
			'account.webPasswordHint' => 'Password',
			'account.pleaseRelogin' => 'Riaccedi',
			'account.otherLoginMethods' => 'Altri metodi di accesso',
			'account.alipaySim.alipaySuccess' => 'Pagamento riuscito',
			'account.alipaySim.balanceSource' => 'Saldo del conto',
			'account.alipaySim.confirmPay' => 'Conferma pagamento',
			'account.alipaySim.energy' => 'Pagamento riuscito: ottieni 5g di energia verde',
			'account.alipaySim.enterPassword' => 'Inserisci la password di pagamento',
			'account.alipaySim.huabei' => 'Pagamento a rate Huabei',
			'account.alipaySim.paymentAmount' => 'Importo: ',
			'account.alipaySim.selectMethod' => 'Seleziona metodo di pagamento',
			'account.alipaySim.storeName' => 'Negozio flagship di tecnologia dell\'informazione',
			'account.logoutCancelledNote' => 'Richiesta di disattivazione ritirata',
			'account.logoutPendingBanner' => ({required Object date}) => 'Richiesta di disattivazione inviata, completamento previsto per il ${date}',
			'account.logoutPendingHeader' => 'Stato della richiesta di disattivazione',
			'account.logoutCancelRequest' => 'Annulla richiesta di disattivazione',
			'account.logoutRetainedHeader' => 'Informativa sulla conservazione dei dati',
			'account.logoutRetainedNote' => 'Al termine dell\'eliminazione: i log di audit e i record finanziari verranno conservati per obbligo di legge e anonimizzati; i gruppi/aree di lavoro/canali di tua proprietà saranno trasferiti prioritariamente ai membri successori',
			'account.payCancelled' => 'Pagamento annullato',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodComingSoon' => 'Questo metodo di pagamento sarà disponibile a breve, restate sintonizzati',
			'account.payMethodMock' => 'Pagamento simulato (ambiente di sviluppo)',
			'account.payMethodTitle' => 'Seleziona metodo di pagamento',
			'account.payMethodWallet' => 'Saldo del portafoglio',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.bindAlipay' => 'Collega Alipay',
			'account.unbindAlipay' => 'Scollega',
			'account.confirmUnbindAlipay' => 'Conferma scollegamento',
			'account.loginHistoryTitle' => 'Cronologia degli accessi',
			'account.loginHistorySelected' => ({required Object account}) => 'Account selezionato: ${account}',
			'account.loginHistoryChooseToClear' => 'Seleziona un account salvato prima di cancellarne i dati',
			'account.loginHistoryClear' => 'Cancella i dati locali dell’account selezionato',
			'account.loginHistoryClearTitle' => 'Cancellare i dati locali di questo account?',
			'account.loginHistoryClearConfirm' => 'Conferma pulizia',
			'account.loginHistoryClearBody' => ({required Object account}) => 'Cancellare tutti i dati locali dell’account «${account}» su questo dispositivo? Dopo la pulizia dovrai accedere di nuovo. L’account e i suoi dati sul server non verranno eliminati.',
			'account.loginHistoryClearFailed' => 'Pulizia non completata',
			'account.loginHistoryIdentityUnavailable' => 'Accedi una volta a questo account, poi esci e riprova. Questa vecchia voce non consente di identificare l’account con certezza, quindi nessun dato è stato cancellato.',
			'account.loginHistoryCleanupBusy' => 'Esci dall’account attuale e attendi la fine di eventuali operazioni di accesso o pulizia, poi riprova.',
			'account.loginHistorySharedData' => 'Questo account condivide dati locali con un altro ambiente di accesso e al momento non può essere ripulito separatamente.',
			'account.loginHistoryOwnershipUnavailable' => 'Questo dispositivo contiene vecchi dati condivisi che non possono essere associati con certezza a un account. Nessun dato è stato cancellato. Per non compromettere altri account, risolvi prima la situazione dei vecchi dati e riprova.',
			'account.switchAccount' => 'Cambia account',
			'agent.plazaTitle' => 'Assistenti IA',
			'agent.transparencyBanner' => 'Tutti i membri qui sono assistenti IA, chiaramente identificati. Nelle chat crittografate ci sono solo persone reali.',
			'agent.searchHint' => 'Cerca assistenti',
			'agent.emptyTitle' => 'Nessun assistente IA al momento. Torna più tardi.',
			'agent.searchEmpty' => 'Nessun assistente corrispondente',
			'agent.sendMessage' => 'Messaggio',
			'agent.badgeAi' => 'IA',
			'agent.badgeOfficial' => 'Ufficiale',
			'agent.badgeAiA11y' => 'Assistente IA',
			'agent.badgeOfficialA11y' => 'Account ufficiale',
			'agent.legacyBotGoPlaza' => 'Vai alla piazza degli assistenti IA',
			'agent.legacyBotMigrated' => 'L\'ingresso di questo bot è stato aggiornato: vai alla piazza degli assistenti IA per parlare con gli assistenti',
			'agentTask.title' => 'Attività IA',
			'agentTask.working' => 'In esecuzione',
			'agentTask.submitted' => 'Inviato',
			'agentTask.progress' => 'In corso',
			'agentTask.completed' => 'Completata',
			'agentTask.failed' => 'Non riuscita',
			'agentTask.cancelled' => 'Annullata',
			'agentTask.awaitingApproval' => 'In attesa di approvazione',
			'agentTask.approve' => 'Approva',
			'agentTask.reject' => 'Rifiuta',
			'appeal.title' => 'Sanzioni e ricorsi',
			'appeal.actionsSection' => 'Sanzioni su di me',
			'appeal.actionsEmpty' => 'Nessuna sanzione',
			'appeal.appealsSection' => 'I miei ricorsi',
			'appeal.appealsEmpty' => 'Nessun ricorso',
			'appeal.dialogTitle' => 'Presenta ricorso',
			'appeal.reasonPlaceholder' => 'Indica il motivo (obbligatorio)',
			'appeal.submit' => 'Invia',
			'appeal.submitFailed' => 'Invio non riuscito',
			'appeal.appealedTag' => 'Ricorso presentato',
			'appeal.appealableTag' => 'Ricorso possibile',
			'appeal.actionWarning' => 'Avvertimento',
			'appeal.actionGroupMute' => 'Silenzio di gruppo',
			'appeal.actionGroupKick' => 'Rimosso dal gruppo',
			'appeal.actionReject' => 'Contenuto respinto',
			'appeal.actionAccountRestrict' => 'Account limitato',
			'appeal.actionContentRemoval' => 'Contenuto rimosso',
			'appeal.statusPending' => 'In revisione',
			'appeal.statusAccepted' => 'Annullata',
			'appeal.statusRejected' => 'Confermata',
			'appeal.allClearTitle' => 'Tutto in ordine',
			'appeal.allClearSubtitle' => 'Nessuna azione nei tuoi confronti, nessun ricorso necessario.',
			'attachmentManager.allChannels' => 'Tutti i canali',
			'attachmentManager.allGroups' => 'Tutti i gruppi',
			'attachmentManager.allPeople' => 'Tutti gli autori del caricamento',
			'attachmentManager.cacheAction' => 'Svuota la cache temporanea',
			'attachmentManager.cacheConfirmBody' => 'Verrà svuotata la cache temporanea di download e anteprima. Cronologia chat, chiavi di cifratura e allegati aziendali nel cloud non verranno eliminati. Alcuni contenuti dovranno essere riscaricati alla prossima visualizzazione.',
			'attachmentManager.cacheConfirmTitle' => 'Svuotare la cache temporanea?',
			'attachmentManager.cacheFailed' => 'Svuotamento della cache non riuscito. Riprova più tardi',
			'attachmentManager.centerHint' => 'Cerca gli allegati di gruppi, canali e note face-to-face dell\'area di lavoro attuale che sei autorizzato a vedere.',
			'attachmentManager.clearFilters' => 'Azzera i filtri',
			'attachmentManager.clearFiltersAction' => 'Azzera i filtri',
			'attachmentManager.dateRange' => 'Periodo',
			'attachmentManager.emptyHint' => 'Prova a modificare parole chiave o filtri',
			'attachmentManager.emptyLocal' => 'Nessun allegato consultabile su questo dispositivo',
			'attachmentManager.emptySearch' => 'Nessun allegato corrispondente trovato',
			'attachmentManager.enterpriseBoundary' => 'Gli allegati contrassegnati «Conservazione aziendale» restano nel cloud aziendale e non vengono eliminati svuotando la cache del dispositivo o la cronologia chat. I diritti di visualizzazione restano quelli del gruppo, del canale o della nota face-to-face di origine.',
			'attachmentManager.enterpriseHint' => 'Scegli un gruppo dell\'area di lavoro attuale per vedere i file nel cloud.',
			'attachmentManager.enterpriseRetained' => 'Conservazione aziendale',
			'attachmentManager.enterpriseTitle' => 'Allegati aziendali',
			'attachmentManager.enterpriseUnmanaged' => 'Fuori conservazione',
			'attachmentManager.governanceAction' => 'Governance degli allegati',
			'attachmentManager.governanceExtendAction' => 'Estendi la conservazione',
			'attachmentManager.governanceExtendUntil' => 'Estendi fino al',
			'attachmentManager.governanceHoldAction' => 'Applica blocco legale',
			'attachmentManager.governanceHoldReason' => 'Motivo del blocco (max 200 caratteri)',
			'attachmentManager.governancePhysicalPending' => 'Un\'eliminazione approvata non significa che il file sia già rimosso; l\'avanzamento reale è visibile nello stato di pulizia.',
			'attachmentManager.governancePurgeAction' => 'Approva la pulizia',
			'attachmentManager.governancePurgeApproved' => 'Pulizia approvata',
			'attachmentManager.governancePurgeConfirm' => 'Approvare la pulizia di questo allegato? Dopo l\'approvazione lo stato di governance è irreversibile. La pulizia inizierà solo se saranno soddisfatte tutte le condizioni di protezione (riferimenti, caricamento, elaborazione).',
			'attachmentManager.governanceRefreshConflict' => 'La versione del record è cambiata. Aggiorna, verifica e invia di nuovo.',
			'attachmentManager.governanceReleaseHoldAction' => 'Revoca il blocco legale',
			'attachmentManager.groupSource' => 'Allegati di gruppo',
			'attachmentManager.loadFailed' => 'Caricamento degli allegati non riuscito. Riprova',
			'attachmentManager.loadMore' => 'Carica altri',
			'attachmentManager.localOnly' => 'Indice locale dei messaggi',
			'attachmentManager.moreFailed' => 'Impossibile caricare altri allegati. Riprova più tardi.',
			'attachmentManager.openSource' => 'Vedi il messaggio di origine',
			'attachmentManager.organizationCenterHint' => 'Cerca gli allegati dell\'azienda che sei autorizzato a vedere, incluse le note face-to-face non assegnate a un\'area di lavoro.',
			'attachmentManager.personSearch' => 'Nome, account o numero dell\'autore del caricamento',
			'attachmentManager.personalBoundary' => 'Visibile su questo dispositivo non significa salvato nel cloud. Svuotare la cache conserva l\'indice dei messaggi; dopo l\'eliminazione della cronologia chat nulla viene ripristinato automaticamente. I contenuti cifrati richiedono comunque chiavi disponibili.',
			'attachmentManager.personalHint' => 'Trova gli allegati in base alla cronologia chat locale. Tocca un file per tornare al messaggio di origine.',
			'attachmentManager.personalTitle' => 'Allegati sul dispositivo',
			'attachmentManager.resultCount' => ({required Object count}) => '${count} allegati in totale',
			'attachmentManager.retryAction' => 'Riprova',
			'attachmentManager.searchGroupsHint' => 'Cerca gruppi',
			'attachmentManager.searchHint' => 'Cerca nome allegato',
			'attachmentManager.selectChannelTitle' => 'Scegli canale',
			'attachmentManager.selectGroupTitle' => 'Scegli gruppo',
			'attachmentManager.sourceAll' => 'Tutte le origini',
			'attachmentManager.sourceChannels' => 'Canali',
			'attachmentManager.sourceGroups' => 'Gruppi',
			'attachmentManager.sourceTalkRecords' => 'Note face-to-face',
			'attachmentManager.storageHint' => 'Qui gestisci lo spazio del dispositivo; per cercare e vedere gli allegati usa gli allegati sul dispositivo.',
			'attachmentManager.talkRecordSourceHint' => 'Consulta le note face-to-face; riproduzione ed esportazione restano regolati dai diritti sulla nota.',
			'attachmentManager.title' => 'Allegati',
			'attachmentManager.unavailableSource' => 'La conversazione di origine non esiste più; impossibile aprire l\'allegato in sicurezza',
			'billing.title' => 'Abbonamenti',
			'billing.planPeriodMonthly' => 'Mensile',
			'billing.planPeriodYearly' => 'Annuale',
			'billing.subscribe' => 'Abbonati ora',
			'billing.currentPlan' => 'Piano attuale',
			'billing.noPlans' => 'Nessun piano ancora disponibile. A breve',
			'billing.loadFailed' => 'Caricamento non riuscito. Scorri per riprovare',
			'billing.retry' => 'Riprova',
			'billing.paySuccess' => 'Abbonamento riuscito',
			'billing.payFailed' => 'Pagamento non riuscito',
			'billing.payCancelled' => 'Pagamento annullato',
			'billing.payMethodTitle' => 'Scegli un metodo di pagamento',
			'billing.payMethodMock' => 'Pagamento di test (solo sviluppo)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'Questo metodo di pagamento sarà disponibile a breve',
			'billing.quotaUnlimited' => 'Illimitato',
			'channel.composeLeaveImagesLost' => 'Le immagini selezionate non verranno salvate. Uscire comunque?',
			'channel.title' => 'Canali',
			'channel.loading' => 'Caricamento...',
			'channel.subscribed' => 'Iscritto',
			'channel.managed' => 'Gestito',
			'channel.writeArticle' => 'Scrivi un post',
			'channel.discover' => 'Scopri',
			'channel.create' => 'Crea canale',
			'channel.creationRecoveryUnavailable' => 'Risultato della creazione sconosciuto, riprova più tardi',
			'channel.searchHint' => 'Cerca per nome o ID',
			'channel.noResults' => 'Nessun canale trovato',
			'channel.noRecommendedChannels' => 'Nessun canale consigliato Controlla più tardi',
			'channel.noSubscribedChannels' => 'Nessun canale sottoscritto Scopri altri canali',
			'channel.noManagedChannels' => 'Nessun canale gestito Crea un canale per iniziare',
			'channel.subscribers' => 'iscritti',
			'channel.subscribe' => 'Iscriviti',
			'channel.subscribeSuccess' => 'Iscritto con successo',
			'channel.subscribeFailed' => 'Iscrizione fallita',
			'channel.unsubscribe' => 'Disiscriviti',
			'channel.unsubscribeConfirm' => 'Disiscriviti',
			'channel.unsubscribeConfirmDesc' => 'Vuoi disiscriverti? Non riceverai più messaggi.',
			'channel.share' => 'Condividi',
			'channel.shareNotImplemented' => 'Funzione condivisione prossimamente',
			'channel.nameLabel' => 'Nome canale',
			'channel.nameHint' => 'Inserisci nome canale',
			'channel.nameRequired' => 'Nome canale obbligatorio',
			'channel.nameTooLong' => 'Il nome non può superare 50 caratteri',
			'channel.descriptionLabel' => 'Descrizione',
			'channel.descriptionHint' => 'Descrivi il tuo canale (opzionale)',
			'channel.customIdLabel' => 'ID personalizzato (opzionale)',
			'channel.customIdHint' => 'es: mio_canale',
			'channel.customIdHelper' => 'Permette ricerca per ID',
			'channel.customIdInvalid' => 'Solo lettere, numeri e underscore',
			'channel.customIdLength' => 'Deve essere 4-30 caratteri',
			'channel.typePublic' => 'Pubblico',
			'channel.typePrivate' => 'Privato',
			'channel.typePublicDesc' => 'Tutti possono trovare e iscriversi',
			'channel.typePrivateDesc' => 'Accessibile solo tramite link invito',
			'channel.createTips' => 'Dopo la creazione potrai inviare messaggi a tutti gli iscritti. Solo gli admin possono pubblicare.',
			'channel.today' => 'Oggi',
			'channel.yesterday' => 'Ieri',
			'channel.daysAgo' => 'giorni fa',
			'channel.messages' => 'Messaggi',
			'channel.views' => 'Visualizzazioni',
			'channel.editChannel' => 'Modifica canale',
			'channel.editChannelNotImplemented' => 'Modifica canale disponibile a breve',
			'channel.manageAdmins' => 'Gestisci amministratori',
			'channel.manageAdminsNotImplemented' => 'Gestione amministratori disponibile a breve',
			'channel.manageSubscribers' => 'Gestisci iscritti',
			'channel.manageSubscribersNotImplemented' => 'Gestione iscritti disponibile a breve',
			'channel.deleteChannel' => 'Elimina canale',
			'channel.deleteChannelConfirm' => 'Sei sicuro di voler eliminare questo canale? Questa azione è irreversibile.',
			'channel.deleteChannelNotImplemented' => 'Eliminazione canale disponibile a breve',
			'channel.channelDeleted' => 'Canale eliminato',
			'channel.deleteChannelFailed' => 'Eliminazione canale fallita',
			'channel.writeMessage' => 'Scrivi un messaggio...',
			'channel.publishFailed' => 'Pubblicazione fallita',
			'channel.pinMessage' => 'Fissa messaggio',
			'channel.unpinMessage' => 'Rimuovi fissaggio',
			'channel.pinMessageNotImplemented' => 'Funzione fissaggio disponibile a breve',
			'channel.unpinMessageNotImplemented' => 'Rimozione fissaggio disponibile a breve',
			'channel.messagePinned' => 'Messaggio fissato',
			'channel.messageUnpinned' => 'Fissaggio rimosso',
			'channel.deleteMessage' => 'Elimina messaggio',
			'channel.deleteMessageConfirm' => 'Sei sicuro di voler eliminare questo messaggio?',
			'channel.messageDeleted' => 'Messaggio eliminato',
			'channel.addAdmin' => 'Aggiungi amministratore',
			'channel.addAdminSuccess' => 'Amministratore aggiunto con successo',
			'channel.addAdminFailed' => 'Impossibile aggiungere amministratore',
			'channel.removeAdmin' => 'Rimuovi amministratore',
			'channel.removeAdminConfirm' => 'Sei sicuro di voler rimuovere questo amministratore?',
			'channel.removeAdminSuccess' => 'Amministratore rimosso',
			'channel.removeAdminFailed' => 'Impossibile rimuovere amministratore',
			'channel.changeRole' => 'Cambia ruolo',
			'channel.updateRoleSuccess' => 'Ruolo aggiornato con successo',
			'channel.updateRoleFailed' => 'Impossibile aggiornare ruolo',
			'channel.selectFromContacts' => 'Dai contatti',
			'channel.searchContactsHint' => 'Cerca nickname o account',
			'channel.noContactsToAdd' => 'Tutti gli amici sono già amministratori',
			'channel.selectRole' => 'Scegli ruolo',
			'channel.noAdmins' => 'Nessun amministratore',
			'channel.roleCreator' => 'Creatore',
			'channel.roleAdmin' => 'Amministratore',
			'channel.roleAdminDesc' => 'Gestisci il canale',
			'channel.roleEditor' => 'Editore',
			'channel.roleEditorDesc' => 'Pubblica messaggi',
			'channel.searchSubscribers' => 'Cerca iscritti',
			'channel.subscriberSearchHint' => 'Cerca per nome o ID',
			'channel.noSearchResults' => 'Nessun iscritto trovato',
			'channel.noSubscribers' => 'Nessun iscritto',
			'channel.removeSubscriber' => 'Rimuovi iscritto',
			'channel.removeSubscriberConfirm' => 'Sei sicuro di voler rimuovere questo iscritto?',
			'channel.removeSubscriberSuccess' => 'Iscritto rimosso',
			'channel.removeSubscriberFailed' => 'Impossibile rimuovere iscritto',
			'channel.subscribedAt' => 'Iscritto il',
			'channel.viewProfile' => 'Vedi profilo',
			'channel.inviteFromContacts' => 'Invita amici',
			'channel.inviteSearchHint' => 'Cerca nickname o account',
			'channel.noContactsToInvite' => 'Tutti gli amici già invitati o iscritti',
			'channel.inviteSuccess' => 'Invito inviato',
			'channel.inviteFailed' => 'Invito fallito',
			'channel.updateSuccess' => 'Canale aggiornato con successo',
			'channel.updateFailed' => 'Impossibile aggiornare canale',
			'channel.typeCannotChange' => 'Non può essere modificato dopo la creazione',
			'channel.stats' => 'Statistiche',
			'channel.shareToChat' => 'Invia a un amico',
			'channel.qrcode' => 'Codice QR del canale',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'Codice QR valido per ${days} giorni (fino al ${date})',
			'channel.defaultName' => 'Canale senza nome',
			'channel.noMessagesManaged' => 'Il canale non ha ancora pubblicato contenuti',
			'channel.noMessagesManagedDesc' => 'In quanto proprietario del canale, puoi pubblicare il primo contenuto qui sotto',
			'channel.noMessagesVisitor' => 'Iscriviti per vedere i contenuti del canale',
			'channel.noMessagesVisitorDesc' => 'I contenuti del canale saranno disponibili dopo l\'iscrizione',
			'channel.noMessagesSubscribed' => 'Il canale non ha ancora pubblicato contenuti',
			'channel.noMessagesSubscribedDesc' => 'Iscrizione completata! Attendi i nuovi contenuti dell\'autore',
			'channel.continueEditing' => 'Continua a modificare',
			'channel.publishFirstContent' => 'Pubblica il primo contenuto',
			'channel.noSubscribersDesc' => 'Nessun iscritto, condividi il canale con i tuoi amici',
			'channel.emoji' => 'Emoji',
			'channel.justNow' => 'Proprio ora',
			'channel.minutesAgo' => 'min fa',
			'channel.hoursAgo' => 'ore fa',
			'channel.weeksAgo' => 'settimane fa',
			'channel.visibilityLabel' => 'Visibilità',
			'channel.accessTypeLabel' => 'Prezzo',
			'channel.accessTypeFree' => 'Gratuito',
			'channel.accessTypePaid' => 'A pagamento',
			'channel.typePublicPaidDesc' => 'Chiunque può scoprire il canale e abbonarsi dopo l\'acquisto',
			'channel.typePrivatePaidDesc' => 'Solo gli utenti invitati possono accedere all\'acquisto e abbonarsi dopo il pagamento',
			'channel.addImage' => 'Aggiungi immagine',
			'channel.allCategories' => 'Tutte',
			'channel.articleBodyHint' => 'Scrivi qualcosa… sono supportati grassetto, corsivo, titoli, elenchi e altri formati',
			'channel.cancelOrder' => 'Annulla ordine',
			'channel.cancelOrderConfirmMessage' => 'Vuoi davvero annullare questo ordine in attesa di pagamento? Dopo l\'annullamento non sarà più possibile pagare.',
			'channel.cancelOrderConfirmTitle' => 'Conferma annullamento ordine',
			'channel.cancelOrderSuccess' => 'Ordine annullato',
			'channel.channelNotFound' => 'Canale inesistente',
			'channel.comment' => 'Commento',
			'channel.commentDeleteNoPermission' => 'Non hai il permesso di eliminare questo commento',
			'channel.commentFailed' => 'Commento non riuscito',
			'channel.coverLabel' => 'Copertina',
			'channel.coverSet' => 'Impostata come copertina',
			'channel.deleteComment' => 'Elimina commento',
			'channel.deleteCommentConfirm' => 'Vuoi eliminare questo commento?',
			'channel.formatBold' => 'Grassetto',
			'channel.formatHeading' => 'Titolo',
			'channel.formatItalic' => 'Corsivo',
			'channel.formatLink' => 'Link',
			'channel.formatList' => 'Elenco',
			'channel.formatQuote' => 'Citazione',
			'channel.formatStrikethrough' => 'Barrato',
			'channel.like' => 'Mi piace',
			'channel.linkTextPlaceholder' => 'Testo del link',
			'channel.myOrders' => 'I miei ordini',
			'channel.noComments' => 'Nessun commento per ora',
			'channel.noOrders' => 'Nessun ordine registrato per ora',
			'channel.orderAmount' => 'Importo',
			'channel.orderChannel' => 'Canale',
			'channel.orderContinuePay' => 'Continua il pagamento',
			'channel.orderCreatedAt' => 'Data dell\'ordine',
			'channel.orderDetail' => 'Dettagli ordine',
			'channel.orderNo' => 'N. ordine',
			'channel.orderPaidAt' => 'Data del pagamento',
			'channel.orderPaymentMethod' => 'Metodo di pagamento',
			'channel.orderStatusCancelled' => 'Annullato',
			'channel.orderStatusExpired' => 'Scaduto',
			'channel.paywallUnavailable' => 'Funzioni a pagamento non disponibili',
			'channel.paywallUnavailableHint' => 'I contenuti a pagamento di questo canale non sono ancora disponibili. Riprova più tardi.',
			'channel.orderStatusLabel' => 'Stato',
			'channel.orderStatusPaid' => 'Pagato',
			'channel.orderStatusPending' => 'In attesa di pagamento',
			'channel.orderStatusRefunded' => 'Rimborsato',
			'channel.orderStatusRefunding' => 'Rimborso in corso',
			'channel.orderSubscriptionPeriod' => 'Periodo di iscrizione',
			'channel.orderValidUntil' => 'Valido fino al',
			'channel.payAlipay' => 'Alipay',
			'channel.payWallet' => 'Saldo del portafoglio',
			'channel.payWechat' => 'WeChat Pay',
			'channel.preview' => 'Anteprima',
			'channel.publish' => 'Pubblica',
			'channel.readFull' => 'Leggi tutto',
			'channel.refundApply' => 'Richiedi rimborso',
			'channel.refundConfirmMessage' => 'Vuoi richiedere il rimborso di questo ordine? Dopo il rimborso l\'iscrizione verrà annullata.',
			'channel.refundConfirmTitle' => 'Conferma rimborso',
			'channel.refundSuccess' => 'Richiesta di rimborso inviata',
			'channel.reply' => 'Rispondi',
			'channel.replyTo' => 'Risposta a',
			'channel.sortNewest' => 'Più recenti',
			'channel.sortPopular' => 'Popolari',
			'channel.titleOptional' => 'Titolo (opzionale)',
			'channel.writeComment' => 'Scrivi un commento...',
			'channel.info' => 'Info canale',
			'channel.settings' => 'Impostazioni canale',
			'channel.inviteAdmins' => 'Invita amministratori',
			'channel.shareToMyStatus' => 'Condividi al mio stato',
			'channel.creator' => 'Creatore',
			'channel.admin' => 'Amministratore',
			'channel.editor' => 'Editore',
			'channel.privacyTitle' => 'Canali pubblici e privacy',
			'channel.privacyDesc' => 'Chiunque può trovare e seguire questo canale. Il tuo numero di telefono resta completamente nascosto agli altri iscritti e agli amministratori.',
			'channel.aboutThisChannel' => 'Info su questo canale',
			'channel.changePhoto' => 'Modifica foto',
			'channel.addPhoto' => 'Aggiungi foto',
			'channel.addDescription' => 'Aggiungi descrizione',
			'channel.channelCreated' => ({required Object name}) => 'Canale "${name}" creato',
			'channel.startGrowing' => ({required Object name}) => 'Fai crescere "${name}"',
			'channel.shareInviteText' => ({required Object name, required Object url}) => 'Venite a seguire il mio canale "${name}": ${url}',
			'channel.discussion' => 'Discussione',
			'channel.joinDiscussion' => 'Partecipa alla discussione',
			'channel.discussionIneligible' => 'Iscriviti a questo canale per unirti al suo gruppo di discussione',
			'channel.essence' => 'In evidenza',
			'channel.allPosts' => 'Tutti i post',
			'channel.editPostTags' => 'Modifica tag',
			'channel.linkTitle' => 'Link del canale',
			'channel.copyLink' => 'Copia link',
			'channel.shareLink' => 'Condividi link',
			'channel.linkAccessHint' => 'Il link apre il canale. Accesso e iscrizione restano soggetti alle autorizzazioni del canale. I canali aziendali sono riservati ai membri autorizzati.',
			'channel.personalChannelLabel' => 'Canale personale',
			'channel.enterpriseChannelLabel' => 'Canale aziendale interno',
			'channel.subscribePending' => 'Iscrizione riuscita; aggiornamento in corso',
			'channel.subscribeRefresh' => 'Aggiorna iscrizione',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '${count} nuovi aggiornamenti',
			'channel.editLeaveUnsaved' => 'Le modifiche non sono salvate. Scartarle e uscire?',
			'channel.avatarNotUploaded' => 'La foto del profilo non è stata caricata. Riprova o ripristinala prima di salvare.',
			'channel.restoreAvatar' => 'Ripristina foto',
			'chat.bankCard' => 'Carta bancaria',
			'chat.receivePayment' => 'Ricevi & Paga',
			'chat.alreadyMember' => 'Già membro',
			'chat.awaitingReply' => 'In attesa di risposta',
			'chat.businessCard' => 'Biglietto da visita',
			'chat.busyTryAgainLater' => 'L\'altra parte è occupata, riprova più tardi',
			'chat.later' => 'Più tardi',
			'chat.peerIsTyping' => ({required Object name}) => '${name} sta scrivendo...',
			'chat.chatHoldDownTalk' => 'Tieni premuto per parlare',
			'chat.chatMessage' => 'Messaggio della chat',
			'chat.chatSettingMute' => 'Non disturbare',
			'chat.chatSettingMuted' => 'Non disturbare attivato',
			'chat.chatSettingUnmuted' => 'Non disturbare disattivato',
			'chat.chatStatusSending' => 'Invio in corso',
			'chat.chatStatusSent' => 'Inviato',
			'chat.chatStatusDelivered' => 'Consegnato',
			'chat.chatStatusSeen' => 'Visualizzato',
			'chat.createGroupF2f' => 'Crea gruppo faccia a faccia',
			'chat.displayProfile' => 'Mostra il tuo profilo',
			'chat.file' => 'File',
			'chat.unknownFile' => 'File sconosciuto',
			'chat.fileSize' => 'Dimensione file',
			'chat.forward' => 'Inoltra',
			'chat.forwardTo' => 'Inoltra a',
			'chat.forwardToFriend' => 'Inoltra ad amico',
			'chat.forwardedToChats' => ({required Object count}) => 'Inoltrato a ${count} chat',
			'chat.batchForwardTargetLimit' => ({required Object max}) => 'Seleziona al massimo ${max} chat',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => 'Inoltro ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => 'Inoltro completato: ${success} riusciti, ${failed} falliti',
			'chat.batchForwardRetryFailed' => 'Riprova solo i falliti',
			'chat.batchForwardLimitMessages' => ({required Object max}) => 'Inoltra al massimo ${max} messaggi',
			'chat.bundleTitle' => 'Cronologia chat',
			'chat.bundlePreview' => ({required Object count}) => '[Cronologia] ${count} messaggi',
			'chat.great' => 'Eccellente',
			'chat.groupFile' => 'File del gruppo',
			'chat.groupFileImagePreview' => 'Anteprima immagine',
			'chat.groupFileVideoPreview' => 'Anteprima video',
			'chat.groupFileAudioPreview' => 'Anteprima audio',
			'chat.groupFileMediaPause' => 'Pausa',
			'chat.groupFileMediaPlay' => 'Riproduci',
			'chat.groupFileUrlMissing' => 'Indirizzo file mancante, apertura impossibile',
			'chat.groupFileUrlInvalid' => 'Indirizzo file non valido',
			'chat.groupFilePreview' => 'Anteprima file',
			'chat.groupFileUnnamed' => 'File senza nome',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => '${category}: nessun file',
			'chat.groupFileEmpty' => 'Nessun file di gruppo',
			'chat.groupFileCategoryDoc' => 'Documento',
			'chat.groupFileCategoryImage' => 'Immagine',
			'chat.groupFileCategoryVideo' => 'Video',
			'chat.groupFileCategoryAudio' => 'Audio',
			'chat.groupFileCategoryOther' => 'Altro',
			'chat.groupChat' => 'Chat di gruppo',
			'chat.image' => 'Immagine',
			'chat.imageMessage' => '[Immagine]',
			'chat.initiateChat' => 'Avvia una chat di gruppo',
			'chat.exportMyData' => 'Esporta i miei dati',
			'chat.exportDataDesc' => 'Esporta info, contatti e cronologia chat',
			'chat.customMessage' => 'Messaggio personalizzato',
			'chat.card' => 'Biglietto da visita',
			'chat.messageWasWithdrawn' => 'Ha revocato un messaggio',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param} ha revocato un messaggio',
			'chat.offline' => 'Offline',
			'chat.online' => 'Online',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param} esiste già',
			'chat.pin' => 'Fissa',
			'chat.pinned' => 'Fissata',
			'chat.rating' => 'Valutazione',
			'chat.readAgreeParam' => ({required Object param}) => 'Ho letto e accetto ${param}',
			'chat.remindMeLater' => 'Ricordamelo dopo',
			'chat.quickReplyManage' => 'Gestisci risposte rapide',
			'chat.quickReplyEmpty' => 'Nessuna risposta rapida. Tocca in basso a destra per aggiungere',
			'chat.quickReplyDuplicate' => 'Contenuto già esistente',
			'chat.quickReplyMaxReached' => ({required Object max}) => 'Max. ${max} risposte',
			'chat.quickReplyHint' => 'Inserisci contenuto...',
			'chat.muteMember' => 'Silenzia il membro',
			'chat.unmuteMember' => 'Rimuovi il silenzio',
			'chat.muted' => 'Silenziato',
			'chat.mutedFor' => ({required Object label}) => 'Silenziato: ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} min',
			'chat.muteUnitHours' => ({required Object count}) => '${count} h',
			'chat.muteUnitDays' => ({required Object count}) => '${count} gg',
			'chat.youAreMuted' => 'Sei stato silenziato',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'Sei silenziato, ancora ${minutes} min.',
			'chat.repliedAt' => 'Risposto il',
			'chat.reply' => 'Rispondi',
			'chat.resendCode' => 'Invia di nuovo codice',
			'chat.revoke' => 'Revoca',
			'chat.scanQrCodeBusinessCard' => 'Scansiona scheda codice QR',
			'chat.scanQrEntry' => 'Scansiona codice QR',
			'chat.privateChat' => 'Chat privata',
			'chat.sendFriendRequest' => 'Invia richiesta amicizia',
			'chat.sendMsgRejected' => 'Messaggio inviato ma rifiutato dall\'altra parte.',
			'chat.sendMessage' => 'Invia messaggio',
			'chat.sendTo' => 'Invia a',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => 'Invio in corso...',
			'chat.socialProfile' => 'Profilo social',
			'chat.sureOpenTheFile' => 'Sei sicuro di voler aprire il file?',
			'chat.titleMessage' => 'Messaggi',
			'chat.unpin' => 'Rimuovi fissaggio',
			'chat.userData' => 'Dati utente',
			'chat.video' => 'Video',
			'chat.videoMessage' => '[Video]',
			'chat.viewAttachments' => 'Visualizza allegati',
			'chat.viewLargeImage' => 'Vedi ingrandito',
			'chat.voice' => 'Voce',
			'chat.voiceMessage' => 'Messaggio vocale',
			'chat.youWithdrewAMessage' => 'Hai revocato un messaggio',
			'chat.formatCheck' => 'Controllo formato',
			'chat.featureRequest' => 'Richiesta funzionalità',
			'chat.chatResend' => 'Invia di nuovo',
			'chat.profileExportProfile' => 'Esporta profilo',
			'chat.momentsSend' => 'Invia',
			'chat.loginExpiredMessage' => 'Sessione scaduta, accedi di nuovo',
			'chat.customImage' => 'Immagine personalizzata',
			'chat.burnAfterReading' => 'Distruggi dopo la lettura',
			'chat.goodReadability' => 'Buona leggibilità',
			'chat.profileCompleteness' => 'Completezza profilo',
			'chat.tagStatistics' => 'Statistiche tag',
			'chat.unsupportedMessageType' => 'Tipo di messaggio non supportato',
			'chat.passwordMismatch' => 'Le password non corrispondono',
			'chat.pleaseTryAgainLater' => 'Riprova più tardi',
			'chat.historyUnavailable' => 'Cronologia messaggi temporaneamente non disponibile',
			'chat.historyUnavailableHint' => 'L\'archivio cronologico sul server è disabilitato o non disponibile. Tocca Riprova per risincronizzare',
			'chat.momentsRecordVideo' => 'Registra video',
			'chat.momentsVisibilityPrivate' => 'Privato',
			'chat.momentsMediaTooManyImages' => 'Massimo 9 immagini',
			'chat.momentsMediaTooManyVideos' => 'Massimo 1 video',
			'chat.momentsMediaMixedImageAndVideo' => 'Immagini e video non insieme',
			'chat.momentsReplyPrefix' => 'Rispondi @',
			'chat.momentsReplySeparator' => '：',
			'chat.momentsReplyingTo' => 'Risposta a @{name}',
			'chat.sendNewMessage' => 'Invia nuovo messaggio',
			'chat.markRead' => 'Segna come letto',
			'chat.markUnread' => 'Segna come non letto',
			'chat.manualPendingBadge' => 'In sospeso',
			'chat.cancelManualPending' => 'Annulla in sospeso',
			'chat.manualPendingOff' => 'Non in sospeso',
			'chat.manualPendingConflict' => ({required Object param}) => 'Stato attuale del server: ${param}',
			'chat.pleaseEnterSignature' => 'Inserisci la tua firma',
			'chat.exportProfile' => 'Esporta profilo',
			'chat.setSignature' => 'Imposta firma',
			'chat.setAvatar' => 'Imposta avatar',
			'chat.fastForward' => ({required Object seconds}) => 'Avanti veloce ${seconds} secondi',
			'chat.messageId' => 'ID messaggio',
			'chat.chatType' => 'Tipo di chat',
			'chat.deletingMessage' => 'Eliminazione in corso...',
			'chat.deletingLocalMessage' => 'Eliminazione messaggio locale in corso...',
			'chat.quickReplyReceived' => 'Ricevuto',
			'chat.quickReplyThanks' => 'Grazie',
			'chat.quickReplyWait' => 'Attendi',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} gruppi',
			'chat.groupAlbumCreateTitle' => 'Crea album di gruppo',
			'chat.groupAlbumCreated' => 'Album creato',
			'chat.profileCompleted' => 'Profilo completo !',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% completo',
			'chat.createdAtLabel' => ({required Object time}) => 'Creato: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => 'Scade: ${time}',
			'chat.myReceivedTab' => 'Ricevuti',
			'chat.orderStatusLabel' => ({required Object status}) => 'Stato: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => 'Creato: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => 'Pagato: ${time}',
			'chat.orderStatusPending' => 'Da pagare',
			'chat.orderStatusPaid' => 'Pagato',
			'chat.orderStatusRefunded' => 'Rimborsato',
			'chat.orderStatusExpired' => 'Scaduto',
			'chat.defaultFileName' => 'File',
			'chat.fileUrlInvalid' => 'Link file non valido',
			'chat.e2eeStatusAvailable' => 'Disponibile',
			'chat.e2eeGenerateNewKey' => 'Genera nuova chiave',
			'chat.e2eeGenerateNewKeyDesc' => 'Crea una nuova coppia di chiavi E2EE (messaggi precedenti indecifrabili)',
			'chat.e2eeActivated' => 'Attivo',
			'chat.e2eeCreatedAtLabel' => 'Creato il',
			'chat.e2eeGeneratingKey' => 'Generazione chiave, attendi...',
			'chat.e2eeNewKeyGenerated' => 'Nuova coppia di chiavi E2EE creata !',
			'chat.webFeatureMultiDevice' => 'Multi-dispositivo',
			'chat.webFeatureMultiDeviceDesc' => 'Passa da mobile a PC, sincronizzazione in tempo reale',
			'chat.webFeatureE2EE' => 'E2EE',
			'chat.webFeatureE2EEDesc' => 'Tutti i messaggi cifrati end-to-end per la privacy',
			'chat.webFeatureFileTransfer' => 'Trasferimento file',
			'chat.webFeatureFileTransferDesc' => 'Trascina i file, tutti i formati',
			'chat.webQRStatusWaiting' => 'Apri ImBoy > Messaggi > Scansiona in alto a destra',
			'chat.webQRStatusScanned' => 'Sul mobile, tocca « Accedi »',
			'chat.webQRStatusVerifying' => 'Verifica...',
			'chat.webQRStatusExpired' => 'Aggiorna e scansiona di nuovo',
			'chat.e2eeErrInvalidFormat' => 'Formato messaggio non valido, cifratura fallita',
			'chat.e2eeRecreatingKey' => 'Ricreazione chiave...',
			'chat.e2eeKeyRecreated' => 'Chiave ricreata',
			'chat.e2eeRecoveryNewDeviceTitle' => 'Nuovo dispositivo rilevato',
			'chat.e2eeRecoveryNewDeviceBody' => 'Per proteggere i messaggi, su questo dispositivo è stata generata una nuova chiave di crittografia end-to-end.\nI messaggi precedenti sono stati crittografati con la chiave del vecchio dispositivo e saranno visibili solo dopo il ripristino della chiave. Puoi ripristinarla tramite "Importa backup locale".',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'Messaggio indecifrabile',
			'chat.e2eeRecoveryDecryptFailedBody' => 'Questo messaggio è cifrato con la chiave di un altro dispositivo.\n\nSe hai cambiato dispositivo o reinstallato l\'app, ripristina la chiave per leggere i vecchi messaggi.',
			'chat.e2eeRecoveryLater' => 'Più tardi',
			'chat.e2eeRecoveryGoRecover' => 'Ripristina',
			'chat.e2eeRecoveryBannerText' => 'Rilevati vecchi messaggi cifrati. Ripristina la chiave per visualizzarli. Tocca per ripristinare.',
			'chat.liveRoomCreateTitle' => 'Crea live',
			'chat.liveRoomCreating' => 'Creazione...',
			'chat.liveRoomWatch' => 'Guarda',
			'chat.switchToVoiceInput' => 'Passa all\'input vocale',
			'chat.switchToKeyboardInput' => 'Passa all\'input da tastiera',
			'chat.extraItems' => 'Extra',
			'chat.messageInputHint' => 'Scrivi un messaggio...',
			'chat.invalidMessageType' => '[Messaggio non supportato]',
			'chat.alipayLoginInterrupted' => 'Il flusso di accesso Alipay è stato interrotto dal sistema, riprova',
			'chat.burnReadBadge' => 'Dopo lettura',
			'chat.convertToText' => 'Converti in testo',
			'chat.releaseConvertToText' => 'Rilascia per convertire in testo',
			'chat.voiceReleaseCancel' => 'Rilascia per annullare',
			'chat.voiceReleaseCancelSend' => 'Rilascia per annullare l\'invio',
			'chat.voiceSlideHint' => 'Scorri su per annullare / convertire in testo',
			'chat.encryptedMessagePlaceholder' => '[Messaggio crittografato]',
			'chat.e2eeDecryptStoreUnavailable' => 'L\'archivio crittografato è temporaneamente inaccessibile, impossibile decifrare questo messaggio. Riavvia l\'app e riprova',
			'chat.invalidMessagePlaceholder' => '[Messaggio non valido]',
			'chat.videoCallPlaceholder' => '[Videochiamata]',
			'chat.voiceCallPlaceholder' => '[Chiamata vocale]',
			'chat.notFriendCannotSend' => 'Non amici, invio impossibile',
			'chat.inbox.filterDirect' => 'Privati',
			'chat.inbox.searchHint' => 'Cerca nomi o ultimi messaggi',
			'chat.inbox.searchHistory' => 'Cerca nella cronologia dei messaggi',
			'chat.inbox.unreadEmpty' => 'Nessun messaggio non letto o in sospeso',
			'chat.inbox.emptyFilter' => 'Nessuna conversazione in questa categoria',
			'chat.inbox.clearFilters' => 'Mostra tutti i messaggi',
			'chat.inbox.channelLoadFailed' => 'Impossibile caricare i messaggi dei canali',
			'chat.inbox.notificationSettings' => 'Impostazioni notifiche',
			'chat.inbox.channelOnly' => 'Mostra solo in Canali',
			'chat.inbox.channelOnlyDescription' => 'Iscrizione e notifiche restano attive. Puoi ripristinare la visualizzazione in Messaggi dalla pagina Canali.',
			'chat.inbox.restoreToInbox' => 'Mostra in Messaggi',
			'chat.inbox.actionFailed' => 'Operazione non riuscita. Riprova.',
			'chat.inbox.undo' => 'Annulla',
			'chat.inbox.openChannels' => 'Apri Canali',
			'chat.inbox.channelEmptyDescription' => 'Aggiorna le iscrizioni o ripristina i canali nascosti dalla pagina Canali.',
			'chat.multiSelect' => 'Seleziona',
			'chat.multiSelectCount' => ({required Object count}) => '${count} selezionati',
			'chat.multiSelectLimit' => ({required Object count}) => 'Puoi selezionare al massimo ${count} messaggi',
			'chat.multiSelectUnavailable' => 'Questo messaggio non può essere selezionato',
			'chat.multiSelectCancel' => 'Annulla',
			'chat.multiSelectDeselectAll' => 'Deseleziona tutto',
			'chat.multiSelectForwardEach' => 'Inoltra separatamente',
			'chat.multiSelectForwardBundle' => 'Inoltra insieme',
			'chat.multiSelectExport' => 'Esporta',
			'chat.exportE2eeConfirmTitle' => 'Esporta conversazione crittografata',
			'chat.exportE2eeConfirmBody' => 'Il contenuto esportato uscirà dall\'ambiente crittografato. Chiunque ottenga il file potrà leggerlo.',
			'chat.exportConfirmOk' => 'Esporta comunque',
			'chat.exportConfirmCancel' => 'Annulla',
			'chat.exportShared' => 'Condiviso',
			'chat.exportFailed' => 'Esportazione non riuscita',
			'chat.exportNothingToExport' => 'Nessun messaggio da esportare',
			'chat.exportPlaceholderImage' => '[Immagine]',
			'chat.exportPlaceholderVoice' => '[Messaggio vocale]',
			'chat.exportPlaceholderVideo' => '[Video]',
			'chat.exportPlaceholderFile' => '[File]',
			'chat.exportPlaceholderLocation' => '[Posizione]',
			'chat.exportPlaceholderExpression' => '[Sticker]',
			'chat.exportPlaceholderMessage' => '[Messaggio]',
			'chat.exportLabelConversation' => 'Conversazione',
			'chat.exportLabelExportedAt' => 'Esportato il',
			'chat.exportLabelCount' => 'Numero',
			'chat.exportHtmlTitle' => 'Cronologia chat IMBoy',
			'chat.exportHtmlLang' => 'it-IT',
			'chat.unknownSender' => 'Mittente sconosciuto',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds} s',
			'chat.bundleInvalidOrEmpty' => 'Cronologia non valida o vuota',
			'chat.bundleForwardedBy' => ({required Object name}) => 'Inoltrato da ${name}',
			'chat.retrySubmitted' => 'Nuovo invio richiesto. In attesa di conferma.',
			'chat.retryAwaitingConfirmation' => 'Invio non ancora confermato. Non inviare di nuovo.',
			'chat.chatStatusOutcomeUnknown' => 'Tentativo rifiutato; consegna da verificare',
			'chat.e2eeMsgBeforeDevice' => 'Questo messaggio è stato inviato prima dell\'aggiunta di questo dispositivo e non può essere mostrato su di esso',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'Il messaggio è stato cifrato senza questo dispositivo (es. cronologia precedente al cambio) e non può essere decifrato qui; i nuovi messaggi inviati e ricevuti su questo dispositivo non sono interessati',
			'common.about' => 'Informazioni',
			'common.aboutApp' => 'Informazioni sull\'app',
			'common.accept' => 'Accetta',
			'common.acceptFriendRequest' => 'Approva la richiesta di amicizia',
			'common.addFriend' => 'Aggiungi amico',
			'common.dataNotFound' => 'I dati di questa pagina non esistono o sono scaduti',
			'common.smallChange' => 'Spiccioli',
			'common.addTag' => 'Aggiungi tag',
			'common.addToContacts' => 'Aggiungi ai contatti',
			'common.addToDenylist' => 'Aggiungi alla lista bloccati',
			'common.added' => 'Aggiunto',
			'common.addedToDenylistTips' => 'Aggiunto alla lista bloccati, non riceverai più messaggi da questo utente',
			'common.all' => 'Tutto',
			'common.allTime' => 'Sempre',
			'common.allTypes' => 'Tutti i tipi',
			'common.allowSearchMe' => 'Consenti di cercarmi',
			'common.allowedBeSearched' => 'Amici recentemente registrati e che consentono di essere trovati',
			'common.appSizeTips' => 'Include file necessari per l\'esecuzione dell\'APP, inclusi file APK, output del compilatore ottimizzato e librerie native decompresso.',
			'common.applyAddFriend' => 'Richiedi amicizia',
			'common.awaitingVerification' => 'In attesa di verifica',
			'common.buttonAccomplish' => 'Completa',
			'common.buttonAdd' => 'Aggiungi',
			'common.buttonBack' => 'Indietro',
			'common.bindMobileAndEmailTips' => 'Collega numero di telefono ed email per rendere il tuo account più sicuro',
			'common.bindNow' => 'Collega ora',
			'common.buttonCancel' => 'Annulla',
			'common.buttonCreate' => 'Crea',
			'common.phoneInputHint' => 'Numero di telefono',
			'common.buttonMore' => 'Altro',
			'common.buttonRefresh' => 'Aggiorna',
			'common.buttonClose' => 'Chiudi',
			'common.buttonConfirm' => 'Conferma',
			'common.buttonContinue' => 'Continua',
			'common.buttonGotIt' => 'Ho capito',
			'common.buttonCopy' => 'Copia',
			'common.buttonDelete' => 'Elimina',
			'common.buttonLogout' => 'Disconnetti',
			'common.buttonOk' => 'OK',
			'common.buttonRetry' => 'Riprova',
			'common.buttonSave' => 'Salva',
			'common.buttonSelectFromAlbum' => 'Seleziona dalla galleria',
			'common.buttonSend' => 'Invia',
			'common.buttonTakingPictures' => 'Scatta foto',
			'common.cacheTips' => 'La cache è dati temporanei generati durante l\'uso dell\'APP, pulire la cache non influirà sull\'utilizzo normale.',
			'common.callDuration' => 'Durata della chiamata',
			'common.callEnded' => 'Chiamata terminata',
			'common.calling' => 'In chiamata',
			'common.returnToCall' => 'Torna alla chiamata in corso',
			'common.callInProgressHint' => 'Una chiamata è già in corso',
			'common.networkUnstable' => 'Rete instabile',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => 'Operazione riuscita',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'Reimposta',
			'common.clear' => 'Cancella',
			'common.saveTag' => ({required Object count}) => 'Salva tag (${count})',
			'common.cancelLogoutBody' => 'Questo account è nel periodo di riflessione per la disattivazione. Se l\'accesso ha successo, verrà considerato come terminazione del processo di disattivazione. Per continuare la disattivazione, non accedere a IMBoy entro 15 giorni dalla presentazione della richiesta di disattivazione.',
			'common.cancelLogoutTitle' => 'Terminare il processo di disattivazione?',
			'common.cancelled' => 'Annullato',
			'common.chatSettingBackground' => 'Sfondo della chat',
			'common.chatSettingPinnedSuccess' => 'Chat fissata in cima',
			'common.chatSettingUnpinnedSuccess' => 'Fissaggio della chat rimosso',
			'common.chatSettings' => 'Impostazioni della chat',
			'common.chatStatusFailed' => 'Non riuscito',
			'common.chatErrorInDenylist' => 'Sei nella loro lista nera',
			'common.checkForUpdates' => 'Controlla aggiornamenti',
			'common.clearAll' => 'Cancella tutto',
			'common.clearChatRecord' => 'Cancella cronologia della chat',
			'common.complaintSuccess' => 'Segnalazione inviata',
			'common.complaintFailed' => 'Segnalazione fallita. Riprova più tardi.',
			'common.confirmDeleteChatRecord' => 'Sei sicuro di voler eliminare la cronologia della chat?',
			'common.confirmRecoverSuccess' => 'Password modificata con successo.',
			'common.contactSetting' => 'Impostazioni contatti',
			'common.contactTags' => 'Tag contatti',
			'common.contactInfoNotSynced' => 'Contatti non sincronizzati',
			'common.continueDownloading' => 'Continua download',
			'common.copy' => 'Copia',
			'common.createGroupF2fConfirmTips' => 'Questi amici entreranno anche nella chat di gruppo',
			'common.createGroupF2fTips' => 'Inserisci gli stessi quattro numeri con gli amici vicini per entrare nella stessa chat di gruppo',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => 'Dopo l\'eliminazione non può essere recuperato, sei sicuro di voler eliminare questa raccolta?',
			'common.deleteContact' => 'Elimina contatto',
			'common.deleteForEveryone' => 'Elimina messaggio per tutti',
			'common.deleteForMe' => 'Elimina il mio messaggio',
			'common.deleteTagTips' => 'Dopo l\'eliminazione del tag, i contatti nel tag non verranno eliminati',
			'common.deleteThisDevice' => 'Elimina questo dispositivo',
			'common.deleteThisDeviceTips' => 'Dopo l\'eliminazione, la prossima volta che accedi su questo dispositivo sarà richiesta la verifica di sicurezza.',
			'common.denylistNoteDesc' => 'Gli utenti bloccati non possono inviarti messaggi né visualizzare i tuoi momenti. Tocca l\'utente per visualizzare i dettagli.',
			'common.denylistNoteTitle' => 'Spiegazione lista bloccati',
			'common.details' => 'Dettagli',
			'common.deviceDetails' => 'Dettagli dispositivo',
			'common.downloaded' => 'Scaricato',
			'common.edit' => 'Modifica',
			'common.editTag' => 'Modifica tag',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} è vuoto',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} non è valido',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => 'La lunghezza di ${param} deve essere compresa tra ${min} e ${max}',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => 'Password errata',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} è obbligatorio',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'Feedback',
			'common.feedbackContentRequired' => 'Il contenuto del feedback non può essere vuoto',
			'common.feedbackDetails' => 'Dettagli feedback',
			'common.feedbackSuccessMsg' => 'Abbiamo ricevuto il tuo feedback, lo gestiremo il prima possibile!',
			'common.followSystemTips' => 'Dopo l\'attivazione, seguirà il sistema per attivare o disattivare la modalità scura',
			'common.themeBrowserLocalOnly' => 'Le impostazioni del tema vengono salvate solo in questo browser e non sono sincronizzate con gli altri dispositivi.',
			'common.genderUpdateFailed' => 'Impostazione genere non riuscita, riprova',
			'common.groupAnnouncement' => 'Annuncio gruppo',
			'common.groupFileUploadSuccess' => 'File caricato',
			'common.groupFileUploadFailed' => 'Caricamento fallito. Riprova più tardi.',
			'common.groupFileUploadRetry' => ({required Object name}) => 'Riprova il caricamento di «${name}»',
			'common.groupFileDeleteSuccess' => 'File eliminato',
			'common.groupFileDeleteFailed' => 'Eliminazione fallita. Riprova più tardi.',
			'common.groupFileUploadTooltip' => 'Carica file',
			'common.groupFileSearch' => 'Cerca nei file',
			'common.groupFileReadFailed' => 'Lettura del file fallita. Riprova.',
			'common.groupFileDeleteTitle' => 'Elimina file',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'Eliminare il file « ${name} » ?',
			'common.groupFileImageLoadFailed' => 'Caricamento immagine fallito',
			'common.groupFileOpenFailed' => 'Impossibile aprire il link del file',
			'common.groupFileCategoryAll' => 'Tutto',
			'common.groupFileSearchEmpty' => 'Nessun file corrispondente',
			'common.groupFileAudioLoadFailed' => 'Caricamento audio fallito',
			'common.groupFileAudioLoading' => 'Caricamento audio...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'Questo codice QR è valido per ${days} giorni (prima di ${date}), verrà aggiornato rientrando',
			'common.helpDocument' => 'Documento di aiuto',
			'common.incomingCall' => ({required Object param}) => 'Chiamata in arrivo da ${param}',
			'common.installNow' => 'Installa ora',
			'common.iosAppIdUnknown' => ({required Object param}) => 'Non disponibile su AppStore o AppID [${param}] inesistente',
			'common.koKr' => 'Coreano (Corea)',
			'common.languageSetting' => 'Impostazioni lingua',
			'common.lastActiveTips' => 'Quando il dispositivo è in uno stato sicuro, estenderà automaticamente il tempo di accesso per mantenere la ricezione tempestiva dei messaggi degli amici, aggiornando così l\'orario attività recente.',
			'common.lastSeenJustNow' => 'Appena online',
			'common.lastSeenLongTimeAgo' => 'Online molto tempo fa',
			'common.lastSeenMonthsAgo' => ({required Object param}) => 'Online ${param} mesi fa',
			'common.loadError' => 'Caricamento non riuscito, riprova',
			'common.loadMore' => 'Carica altro',
			'common.loading' => 'Caricamento in corso',
			'common.locationMessage' => 'Messaggio posizione',
			'common.loginDeviceManagementTips' => 'Il tuo account ha effettuato l\'accesso sui seguenti dispositivi, puoi eliminare i dispositivi, dopo l\'eliminazione sarà richiesta la verifica di sicurezza quando accedi su quel dispositivo.',
			'common.logoutFailed' => 'Disconnessione fallita',
			'common.messageCall' => 'Invia messaggio',
			'common.messageContent' => 'Contenuto messaggio',
			'common.messageRevoked' => 'Messaggio revocato',
			'common.quoteMessageNotAvailable' => 'Il messaggio citato non è disponibile',
			'common.quoteMessageUnavailable' => 'Il messaggio citato potrebbe essere scaduto o non essere nella cronologia accessibile. Riprova o contatta il mittente.',
			'common.quoteMessageAuthorizationUnavailable' => 'Al momento non è possibile verificare l’accesso a questo messaggio precedente. Riprova più tardi o contatta l’amministratore della conversazione.',
			'common.quoteMessageExpired' => 'Il messaggio citato è scaduto e non può essere ripristinato. Chiedi al mittente di confermarne il contenuto.',
			'common.quoteMessageForbidden' => 'Non hai accesso a questo messaggio citato. Contatta l’amministratore della conversazione per verificare le autorizzazioni.',
			'common.quoteMessageLoadFailed' => 'Impossibile caricare il messaggio citato. Controlla la connessione e tocca di nuovo per riprovare.',
			'common.quoteMessageUndecryptable' => 'Questo dispositivo non può decifrare il messaggio citato. Riprova o chiedi al mittente di inviarlo di nuovo.',
			'common.microphone' => 'Microfono',
			'common.microphonePermissionNotObtained' => 'Permesso microfono non ottenuto',
			'common.moreInfo' => 'Più informazioni',
			'common.nearbyPeopleTips' => 'Scambia contatti con persone nelle vicinanze, fai nuove amicizie',
			'common.needContinueWorkHard' => 'Devi continuare a lavorare sodo',
			'common.networkErrorWithAction' => ({required Object param}) => '${param} non riuscito, controlla la connessione di rete',
			'common.networkException' => 'Eccezione di rete',
			'common.errorNetwork' => 'Errore di rete',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'Rete non disponibile. Attiva la connessione per visualizzare i dati.',
			'common.newVersionDetected' => 'Nuova versione rilevata',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => 'Nuova versione rilevata ${param}',
			'common.nextStep' => 'Prossimo passo',
			'common.nicknameEmojiOnlyError' => 'Il nickname non può contenere solo emoji',
			'common.nicknameEmptyError' => 'Il nickname non può essere vuoto',
			'common.nicknameLengthError' => 'La lunghezza del nickname dovrebbe essere compresa tra 2-24 caratteri',
			'common.nicknameSensitiveWordError' => 'Il nickname contiene parole sensibili, inseriscine un altro',
			'common.nicknameUpdateFailed' => 'Modifica nickname non riuscita, riprova',
			'common.nicknameWhitespaceError' => 'Il nickname non può contenere solo spazi bianchi',
			'common.noAvatar' => 'Nessun avatar',
			'common.noBarcodeFound' => 'Codice a barre non trovato!',
			'common.noContacts' => 'Nessun contatto',
			'common.noConversationMessages' => 'Nessun messaggio di conversazione',
			'common.noData' => 'Nessun dato',
			'common.noMembersInCurrentTag' => 'Nessun membro nel tag corrente',
			'common.noNewFriends' => 'Nessun nuovo amico',
			'common.noPermission' => 'Nessun permesso',
			'common.noReply' => 'Nessuna risposta',
			'common.noUpdateDescription' => 'Nessuna descrizione aggiornamento',
			'common.notAuthorizedLatLong' => 'Non hai ancora autorizzato l\'ottenimento di latitudine e longitudine',
			'common.notLoggedIn' => 'Non connesso',
			'common.notBad' => 'Non male',
			'common.notBound' => 'Non collegato',
			'common.notFilled' => 'Non compilato',
			'common.notInstallAnyMapApp' => 'Non hai installato nessuna app mappe',
			'common.notReceiveCoeQ' => 'Non hai ricevuto il codice di verifica?',
			'common.notSet' => 'Non impostato',
			'common.notTurnedLocationService' => 'Non hai ancora attivato il servizio di localizzazione',
			'common.nowNewVersion' => 'Nessuna nuova versione rilevata',
			'common.offlineNotification' => 'Notifica offline',
			'common.operationFailedAgainLater' => 'Operazione non riuscita, riprova più tardi',
			'common.pauseDownloading' => 'Metti in pausa download',
			'common.peerNoResponse' => 'L\'altra parte non risponde...',
			'common.permissionAcquisitionFailed' => 'Ottenimento permesso non riuscito',
			'common.personalCard' => 'Scheda personale',
			'common.personalInformation' => 'Informazioni personali',
			'common.pinCodeFillTips' => 'Compila tutte le caselle',
			'common.profileSettings' => 'Impostazioni profilo',
			'common.reEdit' => 'Modifica di nuovo',
			'common.regionSearchHint' => 'Cerca per nome regione',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => 'Selezionato: ${region} (livello ${level}). Puoi completare ora o continuare a scendere di livello.',
			'common.releaseFingerCancelSending' => 'Rilascia il dito per annullare l\'invio',
			'common.removeContactFromTag' => 'Rimuovi contatto dal tag',
			'common.removeMember' => 'Rimuovi membro',
			'common.atMentionYouTag' => '[@te] ',
			'common.atMentionLeftMember' => '@membro uscito',
			'common.muteNotifications' => 'Notifiche silenziate',
			'common.muteNotificationsHint' => 'Nessuna notifica, ma i messaggi non letti restano visibili nella lista',
			'common.revokeExpired' => 'Più di 2 minuti, revoca impossibile',
			'common.quickReplyAddTitle' => 'Aggiungi risposta rapida',
			'common.quickReplyEditTitle' => 'Modifica risposta rapida',
			'common.removeAdmin' => 'Rimuovi amministratore',
			'common.setAdminConfirm' => 'Impostare questo membro come amministratore?',
			'common.removeAdminConfirm' => 'Rimuovere il ruolo di amministratore a questo membro?',
			'common.unmuteMemberConfirm' => 'Rimuovere il silenzio a questo membro?',
			'common.kickMemberConfirm' => 'Rimuovere questo membro dal gruppo?',
			'common.setAdminSuccess' => 'Amministratore impostato',
			'common.setAdminFailed' => 'Impossibile impostare l\'amministratore',
			'common.removeAdminSuccess' => 'Amministratore rimosso',
			'common.removeAdminFailed' => 'Impossibile rimuovere l\'amministratore',
			'common.muteMemberSuccess' => 'Membro silenziato',
			'common.muteMemberFailed' => 'Impossibile silenziare il membro',
			'common.unmuteMemberSuccess' => 'Silenzio rimosso',
			'common.unmuteMemberFailed' => 'Impossibile rimuovere il silenzio',
			'common.kickMemberSuccess' => 'Membro rimosso',
			'common.kickMemberFailed' => 'Impossibile rimuovere il membro',
			'common.notMuted' => 'Non silenziato',
			'common.muteDuration' => 'Durata del silenzio',
			'common.muteDuration1hour' => '1 ora',
			'common.muteDuration1day' => '1 giorno',
			'common.muteDuration7days' => '7 giorni',
			'common.muteDuration5min' => '5 min',
			'common.muteDuration10min' => '10 min',
			'common.muteDuration30min' => '30 min',
			'common.muteDuration30days' => '30 gg',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} s',
			'common.throttleWarning' => 'Troppe azioni. Riprova più tardi.',
			'common.throttleRetryAfter' => ({required Object seconds}) => 'Troppe azioni. Riprova tra ${seconds} s.',
			'common.mutedCannotSend' => 'Impossibile inviare durante il mutismo',
			'common.resetFilters' => 'Reimposta filtri',
			'common.saveQrCode' => 'Salva codice QR',
			'common.saveSuccess' => 'Salvato con successo',
			'common.scanQrcodeAddFriend' => 'Scansiona il codice QR sopra per aggiungermi come amico',
			'common.search' => 'Cerca',
			'common.searchScope' => 'Ambito di ricerca',
			'common.searchAll' => 'Tutti i messaggi',
			'common.searchChatContent' => 'Cerca contenuto della chat',
			'common.searchChatRecord' => 'Cerca cronologia della chat',
			'common.searchError' => 'Errore ricerca',
			'common.searchHint' => 'Inserisci parole chiave per cercare messaggi',
			'common.searchHistory' => 'Cronologia ricerca',
			'common.searchLocation' => 'Cerca posizione',
			'common.searchMessagesHint' => 'Cerca nella chat',
			'common.searchNoFound' => 'Risultato ricerca vuoto :(',
			'common.searchNoResults' => 'Nessun risultato ricerca',
			'common.noSearchHistory' => 'Nessuna cronologia ricerca',
			'common.searchResults' => 'Risultati ricerca',
			'common.selectAll' => 'Seleziona tutto',
			'common.selectContacts' => 'Seleziona contatti',
			'common.selectedRegion' => 'Regione selezionata',
			'common.sendMsgNotFriendTips' => 'L\'altra parte ha attivato la verifica amicizia, non sei ancora suo/lei amico/a. Invia prima la richiesta di verifica amicizia, solo dopo che l\'altra parte ha approvato potrai chattare.',
			'common.share' => 'Condividi',
			'common.slideUpCancelSending' => 'Scorri verso l\'alto per annullare l\'invio',
			'common.storagePermissionNotObtained' => 'Permesso storage non ottenuto',
			'common.submittedAt' => 'Inviato il',
			'common.sureDeleteData' => 'Confermi l\'eliminazione? Dopo l\'eliminazione non può essere recuperato.',
			'common.sureDeleteGroupChatRecord' => 'Sei sicuro di voler eliminare la cronologia della chat del gruppo?',
			'common.switchEnvironment' => 'Cambia ambiente',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n, one: '${n} giorno fa', other: '${n} giorni fa', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n, one: '${n} ora fa', other: '${n} ore fa', ), 
			'common.timeJustNow' => 'Proprio ora',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('it'))(n, one: '${n} minuto fa', other: '${n} minuti fa', ), 
			'common.tipConnectDesc' => 'Nessuna rete',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => 'Elimina il contatto "${param}", contemporaneamente elimina la cronologia chat con questo contatto',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'Occupa ${param1}% dello spazio del dispositivo (${param2})',
			'common.tipDraft' => 'Bozza',
			'common.tipFailed' => 'Operazione non riuscita!',
			'common.tipSuccess' => 'Operazione riuscita!',
			'common.tipTips' => 'Suggerimenti',
			'common.titleContact' => 'Contatti',
			'common.today' => 'Oggi',
			'common.unknown' => 'Sconosciuto',
			'common.unknownMessage' => 'Messaggio sconosciuto',
			'common.updateLog' => 'Registro aggiornamenti',
			'common.updateNow' => 'Aggiorna ora',
			'common.uploading' => 'Caricamento in corso',
			'common.uploadSuccess' => 'Caricato',
			'common.uploadFailed' => 'Caricamento non riuscito',
			'common.userDataTips' => 'Include file necessari per l\'esecuzione dell\'APP e tutti i dati registrati come messaggi chat, relazioni amicizia ecc.',
			'common.userDisabledOrDeleted' => 'Utente disabilitato o eliminato',
			'common.userNotExist' => 'L\'utente non esiste',
			'common.version' => 'Versione',
			'common.videoCall' => 'Videochiamata',
			'common.viewAllGroupMember' => 'Vedi tutti i membri del gruppo',
			'common.voiceCall' => 'Chiamata vocale',
			'common.groupCall' => 'Chiamata di gruppo',
			'common.callDisconnected' => 'Chiamata disconnessa',
			'common.connecting' => 'Connessione…',
			'common.voiceInputNotImplemented' => 'Funzione input vocale non ancora implementata',
			'common.waitingDownload' => 'In attesa di download',
			'common.waitingPeerAccept' => 'In attesa che l\'altra parte accetti l\'invito...',
			'common.warning' => 'Avviso:',
			'common.webpageLoading' => 'Caricamento pagina web...',
			'common.yesterday' => 'Ieri',
			'common.confirmRemoveFromDenylist' => 'Sei sicuro di voler rimuovere questo utente dalla lista bloccati?',
			'common.buttonRemove' => 'Rimuovi',
			'common.removedFromDenylist' => 'Rimosso dalla lista bloccati',
			'common.newEmailAddress' => 'Nuovo indirizzo email',
			'common.emailAddress' => 'Indirizzo email',
			'common.enterEmailAddress' => 'Inserisci indirizzo email',
			'common.getVerificationCode' => 'Ottieni codice di verifica',
			'common.confirmChange' => 'Conferma modifica',
			'common.verificationCodeSentToEmail' => 'Il codice di verifica sarà inviato a questa email, completa la verifica entro il periodo di validità',
			'common.verificationCodeSentToMobile' => 'Il codice di verifica sarà inviato a questo numero di telefono, completa la verifica entro il periodo di validità',
			'common.sendFailed' => 'Invio non riuscito',
			'common.forceOffline' => 'Disconnetti',
			'common.forceDeviceOffline' => 'Metti questo dispositivo offline',
			'common.forceDeviceOfflineConfirm' => 'Verrà inviato un comando offline a questo dispositivo, confermi di continuare?',
			'common.confirmForceOffline' => 'Conferma offline',
			'common.forceOfflineCommandSent' => 'Comando offline inviato',
			'common.feedbackSlogan' => 'I tuoi suggerimenti sono la nostra forza trainante per migliorare',
			'common.newFeedback' => 'Nuovo feedback',
			'common.feedbackHistory' => 'Cronologia feedback',
			'common.confirmDelete' => 'Conferma eliminazione',
			'common.verificationCode' => 'Codice di verifica',
			'common.feedbackContent' => 'Contenuto feedback',
			'common.officialReply' => 'Risposta ufficiale',
			'common.setPasswordSecurityTips' => 'Per migliorare la sicurezza dell\'account e impedire l\'impossibilità di accedere a causa dell\'impossibilità di ottenere il codice di verifica, impostare la password di accesso.',
			'common.locationHidden' => 'La tua posizione è stata nascosta',
			'common.locationVisible' => 'La tua posizione è stata mostrata',
			'common.noNearbyPeople' => 'Nessuna persona nelle vicinanze',
			'common.clickSearchButtonToFind' => 'Tocca il pulsante ricerca sopra per trovare persone nelle vicinanze',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => 'Funzionalità in sviluppo...',
			'common.addedToDenylist' => 'Aggiunto alla lista bloccati',
			'common.groupAnnouncementPublish' => 'Pubblica annuncio',
			'common.pleaseEnterAnnouncementContent' => 'Inserisci contenuto annuncio',
			'common.selectExpirationDateOptional' => 'Seleziona data di scadenza (opzionale)',
			'common.groupAnnouncementDeleteConfirm' => 'Sei sicuro di voler eliminare questo annuncio?',
			'common.groupAnnouncementDelete' => 'Elimina',
			'common.groupAnnouncementLoadFailed' => 'Caricamento annuncio fallito. Riprova più tardi.',
			'common.groupAnnouncementPublishFailed' => 'Pubblicazione annuncio fallita',
			'common.groupAnnouncementPublishSuccess' => 'Annuncio pubblicato',
			'common.groupAnnouncementDeleteFailed' => 'Eliminazione annuncio fallita',
			'common.groupAnnouncementDeleteSuccess' => 'Annuncio eliminato',
			'common.privacyClearChatHistory' => 'Cancella cronologia delle chat',
			'common.privacyClearChatHistoryConfirm' => 'Sei sicuro di voler cancellare tutta la cronologia delle chat? Questa azione non può essere annullata.',
			'common.privacyLogoutAccountConfirm' => 'Sei sicuro di voler disattivare l\'account? Questa azione eliminerà permanentemente il tuo account e tutti i dati e non può essere annullata.',
			'common.privacySettings' => 'Impostazioni privacy',
			'common.searchSettings' => 'Impostazioni ricerca',
			'common.allowSearchByAccount' => 'Consenti ricerca per account',
			'common.allowSearchByAccountDesc' => 'Altri utenti possono trovarti tramite il tuo account',
			'common.allowAddByPhone' => 'Consenti aggiunta per numero di telefono',
			'common.allowAddByPhoneDesc' => 'Altri utenti possono aggiungerti come amico tramite il tuo numero di telefono',
			'common.allowAddByQR' => 'Consenti aggiunta per codice QR',
			'common.allowAddByQRDesc' => 'Altri utenti possono aggiungerti come amico scansionando il tuo codice QR',
			'common.statusSettings' => 'Impostazioni stato',
			'common.showOnlineStatus' => 'Mostra stato online',
			'common.showOnlineStatusDesc' => 'Se disattivato, gli amici non possono vedere il tuo stato online o l\'ultimo accesso; la consegna dei messaggi non è influenzata',
			'common.allowNearbyVisible' => 'Visibile alle persone nelle vicinanze',
			'common.dataSettings' => 'Impostazioni dati',
			'common.clearChatRecords' => 'Cancella cronologia delle chat',
			'common.clearChatRecordsDesc' => 'Cancella tutta la cronologia delle chat, questa azione non può essere annullata',
			'common.deleteAccountAction' => 'Disattiva account',
			'common.deleteAccountActionDesc' => 'Elimina permanentemente l\'account e tutti i dati, questa azione non può essere annullata',
			'common.chatHistoryCleared' => 'Cronologia delle chat cancellata',
			'common.chatDeleteMessage' => 'Elimina messaggio',
			'common.chatCopy' => 'Copia',
			'common.chatSaveImage' => 'Salva immagine',
			'common.chatDeleteLocalOnly' => 'Elimina solo localmente',
			'common.chatDeleteFailed' => 'Eliminazione non riuscita',
			'common.chatNetworkErrorDeleteLocal' => 'Connessione di rete non riuscita, eliminare solo il messaggio locale?',
			'common.chatDeleteConfirm' => 'Sei sicuro di voler eliminare questo messaggio? Questa azione non può essere annullata.',
			'common.chatDeleteOnlyLocal' => 'Elimina solo per te, ancora visibile agli altri',
			'common.chatDeleteAll' => 'Elimina per tutti, non può essere annullato',
			'common.chatInitFailed' => 'Inizializzazione chat non riuscita',
			'common.cameraShootFailed' => 'Foto non riuscita',
			'common.cameraCapture' => 'Fotocamera',
			'common.cameraModePhoto' => 'Foto',
			'common.cameraModeVideo' => 'Video',
			'common.cameraRetake' => 'Riprova',
			'common.cameraUse' => 'Usa',
			'common.cameraNoDevice' => 'Nessuna fotocamera disponibile',
			'common.avatarEditAvatar' => 'Modifica avatar',
			'common.backgroundUseCustomColor' => 'Usa colore personalizzato',
			'common.backgroundOnlySolidColor' => 'Applicabile solo per sfondi a colori solidi',
			'common.backgroundSelectColor' => 'Seleziona colore',
			'common.profileShareProfile' => 'Condividi profilo',
			'common.tagClearAllConfirm' => 'Sei sicuro di voler cancellare tutti i tag?',
			'common.tagClearAll' => 'Conferma cancellazione',
			'common.audioPlayFailed' => 'Riproduzione non riuscita',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'Sei stato disconnesso forzatamente dal dispositivo [${device}]',
			'common.loadingTagDataFailed' => 'Caricamento dati tag non riuscito',
			'common.pleaseEnterContent' => 'Inserisci contenuto',
			'common.comingSoon' => 'Prossimamente',
			'common.backgroundTransparency' => 'Trasparenza sfondo',
			'common.defaultBackground' => 'Sfondo predefinito',
			'common.solidColorBackground' => 'Sfondo a colori solidi',
			'common.selectImageFailed' => 'Selezione immagine non riuscita',
			'common.locationSelectNotImplemented' => 'Funzione di selezione posizione non ancora implementata',
			'common.selectLocationFailed' => 'Selezione posizione non riuscita',
			'common.sendCardNotImplemented' => 'Funzione di invio scheda non ancora implementata',
			'common.voiceSendFailed' => 'Invio vocale non riuscito',
			'common.featureNotImplemented' => 'Funzionalità non ancora implementata',
			'common.sendCollectionNotImplemented' => 'Funzione di invio raccolta non ancora implementata',
			'common.fileOpenNotImplemented' => 'Funzione di apertura file non ancora implementata',
			'common.fileShareNotImplemented' => 'Funzione di condivisione file non ancora implementata',
			'common.retrySuccess' => 'Ritentativo riuscito',
			'common.deleteSuccess' => 'Eliminazione riuscita',
			'common.localDeleteSuccess' => 'Eliminazione locale riuscita',
			'common.localDeleteFailed' => 'Eliminazione locale non riuscita',
			'common.revokeSuccess' => 'Revocato con successo',
			'common.editContentCannotBeEmpty' => 'Il contenuto della modifica non può essere vuoto',
			'common.editSuccess' => 'Modificato con successo',
			'common.enabled' => 'Attivato',
			'common.disabled' => 'Disattivato',
			'common.fontSizeSettingUpdated' => 'Impostazione dimensione font aggiornata',
			'common.fontSizeSetting' => 'Impostazione dimensione font',
			'common.fontTooSmallMayAffect' => 'Il font è troppo piccolo e potrebbe influire sulla lettura',
			'common.dragSliderAdjustFontSize' => 'Trascina il cursore per regolare la dimensione del font',
			'common.personalInfo' => 'Informazioni personali',
			'common.nicknameNotSet' => 'Nickname non impostato',
			'common.basicInfo' => 'Informazioni base',
			'common.contactInfo' => 'Informazioni contatto',
			'common.editTags' => 'Modifica tag',
			'common.quickActions' => 'Azioni rapide',
			'common.noNewFriendRequests' => 'Nessuna nuova richiesta di amicizia per ora',
			'common.pleaseEnterVerificationMessage' => 'Inserisci messaggio di verifica',
			'common.unknownRegion' => 'Regione sconosciuta',
			'common.noCommonGroups' => 'Nessun gruppo in comune',
			'common.noMoreInfo' => 'Nessun\'altra informazione',
			'common.verificationMessage' => 'Messaggio di verifica',
			'common.burnEnabledMessage' => ({required Object duration}) => 'Dopo l\'attivazione: I messaggi verranno distrutti automaticamente ${duration} dopo essere stati letti',
			'common.burnDisabledMessage' => 'Dopo la disattivazione: I messaggi non verranno distrutti automaticamente',
			'common.noGroupAnnouncement' => 'Nessun annuncio di gruppo',
			'common.featureComingSoon' => 'Funzionalità prossimamente',
			'common.understood' => 'Capito',
			'common.noProblem' => 'Nessun problema',
			'common.onMyWay' => 'Sto arrivando',
			'common.operationOptions' => 'Opzioni operazione',
			'common.copyTextContent' => 'Copia contenuto testo',
			'common.shareWithOtherFriends' => 'Condividi con altri amici',
			'common.addTagsToFavorites' => 'Aggiungi tag ai preferiti',
			'common.addRemarkToFavorites' => 'Aggiungi nota ai preferiti',
			'common.deleteThisCollection' => 'Elimina questa raccolta',
			'common.changeSuccess' => 'Modificato con successo',
			'common.lengthOk' => 'Lunghezza OK',
			'common.confirmNewPassword' => 'Conferma nuova password',
			'common.validationPassed' => 'Convalida superata',
			'common.momentsContentHint' => 'Scrivi qualcosa...',
			'common.momentsAddMedia' => 'Aggiungi media',
			'common.momentsAllowUidsLabel' => 'UID visibili (separati da virgola)',
			'common.momentsNoData' => 'Nessun momento',
			'common.momentsDeleteConfirm' => 'Eliminare questo momento ?',
			'common.momentsDeleteCommentConfirm' => 'Eliminare questo commento ?',
			'common.momentsNotFound' => 'Momento inesistente o accesso negato',
			'common.momentsContentOrMediaRequired' => 'Inserisci contenuto o un media',
			'common.momentsPublishFailed' => 'Pubblicazione fallita',
			'common.momentsAllowComment' => 'Consenti commenti',
			'common.momentsNoComments' => 'Nessun commento',
			'common.momentsCommentFailed' => 'Commento fallito. Riprova più tardi.',
			'common.momentsDeleteFailed' => 'Eliminazione fallita. Riprova più tardi.',
			'common.momentsReportSubmitted' => 'Segnalazione inviata',
			'common.momentsReportFailed' => 'Segnalazione fallita. Riprova più tardi.',
			'common.momentReportReasonSpam' => 'Spam o pubblicità',
			'common.momentReportReasonHarassment' => 'Molestie',
			'common.momentReportReasonPorn' => 'Pornografia',
			'common.momentReportReasonFraud' => 'Frode o truffa',
			'common.momentReportReasonInfringement' => 'Violazione del copyright',
			'common.momentReportReasonOther' => 'Altro',
			'common.momentReportReasonPrompt' => 'Seleziona un motivo',
			'common.momentsLoadMoreComments' => 'Carica altri commenti',
			'common.momentsUploadFailed' => 'Caricamento media fallito. Riprova più tardi.',
			'common.saveFailed' => 'Salvataggio non riuscito',
			'common.confirm' => 'Conferma',
			'common.success' => 'Successo',
			'common.personalDisplay' => 'Visualizzazione personale',
			'common.personalSignature' => 'Firma personale',
			'common.personalBackground' => 'Sfondo personale',
			'common.expression' => 'Emoji',
			'common.extendedInfo' => 'Info estese',
			'common.profession' => 'Professione',
			'common.shareFailed' => 'Condivisione non riuscita',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => 'Profilo esportato in formato ${param} e copiato negli appunti',
			'common.setRegion' => 'Imposta regione',
			'common.deleteOperationAbnormal' => 'Operazione di eliminazione non riuscita, riprova',
			'common.revoking' => 'Revoca in corso...',
			'common.editing' => 'Modifica in corso...',
			'common.messageIdCannotBeEmpty' => 'L\'ID del messaggio è vuoto, impossibile eseguire l\'operazione',
			'common.startRevokeMessageFlow' => 'Avvio flusso revoca messaggio',
			'common.revokeMessageTracking' => 'Tracciamento revoca messaggio',
			'common.useNewActionMechanism' => 'Uso nuovo meccanismo azione',
			'common.revokeMessageSendResult' => 'Risultato invio revoca messaggio',
			'common.revokeRequestSendComplete' => 'Invio richiesta revoca completato',
			'common.revokeFailed' => 'Revoca non riuscita',
			'common.revokeMessageException' => 'Eccezione revoca messaggio',
			'common.revokeOperationAbnormal' => 'Operazione di revoca anomala',
			'common.startEditMessageFlow' => 'Avvio flusso modifica messaggio',
			'common.editMessageTracking' => 'Tracciamento modifica messaggio',
			'common.newContent' => 'Nuovo contenuto',
			'common.editMessageSendResult' => 'Risultato invio modifica messaggio',
			'common.editRequestSendComplete' => 'Invio richiesta modifica completato',
			'common.editFailed' => 'Modifica non riuscita',
			'common.editMessageException' => 'Eccezione modifica messaggio',
			'common.editOperationAbnormal' => 'Operazione di modifica anomala',
			'common.error' => 'Errore',
			'common.cannotOpenWebpage' => 'Impossibile aprire la pagina web',
			'common.selectImageFailedWithError' => 'Selezione immagine non riuscita',
			'common.reactionAdded' => 'Reazione aggiunta',
			'common.reactionCancelled' => 'Reazione cancellata',
			'common.retryFailedPleaseCheckNetwork' => 'Nuovo tentativo fallito, controlla la connessione di rete',
			'common.retryAbnormal' => 'Ritentativo anomalo',
			'common.deleteFailedPleaseTryAgain' => 'Eliminazione non riuscita, riprova',
			'common.deleteFailedPleaseCheckNetwork' => 'Eliminazione non riuscita, controlla la connessione di rete',
			'common.seconds' => 'secondi',
			'common.settingFailedPleaseTryAgain' => 'Impostazione non riuscita, riprova',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => 'Eliminazione parziale riuscita: ${success} riusciti, ${fail} non riusciti',
			'common.recordingCancelled' => 'Registrazione cancellata',
			'common.pullOfflineMessagesFailed' => 'Recupero messaggi offline non riuscito',
			'common.pullOfflineMessagesAbnormal' => 'Recupero messaggi offline anomalo',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'Richiesta di logout non riuscita, controlla la connessione di rete',
			'common.permissionOnlySupportAndroidAndIos' => 'Il permesso supporta solo Android e iOS',
			'common.retryingSend' => 'Ritentativo invio in corso...',
			'common.quickReplyOk' => 'OK',
			'common.quickReplyOkThanks' => 'OK, grazie',
			'common.noDetailedInfo' => 'Questo utente non ha impostato la firma personale e altre informazioni dettagliate',
			'common.noNewRegisteredUsers' => 'Nessun nuovo utente registrato al momento Riprova più tardi',
			'common.newRegisteredUsersTip' => 'Gli utenti registrati di recente sono mostrati qui, puoi aggiungerli come amici',
			'common.notificationFriendRequest' => 'Richiesta di amicizia',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} vuole aggiungerti come amico',
			'common.notificationGroupInvite' => 'Invito di gruppo',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} ti invita a unirti al gruppo ${groupName}',
			'common.youRevokedMessage' => 'Hai revocato un messaggio',
			'common.otherRevokedMessage' => 'L\'altra parte ha revocato un messaggio',
			'common.networkFailureTryAgain' => 'Errore di rete, riprova!',
			'common.networkNotAvailable' => 'Rete attualmente non disponibile.',
			'common.pleaseCheckNetworkConnection' => 'Controlla la tua connessione di rete.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => 'Nessun preferito per ora. Vai a salvare qualche messaggio interessante!',
			'common.fontPreviewText' => 'Questo è il testo del corpo. Puoi vedere qui l\'effetto di diverse dimensioni del font.',
			'common.smaller' => 'Più piccolo',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => 'Attuale: ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => 'Valido fino al: ${time}',
			'common.groupAlbumCreateFailed' => 'Creazione fallita. Riprova più tardi.',
			'common.groupAlbumDeleteTitle' => 'Elimina album',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'Eliminare l\'album « ${name} » ?',
			'common.groupAlbumDeleted' => 'Album eliminato',
			'common.groupAlbumDeleteFailed' => 'Eliminazione fallita. Riprova più tardi.',
			'common.groupAlbumRenameFailed' => 'Modifica fallita. Riprova più tardi.',
			'common.groupAlbumUploadTooltip' => 'Carica immagine',
			'common.groupAlbumDeleteTooltip' => 'Elimina album',
			'common.groupAlbumNoAlbum' => 'Nessun album di gruppo',
			'common.groupAlbumPhotoReadFailed' => 'Lettura immagine fallita. Riprova.',
			'common.groupAlbumPhotoUploaded' => 'Immagine caricata',
			'common.groupAlbumPhotoUploadFailed' => 'Caricamento fallito. Riprova più tardi.',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => 'Riprova ${count} foto non caricate',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '${success} caricate, ${fail} non riuscite',
			'common.groupAlbumCreateTooltip' => 'Crea album',
			'common.groupAlbumPhotoBatchDeleteTitle' => 'Elimina immagini',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => 'Eliminare le ${count} immagini selezionate ?',
			'common.groupAlbumPhotoDeleteFailed' => 'Eliminazione fallita. Riprova più tardi.',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => '${count} immagini eliminate',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => '${success} eliminate, ${fail} fallite',
			'common.groupAlbumPhotoDeleteTitle' => 'Elimina immagine',
			'common.groupAlbumPhotoDeleteConfirm' => 'Eliminare questa immagine ?',
			'common.groupAlbumPhotoDeleted' => 'Immagine eliminata',
			'common.groupAlbumPhotoBatchDeleteTooltip' => 'Elimina',
			'common.groupAlbumPhotoExitSelection' => 'Esci dalla selezione',
			'common.groupAlbumPhotoOpenFailed' => 'Impossibile aprire il link dell\'immagine',
			'common.groupAlbumPhotoNotFound' => 'Immagine inesistente o eliminata',
			'common.groupAlbumPhotoOpenExternal' => 'Apri nell’app',
			'common.groupAlbumPhotoCoverUpdated' => 'Copertina album impostata',
			'common.groupAlbumPhotoCoverFailed' => 'Impostazione copertina fallita. Riprova più tardi.',
			'common.groupAlbumPhotoNext' => 'Successivo',
			'common.groupAlbumPhotoResolution' => 'Risoluzione',
			'common.groupAlbumPhotoUploader' => 'Caricato da',
			'common.sectionDisplay' => 'Visualizzazione',
			'common.sectionTheme' => 'Tema',
			'common.selectLanguage' => 'Lingua',
			'common.completionSuggestions' => 'Suggerimenti :',
			'common.sectionGeneral' => 'Generale',
			'common.sectionPrivacySecurity' => 'Privacy e sicurezza',
			'common.sectionHelpAbout' => 'Aiuto e info',
			'common.msgOnlyVisibleToParties' => 'Messaggio leggibile solo da mittente e destinatario',
			'common.msgNotEncrypted' => 'Messaggio non cifrato',
			'common.unreadCount' => ({required Object count}) => '${count} non letti',
			'common.durationMinutes' => ({required Object count}) => '${count} min',
			'common.durationSeconds' => ({required Object count}) => '${count} s',
			'common.rechargeAmountError' => 'Importo tra 0.01 e 10000 yuan',
			'common.rechargeSuccess' => 'Ricaricato',
			'common.rechargeConfirm' => 'Conferma ricarica',
			'common.transactionHistory2' => 'Transazioni',
			'common.noTransactionHistory' => 'Nessuna transazione',
			'common.transactionTypeIncome' => 'Ricarica',
			'common.transactionTypeExpense' => 'Spesa',
			'common.sectionLoginCredentials' => 'Credenziali',
			'common.channelInvitations' => 'Inviti canale',
			'common.acceptInvitationFailed' => 'Accettazione fallita',
			'common.rejectInvitationFailed' => 'Rifiuto fallito',
			'common.invitationAccepted' => 'Invito accettato',
			'common.invitationRejected' => 'Invito rifiutato',
			'common.invitationStatusPending' => 'In attesa',
			'common.invitationStatusAccepted' => 'Accettato',
			'common.invitationStatusRejected' => 'Rifiutato',
			'common.invitationStatusExpired' => 'Scaduto',
			'common.invitationStatusCancelled' => 'Annullato',
			'common.invitationStatusUnknown' => 'Sconosciuto',
			'common.noReceivedInvitations' => 'Nessun invito ricevuto',
			'common.noSentInvitations' => 'Nessun invito inviato',
			'common.processingDots' => 'In elaborazione...',
			'common.purchaseFailed' => 'Acquisto fallito. Riprova più tardi.',
			'common.purchaseSuccess' => 'Acquistato',
			'common.insufficientBalanceTitle' => 'Saldo insufficiente',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => 'Saldo: ${currency} ${balance}, richiesto: ${currency} ${price}. Ricarica prima.',
			'common.goRecharge' => 'Ricarica',
			'common.noOrders' => 'Nessun ordine',
			'common.orderDetailLoadFailed' => 'Dettagli ordine non disponibili',
			'common.orderNoLabel' => ({required Object no}) => 'Ordine n°: ${no}',
			'common.orderStatusCancelled' => 'Annullato',
			'common.orderStatusUnknown' => 'Sconosciuto',
			'common.fileOpenFailed' => 'Impossibile aprire questo file',
			'common.e2eeLocalBackup' => 'Backup locale',
			'common.e2eeLocalBackupDesc' => 'Esporta un backup cifrato in locale o nel cloud',
			'common.e2eeDeleteKey' => 'Elimina chiave',
			'common.e2eeDeleteKeyDesc' => 'Elimina la chiave locale (irreversibile)',
			'common.e2eeCurrentKeyInfo' => 'Chiave attuale',
			'common.e2eeE2EEEnabled' => 'E2EE attivo',
			'common.e2eeNoKeyDetected' => 'Nessuna chiave E2EE rilevata',
			'common.e2eeNoKeyDesc' => 'Genera prima una coppia di chiavi o ripristina da backup',
			'common.e2eeAboutTitle' => 'Informazioni su E2EE',
			'common.e2eeInfoPoint1' => '• Messaggi cifrati prima dell\'invio, il server non ne vede il contenuto',
			'common.e2eeInfoPoint2' => '• Dopo cambio dispositivo o eliminazione chiave, i vecchi messaggi potrebbero essere indecifrabili',
			'common.e2eeInfoPoint3' => '• Esegui regolarmente il backup delle chiavi per evitare perdite',
			'common.e2eeExportBackup' => 'Esporta backup',
			'common.e2eeExportBackupDesc' => 'Crea un backup cifrato',
			'common.e2eeImportBackup' => 'Importa backup',
			'common.e2eeImportBackupDesc' => 'Ripristina la chiave da un backup',
			'common.e2eeGenerateKeyConfirm' => 'Creare una nuova coppia di chiavi E2EE ?',
			'common.e2eeWarnOldMessagesLost' => '• Vecchi messaggi indecifrabili',
			'common.e2eeWarnNeedNewBackup' => '• Nuovo backup richiesto',
			'common.e2eeConfirmGenerate' => 'Genera',
			'common.aiPlaintextConfirmTitle' => 'Chat in chiaro con l\'assistente IA',
			'common.aiPlaintextConfirmBody' => 'Messaggi e allegati in questa chat NON sono cifrati end-to-end; il server può leggerli.',
			'common.aiPlaintextConfirmNote' => 'Questo dispositivo ricorderà la conferma e chiederà di nuovo se l\'identità o la chiave del contatto cambia.',
			'common.aiPlaintextConfirmOk' => 'Ho capito, invia',
			'common.aiPlaintextConfirmCancel' => 'Annulla',
			'common.e2eeDeleteKeyConfirm' => 'Eliminare la chiave attuale ?',
			'common.e2eeWarnCannotRestore' => '• Eliminazione irreversibile',
			'common.e2eeWarnAllMsgsLost' => '• Tutti i messaggi E2EE indecifrabili',
			'common.e2eeConfirmDelete' => 'Elimina',
			'common.e2eeKeyGeneratedSuccess' => 'Chiave generata',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'ID dispositivo: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'ID chiave: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => 'Creato il: ${time}',
			'common.e2eeImportantNote' => 'Importante',
			'common.e2eeWarnOldMayNotDecrypt' => '• Vecchi messaggi potrebbero essere indecifrabili',
			'common.e2eeSuggestBackupNow' => '• Esporta il backup ora',
			'common.e2eeGoBackup' => 'Backup',
			'common.e2eeKeyGenerateFailed' => 'Generazione fallita. Riprova.',
			'common.e2eeKeyDeleted' => 'Chiave eliminata',
			'common.e2eeDeleteFailed' => 'Eliminazione fallita. Riprova.',
			'common.webFeatureNotification' => 'Notifiche desktop',
			'common.webFeatureNotificationDesc' => 'Ricevi i nuovi messaggi anche in background',
			'common.webQRConfirmOnPhone' => 'Conferma sul mobile',
			'common.webQRLoginFailed' => 'Accesso fallito',
			'common.webQRLoginSuccess' => 'Connesso',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'Scade tra ${seconds} s',
			'common.webQRStatusFailed' => 'Accesso fallito. Riprova.',
			'common.webQRStatusSuccess' => 'Reindirizzamento...',
			'common.webLoginEmptyError' => 'Account e password richiesti',
			'common.webQRGenerateFailed' => 'QR code non disponibile',
			'common.webQRTokenInvalid' => 'Token di accesso non valido',
			'common.e2eeErrNoRecipientKey' => 'Chiave dispositivo destinatario non disponibile, messaggio non inviato',
			'common.e2eeDecryptFailed' => 'Messaggio indecifrabile',
			'common.e2eeDecryptFailedReasons' => 'Messaggio indecifrabile. Cause possibili :',
			'common.e2eeDecryptReasonOtherDevice' => '• Accesso su altro dispositivo',
			'common.e2eeDecryptReasonKeyExpired' => '• Chiave dispositivo scaduta',
			'common.e2eeDecryptReasonDataCorrupt' => '• Dati app corrotti',
			'common.e2eeDecryptChooseSolution' => 'Scegli una soluzione :',
			'common.e2eeDecryptRecreateHint' => 'Nota: dopo la ricreazione, l\'altra persona deve recuperare la tua nuova chiave; i messaggi crittografati non ancora consegnati durante il cambio potrebbero non essere reinviati automaticamente. La cronologia dei messaggi non è interessata.',
			'common.e2eePeerKeyChanged' => 'Il codice di sicurezza di questo contatto è cambiato (potrebbe aver reinstallato l\'app o cambiato dispositivo). Se la sicurezza è importante per te, verifica la sua identità tramite un altro canale.',
			'common.e2eeDecryptActionRecreateKey' => 'Ricrea chiave (consigliato)',
			'common.e2eeDecryptActionRelogin' => 'Nuovo accesso',
			'common.e2eeDecryptActionRemindLater' => 'Più tardi',
			'common.e2eeBackupExportTitle' => 'Esporta backup E2EE',
			'common.e2eeBackupPwdCantRecover' => '• Password irreversibile, conservala con cura !',
			'common.e2eeBackupStoreMultipleNote' => '• Conserva il backup in più posti (email, cloud, USB)',
			'common.e2eeBackupPwdLabel' => 'Password *',
			'common.e2eeBackupPwdHint' => 'Min. 12 caratteri, maiusc/minusc, numeri, simboli',
			'common.e2eeBackupConfirmPwdLabel' => 'Conferma *',
			'common.e2eeBackupConfirmPwdHint' => 'Reinserisci la password',
			'common.e2eeBackupNoteLabel' => 'Nota (facoltativo)',
			'common.e2eeBackupNoteHint' => 'es. Backup principale - gen. 2026',
			'common.e2eeBackupPwdStrengthLabel' => 'Robustezza',
			'common.e2eeBackupPwdWeak' => 'Debole',
			'common.e2eeBackupPwdMedium' => 'Media',
			'common.e2eeBackupPwdStrong' => 'Forte',
			'common.e2eeBackupPwdVeryStrong' => 'Molto forte',
			'common.e2eeBackupGenerateBtn' => 'Crea backup',
			'common.e2eeBackupFileGenerated' => 'Backup creato !',
			'common.e2eeBackupShareBtn' => 'Condividi via email/cloud',
			'common.e2eeBackupShareContent' => 'Questo è il mio backup della chiave E2EE Imboy. Conservalo con cura, non condividerlo.',
			'common.e2eeBackupErrPwdMismatch' => 'Le password non corrispondono',
			'common.e2eeBackupErrNoKeyData' => 'Dati chiave non disponibili',
			'common.e2eeBackupErrExportFailed' => 'Esportazione fallita. Riprova.',
			'common.e2eeBackupErrShareFailed' => 'Condivisione fallita. Riprova.',
			'common.e2eeBackupExportSuccessTitle' => 'Backup esportato',
			'common.e2eeBackupExportSuccessBody' => 'Backup chiave E2EE creato.',
			'common.e2eeBackupImportantNoteColon' => 'Importante:',
			'common.e2eeBackupKeepSafe' => '• Backup e password al sicuro',
			'common.e2eeBackupStoreMultipleLoc' => '• Conserva in più posti',
			'common.e2eeBackupPwdCantRecoverNote' => '• Password irreversibile',
			'common.e2eeBackupImportTitle' => 'Importa backup E2EE',
			'common.e2eeBackupImportGuide' => 'Istruzioni',
			'common.e2eeBackupImportReplaceKey' => '• La chiave E2EE attuale sarà sostituita',
			'common.e2eeBackupImportTrustedSource' => '• Importa solo da fonti affidabili',
			'common.e2eeBackupSelectFile' => 'Scegli file',
			'common.e2eeBackupSelectFileHint' => 'Tocca per scegliere (.enc)',
			'common.e2eeBackupInfoTitle' => 'Info backup',
			'common.e2eeBackupVersionLabel' => 'Versione',
			'common.e2eeBackupAlgorithmLabel' => 'Algoritmo',
			'common.e2eeBackupFileSizeLabel' => 'Dimensione',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} byte',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'File: ${name}',
			'common.e2eeBackupFileValid' => '✓ Formato valido',
			'common.e2eeBackupImportPwdHint' => 'Password del backup',
			'common.e2eeBackupImportBtn' => 'Importa chiave',
			'common.e2eeBackupErrSelectFile' => 'Selezione fallita. Riprova.',
			'common.e2eeBackupErrValidateFailed' => 'Validazione fallita. Controlla il formato.',
			'common.e2eeBackupErrImportFailed' => 'Importazione fallita. Controlla la password.',
			'common.e2eeBackupImportSuccessTitle' => 'Importata',
			'common.e2eeBackupImportSuccessBody' => 'Chiave E2EE ripristinata !',
			'common.e2eeBackupImportSuccessNote' => 'Nota: solo le sessioni di gruppo incluse in questo backup e salvate correttamente consentono di leggere la cronologia corrispondente. La cronologia individuale non è recuperabile perché le chiavi 1:1 non vengono salvate tra dispositivi.',
			'common.e2eeBackupHistoryGrantTitle' => 'Ripristina chiavi di gruppo storiche',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'Questa azione autorizza separatamente il dispositivo a ripristinare ${count} chiavi di gruppo e a decifrare la cronologia solo entro la generazione di appartenenza e l\'intervallo di sequenza di ogni chiave. Le chiavi identità sono già ripristinate; annullando queste chiavi di gruppo vengono ignorate.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => 'Chiavi di gruppo storiche: ${restored} autorizzate e ripristinate, ${omitted} omesse',
			'common.e2eeBackupErrAccountMismatch' => 'Questo backup appartiene a un altro account; ripristino rifiutato',
			'common.e2eeBackupErrStaleBackup' => 'Questo backup è più vecchio dell\'ultimo ripristino riuscito su questo dispositivo (possibile replay); rifiutato',
			'common.e2eeBackupRestorePartialTitle' => 'Completato parzialmente',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'Chiavi E2EE ripristinate; la scrittura delle chiavi di gruppo è stata interrotta (${written}/${total} voci). Reimporta lo stesso backup per riprendere — le scritture ripetute sono sicure',
			'common.e2eeBackupSafetyNumberChangedNote' => 'La chiave di identità di questo dispositivo è cambiata, quindi i numeri di sicurezza con i tuoi contatti cambieranno. Verifica di nuovo',
			'common.e2eeBackupCreatedAtRow' => 'Creato il',
			'common.e2eeBackupCloudUploadBtn' => 'Backup su cloud',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'Backup su cloud completato (versione ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => 'Backup su cloud non riuscito, riprova',
			'common.e2eeBackupCloudRestoreTitle' => 'Ripristina dal backup cloud',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'Backup cloud rilevato (versione ${version})',
			'common.e2eeBackupCloudRestoreBtn' => 'Ripristina dal cloud',
			'common.e2eeBackupCloudRestoreConfirmNote' => 'Il ripristino sovrascriverà le chiavi E2EE attuali di questo dispositivo',
			'common.e2eeBackupCloudPwdHint' => 'Inserisci la passphrase di backup',
			'common.e2eeBackupErrNoCloudBackup' => 'Nessun backup cloud',
			'common.e2eeBackupErrCloudPwd' => 'Passphrase errata o backup danneggiato',
			'common.e2eeBackupErrCloudRestoreFailed' => 'Ripristino cloud non riuscito, riprova',
			'common.e2eeBackupUrlImportTitle' => 'Oppure importa da un link',
			'common.e2eeBackupUrlImportHint' => 'Incolla l\'URL del file di backup (solo HTTPS); verrà scaricato e verificato automaticamente',
			'common.e2eeBackupUrlFieldLabel' => 'URL del file di backup',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'Scarica e verifica',
			'common.e2eeBackupUrlDownloading' => 'Download in corso…',
			'common.e2eeBackupErrUrlInvalid' => 'URL non valido, solo HTTPS',
			'common.e2eeBackupErrUrlDownload' => 'Download non riuscito, controlla URL e rete',
			'common.e2eeBackupErrUrlTimeout' => 'Timeout del download, riprova',
			'common.e2eeBackupErrUrlTls' => 'Connessione sicura non riuscita, impossibile verificare il certificato del server',
			'common.e2eeBackupErrUrlHttp' => 'Il server ha restituito un errore',
			'common.e2eeBackupErrUrlEmpty' => 'Il server ha restituito contenuto vuoto',
			'common.e2eeBackupErrUrlTooLarge' => 'File troppo grande (supera il limite di 10 MB)',
			'common.passwordEncryptFailed' => 'Cifratura password fallita',
			'common.initConfigTimeout' => 'Timeout: controlla la rete o il server',
			'common.initConfigNetworkError' => ({required Object code}) => 'Errore di rete o server (HTTP ${code})',
			'common.initConfigProtocolError' => 'Protocollo server errato',
			'common.initConfigFetchFailed' => 'Configurazione non disponibile. Controlla la rete.',
			'common.saveFailedRetry' => 'Salvataggio fallito. Riprova.',
			'common.downloadFileNotFound' => 'File scaricato inesistente. Riprova.',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'Verifica fallita, riscaricamento (${retry}/${max})',
			'common.downloadHashFailed' => 'Verifiche multiple fallite. Controlla la rete.',
			'common.buttonBackHome' => 'Home',
			'common.featureNotEnabled' => 'Funzione non disponibile',
			'common.featureDisabledName' => ({required Object name}) => 'Funzione ${name} non disponibile',
			'common.imageLoadFailed' => 'Caricamento fallito',
			'common.loadFailedWithError' => ({required Object error}) => 'Errore: ${error}',
			'common.webAudioNotSupported' => 'Messaggi vocali non supportati sul Web',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'Errore: ${error}',
			'common.redPacket' => 'Busta rossa',
			'common.transfer' => 'Bonifico',
			'common.withdraw' => 'Preleva',
			'common.redPacketSend' => 'Invia busta',
			'common.redPacketDetail' => 'Dettagli busta',
			'common.transferSend' => 'Avvia bonifico',
			'common.greetingDefault' => 'Buon anno',
			'common.transferAmountYuan' => ({required Object amount}) => 'Inviato: ${amount} yuan',
			'common.insufficientBalance' => 'Saldo insufficiente',
			'common.withdrawSuccess' => 'Prelievo riuscito',
			'common.withdrawConfirm' => 'Conferma prelievo',
			'common.withdrawFeeNotice' => 'Commissioni e tempi di accredito dipendono dal regolamento effettivo',
			'common.withdrawAmountError' => 'Importo minimo 0.01 yuan',
			'common.withdrawAccountEmpty' => 'Conto di prelievo richiesto',
			'common.withdrawMethod' => 'Metodo di prelievo',
			'common.withdrawAmountLabel' => 'Importo del prelievo',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'Saldo del portafoglio ￥${balance}',
			'common.withdrawAccountHintAlipay' => 'Conto di prelievo (e-mail o numero di telefono)',
			'common.withdrawAccountHintWechat' => 'Conto di prelievo (ID WeChat)',
			'common.withdrawAlipayFormatError' => 'Inserisci un\'e-mail o un numero di telefono Alipay valido',
			'common.withdrawWechatFormatError' => 'Inserisci un ID WeChat valido (6-20 caratteri, che inizia con una lettera)',
			'common.withdrawConfirmAmount' => ({required Object amount}) => 'Importo del prelievo: ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => 'Metodo di prelievo: ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => 'Conto di prelievo: ${account}',
			'common.showPassword' => 'Mostra password',
			'common.hidePassword' => 'Nascondi password',
			'common.turnOnFlashlight' => 'Accendi il flash',
			'common.turnOffFlashlight' => 'Spegni il flash',
			'common.pauseScan' => 'Metti in pausa la scansione',
			'common.resumeScan' => 'Riprendi la scansione',
			'common.enterFullscreen' => 'Attiva schermo intero',
			'common.exitFullscreen' => 'Esci da schermo intero',
			'common.developer' => 'Sviluppatore',
			'common.fontSizeOptionSmall' => 'Piccolo',
			'common.fontSizeOptionNormal' => 'Standard',
			'common.fontSizeOptionMedium' => 'Medio',
			'common.fontSizeOptionLarge' => 'Grande',
			'common.fontSizeOptionExtraLarge' => 'Molto grande',
			'common.fontSizeOptionHuge' => 'Enorme',
			'common.searchFailedRetry' => 'Ricerca non riuscita, riprova',
			'common.searchDisabledTitle' => 'Ricerca messaggi non disponibile',
			'common.searchDisabledByEncryption' => 'La crittografia end-to-end è attiva: il server non può leggere i messaggi, quindi la ricerca full-text non è disponibile',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'Formato video non supportato, URI del video non trovato',
			'common.amountMustPositive' => 'L\'importo deve essere maggiore di 0',
			'common.answer' => 'Rispondi',
			'common.collapse' => 'Comprimi',
			'common.complianceKeyChangedActionConfirm' => 'Conferma rotazione',
			'common.complianceKeyChangedActionKeep' => 'Non confermare per ora',
			'common.complianceKeyChangedBody' => 'La chiave pubblica di audit di conformità distribuita dal server non corrisponde al valore bloccato localmente. Se si tratta di una rotazione della chiave intenzionale dell\'amministratore, tocca «Conferma rotazione»; in caso contrario non continuare a inviare messaggi cifrati e contatta l\'amministratore per una verifica.',
			'common.complianceKeyChangedTitle' => 'La chiave di audit di conformità è cambiata',
			'common.declineCall' => 'Rifiuta',
			'common.e2eeErrPeerNotOnboarded' => 'L\'altro non ha ancora effettuato l\'accesso da nessun dispositivo, impossibile inviare in cifratura per ora; attendi che l\'altro effettui l\'accesso e riprova',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'Chiave di recupero copiata, gli appunti verranno cancellati automaticamente tra ${seconds} secondi, salvala al più presto',
			'common.e2eeErrAttachmentSeal' => 'Impossibile sigillare l\'allegato crittografato, il file non è stato caricato. Riprova più tardi',
			'common.e2eeErrForwardPlaintextTarget' => 'La chat di destinazione non è cifrata end-to-end, l\'allegato cifrato non può essere inoltrato',
			'common.e2eeErrForwardUndecryptable' => 'Impossibile decifrare l\'allegato cifrato originale su questo dispositivo; inoltro non riuscito',
			'common.e2eeRetryFailedMessages' => 'Riprova i messaggi non decifrati',
			'common.e2eeRetryFailedDone' => ({required Object count}) => 'Ritentata la decifratura di ${count} messaggi',
			'common.e2eeRetryFailedNone' => 'Nessun messaggio da riprovare',
			'common.e2eeModeStandard' => 'Modalità standard',
			'common.e2eeModeCompliance' => 'Crittografia di conformità',
			'common.e2eeModeStrict' => 'Crittografia end-to-end',
			'common.e2eeRecoveryKeySaveNote' => 'Salva subito questa chiave di recupero (screenshot o conservala in un gestore di password). Se dimentichi la passphrase è l\'unico strumento per decifrare il backup; se la perdi, il backup non sarà più recuperabile.',
			'common.e2eeRecoveryKeyTitle' => 'Chiave di recupero',
			'common.e2eeUseRecoveryKey' => 'Genera chiave di recupero (strumento di riserva in caso di passphrase dimenticata)',
			'common.enterAmount' => 'Inserisci l\'importo',
			'common.expandFull' => 'Espandi',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count} persone si sono unite alla chat di gruppo',
			'common.f2fSecretCode' => 'Codice segreto',
			'common.hoursAgo' => 'ore fa',
			'common.initConfigDecryptFailed' => 'Decifratura della configurazione non riuscita: la chiave di sicurezza dell\'app non corrisponde a quella del server, aggiorna l\'app o contatta l\'amministratore',
			'common.justNow' => 'Proprio ora',
			'common.me' => 'Io',
			'common.minimize' => 'Riduci a icona',
			'common.minutesAgo' => 'minuti fa',
			'common.momentsHasFailedUploads' => 'Ci sono media il cui caricamento non è riuscito, riprova o rimuovili prima di pubblicare',
			'common.noHistory' => 'Nessuna cronologia per ora',
			'common.noNewRegisteredUsersTitle' => 'Nessun nuovo utente registrato per ora',
			'common.payReceiveSuccess' => 'Ricezione riuscita!',
			'common.purchaseConfirming' => 'Pagamento in fase di conferma, controlla lo stato dell\'ordine più tardi',
			'common.reconnecting' => 'Connessione debole, riconnessione in corso…',
			'common.redPacketAmountTooSmall' => 'L\'importo totale deve essere almeno pari al numero di buste × 0,01 yuan',
			'common.redPacketBrand' => 'Busta rossa IMBoy',
			'common.redPacketCount' => 'Numero di buste',
			'common.redPacketCountEmpty' => 'Inserisci il numero di buste',
			'common.redPacketCountMin' => 'Il numero di buste deve essere almeno 1',
			'common.redPacketCountUnit' => 'pz',
			'common.redPacketCurrentLucky' => 'Attuale: busta fortunata',
			'common.redPacketCurrentNormal' => 'Attuale: busta normale',
			'common.redPacketDialogSubtitle' => 'Buona fortuna e tanta prosperità',
			'common.redPacketDialogTitle' => 'Ti ho inviato una busta rossa',
			'common.redPacketFetchError' => 'Errore nel recupero dei dettagli della busta',
			'common.redPacketFetchFailed' => 'Impossibile recuperare i dettagli della busta',
			'common.redPacketGreetingLabel' => 'Messaggio / auguri',
			'common.redPacketNotFound' => 'La busta rossa non esiste o è stata eliminata',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'Utente: ${uid}',
			'common.redPacketSingleAmount' => 'Importo per busta',
			'common.redPacketStuffLucky' => 'Invia busta fortunata',
			'common.redPacketStuffNormal' => 'Invia dal portafoglio',
			'common.redPacketSwitchToLucky' => 'Passa a busta fortunata',
			'common.redPacketSwitchToNormal' => 'Passa a busta normale',
			'common.redPacketTotalAmount' => 'Importo totale',
			'common.redPacketView' => 'Vedi busta rossa',
			'common.switchCamera' => 'Cambia fotocamera',
			'common.timeDaysShort' => ({required Object count}) => '${count}g',
			'common.timeHoursShort' => ({required Object count}) => '${count}h',
			'common.timeMinutesShort' => ({required Object count}) => '${count}m',
			'common.timeNowShort' => 'adesso',
			'common.transferAccepted' => 'Ricevuto',
			'common.transferAmountLabel' => 'Importo del bonifico',
			'common.transferConfirm' => 'Conferma bonifico',
			'common.transferDefaultRemark' => 'Bonifico a un amico',
			'common.transferMinAmountError' => 'L\'importo minimo del bonifico è 0,01 yuan',
			'common.transferPending' => 'In attesa di conferma dell\'altro',
			'common.transferReceiving' => 'Ricezione in corso...',
			'common.transferRefunded' => 'Restituito',
			'common.transferRemarkLabel' => 'Note del bonifico',
			'common.transferTapToReceive' => 'Tocca per ricevere',
			'common.uploadPartialFailed' => ({required Object count}) => 'Caricamento non riuscito per ${count} elementi',
			'common.voiceSttConverting' => 'Riconoscimento in corso...',
			'common.voiceSttNotConfigured' => 'La conversione in testo non è ancora configurata',
			'common.voiceSttPreviewTitle' => 'Anteprima di conversione vocale in testo',
			'common.retry' => 'Riprova',
			'common.retrying' => 'Riprovo…',
			'common.denylistResultUnknown' => 'Il risultato è sconosciuto. Controlla prima l’elenco dei blocchi.',
			'common.denylistLocalNotSynced' => 'Il server ha elaborato la richiesta, ma lo stato locale non è sincronizzato.',
			'common.friendConfirmResultUnknown' => 'Il risultato della conferma è sconosciuto. Controlla prima la relazione.',
			'common.legacyUploadRecoveryTitle' => 'Recupera allegato',
			'common.legacyUploadRecoveryBody' => 'Il record originale viene conservato. Controlla prima la chat; se il messaggio originale non è stato inviato, scegli un file per un nuovo messaggio.',
			'common.legacyUploadSelectOriginal' => 'Scegli file e invia nuovo messaggio',
			'common.legacyUploadOutboxCheck' => 'Il messaggio potrebbe essere già in coda. Controlla la chat prima di reinviarlo.',
			'common.legacyUploadRecoveryMismatch' => 'Il file non corrisponde o il recupero non è disponibile.',
			'common.legacyUploadRecoveryContinues' => 'Allegato recuperato; elaborazione del messaggio originale in corso.',
			'common.legacyUploadReturnToOriginalPage' => 'Il caricamento è incompleto. Torna alla pagina originale, seleziona il file e invia.',
			'common.f2fLocationRequired' => 'Attiva il permesso e i servizi di localizzazione e riprova con gli amici vicini.',
			'common.f2fMemberHint' => 'Tocca un avatar per vedere il profilo e aggiungere la persona agli amici.',
			'common.pleaseSelectLocation' => 'Seleziona una posizione',
			'common.myLocation' => 'La mia posizione',
			'common.searchConversations' => 'Conversazioni',
			'common.webpageLoadProblem' => 'Si è verificato un problema nel caricamento della pagina. Riprova.',
			'common.webReadOnlySettingsHint' => 'Sul Web è disponibile solo la lettura. Modifica questa impostazione nell’app.',
			'common.legacyUploadCheckLocal' => 'Controlla stato di invio locale',
			'common.textTooLarge' => 'Il testo supera 64 KiB. Modificalo e riprova.',
			'common.e2eeBackupDeviceKeySyncPending' => 'Nota: la sincronizzazione dell\'identità del dispositivo non è completata; questo dispositivo potrebbe momentaneamente non decifrare i nuovi messaggi. Dopo un nuovo accesso la sincronizzazione si completerà automaticamente',
			'common.e2eeBackupSetupBlockedToast' => 'Completa prima la configurazione del backup delle chiavi',
			'common.e2eeBackupSetupBody' => 'Solo dopo aver impostato una frase di recupero e caricato il backup nel cloud sarà possibile ritrovare la cronologia chat cifrata a cambio dispositivo o reinstallazione; senza backup, i messaggi della cronologia saranno indecifrabili sul nuovo dispositivo.',
			'common.e2eeBackupSetupBusyHint' => 'Cifratura locale e caricamento sul cloud in corso, attendi; con rete debole puoi toccare «Più tardi» qui sotto per saltare',
			'common.e2eeBackupSetupLater' => 'Più tardi (verrà ricordato al prossimo avvio)',
			'common.e2eeBackupSetupLaterConfirmBody' => 'Senza configurazione, questa cronologia chat cifrata sarà indecifrabile e irreperibile dopo un cambio dispositivo o una reinstallazione. Al prossimo avvio verrai ricordato di nuovo.',
			'common.e2eeBackupSetupLaterConfirmLeave' => 'Non configurare',
			'common.e2eeBackupSetupLaterConfirmStay' => 'Continua la configurazione',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'Non configurare il backup?',
			'common.e2eeBackupSetupPostponedToast' => 'Rinviato; al prossimo avvio verrai ricordato di nuovo',
			'common.e2eeBackupSetupPwdHint' => 'Scegli la tua frase di recupero, oppure tocca qui sotto per generare una chiave di recupero casuale',
			'common.e2eeBackupSetupPwdTooShort' => 'La frase deve avere almeno 8 caratteri',
			'common.e2eeBackupSetupSavedNote' => 'La frase di recupero è salvata nell\'archivio sicuro del dispositivo; ai futuri cambi delle chiavi il backup sarà ricaricato automaticamente, senza reinserirla.',
			'common.e2eeBackupSetupSubmit' => 'Completa e carica il backup nel cloud',
			'common.e2eeBackupSetupTimeoutToast' => 'Timeout del caricamento; controlla la rete e riprova, oppure configura più tardi',
			'common.e2eeBackupSetupTitle' => 'Proteggi la tua cronologia cifrata',
			'common.e2eeBackupSetupUploading' => 'Caricamento in corso…',
			'common.e2eeBackupSetupWeakHint' => 'Frase breve; sono consigliati almeno 12 caratteri, oppure tocca «Genera chiave di recupero» qui sotto per usare una chiave casuale',
			'common.attachmentRecoveryUnavailable' => 'Impossibile recuperare l’allegato originale. L’attività è stata conservata.',
			'common.attachmentRecoveryContinue' => 'Recupera l’allegato selezionato',
			'common.attachmentRecoveryCheckSubmission' => 'Controlla nella pagina originale se le modifiche sono state inviate.',
			'common.attachmentRecoveryReselect' => 'Seleziona nuovamente il file nella pagina originale.',
			'complaint.complaint' => 'Reclamo',
			'complaint.e2eeConsentTitle' => 'Invia prove crittografate',
			'complaint.e2eeConsentBody' => 'Questo messaggio è cifrato end-to-end; il server non può vederne il contenuto. Inviare un estratto renderà visibile il testo selezionato ai moderatori per la revisione. Acconsenti?',
			'complaint.e2eeConsentSubmit' => 'Acconsenti e invia',
			'complaint.e2eeConsentDecline' => 'Solo segnala (senza contenuto)',
			'complaintReason.spam' => 'Spam',
			'complaintReason.harassment' => 'Molestie',
			'complaintReason.inappropriate' => 'Contenuto inappropriato',
			'complaintReason.other' => 'Altro',
			'contact.blocked' => 'Bloccato',
			'contact.applyChanges' => 'Riavvia l’app per applicare le modifiche.',
			'contact.inputNewTag' => 'Inserisci nuovo tag...',
			'contact.denylist' => 'Lista bloccati',
			'contact.denylistEmpty' => 'Lista bloccati vuota',
			'contact.favoriteGroupTagsEtc' => 'Raccolta nomi, nomi gruppo, tag ecc.',
			'contact.newFriend' => 'Nuovo amico',
			'contact.recommendToFriend' => 'Consiglialo agli amici',
			'contact.remark' => 'Nota',
			'contact.remarksTags' => 'Note e tag',
			'contact.selectAGroup' => 'Seleziona un gruppo',
			'contact.selectFriends' => 'Seleziona amici',
			'contact.tags' => 'Tag',
			'contact.suggestedTags' => 'Tag suggeriti',
			'contact.pleaseEnterRemark' => 'Inserisci nota',
			'contact.enterRemark' => 'Inserisci nome nota',
			'contact.pleaseEnterTags' => 'Inserisci tag',
			'contact.momentsVisibilityFriends' => 'Solo amici',
			'contact.tagLengthExceeded' => ({required Object param}) => 'La lunghezza del tag non può superare i ${param} caratteri',
			'contact.maxTagsExceeded' => ({required Object param}) => 'Massimo ${param} tag consentiti',
			'contact.selectedTags' => ({required Object param, required Object max}) => 'Tag selezionati (${param}/${max})',
			'contact.friendRequestSent' => 'Inviato',
			'contact.channelMaxTagsCount' => 'Massimo 8 tag',
			'contact.tagInputHint' => 'Tag...',
			'customerService.entryTitle' => 'Area supporto',
			'customerService.entrySubtitle' => 'Prendi in carico e gestisci le conversazioni clienti in attesa',
			'customerService.title' => 'Area supporto',
			'customerService.tabQueued' => 'In attesa',
			'customerService.tabActive' => 'In gestione',
			'customerService.tabClosed' => 'Chiuse',
			'customerService.countUnavailable' => '--',
			'customerService.orgSelectorLabel' => 'Organizzazione',
			'customerService.noSeatTitle' => 'Nessuna postazione disponibile',
			'customerService.noSeatHint' => 'Non hai postazioni di assistenza attive. Contatta l\'amministratore della tua organizzazione',
			'customerService.waitingJustNow' => 'proprio ora',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} min',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} h ${m} min',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} g ${h} h',
			'customerService.sourceWidget' => 'Web',
			'customerService.sourceLabel' => 'Origine',
			'customerService.queuedEmptyTitle' => 'Nessuna conversazione in attesa',
			'customerService.queuedEmptyHint' => 'Trascina per aggiornare: le nuove conversazioni compariranno qui',
			'customerService.loadingMore' => 'Caricamento altri…',
			'customerService.loadMoreFailed' => 'Caricamento non riuscito. Scorri verso l\'alto per riprovare',
			'customerService.noMore' => 'Nessun\'altra conversazione',
			'customerService.claimAction' => 'Prendi in carico',
			'customerService.claimSuccess' => 'Preso in carico',
			'customerService.claimConflict' => 'Questa conversazione è stata presa in carico da un\'altra postazione o il suo stato è cambiato. La coda è stata aggiornata',
			'customerService.claimOffboardingRequired' => 'Passaggio di consegne in corso; la presa in carico non è disponibile',
			'customerService.claimForbidden' => 'Postazione sospesa; la presa in carico non è disponibile',
			'customerService.claimFailed' => 'Presa in carico non riuscita. Riprova più tardi',
			'customerService.seatAtCapacity' => 'Capacità della postazione esaurita (limite di conversazioni attive raggiunto). Chiudi una conversazione attiva o chiedi a un admin di aumentare il limite',
			'customerService.activeEmptyTitle' => 'Nessuna conversazione in gestione',
			'customerService.activeEmptyHint' => 'Prendi in carico una conversazione dalla coda e comparirà qui',
			'customerService.closedEmptyTitle' => 'Nessuna conversazione chiusa',
			'customerService.closedEmptyHint' => 'Le conversazioni chiuse vengono archiviate qui',
			'customerService.loadFailedTitle' => 'Caricamento non riuscito',
			'customerService.offlineHint' => 'Rete non disponibile. Controlla la connessione e riprova',
			'customerService.seatSuspendedNotice' => 'Postazione sospesa; la coda è in sola lettura',
			'customerService.sessionTitle' => 'Conversazione di assistenza',
			'customerService.channelUnavailable' => 'Canale messaggi momentaneamente non disponibile; in attesa del collegamento della sessione lato server',
			'customerService.visitorLabel' => 'Cliente',
			'customerService.seatLabel' => 'Operatore',
			'customerService.inputHint' => 'Scrivi una risposta…',
			'customerService.attachAction' => 'Allega',
			'customerService.attachUploaded' => 'Allegato caricato',
			'customerService.attachPreviewTitle' => 'Anteprima allegato (canale sicuro aziendale)',
			'customerService.attachUnnamedFile' => 'Allegato',
			'customerService.attachStatusUnavailable' => ({required Object size}) => 'Non disponibile · ${size}',
			'customerService.attachUnsupportedType' => 'Tipo di file non supportato. Scegli un altro file',
			'customerService.attachBinaryNoPreview' => 'Contenuto binario, anteprima non disponibile',
			'customerService.transferAction' => 'Trasferisci',
			'customerService.transferTitle' => 'Trasferisci a un operatore della stessa azienda',
			'customerService.transferEmpty' => 'Nessuna postazione di assistenza trasferibile in azienda',
			'customerService.targetAvailable' => 'Disponibile',
			'customerService.targetBusy' => 'Occupato',
			'customerService.transferConfirmTitle' => 'Conferma trasferimento',
			'customerService.transferConfirmBody' => ({required Object name}) => 'Trasferire questa conversazione a ${name}? Non la gestirai più.',
			'customerService.transferSuccess' => 'Trasferita',
			'customerService.transferConflict' => 'Lo stato della conversazione è cambiato. Aggiorna, verifica e conferma di nuovo.',
			'customerService.transferFailed' => 'Trasferimento non riuscito. Riprova più tardi',
			'customerService.closeAction' => 'Chiudi conversazione',
			'customerService.closeTitle' => 'Conferma chiusura',
			'customerService.closeBody' => 'Dopo la chiusura, al cliente verrà chiesto di valutare; la conversazione diventa di sola lettura.',
			'customerService.closeReasonLabel' => 'Motivo (facoltativo)',
			'customerService.closeReasonTooLong' => ({required Object max}) => 'Il motivo non può superare ${max} caratteri',
			'customerService.closeSuccess' => 'Conversazione chiusa',
			'customerService.closeConflict' => 'Lo stato della conversazione è cambiato. Aggiorna, verifica e conferma di nuovo.',
			'customerService.closeFailed' => 'Chiusura non riuscita. Riprova più tardi',
			'customerService.waitingRatingTitle' => 'Chiusa — in attesa della valutazione del cliente',
			'customerService.ratedTitle' => 'Il cliente ha valutato questa conversazione',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'Valutazione del cliente: ${score} stelle',
			'customerService.ratingUnknownTitle' => 'Stato della valutazione sconosciuto',
			'customerService.ratingTimeLabel' => ({required Object time}) => 'Valutata alle: ${time}',
			'customerService.readOnlySuspended' => 'Postazione sospesa; il canale è in sola lettura e la sincronizzazione in background è stata arrestata',
			'customerService.offboardingRequired' => 'Passaggio di consegne in corso; la gestione è stata trasferita e questa conversazione è in sola lettura',
			'customerService.closedReadonly' => 'Conversazione chiusa; contenuto solo visibile',
			'customerService.ratedReadonly' => 'Conversazione valutata e conclusa; contenuto solo visibile',
			'customerService.sendFailed' => 'Invio non riuscito. Riprova più tardi',
			'customerService.sendConflict' => 'Lo stato della sessione è cambiato; lo stato più recente è stato aggiornato per te',
			'customerService.attachUploadFailed' => 'Caricamento dell\'allegato non riuscito. Riprova',
			'customerService.transferredAway' => 'Questa conversazione è stata trasferita a un altro operatore ed è in sola lettura per te',
			'customerService.presenceMenuLabel' => 'Stato postazione',
			'customerService.presenceUnavailable' => 'Stato non disponibile',
			'customerService.seatDisabledNotice' => 'Postazione disabilitata',
			'customerService.presenceStatusOnline' => 'Online',
			'customerService.presenceStatusAway' => 'Assente',
			'customerService.presenceStatusBusy' => 'Occupato',
			'customerService.presenceStatusOffline' => 'Offline',
			'customerService.presenceAwayAction' => 'Imposta assente',
			'customerService.presenceResumeAction' => 'Riprendi automatico',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} conversazioni',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '${n} non letti',
			'customerService.actionDraftWarning' => 'C\'è una bozza non inviata; confermare questa azione non la invierà.',
			'customerService.actionSendingWarning' => 'Un messaggio è in fase di invio; attendi l\'esito finale e verifica prima di confermare.',
			'customerService.actionUploadingWarning' => 'Un allegato è in caricamento; attendi l\'esito finale e verifica prima di confermare.',
			'customerService.actionUnconfirmedWarning' => 'Restano messaggi non confermati; verifica prima i risultati, ora non è possibile inviare azioni di sessione.',
			'customerService.attachSave' => 'Salva file',
			'customerService.attachSaved' => 'File salvato',
			'customerService.attachSaveFailed' => 'Salvataggio non riuscito. Puoi riprovare.',
			'customerService.attachPreparing' => 'Preparazione dell\'allegato',
			'customerService.attachPresigning' => 'Richiesta dell\'autorizzazione di caricamento',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'Caricamento byte: ${sent} / ${total}',
			'customerService.attachConfirming' => 'Conferma del file caricato',
			'customerService.attachCancelled' => 'Allegato annullato prima del caricamento',
			'customerService.attachUnknown' => 'L\'esito del caricamento non è del tutto confermato. Nessun nuovo tentativo automatico né messaggio inviato.',
			'customerService.attachRetry' => 'Riprova caricamento dell\'allegato',
			'customerService.attachCancel' => 'Interrompi i passaggi successivi del caricamento',
			'customerService.attachTooLarge' => 'L\'allegato non deve essere vuoto e non può superare 25 MiB.',
			'customerService.attachPreviewTruncated' => 'È mostrata solo parte del testo; il salvataggio conserva il file completo.',
			'customerService.attachUploadedNotSent' => 'L\'allegato è caricato, ma l\'invio del messaggio non è confermato. Verifica l\'esito dell\'invio invece di ricaricare.',
			'customerService.attachUploadStopped' => 'Il caricamento non è completato; i passaggi successivi sono stati arrestati. Verifica autorizzazioni e stato della sessione prima di scegliere di nuovo il file.',
			'customerService.newMessagesJump' => 'Nuovi messaggi · Vai ai più recenti',
			'customerService.governance.title' => 'Governance dell\'assistenza',
			'customerService.governance.scopeNote' => 'Questa è la superficie di governance aziendale (owner/admin); un 403 del server è la decisione definitiva sui permessi.',
			'customerService.governance.limitCardTitle' => 'Quota postazioni',
			'customerService.governance.limitUnlimited' => 'Illimitata',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} postazioni',
			'customerService.governance.limitAtCapacity' => 'Quota raggiunta',
			'customerService.governance.limitAdjustAction' => 'Modifica quota',
			'customerService.governance.limitAdjustTitle' => 'Modifica quota postazioni',
			'customerService.governance.limitInputLabel' => 'Limite postazioni (intero positivo, vuoto = illimitato)',
			'customerService.governance.limitClearAction' => 'Rimuovi limite (illimitato)',
			'customerService.governance.limitInvalidInput' => 'Inserisci un intero positivo',
			'customerService.governance.limitSaved' => 'Quota aggiornata',
			'customerService.governance.seatsSectionTitle' => 'Postazioni',
			'customerService.governance.seatsEmpty' => 'Ancora nessuna postazione',
			'customerService.governance.seatEnabledBadge' => 'Attiva',
			'customerService.governance.seatSuspendedBadge' => 'Sospesa',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'Postazione ${identity}',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} conversazioni',
			'customerService.governance.seatLoadMore' => 'Carica altri',
			'customerService.governance.suspendAction' => 'Sospendi postazione',
			'customerService.governance.resumeAction' => 'Riattiva postazione',
			'customerService.governance.suspendConfirmTitle' => 'Sospendere questa postazione?',
			'customerService.governance.suspendConfirmBody' => 'Le postazioni sospese non possono prendere nuove sessioni; quelle in corso restano invariate e si può riattivare in qualsiasi momento.',
			'customerService.governance.actionDone' => 'Azione applicata',
			'customerService.governance.actionFailed' => 'Azione non riuscita. Riprova più tardi',
			'customerService.governance.errorForbidden' => 'Accesso negato: la governance dell\'assistenza è riservata a owner/admin dell\'organizzazione',
			'customerService.governance.errorNoDefaultWorkspace' => 'Nessuna area di lavoro predefinita impostata per l\'organizzazione; l\'ambito della governance è indeterminato',
			'customerService.governance.errorLoadFailed' => 'Caricamento non riuscito',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg} (codice ${code})',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'Quota postazioni esaurita: ${used}/${limit} in uso, impossibile aggiungere postazioni (seat_limit_exceeded)',
			'customerService.governance.retry' => 'Riprova',
			'discovery.findNearbyPeople' => 'Trova persone nelle vicinanze',
			'discovery.moment' => 'Momenti',
			'discovery.nearbyPeopleExplain' => 'Gli utenti nelle vicinanze possono visualizzare il tuo profilo e inviarti messaggi. Questo potrebbe aiutarti a trovare nuovi amici, ma potrebbe anche attirare troppa attenzione. Puoi smettere di condividere il tuo profilo in qualsiasi momento.\nIl tuo numero di telefono verrà nascosto.',
			'discovery.peopleNearby' => 'Persone nelle vicinanze',
			'discovery.scanResult' => 'Risultato scansione',
			'discovery.myChannels' => 'I miei canali',
			'discovery.otherUsersCanFindMe' => 'Altri utenti possono trovarmi tramite ricerca',
			'discovery.momentsDenyUidsLabel' => 'UID esclusi (separati da virgola)',
			'discovery.moments' => 'Momenti',
			'discovery.momentsWriteComment' => 'Scrivi un commento...',
			'discovery.momentsVisibility' => 'Visibilità',
			'discovery.momentsVisibilityPublic' => 'Pubblico',
			'discovery.momentsVisibilityPartial' => 'Parziale',
			'discovery.momentsVisibilityExclude' => 'Eccezioni',
			'discovery.momentsDraftRestored' => 'Bozza precedente ripristinata',
			'discovery.momentsFeedStale' => 'Errore di rete, mostra contenuti in cache',
			'discovery.momentActionLike' => 'Mi piace',
			'discovery.momentActionCancelLike' => 'Non mi piace più',
			'discovery.momentActionComment' => 'Commenta',
			'discovery.momentActionDelete' => 'Elimina',
			'discovery.momentActionReport' => 'Segnala',
			'discovery.momentActionCancel' => 'Annulla',
			'discovery.momentLikedBy' => ({required Object names}) => 'A ${names} piace',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => 'A ${names} e altri ${count} piace',
			'discovery.momentContentPlaceholder' => 'A cosa stai pensando...',
			'discovery.momentShowFull' => 'Mostra tutto',
			'discovery.momentCollapse' => 'Comprimi',
			'discovery.momentsDraftKeepTitle' => 'Conservare la bozza?',
			'discovery.momentsDraftKeepMessage' => 'Potrai continuare la prossima volta',
			'discovery.momentsDraftDiscard' => 'Non conservare',
			'discovery.momentsDraftKeep' => 'Conserva',
			'discovery.openChannel' => 'Apri canale',
			'discovery.paidChannelLocked' => 'Contenuto bloccato (a pagamento)',
			'discovery.webQRScanned' => 'Scansionato',
			'discovery.momentActionMore' => 'Altre azioni',
			'discovery.momentAtCount' => ({required Object count}) => '${count} persone',
			'discovery.momentAtReminded' => ({required Object name}) => 'Ha avvisato ${name}',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => 'Ha avvisato ${name} e altri ${count}',
			'discovery.momentAtWho' => 'Chi avvisare',
			'discovery.momentLikesCountOnly' => ({required Object count}) => 'Piace a ${count} persone',
			'discovery.momentLocation' => 'Posizione',
			'discovery.momentLocationNone' => 'Non mostrare la posizione',
			'enterpriseAnnouncements.title' => 'Annunci aziendali',
			'enterpriseAnnouncements.nextPage' => 'Pagina successiva',
			'enterpriseApp.title' => 'App aziendale',
			'enterpriseApp.badgeAppDelegated' => 'Inviato dall\'app',
			'enterpriseApp.badgeHumanDelegated' => 'Umano tramite app',
			'enterpriseApp.badgeSystemSent' => 'Notifica di sistema',
			'enterpriseApp.originTitle' => 'Origine del messaggio',
			'enterpriseApp.originSenderApplication' => 'Inviato dall\'applicazione (Application)',
			'enterpriseApp.originSenderHuman' => 'Inviato per conto di una persona (Human sender)',
			'enterpriseApp.originSenderSystem' => 'Inviato dal sistema (System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => 'Applicazione di origine ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => 'Sistema di origine ${id}',
			'enterpriseApp.originHosted' => 'Ospitato dall\'azienda (non una chat personale)',
			'enterpriseApp.originLabelSender' => 'Origine del mittente',
			'enterpriseApp.originLabelEncryption' => 'Cifratura',
			'enterpriseApp.originNonE2ee' => 'Non cifrato end-to-end',
			'enterpriseApp.originE2ee' => 'Cifrato end-to-end (umano diretto)',
			'enterpriseApp.originMismatchTitle' => 'Origine incoerente',
			'enterpriseApp.originMismatchHint' => 'Questo messaggio porta sia un\'origine applicativa aziendale sia un payload cifrato end-to-end. Viene mostrato come messaggio aziendale non cifrato, non come messaggio cifrato inviato direttamente da una persona.',
			'enterpriseApp.originUnrecognized' => 'Marcatore di origine non riconosciuto; mostrato come non cifrato',
			'enterpriseApp.actionDetails' => 'Dettagli',
			'enterpriseApp.cardLinkBadge' => 'Scheda link',
			'enterpriseApp.cardLinkOpen' => 'Apri link',
			'enterpriseApp.cardActionBadge' => 'Scheda azione',
			'enterpriseApp.cardActionOpen' => 'Esegui azione',
			'enterpriseApp.cardActionUnavailable' => 'Nessuna azione eseguibile per ora',
			'enterpriseApp.cardPayloadInvalid' => 'Contenuto della scheda non disponibile',
			'enterpriseApp.groupTitle' => 'Gruppo aziendale',
			'enterpriseApp.groupArchivedBadge' => 'Archiviato',
			'enterpriseApp.groupActionArchive' => 'Archivia',
			'enterpriseApp.groupArchiveTitle' => 'Archivia gruppo aziendale',
			'enterpriseApp.groupArchiveHint' => 'L\'archiviazione è irreversibile: il gruppo diventa invisibile a tutte le API aziendali e non può essere ripristinato.',
			'enterpriseApp.groupActionRename' => 'Rinomina gruppo',
			'enterpriseApp.groupRenameHint' => 'Nuovo nome del gruppo',
			'enterpriseApp.groupMembersTitle' => 'Membri e ruoli',
			'enterpriseApp.groupRoleMember' => 'Membro',
			'enterpriseApp.groupRoleGuest' => 'Ospite',
			'enterpriseApp.groupRoleAdmin' => 'Amministratore',
			'enterpriseApp.groupRoleOwner' => 'Proprietario',
			'enterpriseApp.groupRoleViceOwner' => 'Vice proprietario',
			'enterpriseApp.groupRoleOwnerLocked' => 'Il ruolo di proprietario non può essere modificato né assegnato da un\'applicazione',
			'enterpriseApp.groupOverLimit' => 'Il numero di membri supera il limite di pagina; caricamento interrotto',
			'enterpriseApp.groupEmpty' => 'Nessun gruppo aziendale',
			'enterpriseApp.directoryTitle' => 'Ricerca membri',
			'enterpriseApp.directoryHint' => 'Cerca per nome o matricola',
			'enterpriseApp.directoryEmpty' => 'Nessun membro corrispondente',
			'enterpriseApp.directoryBounded' => 'Rubrica limitata: solo a pagine, nessuna esportazione completa',
			'enterpriseApp.directoryLoadMore' => 'Carica altro',
			'enterpriseApp.directoryEnd' => 'Fine elenco',
			'enterpriseApp.retentionTitle' => 'Conservazione allegati',
			'enterpriseApp.retentionUntil' => ({required Object time}) => 'Conservato fino a ${time}',
			'enterpriseApp.holdNone' => 'Non bloccato',
			'enterpriseApp.holdHeld' => 'Bloccato',
			'enterpriseApp.holdReason' => ({required Object reason}) => 'Motivo del blocco: ${reason}',
			'enterpriseApp.purgeLive' => 'Non eliminato',
			'enterpriseApp.purgePurged' => 'Eliminato',
			'enterpriseApp.retentionNoDelete' => 'I record di governance non possono essere eliminati',
			'enterpriseApp.retentionExtendOnly' => 'La conservazione può solo essere prolungata, mai ridotta',
			'enterpriseApp.purgeBlockedHold' => 'Un blocco è attivo; eliminazione impedita',
			'enterpriseApp.purgeBlockedRetention' => 'La conservazione non è scaduta; eliminazione impedita',
			'enterpriseApp.purgeBlockedPurged' => 'Già eliminato; non reversibile',
			'enterpriseApp.actionRetry' => 'Riprova',
			'enterpriseApp.actionSignIn' => 'Accedi di nuovo',
			'enterpriseApp.error400Title' => 'Richiesta rifiutata',
			'enterpriseApp.error400Hint' => 'Il contenuto inviato non è accettabile. Verifica e riprova.',
			'enterpriseApp.error401Title' => 'Sessione scaduta',
			'enterpriseApp.error401Hint' => 'Accedi di nuovo e riprova.',
			'enterpriseApp.error403Title' => 'Applicazione disattivata',
			'enterpriseApp.error403Hint' => 'Questa applicazione o la sua organizzazione è disattivata. Contatta l\'amministratore.',
			'enterpriseApp.error403ScopeTitle' => 'Ambito insufficiente',
			'enterpriseApp.error403ScopeHint' => 'Le credenziali attuali non hanno l\'ambito richiesto per questa operazione.',
			'enterpriseApp.error403BoundaryTitle' => 'Fuori dal confine aziendale',
			'enterpriseApp.error403BoundaryHint' => 'Questa risorsa non appartiene all\'azienda o allo workspace dell\'applicazione corrente.',
			'enterpriseApp.error404Title' => 'Risorsa non trovata',
			'enterpriseApp.error404Hint' => 'La risorsa non esiste o è fuori dal tuo ambito aziendale accessibile.',
			'enterpriseApp.error409Title' => 'Conflitto di operazione',
			'enterpriseApp.error409Hint' => 'Invio duplicato o stato cambiato. Aggiorna e riprova.',
			'enterpriseApp.error422IdentityTitle' => 'Identità non mappata',
			'enterpriseApp.error422IdentityHint' => 'Questo membro non ha ancora un\'identità esterna collegata. Collega prima l\'identità.',
			'enterpriseApp.error429Title' => 'Troppe richieste',
			'enterpriseApp.error429Hint' => 'Limite di frequenza dell\'API aziendale raggiunto. Riprova più tardi.',
			'enterpriseApp.error500Title' => 'Errore interno del servizio',
			'enterpriseApp.error500Hint' => 'Il servizio è temporaneamente anomalo. Riprova più tardi.',
			'enterpriseApp.error503Title' => 'Servizio non disponibile',
			'enterpriseApp.error503Hint' => 'Il gate di sicurezza aziendale è chiuso. Riprova più tardi.',
			'enterpriseApp.errorUnboundTitle' => 'Questa build non ha un canale aziendale collegato',
			'enterpriseApp.errorUnboundHint' => 'Le API di governance aziendale richiedono una credenziale Root a livello di sistema, che non è mai inclusa nel client. Chiedi al responsabile del deployment di collegare un canale.',
			'enterpriseApp.errorNetworkTitle' => 'Rete non disponibile',
			'enterpriseApp.errorNetworkHint' => 'Controlla la connessione e riprova.',
			'enterpriseApp.errorUnknownTitle' => 'Risultato sconosciuto',
			'enterpriseApp.errorUnknownHint' => 'Il servizio ha restituito un risultato non riconosciuto. Riprova più tardi.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => 'Connessione all\'area aziendale…',
			'enterpriseOa.statusErrorTitle' => 'Impossibile caricare l\'OA',
			'enterpriseOa.statusErrorHint' => 'Errore di rete o servizio temporaneamente non disponibile. Riprova più tardi.',
			'enterpriseOa.statusExpiredTitle' => 'Accesso scaduto',
			'enterpriseOa.statusExpiredHint' => 'Il codice di single sign-on OA è scaduto o è già stato utilizzato. Accedi di nuovo.',
			'enterpriseOa.statusLoggedOutTitle' => 'Disconnesso dall\'OA',
			'enterpriseOa.statusLoggedOutHint' => 'La sessione OA è terminata. È necessario un nuovo single sign-on.',
			'enterpriseOa.statusMismatchTitle' => 'Navigazione fuori dall\'OA aziendale bloccata',
			'enterpriseOa.statusMismatchHint' => 'È stato rilevato un indirizzo non autorizzato. Il caricamento è stato interrotto per proteggere l\'account.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'Bloccato: ${host}',
			'enterpriseOa.statusOa401Title' => 'Sessione OA non autorizzata',
			'enterpriseOa.statusOa401Hint' => 'Il servizio OA ha restituito „non autorizzato“. Accedi di nuovo.',
			'enterpriseOa.actionRetry' => 'Riprova',
			'enterpriseOa.actionRestartSso' => 'Accedi di nuovo',
			'enterpriseOa.webviewSlotHint' => 'Contenitore pagina OA (integrazione in W3)',
			'enterpriseOa.badgeDelegated' => 'Tramite OA',
			'enterpriseOa.markerNoE2ee' => 'Gestito dall\'azienda · non crittografato end-to-end',
			'enterpriseOa.senderVia' => ({required Object origin}) => 'inviato tramite ${origin}',
			'enterpriseOa.ssoIssuing' => 'Richiesta del codice SSO…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'Codice valido per ${seconds} secondi. Accedi presto.',
			'enterpriseOa.workbenchTitle' => 'Area di lavoro',
			'enterpriseOa.inboundTitle' => 'Accesso con identità OA',
			'enterpriseOa.startInbound' => 'Verifica identità con OA',
			'enterpriseOa.accountChoice' => 'Collega un account IMBoy esistente o crea esplicitamente un nuovo account.',
			'enterpriseOa.confirmLink' => 'Conferma il collegamento di questo account',
			'enterpriseOa.useExistingAccount' => 'Accedi a un account IMBoy esistente',
			'enterpriseOa.confirmCreate' => 'Conferma la creazione di un account IMBoy',
			'enterpriseOa.apps' => 'App',
			'enterpriseOa.ssoInboundTitle' => 'Accesso con account di terzi',
			'enterpriseOa.ssoStartInbound' => 'Accedi con l\'account aziendale',
			'error.restartRequired' => 'Riavvio richiesto',
			'error.pleaseCheckNetwork' => 'Controlla le impostazioni di rete.',
			'error.networkTroubleshootingStep1' => '1. Apri impostazioni telefono e mantieni l\'interruttore Wi-Fi attivo.',
			'error.networkTroubleshootingStep2' => '2. Apri impostazioni telefono - Generale - Dati cellulare e mantieni l\'interruttore Dati cellulare attivo.',
			'error.networkTroubleshootingStep3' => '3. Se ancora impossibile connettersi alla rete, verifica se il Wi-Fi connesso dal telefono ha accesso a Internet o contatta l\'operatore di rete.',
			'error.suggestCheckNetwork' => 'Si consiglia di controllare le impostazioni di rete.',
			'error.e2eeErrTimeout' => 'Timeout cifratura. Controlla la rete e riprova.',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => 'Errore di rete, cifratura fallita, messaggio non inviato',
			'error.e2eeErrPolicyNotReady' => 'I criteri di crittografia end-to-end non sono ancora pronti, riprova più tardi',
			'error.liveRoomTitleRequired' => 'Titolo richiesto',
			'group.enterSameGroup' => 'Entra nella stessa chat di gruppo con gli amici vicini',
			'group.enterTheGroup' => 'Entra nel gruppo',
			'group.groupAlias' => 'Il mio nickname nel gruppo',
			'group.groupAlbum' => 'Album di gruppo',
			'group.groupDissolve' => 'Sciogli gruppo',
			'group.groupLeave' => 'Esci dal gruppo',
			'group.groupMembers' => 'Membri gruppo',
			'group.groupName' => 'Nome gruppo',
			'group.mutualGroupsWithHer' => 'Gruppi comuni con lui/lei',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'Ospite d\'onore',
			'group.setAdmin' => 'Imposta come amministratore',
			'group.selectGroup' => 'Seleziona una chat di gruppo',
			'group.sureToDissolveGroup' => 'Sei sicuro di voler sciogliere questo gruppo?',
			'group.sureToLeaveGroup' => 'Sei sicuro di voler uscire da questo gruppo?',
			'group.groupAlbumNameHint' => 'Nome album',
			'group.groupAlbumRenameTitle' => 'Rinomina album',
			'group.groupAlbumRenamed' => 'Album rinominato',
			'group.groupAlbumUnnamed' => 'Album senza nome',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} immagini',
			'group.groupAlbumPhotoIdMissing' => 'ID immagine mancante, dettagli non disponibili',
			'group.groupAlbumPhotoListTitle' => 'Immagini album',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '${count} selezionati',
			'group.groupAlbumPhotoEmpty' => 'Nessuna immagine',
			'group.groupAlbumPhotoUrlMissing' => 'Indirizzo immagine mancante, apertura impossibile',
			'group.groupAlbumPhotoUrlInvalid' => 'Indirizzo immagine non valido',
			'group.groupAlbumPhotoDetailTitle' => 'Dettagli immagine',
			'group.groupAlbumPhotoSetCover' => 'Copertina',
			'group.groupAlbumPhotoPrev' => 'Precedente',
			'group.groupAlbumPhotoLikeCount' => 'Mi piace',
			'group.groupAlbumPhotoCommentCount' => 'Commenti',
			'group.groupAlbumPhotoMyLike' => 'Il mio Mi piace',
			'group.groupAlbumPhotoIdLabel' => 'ID immagine',
			'group.e2eeKeyManagement' => 'Gestione chiavi E2EE',
			'group.e2eeKeyManagementSubtitle' => 'Backup, ripristino e gestione chiavi E2EE',
			'group.e2eeTitle' => 'Crittografia end-to-end',
			'group.e2eeEnableConfirm' => 'Una volta attivata, i messaggi del gruppo saranno crittografati end-to-end e leggibili solo sui dispositivi dei membri. L\'operazione è irreversibile. Attivare?',
			'group.enterGroupChat' => 'Entra nella chat di gruppo',
			'group.groupCreated' => 'Chat di gruppo creata',
			'group.groupCreatedSuccess' => 'Chat di gruppo creata con successo, ti invitiamo a completare le informazioni del gruppo o a entrare direttamente',
			'group.groupInfo' => 'Info chat di gruppo',
			'group.groupMemberRoleLabel' => 'Membro',
			'group.moreActions' => 'Altre azioni',
			'group.noMemberWithRole' => ({required Object roleName}) => 'Nessun ${roleName} per ora',
			'group.perfectionGroupInfo' => 'Completa le info del gruppo',
			'group.touchContactAddMember' => 'Tocca un contatto per aggiungerlo come membro del gruppo',
			'group.transferAndLeave' => 'Trasferisci e esci',
			'group.sureToTransferAndLeave' => 'Trasferirai la proprietà e uscirai dal gruppo. Continuare?',
			'group.transferredButLeaveFailed' => 'Proprietà trasferita, ma uscita non riuscita. Riprova',
			'group.noEligibleSuccessor' => 'Nessun membro disponibile per il trasferimento',
			'group.searchLoadedMembers' => 'Cerca solo tra i membri caricati',
			'groupCategory.title' => 'Categorie di gruppo',
			'groupCategory.createCategory' => 'Crea categoria',
			'groupCategory.categoryName' => 'Nome categoria',
			'groupCategory.noCategory' => 'Nessuna categoria',
			'groupCategory.deleteCategory' => 'Elimina categoria',
			'groupCategory.deleteCategoryConfirm' => 'Eliminare questa categoria ? I gruppi saranno mantenuti.',
			'groupCategory.categoryDeleted' => 'Categoria eliminata',
			'groupCategory.renameCategory' => 'Rinomina categoria',
			'groupCategory.categoryRenamed' => 'Categoria rinominata',
			'groupCategory.renameFailed' => 'Ridenominazione fallita. Riprova.',
			'groupCategory.deleteFailed' => 'Eliminazione fallita. Riprova.',
			'groupCategory.categoryDetailTip' => 'I gruppi di questa categoria si gestiscono dalla lista gruppi tramite « Sposta in categoria »',
			'groupDiscovery.title' => 'Scopri gruppi',
			'groupDiscovery.searchHint' => 'Cerca gruppi pubblici',
			'groupDiscovery.allCategories' => 'Tutte',
			'groupDiscovery.sortPopular' => 'Popolari',
			'groupDiscovery.sortNewest' => 'Più recenti',
			'groupDiscovery.emptyTitle' => 'Nessun gruppo pubblico per ora, torna a trovarci più tardi',
			'groupDiscovery.searchEmpty' => 'Nessun gruppo pubblico corrispondente',
			'groupList.attrAll' => 'Tutto',
			'groupList.attrOwner' => 'Creati',
			'groupList.attrManager' => 'Gestiti',
			'groupList.attrJoin' => 'Uniti',
			'groupList.refresh' => 'Aggiorna',
			'groupSchedule.title' => 'Eventi di gruppo',
			'groupSchedule.createSchedule' => 'Crea evento',
			'groupSchedule.scheduleTitle' => 'Titolo evento',
			'groupSchedule.selectDate' => 'Scegli data',
			'groupSchedule.selectTime' => 'Scegli ora',
			'groupSchedule.location' => 'Luogo',
			'groupSchedule.noSchedule' => 'Nessun evento',
			'groupSchedule.startTime' => 'Inizio',
			'groupSchedule.endTime' => 'Fine',
			'groupSchedule.participants' => 'Partecipanti',
			'groupSchedule.statusCancelled' => 'Annullato',
			'groupSchedule.statusInProgress' => 'In corso',
			'groupSchedule.statusNotStarted' => 'Non iniziato',
			'groupSchedule.statusEnded' => 'Terminato',
			'groupSchedule.cancelSuccess' => 'Evento annullato',
			'groupSchedule.cancelFailed' => 'Annullamento fallito. Riprova più tardi.',
			'groupSchedule.confirmAttend' => 'Partecipa',
			'groupSchedule.declineAttend' => 'Rifiuta',
			'groupSchedule.cancelSchedule' => 'Annulla evento',
			'groupSchedule.scheduleIdMissing' => 'ID evento mancante, dettagli non disponibili',
			'groupSchedule.untitledSchedule' => 'Evento senza titolo',
			'groupSchedule.cardViewAndAttend' => 'Vedi dettagli e conferma',
			'groupSchedule.allParticipants' => ({required Object count}) => 'Tutti i partecipanti (${count})',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total} partecipano',
			'groupSchedule.cardViewDetail' => 'Vedi dettagli',
			'groupSchedule.collapseParticipants' => 'Comprimi',
			'groupSchedule.duration' => ({required Object minutes}) => 'Durata prevista: ${minutes} minuti',
			'groupSchedule.hintToday' => 'Oggi',
			'groupSchedule.hintTomorrow' => 'Domani',
			'groupSchedule.organizer' => 'Organizzatore',
			'groupSchedule.participantAttending' => 'Partecipa',
			'groupSchedule.participantDeclined' => 'Rifiutato',
			'groupSchedule.participantPending' => 'In attesa',
			'groupSchedule.remindBefore' => ({required Object minutes}) => 'Promemoria ${minutes} minuti prima dell\'inizio',
			'groupSchedule.sectionLater' => 'Più tardi',
			'groupSchedule.sectionThisWeek' => 'Questa settimana',
			'groupSchedule.sectionToday' => 'Oggi',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => 'Inizia ${hint} alle ${time}',
			'groupTag.title' => 'Tag di gruppo',
			'groupTag.addTag' => 'Aggiungi tag',
			'groupTag.tagName' => 'Nome tag',
			'groupTag.noTag' => 'Nessun tag',
			'groupTag.removeTitle' => 'Rimuovi tag',
			'groupTag.removeConfirm' => 'Rimuovere questo tag ?',
			'groupTask.title' => 'Attività',
			'groupTask.createTask' => 'Crea attività',
			'groupTask.editTask' => 'Modifica attività',
			'groupTask.taskTitle' => 'Titolo dell\'attività',
			'groupTask.taskDescription' => 'Descrizione',
			'groupTask.deadline' => 'Scadenza',
			'groupTask.noDeadline' => 'Senza scadenza',
			'groupTask.noTask' => 'Nessuna attività',
			'groupTask.all' => 'Tutte',
			'groupTask.pending' => 'In corso',
			'groupTask.completed' => 'Completate',
			'groupTask.taskSubmitted' => 'Attività inviata',
			'groupTask.submitTask' => 'Invia attività',
			'groupTask.overdue' => 'In ritardo',
			'groupTask.daysLeft' => ({required Object days}) => 'Scadenza tra ${days} gg',
			'groupTask.hoursLeft' => ({required Object hours}) => 'Scadenza tra ${hours} h',
			'groupTask.dueSoon' => 'Scadenza vicina',
			'groupTask.submitFailed' => 'Invio fallito. Riprova più tardi.',
			'groupTask.pendingReview' => 'In attesa di revisione',
			'groupTask.taskIdMissing' => 'ID attività mancante, dettagli non disponibili',
			'groupTask.taskIdMissingSubmit' => 'ID attività mancante, invio impossibile',
			'groupTask.publishedAt' => ({required Object time}) => 'Pubblicato ${time}',
			'groupTask.completedAt' => ({required Object time}) => 'Completato ${time}',
			'groupVote.title' => 'Sondaggio di gruppo',
			'groupVote.createVote' => 'Crea sondaggio',
			'groupVote.voteTitle' => 'Titolo sondaggio',
			'groupVote.noVote' => 'Nessun sondaggio',
			'groupVote.voteEnded' => 'Sondaggio chiuso',
			'groupVote.totalVotes' => ({required Object count}) => '${count} voti in totale',
			'groupVote.voteSuccess' => 'Voto registrato',
			'groupVote.cancelVoteSuccess' => 'Voto ritirato',
			'groupVote.eachOptionPerLine' => 'Un\'opzione per riga',
			'groupVote.statusInProgress' => 'In corso',
			'groupVote.updateVote' => 'Modifica sondaggio',
			'groupVote.cancelMyVote' => 'Ritira il mio voto',
			'groupVote.voteIdMissing' => 'ID sondaggio mancante, dettagli non disponibili',
			'groupVote.participantCount' => ({required Object count}) => 'Partecipanti: ${count}',
			'groupVote.singleChoice' => 'Scelta singola',
			'groupVote.multipleChoice' => 'Scelta multipla',
			'groupVote.endVote' => 'Chiudi il voto',
			'groupVote.alreadyVoted' => 'Votato',
			'groupVote.selectedCount' => ({required Object count}) => '${count} selezionati',
			'groupVote.voteCount' => ({required Object count}) => '${count} voti',
			'main.totalAssets' => 'Attivi totali',
			'main.album' => 'Foto',
			'main.appSize' => 'Dimensione app',
			'main.arSa' => 'Arabo (Arabia Saudita)',
			'main.audio' => 'Audio',
			'main.barcodeFound' => 'Codice a barre trovato!',
			'main.botQianFan' => 'Robot Qianfan',
			'main.liveRoomWhipLabel' => 'URL di trasmissione WHIP',
			'main.liveRoomWhepLabel' => 'URL di ricezione WHEP',
			'main.cache' => 'Cache',
			'main.camera' => 'Fotocamera',
			'main.changeParam' => ({required Object param}) => 'Modifica ${param}',
			'main.chooseFromAlbum' => 'Scegli dalla galleria',
			'main.clean' => 'Pulisci',
			'main.codeSentToParam' => ({required Object param}) => 'Codice di verifica inviato a ${param}',
			'main.collected' => 'Raccolto',
			'main.completed' => 'Completato',
			'main.copied' => 'Copiato',
			'main.darkModel' => 'Modalità scura',
			'main.deDd' => 'Tedesco (Germania)',
			'main.disable' => 'Disabilita',
			'main.enUs' => 'Inglese (Stati Uniti)',
			'main.enable' => 'Abilita',
			'main.expired' => 'Scaduto',
			'main.e2eeCollectRotating' => 'Rotazione delle chiavi in corso, riprova più tardi',
			'main.e2eeCollectUnsupported' => 'Il server non supporta ancora i preferiti crittografati end-to-end, aggiorna il server',
			'main.favorites' => 'Preferiti',
			'main.female' => 'Donna',
			'main.followSystem' => 'Segui sistema',
			'main.frFr' => 'Francese (Francia)',
			'main.from' => 'Da',
			'main.good' => 'Ottimo',
			'main.hangup' => 'Riaggancia',
			'main.iAm' => 'Io sono',
			'main.itIt' => 'Italiano (Italia)',
			'main.jaJp' => 'Giapponese (Giappone)',
			'main.keepSecret' => 'Segreto',
			'main.lastActiveTime' => 'Orario attività recente',
			'main.lastSeenHide' => 'Nascondi stato online',
			'main.lastSeenNever' => 'Mai online',
			'main.lastSeenWeeksAgo' => ({required Object param}) => 'Online ${param} settimane fa',
			'main.lastSeenExactTime' => ({required Object param}) => 'Online l\'ultima volta ${param}',
			'main.licenseAgreement' => '«Accordo di licenza software e servizi»',
			'main.loudspeaker' => 'Altoparlante',
			'main.makeYourselfInvisible' => 'Renditi invisibile',
			'main.makeYourselfVisible' => 'Renditi visibile',
			'main.male' => 'Uomo',
			'main.manage' => 'Gestisci',
			'main.markStar' => 'Preferito',
			'main.multiSelect' => 'Selezione multipla',
			'main.myFavorites' => 'I miei preferiti',
			'main.myLive' => 'Il mio live',
			'main.name' => 'Nome',
			'main.numUnit' => ({required Object param}) => '${param} elementi',
			'main.openInBrowser' => 'Apri nel browser',
			'main.or' => 'Oppure',
			'main.otherParty' => 'Altra parte',
			'main.packageSize' => 'Dimensione pacchetto',
			'main.peerHasHungUp' => 'L\'altra parte ha riagganciato',
			'main.play' => 'Riproduci',
			'main.pleaseInputParam' => ({required Object param}) => 'Inserisci ${param}',
			'main.pleaseSelect' => 'Seleziona',
			'main.quote' => 'Cita',
			'main.recentlyUsed' => 'Usato di recente',
			'main.releaseEnd' => 'Rilascia per finire',
			'main.memberDetail' => 'Dettagli del membro',
			'main.replied' => 'Risposto',
			'main.ringing' => 'Sta squillando...',
			'main.ruRu' => 'Russo (Russia)',
			'main.selectedCount' => ({required Object count}) => 'Selezionato (${count})',
			'main.selected' => 'Selezionato',
			'main.sent' => 'Inviato',
			'main.sentByMe' => 'Inviato da me',
			'main.setParam' => ({required Object param}) => 'Imposta ${param}',
			'main.setting' => 'Impostazioni',
			'main.siginQ' => 'Hai già un account?',
			'main.source' => 'Fonte',
			'main.speakingTooShort' => 'Messaggio vocale troppo breve',
			'main.speed' => 'Velocità',
			'main.stillNeeded' => 'Ancora necessario',
			'main.storageSpace' => 'Spazio di archiviazione',
			'main.text' => 'Testo',
			'main.thisWeek' => 'Questa settimana',
			'main.titleMine' => 'Io',
			'main.tooBad' => 'Troppo brutto',
			'main.tryAgainQ' => 'Vuoi riprovare?',
			'main.type' => 'Tipo',
			'main.unanswered' => 'Senza risposta',
			'main.unnamed' => 'Senza nome',
			'main.usedSpace' => 'Spazio utilizzato',
			'main.you' => 'Tu',
			'main.zhCn' => 'Cinese semplificato',
			'main.zhHant' => 'Cinese tradizionale',
			'main.bound' => 'Collegato',
			'main.correct' => 'Corretto',
			'main.pendingInput' => 'In attesa di input',
			'main.lengthCheck' => 'Controllo lunghezza',
			'main.bugReport' => 'Segnalazione errore',
			'main.deleting' => 'Eliminazione in corso...',
			'main.publish' => 'Pubblica',
			'main.privacyPolicy' => 'Informativa sulla privacy',
			'main.termsOfService' => 'Termini di servizio',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'Predefinito di sistema',
			'main.gradientBlue' => 'Blu sfumato',
			'main.gradientPurple' => 'Viola sfumato',
			'main.copiedToClipboard' => 'Copiato negli appunti',
			'main.destroyTime' => 'Tempo di distruzione',
			'main.previewEffect' => 'Effetto anteprima',
			'main.thisIsTitleText' => 'Questo è testo titolo',
			'main.thisIsAuxiliaryText' => 'Questo è testo ausiliario',
			'main.toBeCompleted' => 'Da completare',
			'main.availableCount' => 'Disponibile',
			'main.mostUsed' => 'Più usati',
			'main.school' => 'Scuola',
			'main.hobbiesAndInterests' => 'Hobby & Interessi',
			'main.interests' => 'Interessi',
			'main.selectFromAlbum' => 'Seleziona dalla galleria',
			'main.volumeUp' => 'Volume su',
			'main.volumeDown' => 'Volume giù',
			'main.fastRewind' => ({required Object seconds}) => 'Indietro veloce ${seconds} secondi',
			'main.pleaseTryAgain' => 'Riprova',
			'main.secret' => 'Segreto',
			'main.takePhoto' => 'Scatta foto',
			'main.deletingInProgressPleaseWait' => 'Eliminazione in corso, attendere...',
			'main.collecting' => 'Raccolta in corso...',
			'main.user' => 'Utente',
			'main.recommended' => 'Consigliato',
			'main.larger' => 'Più grande',
			'main.fillIn' => 'Compila',
			'main.msgProtectedByComplianceKey' => 'Messaggio protetto da chiave di conformità',
			'main.inviterLabel' => ({required Object uid}) => 'Invitato da: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => 'Invitato: ${uid}',
			'main.mySentTab' => 'Inviati',
			'main.reject' => 'Rifiuta',
			'main.myOrders' => 'Ordini',
			'main.purchaseUnlockHint' => 'Dopo l\'acquisto, accedi allo storico e agli aggiornamenti del canale.',
			'main.payingDots' => 'Pagamento...',
			'main.purchaseAndUnlock' => 'Acquista e sblocca',
			'main.orderDetail' => 'Dettagli ordine',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => 'Importo: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => 'Prezzo: ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'Gestione chiavi E2EE',
			'main.e2eeRecoveryMethods' => 'Metodi di ripristino',
			'main.e2eeDangerousOps' => 'Operazioni sensibili',
			'main.e2eeKeyIdLabel' => 'ID chiave',
			'main.e2eeWarnIrreversible' => '• Operazione irreversibile',
			'main.e2eeWarnNeedRestoreOrNew' => '• Ripristina da backup o genera una nuova chiave',
			'main.gotIt' => 'Capito',
			'main.webQRLoggingIn' => 'Accesso...',
			'main.webQRExpired' => 'QR code scaduto',
			'main.webQRRefresh' => 'Aggiorna QR code',
			'main.webSwitchToQR' => 'Accesso via QR code',
			'main.e2eeErrDefault' => 'E2EE fallito, messaggio non inviato',
			'main.e2eeErrPeerDeviceNotReady' => 'La configurazione di sicurezza del dispositivo di alcuni membri non è completata, messaggio non inviato; riprova più tardi',
			'main.liveRoomTitleLabel' => 'Titolo live',
			'main.liveRoomTitleHint' => 'Titolo live',
			'main.lightModel' => 'Modalità chiara',
			'main.complianceKeyInfoAlgorithm' => 'Algoritmo',
			'main.complianceKeyInfoChangedWarning' => '⚠️ La chiave pubblica di conformità distribuita dal server non corrisponde al pin locale! Se non si tratta di una rotazione intenzionale dell\'amministratore, contatta subito l\'amministratore e smetti di inviare messaggi cifrati.',
			'main.complianceKeyInfoFetchedAt' => 'Ora di recupero',
			'main.complianceKeyInfoFingerprint' => 'Impronta della chiave pubblica',
			'main.complianceKeyInfoHint' => 'La chiave di audit di conformità è usata per la doppia cifratura della modalità compliance_e2ee. Se l\'impronta sopra non corrisponde a quella pubblicata dall\'amministratore, il server potrebbe essere stato manomesso.',
			'main.complianceKeyInfoKeyId' => 'ID chiave',
			'main.complianceKeyInfoLocalPin' => 'Pin locale (TOFU)',
			'main.complianceKeyInfoPinnedAt' => 'Ora del pin',
			'main.complianceKeyInfoPinnedNone' => 'Non ancora bloccato (verrà bloccato automaticamente al prossimo recupero)',
			'main.complianceKeyInfoRefreshFailed' => 'Recupero non riuscito, controlla la rete e riprova',
			'main.complianceKeyInfoServerKey' => 'Chiave pubblica distribuita dal server',
			'main.complianceKeyInfoTitle' => 'Chiave di audit di conformità',
			'main.e2eeErrComplianceChanged' => 'La chiave di audit di conformità è cambiata, messaggio non inviato; conferma la rotazione e riprova',
			'main.e2eeErrComplianceUnavailable' => 'Chiave di conformità temporaneamente non disponibile, messaggio non inviato; riprova più tardi',
			'main.e2eeErrComplianceExpired' => 'La chiave di conformità è scaduta, contatta l\'amministratore',
			'main.complianceKeyRotationConfirmed' => 'Rotazione della chiave di conformità confermata, puoi inviare nuovamente il messaggio',
			'main.complianceKeyRotationNoPending' => 'Nessuna modifica della chiave in attesa di conferma',
			'main.e2eeErrDeviceNotReady' => 'Questo dispositivo non ha completato l\'inizializzazione di sicurezza; esci, accedi di nuovo e riprova',
			'main.e2eeErrProtocolMismatch' => 'Configurazione del protocollo di cifratura anomala; aggiorna l\'app e riprova',
			'main.e2eeErrPeerSuiteUnsupported' => 'Il dispositivo del destinatario non supporta la suite di cifratura richiesta, messaggio non inviato. Chiedi di aggiornare l\'app e riprova',
			'main.e2eeErrSessionExportFailed' => 'Generazione della chiave di sessione di gruppo non riuscita; riprova più tardi',
			'main.safetyNumberCopied' => 'Copiato',
			'main.safetyNumberCopy' => 'Copia',
			'main.safetyNumberHint' => 'Confronta il codice di sicurezza con l\'altro di persona o al telefono. Se corrisponde, le vostre comunicazioni non sono intercettate da un attacco man-in-the-middle; se non corrisponde, interrompi subito la conversazione e verifica l\'identità dell\'altro tramite un altro canale. Lo stato di verifica è salvato solo su questo dispositivo.',
			'main.safetyNumberMarkVerified' => 'Segna come verificato',
			'main.safetyNumberMarkedVerified' => 'Segnato come verificato',
			'main.safetyNumberNoDevices' => 'L\'altro non ha ancora attivato la crittografia end-to-end',
			'main.safetyNumberPeerDevice' => 'Dispositivo dell\'altro',
			'main.safetyNumberReportRejected' => 'Il server ha rifiutato l\'evento di verifica (firma/validità non corrispondenti), non segnato',
			'main.safetyNumberReportUnavailable' => 'Impossibile ottenere le informazioni del dispositivo, non riportato',
			'main.safetyNumberVerified' => '✓ Verificato',
			'main.safetyNumberNotVerified' => 'Non verificato',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} dispositivo/i',
			'main.safetyNumberReporting' => 'Invio del risultato della verifica in corso...',
			'main.safetyNumberTitle' => 'Verifica del codice di sicurezza',
			'main.safetyNumberVerifyFailed' => 'Impossibile ottenere il codice di sicurezza, riprova più tardi',
			'main.complianceKeyNotConfigured' => 'Nessuna chiave di audit di conformità configurata per questo deployment',
			'main.mineContent' => 'I miei contenuti',
			'main.mineCommonEntries' => 'Accesso rapido',
			'main.mineManagementSupport' => 'Gestione e assistenza',
			'main.mineSettingsSupport' => 'Impostazioni e assistenza',
			'main.mineStorageUsage' => 'Gestisci spazio',
			'mention.mentionAll' => 'Tutti',
			'mention.mentionAllHint' => 'Notifica tutti i membri del gruppo',
			'mention.noMatchedMember' => 'Nessun membro corrispondente',
			'mention.title' => '@Menzioni',
			'mention.noMention' => 'Nessuna @menzione',
			'mention.allRead' => 'Segna tutto letto',
			'mention.mentionAllDenied' => 'Solo gli amministratori possono @tutti',
			'mention.navInfoMissing' => 'Posizione messaggio mancante, navigazione impossibile',
			'mention.pickButtonTooltip' => 'Menziona membro',
			'momentFriendPicker.confirm' => 'Fatto',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => 'Fatto (${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '${count} selezionati',
			'momentFriendPicker.emptyFriends' => 'Nessun amico',
			'momentFriendPicker.tagLoadFailed' => 'Caricamento tag fallito',
			'momentFriendPicker.searchHint' => 'Cerca amico',
			'momentNotify.title' => 'Interazioni',
			'momentNotify.emptyTitle' => 'Nessuna nuova notifica',
			'momentNotify.emptyHint' => 'I « Mi piace » e i commenti degli amici appaiono qui',
			'momentNotify.actionLike' => 'ha messo mi piace al tuo momento',
			'momentNotify.actionComment' => 'ha commentato',
			'momentNotify.markAllRead' => 'Segna tutto letto',
			'momentNotify.clearAll' => 'Cancella tutto',
			'momentNotify.clearConfirmTitle' => 'Cancellare tutte le notifiche ?',
			'momentNotify.clearConfirmMessage' => 'Operazione irreversibile',
			'momentNotify.confirm' => 'OK',
			'momentNotify.cancel' => 'Annulla',
			'momentNotify.delete' => 'Elimina',
			'momentNotify.loadFailed' => 'Caricamento fallito. Riprova più tardi.',
			'organization.common.moreActions' => 'Altre azioni',
			'organization.common.rename' => 'Rinomina',
			'organization.common.close' => 'Chiudi',
			'organization.common.reload' => 'Ricarica',
			'organization.common.createFailed' => 'Creazione non riuscita',
			'organization.common.addFailed' => 'Aggiunta non riuscita',
			'organization.common.confirmArchive' => 'Conferma archiviazione',
			'organization.common.forbidden403' => 'Non sei autorizzato a eseguire questa azione (403)',
			'organization.common.noMembers' => 'Nessun membro',
			'organization.common.targetUidHint' => 'UID dell\'altro utente (numerico)',
			'organization.common.uidMustBePositive' => 'L\'UID utente deve essere un intero positivo',
			'organization.common.loading' => 'Caricamento…',
			'organization.common.loadMore' => 'Carica altri',
			'organization.common.orgStatusPending' => 'In revisione',
			'organization.common.orgStatusRejected' => 'Revisione non superata',
			'organization.home.createOrg' => 'Crea organizzazione',
			'organization.home.orgNameLabel' => 'Nome organizzazione (1-200 caratteri)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => 'Creazione non riuscita: ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => 'Inviato. In attesa di revisione da parte del team operativo; l\'azienda potrà essere utilizzata normalmente una volta approvata',
			'organization.home.tabOrg' => 'Organizzazioni',
			'organization.home.myInvitations' => 'I miei inviti',
			'organization.home.emptyHint' => 'Non hai ancora aderito a nessuna organizzazione\nTrascina in basso per aggiornare o tocca in alto a destra per crearne una',
			'organization.detail.leaveOrg' => 'Lascia organizzazione',
			'organization.detail.leaveOrgBody' => 'L’uscita revoca l’accesso a directory, gruppi, canali e file. I file vengono conservati. Per rientrare serve un invito.',
			'organization.detail.leaveFailed' => 'Uscita non riuscita',
			'organization.detail.leaveOwnerHint' => 'Trasferisci la proprietà dell’organizzazione prima di uscire',
			'organization.detail.leaveCleanupFailed' => 'Uscita completata, ma le preferenze locali non sono state cancellate. Riavvia e verifica lo spazio',
			'organization.detail.title' => 'Dettagli organizzazione',
			'organization.detail.notFound' => 'Organizzazione non trovata',
			'organization.detail.archiveOrg' => 'Archivia organizzazione',
			'organization.detail.archiveConfirmBody' => 'Dopo l\'archiviazione l\'organizzazione passa in sola lettura; ogni operazione di scrittura viene rifiutata (fail-closed), solo il ripristino (restore) la sblocca. Membri e dati non vengono eliminati.',
			'organization.detail.restoreOrg' => 'Ripristina organizzazione',
			'organization.detail.restoreConfirmBody' => 'Dopo il ripristino l\'organizzazione torna allo stato active e le scritture vengono riaperte.',
			'organization.detail.confirmRestore' => 'Conferma ripristino',
			'organization.detail.restoreFailed' => 'Ripristino non riuscito',
			'organization.detail.archiveFailed' => 'Archiviazione non riuscita',
			'organization.detail.renameOrgTitle' => 'Rinomina organizzazione',
			'organization.detail.renameOrgLabel' => 'Nome organizzazione (1-200 caratteri)',
			'organization.detail.renameAction' => 'Rinomina',
			'organization.detail.renameFailed' => 'Rinomina non riuscita',
			'organization.detail.deletionPreflight' => 'Preverifica eliminazione account',
			'organization.detail.deletionPreflightDesc' => 'Vedi quali domini dipendenti bloccano l\'eliminazione di questo account',
			'organization.detail.observedAt' => ({required Object ts}) => 'Osservato alle: ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => 'Domini dipendenti coperti: ${domains}',
			'organization.detail.noBlockers' => 'Nessun blocco',
			'organization.detail.blockers' => 'Blocchi:',
			'organization.detail.factUnavailable' => 'Fatti dei domini dipendenti non disponibili, preverifica di eliminazione rifiutata (fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => 'Preverifica non riuscita: ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => 'Il mio ruolo: ${role} · Stato: ${status}',
			'organization.detail.archivedBadge' => 'Organizzazione archiviata (sola lettura)',
			'organization.detail.archivedHint' => 'Durante l\'archiviazione ogni scrittura viene rifiutata; è disponibile solo il ripristino',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'Workspace predefinito: ${id}',
			'organization.detail.defaultWsUnset' => 'Workspace predefinito: non impostato',
			'organization.detail.defaultWsNote' => 'Solo un fatto di puntamento; non rappresenta alcuna appartenenza al workspace',
			'organization.detail.memberList' => 'Membri',
			'organization.detail.memberListRestricted' => 'Membri (visibili solo a owner/admin)',
			'organization.detail.invitationManage' => 'Gestione inviti',
			'organization.detail.invitationManageRestricted' => 'Gestione inviti (solo owner/admin)',
			'organization.detail.deptEntry' => 'Elenco dipartimenti',
			'organization.detail.deptEntryRestricted' => 'Elenco dipartimenti (gestione solo per i ruoli autorizzati)',
			'organization.detail.more' => 'Altro',
			'organization.detail.archiveEntrySubtitle' => 'Passa in sola lettura; ripristinabile in qualsiasi momento',
			'organization.detail.restoreEntrySubtitle' => 'Torna a active',
			'organization.members.title' => 'Membri',
			'organization.members.loadMoreFailed' => ({required Object err}) => 'Caricamento di altri elementi non riuscito: ${err}',
			'organization.members.changeRole' => 'Cambia ruolo',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => 'Il ruolo di «${name}» passerà da ${from} a ${to}.',
			'organization.members.confirmChange' => 'Conferma modifica',
			'organization.members.changeRoleFailed' => 'Modifica del ruolo non riuscita',
			'organization.members.removeMember' => 'Rimuovi membro',
			'organization.members.removeMemberBody' => ({required Object name}) => '«${name}» verrà rimosso da questa organizzazione. Il suo account non verrà eliminato.',
			'organization.members.confirmRemove' => 'Conferma rimozione',
			'organization.members.removeFailed' => 'Rimozione non riuscita',
			'organization.members.transferOwner' => 'Trasferisci proprietà',
			'organization.members.transferOwnerBody' => ({required Object name}) => 'Un\'organizzazione ha un solo owner (C04): conferma di rendere «${name}» proprietario.\nVerrai degradato ad admin/membro normale. Questa operazione incide direttamente sul controllo dell\'organizzazione.',
			'organization.members.confirmTransfer' => 'Conferma trasferimento',
			'organization.members.transferFailed' => 'Trasferimento non riuscito',
			'organization.members.demoteToMember' => 'Degrada a membro',
			'organization.members.promoteToAdmin' => 'Promuovi ad admin',
			'organization.members.transferOwnerTo' => ({required Object name}) => 'Trasferisci la proprietà a «${name}»',
			'organization.members.ownerCannotChangeHere' => 'L\'owner non si cambia qui; usa «Trasferisci proprietà»',
			'organization.members.viewDetail' => 'Vedi profilo',
			'organization.members.suspendMember' => 'Sospendi membro',
			'organization.members.suspendBody' => ({required Object name}) => 'Sospendi l\'accesso di ${name} a questa organizzazione (immediato; account personale e altre organizzazioni non interessati). Ripristinabile in qualsiasi momento.',
			'organization.members.confirmSuspend' => 'Conferma sospensione',
			'organization.members.suspendFailed' => 'Sospensione non riuscita',
			'organization.members.restoreMember' => 'Ripristina membro',
			'organization.members.restoreBody' => ({required Object name}) => 'Ripristina l\'accesso di ${name} a questa organizzazione.',
			'organization.members.confirmRestoreMember' => 'Conferma ripristino',
			'organization.members.restoreFailed' => 'Ripristino non riuscito',
			'organization.members.offboardMember' => 'Uscita (definitiva)',
			'organization.members.offboardBody' => ({required Object name}) => '${name} uscirà da questa organizzazione: removed è uno stato finale irreversibile; rientrare richiede un nuovo invito.',
			'organization.members.confirmOffboard' => 'Conferma uscita',
			'organization.members.offboardFailed' => 'Uscita non riuscita',
			'organization.members.empty' => 'Nessun membro',
			'organization.invitations.inviteMember' => 'Invita membro',
			'organization.invitations.invitationCreated' => 'Invito creato',
			'organization.invitations.tokenOnceNotice' => 'Il token di ritiro viene mostrato una sola volta; copialo subito e consegnalo al destinatario fuori dall\'app:',
			'organization.invitations.tokenCopied' => 'Token copiato',
			'organization.invitations.copyToken' => 'Copia token',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => 'Invito non riuscito: ${msg} (${code})',
			'organization.invitations.acceptTitle' => 'Accetta invito',
			'organization.invitations.acceptBody' => ({required Object orgId}) => 'Accettando entrerai nell\'organizzazione ${orgId}.\nL\'invito è monouso; l\'appartenenza fa fede lato server.',
			'organization.invitations.confirmAccept' => 'Accetta',
			'organization.invitations.acceptFailed' => 'Accettazione non riuscita',
			'organization.invitations.rejectTitle' => 'Rifiuta invito',
			'organization.invitations.rejectBody' => 'Una volta rifiutato, l\'invito entra in stato terminale e non può più essere accettato.',
			'organization.invitations.confirmReject' => 'Conferma rifiuto',
			'organization.invitations.rejectFailed' => 'Rifiuto non riuscito',
			'organization.invitations.revokeTitle' => 'Revoca invito',
			'organization.invitations.revokeBody' => 'Una volta revocato, l\'invito entra in stato terminale e l\'utente destinatario non potrà più accettarlo con il token.',
			'organization.invitations.confirmRevoke' => 'Conferma revoca',
			'organization.invitations.revokeFailed' => 'Revoca non riuscita',
			'organization.invitations.myInvitations' => 'I miei inviti',
			'organization.invitations.manageInvitations' => 'Gestione inviti',
			'organization.invitations.createInvitation' => 'Crea invito',
			'organization.invitations.empty' => 'Nessun invito',
			'organization.invitations.emptyRecord' => 'Nessun record di invito',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => 'Organizzazione ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => 'Invito ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => 'Destinatario ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => 'Tocca un invito per accettarlo direttamente: nessun token richiesto;\ndopo l\'accettazione l\'appartenenza fa fede lato server.',
			'organization.invitations.revokeAction' => 'Revoca',
			'organization.invitations.acceptAction' => 'Accetta invito',
			'organization.invitations.rejectAction' => 'Rifiuta',
			'organization.departments.title' => 'Gestione dei reparti',
			'organization.departments.statusLine' => ({required Object status}) => 'Stato: ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'Membro ${userId}',
			'organization.departments.viewForbiddenDetail' => 'Non hai accesso a questo dipartimento (solo membri attivi di questa organizzazione)',
			'organization.departments.viewForbidden' => 'Nessun accesso (solo membri attivi di questa organizzazione)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => 'Caricamento del dipartimento non riuscito: ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => 'Caricamento del dipartimento non riuscito: ${err}',
			'organization.departments.createSubHere' => 'Crea qui un sottodipartimento',
			'organization.departments.movePickParent' => 'Sposta (scegli nuovo dipartimento padre)',
			'organization.departments.addMemberByUid' => 'Aggiungi membro (per UID)',
			'organization.departments.archiveDept' => 'Archivia dipartimento',
			'organization.departments.createRootDept' => 'Crea dipartimento radice',
			'organization.departments.deptNameLabel' => 'Nome dipartimento',
			'organization.departments.createUnder' => ({required Object parent}) => 'Crea sotto «${parent}»',
			'organization.departments.renameDept' => 'Rinomina dipartimento',
			'organization.departments.newNameLabel' => 'Nuovo nome',
			'organization.departments.renameFailed' => 'Rinomina non riuscita',
			'organization.departments.moveDept' => 'Sposta dipartimento',
			'organization.departments.rootLevel' => 'Radice dell’organizzazione',
			'organization.departments.moveFailed' => 'Spostamento non riuscito',
			'organization.departments.addDeptMember' => 'Aggiungi membro del dipartimento',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => 'Dopo l\'archiviazione di «${name}», il dipartimento passa in sola lettura (le appartenenze vengono conservate).',
			'organization.departments.archiveFailed' => 'Archiviazione non riuscita',
			'organization.departments.emptyWithHint' => 'Nessun dipartimento: tocca in alto a destra per crearne uno',
			'organization.departments.empty' => 'Nessun dipartimento',
			'organization.departments.emptySubtitle' => 'Modello di appartenenza multipla: uno stesso membro può appartenere a più dipartimenti; i membri di un dipartimento devono prima essere membri di questa organizzazione.',
			'organization.departments.casConflictHint' => 'Il dipartimento è stato modificato contemporaneamente; l\'albero più recente è stato ricaricato, riprova.',
			'organization.departments.expandNode' => ({required Object name}) => 'Espandi "${name}"',
			'organization.departments.collapseNode' => ({required Object name}) => 'Comprimi "${name}"',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'Rimuovi il membro ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'Il membro ${userId} sarà rimosso da "${name}". La sua adesione all\'organizzazione e i ruoli negli altri dipartimenti non sono interessati (modello di appartenenza multipla).',
			'organization.departments.removeMemberFailed' => 'Rimozione del membro dal dipartimento non riuscita',
			'organization.departments.confirmRemoveMember' => 'Conferma rimozione',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => 'Imposta ${userId} come amministratore del dipartimento',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => 'Revoca l\'amministratore del dipartimento a ${userId}',
			'organization.departments.setAdminFailed' => 'Impostazione dell\'amministratore del dipartimento non riuscita',
			'organization.departments.memberGovernActions' => 'Azioni di governance dei membri',
			'organization.picker.title' => 'Cambia azienda',
			'organization.picker.switchEnterprise' => 'Cambia azienda',
			'organization.picker.switchFailed' => 'Cambio non riuscito',
			'organization.picker.switchFailedRecovered' => 'Cambio non riuscito; selezione precedente ripristinata',
			'organization.picker.noneSelected' => 'Nessuna azienda selezionata',
			'organization.picker.emptyHint' => 'Non hai ancora aderito ad alcuna azienda.\nTocca «Partecipa a un\'azienda» qui sotto e inserisci il codice invito',
			'organization.picker.joinEnterprise' => 'Partecipa a un\'azienda',
			'organization.picker.joinOrgIdLabel' => 'ID azienda',
			'organization.picker.joinOrgIdHint' => 'Fornito da un amministratore dell\'azienda (ID numerico)',
			'organization.picker.joinOrgIdInvalid' => 'Inserisci un ID azienda valido (numerico)',
			'organization.picker.joinCodeLabel' => 'Codice invito dell\'azienda',
			'organization.picker.joinSubmit' => 'Partecipa',
			'organization.picker.joinInvalidCode' => 'Il codice invito dell\'azienda non è valido o è stato revocato',
			'organization.picker.joinExpiredCode' => 'Il codice invito dell\'azienda è scaduto',
			'organization.picker.joinFailed' => ({required Object msg}) => 'Adesione non riuscita: ${msg}',
			'organization.picker.joinScanQr' => 'Unisciti con QR code',
			'organization.picker.joinCodeOnlyHint' => 'Inserisci il codice di invito a 8 caratteri',
			'organization.picker.joinConfirmTitle' => 'Conferma adesione',
			'organization.picker.joinConfirmWith' => ({required Object name}) => 'Stai per entrare in "${name}"',
			'organization.picker.joinConfirmWithRole' => ({required Object name, required Object role}) => 'Entrare in "${name}" come ${role}?',
			'organization.picker.joinRoleMember' => 'Membro standard',
			'organization.picker.joinRoleAdmin' => 'Admin',
			'organization.picker.joinConfirmSubmit' => 'Conferma',
			'organization.picker.joinBack' => 'Indietro',
			'organization.picker.joinQrHint' => 'Inquadra il QR code di invito dell\'azienda',
			'organization.picker.joinQrInvalid' => 'QR code di invito azienda non valido',
			'organization.inviteColleagues.title' => 'Invita colleghi',
			'organization.inviteColleagues.tabInvite' => 'Invita',
			'organization.inviteColleagues.tabPossible' => 'Possibili colleghi',
			'organization.inviteColleagues.wechatInvite' => 'Invita via WeChat',
			'organization.inviteColleagues.wechatInviteHint' => 'Invia il codice invito agli amici WeChat; entrano via imboy',
			'organization.inviteColleagues.faceToFace' => 'Invita di persona',
			'organization.inviteColleagues.faceToFaceHint' => 'Scansiona il QR code o inserisci il codice invito',
			'organization.inviteColleagues.fromWechatGroup' => 'Aggiungi da gruppi WeChat',
			'organization.inviteColleagues.fromWechatGroupHint' => 'Condividi il codice invito in un gruppo WeChat',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] ti invita a unirti a imboy\nCodice invito: ${code} (valido 7 giorni)\nUnisciti tramite il link: ${inviteUrl}\nApri l\'app imboy e inserisci il codice in Rubrica > Unisciti all\'organizzazione',
			'organization.inviteColleagues.shareToWechat' => 'Condividi l\'invito su WeChat',
			'organization.inviteColleagues.copyInviteCode' => 'Copia codice invito',
			'organization.inviteColleagues.codeValidityHint' => 'Il codice invito è valido 7 giorni; rigenerarlo invalida subito il vecchio',
			'organization.inviteColleagues.possibleLoadFailed' => 'Caricamento dei possibili colleghi non riuscito, riprova',
			'organization.inviteColleagues.revokeFailed' => 'Revoca non riuscita, riprova più tardi',
			'organization.inviteColleagues.guideCodeMissing' => 'Nessun codice invito attivo; chiedi prima a un amministratore di generarne uno',
			'organization.inviteColleagues.possibleEmptyCta' => 'Invita colleghi',
			'organization.inviteColleagues.codeLoadFailed' => 'Caricamento del codice invito non riuscito, riprova',
			'organization.inviteColleagues.codeMissingHint' => 'Nessun codice invito attivo; generalo per condividere',
			'organization.inviteColleagues.generateCode' => 'Genera codice',
			'organization.inviteColleagues.generateForbidden' => 'Solo gli amministratori possono generare il codice invito',
			'organization.inviteColleagues.possibleEmpty' => 'Nessun collega in attesa',
			'organization.inviteColleagues.possibleEmptyHint' => 'Invita i tuoi colleghi a unirsi',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => 'Invitato da ${name}',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => 'Invitato il ${time}',
			'organization.inviteColleagues.revoke' => 'Revoca',
			'organization.inviteColleagues.revokeTitle' => 'Revoca invito',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => 'Revocare l\'invito di "${name}"?',
			'organization.inviteColleagues.revoked' => 'Invito revocato',
			'organization.inviteColleagues.groupStep1' => 'Condividi il codice invito nel tuo gruppo WeChat',
			'organization.inviteColleagues.groupStep2' => 'I colleghi copiano il codice e aprono l\'app imboy',
			'organization.inviteColleagues.groupStep3' => 'Inserisci il codice in Rubrica > Unisciti all\'organizzazione',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => 'Codice invito: ${code}',
			'organization.inviteQr.orgQrcode' => 'QR code aziendale',
			'organization.inviteQr.title' => 'Invita membri',
			'organization.inviteQr.entryHint' => 'Mostra il QR code o condividi il codice; gli altri entrano scansionando o digitando',
			'organization.inviteQr.scanHint' => 'Gli altri scansionano questo codice con lo scanner imboy per entrare nell\'azienda',
			'organization.inviteQr.codeLabel' => 'Codice di invito azienda',
			'organization.inviteQr.expiresWith' => ({required Object date}) => 'Valido fino al ${date}',
			'organization.inviteQr.generate' => 'Genera codice di invito',
			'organization.inviteQr.generateFirst' => 'Nessun codice attivo. Un codice generato è valido 7 giorni; si entra scansionando o digitando.',
			'organization.inviteQr.regenerate' => 'Rigenera',
			'organization.inviteQr.regenerateTitle' => 'Rigenerare il codice di invito?',
			'organization.inviteQr.regenerateBody' => 'Il codice attuale verrà revocato immediatamente; QR code e codici già condivisi smetteranno di funzionare.',
			'organization.inviteQr.generateFailed' => 'Generazione non riuscita, riprova più tardi',
			'organization.inviteQr.loadFailed' => 'Caricamento del codice di invito non riuscito',
			'organization.inviteQr.notAdmin' => 'Solo il proprietario/admin dell\'azienda può gestire i codici di invito',
			'organization.inviteQr.copyCode' => 'Copia codice',
			'organization.inviteQr.copied' => 'Codice di invito copiato',
			'organization.inviteQr.inviteDisabledPending' => 'L\'azienda è in attesa di revisione; i membri potranno essere invitati solo dopo l\'approvazione',
			'organization.directory.currentMembersSection' => 'Membri di questo livello',
			'organization.directory.structureSection' => 'Struttura organizzativa',
			'organization.directory.title' => 'Rubrica',
			'organization.directory.deptSection' => 'Dipartimenti',
			'organization.directory.allMembersSection' => 'Tutti i membri',
			'organization.directory.membersRestricted' => 'L\'elenco completo dei membri è visibile solo agli amministratori dell\'azienda; apri un dipartimento per vedere i suoi membri.',
			'organization.directory.imProfileEntry' => 'Visualizza profilo IM',
			'organization.directory.myDepartmentsSection' => 'I miei reparti',
			'organization.directory.membersSection' => 'Membri',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} membri',
			'organization.directory.searchHint' => 'Cerca reparti o membri',
			'organization.directory.emptyDepartments' => 'Nessun sotto-reparto',
			'organization.directory.emptyMembers' => 'Nessun membro',
			'organization.directory.emptySearch' => 'Nessun risultato',
			'organization.directory.switchVerifyFailed' => 'Organizzazione di destinazione non disponibile o non più membro',
			'organization.directory.switchShellFailed' => 'Caricamento degli spazi di lavoro della nuova organizzazione non riuscito',
			'organization.directory.inviteColleaguesRow' => 'Invita colleghi...',
			'organization.directory.memberTotal' => ({required Object count}) => '${count} membri in totale',
			'organization.memberDetail.roleLabel' => 'Ruolo aziendale',
			'organization.memberDetail.roleRestricted' => 'Visibile solo agli amministratori aziendali',
			'organization.memberDetail.accountLabel' => 'Account di accesso',
			'organization.memberDetail.joinedLabel' => 'Data di adesione',
			'organization.memberDetail.workspacesTitle' => 'Workspace autorizzati',
			'organization.memberDetail.workspacesEmpty' => 'Questo membro non ha ancora workspace in questa azienda',
			'organization.memberDetail.workspacesFailed' => 'Caricamento dei workspace autorizzati non riuscito',
			'organization.manage.renameWorkspace' => 'Rinomina workspace',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => 'Rinomina "${name}"',
			'organization.manage.wsMembersEntry' => 'Gestisci membri',
			'organization.manage.renameGroup' => 'Rinomina',
			'organization.manage.renameGroupTitle' => ({required Object name}) => 'Rinomina "${name}"',
			'organization.manage.groupGovernance' => 'Membri e ruoli',
			'organization.manage.renameChannel' => 'Rinomina',
			'organization.manage.channelAdmins' => 'Amministratori',
			'organization.manage.channelSubscribersEntry' => 'Abbonati',
			'organization.manage.entry' => 'Gestione dell\'azienda',
			'organization.manage.entryRestricted' => 'Gestione dell\'azienda (solo amministratori)',
			'organization.manage.title' => 'Gestione dell\'azienda',
			'organization.manage.orgNotFound' => 'Azienda non trovata o non visibile',
			'organization.manage.roleLine' => ({required Object role}) => 'Il mio ruolo: ${role}',
			'organization.manage.readOnlyHint' => 'Dati aziendali in sola lettura; le azioni di gestione spettano a proprietario o amministratori',
			'organization.manage.workspaceOwnerHint' => 'Qui sono elencati solo gli spazi di lavoro che possiedi; le azioni a livello aziendale (creare spazio, impostare predefinito) richiedono il proprietario o un amministratore.',
			'organization.manage.forbiddenTitle' => 'Nessun permesso di gestione',
			'organization.manage.forbiddenBody' => 'La gestione dell\'azienda è riservata al proprietario e agli amministratori. Chiedi a un amministratore di modificare il tuo ruolo.',
			'organization.manage.workspaceSection' => 'Spazi di lavoro',
			'organization.manage.createWorkspace' => 'Crea spazio di lavoro',
			'organization.manage.workspaceNameHint' => 'Nome dello spazio di lavoro',
			'organization.manage.workspaceEmpty' => 'Nessuno spazio di lavoro',
			'organization.manage.workspaceEmptyHint' => 'Non hai ancora aderito ad alcuno spazio di lavoro di questa azienda. Creane uno dal pulsante in alto a destra.',
			'organization.manage.workspaceScopeNote' => 'Sono elencati solo gli spazi di lavoro a cui hai aderito; gli altri della stessa azienda non compaiono.',
			'organization.manage.defaultBadge' => 'Spazio di lavoro predefinito',
			'organization.manage.notDefaultBadge' => 'Non predefinito',
			'organization.manage.archivedBadge' => 'Archiviato',
			'organization.manage.ownerBadge' => 'Sono il proprietario',
			'organization.manage.memberBadge' => 'Sono un membro',
			'organization.manage.setDefault' => 'Imposta come spazio predefinito',
			'organization.manage.archiveWorkspace' => 'Archivia spazio di lavoro',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => 'Archiviare 「${name}」?',
			'organization.manage.archiveWorkspaceBody' => 'Uno spazio archiviato diventa di sola lettura e i suoi gruppi e canali non accettano più scritture. Se è lo spazio predefinito, indica prima un sostituto. L\'archiviazione è reversibile.',
			'organization.manage.restoreWorkspace' => 'Ripristina spazio di lavoro',
			'organization.manage.resourceSection' => 'Gruppi e canali',
			'organization.manage.resourceNeedsWorkspace' => 'Per gestire gruppi e canali serve prima uno spazio di lavoro.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => 'Caricamento non riuscito: ${err}',
			'organization.manage.retry' => 'Riprova',
			'organization.manage.groupSection' => 'Gruppi dell\'azienda',
			'organization.manage.createGroup' => 'Crea gruppo',
			'organization.manage.creationRecoveryUnavailable' => 'Esito della creazione sconosciuto, riprova più tardi',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'Gruppo creato (ID: ${gid}); nome non salvato',
			'organization.manage.groupNameHint' => 'Nome del gruppo',
			'organization.manage.groupEmpty' => 'Nessun gruppo dell\'azienda',
			'organization.manage.groupMembers' => ({required Object count}) => '${count} membri',
			'organization.manage.dissolveGroup' => 'Sciogli il gruppo',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => 'Sciogliere 「${name}」?',
			'organization.manage.dissolveGroupBody' => 'Lo scioglimento è irreversibile: l\'adesione termina, ma la cronologia dei messaggi e i registri di audit restano.',
			'organization.manage.channelSection' => 'Canali dell\'azienda',
			'organization.manage.createChannel' => 'Crea canale',
			'organization.manage.channelNameHint' => 'Nome del canale',
			'organization.manage.channelPolicyNote' => 'I canali aziendali sono sempre gratuiti e non pubblici: non compaiono nella ricerca pubblica e i membri si iscrivono tramite lo spazio di lavoro.',
			'organization.manage.channelEmpty' => 'Nessun canale dell\'azienda',
			'organization.manage.channelSubscribers' => ({required Object count}) => '${count} iscritti',
			'organization.manage.createChannelFailed' => 'Creazione del canale non riuscita',
			'organization.manage.archiveChannel' => 'Archivia canale',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => 'Archiviare 「${name}」?',
			'organization.manage.archiveChannelBody' => 'Un canale archiviato esce da tutte le superfici pubbliche e non è più visibile ai membri. L\'archiviazione è reversibile.',
			'organization.manage.restoreChannel' => 'Ripristina',
			'organization.manage.archivedChannelSection' => 'Canali archiviati',
			'organization.contactEntry.browserEntry' => 'Apri rubrica',
			'organization.contactEntry.loadFailed' => 'Caricamento informazioni organizzazione non riuscito',
			'organization.hub.adminCsGovernance' => 'Governance dell\'assistenza',
			'organization.hub.adminCsGovernanceDesc' => 'Quota postazioni · Attiva/sospendi postazioni',
			'organization.hub.sectionResources' => 'Risorse dell\'organizzazione',
			'organization.hub.sectionAdmin' => 'Area admin',
			'organization.hub.zoneMembers' => 'Membri',
			'organization.hub.zoneMembersDesc' => 'Rubrica · sfoglia per reparto',
			'organization.hub.zoneDepartments' => 'Reparti',
			'organization.hub.zoneDepartmentsDesc' => 'Elenco e gerarchia dei reparti',
			'organization.hub.zoneGroups' => 'Gruppi',
			'organization.hub.zoneGroupsDesc' => 'Gruppi aziendali · via console di amministrazione',
			'organization.hub.zoneChannels' => 'Canali',
			'organization.hub.zoneChannelsDesc' => 'Canali aziendali · via console di amministrazione',
			'organization.hub.zoneTools' => 'Strumenti',
			'organization.hub.zoneToolsDesc' => 'Workspace · progetti e collaborazione',
			'organization.hub.zoneOrgTools' => 'Strumenti aziendali',
			'organization.hub.zoneOrgToolsDesc' => 'Progetti e attività degli workspace autorizzati in questa azienda',
			'organization.hub.adminMembers' => 'Gestione membri',
			'organization.hub.adminMembersDesc' => 'Ruoli · rimozione membri',
			'organization.hub.adminInvitations' => 'Gestione inviti',
			'organization.hub.adminInvitationsDesc' => 'Crea e revoca inviti',
			'organization.hub.adminManage' => 'Amministrazione',
			'organization.hub.adminManageDesc' => 'Workspace · gruppi · canali',
			'organization.wsMembers.title' => ({required Object ws}) => 'Membri dello workspace · ${ws}',
			'organization.wsMembers.invite' => 'Invita membri',
			'organization.wsMembers.inviteHint' => 'Invita tramite la procedura esistente (solo proprietario dello workspace)',
			'organization.wsMembers.readOnlyHint' => 'Vista di sola lettura; le azioni di scrittura spettano al proprietario dello workspace.',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'Membri ${count}',
			'organization.wsMembers.notFound' => 'Workspace inesistente o non visibile',
			'organization.wsMembers.roleOwner' => 'Proprietario',
			'organization.wsMembers.roleMember' => 'Membro',
			'organization.wsMembers.roleGuest' => 'Ospite',
			'organization.wsMembers.changeRole' => 'Cambia ruolo',
			'organization.wsMembers.setRoleMember' => 'Imposta come membro',
			'organization.wsMembers.setRoleGuest' => 'Imposta come ospite',
			'organization.wsMembers.transferOwner' => 'Trasferisci proprietario',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => 'Trasferire il proprietario di "${name}"?',
			'organization.wsMembers.transferOwnerBody' => 'Dopo il trasferimento non sei più proprietario; i diritti di gestione passano all\'altra persona, che può ritrasferirli.',
			'organization.wsMembers.removeMember' => 'Rimuovi membro',
			'organization.wsMembers.removeTitle' => ({required Object name}) => 'Rimuovere "${name}"?',
			'organization.wsMembers.removeBody' => 'Il membro lascia lo workspace; se possiede ancora progetti o ha attività aperte, il server rifiuta ed elenca i conflitti.',
			'organization.wsMembers.archivedReadOnly' => 'Workspace archiviato: le scritture di gestione sono disattivate dal server.',
			'organization.tools.title' => 'Strumenti aziendali',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · Strumenti aziendali',
			'organization.tools.scopeNote' => 'Vengono elencati solo gli workspace di questa azienda a cui sei iscritto e i relativi progetti; attività e traguardi sono nel dettaglio del progetto.',
			'organization.tools.archivedNote' => 'Azienda archiviata: l\'area strumenti è di sola lettura.',
			'organization.tools.workspaceEmpty' => 'Nessuno workspace iscritto',
			'organization.tools.workspaceEmptyHint' => 'Gli workspace di questa azienda a cui non sei iscritto non compaiono qui.',
			'organization.tools.projectCount' => ({required Object count}) => 'Progetti ${count}',
			'organization.tools.projectsEmpty' => 'Nessun progetto',
			'organization.tools.projectsError' => ({required Object err}) => 'Caricamento progetti non riuscito: ${err}',
			'organization.tools.moreInWorkspaceShell' => 'Sfoglia tutti gli workspace',
			'organization.tools.moreInWorkspaceShellHint' => 'Apri il selettore globale degli workspace (tra aziende).',
			'organization.chart.zoomIn' => 'Ingrandisci',
			'organization.chart.zoomOut' => 'Riduci',
			'organization.chart.fit' => 'Adatta alla finestra',
			'organization.chart.expand' => 'Espandi i reparti subordinati',
			'organization.chart.collapse' => 'Comprimi i reparti subordinati',
			'organization.chart.gestureHint' => 'Trascina per spostarti · Pizzica per lo zoom',
			'organization.chart.directMembers' => ({required Object count}) => '${count} membri di questo livello',
			'organization.experienceUi.cleanupRecordLabel' => 'Note',
			'organization.experienceUi.cleanupResourcesTruncated' => 'Sono mostrati solo i primi 20 elementi; dopo la lavorazione aggiorna e verifica il resto.',
			'organization.experienceUi.openPersonalTalkRecords' => 'Vedi le note face-to-face personali',
			'organization.experienceUi.talkRecordCleanupPendingBody' => 'Le note sono eliminate, la pulizia dei file non è completata. L\'avanzamento reale è consultabile; regole di conservazione e protezioni di elaborazione non possono essere saltate manualmente.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => 'Pulizia dei file audio ancora in corso',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => 'Trasferisci prima la responsabilità delle note face-to-face aziendali. Il trasferimento non rimuove automaticamente i riferimenti storici di identità.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => 'Note face-to-face aziendali non ancora trasferite',
			'organization.experienceUi.talkRecordPersonalPendingBody' => 'Gestisci prima le note face-to-face personali, poi riverifica le condizioni di eliminazione dell\'account.',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => 'Note face-to-face personali da gestire',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => 'Elementi storici fanno ancora riferimento a questa identità; l\'eliminazione dell\'account non può completarsi. Il trasferimento delle note non garantisce la rimozione di tali riferimenti.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => 'Riferimenti storici di identità da verificare',
			'organization.experienceUi.unknownBlockerTitle' => 'Restano punti da gestire',
			'organization.experienceUi.viewTalkRecordCleanup' => 'Vedi avanzamento della pulizia',
			'organization.experienceUi.switchSpace' => 'Cambia spazio',
			'organization.experienceUi.personalSpace' => 'Spazio personale',
			'organization.experienceUi.enterpriseSpaces' => 'Spazi aziendali',
			'organization.experienceUi.currentSpace' => 'Spazio attuale',
			'organization.experienceUi.enterpriseInfo' => 'Informazioni aziendali',
			'organization.experienceUi.collaborationSpace' => 'Spazi di collaborazione',
			'organization.experienceUi.groupContent' => 'Contenuti dei gruppi',
			'organization.experienceUi.groupCollaboration' => 'Collaborazione di gruppo',
			'organization.experienceUi.defaultWorkspace' => 'Area di lavoro predefinita',
			'organization.experienceUi.defaultAvailable' => 'Configurata',
			'organization.experienceUi.defaultUnknown' => 'Temporaneamente non disponibile',
			'organization.experienceUi.defaultHint' => 'Potrai accedere dopo essere entrato nell\'area di lavoro corrispondente; l\'impostazione predefinita non concede l\'accesso automaticamente.',
			'organization.experienceUi.accountCheck' => 'Controlli prima dell\'eliminazione dell\'account',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'Area di lavoro: ${name}',
			'organization.experienceUi.noIntro' => 'Nessuna descrizione',
			'passport.loginHistoryToggle' => 'Mostra cronologia accessi',
			'passport.hintEmail' => 'Inserisci email',
			'passport.hintMobile' => 'Inserisci numero di telefono',
			'passport.hintPassword' => 'Inserisci password',
			'passport.hintVerifyCode' => 'Inserisci codice di verifica',
			'passport.getVerifyCode' => 'Ottieni codice',
			'passport.oneKeyLogin' => 'Accesso rapido',
			'passport.qrCodeExpired' => 'Codice QR scaduto, scansiona di nuovo',
			'passport.qrCodeUsed' => 'Questo codice QR è già stato usato',
			'passport.qrConnecting' => 'Connessione in corso...',
			'passport.qrLoginAction' => 'Conferma accesso',
			'passport.qrLoginCancelled' => 'Accesso annullato',
			'passport.qrLoginCancelledByMe' => 'Accesso annullato',
			'passport.qrLoginConfirming' => 'Accesso in corso...',
			'passport.qrLoginLoggedIn' => 'Accesso effettuato',
			'passport.qrLoginSuccess' => 'Accesso riuscito',
			'passport.qrWebLoginDesc' => 'Conferma se accedere a questo account dal client Web',
			'passport.qrWebLoginTitle' => 'Conferma accesso dal Web',
			'passport.alipayNotSupportedWeb' => 'Login Alipay non supportato sul web',
			'passport.oneKeyNotSupportedWeb' => 'Login one-tap non supportato sul web',
			'passport.oneKeyInitFailed' => 'Inizializzazione del login one-tap non riuscita, riprova più tardi',
			'passport.oneKeyNoSimCard' => 'Rete non supportata o telefono senza SIM',
			'passport.cannotGetScreenSize' => 'Impossibile ottenere le dimensioni dello schermo',
			'passport.oneKeyFailedRetry' => 'Login one-tap non riuscito, controlla la rete e riprova',
			'splash.slogan' => 'Parla liberamente, comunica con facilità',
			'talkRecord.uploadProgressRegister' => 'Preparazione del caricamento',
			'talkRecord.uploadProgressUpload' => 'Caricamento audio',
			'talkRecord.uploadProgressConfirm' => 'Conferma audio',
			'talkRecord.uploadProgressSubmitting' => 'Invio del salvataggio',
			'talkRecord.uploadProgressCompleted' => 'Inviato; elaborazione audio in attesa',
			'talkRecord.uploadProgressFailed' => 'Caricamento incompleto; riprova',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => 'Parti confermate: ${confirmed}/${total}',
			'talkRecord.aiServicesTitle' => 'Servizi IA',
			'talkRecord.aiServicesSubtitle' => 'Usa i tuoi account API. I fornitori addebitano i costi di utilizzo.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Zhipu GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => 'Trascrizione audio ed etichette temporanee dei parlanti',
			'talkRecord.aiZhipuPurpose' => 'Bozze di riepiloghi, decisioni e azioni',
			'talkRecord.aiConfigured' => 'Configurato su questo dispositivo',
			'talkRecord.aiNotConfigured' => 'Non configurato',
			'talkRecord.aiLoading' => 'Lettura della configurazione locale…',
			'talkRecord.aiDeviceOnlyNotice' => 'Le chiavi sono cifrate solo per questo account su questo dispositivo. Nessun invio a IMBoy, backup cloud o trasferimento su altri dispositivi. Reinseriscile su un nuovo dispositivo.',
			'talkRecord.aiEnterprisePolicyNotice' => 'Salvare una chiave non autorizza l’elaborazione esterna. Le registrazioni aziendali richiedono l’autorizzazione dei criteri aziendali e il consenso per ogni elaborazione.',
			'talkRecord.aiMaxNotice' => 'Usa l’API generale Zhipu, fatturata separatamente. L’abbonamento annuale Coding Plan Max non copre automaticamente questo utilizzo. Le trascrizioni saranno inviate a Zhipu.',
			'talkRecord.aiAudioExternalNotice' => 'La trascrizione invia l’audio a MiniMax e può comportare costi. Ogni richiesta è limitata a 500 secondi e 50 MB; il processo controlla e suddivide l’audio.',
			'talkRecord.aiValidationNotice' => 'Il salvataggio non verifica la chiave e non invia audio o testo. Una verifica reale può comportare costi e richiede una conferma separata.',
			'talkRecord.aiAccountChanged' => 'L’account o l’installazione è cambiato. Torna indietro e riapri la pagina. Il testo inserito è stato cancellato.',
			'talkRecord.aiCredentialChanged' => 'La configurazione locale è cambiata o è incompleta. Reinserisci e salva la chiave oppure torna indietro e riprova.',
			'talkRecord.aiInvalidKey' => 'Inserisci da 16 a 4096 caratteri ASCII senza spazi, ritorni a capo o caratteri di controllo.',
			'talkRecord.aiStorageFailed' => 'Impossibile leggere o scrivere nell’archivio sicuro. Configurazione non confermata. Riprova; non verrà usato testo in chiaro.',
			'talkRecord.aiUnsupportedPlatform' => 'L’archivio sicuro non è ancora verificato su questa piattaforma. Non è possibile salvare chiavi.',
			'talkRecord.aiKeyPlaceholder' => 'Inserisci la chiave API',
			'talkRecord.aiReplacePlaceholder' => 'Inserisci una nuova chiave API; quella salvata non viene mai precompilata',
			'talkRecord.aiSaveAction' => 'Salva su questo dispositivo',
			'talkRecord.aiReplaceAction' => 'Sostituisci la chiave locale',
			'talkRecord.aiDeleteAction' => 'Elimina la chiave locale',
			'talkRecord.aiSaving' => 'Salvataggio…',
			'talkRecord.aiSaved' => 'Salvato su questo dispositivo. La chiave non è stata verificata.',
			'talkRecord.aiDeleted' => 'Configurazione locale eliminata. Registrazioni e risultati esistenti restano disponibili.',
			'talkRecord.aiReplaceTitle' => 'Sostituire la chiave locale?',
			'talkRecord.aiReplaceNotice' => 'Sostituisce solo la configurazione di questo servizio per l’account corrente su questo dispositivo. Altri account e registrazioni restano invariati.',
			'talkRecord.aiDeleteTitle' => 'Eliminare la chiave locale?',
			'talkRecord.aiDeleteNotice' => 'Interrompe le nuove richieste a questo servizio. Registrazioni e risultati restano disponibili. Le richieste già inviate al fornitore non possono essere richiamate.',
			'talkRecord.aiCancel' => 'Annulla',
			'talkRecord.aiDoubaoTitle' => 'Doubao Speech 2.0',
			'talkRecord.aiDoubaoPurpose' => 'Trascrizione audio ed etichette temporanee dei parlanti',
			'talkRecord.aiDoubaoExternalNotice' => 'La trascrizione invia audio a Volcengine Doubao Speech e può comportare costi. Configura una chiave API sul dispositivo; le chiavi MiniMax non vengono riutilizzate.',
			'talkRecord.aiDoubaoPendingNotice' => 'La trascrizione Doubao non è ancora collegata. Puoi solo salvare le impostazioni del dispositivo. Il salvataggio non verifica la connessione né abilita la trascrizione.',
			'talkRecord.aiProviderPending' => 'Il fornitore sta elaborando. Avanzamento salvato. Riprendi per consultare il risultato senza reinviare audio.',
			'talkRecord.aiProviderCancel' => 'Interrompi trascrizione',
			'talkRecord.aiProviderCancelNotice' => 'Revoca accesso alla sorgente e operazioni IMBoy. Non garantisce arresto del fornitore o rimborso.',
			'talkRecord.aiProviderResubmit' => 'Invia audio di nuovo',
			'talkRecord.aiProviderResubmitNotice' => 'Crea una nuova trascrizione e può causare costi duplicati. La richiesta originale resta. Reinviare e acconsentire al trattamento?',
			'talkRecord.aiProviderCancelled' => 'Trascrizione interrotta. Audio esistente conservato.',
			'talkRecord.aiProviderResumePreparation' => 'Continua la preparazione',
			'talkRecord.aiProviderResumeNotice' => 'L’attività originale non è stata inviata. Prepara nuovamente la sorgente audio con permessi e consenso attuali.',
			'talkRecord.actionDelete' => 'Elimina la nota',
			'talkRecord.actionExport' => 'Esporta il testo',
			'talkRecord.actionPendingIntegration' => 'Questa azione sarà collegata in una versione successiva (condivisione/esportazione/eliminazione verranno aperte dopo l\'integrazione dei moduli competenti); questa build offre solo il punto di ingresso.',
			'talkRecord.actionShare' => 'Gestisci condivisione',
			'talkRecord.aiAsrOptionalNotice' => 'La trascrizione IA è una funzione facoltativa. Attualmente è utilizzabile MiniMax. Per la sola registrazione non serve alcuna chiave IA.',
			'talkRecord.aiAsrProvider' => 'Servizio di trascrizione',
			'talkRecord.aiProcessSummarize' => 'Riepilogo su questo dispositivo / continua',
			'talkRecord.aiProcessTranscribe' => 'Trascrizione su questo dispositivo / continua',
			'talkRecord.aiProcessingBalance' => 'Credito insufficiente dal fornitore. Avanzamento salvato e arrestato; nessun nuovo invio automatico.',
			'talkRecord.aiProcessingComplete' => 'Il risultato è stato inviato; verifica il testo originale e la bozza di riepilogo.',
			'talkRecord.aiProcessingConsent' => 'L\'app invia e interroga solo in primo piano. Dopo l\'accettazione del fornitore, elaborazione e fatturazione possono continuare fuori dall\'app. A ogni passaggio vengono riverificati permessi e consenso attuale. Con un ID attività del fornitore esistente si interroga soltanto; senza ID e con esito ignoto ci si ferma, senza nuovi invii automatici. Gli avvisi locali non garantiscono alcun tetto di spesa dell\'account.',
			'talkRecord.aiProcessingKeyInvalid' => 'Chiave rifiutata dal fornitore. Verifica la configurazione di questo dispositivo in Impostazioni → Servizi IA; arrestato, nessun nuovo invio automatico.',
			'talkRecord.aiProcessingRunning' => 'Elaborazione in corso su questo dispositivo; tieni aperta questa pagina.',
			'talkRecord.aiProcessingStopped' => 'Elaborazione arrestata, la registrazione resta salvata. Verifica chiave, permessi, configurazione e input di questo dispositivo; se un invio è già avvenuto senza conferma dell\'esito, non verrà richiamato di nuovo in automatico.',
			'talkRecord.aiProcessingUnknown' => 'Esito ignoto dal fornitore, possibile addebito già avvenuto. Gli invii sono stati arrestati; spese ed esecuzione originale vanno verificate manualmente, senza ripetizione diretta.',
			'talkRecord.aiUnknownRecoveryConfirm' => 'Verificato; accetto il possibile doppio addebito',
			'talkRecord.aiUnknownRecoveryIntents' => 'Numero blocco / ID richiesta sconosciuto',
			'talkRecord.aiUnknownRecoveryNotice' => 'L\'esito e i costi delle vecchie richieste seguenti non sono verificabili; potrebbero essere già stati addebitati. Dopo la conferma verrà creata una nuova esecuzione per la stessa attività e verranno richiesti solo i blocchi non confermati; è possibile un doppio addebito. I fatti e gli esiti sconosciuti originali restano conservati. Annullare non invia alcuna richiesta di recupero.',
			'talkRecord.aiUnknownRecoveryRun' => 'Esecuzione originale',
			'talkRecord.aiUnknownRecoveryTitle' => 'Verifica l\'esecuzione sconosciuta e richiedi di nuovo',
			'talkRecord.barControlsUnavailable' => 'I comandi di registrazione sono forniti dal modulo dedicato; questa build mostra solo un segnaposto',
			'talkRecord.barExpandHint' => 'Vedi lo stato della registrazione',
			'talkRecord.barInterrupted' => 'Registrazione interrotta · ripresa manuale necessaria',
			'talkRecord.barOriginOrgFallback' => 'Spazio aziendale',
			'talkRecord.barOriginPersonal' => 'Spazio personale',
			'talkRecord.barOriginPrefix' => 'da',
			'talkRecord.barPaused' => 'In pausa, non conta nella durata',
			'talkRecord.barRecording' => 'Registrazione in corso · salvataggio locale a segmenti',
			'talkRecord.changeConfirmAction' => 'Conferma modifica',
			'talkRecord.changeConfirmClearParticipants' => 'Le selezioni di partecipanti non applicabili alla nuova posizione verranno svuotate',
			'talkRecord.changeConfirmKeepTitle' => 'Titolo e note compilati verranno conservati',
			'talkRecord.changeConfirmRecheck' => 'La modalità di elaborazione sarà riverificata in base alle capacità della nuova posizione',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => 'Verrà salvato in: ${name}',
			'talkRecord.changeConfirmTitle' => 'Cambia posizione di salvataggio',
			'talkRecord.cleanupBlockedHoldBody' => 'La nota è stata eliminata; l\'allegato è protetto da un blocco legale. La pulizia riprenderà dopo la revoca del blocco.',
			'talkRecord.cleanupBlockedHoldTitle' => 'Protetto da blocco legale',
			'talkRecord.cleanupBlockedRetentionBody' => 'La nota è stata eliminata; l\'allegato è protetto da regole di conservazione. La pulizia riprenderà alla scadenza del periodo.',
			'talkRecord.cleanupBlockedRetentionTitle' => 'Periodo di conservazione non scaduto',
			'talkRecord.cleanupCompleteBody' => 'Nota e allegati sono stati puliti completamente.',
			'talkRecord.cleanupCompleteTitle' => 'Pulizia completata',
			'talkRecord.cleanupFailedBody' => 'La pulizia degli allegati è incompleta. Aggiorna lo stato; a condizioni soddisfatte la pulizia può essere ritentata.',
			'talkRecord.cleanupFailedTitle' => 'Pulizia non riuscita',
			'talkRecord.cleanupNoneBody' => 'La nota non è ancora entrata nel processo di pulizia.',
			'talkRecord.cleanupNoneTitle' => 'Pulizia non inviata',
			'talkRecord.cleanupPendingBody' => 'Inviata alla coda di pulizia; l\'accodamento non significa che i byte degli allegati siano già eliminati.',
			'talkRecord.cleanupPendingTitle' => 'Pulizia in corso',
			'talkRecord.cleanupProcessorUnconfirmed' => 'L\'attività di elaborazione è ancora in arresto o in verifica; non è confermato che le copie audio temporanee siano pulite. Aggiorna per vedere l\'avanzamento.',
			'talkRecord.cleanupRetainedBody' => 'Alcuni allegati sono ancora riferiti da altri usi legittimi e non vengono eliminati fisicamente per ora.',
			'talkRecord.cleanupRetainedTitle' => 'Allegati ancora riferiti da altri usi',
			'talkRecord.cleanupRetryAccepted' => 'Nuovo tentativo inviato; lettura dell\'ultimo stato di pulizia in corso. L\'accodamento non significa che l\'allegato sia eliminato.',
			'talkRecord.cleanupRetryAction' => 'Ritenta la pulizia',
			'talkRecord.cleanupRetryFailedBody' => 'Nuovo tentativo di pulizia non riuscito. Riprova più tardi.',
			'talkRecord.cleanupRetryPartial' => 'Verranno ritentati solo gli allegati con tentativi esauriti e pulizia consentita; quelli ancora protetti restano conservati.',
			'talkRecord.cleanupRetryProtected' => 'L\'allegato è ancora protetto da blocco, conservazione o altri riferimenti validi; impossibile forzare la pulizia.',
			'talkRecord.cleanupRetryReconcile' => 'Riconcilia la stessa richiesta di tentativo',
			'talkRecord.cleanupRetryRefreshFailed' => 'Impossibile leggere l\'ultimo stato; aggiorna e verifica.',
			'talkRecord.cleanupRetryUnavailable' => 'Impossibile confermare al momento i permessi di ritento della pulizia; aggiorna lo stato.',
			'talkRecord.cleanupRetryUnknown' => 'L\'esito dell\'invio non è ancora confermato. Aggiorna prima e verifica; un nuovo invio riutilizza la stessa richiesta.',
			'talkRecord.cleanupRetryWaiting' => 'Le condizioni per ritentare non sono ancora soddisfatte. Aggiorna lo stato dopo la scadenza delle capacità di caricamento o di altri riferimenti.',
			'talkRecord.cleanupRetrying' => 'Nuovo tentativo in corso…',
			'talkRecord.cleanupUnknownBody' => 'Non è stato possibile ottenere lo stato della pulizia; aggiorna per riprovare.',
			'talkRecord.cleanupUnknownTitle' => 'Stato della pulizia sconosciuto',
			'talkRecord.cleanupWriteOutcomeUnknown' => 'L\'esito di scrittura degli allegati non è confermato; la pulizia non è completata. Lo stato di protezione resta e sarà verificato dall\'operatività; aggiorna per vedere l\'avanzamento.',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '${count} persone selezionate',
			'talkRecord.collabParticipantsEmpty' => 'Nessun partecipante selezionato',
			'talkRecord.collabParticipantsLabel' => 'Partecipanti',
			'talkRecord.collabParticipantsUnavailable' => 'L\'elenco partecipanti non è ancora collegato; crea la nota e poi concedi la condivisione.',
			'talkRecord.collabSectionSubtitle' => 'Facoltativo, valido solo per le note aziendali',
			'talkRecord.collabSectionTitle' => 'Informazioni di collaborazione',
			'talkRecord.confirmProcessingUpload' => 'Acconsenti all\'elaborazione e carica',
			'talkRecord.contextOrgFallback' => 'Azienda attuale',
			'talkRecord.contextPersonal' => 'Spazio personale',
			'talkRecord.contextSectionTitle' => 'Spazio attuale',
			'talkRecord.createRecord' => 'Nuova nota',
			'talkRecord.deleteBackToList' => 'Torna all\'elenco',
			'talkRecord.deleteCleanupSectionTitle' => 'Stato pulizia allegati',
			'talkRecord.deleteConfirmAction' => 'Elimina',
			'talkRecord.deleteConfirmBodyPoint1' => 'Dopo l\'eliminazione, contenuto e riepilogo della nota non saranno più mostrati.',
			'talkRecord.deleteConfirmBodyPoint2' => 'L\'eliminazione revoca prima l\'accesso di tutti; le copie già esportate o salvate non sono recuperabili.',
			'talkRecord.deleteConfirmBodyPoint3' => 'Gli allegati vengono puliti secondo regole di conservazione e riferimenti; inviare la pulizia non elimina subito i byte.',
			'talkRecord.deleteConfirmDialogContent' => 'Dopo l\'eliminazione il contenuto non sarà più mostrato; le copie già esportate o salvate non sono recuperabili.',
			'talkRecord.deleteConfirmTitle' => 'Eliminare questa nota?',
			'talkRecord.deleteConflictHint' => 'La nota è stata aggiornata da altri; aggiorna e riprova.',
			'talkRecord.deleteDeleting' => 'Eliminazione in corso…',
			'talkRecord.deleteFailedBody' => 'Eliminazione non riuscita. Riprova più tardi.',
			'talkRecord.deleteOnlyOwner' => 'Solo il creatore può eliminare la nota.',
			'talkRecord.deleteRefreshStatus' => 'Aggiorna stato pulizia',
			'talkRecord.deleteStatusFixtureHint' => 'Fase componente: lo stato di pulizia deriva da esempi fixture; l\'avanzamento reale arriverà dopo l\'integrazione.',
			'talkRecord.deleteStatusNoContentHint' => 'Il contenuto della nota non è più mostrato.',
			'talkRecord.deleteStatusTitle' => 'Nota eliminata',
			'talkRecord.deleteTitle' => 'Elimina la nota',
			'talkRecord.detailNoSpeechBody' => 'La registrazione è conservata. Questa registrazione non contiene voce trascrivibile.',
			'talkRecord.detailNoSpeechTitle' => 'Nessuna voce trascrivibile rilevata',
			'talkRecord.detailRecordOnlyBody' => 'Nessuna trascrizione richiesta; niente testo né riepilogo per ora. La registrazione resta ascoltabile; la trascrizione si può aggiungere dopo la riunione.',
			'talkRecord.detailRecordOnlyTitle' => 'Questa nota contiene solo la registrazione',
			'talkRecord.detailTranscribeFailedBodyEditor' => 'Trascrizione non riuscita; la registrazione resta ascoltabile. Puoi ritentare la trascrizione.',
			'talkRecord.detailTranscribeFailedBodyViewer' => 'Trascrizione non riuscita; la registrazione resta ascoltabile. Chiedi al creatore di ritentare.',
			'talkRecord.detailTranscribeFailedTitle' => 'Trascrizione non riuscita',
			'talkRecord.detailTranscribeRetry' => 'Ritenta trascrizione',
			'talkRecord.detailTranscribingBody' => 'Il testo comparirà qui una volta generato; durante l\'elaborazione non è mostrata un\'ora di completamento stimata.',
			'talkRecord.detailTranscribingTitle' => 'Trascrizione in corso',
			'talkRecord.durationLabel' => 'Durata',
			'talkRecord.emptyNeverCreatedSubtitle' => 'Dopo un colloquio diretto, salva qui registrazione e trascrizione',
			'talkRecord.emptyNeverCreatedTitle' => 'Ancora nessuna nota face-to-face',
			'talkRecord.emptyNoMatchSubtitle' => 'Nessun risultato con i filtri o le parole cercate; modifica e riprova',
			'talkRecord.emptyNoMatchTitle' => 'Nessuna nota corrispondente',
			'talkRecord.entrySubtitleOrg' => 'Registrazioni di team per riunioni e colloqui',
			'talkRecord.entrySubtitlePersonal' => 'Registrazioni e trascrizioni dei colloqui diretti',
			'talkRecord.entryTitle' => 'Note face-to-face',
			'talkRecord.exportBlockedInstancePolicy' => 'L\'esportazione non è attiva su questa istanza; impossibile esportare al momento.',
			'talkRecord.exportBlockedNoGrant' => 'Il tuo ruolo attuale non ha il permesso di esportare; serve l\'autorizzazione del creatore o una politica che lo consenta.',
			'talkRecord.exportBlockedOrgPolicy' => 'L\'esportazione è disattivata dalla politica aziendale; impossibile esportare al momento.',
			'talkRecord.exportBlockedUnknown' => 'Impossibile confermare la politica di esportazione attuale; impossibile esportare al momento.',
			'talkRecord.exportCapabilitySectionTitle' => 'Capacità di esportazione',
			'talkRecord.exportConflictHint' => 'La nota è stata aggiornata da altri; aggiorna e riprova.',
			'talkRecord.exportDownload' => 'Salva il file esportato',
			'talkRecord.exportDownloadCancelled' => 'Salvataggio annullato; puoi salvare di nuovo.',
			'talkRecord.exportDownloadFailed' => 'Download o salvataggio non riuscito, riprova',
			'talkRecord.exportDownloadReady' => 'File salvato; è una copia indipendente, la revoca dei permessi non elimina questa copia.',
			'talkRecord.exportDownloading' => 'Download e preparazione del salvataggio in corso…',
			'talkRecord.exportExpiredBody' => 'Il link di download è scaduto; rigenera l\'esportazione.',
			'talkRecord.exportExpiredTitle' => 'Esportazione scaduta',
			'talkRecord.exportExpiresAt' => ({required Object date}) => 'Valido fino al ${date}',
			'talkRecord.exportFailedBody' => 'Generazione dell\'esportazione non riuscita, riprova.',
			'talkRecord.exportFixtureHint' => 'Fase componente: il link di download è un esempio fixture e non produce file reali.',
			'talkRecord.exportFormatHint' => 'L\'esportazione contiene solo testo; nessun audio né informazioni di partecipanti non autorizzati.',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => 'Formato di esportazione',
			'talkRecord.exportFormatTxt' => 'Testo semplice .txt',
			'talkRecord.exportGenerate' => 'Genera esportazione',
			'talkRecord.exportGenerating' => 'Generazione in corso…',
			'talkRecord.exportIndependentCopyAck' => 'Ho capito che la copia indipendente esportata non è recuperabile',
			'talkRecord.exportIndependentCopyBody' => 'L\'esportazione genera una copia indipendente; una volta creata, né l\'eliminazione della nota né la revoca dei permessi permettono di recuperarla.',
			'talkRecord.exportIndependentCopyTitle' => 'Avviso sulla copia indipendente',
			'talkRecord.exportQueuedBody' => 'La richiesta di generazione è stata inviata; l\'accodamento non significa che l\'esportazione sia completata. Aggiorna lo stato più tardi.',
			'talkRecord.exportQueuedTitle' => 'Esportazione in coda',
			'talkRecord.exportReadyBody' => 'Il file esportato è scaricabile; il link è valido per poco e andrà rigenerato alla scadenza.',
			'talkRecord.exportReadyTitle' => 'Esportazione pronta',
			'talkRecord.exportRefreshState' => 'Aggiorna stato',
			'talkRecord.exportRegenerate' => 'Rigenera',
			'talkRecord.exportRemaining' => ({required Object minutes}) => 'Circa ${minutes} minuti rimanenti',
			'talkRecord.exportTitle' => 'Esporta il testo',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => 'Titolo',
			'talkRecord.fieldTitlePlaceholder' => 'Facoltativo, per ritrovarla facilmente',
			'talkRecord.filterAll' => 'Tutte',
			'talkRecord.filterOwned' => 'Create da me',
			'talkRecord.filterShared' => 'Condivise con me',
			'talkRecord.grantEditCandidateEmpty' => 'Nessun candidato autorizzabile',
			'talkRecord.grantEditCandidateSearchHint' => 'Cerca nome o account',
			'talkRecord.grantEditCandidateSection' => 'Scegli la persona da autorizzare',
			'talkRecord.grantEditCandidatesUnavailable' => 'L\'elenco dei candidati non è disponibile al momento; riprova più tardi.',
			'talkRecord.grantEditConflict' => 'Le autorizzazioni sono state aggiornate da altri; torna indietro, aggiorna l\'elenco e riprova. Le tue impostazioni sono conservate.',
			'talkRecord.grantEditExpiresHint' => 'Facoltativo; alla scadenza la persona perde l\'accesso automaticamente.',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => 'Scade il ${date}',
			'talkRecord.grantEditExpiresSectionTitle' => 'Data di scadenza',
			'talkRecord.grantEditExportBlockedOrg' => 'L\'esportazione è disattivata dalla politica aziendale e non può essere attivata nell\'autorizzazione.',
			'talkRecord.grantEditExportBlockedUnknown' => 'Impossibile confermare la politica di esportazione attuale; impossibile attivare l\'esportazione al momento.',
			'talkRecord.grantEditExportSectionTitle' => 'Consenti esportazione',
			'talkRecord.grantEditGranteeLabel' => 'Beneficiario',
			'talkRecord.grantEditRoleEditorHint' => 'Può revisionare testo e oratori e modificare le note condivise; non può gestire la condivisione né eliminare.',
			'talkRecord.grantEditRoleSectionTitle' => 'Ruolo',
			'talkRecord.grantEditRoleViewerHint' => 'Può consultare la nota e riascoltare l\'audio, senza modificarne il contenuto.',
			'talkRecord.grantEditSave' => 'Salva autorizzazione',
			'talkRecord.grantEditSaveFailed' => 'Salvataggio non riuscito. Riprova più tardi; le tue impostazioni sono conservate.',
			'talkRecord.grantEditSaving' => 'Elaborazione in corso…',
			'talkRecord.grantEditTitle' => 'Modifica autorizzazione',
			'talkRecord.grantEditTitleNew' => 'Aggiungi autorizzazione',
			'talkRecord.invalidBack' => 'Indietro',
			'talkRecord.invalidBody' => 'Questo contenuto non è visualizzabile al momento: potrebbe non esistere o non hai i permessi.',
			'talkRecord.invalidTitle' => 'Momentaneamente non visualizzabile',
			'talkRecord.keepRecordingLocal' => 'Non fare nulla e conserva sul dispositivo',
			'talkRecord.listTitle' => 'Note face-to-face',
			'talkRecord.loadFailedAction' => 'Riprova',
			'talkRecord.loadFailedTitle' => 'Caricamento della nota non riuscito',
			'talkRecord.localDraftBadge' => 'Bozza locale',
			'talkRecord.markDefaultText' => 'Punto chiave manuale',
			'talkRecord.markPillPrefix' => 'Punto chiave',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => 'Durata massima per registrazione: ${minutes} minuti',
			'talkRecord.micDeniedMessage' => 'Le note face-to-face richiedono il microfono per registrare sul posto. Il permesso è attualmente negato; riprova o attivalo nelle impostazioni di sistema.',
			'talkRecord.micDeniedTitle' => 'Permesso microfono richiesto',
			'talkRecord.micOpenSettings' => 'Vai alle impostazioni',
			'talkRecord.micRetry' => 'Riprova',
			'talkRecord.microphoneStopUnconfirmed' => 'L\'arresto della registrazione non è confermato; ritenta l\'arresto. Se fallisce ancora, chiudi l\'app e controlla l\'indicatore microfono di sistema.',
			'talkRecord.moreActionsCancel' => 'Annulla',
			'talkRecord.moreActionsTitle' => 'Altre azioni',
			'talkRecord.notesCancel' => 'Annulla',
			'talkRecord.notesConflictHint' => 'La nota è stata aggiornata da altri; aggiorna e riprova. Il testo inserito è conservato.',
			'talkRecord.notesEditAction' => 'Modifica',
			'talkRecord.notesEmpty' => 'Ancora nessuna nota integrativa',
			'talkRecord.notesFailedHint' => 'Salvataggio non riuscito. Riprova più tardi; il testo inserito è conservato.',
			'talkRecord.notesPlaceholder' => 'Aggiungi conclusioni, contesto, ecc.',
			'talkRecord.notesReadonlyHint' => 'Condivisa con la nota; attualmente in sola lettura.',
			'talkRecord.notesSave' => 'Salva nota',
			'talkRecord.notesSavedHint' => 'Nota salvata',
			'talkRecord.notesSharedHint' => 'Condivisa con la nota, visibile a chi può consultare la nota.',
			'talkRecord.notesTitle' => 'Note integrative condivise',
			'talkRecord.noticeCheckbox' => 'Ho informato i presenti di questa registrazione e della sua modalità di elaborazione',
			'talkRecord.noticeHint' => 'Prima di avviare la registrazione conferma di aver informato',
			'talkRecord.notificationRequiredMessage' => 'Per mantenere visibile la registrazione in background, consenti le notifiche dell\'app e attiva il canale notifiche di registrazione nelle impostazioni di sistema. Poi torna su questa pagina e riprova; questa registrazione non è ancora iniziata.',
			'talkRecord.notificationRequiredTitle' => 'Attiva le notifiche di registrazione',
			'talkRecord.openNotificationSettings' => 'Vai alle impostazioni delle notifiche',
			'talkRecord.participantsAddGuest' => 'Aggiungi ospite',
			'talkRecord.participantsConflict' => 'L\'elenco è stato aggiornato con il contenuto più recente. Verifica e modifica di nuovo.',
			'talkRecord.participantsGuestLabel' => 'Nome o etichetta dell\'ospite',
			'talkRecord.participantsInfoHint' => 'I partecipanti servono solo a documentare i presenti effettivi; non condividono la nota automaticamente e non certificano gli oratori.',
			'talkRecord.participantsInvalid' => 'Seleziona al massimo 100 persone; le etichette ospite devono avere 1–120 caratteri ed essere uniche. Le idoneità potrebbero essere cambiate, controlla l\'elenco.',
			'talkRecord.participantsNoResults' => 'Nessun contatto o collega corrispondente; prova a cercare.',
			'talkRecord.participantsRemove' => 'Rimuovi partecipante',
			'talkRecord.participantsSaveFailed' => 'Impossibile confermare il salvataggio; la selezione è conservata. Riprova o aggiorna.',
			'talkRecord.playbackPauseLabel' => 'Pausa',
			'talkRecord.playbackPlayLabel' => 'Riproduci',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => 'Avanzamento ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => 'Sessione di riproduzione non disponibile, riprova',
			'talkRecord.playbackUnavailable' => 'Nessun permesso di riascolto',
			'talkRecord.prepareTitle' => 'Nuova nota face-to-face',
			'talkRecord.processingReasonLoadFailed' => 'Impossibile ottenere le capacità di elaborazione; questa registrazione sarà trattata come sola registrazione.',
			'talkRecord.processingReasonQuota' => 'Quota di trascrizione momentaneamente non disponibile; verrà salvata solo la registrazione, che resta invariata.',
			'talkRecord.processingReasonUnavailable' => 'Nessun servizio di trascrizione configurato su questa istanza; verrà salvata solo la registrazione.',
			'talkRecord.processingRecordOnly' => 'Solo registrazione',
			'talkRecord.processingRecordOnlyHint' => 'Conserva solo la registrazione, riascoltabile in ogni momento; dopo la riunione puoi aggiungere la trascrizione dai dettagli.',
			'talkRecord.processingRecoveryHint' => 'L\'informativa di elaborazione o la configurazione del processore è stata aggiornata. Dopo la conferma, il caricamento userà la versione attuale qui sotto e la modalità scelta in origine; l\'informativa storica all\'avvio non cambia.',
			'talkRecord.processingRecoveryTitle' => 'Conferma l\'elaborazione della registrazione',
			'talkRecord.processingRecoveryUnavailable' => 'Processore non disponibile. La registrazione resta sul dispositivo e potrà essere caricata dopo il ripristino.',
			'talkRecord.processingSectionTitle' => 'Modalità di elaborazione',
			'talkRecord.processingSummarize' => 'Trascrivi e riassumi',
			'talkRecord.processingTranscribe' => 'Trascrivi in testo',
			'talkRecord.recordingUnavailableMessage' => 'Verifica che non ci siano registrazioni in sospeso, il permesso del microfono e lo spazio locale. Bozze e segmenti esistenti sono conservati.',
			'talkRecord.recordingUnavailableTitle' => 'Impossibile avviare la registrazione al momento',
			'talkRecord.resultBack' => 'Indietro',
			'talkRecord.retentionPolicyLabel' => 'Periodo di conservazione',
			'talkRecord.retryRecordingUpload' => 'Ritenta caricamento',
			'talkRecord.returnToPlayback' => 'Torna alla posizione di riproduzione',
			'talkRecord.roleEditor' => 'Editor',
			'talkRecord.roleEditorHint' => 'Puoi revisionare testo e oratori e modificare le note condivise; condivisione ed eliminazione sono gestite dal creatore.',
			'talkRecord.roleOwner' => 'Creatore',
			'talkRecord.roleViewer' => 'Lettore',
			'talkRecord.saveLocationEmpty' => 'Nessuna posizione di salvataggio disponibile',
			'talkRecord.saveLocationOrgSection' => 'Aziende autorizzate',
			'talkRecord.saveLocationPersonalSection' => 'Personale',
			'talkRecord.saveLocationTitle' => 'Posizione di salvataggio',
			'talkRecord.saveLocationWorkspaceOptional' => 'Senza area di lavoro',
			'talkRecord.saveToChangeAction' => 'Cambia',
			'talkRecord.saveToSectionTitle' => 'Salva in',
			'talkRecord.searchHint' => 'Cerca note face-to-face',
			'talkRecord.segmentAdoptServer' => 'Adotta la versione del server',
			'talkRecord.segmentConflictBody' => 'Il tuo testo è conservato; confrontalo con l\'ultima versione del server e invia di nuovo. Al salvataggio prevale il tuo testo.',
			'talkRecord.segmentConflictTitle' => 'Conflitto di versione: il testo è stato modificato da altri',
			'talkRecord.segmentEditLabel' => 'Correggi il testo',
			'talkRecord.segmentEditPlaceholder' => 'Modifica il testo trascritto',
			'talkRecord.segmentEditTitle' => 'Revisione del segmento',
			'talkRecord.segmentHumanEditedPill' => 'Revisionato manualmente',
			'talkRecord.segmentListenLabel' => ({required Object time}) => 'Riascolta ${time}',
			'talkRecord.segmentOriginalLabel' => 'Versione originale',
			'talkRecord.segmentResubmit' => 'Invia di nuovo',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => 'Intervento di ${speaker} alle ${time}',
			'talkRecord.segmentSave' => 'Salva revisione',
			'talkRecord.segmentSaveFailed' => 'Salvataggio non riuscito. Riprova più tardi; il testo è conservato.',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => 'Punto ${time}',
			'talkRecord.shareAddEntryOrg' => 'Aggiungi colleghi',
			'talkRecord.shareAddEntryPersonal' => 'Aggiungi contatto',
			'talkRecord.shareAddHintOrg' => 'Puoi autorizzare colleghi dell\'azienda attuale conformi ai permessi dell\'area di lavoro',
			'talkRecord.shareAddHintPersonal' => 'Puoi autorizzare i contatti esistenti',
			'talkRecord.shareAllowExportPill' => 'Esportabile',
			'talkRecord.shareCardSendCancelled' => 'Invio annullato; nessuna nuova card inviata.',
			'talkRecord.shareCardSendFailed' => 'Invio non riuscito, riprova',
			'talkRecord.shareCardSendPending' => 'Aggiunto alla coda di invio, ancora senza conferma del server; verifica nella conversazione. Un ritento non creerà messaggi duplicati.',
			'talkRecord.shareCardSenderUnavailable' => 'Impossibile aprire il selettore conversazioni al momento; torna indietro e riprova.',
			'talkRecord.shareCardSending' => 'Elaborazione in corso…',
			'talkRecord.shareCardSent' => 'Card inviata (esempio)',
			'talkRecord.shareConflictHint' => 'Le autorizzazioni sono state aggiornate da altri; aggiorna e riprova.',
			'talkRecord.shareEditorCannotManageAcl' => 'Un editor non può gestire la condivisione né eliminare la nota; per modifiche contatta il creatore.',
			'talkRecord.shareEmptyBody' => 'Questa nota è visibile solo a te per impostazione predefinita; solo un\'autorizzazione esplicita consente consultazione e riascolto.',
			'talkRecord.shareEmptyTitle' => 'Nessuno ancora autorizzato',
			'talkRecord.shareExpiresPill' => ({required Object date}) => 'Valida fino al ${date}',
			'talkRecord.shareGrantEditAction' => 'Modifica',
			'talkRecord.shareGrantRevokeAction' => 'Revoca',
			'talkRecord.shareGrantRoleEditor' => 'Può revisionare e modificare',
			'talkRecord.shareGrantRoleViewer' => 'Può consultare e riascoltare',
			'talkRecord.shareManageTitle' => 'Gestisci condivisione',
			'talkRecord.shareMyPermissionNone' => 'Non hai informazioni di autorizzazione su questa nota; la condivisione è gestita dal creatore.',
			'talkRecord.shareMyPermissionReadonly' => 'Puoi consultare e riascoltare questa nota; la condivisione è gestita dal creatore.',
			'talkRecord.shareMyPermissionTitle' => 'Il mio permesso',
			'talkRecord.shareOwnerRowHint' => 'Il creatore può sempre consultare e gestire la condivisione',
			'talkRecord.shareOwnerRowLabel' => 'Io · Creatore',
			'talkRecord.shareRevokeConfirmAction' => 'Revoca',
			'talkRecord.shareRevokeConfirmBody' => 'Non sarà più possibile accedere alla nota originale. Le copie già esportate o salvate non sono recuperabili.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => 'Revocare l\'accesso di ${name}?',
			'talkRecord.shareRevokeFailedBody' => 'Revoca non riuscita. Riprova più tardi.',
			'talkRecord.shareRevokeFailedTitle' => 'Revoca non riuscita',
			'talkRecord.shareRosterSectionTitle' => 'Chi può consultare',
			'talkRecord.shareSaveFeedback' => 'Permessi salvati',
			'talkRecord.shareSendCard' => 'Invia card',
			'talkRecord.shareSendCardHint' => 'Genera una card della nota face-to-face per un collega; all\'apertura valgono i suoi permessi.',
			'talkRecord.shareSendNeedsGrant' => 'Aggiungi prima un\'autorizzazione per poter inviare la card.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => 'Visibilità attuale della nota: ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => 'Visibile solo a me',
			'talkRecord.shareVisibilitySectionTitle' => 'Visibilità attuale',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => 'Condivisa con ${count} persone',
			'talkRecord.speakerAnonymousPill' => 'Anonimo',
			'talkRecord.speakerAudition' => 'Ascolta il frammento',
			'talkRecord.speakerClaimConflict' => 'Questo oratore è già stato rivendicato da altri; chiedi al creatore di correggere manualmente.',
			'talkRecord.speakerClaimSelf' => 'Sono io',
			'talkRecord.speakerDirectoryUnavailable' => 'L\'elenco partecipanti non è ancora collegato; non è possibile scegliere colleghi al momento. Puoi prima impostare un nome visualizzato.',
			'talkRecord.speakerManualPill' => 'Contrassegnato manualmente',
			'talkRecord.speakerMarkColleague' => 'Contrassegna collega',
			'talkRecord.speakerSelfClaimPill' => 'Auto-dichiarato',
			'talkRecord.speakerSetName' => 'Imposta nome visualizzato',
			'talkRecord.speakerSetNameConfirm' => 'Salva',
			'talkRecord.speakerSetNameTitle' => 'Imposta nome visualizzato',
			'talkRecord.speakerSourceHint' => 'Questa attribuzione è un contrassegno manuale o un\'autodichiarazione; non costituisce autenticazione dell\'identità.',
			'talkRecord.speakerUnknown' => 'Oratore sconosciuto',
			'talkRecord.speakersEntry' => 'Revisione oratori',
			'talkRecord.speakersScopeHint' => 'Le impostazioni oratore valgono solo per questa nota; il contrassegno manuale non è autenticazione e non crea profili vocali.',
			'talkRecord.speakersTitle' => 'Revisione oratori',
			'talkRecord.startRecording' => 'Avvia registrazione',
			'talkRecord.statusAssembling' => 'Assemblaggio audio in corso',
			'talkRecord.statusNoSpeech' => 'Nessuna voce trascrivibile rilevata',
			'talkRecord.statusRecordOnly' => 'Solo registrazione',
			'talkRecord.statusRecording' => 'Registrazione in corso',
			'talkRecord.statusTranscribeFailed' => 'Trascrizione non riuscita, la registrazione resta ascoltabile',
			'talkRecord.statusTranscribeQueued' => 'Trascrizione in coda',
			'talkRecord.statusTranscribeReady' => 'Trascritta',
			'talkRecord.statusTranscribeRunning' => 'Trascrizione in corso',
			'talkRecord.statusUploadFailed' => 'Caricamento non riuscito, riprova',
			'talkRecord.statusUploading' => 'Caricamento in corso',
			'talkRecord.statusVerifying' => 'Verifica del caricamento',
			'talkRecord.summaryActionsTitle' => 'Bozza delle attività',
			'talkRecord.summaryAssigneeUnset' => 'Responsabile non definito',
			'talkRecord.summaryDecisionsTitle' => 'Punti chiave discussi',
			'talkRecord.summaryDraftBadge' => 'Bozza IA · Verifica prima dell\'uso',
			'talkRecord.summaryFailed' => 'Generazione del riepilogo non riuscita. Riprova più tardi.',
			'talkRecord.summaryJumpToSource' => 'Vedi la fonte nel testo',
			'talkRecord.summaryNoSource' => 'Ancora nessun testo; impossibile generare il riepilogo.',
			'talkRecord.summaryNotGenerated' => 'Testo generato; il riepilogo non è ancora stato richiesto.',
			'talkRecord.summaryQueued' => 'Riepilogo in coda; mostrato una volta generato.',
			'talkRecord.summaryRunning' => 'Riepilogo in corso; mostrato una volta generato.',
			'talkRecord.summarySectionTitle' => 'Riepilogo',
			'talkRecord.summaryStaleBanner' => 'Testo o attribuzioni aggiornati; il riepilogo potrebbe non essere aggiornato',
			'talkRecord.summaryUnavailable' => 'Nessun servizio di riepilogo configurato su questa istanza.',
			'talkRecord.tabSummary' => 'Riepilogo',
			'talkRecord.tabTranscript' => 'Trascrizione',
			'talkRecord.transcriptEmpty' => 'Ancora nessun segmento di trascrizione',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '${count} occorrenze; tocca un punto per riascoltare lì',
			'talkRecord.transcriptNoHit' => 'Nessun segmento trovato',
			'talkRecord.transcriptSearchHint' => 'Cerca nel testo',
			'talkRecord.transferBackToDetail' => 'Torna ai dettagli',
			'talkRecord.transferCandidateEmpty' => 'Nessun collega candidato idoneo',
			'talkRecord.transferCandidateHint' => 'I candidati sono colleghi dell\'azienda attuale conformi ai permessi dell\'area di lavoro; l\'idoneità finale è decisa dal server.',
			'talkRecord.transferCandidateSectionTitle' => 'Scegli il nuovo responsabile',
			'talkRecord.transferConfirmAction' => 'Conferma trasferimento',
			'talkRecord.transferConfirmKeepOff' => 'Dopo il trasferimento non conserverai né il permesso di consultazione né la gestione di questa nota.',
			'talkRecord.transferConfirmKeepOn' => 'Dopo il trasferimento conservi il permesso di consultazione; la gestione passa al nuovo responsabile.',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => 'La responsabilità sarà trasferita a: ${name}',
			'talkRecord.transferConfirmTitle' => 'Confermare il trasferimento di responsabilità?',
			'talkRecord.transferConflictHint' => 'La nota è stata aggiornata da altri; aggiorna e riprova.',
			'talkRecord.transferCreatedByHint' => 'La nota del creatore resta invariata; questa azione è indipendente dai permessi di condivisione.',
			'talkRecord.transferFailedBody' => 'Trasferimento non riuscito. Riprova più tardi.',
			'talkRecord.transferKeepDefaultHint' => 'Per impostazione predefinita non conservato: dopo il trasferimento non potrai più accedere a questa nota.',
			'talkRecord.transferKeepOnHint' => 'Se conservato, potrai continuare a consultare e riascoltare; condivisione ed eliminazione sono gestite dal nuovo responsabile.',
			'talkRecord.transferKeepSectionTitle' => 'Accesso del responsabile precedente',
			'talkRecord.transferKeepViewer' => 'Conserva il mio permesso di consultazione dopo il trasferimento',
			'talkRecord.transferOnlyOwner' => 'Solo il responsabile attuale può trasferire la responsabilità.',
			'talkRecord.transferPersonalUnsupported' => 'Il trasferimento di responsabilità non è supportato per le note personali.',
			'talkRecord.transferScopeHint' => 'Il trasferimento cambia solo il responsabile; l\'appartenenza (azienda e area di lavoro) resta invariata.',
			'talkRecord.transferSubmit' => 'Trasferisci responsabilità',
			'talkRecord.transferSubmitting' => 'Trasferimento in corso…',
			'talkRecord.transferSuccessKeptAccess' => 'Conservi il permesso di consultazione; la condivisione è gestita dal nuovo responsabile.',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => 'Nuovo responsabile: ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => 'L\'appartenenza resta invariata (azienda e area di lavoro).',
			'talkRecord.transferSuccessTitle' => 'Responsabilità trasferita',
			'talkRecord.transferTitle' => 'Trasferisci responsabilità',
			'talkRecord.untitledRecord' => 'Nota senza titolo',
			'talkRecord.uploadNoticeHint' => 'Conferma l\'informativa attuale della registrazione. Questa conferma vale per il caricamento attuale; non riscrive la conferma storica dell\'avvio né cambia lo spazio di salvataggio.',
			'talkRecord.uploadNoticeTitle' => 'Conferma prima del caricamento',
			'talkRecord.uploadRecording' => 'Carica registrazione',
			'talkRecord.visibilityOwnerOnly' => 'Visibile solo a me',
			'talkRecord.visibilityShared' => 'Condivisa',
			'welcome.step1Title' => 'Connessione semplice',
			'welcome.step1Desc' => 'Sperimenta la gioia di una comunicazione senza intoppi. In qualsiasi momento, ovunque.',
			'welcome.step2Title' => 'Sicuro e privato',
			'welcome.step2Desc' => 'Crittografia end-to-end Mantiene i tuoi momenti personali strettamente tuoi.',
			'welcome.step3Title' => 'Pronto a esplorare?',
			'welcome.step3Desc' => 'Unisciti a una comunità vibrante. Iniziamo la conversazione!',
			'welcome.next' => 'Avanti',
			'welcome.getStarted' => 'Inizia',
			'welcome.skip' => 'Salta',
			'workspace.archiveConfirm' => 'Conferma archiviazione',
			'workspace.archiveDesc' => 'Dopo l\'archiviazione tutti saranno in sola lettura (le operazioni di scrittura saranno rifiutate dal server); è possibile ripristinare in qualsiasi momento',
			'workspace.archiveEntry' => 'Archivia area di lavoro',
			'workspace.archiveTitle' => 'Archivia area di lavoro',
			'workspace.archivedBadge' => 'Archiviata',
			'workspace.archivedBanner' => 'Area di lavoro archiviata: i contenuti sono consultabili, le operazioni di scrittura sono disabilitate; l\'Owner può ripristinarla dalla pagina membri',
			'workspace.brandingColorHelper' => 'Sono supportati solo #RRGGBB / #AARRGGBB; i valori non validi ricadono sul colore del tema predefinito',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorInvalid' => 'Formato del colore principale non corretto, sono supportati solo #RRGGBB / #AARRGGBB',
			'workspace.brandingColorLabel' => 'Colore principale (primaryColor)',
			'workspace.brandingEntry' => 'Impostazioni brand (nome / logo / colore principale)',
			'workspace.brandingLogoHint' => 'https://… (URL dell\'immagine del logo dell\'area di lavoro)',
			'workspace.brandingLogoLabel' => 'URL del logo',
			'workspace.brandingNameLabel' => 'Nome del brand',
			'workspace.brandingPreview' => 'Anteprima colore principale',
			'workspace.brandingPreviewApplied' => 'Il colore principale attuale sarà applicato all\'interno dell\'area di lavoro',
			'workspace.brandingPreviewFallback' => 'Valore non impostato o non valido, uso del colore del tema predefinito',
			'workspace.brandingSaved' => 'Impostazioni del brand salvate',
			'workspace.brandingTitle' => 'Brand dell\'area di lavoro',
			'workspace.changeRoleTitle' => ({required Object name}) => 'Modifica il ruolo nell\'area di lavoro di ${name}',
			'workspace.channelDetailTitle' => 'Canale',
			'workspace.channelTileSubtitle' => ({required Object count}) => '${count} iscritti',
			'workspace.channelsEmptySubtitle' => 'I canali servono a pubblicare contenuti in modo continuativo (annunci/materiali); per discutere vai ai gruppi',
			'workspace.channelsEmptyTitle' => 'Nessun canale nell\'area di lavoro per ora',
			'workspace.createDesc' => 'Con una sola creazione, automaticamente: area di lavoro, tu (come Owner, membro dell\'area di lavoro), canale Announcements e gruppo General. Tutto riesce o tutto viene annullato.',
			'workspace.createEntry' => 'Crea area di lavoro',
			'workspace.createIdempotentHit' => 'Esiste già un\'area di lavoro con questo nome, accesso diretto',
			'workspace.createNameHint' => 'Ad es.: Team rifacimento sito web',
			'workspace.createNameLabel' => 'Nome area di lavoro',
			'workspace.createNameRequired' => 'Il nome dell\'area di lavoro non può essere vuoto',
			'workspace.createSubmit' => 'Crea',
			'workspace.createSuccess' => 'Area di lavoro creata con successo',
			'workspace.createTemplateChannel' => 'Canale Announcements (diventerai editore e iscritto del canale)',
			'workspace.createTemplateGroup' => 'Gruppo General (diventerai membro del gruppo)',
			'workspace.createTemplateOwner' => 'Diventerai Owner dell\'area di lavoro (membro dell\'area di lavoro)',
			'workspace.createTemplateTitle' => 'Verrà inizializzato automaticamente',
			'workspace.createTitle' => 'Crea area di lavoro',
			'workspace.emptyNoWorkspace' => 'Seleziona o crea prima un\'area di lavoro',
			'workspace.experienceModePersonal' => 'Personale',
			'workspace.governanceTitle' => 'Governance dell\'area di lavoro',
			'workspace.groupTileSubtitle' => ({required Object count}) => '${count} membri del gruppo',
			'workspace.groupsEmptySubtitle' => 'I gruppi sono gli spazi di discussione in tempo reale dell\'area di lavoro (unico punto d\'accesso alla chat)',
			'workspace.groupsEmptyTitle' => 'Non fai ancora parte di nessun gruppo dell\'area di lavoro',
			'workspace.inviteCodeCopy' => 'Copia',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => 'Valido fino a ${expiresAt}',
			'workspace.inviteCodeGenerate' => 'Genera codice team',
			'workspace.inviteCodeRevoke' => 'Revoca',
			'workspace.inviteCodeSectionTitle' => 'Invito con codice team',
			'workspace.inviteDesc' => 'Sono invitabili solo utenti registrati; entrare nell\'area di lavoro non aggiunge automaticamente a gruppi né iscrive ai canali — puoi far entrare contemporaneamente nel gruppo General e inviare l\'invito al canale Announcements',
			'workspace.inviteEntry' => 'Invita membri nell\'area di lavoro',
			'workspace.inviteJoinGroupOption' => 'Entra anche nel gruppo General (diventa membro del gruppo)',
			'workspace.inviteOptionUnavailable' => 'Risorsa corrispondente non trovata, opzione non disponibile',
			'workspace.inviteResultChannel' => 'Invito al canale Announcements inviato (dopo l\'accettazione diventa iscritto)',
			'workspace.inviteResultGroup' => 'Ingresso nel gruppo General (diventa membro del gruppo)',
			'workspace.inviteResultWorkspace' => 'Ingresso nell\'area di lavoro (diventa membro dell\'area di lavoro)',
			'workspace.inviteResultsTitle' => 'Risultati (tre operazioni indipendenti)',
			'workspace.inviteSearchHint' => 'Cerca per nome utente / ID utente',
			'workspace.inviteSubmit' => 'Invia invito',
			'workspace.inviteSubscribeChannelOption' => 'Invia anche l\'invito al canale Announcements',
			'workspace.inviteTitle' => 'Invita membri nell\'area di lavoro',
			'workspace.joinAlreadyMember' => 'Sei già in questa area di lavoro',
			'workspace.joinCodeHint' => '8 caratteri tra lettere maiuscole o numeri',
			'workspace.joinCodeLabel' => 'Codice team',
			'workspace.joinDesc' => 'Inserisci il codice team per entrare nell\'area di lavoro',
			'workspace.joinEntry' => 'Entra nell\'area di lavoro',
			'workspace.joinByTeamCode' => 'Unisciti a uno workspace con codice team',
			'workspace.joinExpiredCode' => 'Codice team scaduto',
			'workspace.joinInvalidCode' => 'Codice team non valido o non più utilizzabile',
			'workspace.joinSubmit' => 'Entra',
			'workspace.joinSuccess' => ({required Object name}) => 'Sei entrato in «${name}»',
			'workspace.joinTitle' => 'Entra nell\'area di lavoro',
			'workspace.membersCountLabel' => ({required Object count}) => '${count} membri',
			'workspace.membersEmpty' => 'Nessun membro dell\'area di lavoro per ora',
			'workspace.membersEmptySubtitle' => 'Invita utenti registrati a diventare membri dell\'area di lavoro (Owner / Member / Guest)',
			'workspace.membersTitle' => 'Membri dell\'area di lavoro',
			'workspace.membersViewAll' => 'Vedi tutti',
			'workspace.navChannels' => 'Canali',
			'workspace.navGroups' => 'Gruppi',
			'workspace.navOverview' => 'Panoramica',
			'workspace.navProjects' => 'Progetti',
			'workspace.overviewPinnedContent' => 'Contenuti in evidenza dei canali',
			'workspace.overviewPinnedEmpty' => 'Nessun contenuto in evidenza nei canali; gli annunci dei gruppi non vengono aggregati qui (gli annunci appartengono ai singoli gruppi)',
			'workspace.overviewRecentFiles' => 'File recenti',
			'workspace.overviewRecentFilesEmpty' => 'I file caricati di recente verranno mostrati qui; puoi vedere gli allegati anche all\'interno dei singoli canali',
			'workspace.overviewResources' => 'Riepilogo risorse',
			'workspace.overviewTitle' => 'Panoramica',
			'workspace.pickerEmptySubtitle' => 'Crea un\'area di lavoro e avvia la collaborazione del team in 3 minuti (canale Announcements e gruppo General creati automaticamente)',
			'workspace.pickerEmptyTitle' => 'Nessuna area di lavoro per ora',
			'workspace.pickerTitle' => 'Le mie aree di lavoro',
			'workspace.projectChannelEmptySubtitle' => 'Dopo aver collegato un canale dell\'area di lavoro, i suoi contenuti in evidenza e i post recenti verranno aggregati in questo progetto',
			'workspace.projectChannelEmptyTitle' => 'Nessun canale collegato per ora',
			'workspace.projectChannelLinkExistingToast' => 'Questo canale è già collegato',
			'workspace.projectChannelLinkTitle' => 'Seleziona i canali da collegare',
			'workspace.projectChannelLinkedToast' => 'Canale collegato',
			'workspace.projectChannelNoCandidate' => 'Nessun canale candidato collegabile',
			'workspace.projectChannelUnlinkDesc' => 'Dopo lo scollegamento i contenuti del canale non verranno più aggregati in questo progetto',
			'workspace.projectChannelUnlinkSubmit' => 'Scollega',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => 'Scollega ${name}',
			'workspace.projectChannelUnlinkedToast' => 'Scollegato',
			'workspace.projectChannelsEntry' => 'Canali del progetto',
			'workspace.projectChannelsTitle' => 'Canali del progetto',
			'workspace.projectCreateEntry' => 'Nuovo progetto',
			'workspace.projectCreateSuccess' => 'Progetto creato con successo',
			'workspace.projectCreateTitle' => 'Nuovo progetto',
			'workspace.projectDescHint' => 'Cosa deve consegnare questo progetto?',
			'workspace.projectDescLabel' => 'Descrizione del progetto (opzionale)',
			'workspace.projectDetailTitle' => 'Dettagli progetto',
			'workspace.projectGuestReadonly' => 'Come Ospite (Guest) il progetto è in sola lettura',
			'workspace.projectInsightsActivityEmpty' => 'Nessuna attività per questo progetto',
			'workspace.projectInsightsEntry' => 'Aggregazione contenuti',
			'workspace.projectInsightsPinnedEmpty' => 'I canali collegati non hanno contenuti in evidenza per ora',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => 'Pubblicato da ${name}',
			'workspace.projectInsightsPostsEmpty' => 'I canali collegati non hanno post per ora',
			'workspace.projectInsightsResourcesEmpty' => 'Nessun link alle risorse per questo progetto',
			'workspace.projectInsightsTabActivity' => 'Attività del progetto',
			'workspace.projectInsightsTabPinned' => 'Messaggi in evidenza',
			'workspace.projectInsightsTabPosts' => 'Post correlati',
			'workspace.projectInsightsTabResources' => 'Link alle risorse',
			'workspace.projectLoadMore' => 'Carica altro',
			'workspace.projectMarkDone' => 'Segna come completato',
			'workspace.projectMemberAlreadyRemovedToast' => 'Questo utente non è più tra i membri del progetto',
			'workspace.projectMemberEmptySubtitle' => 'Il responsabile del progetto può invitare utenti registrati a unirsi a questo progetto',
			'workspace.projectMemberEmptyTitle' => 'Nessun membro del progetto per ora',
			'workspace.projectMemberInviteExisting' => 'Questo utente è già membro del progetto',
			'workspace.projectMemberInviteFieldHint' => 'ID dell\'utente registrato da invitare',
			'workspace.projectMemberInviteInvalidUid' => 'Inserisci un ID utente valido',
			'workspace.projectMemberInviteSubmit' => 'Invita',
			'workspace.projectMemberInviteSuccess' => 'Aggiunto ai membri del progetto',
			'workspace.projectMemberInviteTitle' => 'Invita membri nel progetto',
			'workspace.projectMemberRemoveConfirmDesc' => 'Dopo la rimozione l\'utente perderà l\'accesso ai contenuti di questo progetto (potrà essere invitato di nuovo)',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'Rimuovi il membro del progetto ${name}',
			'workspace.projectMemberRemoveSubmit' => 'Rimuovi',
			'workspace.projectMemberRemovedToast' => 'Rimosso',
			'workspace.projectMemberTransferConfirm' => 'Conferma trasferimento',
			'workspace.projectMemberTransferDesc' => 'Dopo il trasferimento l\'altro otterrà il pieno controllo di gestione di questo progetto',
			'workspace.projectMemberTransferDoneToast' => 'Responsabilità del progetto trasferita',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'Trasferisci la responsabilità del progetto a ${name}',
			'workspace.projectMembersEntry' => 'Membri',
			'workspace.projectMembersTitle' => 'Membri del progetto',
			'workspace.projectMilestoneAlreadyReachedToast' => 'Questa milestone è già stata raggiunta',
			'workspace.projectMilestoneCreateSubmit' => 'Crea',
			'workspace.projectMilestoneCreateTitle' => 'Nuova milestone',
			'workspace.projectMilestoneCreatedToast' => 'Milestone creata',
			'workspace.projectMilestoneDueDateInvalid' => 'Il formato della data deve essere YYYY-MM-DD',
			'workspace.projectMilestoneDueDateLabel' => 'Data di scadenza (YYYY-MM-DD, opzionale)',
			'workspace.projectMilestoneDueLabel' => 'Scadenza',
			'workspace.projectMilestoneEmptySubtitle' => 'Contrassegna i nodi chiave del progetto con le milestone (pianificata → raggiunta, a senso unico)',
			'workspace.projectMilestoneEmptyTitle' => 'Nessuna milestone per ora',
			'workspace.projectMilestoneFilterAll' => 'Tutte',
			'workspace.projectMilestoneFilterPlanned' => 'Pianificate',
			'workspace.projectMilestoneFilterReached' => 'Raggiunte',
			'workspace.projectMilestoneNameLabel' => 'Nome',
			'workspace.projectMilestoneNameRequired' => 'Il nome della milestone non può essere vuoto',
			'workspace.projectMilestoneReach' => 'Segna come raggiunta',
			'workspace.projectMilestoneReachedHint' => 'Raggiunta (non è possibile tornare indietro)',
			'workspace.projectMilestoneReachedToast' => 'Milestone raggiunta',
			'workspace.projectMilestonesEntry' => 'Milestone',
			'workspace.projectMilestonesTitle' => 'Milestone',
			'workspace.projectNameHint' => 'Ad es.: Rifacimento sito web',
			'workspace.projectNameLabel' => 'Nome progetto',
			'workspace.projectNameRequired' => 'Il nome del progetto non può essere vuoto',
			'workspace.projectNoPermission' => 'Nessun permesso: visibile solo ai membri del progetto, al responsabile del progetto o all\'Owner dell\'area di lavoro',
			'workspace.projectOwnerLabel' => 'Responsabile',
			'workspace.projectReopen' => 'Riapri progetto',
			'workspace.projectStatusActive' => 'In corso',
			'workspace.projectStatusChanged' => 'Stato del progetto aggiornato',
			'workspace.projectStatusDone' => 'Completato',
			'workspace.projectStatusLabel' => 'Stato',
			'workspace.projectSubmit' => 'Crea',
			'workspace.projectTasksSection' => 'Attività',
			'workspace.projectW2SectionTitle' => 'Collaborazione progetto',
			'workspace.projectsEmptySubtitle' => 'I progetti servono a monitorare obiettivi di consegna chiari; valgono anche per le aree di lavoro comunitarie con soli canali e gruppi',
			'workspace.projectsEmptyTitle' => 'Nessun progetto per ora',
			'workspace.projectsLoadMore' => 'Carica altro',
			'workspace.removeMemberConfirm' => 'Conferma rimozione',
			'workspace.removeMemberDesc' => 'Dopo la rimozione perderà subito l\'accesso all\'area di lavoro; se ha ancora attività non completate o progetti a sua responsabilità, il server restituirà un elenco di conflitti e annullerà la rimozione',
			'workspace.removeMemberTitle' => ({required Object name}) => 'Rimuovi il membro dell\'area di lavoro ${name}',
			'workspace.restoreConfirm' => 'Conferma ripristino',
			'workspace.restoreDesc' => 'Dopo il ripristino l\'area di lavoro tornerà in lettura e scrittura',
			'workspace.restoreEntry' => 'Ripristina area di lavoro',
			'workspace.restoreTitle' => 'Ripristina area di lavoro',
			'workspace.resultFailed' => 'Non riuscito',
			'workspace.resultIdle' => 'Non eseguito',
			'workspace.resultRunning' => 'In corso',
			'workspace.resultSuccess' => 'Riuscito',
			'workspace.roleGuest' => 'Guest',
			'workspace.roleMember' => 'Member',
			'workspace.roleOwner' => 'Owner',
			'workspace.switchToPersonal' => 'Passa a personale',
			'workspace.switchWorkspace' => 'Cambia area di lavoro',
			'workspace.taskAdvanceTo' => ({required Object status}) => 'Avanza a «${status}»',
			'workspace.taskAssigneeLabel' => 'Responsabile (membro dell\'area di lavoro)',
			'workspace.taskAssigneeNone' => 'Non assegnare per ora',
			'workspace.taskAssigneeRefresh' => 'Aggiorna i candidati responsabili',
			'workspace.taskCreatedToast' => 'Attività creata',
			'workspace.taskEmptySubtitle' => 'Monitora l\'esecuzione con quattro stati: da fare → in corso → in revisione → completata',
			'workspace.taskEmptyTitle' => 'Nessuna attività per ora',
			'workspace.taskExistingToast' => 'Esiste già un\'attività con lo stesso titolo, verrà usata quella esistente',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => 'Riporta "${title}" a…',
			'workspace.taskFilterAll' => 'Tutte',
			'workspace.taskFormCreateTitle' => 'Nuova attività',
			'workspace.taskFormEditTitle' => 'Modifica attività',
			'workspace.taskNewEntry' => 'Nuova attività',
			'workspace.taskStatusDoing' => 'In corso',
			'workspace.taskStatusDone' => 'Completata',
			'workspace.taskStatusMovedToast' => ({required Object status}) => 'Spostata a «${status}»',
			'workspace.taskStatusReview' => 'In revisione',
			'workspace.taskStatusTodo' => 'Da fare',
			'workspace.taskSubmitCreate' => 'Crea attività',
			'workspace.taskSubmitSave' => 'Salva',
			'workspace.taskTitleLabel' => 'Titolo attività',
			'workspace.taskTitleRequired' => 'Il titolo dell\'attività non può essere vuoto',
			'workspace.taskUpdatedToast' => 'Attività salvata',
			'workspace.transferConfirm' => 'Conferma trasferimento',
			'workspace.transferDesc' => 'Dopo il trasferimento diventerai un normale membro dell\'area di lavoro (Member) e l\'altro otterrà tutti i poteri di governance',
			'workspace.transferTitle' => ({required Object name}) => 'Trasferisci il ruolo di Owner principale a ${name}',
			'workspace.advancedFeatures' => 'Funzioni avanzate',
			'workspace.assistantEntry' => 'Assistente IA',
			'workspace.comingSoon' => 'In arrivo',
			'workspace.createOrJoinEnterprise' => 'Crea o entra in un\'organizzazione',
			'workspace.featureComingSoon' => 'Funzionalità in sviluppo',
			'workspace.filterDm' => 'Messaggi diretti',
			'workspace.filterEdit' => 'Modifica',
			'workspace.filterEmptyTitle' => 'Nessuna conversazione corrispondente',
			'workspace.filterExternalChat' => 'Chat esterni',
			'workspace.filterFlagged' => 'Contrassegnati',
			'workspace.filterInternalChat' => 'Chat interni',
			'workspace.filterMentions' => 'Menzioni',
			'workspace.filterUnread' => 'Non letti',
			'workspace.filterUnreadEmptyTitle' => 'Nessuna conversazione non letta',
			'workspace.myCard' => 'La mia card',
			'workspace.orgUnverified' => 'Non verificata',
			'workspace.recordFaceChat' => 'Registra chat faccia a faccia',
			'workspace.smartSummary' => 'Riepilogo intelligente',
			'workspace.tabSchedule' => 'Agenda',
			'workspace.tabTodo' => 'Da fare',
			'workspace.takeABreak' => 'Fai una pausa',
			'workspace.todoEmptyTitle' => 'Nessuna attività',
			'workspace.contentProtectedPending' => 'Contenuto temporaneamente nascosto, in attesa di riautorizzazione',
			'workspace.contentProtectedRetry' => 'Verifica di nuovo',
			'workspace.contentRevoked' => 'Non hai più accesso a questo contenuto dell\'area di lavoro',
			_ => null,
		};
	}
}
