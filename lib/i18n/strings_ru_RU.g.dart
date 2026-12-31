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
class TranslationsRuRu extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsRuRu({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ruRu,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru-RU>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsRuRu _root = this; // ignore: unused_field

	@override 
	TranslationsRuRu $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsRuRu(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$ru_RU account = _Translations$account$ru_RU._(_root);
	@override late final _Translations$agent$ru_RU agent = _Translations$agent$ru_RU._(_root);
	@override late final _Translations$agentTask$ru_RU agentTask = _Translations$agentTask$ru_RU._(_root);
	@override late final _Translations$appeal$ru_RU appeal = _Translations$appeal$ru_RU._(_root);
	@override late final _Translations$attachmentManager$ru_RU attachmentManager = _Translations$attachmentManager$ru_RU._(_root);
	@override late final _Translations$billing$ru_RU billing = _Translations$billing$ru_RU._(_root);
	@override late final _Translations$channel$ru_RU channel = _Translations$channel$ru_RU._(_root);
	@override late final _Translations$chat$ru_RU chat = _Translations$chat$ru_RU._(_root);
	@override late final _Translations$common$ru_RU common = _Translations$common$ru_RU._(_root);
	@override late final _Translations$complaint$ru_RU complaint = _Translations$complaint$ru_RU._(_root);
	@override late final _Translations$complaintReason$ru_RU complaintReason = _Translations$complaintReason$ru_RU._(_root);
	@override late final _Translations$contact$ru_RU contact = _Translations$contact$ru_RU._(_root);
	@override late final _Translations$customerService$ru_RU customerService = _Translations$customerService$ru_RU._(_root);
	@override late final _Translations$discovery$ru_RU discovery = _Translations$discovery$ru_RU._(_root);
	@override late final _Translations$enterpriseAnnouncements$ru_RU enterpriseAnnouncements = _Translations$enterpriseAnnouncements$ru_RU._(_root);
	@override late final _Translations$enterpriseApp$ru_RU enterpriseApp = _Translations$enterpriseApp$ru_RU._(_root);
	@override late final _Translations$enterpriseOa$ru_RU enterpriseOa = _Translations$enterpriseOa$ru_RU._(_root);
	@override late final _Translations$error$ru_RU error = _Translations$error$ru_RU._(_root);
	@override late final _Translations$group$ru_RU group = _Translations$group$ru_RU._(_root);
	@override late final _Translations$groupCategory$ru_RU groupCategory = _Translations$groupCategory$ru_RU._(_root);
	@override late final _Translations$groupDiscovery$ru_RU groupDiscovery = _Translations$groupDiscovery$ru_RU._(_root);
	@override late final _Translations$groupList$ru_RU groupList = _Translations$groupList$ru_RU._(_root);
	@override late final _Translations$groupSchedule$ru_RU groupSchedule = _Translations$groupSchedule$ru_RU._(_root);
	@override late final _Translations$groupTag$ru_RU groupTag = _Translations$groupTag$ru_RU._(_root);
	@override late final _Translations$groupTask$ru_RU groupTask = _Translations$groupTask$ru_RU._(_root);
	@override late final _Translations$groupVote$ru_RU groupVote = _Translations$groupVote$ru_RU._(_root);
	@override late final _Translations$main$ru_RU main = _Translations$main$ru_RU._(_root);
	@override late final _Translations$mention$ru_RU mention = _Translations$mention$ru_RU._(_root);
	@override late final _Translations$momentFriendPicker$ru_RU momentFriendPicker = _Translations$momentFriendPicker$ru_RU._(_root);
	@override late final _Translations$momentNotify$ru_RU momentNotify = _Translations$momentNotify$ru_RU._(_root);
	@override late final _Translations$organization$ru_RU organization = _Translations$organization$ru_RU._(_root);
	@override late final _Translations$passport$ru_RU passport = _Translations$passport$ru_RU._(_root);
	@override late final _Translations$splash$ru_RU splash = _Translations$splash$ru_RU._(_root);
	@override late final _Translations$talkRecord$ru_RU talkRecord = _Translations$talkRecord$ru_RU._(_root);
	@override late final _Translations$welcome$ru_RU welcome = _Translations$welcome$ru_RU._(_root);
	@override late final _Translations$workspace$ru_RU workspace = _Translations$workspace$ru_RU._(_root);
}

// Path: account
class _Translations$account$ru_RU extends Translations$account$zh_CN {
	_Translations$account$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get account => 'Аккаунт';
	@override String get accountSecurity => 'Безопасность аккаунта';
	@override String get avatar => 'Аватар';
	@override String get accountSecurityEnhance => 'Повысить безопасность аккаунта';
	@override String get bindMobile => 'Привязать мобильный';
	@override String get bindMobileFor => 'Для входа, восстановления пароля и уведомлений';
	@override String get linkEmail => 'Связать электронную почту';
	@override String get linkEmailFor => 'Для входа, проверки личности и получения счетов';
	@override String get codeSentToEmail => 'Код подтверждения отправлен на электронную почту';
	@override String get codeSentToMobile => 'Код подтверждения отправлен на мобильный';
	@override String get currentDevice => 'Текущее устройство';
	@override String get deviceAvailableSpace => 'Доступное место на устройстве';
	@override String get deviceList => 'Список устройств';
	@override String get deviceName => 'Имя устройства';
	@override String get deviceType => 'Тип устройства';
	@override String get deviceUsedSpace => 'Использованное место на устройстве';
	@override String get email => 'Электронная почта';
	@override String get forgotPassword => 'Забыли пароль?';
	@override String get gender => 'Пол';
	@override String get groupQrcode => 'QR-код группы';
	@override String get hintLoginAccount => 'Аккаунт/Эл. почта';
	@override String get logOut => 'Выйти';
	@override String get areYouSureLogOut => 'Вы уверены, что хотите выйти?';
	@override String get login => 'Войти';
	@override String get loginDeviceManagement => 'Управление устройствами входа';
	@override String get loginEmail => 'Эл. почта для входа';
	@override String get logoutAccount => 'Удалить аккаунт';
	@override String get mobile => 'Мобильный';
	@override String get mobileQuickLogin => 'Быстрый вход';
	@override String get myAccount => 'Мой аккаунт';
	@override String get myQrcode => 'Мой QR-код';
	@override String get newPassword => 'Новый пароль';
	@override String get newlyRegisteredPeople => 'Недавно зарегистрированные';
	@override String get nickname => 'Никнейм';
	@override String get nicknameHint => 'Введите никнейм';
	@override String get password => 'Пароль';
	@override String get recoverPassword => 'Восстановить пароль';
	@override String get birthday => 'Дата рождения';
	@override String get region => 'Регион';
	@override String get retypePassword => 'Введите пароль снова';
	@override String get scanQrCode => 'Сканировать QR-код';
	@override String get setNickname => 'Установить никнейм';
	@override String get signature => 'Подпись';
	@override String get signup => 'Регистрация';
	@override String get sourceQrcode => 'Добавить через сканирование';
	@override String get changeEmail => 'Изменить эл. почту';
	@override String get bindEmail => 'Привязать эл. почту';
	@override String get currentEmail => 'Текущая эл. почта';
	@override String get setPassword => 'Установить пароль';
	@override String get setLoginPassword => 'Установить пароль для входа';
	@override String get enhanceAccountSecurity => 'Повысить безопасность аккаунта';
	@override String get passwordLengthRequirement => 'Пароль: 4-32 символа';
	@override String passwordMinLength({required Object min}) => 'Пароль должен быть не менее ${min} символов';
	@override String get pleaseEnterPassword => 'Пожалуйста, введите пароль';
	@override String get changeMobile => 'Изменить мобильный';
	@override String get currentMobile => 'Текущий мобильный';
	@override String get newMobile => 'Новый мобильный';
	@override String get enterMobileHint => 'Введите номер мобильного';
	@override String get privacyLogoutAccount => 'Удалить аккаунт';
	@override String get wallet => 'Кошелёк';
	@override String get changeLoginPassword => 'Изменить пароль для входа';
	@override String get otherDevice => 'Другое устройство';
	@override String get loginPassword => 'Пароль для входа';
	@override String get loginPasswordDesc => 'Используется для входа в аккаунт IMBoy';
	@override String get oldPassword => 'Старый пароль';
	@override String get enterOldPassword => 'Пожалуйста, введите старый пароль';
	@override String get enterNewPassword => 'Пожалуйста, введите новый пароль';
	@override String get enterNewPasswordAgain => 'Пожалуйста, введите новый пароль ещё раз';
	@override String get myQRCode => 'Мой QR-код';
	@override String get profile => 'Профиль';
	@override String get setGender => 'Установить пол';
	@override String get setBirthday => 'Установить дату рождения';
	@override String get nicknameRules => '• 2–24 символа • Нельзя только пробелы или только эмодзи • Нельзя чувствительные слова • После изменения отображается во всех чатах';
	@override String get refreshDeviceKey => 'Обновить ключ устройства';
	@override String get refreshDeviceKeyHint => 'Если сообщения не расшифровываются, обновите ключ этой кнопкой';
	@override String get refreshingDeviceKey => 'Обновление ключа устройства...';
	@override String get deviceKeyRefreshed => 'Ключ устройства обновлён';
	@override String get rechargeTitle => 'Пополнение';
	@override String get rechargeAmountHint => 'Введите сумму пополнения (юаней), 0.01–10000';
	@override String get rechargeAmountExample => 'Например: 100';
	@override String get e2eeDeviceIdLabel => 'ID устройства';
	@override String get webQRLoginTitle => 'Вход по QR-коду';
	@override String get webQRLoginHint => 'Отсканируйте QR-код приложением ImBoy на телефоне';
	@override String get webSwitchToPassword => 'Войти по паролю';
	@override String get webPasswordLoginTitle => 'Вход по аккаунту';
	@override String get webAccountHint => 'Введите аккаунт/телефон/email';
	@override String get webPasswordHint => 'Введите пароль';
	@override String get pleaseRelogin => 'Войдите заново';
	@override String get otherLoginMethods => 'Другие способы входа';
	@override String get logoutCancelRequest => 'Отменить заявку на удаление';
	@override String get logoutCancelledNote => 'Заявка на удаление отменена';
	@override String logoutPendingBanner({required Object date}) => 'Заявка на удаление подана, ожидаемое завершение — ${date}';
	@override String get logoutPendingHeader => 'Статус заявки на удаление';
	@override String get logoutRetainedHeader => 'О хранении данных';
	@override String get logoutRetainedNote => 'После удаления: журналы аудита и финансовые записи хранятся и анонимизируются в соответствии с законом; ваши группы/рабочие пространства/каналы будут сначала переданы преемникам';
	@override String get payCancelled => 'Оплата отменена';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodComingSoon => 'Этот способ оплаты скоро станет доступен';
	@override String get payMethodMock => 'Тестовая оплата (среда разработки)';
	@override String get payMethodTitle => 'Выбор способа оплаты';
	@override String get payMethodWallet => 'Баланс кошелька';
	@override String get payMethodWechat => 'WeChat Pay';
	@override late final _Translations$account$alipaySim$ru_RU alipaySim = _Translations$account$alipaySim$ru_RU._(_root);
	@override String get bindAlipay => 'Привязать Alipay';
	@override String get unbindAlipay => 'Отвязать';
	@override String get confirmUnbindAlipay => 'Подтвердить отвязку';
	@override String get loginHistoryTitle => 'История входов';
	@override String loginHistorySelected({required Object account}) => 'Выбранная учётная запись: ${account}';
	@override String get loginHistoryChooseToClear => 'Выберите сохранённую учётную запись для очистки её данных';
	@override String get loginHistoryClear => 'Очистить данные выбранной учётной записи на устройстве';
	@override String get loginHistoryClearTitle => 'Очистить данные этой учётной записи на устройстве?';
	@override String get loginHistoryClearConfirm => 'Подтвердить очистку';
	@override String loginHistoryClearBody({required Object account}) => 'Удалить все локальные данные учётной записи «${account}» на этом устройстве? После очистки потребуется снова войти. Учётная запись и её данные на сервере не будут удалены.';
	@override String get loginHistoryClearFailed => 'Очистка не завершена';
	@override String get loginHistoryIdentityUnavailable => 'Войдите в эту учётную запись один раз, затем выйдите и повторите попытку. По старой записи нельзя надёжно определить учётную запись, поэтому данные не удалены.';
	@override String get loginHistoryCleanupBusy => 'Выйдите из текущей учётной записи и дождитесь завершения операций входа или очистки, затем повторите попытку.';
	@override String get loginHistorySharedData => 'Эта учётная запись использует общие локальные данные с другой средой входа, поэтому пока нельзя очистить её отдельно.';
	@override String get loginHistoryOwnershipUnavailable => 'На устройстве есть старые общие данные, которые нельзя надёжно отнести к конкретной учётной записи. Данные не были удалены. Сначала разберитесь с этими старыми данными, затем повторите попытку, чтобы не затронуть другие учётные записи.';
	@override String get switchAccount => 'Сменить аккаунт';
}

// Path: agent
class _Translations$agent$ru_RU extends Translations$agent$zh_CN {
	_Translations$agent$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'ИИ-ассистенты';
	@override String get transparencyBanner => 'Все участники здесь — ИИ-ассистенты с чётко обозначенным статусом. В зашифрованных чатах — только настоящие люди.';
	@override String get searchHint => 'Поиск ассистентов';
	@override String get emptyTitle => 'Пока нет ИИ-ассистентов. Загляните позже.';
	@override String get searchEmpty => 'Нет подходящих ассистентов';
	@override String get sendMessage => 'Написать';
	@override String get badgeAi => 'ИИ';
	@override String get badgeOfficial => 'Официальный';
	@override String get badgeAiA11y => 'ИИ-ассистент';
	@override String get badgeOfficialA11y => 'Официальный аккаунт';
	@override String get legacyBotGoPlaza => 'Перейти в ИИ-ассистенты';
	@override String get legacyBotMigrated => 'Этот вход для ботов обновлён. Общайтесь с ассистентами в разделе ИИ-ассистенты';
}

// Path: agentTask
class _Translations$agentTask$ru_RU extends Translations$agentTask$zh_CN {
	_Translations$agentTask$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'ИИ-задачи';
	@override String get working => 'Выполняется';
	@override String get submitted => 'Отправлено';
	@override String get progress => 'В процессе';
	@override String get completed => 'Завершено';
	@override String get failed => 'Ошибка выполнения';
	@override String get cancelled => 'Отменено';
	@override String get awaitingApproval => 'Ожидает утверждения';
	@override String get approve => 'Утвердить';
	@override String get reject => 'Отклонить';
}

// Path: appeal
class _Translations$appeal$ru_RU extends Translations$appeal$zh_CN {
	_Translations$appeal$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Меры и обжалование';
	@override String get actionsSection => 'Меры в отношении меня';
	@override String get actionsEmpty => 'Мер нет';
	@override String get appealsSection => 'Мои обжалования';
	@override String get appealsEmpty => 'Обжалований нет';
	@override String get dialogTitle => 'Подать обжалование';
	@override String get reasonPlaceholder => 'Укажите причину (обязательно)';
	@override String get submit => 'Отправить';
	@override String get submitFailed => 'Не удалось отправить';
	@override String get appealedTag => 'Обжаловано';
	@override String get appealableTag => 'Можно обжаловать';
	@override String get actionWarning => 'Предупреждение';
	@override String get actionGroupMute => 'Мут в группе';
	@override String get actionGroupKick => 'Исключён из группы';
	@override String get actionReject => 'Контент отклонён';
	@override String get actionAccountRestrict => 'Аккаунт ограничен';
	@override String get actionContentRemoval => 'Контент удалён';
	@override String get statusPending => 'На рассмотрении';
	@override String get statusAccepted => 'Отменено';
	@override String get statusRejected => 'Оставлено';
	@override String get allClearTitle => 'Всё в порядке';
	@override String get allClearSubtitle => 'Меры против вас отсутствуют, подавать апелляцию не требуется.';
}

// Path: attachmentManager
class _Translations$attachmentManager$ru_RU extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get allChannels => 'Все каналы';
	@override String get allGroups => 'Все группы';
	@override String get allPeople => 'Все загрузившие';
	@override String get cacheAction => 'Очистить временный кэш';
	@override String get cacheConfirmBody => 'Будут очищены временные загрузки и предпросмотры; история чатов, ключи шифрования и корпоративные облачные вложения не удаляются. Часть содержимого при повторном просмотре загрузится заново.';
	@override String get cacheConfirmTitle => 'Очистить временный кэш?';
	@override String get cacheFailed => 'Не удалось очистить кэш, попробуйте позже';
	@override String get centerHint => 'Поиск вложений групп, каналов и очных разговоров, доступных вам в этом пространстве.';
	@override String get clearFilters => 'Сбросить фильтры';
	@override String get clearFiltersAction => 'Сбросить фильтры';
	@override String get dateRange => 'Период';
	@override String get emptyHint => 'Попробуйте изменить запрос или фильтры';
	@override String get emptyLocal => 'Нет вложений, доступных на устройстве';
	@override String get emptySearch => 'Подходящих вложений не найдено';
	@override String get enterpriseBoundary => 'Вложения с отметкой «Корпоративное хранение» остаются в облаке организации и не удаляются при очистке кэша или истории чатов; доступ по-прежнему определяется правами исходной группы, канала или записи встречи.';
	@override String get enterpriseHint => 'Выберите группу текущего пространства, чтобы просмотреть её облачные файлы.';
	@override String get enterpriseRetained => 'Корпоративное хранение';
	@override String get enterpriseTitle => 'Вложения организации';
	@override String get enterpriseUnmanaged => 'Хранение не оформлено';
	@override String get governanceAction => 'Управление вложениями';
	@override String get governanceExtendAction => 'Продлить хранение';
	@override String get governanceExtendUntil => 'Продлить хранение до';
	@override String get governanceHoldAction => 'Установить удержание';
	@override String get governanceHoldReason => 'Причина удержания (до 200 символов)';
	@override String get governancePhysicalPending => 'Согласие на очистку не означает удаления файла; фактический прогресс смотрите в статусе очистки.';
	@override String get governancePurgeAction => 'Согласовать очистку';
	@override String get governancePurgeApproved => 'Очистка согласована';
	@override String get governancePurgeConfirm => 'Согласовать очистку вложения? Решение необратимо; для запуска очистки должны пройти все защиты по ссылкам, загрузке и обработке.';
	@override String get governanceRefreshConflict => 'Версия записи изменилась. Обновите, сверьте и отправьте снова.';
	@override String get governanceReleaseHoldAction => 'Снять удержание';
	@override String get groupSource => 'Вложения группы';
	@override String get loadFailed => 'Не удалось загрузить вложения, повторите';
	@override String get loadMore => 'Показать ещё';
	@override String get localOnly => 'Локальный индекс сообщений';
	@override String get moreFailed => 'Не удалось загрузить ещё, повторите позже.';
	@override String get openSource => 'Открыть исходное сообщение';
	@override String get organizationCenterHint => 'Поиск доступных вам вложений организации, включая записи встреч вне рабочих пространств.';
	@override String get personSearch => 'Имя, аккаунт или номер загрузившего';
	@override String get personalBoundary => 'Видимость на устройстве — не облачная резервная копия. Очистка кэша сохраняет индекс сообщений; после удаления истории чата автоматического восстановления нет. Для зашифрованного содержимого нужен доступный ключ.';
	@override String get personalHint => 'Поиск вложений по локальной истории чатов; нажмите файл, чтобы вернуться к исходному сообщению.';
	@override String get personalTitle => 'Вложения на устройстве';
	@override String resultCount({required Object count}) => 'Всего вложений: ${count}';
	@override String get retryAction => 'Повторить';
	@override String get searchGroupsHint => 'Поиск групп';
	@override String get searchHint => 'Поиск по имени вложения';
	@override String get selectChannelTitle => 'Выбор канала';
	@override String get selectGroupTitle => 'Выбор группы';
	@override String get sourceAll => 'Все источники';
	@override String get sourceChannels => 'Каналы';
	@override String get sourceGroups => 'Группы';
	@override String get sourceTalkRecords => 'Записи встреч';
	@override String get storageHint => 'Здесь управление занятым местом; для поиска и просмотра вложений используйте раздел на устройстве.';
	@override String get talkRecordSourceHint => 'Просмотр записей встреч; воспроизведение и экспорт по правам записи.';
	@override String get title => 'Вложения';
	@override String get unavailableSource => 'Исходный чат больше не существует, безопасно открыть вложение нельзя';
}

// Path: billing
class _Translations$billing$ru_RU extends Translations$billing$zh_CN {
	_Translations$billing$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Подписки';
	@override String get planPeriodMonthly => 'Ежемесячно';
	@override String get planPeriodYearly => 'Ежегодно';
	@override String get subscribe => 'Подписаться';
	@override String get currentPlan => 'Текущий план';
	@override String get noPlans => 'Пока нет доступных тарифов. Скоро';
	@override String get loadFailed => 'Не удалось загрузить. Потяните вниз, чтобы повторить';
	@override String get retry => 'Повторить';
	@override String get paySuccess => 'Подписка оформлена';
	@override String get payFailed => 'Оплата не удалась';
	@override String get payCancelled => 'Оплата отменена';
	@override String get payMethodTitle => 'Выберите способ оплаты';
	@override String get payMethodMock => 'Тестовая оплата (только для разработки)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'Этот способ оплаты скоро появится';
	@override String get quotaUnlimited => 'Без ограничений';
}

// Path: channel
class _Translations$channel$ru_RU extends Translations$channel$zh_CN {
	_Translations$channel$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => 'Выбранные изображения не будут сохранены. Всё равно выйти?';
	@override String get title => 'Каналы';
	@override String get loading => 'Загрузка...';
	@override String get subscribed => 'Подписан';
	@override String get managed => 'Управляемый';
	@override String get writeArticle => 'Написать публикацию';
	@override String get discover => 'Обзор';
	@override String get create => 'Создать канал';
	@override String get creationRecoveryUnavailable => 'Результат создания неизвестен, попробуйте позже';
	@override String get searchHint => 'Поиск по названию или ID';
	@override String get noResults => 'Каналы не найдены';
	@override String get noRecommendedChannels => 'Нет рекомендуемых каналов Проверьте позже';
	@override String get noSubscribedChannels => 'Нет подписок Найдите больше каналов';
	@override String get noManagedChannels => 'Нет управляемых каналов Создайте канал для начала';
	@override String get subscribers => 'подписчиков';
	@override String get subscribe => 'Подписаться';
	@override String get subscribeSuccess => 'Подписка оформлена';
	@override String get subscribeFailed => 'Ошибка подписки';
	@override String get unsubscribe => 'Отписаться';
	@override String get unsubscribeConfirm => 'Отписаться';
	@override String get unsubscribeConfirmDesc => 'Вы уверены, что хотите отписаться? Вы не будете получать сообщения.';
	@override String get share => 'Поделиться';
	@override String get shareNotImplemented => 'Функция скоро будет доступна';
	@override String get nameLabel => 'Название канала';
	@override String get nameHint => 'Введите название канала';
	@override String get nameRequired => 'Название обязательно';
	@override String get nameTooLong => 'Название не должно превышать 50 символов';
	@override String get descriptionLabel => 'Описание';
	@override String get descriptionHint => 'Опишите ваш канал (опционально)';
	@override String get customIdLabel => 'Пользовательский ID (опционально)';
	@override String get customIdHint => 'напр: my_channel';
	@override String get customIdHelper => 'Позволяет искать по ID';
	@override String get customIdInvalid => 'Только буквы, цифры и подчеркивания';
	@override String get customIdLength => 'Должно быть 4-30 символов';
	@override String get typePublic => 'Публичный';
	@override String get typePrivate => 'Приватный';
	@override String get typePublicDesc => 'Любой может найти и подписаться';
	@override String get typePrivateDesc => 'Доступ только по ссылке-приглашению';
	@override String get createTips => 'После создания вы сможете отправлять сообщения подписчикам. Только админы могут публиковать.';
	@override String get today => 'Сегодня';
	@override String get yesterday => 'Вчера';
	@override String get daysAgo => 'дней назад';
	@override String get messages => 'Сообщения';
	@override String get views => 'Просмотры';
	@override String get editChannel => 'Редактировать канал';
	@override String get editChannelNotImplemented => 'Редактирование канала скоро будет доступно';
	@override String get manageAdmins => 'Управление админами';
	@override String get manageAdminsNotImplemented => 'Управление админами скоро будет доступно';
	@override String get manageSubscribers => 'Управление подписчиками';
	@override String get manageSubscribersNotImplemented => 'Управление подписчиками скоро будет доступно';
	@override String get deleteChannel => 'Удалить канал';
	@override String get deleteChannelConfirm => 'Вы уверены, что хотите удалить этот канал? Это действие необратимо.';
	@override String get deleteChannelNotImplemented => 'Удаление канала скоро будет доступно';
	@override String get channelDeleted => 'Канал удалён';
	@override String get deleteChannelFailed => 'Ошибка удаления канала';
	@override String get writeMessage => 'Написать сообщение...';
	@override String get publishFailed => 'Ошибка публикации';
	@override String get pinMessage => 'Закрепить сообщение';
	@override String get unpinMessage => 'Открепить';
	@override String get pinMessageNotImplemented => 'Функция закрепления скоро будет доступна';
	@override String get unpinMessageNotImplemented => 'Функция открепления скоро будет доступна';
	@override String get messagePinned => 'Сообщение закреплено';
	@override String get messageUnpinned => 'Сообщение откреплено';
	@override String get deleteMessage => 'Удалить сообщение';
	@override String get deleteMessageConfirm => 'Вы уверены, что хотите удалить это сообщение?';
	@override String get messageDeleted => 'Сообщение удалено';
	@override String get addAdmin => 'Добавить администратора';
	@override String get addAdminSuccess => 'Администратор успешно добавлен';
	@override String get addAdminFailed => 'Не удалось добавить администратора';
	@override String get removeAdmin => 'Удалить администратора';
	@override String get removeAdminConfirm => 'Вы уверены, что хотите удалить этого администратора?';
	@override String get removeAdminSuccess => 'Администратор удалён';
	@override String get removeAdminFailed => 'Не удалось удалить администратора';
	@override String get changeRole => 'Изменить роль';
	@override String get updateRoleSuccess => 'Роль успешно обновлена';
	@override String get updateRoleFailed => 'Не удалось обновить роль';
	@override String get selectFromContacts => 'Выбрать из контактов';
	@override String get searchContactsHint => 'Поиск по нику или аккаунту';
	@override String get noContactsToAdd => 'Все друзья уже администраторы';
	@override String get selectRole => 'Выбрать роль';
	@override String get noAdmins => 'Нет администраторов';
	@override String get roleCreator => 'Создатель';
	@override String get roleAdmin => 'Администратор';
	@override String get roleAdminDesc => 'Может управлять каналом';
	@override String get roleEditor => 'Редактор';
	@override String get roleEditorDesc => 'Может публиковать сообщения';
	@override String get searchSubscribers => 'Поиск подписчиков';
	@override String get subscriberSearchHint => 'Поиск по имени или ID';
	@override String get noSearchResults => 'Подходящие подписчики не найдены';
	@override String get noSubscribers => 'Нет подписчиков';
	@override String get removeSubscriber => 'Удалить подписчика';
	@override String get removeSubscriberConfirm => 'Вы уверены, что хотите удалить этого подписчика?';
	@override String get removeSubscriberSuccess => 'Подписчик удалён';
	@override String get removeSubscriberFailed => 'Не удалось удалить подписчика';
	@override String get subscribedAt => 'Подписан';
	@override String get viewProfile => 'Посмотреть профиль';
	@override String get inviteFromContacts => 'Пригласить друга';
	@override String get inviteSearchHint => 'Поиск по нику или аккаунту';
	@override String get noContactsToInvite => 'Все друзья уже приглашены или подписаны';
	@override String get inviteSuccess => 'Приглашение отправлено';
	@override String get inviteFailed => 'Не удалось отправить приглашение';
	@override String get updateSuccess => 'Канал успешно обновлён';
	@override String get updateFailed => 'Не удалось обновить канал';
	@override String get typeCannotChange => 'Нельзя изменить после создания';
	@override String get stats => 'Статистика';
	@override String get shareToChat => 'Отправить другу';
	@override String get qrcode => 'QR-код канала';
	@override String qrcodeTips({required Object days, required Object date}) => 'QR-код действителен ${days} дней (до ${date})';
	@override String get defaultName => 'Канал без названия';
	@override String get noMessagesManaged => 'В канале пока нет опубликованных материалов';
	@override String get noMessagesManagedDesc => 'Как владелец канала, вы можете опубликовать первый материал ниже';
	@override String get noMessagesVisitor => 'Подпишитесь, чтобы просматривать содержимое канала';
	@override String get noMessagesVisitorDesc => 'Содержимое канала будет доступно после подписки';
	@override String get noMessagesSubscribed => 'В канале пока нет опубликованных материалов';
	@override String get noMessagesSubscribedDesc => 'Подписка оформлена! Дождитесь новых публикаций автора';
	@override String get continueEditing => 'Продолжить редактирование';
	@override String get publishFirstContent => 'Опубликовать первый материал';
	@override String get noSubscribersDesc => 'Подписчиков пока нет, поделитесь каналом с друзьями';
	@override String get emoji => 'Эмодзи';
	@override String get justNow => 'Только что';
	@override String get minutesAgo => 'мин. назад';
	@override String get hoursAgo => 'ч. назад';
	@override String get weeksAgo => 'нед. назад';
	@override String get visibilityLabel => 'Видимость';
	@override String get accessTypeLabel => 'Платность';
	@override String get accessTypeFree => 'Бесплатно';
	@override String get accessTypePaid => 'Платно';
	@override String get typePublicPaidDesc => 'Любой может найти канал и подписаться после покупки';
	@override String get typePrivatePaidDesc => 'Только приглашённые пользователи могут перейти к покупке и подписаться после оплаты';
	@override String get addImage => 'Добавить изображение';
	@override String get allCategories => 'Все';
	@override String get articleBodyHint => 'Напишите что-нибудь... Поддерживается жирный, курсив, заголовки, списки и др.';
	@override String get cancelOrder => 'Отменить заказ';
	@override String get cancelOrderConfirmMessage => 'Отменить этот неоплаченный заказ? После отмены оплата будет невозможна.';
	@override String get cancelOrderConfirmTitle => 'Подтвердить отмену заказа';
	@override String get cancelOrderSuccess => 'Заказ отменён';
	@override String get channelNotFound => 'Канал не существует';
	@override String get comment => 'Комментарий';
	@override String get commentDeleteNoPermission => 'Нет прав на удаление этого комментария';
	@override String get commentFailed => 'Не удалось прокомментировать';
	@override String get coverLabel => 'Обложка';
	@override String get coverSet => 'Установлено как обложка';
	@override String get deleteComment => 'Удалить комментарий';
	@override String get deleteCommentConfirm => 'Удалить этот комментарий?';
	@override String get formatBold => 'Жирный';
	@override String get formatHeading => 'Заголовок';
	@override String get formatItalic => 'Курсив';
	@override String get formatLink => 'Ссылка';
	@override String get formatList => 'Список';
	@override String get formatQuote => 'Цитата';
	@override String get formatStrikethrough => 'Зачёркнутый';
	@override String get like => 'Нравится';
	@override String get linkTextPlaceholder => 'Текст ссылки';
	@override String get myOrders => 'Мои заказы';
	@override String get noComments => 'Пока нет комментариев';
	@override String get noOrders => 'Нет заказов';
	@override String get orderAmount => 'Сумма';
	@override String get orderChannel => 'Канал';
	@override String get orderContinuePay => 'Продолжить оплату';
	@override String get orderCreatedAt => 'Время заказа';
	@override String get orderDetail => 'Детали заказа';
	@override String get orderNo => 'Номер заказа';
	@override String get orderPaidAt => 'Время оплаты';
	@override String get orderPaymentMethod => 'Способ оплаты';
	@override String get orderStatusCancelled => 'Отменён';
	@override String get orderStatusExpired => 'Истёк';
	@override String get paywallUnavailable => 'Платные функции недоступны';
	@override String get paywallUnavailableHint => 'Платный контент этого канала пока недоступен. Загляните позже.';
	@override String get orderStatusLabel => 'Статус';
	@override String get orderStatusPaid => 'Оплачен';
	@override String get orderStatusPending => 'Ожидает оплаты';
	@override String get orderStatusRefunded => 'Возвращён';
	@override String get orderStatusRefunding => 'Возврат в обработке';
	@override String get orderSubscriptionPeriod => 'Период подписки';
	@override String get orderValidUntil => 'Действует до';
	@override String get payAlipay => 'Alipay';
	@override String get payWallet => 'Баланс кошелька';
	@override String get payWechat => 'WeChat Pay';
	@override String get preview => 'Предпросмотр';
	@override String get publish => 'Опубликовать';
	@override String get readFull => 'Читать полностью';
	@override String get refundApply => 'Запросить возврат';
	@override String get refundConfirmMessage => 'Запросить возврат по этому заказу? После возврата подписка будет отменена.';
	@override String get refundConfirmTitle => 'Подтвердить возврат';
	@override String get refundSuccess => 'Заявка на возврат отправлена';
	@override String get reply => 'Ответить';
	@override String get replyTo => 'Ответ на';
	@override String get sortNewest => 'Сначала новые';
	@override String get sortPopular => 'Популярные';
	@override String get titleOptional => 'Заголовок (необязательно)';
	@override String get writeComment => 'Написать комментарий...';
	@override String get info => 'Информация о канале';
	@override String get settings => 'Настройки канала';
	@override String get inviteAdmins => 'Пригласить администраторов';
	@override String get shareToMyStatus => 'Поделиться в мой статус';
	@override String get creator => 'Создатель';
	@override String get admin => 'Админ';
	@override String get editor => 'Редактор';
	@override String get privacyTitle => 'Публичные каналы и конфиденциальность';
	@override String get privacyDesc => 'Этот канал может найти и подписаться любой. Ваш номер телефона полностью скрыт от других подписчиков и администраторов канала.';
	@override String get aboutThisChannel => 'Об этом канале';
	@override String get changePhoto => 'Изменить фото';
	@override String get addPhoto => 'Добавить фото';
	@override String get addDescription => 'Добавить описание';
	@override String channelCreated({required Object name}) => 'Канал "${name}" создан';
	@override String startGrowing({required Object name}) => 'Развивайте "${name}"';
	@override String shareInviteText({required Object name, required Object url}) => 'Подписывайтесь на мой канал "${name}": ${url}';
	@override String get discussion => 'Обсуждение';
	@override String get joinDiscussion => 'Присоединиться к обсуждению';
	@override String get discussionIneligible => 'Подпишитесь на этот канал, чтобы присоединиться к его обсуждению';
	@override String get essence => 'Избранные публикации';
	@override String get allPosts => 'Все публикации';
	@override String get editPostTags => 'Изменить теги';
	@override String get linkTitle => 'Ссылка на канал';
	@override String get copyLink => 'Копировать ссылку';
	@override String get shareLink => 'Поделиться ссылкой';
	@override String get linkAccessHint => 'Ссылка открывает канал. Доступ и подписка по-прежнему зависят от разрешений канала. Корпоративные каналы доступны только участникам с соответствующими правами.';
	@override String get personalChannelLabel => 'Личный канал';
	@override String get enterpriseChannelLabel => 'Внутренний канал компании';
	@override String get subscribePending => 'Подписка оформлена, обновление';
	@override String get subscribeRefresh => 'Обновить подписку';
	@override String unseenUpdatesBanner({required Object count}) => 'Новых обновлений: ${count}';
	@override String get editLeaveUnsaved => 'Изменения не сохранены. Отменить их и выйти?';
	@override String get avatarNotUploaded => 'Фото профиля не загружено. Повторите попытку или восстановите его перед сохранением.';
	@override String get restoreAvatar => 'Восстановить фото';
}

// Path: chat
class _Translations$chat$ru_RU extends Translations$chat$zh_CN {
	_Translations$chat$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get bankCard => 'Банковская карта';
	@override String get receivePayment => 'Приём и оплата';
	@override String get alreadyMember => 'Уже участник';
	@override String get awaitingReply => 'Ожидает ответа';
	@override String get businessCard => 'Визитка';
	@override String get busyTryAgainLater => 'Собеседник занят, попробуйте позже';
	@override String get later => 'Позже';
	@override String peerIsTyping({required Object name}) => '${name} печатает...';
	@override String get chatHoldDownTalk => 'Нажмите и удерживайте для разговора';
	@override String get chatMessage => 'Сообщение чата';
	@override String get chatSettingMute => 'Без звука';
	@override String get chatSettingMuted => 'Без звука включено';
	@override String get chatSettingUnmuted => 'Без звука отключено';
	@override String get chatStatusSending => 'Отправка';
	@override String get chatStatusSent => 'Отправлено';
	@override String get chatStatusDelivered => 'Доставлено';
	@override String get chatStatusSeen => 'Прочитано';
	@override String get createGroupF2f => 'Создать группу лицом к лицу';
	@override String get displayProfile => 'Показать ваш профиль';
	@override String get file => 'Файл';
	@override String get unknownFile => 'Неизвестный файл';
	@override String get fileSize => 'Размер файла';
	@override String get forward => 'Переслать';
	@override String get forwardTo => 'Переслать';
	@override String get forwardToFriend => 'Переслать другу';
	@override String forwardedToChats({required Object count}) => 'Переслано в ${count} чатов';
	@override String batchForwardTargetLimit({required Object max}) => 'Можно выбрать не более ${max} чатов';
	@override String batchForwardProgress({required Object completed, required Object total}) => 'Пересылка ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => 'Пересылка завершена: успешно ${success}, не удалось ${failed}';
	@override String get batchForwardRetryFailed => 'Повторить только неудачные';
	@override String batchForwardLimitMessages({required Object max}) => 'Можно переслать не более ${max} сообщений';
	@override String get bundleTitle => 'История чата';
	@override String bundlePreview({required Object count}) => '[История чата] ${count} сообщений';
	@override String get great => 'Превосходно';
	@override String get groupFile => 'Файлы группы';
	@override String get groupFileImagePreview => 'Просмотр изображения';
	@override String get groupFileVideoPreview => 'Просмотр видео';
	@override String get groupFileAudioPreview => 'Прослушивание аудио';
	@override String get groupFileMediaPause => 'Пауза';
	@override String get groupFileMediaPlay => 'Воспроизвести';
	@override String get groupFileUrlMissing => 'Адрес файла отсутствует, не удаётся открыть';
	@override String get groupFileUrlInvalid => 'Недействительный адрес файла';
	@override String get groupFilePreview => 'Предпросмотр файла';
	@override String get groupFileUnnamed => 'Файл без названия';
	@override String groupFileCategoryEmpty({required Object category}) => 'В категории ${category} нет файлов';
	@override String get groupFileEmpty => 'Нет файлов группы';
	@override String get groupFileCategoryDoc => 'Документы';
	@override String get groupFileCategoryImage => 'Изображения';
	@override String get groupFileCategoryVideo => 'Видео';
	@override String get groupFileCategoryAudio => 'Аудио';
	@override String get groupFileCategoryOther => 'Другое';
	@override String get groupChat => 'Групповой чат';
	@override String get image => 'Изображение';
	@override String get imageMessage => '[Изображение]';
	@override String get initiateChat => 'Начать групповой чат';
	@override String get exportMyData => 'Экспорт моих данных';
	@override String get exportDataDesc => 'Экспорт личных данных, контактов и истории чатов';
	@override String get customMessage => 'Пользовательское сообщение';
	@override String get card => 'Карточка';
	@override String get messageWasWithdrawn => 'отозвал сообщение';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param} отозвал сообщение';
	@override String get offline => 'Не в сети';
	@override String get online => 'В сети';
	@override String paramAlreadyExist({required Object param}) => '${param} уже существует';
	@override String get pin => 'Закрепить';
	@override String get pinned => 'Закреплено';
	@override String get rating => 'Рейтинг';
	@override String readAgreeParam({required Object param}) => 'Прочитал и согласен с ${param}';
	@override String get remindMeLater => 'Напомнить позже';
	@override String get quickReplyManage => 'Управление быстрыми ответами';
	@override String get quickReplyEmpty => 'Нет быстрых ответов. Нажмите в правом нижнем углу, чтобы добавить';
	@override String get quickReplyDuplicate => 'Такой ответ уже существует';
	@override String quickReplyMaxReached({required Object max}) => 'Максимум ${max}';
	@override String get quickReplyHint => 'Введите текст...';
	@override String get muteMember => 'Замьютить участника';
	@override String get unmuteMember => 'Размьютить';
	@override String get muted => 'Замьючен';
	@override String mutedFor({required Object label}) => 'Мут ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} мин';
	@override String muteUnitHours({required Object count}) => '${count} ч';
	@override String muteUnitDays({required Object count}) => '${count} дн.';
	@override String get youAreMuted => 'Вы в муте';
	@override String youAreMutedWithTime({required Object minutes}) => 'Вы в муте, осталось ${minutes} мин';
	@override String get repliedAt => 'Ответлено в';
	@override String get reply => 'Ответить';
	@override String get resendCode => 'Отправить код снова';
	@override String get revoke => 'Отозвать';
	@override String get scanQrCodeBusinessCard => 'Сканировать QR-код визитки';
	@override String get scanQrEntry => 'Сканировать QR-код';
	@override String get privateChat => 'Личный чат';
	@override String get sendFriendRequest => 'Отправить запрос дружбы';
	@override String get sendMsgRejected => 'Сообщение отклонено собеседником';
	@override String get sendMessage => 'Отправить сообщение';
	@override String get sendTo => 'Отправить';
	@override String get send => _root.common.buttonSend;
	@override String get sending => 'Отправка...';
	@override String get socialProfile => 'Социальный профиль';
	@override String get sureOpenTheFile => 'Открыть файл?';
	@override String get titleMessage => 'Сообщения';
	@override String get unpin => 'Открепить';
	@override String get userData => 'Данные пользователя';
	@override String get video => 'Видео';
	@override String get videoMessage => '[Видео]';
	@override String get viewAttachments => 'Просмотреть вложения';
	@override String get viewLargeImage => 'Открыть полностью';
	@override String get voice => 'Голос';
	@override String get voiceMessage => 'Голосовое сообщение';
	@override String get youWithdrewAMessage => 'Вы отозвали сообщение';
	@override String get formatCheck => 'Проверка формата';
	@override String get featureRequest => 'Запрос функции';
	@override String get chatResend => 'Отправить снова';
	@override String get profileExportProfile => 'Экспортировать профиль';
	@override String get momentsSend => 'Отправить';
	@override String get loginExpiredMessage => 'Срок входа истёк, войдите снова';
	@override String get customImage => 'Пользовательское изображение';
	@override String get burnAfterReading => 'Удалить после прочтения';
	@override String get goodReadability => 'Хорошая читаемость';
	@override String get profileCompleteness => 'Полнота профиля';
	@override String get tagStatistics => 'Статистика тегов';
	@override String get unsupportedMessageType => 'Неподдерживаемый тип сообщения';
	@override String get passwordMismatch => 'Пароли не совпадают';
	@override String get pleaseTryAgainLater => 'Пожалуйста, попробуйте позже';
	@override String get historyUnavailable => 'История сообщений временно недоступна';
	@override String get historyUnavailableHint => 'Архив истории на сервере отключён или недоступен. Нажмите «Повторить», чтобы синхронизировать заново';
	@override String get momentsRecordVideo => 'Снять видео';
	@override String get momentsVisibilityPrivate => 'Только я';
	@override String get momentsMediaTooManyImages => 'Можно выбрать не более 9 изображений';
	@override String get momentsMediaTooManyVideos => 'Можно выбрать только 1 видео';
	@override String get momentsMediaMixedImageAndVideo => 'Нельзя прикрепить изображения и видео одновременно';
	@override String get momentsReplyPrefix => 'Ответ @';
	@override String get momentsReplySeparator => ': ';
	@override String get momentsReplyingTo => 'Ответ @{name}';
	@override String get sendNewMessage => 'Отправить новое сообщение';
	@override String get markRead => 'Пометить как прочитанное';
	@override String get markUnread => 'Пометить как непрочитанное';
	@override String get manualPendingBadge => 'К обработке';
	@override String get cancelManualPending => 'Снять отметку к обработке';
	@override String get manualPendingOff => 'Не отмечено к обработке';
	@override String manualPendingConflict({required Object param}) => 'Текущее состояние сервера: ${param}';
	@override String get pleaseEnterSignature => 'Введите подпись';
	@override String get exportProfile => 'Экспортировать профиль';
	@override String get setSignature => 'Установить подпись';
	@override String get setAvatar => 'Установить аватар';
	@override String fastForward({required Object seconds}) => 'Быстрая перемотка вперёд ${seconds} сек';
	@override String get messageId => 'ID сообщения';
	@override String get chatType => 'Тип чата';
	@override String get deletingMessage => 'Удаление...';
	@override String get deletingLocalMessage => 'Удаление локального сообщения...';
	@override String get quickReplyReceived => 'Получено';
	@override String get quickReplyThanks => 'Спасибо';
	@override String get quickReplyWait => 'Минутку';
	@override String groupCategoryGroupCount({required Object count}) => '${count} групп';
	@override String get groupAlbumCreateTitle => 'Создать альбом группы';
	@override String get groupAlbumCreated => 'Альбом создан';
	@override String get profileCompleted => 'Профиль заполнен!';
	@override String profileProgress({required Object percent}) => '${percent}% заполнено';
	@override String createdAtLabel({required Object time}) => 'Создано: ${time}';
	@override String expiredAtLabel({required Object time}) => 'Истекает: ${time}';
	@override String get myReceivedTab => 'Полученные';
	@override String orderStatusLabel({required Object status}) => 'Статус: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => 'Создано: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => 'Оплачено: ${time}';
	@override String get orderStatusPending => 'Ожидает оплаты';
	@override String get orderStatusPaid => 'Оплачено';
	@override String get orderStatusRefunded => 'Возврат оформлен';
	@override String get orderStatusExpired => 'Истекло';
	@override String get defaultFileName => 'Файл';
	@override String get fileUrlInvalid => 'Недействительная ссылка на файл';
	@override String get e2eeStatusAvailable => 'Доступно';
	@override String get e2eeGenerateNewKey => 'Создать новый ключ';
	@override String get e2eeGenerateNewKeyDesc => 'Создать новую пару ключей E2EE (старые сообщения нельзя будет расшифровать)';
	@override String get e2eeActivated => 'Активно';
	@override String get e2eeCreatedAtLabel => 'Создан';
	@override String get e2eeGeneratingKey => 'Создание ключа, подождите...';
	@override String get e2eeNewKeyGenerated => 'Новая пара ключей E2EE создана!';
	@override String get webFeatureMultiDevice => 'Синхронизация устройств';
	@override String get webFeatureMultiDeviceDesc => 'Переключайтесь между телефоном и ПК, сообщения синхронизируются в реальном времени';
	@override String get webFeatureE2EE => 'Сквозное шифрование';
	@override String get webFeatureE2EEDesc => 'Все сообщения зашифрованы сквозным шифрованием для защиты конфиденциальности';
	@override String get webFeatureFileTransfer => 'Передача файлов';
	@override String get webFeatureFileTransferDesc => 'Перетащите файл, чтобы отправить; поддерживаются разные форматы';
	@override String get webQRStatusWaiting => 'Откройте ImBoy на телефоне > Сообщения > Сканировать справа вверху';
	@override String get webQRStatusScanned => 'Нажмите «Подтвердить вход» на телефоне';
	@override String get webQRStatusVerifying => 'Проверка...';
	@override String get webQRStatusExpired => 'Обновите и отсканируйте снова';
	@override String get e2eeErrInvalidFormat => 'Неверный формат сообщения, шифрование не выполнено';
	@override String get e2eeRecreatingKey => 'Создание ключа заново...';
	@override String get e2eeKeyRecreated => 'Ключ создан заново';
	@override String get e2eeRecoveryNewDeviceTitle => 'Обнаружен вход с нового устройства';
	@override String get e2eeRecoveryNewDeviceBody => 'Для защиты сообщений на этом устройстве создан новый ключ сквозного шифрования.\nПрошлые сообщения зашифрованы ключом со старого устройства, и их можно будет увидеть только после восстановления ключа. Вы можете восстановить его через «Импорт локальной резервной копии».';
	@override String get e2eeRecoveryDecryptFailedTitle => 'Не удалось расшифровать сообщение';
	@override String get e2eeRecoveryDecryptFailedBody => 'Это сообщение зашифровано ключом другого устройства.\n\nЕсли вы сменили устройство или переустановили приложение, восстановите ключ шифрования, чтобы прочитать прошлые сообщения.';
	@override String get e2eeRecoveryLater => 'Позже';
	@override String get e2eeRecoveryGoRecover => 'Восстановить';
	@override String get e2eeRecoveryBannerText => 'Обнаружены зашифрованные прошлые сообщения. Для просмотра восстановите ключ. Нажмите, чтобы перейти';
	@override String get liveRoomCreateTitle => 'Создать трансляцию';
	@override String get liveRoomCreating => 'Создание...';
	@override String get liveRoomWatch => 'Смотреть трансляцию';
	@override String get switchToVoiceInput => 'Переключиться на голосовой ввод';
	@override String get switchToKeyboardInput => 'Переключиться на ввод с клавиатуры';
	@override String get extraItems => 'Дополнительно';
	@override String get messageInputHint => 'Напишите сообщение...';
	@override String get invalidMessageType => '[Неподдерживаемое сообщение]';
	@override String get alipayLoginInterrupted => 'Процесс входа через Alipay прерван системой, попробуйте снова';
	@override String get burnReadBadge => 'Сгорает';
	@override String get convertToText => 'В текст';
	@override String get releaseConvertToText => 'Отпустите — в текст';
	@override String get voiceReleaseCancel => 'Отпустите — отмена';
	@override String get voiceReleaseCancelSend => 'Отпустите — отменить отправку';
	@override String get voiceSlideHint => 'Вверх — отмена / в текст';
	@override String get encryptedMessagePlaceholder => '[Зашифрованное сообщение]';
	@override String get e2eeDecryptStoreUnavailable => 'Зашифрованное хранилище временно недоступно, расшифровать это сообщение не удалось. Перезапустите приложение и попробуйте снова';
	@override String get invalidMessagePlaceholder => '[Недействительное сообщение]';
	@override String get videoCallPlaceholder => '[Видеозвонок]';
	@override String get voiceCallPlaceholder => '[Аудиозвонок]';
	@override String get notFriendCannotSend => 'Не друзья, отправка невозможна';
	@override late final _Translations$chat$inbox$ru_RU inbox = _Translations$chat$inbox$ru_RU._(_root);
	@override String get multiSelect => 'Выбрать';
	@override String multiSelectCount({required Object count}) => 'Выбрано: ${count}';
	@override String multiSelectLimit({required Object count}) => 'Можно выбрать не более ${count} сообщений';
	@override String get multiSelectUnavailable => 'Это сообщение нельзя выбрать';
	@override String get multiSelectCancel => 'Отмена';
	@override String get multiSelectDeselectAll => 'Снять выделение';
	@override String get multiSelectForwardEach => 'Переслать по отдельности';
	@override String get multiSelectForwardBundle => 'Переслать вместе';
	@override String get multiSelectExport => 'Экспортировать';
	@override String get exportE2eeConfirmTitle => 'Экспортировать зашифрованный чат';
	@override String get exportE2eeConfirmBody => 'Экспортированное содержимое покинет зашифрованную среду. Любой, кто получит файл, сможет его прочитать.';
	@override String get exportConfirmOk => 'Всё равно экспортировать';
	@override String get exportConfirmCancel => 'Отмена';
	@override String get exportShared => 'Отправлено';
	@override String get exportFailed => 'Ошибка экспорта';
	@override String get exportNothingToExport => 'Нет сообщений для экспорта';
	@override String get exportPlaceholderImage => '[Изображение]';
	@override String get exportPlaceholderVoice => '[Голосовое сообщение]';
	@override String get exportPlaceholderVideo => '[Видео]';
	@override String get exportPlaceholderFile => '[Файл]';
	@override String get exportPlaceholderLocation => '[Локация]';
	@override String get exportPlaceholderExpression => '[Стикер]';
	@override String get exportPlaceholderMessage => '[Сообщение]';
	@override String get exportLabelConversation => 'Чат';
	@override String get exportLabelExportedAt => 'Время экспорта';
	@override String get exportLabelCount => 'Количество';
	@override String get exportHtmlTitle => 'История чата IMBoy';
	@override String get exportHtmlLang => 'ru-RU';
	@override String get unknownSender => 'Неизвестный отправитель';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds} с';
	@override String get bundleInvalidOrEmpty => 'Неверная или пустая история чата';
	@override String bundleForwardedBy({required Object name}) => 'Переслано: ${name}';
	@override String get retrySubmitted => 'Запрошена повторная отправка. Ожидаем подтверждения.';
	@override String get retryAwaitingConfirmation => 'Отправка пока не подтверждена. Не отправляйте сообщение повторно.';
	@override String get chatStatusOutcomeUnknown => 'Попытка отклонена; результат доставки не подтверждён';
	@override String get e2eeMsgBeforeDevice => 'Сообщение отправлено до подключения этого устройства и не может быть показано на нём';
	@override String get e2eeMsgBeforeDeviceTapHint => 'Сообщение зашифровано без этого устройства (например, история до смены устройства) и не может быть расшифровано здесь; на новые сообщения этого устройства это не влияет';
}

// Path: common
class _Translations$common$ru_RU extends Translations$common$zh_CN {
	_Translations$common$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get about => 'О приложении';
	@override String get aboutApp => 'О приложении';
	@override String get accept => 'Принять';
	@override String get acceptFriendRequest => 'Подтвердить запрос дружбы';
	@override String get addFriend => 'Добавить друга';
	@override String get dataNotFound => 'Данные страницы отсутствуют или устарели';
	@override String get smallChange => 'Баланс';
	@override String get addTag => 'Добавить тег';
	@override String get addToContacts => 'Добавить в контакты';
	@override String get addToDenylist => 'Добавить в чёрный список';
	@override String get added => 'Добавлено';
	@override String get addedToDenylistTips => 'Добавлено в чёрный список. Вы не будете получать сообщения';
	@override String get all => 'Все';
	@override String get allTime => 'Всё время';
	@override String get allTypes => 'Все типы';
	@override String get allowSearchMe => 'Разрешить поиск меня';
	@override String get allowedBeSearched => 'Недавно зарегистрированные друзья, разрешившие поиск';
	@override String get appSizeTips => 'Включает APK, библиотеки и файлы приложения';
	@override String get applyAddFriend => 'Запрос на добавление друга';
	@override String get awaitingVerification => 'Ожидает проверки';
	@override String get buttonAccomplish => 'Завершить';
	@override String get buttonAdd => 'Добавить';
	@override String get buttonBack => 'Назад';
	@override String get bindMobileAndEmailTips => 'Привяжите телефон и эл. почту для безопасности';
	@override String get bindNow => 'Привязать сейчас';
	@override String get buttonCancel => 'Отмена';
	@override String get buttonCreate => 'Создать';
	@override String get phoneInputHint => 'Введите номер телефона';
	@override String get buttonMore => 'Ещё';
	@override String get buttonRefresh => 'Обновить';
	@override String get buttonClose => 'Закрыть';
	@override String get buttonConfirm => 'Подтвердить';
	@override String get buttonContinue => 'Продолжить';
	@override String get buttonGotIt => 'Понятно';
	@override String get buttonCopy => 'Копировать';
	@override String get buttonDelete => 'Удалить';
	@override String get buttonLogout => 'Выйти';
	@override String get buttonOk => 'ОК';
	@override String get buttonRetry => 'Повторить';
	@override String get buttonSave => 'Сохранить';
	@override String get buttonSelectFromAlbum => 'Выбрать из альбома';
	@override String get buttonSend => 'Отправить';
	@override String get buttonTakingPictures => 'Сфотографировать';
	@override String get cacheTips => 'Временные данные приложения. Очистка безопасна';
	@override String get callDuration => 'Длительность звонка';
	@override String get callEnded => 'Звонок завершён';
	@override String get calling => 'Вызов';
	@override String get returnToCall => 'Вернуться к текущему звонку';
	@override String get callInProgressHint => 'Звонок уже идёт';
	@override String get networkUnstable => 'Нестабильная сеть';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => 'Операция выполнена';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'Сбросить';
	@override String get clear => 'Очистить';
	@override String saveTag({required Object count}) => 'Сохранить теги (${count})';
	@override String get cancelLogoutBody => 'Этот аккаунт находится в периоде отмены удаления. Если вы успешно войдёте, процесс удаления будет считаться прекращённым. Чтобы продолжить удаление, не входите в IMBoy в течение 15 дней после подачи заявки.';
	@override String get cancelLogoutTitle => 'Прекратить процесс удаления аккаунта?';
	@override String get cancelled => 'Отменено';
	@override String get chatSettingBackground => 'Фон чата';
	@override String get chatSettingPinnedSuccess => 'Успешно закреплено';
	@override String get chatSettingUnpinnedSuccess => 'Откреплено';
	@override String get chatSettings => 'Настройки чата';
	@override String get chatStatusFailed => 'Не удалось';
	@override String get chatErrorInDenylist => 'Вы в черном списке';
	@override String get checkForUpdates => 'Проверить обновления';
	@override String get clearAll => 'Очистить всё';
	@override String get clearChatRecord => 'Очистить историю чата';
	@override String get complaintSuccess => 'Жалоба отправлена';
	@override String get complaintFailed => 'Не удалось отправить жалобу, попробуйте позже';
	@override String get confirmDeleteChatRecord => 'Удалить историю чата?';
	@override String get confirmRecoverSuccess => 'Пароль успешно изменён.';
	@override String get contactSetting => 'Настройки контактов';
	@override String get contactTags => 'Теги контактов';
	@override String get contactInfoNotSynced => 'Контакты не синхронизированы';
	@override String get continueDownloading => 'Продолжить загрузку';
	@override String get copy => 'Копировать';
	@override String get createGroupF2fConfirmTips => 'Эти друзья также вступят в групповой чат';
	@override String get createGroupF2fTips => 'Введите одинаковые 4 цифры с друзьями для входа в группу';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => 'Удалить коллекцию? Восстановление невозможно';
	@override String get deleteContact => 'Удалить контакт';
	@override String get deleteForEveryone => 'Удалить для всех';
	@override String get deleteForMe => 'Удалить у меня';
	@override String get deleteTagTips => 'После удаления тега контакты в теге не будут удалены';
	@override String get deleteThisDevice => 'Удалить это устройство';
	@override String get deleteThisDeviceTips => 'При следующем входе потребуется проверка безопасности';
	@override String get denylistNoteDesc => 'Заблокированные пользователи не могут отправлять вам сообщения или просматривать вашу ленту';
	@override String get denylistNoteTitle => 'Описание чёрного списка';
	@override String get details => 'Детали';
	@override String get deviceDetails => 'Детали устройства';
	@override String get downloaded => 'Загружено';
	@override String get edit => 'Редактировать';
	@override String get editTag => 'Редактировать тег';
	@override String errorEmptyDirectory({required Object param}) => '${param} пуст';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} недействителен';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => 'Длина ${param} должна быть между ${min} и ${max}';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => 'Неверный пароль';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} обязателен';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'Обратная связь';
	@override String get feedbackContentRequired => 'Содержание обратной связи не может быть пустым';
	@override String get feedbackDetails => 'Детали обратной связи';
	@override String get feedbackSuccessMsg => 'Обратная связь получена. Мы обработаем её!';
	@override String get followSystemTips => 'Тёмная тема следует системным настройкам';
	@override String get themeBrowserLocalOnly => 'Настройки темы сохраняются только в этом браузере и не синхронизируются с другими устройствами.';
	@override String get genderUpdateFailed => 'Не удалось установить пол, попробуйте снова';
	@override String get groupAnnouncement => 'Объявление группы';
	@override String get groupFileUploadSuccess => 'Файл загружен';
	@override String get groupFileUploadFailed => 'Не удалось загрузить файл, попробуйте позже';
	@override String groupFileUploadRetry({required Object name}) => 'Повторить загрузку «${name}»';
	@override String get groupFileDeleteSuccess => 'Файл удалён';
	@override String get groupFileDeleteFailed => 'Не удалось удалить, попробуйте позже';
	@override String get groupFileUploadTooltip => 'Загрузить файл';
	@override String get groupFileSearch => 'Поиск по файлам группы';
	@override String get groupFileReadFailed => 'Не удалось прочитать файл, попробуйте ещё раз';
	@override String get groupFileDeleteTitle => 'Удалить файл группы';
	@override String groupFileDeleteConfirm({required Object name}) => 'Удалить файл «${name}»?';
	@override String get groupFileImageLoadFailed => 'Не удалось загрузить изображение';
	@override String get groupFileOpenFailed => 'Не удаётся открыть ссылку на файл';
	@override String get groupFileCategoryAll => 'Все';
	@override String get groupFileSearchEmpty => 'Файлы не найдены';
	@override String get groupFileAudioLoadFailed => 'Не удалось загрузить аудио';
	@override String get groupFileAudioLoading => 'Загрузка аудио...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'Действителен ${days} дней (до ${date}). Обновится при повторном входе';
	@override String get helpDocument => 'Справка';
	@override String incomingCall({required Object param}) => 'Входящий вызов от ${param}';
	@override String get installNow => 'Установить сейчас';
	@override String iosAppIdUnknown({required Object param}) => 'Приложение не в AppStore или AppID [${param}] не существует';
	@override String get koKr => 'Корейский (Корея)';
	@override String get languageSetting => 'Настройки языка';
	@override String get lastActiveTips => 'Время последней активности обновляется при входе';
	@override String get lastSeenJustNow => 'Только что в сети';
	@override String get lastSeenLongTimeAgo => 'В сети давно';
	@override String lastSeenMonthsAgo({required Object param}) => '${param} месяцев назад';
	@override String get loadError => 'Не удалось загрузить, попробуйте снова';
	@override String get loadMore => 'Загрузить ещё';
	@override String get loading => 'Загрузка';
	@override String get locationMessage => 'Сообщение о местоположении';
	@override String get loginDeviceManagementTips => 'Управляйте устройствами. После удаления потребуется проверка безопасности';
	@override String get logoutFailed => 'Не удалось выйти';
	@override String get messageCall => 'Отправить сообщение';
	@override String get messageContent => 'Содержание сообщения';
	@override String get messageRevoked => 'Сообщение отозвано';
	@override String get quoteMessageNotAvailable => 'Цитируемое сообщение недоступно';
	@override String get quoteMessageUnavailable => 'Срок хранения сообщения мог истечь, или оно находится вне доступной истории. Повторите попытку или уточните у отправителя.';
	@override String get quoteMessageAuthorizationUnavailable => 'Сейчас невозможно проверить доступ к этому старому сообщению. Повторите попытку позже или обратитесь к администратору переписки.';
	@override String get quoteMessageExpired => 'Срок хранения цитируемого сообщения истёк, восстановление невозможно. Уточните его содержание у отправителя.';
	@override String get quoteMessageForbidden => 'У вас нет доступа к этому цитируемому сообщению. Обратитесь к администратору переписки для проверки прав.';
	@override String get quoteMessageLoadFailed => 'Не удалось загрузить цитируемое сообщение. Проверьте подключение и нажмите ещё раз.';
	@override String get quoteMessageUndecryptable => 'Это устройство не может расшифровать сообщение. Повторите попытку или попросите отправителя переслать его.';
	@override String get microphone => 'Микрофон';
	@override String get microphonePermissionNotObtained => 'Не получено разрешение на микрофон';
	@override String get moreInfo => 'Больше информации';
	@override String get nearbyPeopleTips => 'Находите новых друзей рядом';
	@override String get needContinueWorkHard => 'Нужно продолжать стараться';
	@override String networkErrorWithAction({required Object param}) => '${param} не удалось, проверьте сетевое подключение';
	@override String get networkException => 'Сетевая ошибка';
	@override String get errorNetwork => 'Ошибка сети';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'Нет сети. Включите интернет для просмотра данных';
	@override String get newVersionDetected => 'Обнаружена новая версия';
	@override String newVersionDetectedWithVersion({required Object param}) => 'Обнаружена новая версия ${param}';
	@override String get nextStep => 'Далее';
	@override String get nicknameEmojiOnlyError => 'Никнейм не может содержать только эмодзи';
	@override String get nicknameEmptyError => 'Никнейм не может быть пустым';
	@override String get nicknameLengthError => 'Длина никнейма должна быть от 2 до 24 символов';
	@override String get nicknameSensitiveWordError => 'Никнейм содержит чувствительные слова, введите заново';
	@override String get nicknameUpdateFailed => 'Не удалось изменить никнейм, попробуйте снова';
	@override String get nicknameWhitespaceError => 'Никнейм не может содержать только пробелы';
	@override String get noAvatar => 'Нет аватара';
	@override String get noBarcodeFound => 'Штрих-код не найден!';
	@override String get noContacts => 'Нет контактов';
	@override String get noConversationMessages => 'Нет сообщений в беседе';
	@override String get noData => 'Нет данных';
	@override String get noMembersInCurrentTag => 'В этом теге нет участников';
	@override String get noNewFriends => 'Нет новых друзей';
	@override String get noPermission => 'Нет разрешения';
	@override String get noReply => 'Нет ответов';
	@override String get noUpdateDescription => 'Нет описания обновления';
	@override String get notAuthorizedLatLong => 'Вы ещё не авторизовали получение геолокации';
	@override String get notLoggedIn => 'Вы не вошли в систему';
	@override String get notBad => 'Неплохо';
	@override String get notBound => 'Не привязано';
	@override String get notFilled => 'Не заполнено';
	@override String get notInstallAnyMapApp => 'У вас не установлено картографическое приложение';
	@override String get notReceiveCoeQ => 'Не получили код подтверждения?';
	@override String get notSet => 'Не установлено';
	@override String get notTurnedLocationService => 'Вы ещё не включили службу геолокации';
	@override String get nowNewVersion => 'Новых версий не обнаружено';
	@override String get offlineNotification => 'Уведомление о выходе из сети';
	@override String get operationFailedAgainLater => 'Операция не удалась, попробуйте позже';
	@override String get pauseDownloading => 'Пауза загрузки';
	@override String get peerNoResponse => 'Собеседник не отвечает...';
	@override String get permissionAcquisitionFailed => 'Не удалось получить разрешение';
	@override String get personalCard => 'Личная карточка';
	@override String get personalInformation => 'Личная информация';
	@override String get pinCodeFillTips => 'Заполните все квадраты';
	@override String get profileSettings => 'Настройки профиля';
	@override String get reEdit => 'Редактировать снова';
	@override String get regionSearchHint => 'Поиск по названию региона';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => 'Выбрано: ${region} (уровень ${level}). Можно завершить сейчас или уточнить дальше.';
	@override String get releaseFingerCancelSending => 'Отпустите палец, чтобы отменить отправку';
	@override String get removeContactFromTag => 'Удалить контакт из тега';
	@override String get removeMember => 'Удалить участника';
	@override String get atMentionYouTag => '[@вы] ';
	@override String get atMentionLeftMember => '@покинувший участник';
	@override String get muteNotifications => 'Без уведомлений';
	@override String get muteNotificationsHint => 'Если включено, вы не будете получать уведомления о новых сообщениях, но сможете видеть непрочитанные в списке чатов';
	@override String get revokeExpired => 'Прошло более 2 минут, отзыв невозможен';
	@override String get quickReplyAddTitle => 'Новый быстрый ответ';
	@override String get quickReplyEditTitle => 'Изменить быстрый ответ';
	@override String get removeAdmin => 'Снять права администратора';
	@override String get setAdminConfirm => 'Назначить этого участника администратором?';
	@override String get removeAdminConfirm => 'Снять с этого участника права администратора?';
	@override String get unmuteMemberConfirm => 'Размьютить этого участника?';
	@override String get kickMemberConfirm => 'Удалить этого участника из группы?';
	@override String get setAdminSuccess => 'Администратор назначен';
	@override String get setAdminFailed => 'Не удалось назначить администратора';
	@override String get removeAdminSuccess => 'Права администратора сняты';
	@override String get removeAdminFailed => 'Не удалось снять права администратора';
	@override String get muteMemberSuccess => 'Участник замьючен';
	@override String get muteMemberFailed => 'Не удалось замьютить участника';
	@override String get unmuteMemberSuccess => 'Участник размьючен';
	@override String get unmuteMemberFailed => 'Не удалось размьютить участника';
	@override String get kickMemberSuccess => 'Участник удалён';
	@override String get kickMemberFailed => 'Не удалось удалить участника';
	@override String get notMuted => 'Не замьючен';
	@override String get muteDuration => 'Длительность мьюта';
	@override String get muteDuration1hour => '1 час';
	@override String get muteDuration1day => '1 день';
	@override String get muteDuration7days => '7 дней';
	@override String get muteDuration5min => '5 минут';
	@override String get muteDuration10min => '10 минут';
	@override String get muteDuration30min => '30 минут';
	@override String get muteDuration30days => '30 дней';
	@override String muteUnitSeconds({required Object count}) => '${count} сек';
	@override String get throttleWarning => 'Слишком много запросов, попробуйте позже';
	@override String throttleRetryAfter({required Object seconds}) => 'Слишком много запросов, попробуйте через ${seconds} сек';
	@override String get mutedCannotSend => 'В муте нельзя отправлять сообщения';
	@override String get resetFilters => 'Сбросить фильтры';
	@override String get saveQrCode => 'Сохранить QR-код';
	@override String get saveSuccess => 'Успешно сохранено';
	@override String get scanQrcodeAddFriend => 'Отсканируйте QR-код выше, чтобы добавить меня в друзья';
	@override String get search => 'Поиск';
	@override String get searchScope => 'Область поиска';
	@override String get searchAll => 'Все сообщения';
	@override String get searchChatContent => 'Найти содержание чата';
	@override String get searchChatRecord => 'Найти историю чата';
	@override String get searchError => 'Ошибка поиска';
	@override String get searchHint => 'Введите ключевые слова для поиска сообщений';
	@override String get searchHistory => 'История поиска';
	@override String get searchLocation => 'Найти местоположение';
	@override String get searchMessagesHint => 'Поиск по чату';
	@override String get searchNoFound => 'Результаты поиска пусты :(';
	@override String get searchNoResults => 'Нет результатов поиска';
	@override String get noSearchHistory => 'Нет истории поиска';
	@override String get searchResults => 'Результаты поиска';
	@override String get selectAll => 'Выбрать всё';
	@override String get selectContacts => 'Выбрать контакты';
	@override String get selectedRegion => 'Выбранный регион';
	@override String get sendMsgNotFriendTips => 'Собеседник требует подтверждения. Отправьте запрос дружбы';
	@override String get share => 'Поделиться';
	@override String get slideUpCancelSending => 'Проведите пальцем вверх, чтобы отменить отправку';
	@override String get storagePermissionNotObtained => 'Не получено разрешение на хранение';
	@override String get submittedAt => 'Отправлено:';
	@override String get sureDeleteData => 'Удалить? Восстановление невозможно';
	@override String get sureDeleteGroupChatRecord => 'Удалить историю чата группы?';
	@override String get switchEnvironment => 'Переключить среду';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} день назад',
		few: '${n} дня назад',
		many: '${n} дней назад',
		other: '${n} дня назад',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} час назад',
		few: '${n} часа назад',
		many: '${n} часов назад',
		other: '${n} часа назад',
	);
	@override String get timeJustNow => 'Только что';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n,
		one: '${n} минуту назад',
		few: '${n} минуты назад',
		many: '${n} минут назад',
		other: '${n} минуты назад',
	);
	@override String get tipConnectDesc => 'Нет сети';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => 'Удалить контакт "${param}" и удалить историю чата с этим контактом';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'Занимает ${param1}% памяти устройства (${param2})';
	@override String get tipDraft => 'Черновик';
	@override String get tipFailed => 'Операция не удалась!';
	@override String get tipSuccess => 'Операция успешна!';
	@override String get tipTips => 'Советы';
	@override String get titleContact => 'Контакты';
	@override String get today => 'Сегодня';
	@override String get unknown => 'Неизвестно';
	@override String get unknownMessage => 'Неизвестное сообщение';
	@override String get updateLog => 'Журнал обновлений';
	@override String get updateNow => 'Обновить сейчас';
	@override String get uploading => 'Загрузка…';
	@override String get uploadSuccess => 'Загружено';
	@override String get uploadFailed => 'Не удалось загрузить';
	@override String get userDataTips => 'Включает сообщения, контакты и данные приложения';
	@override String get userDisabledOrDeleted => 'Пользователь отключён или удалён';
	@override String get userNotExist => 'Пользователь не существует';
	@override String get version => 'Версия';
	@override String get videoCall => 'Видеозвонок';
	@override String get viewAllGroupMember => 'Просмотреть всех участников группы';
	@override String get voiceCall => 'Голосовой звонок';
	@override String get groupCall => 'Групповой звонок';
	@override String get callDisconnected => 'Звонок прерван';
	@override String get connecting => 'Подключение…';
	@override String get voiceInputNotImplemented => 'Функция голосового ввода не реализована';
	@override String get waitingDownload => 'Ожидание загрузки';
	@override String get waitingPeerAccept => 'Ожидание принятия приглашения собеседником...';
	@override String get warning => 'Предупреждение:';
	@override String get webpageLoading => 'Загрузка веб-страницы...';
	@override String get yesterday => 'Вчера';
	@override String get confirmRemoveFromDenylist => 'Удалить этого пользователя из чёрного списка?';
	@override String get buttonRemove => 'Удалить';
	@override String get removedFromDenylist => 'Удалено из чёрного списка';
	@override String get newEmailAddress => 'Новый адрес эл. почты';
	@override String get emailAddress => 'Адрес эл. почты';
	@override String get enterEmailAddress => 'Введите адрес эл. почты';
	@override String get getVerificationCode => 'Получить код подтверждения';
	@override String get confirmChange => 'Подтвердить изменение';
	@override String get verificationCodeSentToEmail => 'Код подтверждения будет отправлен на эл. почту';
	@override String get verificationCodeSentToMobile => 'Код подтверждения будет отправлен на телефон';
	@override String get sendFailed => 'Не удалось отправить';
	@override String get forceOffline => 'Выйти из сети';
	@override String get forceDeviceOffline => 'Вывести это устройство из сети';
	@override String get forceDeviceOfflineConfirm => 'Будет отправлена команда выхода из сети на это устройство, продолжить?';
	@override String get confirmForceOffline => 'Подтвердить выход из сети';
	@override String get forceOfflineCommandSent => 'Команда выхода из сети отправлена';
	@override String get feedbackSlogan => 'Ваши предложения - наш стимул к улучшению';
	@override String get newFeedback => 'Новое предложение';
	@override String get feedbackHistory => 'История предложений';
	@override String get confirmDelete => 'Подтвердить удаление';
	@override String get verificationCode => 'Код подтверждения';
	@override String get feedbackContent => 'Содержание предложения';
	@override String get officialReply => 'Официальный ответ';
	@override String get setPasswordSecurityTips => 'Установите пароль для входа и безопасности';
	@override String get locationHidden => 'Ваше местоположение скрыто';
	@override String get locationVisible => 'Ваше местоположение отображается';
	@override String get noNearbyPeople => 'Нет людей рядом';
	@override String get clickSearchButtonToFind => 'Нажмите кнопку поиска выше, чтобы найти людей рядом';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => 'Функция в разработке...';
	@override String get addedToDenylist => 'Добавлено в чёрный список';
	@override String get groupAnnouncementPublish => 'Опубликовать объявление';
	@override String get pleaseEnterAnnouncementContent => 'Пожалуйста, введите содержание объявления';
	@override String get selectExpirationDateOptional => 'Выберите срок действия (необязательно)';
	@override String get groupAnnouncementDeleteConfirm => 'Удалить это объявление?';
	@override String get groupAnnouncementDelete => 'Удалить';
	@override String get groupAnnouncementLoadFailed => 'Не удалось загрузить объявление, попробуйте позже';
	@override String get groupAnnouncementPublishFailed => 'Не удалось опубликовать объявление';
	@override String get groupAnnouncementPublishSuccess => 'Объявление опубликовано';
	@override String get groupAnnouncementDeleteFailed => 'Не удалось удалить объявление';
	@override String get groupAnnouncementDeleteSuccess => 'Объявление удалено';
	@override String get privacyClearChatHistory => 'Очистить историю чата';
	@override String get privacyClearChatHistoryConfirm => 'Вы уверены, что хотите очистить всю историю чата? Это действие нельзя отменить.';
	@override String get privacyLogoutAccountConfirm => 'Удалить аккаунт? Это действие окончательно удалит аккаунт и все данные. Его нельзя отменить.';
	@override String get privacySettings => 'Настройки конфиденциальности';
	@override String get searchSettings => 'Настройки поиска';
	@override String get allowSearchByAccount => 'Разрешить поиск по аккаунту';
	@override String get allowSearchByAccountDesc => 'Другие пользователи могут найти вас через ваш аккаунт';
	@override String get allowAddByPhone => 'Разрешить добавление по мобильному';
	@override String get allowAddByPhoneDesc => 'Другие пользователи могут добавить вас в друзья по вашему номеру мобильного телефона';
	@override String get allowAddByQR => 'Разрешить добавление по QR-коду';
	@override String get allowAddByQRDesc => 'Другие пользователи могут добавить вас в друзья, отсканировав ваш QR-код';
	@override String get statusSettings => 'Настройки статуса';
	@override String get showOnlineStatus => 'Показать онлайн-статус';
	@override String get showOnlineStatusDesc => 'Когда выключено, друзья не видят ваш онлайн-статус и время последнего входа; доставка сообщений не затрагивается';
	@override String get allowNearbyVisible => 'Видимый для находящихся рядом';
	@override String get dataSettings => 'Настройки данных';
	@override String get clearChatRecords => 'Очистить записи чата';
	@override String get clearChatRecordsDesc => 'Очистить все записи чата, это действие нельзя отменить';
	@override String get deleteAccountAction => 'Удалить аккаунт';
	@override String get deleteAccountActionDesc => 'Окончательно удалить аккаунт и все данные. Это действие нельзя отменить.';
	@override String get chatHistoryCleared => 'История чата очищена';
	@override String get chatDeleteMessage => 'Удалить сообщение';
	@override String get chatCopy => 'Копировать';
	@override String get chatSaveImage => 'Сохранить изображение';
	@override String get chatDeleteLocalOnly => 'Только локально';
	@override String get chatDeleteFailed => 'Не удалось удалить';
	@override String get chatNetworkErrorDeleteLocal => 'Не удалось подключиться к сети. Удалить только локальное сообщение?';
	@override String get chatDeleteConfirm => 'Вы уверены, что хотите удалить это сообщение? Это действие нельзя отменить.';
	@override String get chatDeleteOnlyLocal => 'Удалить только у вас, всё ещё видно другим';
	@override String get chatDeleteAll => 'Удалить для всех, нельзя отменить';
	@override String get chatInitFailed => 'Не удалось инициализировать чат';
	@override String get cameraShootFailed => 'Не удалось сделать снимок';
	@override String get cameraCapture => 'Камера';
	@override String get cameraModePhoto => 'Фото';
	@override String get cameraModeVideo => 'Видео';
	@override String get cameraRetake => 'Переснять';
	@override String get cameraUse => 'Использовать';
	@override String get cameraNoDevice => 'Камера не найдена';
	@override String get avatarEditAvatar => 'Редактировать аватар';
	@override String get backgroundUseCustomColor => 'Использовать пользовательский цвет';
	@override String get backgroundOnlySolidColor => 'Применимо только к сплошным фонам';
	@override String get backgroundSelectColor => 'Выбрать цвет';
	@override String get profileShareProfile => 'Поделиться профилем';
	@override String get tagClearAllConfirm => 'Вы уверены, что хотите очистить все теги?';
	@override String get tagClearAll => 'Подтвердить очистку';
	@override String get audioPlayFailed => 'Не удалось воспроизвести';
	@override String forcedOfflineByDevice({required Object device}) => 'Вы были принудительно выведены из сети устройством [${device}]';
	@override String get loadingTagDataFailed => 'Не удалось загрузить данные тегов';
	@override String get pleaseEnterContent => 'Пожалуйста, введите содержание';
	@override String get comingSoon => 'Скоро будет доступно';
	@override String get backgroundTransparency => 'Прозрачность фона';
	@override String get defaultBackground => 'Фон по умолчанию';
	@override String get solidColorBackground => 'Сплошной фон';
	@override String get selectImageFailed => 'Не удалось выбрать изображение';
	@override String get locationSelectNotImplemented => 'Функция выбора местоположения не реализована';
	@override String get selectLocationFailed => 'Не удалось выбрать местоположение';
	@override String get sendCardNotImplemented => 'Функция отправки визитки не реализована';
	@override String get voiceSendFailed => 'Не удалось отправить голосовое';
	@override String get featureNotImplemented => 'Функция не реализована';
	@override String get sendCollectionNotImplemented => 'Функция отправки коллекции не реализована';
	@override String get fileOpenNotImplemented => 'Функция открытия файла не реализована';
	@override String get fileShareNotImplemented => 'Функция обмена файлом не реализована';
	@override String get retrySuccess => 'Повтор успешен';
	@override String get deleteSuccess => 'Успешно удалено';
	@override String get localDeleteSuccess => 'Локальное удаление успешно';
	@override String get localDeleteFailed => 'Локальное удаление не удалось';
	@override String get revokeSuccess => 'Успешно отозвано';
	@override String get editContentCannotBeEmpty => 'Содержание редактирования не может быть пустым';
	@override String get editSuccess => 'Успешно отредактировано';
	@override String get enabled => 'Включено';
	@override String get disabled => 'Отключено';
	@override String get fontSizeSettingUpdated => 'Настройка размера шрифта обновлена';
	@override String get fontSizeSetting => 'Настройка размера шрифта';
	@override String get fontTooSmallMayAffect => 'Шрифт слишком маленький, может повлиять на чтение';
	@override String get dragSliderAdjustFontSize => 'Перетащите ползунок для изменения размера шрифта';
	@override String get personalInfo => 'Личная информация';
	@override String get nicknameNotSet => 'Никнейм не установлен';
	@override String get basicInfo => 'Основная информация';
	@override String get contactInfo => 'Контактная информация';
	@override String get editTags => 'Редактировать теги';
	@override String get quickActions => 'Быстрые действия';
	@override String get noNewFriendRequests => 'Нет новых запросов дружбы';
	@override String get pleaseEnterVerificationMessage => 'Пожалуйста, введите сообщение подтверждения';
	@override String get unknownRegion => 'Неизвестный регион';
	@override String get noCommonGroups => 'Нет общих групп';
	@override String get noMoreInfo => 'Нет больше информации';
	@override String get verificationMessage => 'Сообщение подтверждения';
	@override String burnEnabledMessage({required Object duration}) => 'После включения: Сообщения будут автоматически удалены через ${duration} после прочтения';
	@override String get burnDisabledMessage => 'После отключения: Сообщения не будут автоматически удалены';
	@override String get noGroupAnnouncement => 'Нет объявления группы';
	@override String get featureComingSoon => 'Функция скоро будет доступна';
	@override String get understood => 'Понятно';
	@override String get noProblem => 'Без проблем';
	@override String get onMyWay => 'Уже в пути';
	@override String get operationOptions => 'Операции';
	@override String get copyTextContent => 'Копировать текстовое содержание';
	@override String get shareWithOtherFriends => 'Поделиться с другими друзьями';
	@override String get addTagsToFavorites => 'Добавить теги в избранное';
	@override String get addRemarkToFavorites => 'Добавить примечание в избранное';
	@override String get deleteThisCollection => 'Удалить эту коллекцию';
	@override String get changeSuccess => 'Успешно изменено';
	@override String get lengthOk => 'Длина в порядке';
	@override String get confirmNewPassword => 'Подтвердите новый пароль';
	@override String get validationPassed => 'Проверка пройдена';
	@override String get momentsContentHint => 'Поделитесь чем-нибудь...';
	@override String get momentsAddMedia => 'Добавить медиа';
	@override String get momentsAllowUidsLabel => 'UID с доступом (через запятую)';
	@override String get momentsNoData => 'Нет публикаций';
	@override String get momentsDeleteConfirm => 'Удалить эту публикацию?';
	@override String get momentsDeleteCommentConfirm => 'Удалить этот комментарий?';
	@override String get momentsNotFound => 'Публикация не найдена или нет доступа';
	@override String get momentsContentOrMediaRequired => 'Заполните текст или добавьте медиа';
	@override String get momentsPublishFailed => 'Не удалось опубликовать';
	@override String get momentsAllowComment => 'Разрешить комментарии';
	@override String get momentsNoComments => 'Нет комментариев';
	@override String get momentsCommentFailed => 'Не удалось добавить комментарий, попробуйте позже';
	@override String get momentsDeleteFailed => 'Не удалось удалить, попробуйте позже';
	@override String get momentsReportSubmitted => 'Жалоба отправлена';
	@override String get momentsReportFailed => 'Не удалось отправить жалобу, попробуйте позже';
	@override String get momentReportReasonSpam => 'Спам или реклама';
	@override String get momentReportReasonHarassment => 'Домогательства';
	@override String get momentReportReasonPorn => 'Порнография';
	@override String get momentReportReasonFraud => 'Мошенничество';
	@override String get momentReportReasonInfringement => 'Нарушение авторских прав';
	@override String get momentReportReasonOther => 'Другое';
	@override String get momentReportReasonPrompt => 'Выберите причину';
	@override String get momentsLoadMoreComments => 'Ещё комментарии';
	@override String get momentsUploadFailed => 'Не удалось загрузить медиа, попробуйте позже';
	@override String get saveFailed => 'Не удалось сохранить';
	@override String get confirm => 'Подтвердить';
	@override String get success => 'Успешно';
	@override String get personalDisplay => 'Личное отображение';
	@override String get personalSignature => 'Личная подпись';
	@override String get personalBackground => 'Личный фон';
	@override String get expression => 'Эмодзи';
	@override String get extendedInfo => 'Дополнительная информация';
	@override String get profession => 'Профессия';
	@override String get shareFailed => 'Не удалось поделиться';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => 'Профиль в формате ${param} экспортирован и скопирован в буфер обмена';
	@override String get setRegion => 'Установить регион';
	@override String get deleteOperationAbnormal => 'Неверная операция удаления, попробуйте снова';
	@override String get revoking => 'Отзыв...';
	@override String get editing => 'Редактирование...';
	@override String get messageIdCannotBeEmpty => 'ID сообщения пуст, невозможно выполнить операцию';
	@override String get startRevokeMessageFlow => 'Начало отзыва сообщения';
	@override String get revokeMessageTracking => 'Отслеживание отзыва сообщения';
	@override String get useNewActionMechanism => 'Использовать новый механизм действий';
	@override String get revokeMessageSendResult => 'Результат отправки отзыва сообщения';
	@override String get revokeRequestSendComplete => 'Запрос на отзыв отправлен';
	@override String get revokeFailed => 'Не удалось отозвать';
	@override String get revokeMessageException => 'Исключение при отзыве сообщения';
	@override String get revokeOperationAbnormal => 'Неверная операция отзыва';
	@override String get startEditMessageFlow => 'Начало редактирования сообщения';
	@override String get editMessageTracking => 'Отслеживание редактирования сообщения';
	@override String get newContent => 'Новое содержание';
	@override String get editMessageSendResult => 'Результат отправки редактирования сообщения';
	@override String get editRequestSendComplete => 'Запрос на редактирование отправлен';
	@override String get editFailed => 'Не удалось отредактировать';
	@override String get editMessageException => 'Исключение при редактировании сообщения';
	@override String get editOperationAbnormal => 'Неверная операция редактирования';
	@override String get error => 'Ошибка';
	@override String get cannotOpenWebpage => 'Не удаётся открыть веб-страницу';
	@override String get selectImageFailedWithError => 'Не удалось выбрать изображение';
	@override String get reactionAdded => 'Реакция добавлена';
	@override String get reactionCancelled => 'Реакция отменена';
	@override String get retryFailedPleaseCheckNetwork => 'Ошибка повтора. Проверьте сеть';
	@override String get retryAbnormal => 'Неверная попытка повтора';
	@override String get deleteFailedPleaseTryAgain => 'Ошибка удаления. Попробуйте снова';
	@override String get deleteFailedPleaseCheckNetwork => 'Ошибка удаления. Проверьте сеть';
	@override String get seconds => 'секунды';
	@override String get settingFailedPleaseTryAgain => 'Не удалось выполнить настройку, попробуйте снова';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => 'Частичное удаление успешно: ${success} успешно, ${fail} не удалось';
	@override String get recordingCancelled => 'Запись отменена';
	@override String get pullOfflineMessagesFailed => 'Ошибка загрузки сообщений';
	@override String get pullOfflineMessagesAbnormal => 'Неверное получение офлайн-сообщений';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'Ошибка выхода. Проверьте сеть';
	@override String get permissionOnlySupportAndroidAndIos => 'Поддерживается только на Android и iOS';
	@override String get retryingSend => 'Повтор отправки...';
	@override String get quickReplyOk => 'ОК';
	@override String get quickReplyOkThanks => 'ОК, спасибо';
	@override String get noDetailedInfo => 'Этот пользователь не установил подробную личную информацию';
	@override String get noNewRegisteredUsers => 'Нет новых зарегистрированных пользователей Пожалуйста, попробуйте позже';
	@override String get newRegisteredUsersTip => 'Здесь отображаются недавно зарегистрированные пользователи, вы можете добавить их в друзья';
	@override String get notificationFriendRequest => 'Заявка в друзья';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} хочет добавить вас в друзья';
	@override String get notificationGroupInvite => 'Приглашение в группу';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} приглашает вас в группу ${groupName}';
	@override String get youRevokedMessage => 'Вы отозвали сообщение';
	@override String get otherRevokedMessage => 'Собеседник отозвал сообщение';
	@override String get networkFailureTryAgain => 'Сетевая ошибка, попробуйте снова!';
	@override String get networkNotAvailable => 'Сеть в данный момент недоступна.';
	@override String get pleaseCheckNetworkConnection => 'Пожалуйста, проверьте ваше сетевое подключение.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => 'Нет избранного. Добавьте интересные сообщения!';
	@override String get fontPreviewText => 'Просмотр размера шрифта';
	@override String get smaller => 'Меньше';
	@override String currentFontScale({required Object param1, required Object param2}) => 'Текущий: ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => 'Действует до: ${time}';
	@override String get groupAlbumCreateFailed => 'Не удалось создать, попробуйте позже';
	@override String get groupAlbumDeleteTitle => 'Удалить альбом группы';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'Удалить альбом «${name}»?';
	@override String get groupAlbumDeleted => 'Альбом удалён';
	@override String get groupAlbumDeleteFailed => 'Не удалось удалить, попробуйте позже';
	@override String get groupAlbumRenameFailed => 'Не удалось переименовать, попробуйте позже';
	@override String get groupAlbumUploadTooltip => 'Загрузить фото';
	@override String get groupAlbumDeleteTooltip => 'Удалить альбом';
	@override String get groupAlbumNoAlbum => 'Нет альбомов';
	@override String get groupAlbumPhotoReadFailed => 'Не удалось прочитать фото, попробуйте ещё раз';
	@override String get groupAlbumPhotoUploaded => 'Фото загружено';
	@override String get groupAlbumPhotoUploadFailed => 'Не удалось загрузить фото, попробуйте позже';
	@override String groupAlbumUploadRetryFailed({required Object count}) => 'Повторить загрузку ${count} неудачных фото';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => 'Загружено: ${success}, не удалось: ${fail}';
	@override String get groupAlbumCreateTooltip => 'Создать альбом';
	@override String get groupAlbumPhotoBatchDeleteTitle => 'Удалить фото';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => 'Удалить выбранные фото (${count})?';
	@override String get groupAlbumPhotoDeleteFailed => 'Не удалось удалить, попробуйте позже';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => 'Удалено фото: ${count}';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => 'Удалено: ${success}, не удалось: ${fail}';
	@override String get groupAlbumPhotoDeleteTitle => 'Удалить фото';
	@override String get groupAlbumPhotoDeleteConfirm => 'Удалить это фото?';
	@override String get groupAlbumPhotoDeleted => 'Фото удалено';
	@override String get groupAlbumPhotoBatchDeleteTooltip => 'Удалить выбранные';
	@override String get groupAlbumPhotoExitSelection => 'Выйти из выбора';
	@override String get groupAlbumPhotoOpenFailed => 'Не удаётся открыть ссылку на фото';
	@override String get groupAlbumPhotoNotFound => 'Фото не найдено или удалено';
	@override String get groupAlbumPhotoOpenExternal => 'Открыть в приложении';
	@override String get groupAlbumPhotoCoverUpdated => 'Обложка установлена';
	@override String get groupAlbumPhotoCoverFailed => 'Не удалось установить обложку, попробуйте позже';
	@override String get groupAlbumPhotoNext => 'Далее';
	@override String get groupAlbumPhotoResolution => 'Разрешение';
	@override String get groupAlbumPhotoUploader => 'Загрузил';
	@override String get sectionDisplay => 'Отображение';
	@override String get sectionTheme => 'Тема';
	@override String get selectLanguage => 'Выбор языка';
	@override String get completionSuggestions => 'Рекомендации:';
	@override String get sectionGeneral => 'Основные';
	@override String get sectionPrivacySecurity => 'Конфиденциальность и безопасность';
	@override String get sectionHelpAbout => 'Справка и о приложении';
	@override String get msgOnlyVisibleToParties => 'Сообщения видны только отправителю и получателю';
	@override String get msgNotEncrypted => 'Сообщения передаются без шифрования';
	@override String unreadCount({required Object count}) => '${count} непрочитанных';
	@override String durationMinutes({required Object count}) => '${count} мин';
	@override String durationSeconds({required Object count}) => '${count} сек';
	@override String get rechargeAmountError => 'Введите сумму от 0.01 до 10000 юаней';
	@override String get rechargeSuccess => 'Счёт пополнен';
	@override String get rechargeConfirm => 'Подтвердить пополнение';
	@override String get transactionHistory2 => 'История операций';
	@override String get noTransactionHistory => 'Нет операций';
	@override String get transactionTypeIncome => 'Пополнение';
	@override String get transactionTypeExpense => 'Списание';
	@override String get sectionLoginCredentials => 'Учётные данные';
	@override String get channelInvitations => 'Приглашения в канал';
	@override String get acceptInvitationFailed => 'Не удалось принять приглашение';
	@override String get rejectInvitationFailed => 'Не удалось отклонить приглашение';
	@override String get invitationAccepted => 'Приглашение принято';
	@override String get invitationRejected => 'Приглашение отклонено';
	@override String get invitationStatusPending => 'Ожидает';
	@override String get invitationStatusAccepted => 'Принято';
	@override String get invitationStatusRejected => 'Отклонено';
	@override String get invitationStatusExpired => 'Истекло';
	@override String get invitationStatusCancelled => 'Отменено';
	@override String get invitationStatusUnknown => 'Неизвестно';
	@override String get noReceivedInvitations => 'Нет полученных приглашений';
	@override String get noSentInvitations => 'Нет отправленных приглашений';
	@override String get processingDots => 'Обработка...';
	@override String get purchaseFailed => 'Не удалось купить, попробуйте позже';
	@override String get purchaseSuccess => 'Покупка совершена';
	@override String get insufficientBalanceTitle => 'Недостаточно средств';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => 'Текущий баланс ${currency} ${balance}, требуется ${currency} ${price}. Сначала пополните счёт.';
	@override String get goRecharge => 'Пополнить счёт';
	@override String get noOrders => 'Нет заказов';
	@override String get orderDetailLoadFailed => 'Не удалось загрузить заказ';
	@override String orderNoLabel({required Object no}) => 'Заказ: ${no}';
	@override String get orderStatusCancelled => 'Отменено';
	@override String get orderStatusUnknown => 'Неизвестно';
	@override String get fileOpenFailed => 'Не удаётся открыть этот файл';
	@override String get e2eeLocalBackup => 'Локальная резервная копия';
	@override String get e2eeLocalBackupDesc => 'Экспорт зашифрованной резервной копии на устройство или в облако';
	@override String get e2eeDeleteKey => 'Удалить ключ';
	@override String get e2eeDeleteKeyDesc => 'Удалить ключ с устройства (без возможности восстановления)';
	@override String get e2eeCurrentKeyInfo => 'Текущий ключ';
	@override String get e2eeE2EEEnabled => 'Сквозное шифрование включено';
	@override String get e2eeNoKeyDetected => 'Ключ E2EE не найден';
	@override String get e2eeNoKeyDesc => 'Сначала создайте пару ключей или восстановите из резервной копии';
	@override String get e2eeAboutTitle => 'О сквозном шифровании';
	@override String get e2eeInfoPoint1 => '• Сообщения шифруются до отправки, сервер не видит содержимое';
	@override String get e2eeInfoPoint2 => '• При смене устройства или удалении ключа старые сообщения могут не расшифроваться';
	@override String get e2eeInfoPoint3 => '• Регулярно создавайте резервные копии ключа, чтобы не потерять данные';
	@override String get e2eeExportBackup => 'Экспортировать копию';
	@override String get e2eeExportBackupDesc => 'Создать зашифрованную резервную копию';
	@override String get e2eeImportBackup => 'Импортировать копию';
	@override String get e2eeImportBackupDesc => 'Восстановить ключ из резервной копии';
	@override String get e2eeGenerateKeyConfirm => 'Создать новую пару ключей E2EE?';
	@override String get e2eeWarnOldMessagesLost => '• Старые сообщения нельзя будет расшифровать';
	@override String get e2eeWarnNeedNewBackup => '• Потребуется создать новую резервную копию';
	@override String get e2eeConfirmGenerate => 'Создать';
	@override String get aiPlaintextConfirmTitle => 'Незашифрованный чат с ИИ-ассистентом';
	@override String get aiPlaintextConfirmBody => 'Сообщения и вложения в этом чате НЕ защищены сквозным шифрованием; сервер может их прочитать.';
	@override String get aiPlaintextConfirmNote => 'Это устройство запомнит подтверждение и спросит снова, если личность или ключ собеседника изменятся.';
	@override String get aiPlaintextConfirmOk => 'Понятно, отправить';
	@override String get aiPlaintextConfirmCancel => 'Отмена';
	@override String get e2eeDeleteKeyConfirm => 'Удалить текущий ключ?';
	@override String get e2eeWarnCannotRestore => '• После удаления восстановление невозможно';
	@override String get e2eeWarnAllMsgsLost => '• Все сообщения E2EE нельзя будет расшифровать';
	@override String get e2eeConfirmDelete => 'Удалить';
	@override String get e2eeKeyGeneratedSuccess => 'Ключ создан';
	@override String e2eeDeviceIdInfo({required Object id}) => 'ID устройства: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'ID ключа: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => 'Создан: ${time}';
	@override String get e2eeImportantNote => 'Важно';
	@override String get e2eeWarnOldMayNotDecrypt => '• Старые сообщения могут не расшифроваться';
	@override String get e2eeSuggestBackupNow => '• Рекомендуем сразу экспортировать копию';
	@override String get e2eeGoBackup => 'Создать копию';
	@override String get e2eeKeyGenerateFailed => 'Не удалось создать ключ, попробуйте ещё раз';
	@override String get e2eeKeyDeleted => 'Ключ удалён';
	@override String get e2eeDeleteFailed => 'Не удалось удалить, попробуйте ещё раз';
	@override String get webFeatureNotification => 'Уведомления на рабочем столе';
	@override String get webFeatureNotificationDesc => 'Получайте уведомления о новых сообщениях даже с закрытой вкладкой';
	@override String get webQRConfirmOnPhone => 'Подтвердите вход на телефоне';
	@override String get webQRLoginFailed => 'Не удалось войти';
	@override String get webQRLoginSuccess => 'Вход выполнен';
	@override String webQRExpiresIn({required Object seconds}) => 'Истекает через ${seconds} сек';
	@override String get webQRStatusFailed => 'Не удалось войти, попробуйте ещё раз';
	@override String get webQRStatusSuccess => 'Перенаправление...';
	@override String get webLoginEmptyError => 'Введите аккаунт и пароль';
	@override String get webQRGenerateFailed => 'Не удалось создать QR-код';
	@override String get webQRTokenInvalid => 'Недействительный токен входа';
	@override String get e2eeErrNoRecipientKey => 'Не удалось получить ключ устройства собеседника, сообщение не отправлено';
	@override String get e2eeDecryptFailed => 'Не удалось расшифровать сообщение';
	@override String get e2eeDecryptFailedReasons => 'Сообщение не удалось расшифровать. Возможные причины:';
	@override String get e2eeDecryptReasonOtherDevice => '• Вы вошли на другом устройстве';
	@override String get e2eeDecryptReasonKeyExpired => '• Срок действия ключа устройства истёк';
	@override String get e2eeDecryptReasonDataCorrupt => '• Повреждены данные приложения';
	@override String get e2eeDecryptChooseSolution => 'Выберите решение:';
	@override String get e2eeDecryptRecreateHint => 'Примечание: после повторного создания собеседнику нужно получить ваш новый ключ; зашифрованные сообщения, не доставленные во время смены, могут не отправиться повторно автоматически. История сообщений не затрагивается.';
	@override String get e2eePeerKeyChanged => 'Код безопасности этого контакта изменился (возможно, переустановлено приложение или сменено устройство). Если для вас важна безопасность, подтвердите личность собеседника другим способом.';
	@override String get e2eeDecryptActionRecreateKey => 'Создать ключ заново (рекомендуется)';
	@override String get e2eeDecryptActionRelogin => 'Войти заново';
	@override String get e2eeDecryptActionRemindLater => 'Напомнить позже';
	@override String get e2eeBackupExportTitle => 'Экспорт резервной копии E2EE';
	@override String get e2eeBackupPwdCantRecover => '• Пароль резервной копии нельзя восстановить, обязательно запомните его!';
	@override String get e2eeBackupStoreMultipleNote => '• Храните копию в нескольких надёжных местах (почта, облако, флешка)';
	@override String get e2eeBackupPwdLabel => 'Пароль резервной копии *';
	@override String get e2eeBackupPwdHint => 'Минимум 12 символов: заглавные и строчные буквы, цифры, спецсимволы';
	@override String get e2eeBackupConfirmPwdLabel => 'Подтвердите пароль *';
	@override String get e2eeBackupConfirmPwdHint => 'Введите пароль ещё раз';
	@override String get e2eeBackupNoteLabel => 'Заметка (необязательно)';
	@override String get e2eeBackupNoteHint => 'Например: копия основного телефона - январь 2026';
	@override String get e2eeBackupPwdStrengthLabel => 'Надёжность пароля';
	@override String get e2eeBackupPwdWeak => 'Слабый - повысьте сложность';
	@override String get e2eeBackupPwdMedium => 'Средний - увеличьте длину или сложность';
	@override String get e2eeBackupPwdStrong => 'Надёжный - подходит';
	@override String get e2eeBackupPwdVeryStrong => 'Очень надёжный - безопасно';
	@override String get e2eeBackupGenerateBtn => 'Создать файл копии';
	@override String get e2eeBackupFileGenerated => 'Файл резервной копии создан!';
	@override String get e2eeBackupShareBtn => 'Отправить через почту/облако';
	@override String get e2eeBackupShareContent => 'Это файл резервной копии ключей Imboy E2EE. Храните в безопасности и не передавайте другим.';
	@override String get e2eeBackupErrPwdMismatch => 'Пароли не совпадают';
	@override String get e2eeBackupErrNoKeyData => 'Не удалось получить данные ключа';
	@override String get e2eeBackupErrExportFailed => 'Не удалось экспортировать, попробуйте ещё раз';
	@override String get e2eeBackupErrShareFailed => 'Не удалось отправить, попробуйте ещё раз';
	@override String get e2eeBackupExportSuccessTitle => 'Резервная копия экспортирована';
	@override String get e2eeBackupExportSuccessBody => 'Резервная копия ключа E2EE успешно создана.';
	@override String get e2eeBackupImportantNoteColon => 'Важно:';
	@override String get e2eeBackupKeepSafe => '• Храните файл копии и пароль в безопасности';
	@override String get e2eeBackupStoreMultipleLoc => '• Храните файл в нескольких надёжных местах';
	@override String get e2eeBackupPwdCantRecoverNote => '• Пароль нельзя восстановить, обязательно запомните его';
	@override String get e2eeBackupImportTitle => 'Импорт резервной копии E2EE';
	@override String get e2eeBackupImportGuide => 'Инструкция по импорту';
	@override String get e2eeBackupImportReplaceKey => '• После импорта текущий ключ E2EE будет заменён';
	@override String get e2eeBackupImportTrustedSource => '• Убедитесь, что файл из надёжного источника';
	@override String get e2eeBackupSelectFile => 'Выбрать файл копии';
	@override String get e2eeBackupSelectFileHint => 'Выберите файл копии (.enc)';
	@override String get e2eeBackupInfoTitle => 'Информация о копии';
	@override String get e2eeBackupVersionLabel => 'Версия';
	@override String get e2eeBackupAlgorithmLabel => 'Алгоритм';
	@override String get e2eeBackupFileSizeLabel => 'Размер файла';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} байт';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'Файл: ${name}';
	@override String get e2eeBackupFileValid => '✓ Формат файла корректен';
	@override String get e2eeBackupImportPwdHint => 'Введите пароль, заданный при создании копии';
	@override String get e2eeBackupImportBtn => 'Импортировать ключ';
	@override String get e2eeBackupErrSelectFile => 'Не удалось выбрать файл, попробуйте ещё раз';
	@override String get e2eeBackupErrValidateFailed => 'Ошибка проверки файла, проверьте формат';
	@override String get e2eeBackupErrImportFailed => 'Не удалось импортировать, проверьте пароль';
	@override String get e2eeBackupImportSuccessTitle => 'Импорт выполнен';
	@override String get e2eeBackupImportSuccessBody => 'Ключ E2EE восстановлен!';
	@override String get e2eeBackupImportSuccessNote => 'Примечание: прочитать соответствующую историю позволяют только групповые сессии, включённые в эту резервную копию и успешно сохранённые. Историю личных чатов восстановить нельзя, поскольку ключи 1:1 не копируются между устройствами.';
	@override String get e2eeBackupHistoryGrantTitle => 'Восстановить исторические ключи групп';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'Это отдельно разрешит устройству восстановить ${count} ключей групп и расшифровывать историю только в пределах поколения членства и диапазона номеров сообщений каждого ключа. Ключи идентификации уже восстановлены; отмена пропустит эти ключи групп.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => 'Исторические ключи групп: ${restored} разрешено и восстановлено, ${omitted} пропущено';
	@override String get e2eeBackupErrAccountMismatch => 'Эта резервная копия принадлежит другой учётной записи; восстановление отклонено';
	@override String get e2eeBackupErrStaleBackup => 'Эта копия старее последнего успешного восстановления на этом устройстве (возможен повтор); отклонено';
	@override String get e2eeBackupRestorePartialTitle => 'Частично завершено';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'Ключи E2EE восстановлены; запись групповых ключей прервана (${written}/${total} записей). Импортируйте тот же файл заново, чтобы продолжить — повторная запись безопасна';
	@override String get e2eeBackupSafetyNumberChangedNote => 'Ключ личности устройства изменён, поэтому номера безопасности с контактами изменятся. Проверьте заново';
	@override String get e2eeBackupCreatedAtRow => 'Дата создания';
	@override String get e2eeBackupCloudUploadBtn => 'Сохранить в облако';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'Сохранено в облаке (версия ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => 'Не удалось создать облачную копию, повторите попытку';
	@override String get e2eeBackupCloudRestoreTitle => 'Восстановить из облачной копии';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'Обнаружена облачная копия (версия ${version})';
	@override String get e2eeBackupCloudRestoreBtn => 'Восстановить из облака';
	@override String get e2eeBackupCloudRestoreConfirmNote => 'Восстановление заменит текущие ключи E2EE на этом устройстве';
	@override String get e2eeBackupCloudPwdHint => 'Введите парольную фразу резервной копии';
	@override String get e2eeBackupErrNoCloudBackup => 'Облачная копия отсутствует';
	@override String get e2eeBackupErrCloudPwd => 'Неверная парольная фраза или копия повреждена';
	@override String get e2eeBackupErrCloudRestoreFailed => 'Не удалось восстановить из облака, повторите попытку';
	@override String get e2eeBackupUrlImportTitle => 'Или импорт по ссылке';
	@override String get e2eeBackupUrlImportHint => 'Вставьте URL файла резервной копии (только HTTPS); он будет загружен и проверен автоматически';
	@override String get e2eeBackupUrlFieldLabel => 'URL файла резервной копии';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'Скачать и проверить';
	@override String get e2eeBackupUrlDownloading => 'Загрузка…';
	@override String get e2eeBackupErrUrlInvalid => 'Недействительный URL, только HTTPS';
	@override String get e2eeBackupErrUrlDownload => 'Ошибка загрузки, проверьте URL и сеть';
	@override String get e2eeBackupErrUrlTimeout => 'Время загрузки истекло, повторите';
	@override String get e2eeBackupErrUrlTls => 'Ошибка защищённого соединения, не удалось проверить сертификат сервера';
	@override String get e2eeBackupErrUrlHttp => 'Сервер вернул ошибку';
	@override String get e2eeBackupErrUrlEmpty => 'Сервер вернул пустое содержимое';
	@override String get e2eeBackupErrUrlTooLarge => 'Файл слишком велик (превышает лимит 10 МБ)';
	@override String get passwordEncryptFailed => 'Не удалось зашифровать пароль';
	@override String get initConfigTimeout => 'Тайм-аут загрузки настроек: проверьте сеть или состояние сервера';
	@override String initConfigNetworkError({required Object code}) => 'Сетевой сбой или сбой сервера (HTTP ${code})';
	@override String get initConfigProtocolError => 'Ошибка протокола ответа сервера';
	@override String get initConfigFetchFailed => 'Не удалось загрузить настройки, проверьте сеть';
	@override String get saveFailedRetry => 'Не удалось сохранить, попробуйте ещё раз';
	@override String get downloadFileNotFound => 'Файл загрузки не найден, попробуйте ещё раз';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'Ошибка проверки файла, перезагрузка (${retry}/${max})';
	@override String get downloadHashFailed => 'Многократная ошибка проверки файла, проверьте сеть и попробуйте ещё раз';
	@override String get buttonBackHome => 'На главную';
	@override String get featureNotEnabled => 'Эта функция отключена';
	@override String featureDisabledName({required Object name}) => 'Функция ${name} отключена и временно недоступна';
	@override String get imageLoadFailed => 'Не удалось загрузить';
	@override String loadFailedWithError({required Object error}) => 'Ошибка загрузки: ${error}';
	@override String get webAudioNotSupported => 'Воспроизведение голосовых сообщений в Web не поддерживается';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'Не удалось создать ключ: ${error}';
	@override String get redPacket => 'Красный конверт';
	@override String get transfer => 'Перевод';
	@override String get withdraw => 'Вывод средств';
	@override String get redPacketSend => 'Отправить конверт';
	@override String get redPacketDetail => 'Детали конверта';
	@override String get transferSend => 'Сделать перевод';
	@override String get greetingDefault => 'Счастья и процветания!';
	@override String transferAmountYuan({required Object amount}) => 'Перевод: ${amount} юаней';
	@override String get insufficientBalance => 'Недостаточно средств';
	@override String get withdrawSuccess => 'Вывод выполнен';
	@override String get withdrawConfirm => 'Подтвердить вывод';
	@override String get withdrawFeeNotice => 'Комиссия и срок зачисления определяются фактическим расчётом';
	@override String get withdrawAmountError => 'Введите сумму не менее 0.01 юаня';
	@override String get withdrawAccountEmpty => 'Введите счёт для вывода';
	@override String get withdrawMethod => 'Способ вывода';
	@override String get withdrawAmountLabel => 'Сумма вывода';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'Баланс кошелька ￥${balance}';
	@override String get withdrawAccountHintAlipay => 'Счёт для вывода (email или номер телефона)';
	@override String get withdrawAccountHintWechat => 'Счёт для вывода (ID WeChat)';
	@override String get withdrawAlipayFormatError => 'Введите корректный email или номер телефона Alipay';
	@override String get withdrawWechatFormatError => 'Введите корректный ID WeChat (6–20 символов, начинается с буквы)';
	@override String withdrawConfirmAmount({required Object amount}) => 'Сумма вывода: ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => 'Метод вывода: ${method}';
	@override String withdrawConfirmAccount({required Object account}) => 'Счёт для вывода: ${account}';
	@override String get showPassword => 'Показать пароль';
	@override String get hidePassword => 'Скрыть пароль';
	@override String get turnOnFlashlight => 'Включить фонарик';
	@override String get turnOffFlashlight => 'Выключить фонарик';
	@override String get pauseScan => 'Приостановить сканирование';
	@override String get resumeScan => 'Возобновить сканирование';
	@override String get enterFullscreen => 'Включить полноэкранный режим';
	@override String get exitFullscreen => 'Выйти из полноэкранного режима';
	@override String get developer => 'Разработчик';
	@override String get fontSizeOptionSmall => 'Мелкий';
	@override String get fontSizeOptionNormal => 'Стандартный';
	@override String get fontSizeOptionMedium => 'Средний';
	@override String get fontSizeOptionLarge => 'Крупный';
	@override String get fontSizeOptionExtraLarge => 'Очень крупный';
	@override String get fontSizeOptionHuge => 'Огромный';
	@override String get searchFailedRetry => 'Поиск не удался, повторите попытку';
	@override String get searchDisabledTitle => 'Поиск по сообщениям недоступен';
	@override String get searchDisabledByEncryption => 'Включено сквозное шифрование: сервер не может читать сообщения, поэтому полнотекстовый поиск недоступен';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'Формат видео не поддерживается, не удаётся найти соответствующее видео';
	@override String get amountMustPositive => 'Сумма должна быть больше 0';
	@override String get answer => 'Ответить';
	@override String get collapse => 'Свернуть';
	@override String get complianceKeyChangedActionConfirm => 'Подтвердить ротацию';
	@override String get complianceKeyChangedActionKeep => 'Отложить подтверждение';
	@override String get complianceKeyChangedBody => 'Открытый ключ комплаенс-аудита, выданный сервером, не совпадает с локально зафиксированным значением. Если это намеренная ротация ключа администратором, нажмите «Подтвердить ротацию»; иначе не отправляйте зашифрованные сообщения и обратитесь к администратору для проверки.';
	@override String get complianceKeyChangedTitle => 'Ключ комплаенс-аудита изменён';
	@override String get declineCall => 'Отклонить';
	@override String get e2eeErrPeerNotOnboarded => 'Собеседник ещё не входил ни на одном устройстве, зашифрованная отправка пока невозможна; дождитесь его входа и повторите';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'Ключ восстановления скопирован; буфер обмена будет очищен через ${seconds} сек, сохраните его как можно скорее';
	@override String get e2eeErrAttachmentSeal => 'Не удалось запечатать зашифрованное вложение, файл не загружен. Повторите попытку позже';
	@override String get e2eeErrForwardPlaintextTarget => 'Целевой чат не использует сквозное шифрование, переслать зашифрованное вложение невозможно';
	@override String get e2eeErrForwardUndecryptable => 'Не удалось расшифровать исходное зашифрованное вложение на этом устройстве; пересылка не выполнена';
	@override String get e2eeRetryFailedMessages => 'Повторить сообщения с ошибкой расшифровки';
	@override String e2eeRetryFailedDone({required Object count}) => 'Повторно обработано сообщений с ошибкой расшифровки: ${count}';
	@override String get e2eeRetryFailedNone => 'Нет сообщений для повтора';
	@override String get e2eeModeStandard => 'Стандартный режим';
	@override String get e2eeModeCompliance => 'Комплаенс-шифрование';
	@override String get e2eeModeStrict => 'Сквозное шифрование';
	@override String get e2eeRecoveryKeySaveNote => 'Немедленно сохраните этот ключ восстановления (скриншот или менеджер паролей). Если забудете парольную фразу, это единственная возможность расшифровать резервную копию; без него восстановление станет невозможным навсегда.';
	@override String get e2eeRecoveryKeyTitle => 'Ключ восстановления';
	@override String get e2eeUseRecoveryKey => 'Создать ключ восстановления (запасной доступ при забытой парольной фразе)';
	@override String get enterAmount => 'Введите сумму';
	@override String get expandFull => 'Развернуть';
	@override String f2fEnteringGroup({required Object count}) => 'К групповому чату присоединились: ${count} чел.';
	@override String get f2fSecretCode => 'Секретный код';
	@override String get hoursAgo => 'ч. назад';
	@override String get minutesAgo => 'мин. назад';
	@override String get initConfigDecryptFailed => 'Не удалось расшифровать конфигурацию: ключ безопасности приложения не совпадает с серверным. Обновите приложение или обратитесь к администратору';
	@override String get justNow => 'Только что';
	@override String get me => 'Я';
	@override String get minimize => 'Свернуть';
	@override String get momentsHasFailedUploads => 'Часть медиа не загружена. Повторите попытку или удалите их перед публикацией';
	@override String get noHistory => 'Нет истории';
	@override String get noNewRegisteredUsersTitle => 'Новых пользователей пока нет';
	@override String get payReceiveSuccess => 'Платёж получен!';
	@override String get purchaseConfirming => 'Платёж подтверждается, проверьте статус заказа позже';
	@override String get reconnecting => 'Слабое соединение, переподключение...';
	@override String get redPacketAmountTooSmall => 'Общая сумма — не менее количества × 0.01 юаня';
	@override String get redPacketBrand => 'Красный конверт IMBoy';
	@override String get redPacketCount => 'Количество конвертов';
	@override String get redPacketCountEmpty => 'Введите количество конвертов';
	@override String get redPacketCountMin => 'Количество конвертов — не менее 1';
	@override String get redPacketCountUnit => 'шт.';
	@override String get redPacketCurrentLucky => 'Тип: конверт на удачу';
	@override String get redPacketCurrentNormal => 'Тип: обычный конверт';
	@override String get redPacketDialogSubtitle => 'Удачи и благополучия!';
	@override String get redPacketDialogTitle => 'Красный конверт для вас';
	@override String get redPacketFetchError => 'Ошибка загрузки деталей конверта';
	@override String get redPacketFetchFailed => 'Не удалось загрузить детали конверта';
	@override String get redPacketGreetingLabel => 'Подпись / пожелание';
	@override String get redPacketNotFound => 'Конверт не существует или удалён';
	@override String redPacketReceiverLabel({required Object uid}) => 'Пользователь: ${uid}';
	@override String get redPacketSingleAmount => 'Сумма на конверт';
	@override String get redPacketStuffLucky => 'Наполнить конверт';
	@override String get redPacketStuffNormal => 'Отправить из кошелька';
	@override String get redPacketSwitchToLucky => 'Переключить на конверт на удачу';
	@override String get redPacketSwitchToNormal => 'Переключить на обычный конверт';
	@override String get redPacketTotalAmount => 'Общая сумма';
	@override String get redPacketView => 'Просмотреть конверт';
	@override String get switchCamera => 'Переключить камеру';
	@override String timeDaysShort({required Object count}) => '${count} д';
	@override String timeHoursShort({required Object count}) => '${count} ч';
	@override String timeMinutesShort({required Object count}) => '${count} мин';
	@override String get timeNowShort => 'сейчас';
	@override String get transferAccepted => 'Получено';
	@override String get transferAmountLabel => 'Сумма перевода';
	@override String get transferConfirm => 'Подтвердить перевод';
	@override String get transferDefaultRemark => 'Перевод другу';
	@override String get transferMinAmountError => 'Минимальная сумма перевода — 0.01 юаня';
	@override String get transferPending => 'Ожидает подтверждения получателем';
	@override String get transferReceiving => 'Получение платежа...';
	@override String get transferRefunded => 'Возвращено';
	@override String get transferRemarkLabel => 'Примечание к переводу';
	@override String get transferTapToReceive => 'Нажмите, чтобы получить';
	@override String uploadPartialFailed({required Object count}) => 'Не удалось загрузить элементов: ${count}';
	@override String get voiceSttConverting => 'Распознавание...';
	@override String get voiceSttNotConfigured => 'Функция распознавания речи не настроена';
	@override String get voiceSttPreviewTitle => 'Предпросмотр распознанного текста';
	@override String get retry => 'Повторить';
	@override String get retrying => 'Повтор…';
	@override String get denylistResultUnknown => 'Результат неизвестен. Сначала проверьте чёрный список.';
	@override String get denylistLocalNotSynced => 'Сервер обработал запрос, но локальное состояние не синхронизировано.';
	@override String get friendConfirmResultUnknown => 'Результат подтверждения неизвестен. Сначала проверьте статус дружбы.';
	@override String get legacyUploadRecoveryTitle => 'Восстановление вложения';
	@override String get legacyUploadRecoveryBody => 'Исходная запись сохранится. Проверьте историю чата; если сообщение не отправлено, выберите файл для нового сообщения.';
	@override String get legacyUploadSelectOriginal => 'Выбрать файл и отправить новое сообщение';
	@override String get legacyUploadOutboxCheck => 'Сообщение уже может быть в очереди. Проверьте историю чата перед повторной отправкой.';
	@override String get legacyUploadRecoveryMismatch => 'Файл не совпадает или восстановление недоступно.';
	@override String get legacyUploadRecoveryContinues => 'Вложение восстановлено; обработка исходного сообщения продолжается.';
	@override String get legacyUploadReturnToOriginalPage => 'Загрузка не завершена. Вернитесь на исходную страницу, снова выберите файл и отправьте.';
	@override String get f2fLocationRequired => 'Включите разрешение и службы геолокации и повторите попытку с друзьями рядом.';
	@override String get f2fMemberHint => 'Нажмите на аватар, чтобы открыть профиль и добавить друга.';
	@override String get pleaseSelectLocation => 'Выберите место';
	@override String get myLocation => 'Моё местоположение';
	@override String get searchConversations => 'Беседы';
	@override String get webpageLoadProblem => 'Возникла проблема при загрузке содержимого страницы. Повторите попытку.';
	@override String get webReadOnlySettingsHint => 'В веб-версии доступен только просмотр. Измените настройку в приложении.';
	@override String get legacyUploadCheckLocal => 'Проверить локальный статус отправки';
	@override String get textTooLarge => 'Текст превышает 64 KiB. Измените его и повторите попытку.';
	@override String get e2eeBackupDeviceKeySyncPending => 'Примечание: синхронизация удостоверения устройства не завершена, это устройство может временно не расшифровывать новые сообщения; после повторного входа синхронизация завершится автоматически';
	@override String get e2eeBackupSetupBlockedToast => 'Сначала завершите настройку резервной копии ключей';
	@override String get e2eeBackupSetupBody => 'Задайте фразу восстановления и загрузите облачную резервную копию — только тогда зашифрованную историю можно вернуть при смене устройства или переустановке; без копии прошлые сообщения на новом устройстве не расшифровать.';
	@override String get e2eeBackupSetupBusyHint => 'Шифрование на устройстве и загрузка в облако; при слабой сети можно нажать «Позже» ниже и пропустить';
	@override String get e2eeBackupSetupLater => 'Позже (напомнит при следующем запуске)';
	@override String get e2eeBackupSetupLaterConfirmBody => 'Если пропустить настройку, эти зашифрованные чаты нельзя будет расшифровать или вернуть после смены устройства или переустановки. При следующем запуске напомним снова.';
	@override String get e2eeBackupSetupLaterConfirmLeave => 'Пропустить';
	@override String get e2eeBackupSetupLaterConfirmStay => 'Продолжить настройку';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'Пропустить настройку копии?';
	@override String get e2eeBackupSetupPostponedToast => 'Отложено; напомним при следующем запуске';
	@override String get e2eeBackupSetupPwdHint => 'Задайте свою фразу восстановления или нажмите ниже для генерации случайного ключа';
	@override String get e2eeBackupSetupPwdTooShort => 'Фраза — минимум 8 символов';
	@override String get e2eeBackupSetupSavedNote => 'Фраза восстановления сохранена в защищённом хранилище устройства; при смене ключей она автоматически используется для повторной выгрузки копии без повторного ввода.';
	@override String get e2eeBackupSetupSubmit => 'Завершить и выгрузить копию в облако';
	@override String get e2eeBackupSetupTimeoutToast => 'Время загрузки истекло. Проверьте сеть и повторите или настройте позже';
	@override String get e2eeBackupSetupTitle => 'Защитите свою шифрованную историю';
	@override String get e2eeBackupSetupUploading => 'Загрузка…';
	@override String get e2eeBackupSetupWeakHint => 'Фраза короткая; рекомендуем 12+ символов или случайный ключ кнопкой «Сгенерировать ключ» ниже';
	@override String get attachmentRecoveryUnavailable => 'Не удалось восстановить исходное вложение. Задача сохранена.';
	@override String get attachmentRecoveryContinue => 'Восстановить выбранное вложение';
	@override String get attachmentRecoveryCheckSubmission => 'Проверьте на исходной странице, отправлены ли изменения.';
	@override String get attachmentRecoveryReselect => 'Выберите файл заново на исходной странице.';
}

// Path: complaint
class _Translations$complaint$ru_RU extends Translations$complaint$zh_CN {
	_Translations$complaint$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get complaint => 'Жалоба';
	@override String get e2eeConsentTitle => 'Отправить зашифрованные доказательства';
	@override String get e2eeConsentBody => 'Это сообщение зашифровано сквозным шифрованием; сервер не видит его содержимое. Отправка выдержки раскроет выбранный открытый текст модераторам для проверки. Согласны?';
	@override String get e2eeConsentSubmit => 'Согласен и отправить';
	@override String get e2eeConsentDecline => 'Только жалоба (без содержимого)';
}

// Path: complaintReason
class _Translations$complaintReason$ru_RU extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get spam => 'Спам';
	@override String get harassment => 'Преследование';
	@override String get inappropriate => 'Неподходящий контент';
	@override String get other => 'Другое';
}

// Path: contact
class _Translations$contact$ru_RU extends Translations$contact$zh_CN {
	_Translations$contact$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'Заблокирован';
	@override String get applyChanges => 'Перезапустите приложение для применения изменений';
	@override String get inputNewTag => 'Введите новый тег...';
	@override String get denylist => 'Чёрный список';
	@override String get denylistEmpty => 'Чёрный список пуст';
	@override String get favoriteGroupTagsEtc => 'Сохранённые имена, группы, теги и т.д.';
	@override String get newFriend => 'Новые друзья';
	@override String get recommendToFriend => 'Порекомендовать другу';
	@override String get remark => 'Примечание';
	@override String get remarksTags => 'Примечания и теги';
	@override String get selectAGroup => 'Выберите группу';
	@override String get selectFriends => 'Выбрать друзей';
	@override String get tags => 'Теги';
	@override String get suggestedTags => 'Рекомендуемые теги';
	@override String get pleaseEnterRemark => 'Пожалуйста, введите примечание';
	@override String get enterRemark => 'Введите примечание';
	@override String get pleaseEnterTags => 'Пожалуйста, введите теги';
	@override String get momentsVisibilityFriends => 'Только друзья';
	@override String tagLengthExceeded({required Object param}) => 'Длина тега не может превышать ${param} символов';
	@override String maxTagsExceeded({required Object param}) => 'Максимум ${param} тегов';
	@override String selectedTags({required Object param, required Object max}) => 'Выбрано тегов (${param}/${max})';
	@override String get friendRequestSent => 'Отправлено';
	@override String get channelMaxTagsCount => 'Можно добавить не более 8 меток';
	@override String get tagInputHint => 'Введите метку...';
}

// Path: customerService
class _Translations$customerService$ru_RU extends Translations$customerService$zh_CN {
	_Translations$customerService$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get actionDraftWarning => 'Есть неотправленный черновик; подтверждение действия не отправит его.';
	@override String get actionSendingWarning => 'Сообщение отправляется; дождитесь завершения, проверьте и подтвердите.';
	@override String get actionUnconfirmedWarning => 'Остались неподтверждённые сообщения; сначала проверьте результат — сейчас подать действие по обращению нельзя.';
	@override String get actionUploadingWarning => 'Вложение загружается; дождитесь завершения, проверьте и подтвердите.';
	@override String get activeEmptyHint => 'Примите обращение из очереди — оно появится здесь';
	@override String get activeEmptyTitle => 'Обращений в работе нет';
	@override String get attachAction => 'Вложение';
	@override String get attachBinaryNoPreview => 'Бинарное содержимое, предпросмотр недоступен';
	@override String get attachCancel => 'Остановить дальнейшие шаги загрузки';
	@override String get attachCancelled => 'Вложение отменено до начала загрузки';
	@override String get attachConfirming => 'Подтверждение загруженного файла';
	@override String get attachPreparing => 'Подготовка вложения';
	@override String get attachPresigning => 'Запрос права на загрузку';
	@override String get attachPreviewTitle => 'Предпросмотр вложения (защищённый канал организации)';
	@override String get attachPreviewTruncated => 'Показана часть текста; в сохранённом файле — полное содержимое.';
	@override String get attachRetry => 'Повторить загрузку вложения';
	@override String get attachSave => 'Сохранить файл';
	@override String get attachSaveFailed => 'Не удалось сохранить, можно повторить.';
	@override String get attachSaved => 'Файл сохранён';
	@override String attachStatusUnavailable({required Object size}) => 'Временно недоступно · ${size}';
	@override String get attachTooLarge => 'Вложение должно быть непустым и не больше 25 МиБ.';
	@override String get attachUnknown => 'Результат загрузки полностью не подтверждён; автоповтора и отправки сообщения не было.';
	@override String get attachUnnamedFile => 'Вложение';
	@override String get attachUnsupportedType => 'Тип файла не поддерживается, выберите другой';
	@override String get attachUploadFailed => 'Не удалось загрузить вложение, повторите';
	@override String get attachUploadStopped => 'Загрузка не завершена, дальнейшие шаги остановлены. Проверьте права и состояние обращения и выберите файл заново.';
	@override String get attachUploaded => 'Вложение загружено';
	@override String get attachUploadedNotSent => 'Вложение загружено, но доставка сообщения не подтверждена. Проверьте результат отправки, не загружайте заново.';
	@override String attachUploading({required Object sent, required Object total}) => 'Загрузка байтов: ${sent} / ${total}';
	@override String get channelUnavailable => 'Канал сообщений временно недоступен, ожидаем привязку обращения сервером';
	@override String get claimAction => 'Принять';
	@override String get claimConflict => 'Обращение принял другой оператор или состояние изменилось — очередь обновлена';
	@override String get claimFailed => 'Не удалось принять, попробуйте позже';
	@override String get claimForbidden => 'Оператор приостановлен, приём недоступен';
	@override String get claimOffboardingRequired => 'Идёт передача дел при увольнении, приём временно недоступен';
	@override String get claimSuccess => 'Принято';
	@override String get closeAction => 'Закрыть обращение';
	@override String get closeBody => 'После закрытия клиенту предложат оценку, обращение станет доступным только для чтения.';
	@override String get closeConflict => 'Состояние обращения изменилось. Обновите, проверьте и подтвердите заново.';
	@override String get closeFailed => 'Не удалось закрыть, попробуйте позже';
	@override String get closeReasonLabel => 'Причина (необязательно)';
	@override String closeReasonTooLong({required Object max}) => 'Причина — не более ${max} символов';
	@override String get closeSuccess => 'Обращение закрыто';
	@override String get closeTitle => 'Подтвердить закрытие';
	@override String get closedEmptyHint => 'Закрытые обращения отображаются здесь в архиве';
	@override String get closedEmptyTitle => 'Закрытых обращений нет';
	@override String get closedReadonly => 'Обращение закрыто, содержимое только для просмотра';
	@override String get countUnavailable => '--';
	@override String get entrySubtitle => 'Принимайте и обрабатывайте обращения клиентов из очереди';
	@override String get entryTitle => 'Рабочее место поддержки';
	@override String get inputHint => 'Введите ответ…';
	@override String get loadFailedTitle => 'Не удалось загрузить';
	@override String get loadMoreFailed => 'Не удалось загрузить ещё, потяните вверх для повтора';
	@override String get loadingMore => 'Загрузка ещё…';
	@override String get newMessagesJump => 'Новые сообщения · к последним';
	@override String get noMore => 'Больше ничего нет';
	@override String get noSeatHint => 'У вас нет активного места оператора поддержки — обратитесь к администратору организации';
	@override String get noSeatTitle => 'Нет доступных мест оператора';
	@override String get offboardingRequired => 'Идёт передача дел при увольнении, ведение обращения передано — оно доступно только для чтения';
	@override String get offlineHint => 'Нет сети, проверьте подключение и повторите';
	@override String get orgSelectorLabel => 'Организация';
	@override String get presenceAwayAction => 'Установить «Отошёл»';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} обращений';
	@override String get presenceMenuLabel => 'Статус оператора';
	@override String get presenceResumeAction => 'Вернуть «Авто»';
	@override String get presenceStatusAway => 'Отошёл';
	@override String get presenceStatusBusy => 'Занят';
	@override String get presenceStatusOffline => 'Офлайн';
	@override String get presenceStatusOnline => 'Онлайн';
	@override String get presenceUnavailable => 'Статус недоступен';
	@override String get queuedEmptyHint => 'Потяните вниз для обновления — новые обращения появятся здесь';
	@override String get queuedEmptyTitle => 'Очередь пуста';
	@override String get ratedReadonly => 'Обращение завершено оценкой, содержимое только для просмотра';
	@override String get ratedTitle => 'Клиент оценил обращение';
	@override String ratingScoreLabel({required Object score}) => 'Оценка клиента: ${score} звёзд';
	@override String ratingTimeLabel({required Object time}) => 'Время оценки: ${time}';
	@override String get ratingUnknownTitle => 'Статус оценки неизвестен';
	@override String get readOnlySuspended => 'Оператор приостановлен (suspend), канал сообщений переведён в режим чтения, фоновая отправка и приём остановлены';
	@override String get seatAtCapacity => 'Достигнут предел одновременных обращений; закройте обращения в работе или попросите администратора изменить вместимость';
	@override String get seatDisabledNotice => 'Место оператора отключено';
	@override String get seatLabel => 'Оператор';
	@override String get seatSuspendedNotice => 'Оператор приостановлен, очередь доступна только для просмотра';
	@override String get sendConflict => 'Состояние обращения изменилось, статус обновлён';
	@override String get sendFailed => 'Не удалось отправить, попробуйте позже';
	@override String get sessionTitle => 'Обращение поддержки';
	@override String get sourceLabel => 'Источник';
	@override String get sourceWidget => 'Веб';
	@override String get tabActive => 'В работе';
	@override String get tabClosed => 'Закрытые';
	@override String get tabQueued => 'Очередь';
	@override String get targetAvailable => 'Можно передать';
	@override String get targetBusy => 'Занят';
	@override String get title => 'Рабочее место поддержки';
	@override String get transferAction => 'Передать';
	@override String transferConfirmBody({required Object name}) => 'Передать обращение ${name}? После передачи вы больше не ведёте его.';
	@override String get transferConfirmTitle => 'Подтвердить передачу';
	@override String get transferConflict => 'Состояние обращения изменилось. Обновите, проверьте и подтвердите заново.';
	@override String get transferEmpty => 'Нет операторов поддержки вашей организации для передачи';
	@override String get transferFailed => 'Не удалось передать, попробуйте позже';
	@override String get transferSuccess => 'Передано';
	@override String get transferTitle => 'Передать оператору организации';
	@override String get transferredAway => 'Обращение передано другому оператору и доступно вам только для чтения';
	@override String unreadBadgeLabel({required Object n}) => 'Непрочитанных: ${n}';
	@override String get visitorLabel => 'Клиент';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} д ${h} ч';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} ч ${m} мин';
	@override String get waitingJustNow => 'только что';
	@override String waitingMinutes({required Object n}) => '${n} мин';
	@override String get waitingRatingTitle => 'Обращение закрыто, ждём оценку клиента';
	@override late final _Translations$customerService$governance$ru_RU governance = _Translations$customerService$governance$ru_RU._(_root);
}

// Path: discovery
class _Translations$discovery$ru_RU extends Translations$discovery$zh_CN {
	_Translations$discovery$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => 'Найти людей рядом';
	@override String get moment => 'Моменты';
	@override String get nearbyPeopleExplain => 'Пользователи рядом могут просматривать ваш профиль и отправлять вам сообщения. Это может помочь вам найти новых друзей, но также может привлечь чрезмерное внимание. Вы можете в любое время прекратить публикацию вашего профиля.\nВаш номер телефона будет скрыт.';
	@override String get peopleNearby => 'Люди рядом';
	@override String get scanResult => 'Результат сканирования';
	@override String get myChannels => 'Мои каналы';
	@override String get otherUsersCanFindMe => 'Другие пользователи могут найти меня через поиск';
	@override String get momentsDenyUidsLabel => 'Скрыть от UID (через запятую)';
	@override String get moments => 'Моменты';
	@override String get momentsWriteComment => 'Написать комментарий...';
	@override String get momentsVisibility => 'Видимость';
	@override String get momentsVisibilityPublic => 'Все';
	@override String get momentsVisibilityPartial => 'Некоторые';
	@override String get momentsVisibilityExclude => 'Скрыть от...';
	@override String get momentsDraftRestored => 'Восстановлен черновик';
	@override String get momentsFeedStale => 'Сетевая ошибка, показан кэш';
	@override String get momentActionLike => 'Нравится';
	@override String get momentActionCancelLike => 'Убрать лайк';
	@override String get momentActionComment => 'Комментарий';
	@override String get momentActionDelete => 'Удалить';
	@override String get momentActionReport => 'Пожаловаться';
	@override String get momentActionCancel => 'Отмена';
	@override String momentLikedBy({required Object names}) => '${names} оценили это';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} и еще ${count} оценили это';
	@override String momentLikesCountOnly({required Object count}) => '${count} человек оценили это';
	@override String get momentContentPlaceholder => 'О чём вы думаете...';
	@override String get momentShowFull => 'Показать полностью';
	@override String get momentCollapse => 'Свернуть';
	@override String get momentsDraftKeepTitle => 'Сохранить черновик?';
	@override String get momentsDraftKeepMessage => 'Сможете продолжить в следующий раз';
	@override String get momentsDraftDiscard => 'Не сохранять';
	@override String get momentsDraftKeep => 'Сохранить';
	@override String get openChannel => 'Открыть канал';
	@override String get paidChannelLocked => 'Содержимое платного канала заблокировано';
	@override String get webQRScanned => 'Отсканировано';
	@override String get momentActionMore => 'Другие действия';
	@override String momentAtCount({required Object count}) => '${count} чел.';
	@override String momentAtReminded({required Object name}) => 'Напоминание: ${name}';
	@override String momentAtRemindedMore({required Object name, required Object count}) => 'Напоминание: ${name} и ещё ${count} чел.';
	@override String get momentAtWho => 'Кого напомнить?';
	@override String get momentLocation => 'Местоположение';
	@override String get momentLocationNone => 'Не показывать местоположение';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$ru_RU extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Объявления компании';
	@override String get nextPage => 'Следующая страница';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$ru_RU extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Корпоративное приложение';
	@override String get badgeAppDelegated => 'Отправлено приложением';
	@override String get badgeHumanDelegated => 'Человек через приложение';
	@override String get badgeSystemSent => 'Системное уведомление';
	@override String get originTitle => 'Происхождение сообщения';
	@override String get originSenderApplication => 'Отправлено приложением (Application)';
	@override String get originSenderHuman => 'Отправлено от имени человека (Human sender)';
	@override String get originSenderSystem => 'Отправлено системой (System)';
	@override String originApplicationId({required Object id}) => 'Исходное приложение ${id}';
	@override String originSystemId({required Object id}) => 'Система-источник ${id}';
	@override String get originHosted => 'Размещено предприятием (не личный чат)';
	@override String get originLabelSender => 'Источник отправителя';
	@override String get originLabelEncryption => 'Шифрование';
	@override String get originNonE2ee => 'Без сквозного шифрования';
	@override String get originE2ee => 'Сквозное шифрование (человек напрямую)';
	@override String get originMismatchTitle => 'Противоречивое происхождение';
	@override String get originMismatchHint => 'Сообщение одновременно содержит корпоративное происхождение и полезную нагрузку со сквозным шифрованием. Оно показывается как нешифрованное корпоративное сообщение, а не как зашифрованное сообщение, отправленное человеком напрямую.';
	@override String get originUnrecognized => 'Метка происхождения не распознана; показано как нешифрованное';
	@override String get actionDetails => 'Подробности';
	@override String get cardLinkBadge => 'Карточка ссылки';
	@override String get cardLinkOpen => 'Открыть ссылку';
	@override String get cardActionBadge => 'Карточка действия';
	@override String get cardActionOpen => 'Выполнить действие';
	@override String get cardActionUnavailable => 'Действие пока недоступно';
	@override String get cardPayloadInvalid => 'Содержимое карточки недоступно';
	@override String get groupTitle => 'Корпоративная группа';
	@override String get groupArchivedBadge => 'В архиве';
	@override String get groupActionArchive => 'Архивировать';
	@override String get groupArchiveTitle => 'Архивировать корпоративную группу';
	@override String get groupArchiveHint => 'Архивирование необратимо: группа становится невидимой для всех корпоративных API и не может быть восстановлена.';
	@override String get groupActionRename => 'Переименовать группу';
	@override String get groupRenameHint => 'Новое название группы';
	@override String get groupMembersTitle => 'Участники и роли';
	@override String get groupRoleMember => 'Участник';
	@override String get groupRoleGuest => 'Гость';
	@override String get groupRoleAdmin => 'Администратор';
	@override String get groupRoleOwner => 'Владелец';
	@override String get groupRoleViceOwner => 'Заместитель владельца';
	@override String get groupRoleOwnerLocked => 'Роль владельца нельзя изменить и нельзя назначить приложением';
	@override String get groupOverLimit => 'Число участников превышает лимит страницы; загрузка остановлена';
	@override String get groupEmpty => 'Корпоративных групп нет';
	@override String get directoryTitle => 'Поиск участников';
	@override String get directoryHint => 'Поиск по имени или табельному номеру';
	@override String get directoryEmpty => 'Подходящих участников нет';
	@override String get directoryBounded => 'Ограниченный справочник: только постранично, без полного экспорта';
	@override String get directoryLoadMore => 'Загрузить ещё';
	@override String get directoryEnd => 'Конец списка';
	@override String get retentionTitle => 'Хранение вложений';
	@override String retentionUntil({required Object time}) => 'Хранится до ${time}';
	@override String get holdNone => 'Без блокировки';
	@override String get holdHeld => 'Заблокировано';
	@override String holdReason({required Object reason}) => 'Причина блокировки: ${reason}';
	@override String get purgeLive => 'Не удалено';
	@override String get purgePurged => 'Удалено';
	@override String get retentionNoDelete => 'Записи управления нельзя удалить';
	@override String get retentionExtendOnly => 'Срок хранения можно только продлить, сократить нельзя';
	@override String get purgeBlockedHold => 'Действует блокировка; удаление невозможно';
	@override String get purgeBlockedRetention => 'Срок хранения не истёк; удаление невозможно';
	@override String get purgeBlockedPurged => 'Уже удалено; откат невозможен';
	@override String get actionRetry => 'Повторить';
	@override String get actionSignIn => 'Войти заново';
	@override String get error400Title => 'Запрос отклонён';
	@override String get error400Hint => 'Отправленное содержимое недопустимо. Проверьте и повторите.';
	@override String get error401Title => 'Сессия истекла';
	@override String get error401Hint => 'Войдите заново и повторите попытку.';
	@override String get error403Title => 'Приложение отключено';
	@override String get error403Hint => 'Это приложение или его организация отключены. Обратитесь к администратору.';
	@override String get error403ScopeTitle => 'Недостаточные права';
	@override String get error403ScopeHint => 'Текущим учётным данным не выдан требуемый объём прав для этой операции.';
	@override String get error403BoundaryTitle => 'Вне границы предприятия';
	@override String get error403BoundaryHint => 'Этот ресурс не принадлежит предприятию или рабочему пространству текущего приложения.';
	@override String get error404Title => 'Ресурс не найден';
	@override String get error404Hint => 'Ресурс не существует или находится вне доступной области предприятия.';
	@override String get error409Title => 'Конфликт операции';
	@override String get error409Hint => 'Повторная отправка или состояние изменилось. Обновите и повторите.';
	@override String get error422IdentityTitle => 'Идентичность не сопоставлена';
	@override String get error422IdentityHint => 'У этого участника ещё не привязана внешняя корпоративная идентичность. Сначала привяжите её.';
	@override String get error429Title => 'Слишком много запросов';
	@override String get error429Hint => 'Достигнут лимит частоты корпоративного API. Повторите позже.';
	@override String get error500Title => 'Внутренняя ошибка сервиса';
	@override String get error500Hint => 'Сервис временно недоступен. Повторите позже.';
	@override String get error503Title => 'Сервис недоступен';
	@override String get error503Hint => 'Корпоративный шлюз безопасности закрыт. Повторите позже.';
	@override String get errorUnboundTitle => 'В этой сборке корпоративный канал не подключён';
	@override String get errorUnboundHint => 'Корпоративным API управления нужны учётные данные Root системного уровня, которые никогда не встраиваются в клиент. Попросите владельца развёртывания подключить канал.';
	@override String get errorNetworkTitle => 'Сеть недоступна';
	@override String get errorNetworkHint => 'Проверьте подключение и повторите.';
	@override String get errorUnknownTitle => 'Неизвестный результат';
	@override String get errorUnknownHint => 'Сервис вернул нераспознанный результат. Повторите позже.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$ru_RU extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => 'Подключение к корпоративному рабочему пространству…';
	@override String get statusErrorTitle => 'Не удалось загрузить OA';
	@override String get statusErrorHint => 'Сетевая ошибка или сервис временно недоступен. Повторите попытку позже.';
	@override String get statusExpiredTitle => 'Вход истёк';
	@override String get statusExpiredHint => 'Код единого входа OA истёк или уже был использован. Войдите снова.';
	@override String get statusLoggedOutTitle => 'Вы вышли из OA';
	@override String get statusLoggedOutHint => 'Сеанс OA завершён. Требуется повторный единый вход.';
	@override String get statusMismatchTitle => 'Переход за пределы корпоративного OA заблокирован';
	@override String get statusMismatchHint => 'Обнаружен переход на неавторизованный адрес. Загрузка остановлена для защиты вашей учётной записи.';
	@override String statusMismatchBlockedHost({required Object host}) => 'Заблокировано: ${host}';
	@override String get statusOa401Title => 'Сеанс OA не авторизован';
	@override String get statusOa401Hint => 'Сервис OA вернул «не авторизовано». Войдите снова.';
	@override String get actionRetry => 'Повторить';
	@override String get actionRestartSso => 'Войти снова';
	@override String get webviewSlotHint => 'Контейнер страницы OA (интеграция в W3)';
	@override String get badgeDelegated => 'Через OA';
	@override String get markerNoE2ee => 'Корпоративное хранение · без сквозного шифрования';
	@override String senderVia({required Object origin}) => 'отправлено через ${origin}';
	@override String get ssoIssuing => 'Запрос кода единого входа…';
	@override String ssoCountdown({required Object seconds}) => 'Код действует ${seconds} сек. Войдите как можно скорее.';
	@override String get workbenchTitle => 'Рабочая панель';
	@override String get inboundTitle => 'Вход с учётной записью OA';
	@override String get startInbound => 'Подтвердить личность через OA';
	@override String get accountChoice => 'Свяжите существующую учётную запись IMBoy или явно создайте новую.';
	@override String get confirmLink => 'Подтвердить привязку текущей учётной записи';
	@override String get useExistingAccount => 'Войти в существующую учётную запись IMBoy';
	@override String get confirmCreate => 'Подтвердить создание учётной записи IMBoy';
	@override String get apps => 'Приложения';
	@override String get ssoInboundTitle => 'Вход через сторонний аккаунт';
	@override String get ssoStartInbound => 'Войти с корпоративной учётной записью';
}

// Path: error
class _Translations$error$ru_RU extends Translations$error$zh_CN {
	_Translations$error$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'Требуется перезапуск приложения';
	@override String get pleaseCheckNetwork => 'Пожалуйста, проверьте настройки сети.';
	@override String get networkTroubleshootingStep1 => '1. Включите Wi-Fi в настройках телефона';
	@override String get networkTroubleshootingStep2 => '2. Включите мобильные данные';
	@override String get networkTroubleshootingStep3 => '3. Проверьте интернет или обратитесь к оператору';
	@override String get suggestCheckNetwork => 'Рекомендуется проверить настройки сети.';
	@override String get e2eeErrTimeout => 'Превышено время шифрования, проверьте сеть и попробуйте ещё раз';
	@override String get e2eeErrNetwork => 'Сетевая ошибка, шифрование не выполнено, сообщение не отправлено';
	@override String get e2eeErrPolicyNotReady => 'Политика сквозного шифрования ещё не готова, повторите попытку позже';
	@override String get liveRoomTitleRequired => 'Введите название';
}

// Path: group
class _Translations$group$ru_RU extends Translations$group$zh_CN {
	_Translations$group$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => 'Войти в одну группу с друзьями рядом';
	@override String get enterTheGroup => 'Войти в эту группу';
	@override String get groupAlias => 'Мой никнейм в этой группе';
	@override String get groupAlbum => 'Альбом группы';
	@override String get groupDissolve => 'Роспуск группы';
	@override String get groupLeave => 'Покинуть группу';
	@override String get groupMembers => 'Участники группы';
	@override String get groupName => 'Название группы';
	@override String get mutualGroupsWithHer => 'Общие группы';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'Гость';
	@override String get setAdmin => 'Назначить администратором';
	@override String get selectGroup => 'Выбрать групповой чат';
	@override String get sureToDissolveGroup => 'Распустить эту группу?';
	@override String get sureToLeaveGroup => 'Покинуть эту группу?';
	@override String get groupAlbumNameHint => 'Введите название альбома';
	@override String get groupAlbumRenameTitle => 'Переименовать альбом';
	@override String get groupAlbumRenamed => 'Альбом переименован';
	@override String get groupAlbumUnnamed => 'Альбом без названия';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} фото';
	@override String get groupAlbumPhotoIdMissing => 'ID фото отсутствует, нельзя открыть детали';
	@override String get groupAlbumPhotoListTitle => 'Фото альбома';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => 'Выбрано: ${count}';
	@override String get groupAlbumPhotoEmpty => 'Нет фото';
	@override String get groupAlbumPhotoUrlMissing => 'Адрес фото отсутствует, не удаётся открыть';
	@override String get groupAlbumPhotoUrlInvalid => 'Недействительный адрес фото';
	@override String get groupAlbumPhotoDetailTitle => 'Информация о фото';
	@override String get groupAlbumPhotoSetCover => 'Сделать обложкой';
	@override String get groupAlbumPhotoPrev => 'Назад';
	@override String get groupAlbumPhotoLikeCount => 'Лайки';
	@override String get groupAlbumPhotoCommentCount => 'Комментарии';
	@override String get groupAlbumPhotoMyLike => 'Мой лайк';
	@override String get groupAlbumPhotoIdLabel => 'ID фото';
	@override String get e2eeKeyManagement => 'Управление ключами E2EE';
	@override String get e2eeKeyManagementSubtitle => 'Резервное копирование, восстановление и управление ключами сквозного шифрования';
	@override String get e2eeTitle => 'Сквозное шифрование';
	@override String get e2eeEnableConfirm => 'После включения сообщения группы будут защищены сквозным шифрованием и доступны только на устройствах участников. Это действие необратимо. Включить?';
	@override String get enterGroupChat => 'Войти в групповой чат';
	@override String get groupCreated => 'Групповой чат создан';
	@override String get groupCreatedSuccess => 'Групповой чат создан. Заполните информацию о группе или сразу войдите в чат';
	@override String get groupInfo => 'Информация о группе';
	@override String get groupMemberRoleLabel => 'Участник';
	@override String get moreActions => 'Другие действия';
	@override String noMemberWithRole({required Object roleName}) => 'Пока нет: ${roleName}';
	@override String get perfectionGroupInfo => 'Заполнить информацию о группе';
	@override String get touchContactAddMember => 'Нажмите на контакт, чтобы добавить участника в группу';
	@override String get transferAndLeave => 'Передать и выйти';
	@override String get sureToTransferAndLeave => 'Вы передадите права владельца и покинете группу. Продолжить?';
	@override String get transferredButLeaveFailed => 'Владелец передан, но выход не удался. Повторите попытку';
	@override String get noEligibleSuccessor => 'Нет участников для передачи';
	@override String get searchLoadedMembers => 'Поиск только среди загруженных участников';
}

// Path: groupCategory
class _Translations$groupCategory$ru_RU extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Папки групп';
	@override String get createCategory => 'Создать папку';
	@override String get categoryName => 'Название папки';
	@override String get noCategory => 'Нет папок';
	@override String get deleteCategory => 'Удалить папку';
	@override String get deleteCategoryConfirm => 'Удалить эту папку? Группы не будут удалены.';
	@override String get categoryDeleted => 'Папка удалена';
	@override String get renameCategory => 'Переименовать папку';
	@override String get categoryRenamed => 'Папка переименована';
	@override String get renameFailed => 'Не удалось переименовать, попробуйте ещё раз';
	@override String get deleteFailed => 'Не удалось удалить, попробуйте ещё раз';
	@override String get categoryDetailTip => 'Группы в этой папке можно переносить через «В папку» в списке групп';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$ru_RU extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Обзор групп';
	@override String get searchHint => 'Поиск публичных групп';
	@override String get allCategories => 'Все';
	@override String get sortPopular => 'Популярные';
	@override String get sortNewest => 'Сначала новые';
	@override String get emptyTitle => 'Публичных групп пока нет, загляните позже';
	@override String get searchEmpty => 'Нет подходящих публичных групп';
}

// Path: groupList
class _Translations$groupList$ru_RU extends Translations$groupList$zh_CN {
	_Translations$groupList$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'Все';
	@override String get attrOwner => 'Мои';
	@override String get attrManager => 'Управляю';
	@override String get attrJoin => 'Участвую';
	@override String get refresh => 'Обновить';
}

// Path: groupSchedule
class _Translations$groupSchedule$ru_RU extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'События группы';
	@override String get createSchedule => 'Создать событие';
	@override String get scheduleTitle => 'Название';
	@override String get selectDate => 'Выбрать дату';
	@override String get selectTime => 'Выбрать время';
	@override String get location => 'Место';
	@override String get noSchedule => 'Нет событий';
	@override String get startTime => 'Начало';
	@override String get endTime => 'Конец';
	@override String get participants => 'Участники';
	@override String get statusCancelled => 'Отменено';
	@override String get statusInProgress => 'Идёт';
	@override String get statusNotStarted => 'Не начато';
	@override String get statusEnded => 'Завершено';
	@override String get cancelSuccess => 'Событие отменено';
	@override String get cancelFailed => 'Не удалось отменить, попробуйте позже';
	@override String get confirmAttend => 'Подтвердить участие';
	@override String get declineAttend => 'Не приду';
	@override String get cancelSchedule => 'Отменить событие';
	@override String get scheduleIdMissing => 'ID события отсутствует, нельзя открыть детали';
	@override String get untitledSchedule => 'Событие без названия';
	@override String get cardViewAndAttend => 'Подробности и подтверждение';
	@override String allParticipants({required Object count}) => 'Все участники (${count})';
	@override String attendSummary({required Object attending, required Object total}) => 'Участвуют ${attending}/${total}';
	@override String get cardViewDetail => 'Подробнее';
	@override String get collapseParticipants => 'Свернуть';
	@override String duration({required Object minutes}) => 'Около ${minutes} мин';
	@override String get hintToday => 'сегодня';
	@override String get hintTomorrow => 'завтра';
	@override String get organizer => 'Организатор';
	@override String get participantAttending => 'Участвует';
	@override String get participantDeclined => 'Отклонил';
	@override String get participantPending => 'Ожидает ответа';
	@override String remindBefore({required Object minutes}) => 'Напомнить за ${minutes} мин';
	@override String get sectionLater => 'Позже';
	@override String get sectionThisWeek => 'На этой неделе';
	@override String get sectionToday => 'Сегодня';
	@override String startsHint({required Object hint, required Object time}) => 'Начало ${hint} в ${time}';
}

// Path: groupTag
class _Translations$groupTag$ru_RU extends Translations$groupTag$zh_CN {
	_Translations$groupTag$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Метки групп';
	@override String get addTag => 'Добавить метку';
	@override String get tagName => 'Название метки';
	@override String get noTag => 'Нет меток';
	@override String get removeTitle => 'Удалить метку';
	@override String get removeConfirm => 'Удалить эту метку?';
}

// Path: groupTask
class _Translations$groupTask$ru_RU extends Translations$groupTask$zh_CN {
	_Translations$groupTask$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Задачи';
	@override String get createTask => 'Создать задачу';
	@override String get editTask => 'Редактировать задачу';
	@override String get taskTitle => 'Название задачи';
	@override String get taskDescription => 'Описание задачи';
	@override String get deadline => 'Срок';
	@override String get noDeadline => 'Без срока';
	@override String get noTask => 'Нет задач';
	@override String get all => 'Все';
	@override String get pending => 'В работе';
	@override String get completed => 'Завершено';
	@override String get taskSubmitted => 'Задача отправлена';
	@override String get submitTask => 'Отправить задачу';
	@override String get overdue => 'Просрочено';
	@override String daysLeft({required Object days}) => 'Срок через ${days} дн.';
	@override String hoursLeft({required Object hours}) => 'Срок через ${hours} ч';
	@override String get dueSoon => 'Скоро срок';
	@override String get submitFailed => 'Не удалось отправить, попробуйте позже';
	@override String get pendingReview => 'На проверке';
	@override String get taskIdMissing => 'ID задачи отсутствует, нельзя открыть детали';
	@override String get taskIdMissingSubmit => 'ID задачи отсутствует, нельзя отправить';
	@override String publishedAt({required Object time}) => 'Опубликовано ${time}';
	@override String completedAt({required Object time}) => 'Завершено ${time}';
}

// Path: groupVote
class _Translations$groupVote$ru_RU extends Translations$groupVote$zh_CN {
	_Translations$groupVote$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Опросы группы';
	@override String get createVote => 'Создать опрос';
	@override String get voteTitle => 'Вопрос опроса';
	@override String get noVote => 'Нет опросов';
	@override String get voteEnded => 'Опрос завершён';
	@override String totalVotes({required Object count}) => 'Всего ${count} голосов';
	@override String get voteSuccess => 'Голос принят';
	@override String get cancelVoteSuccess => 'Голос отменён';
	@override String get eachOptionPerLine => 'По одному варианту на строку';
	@override String get statusInProgress => 'Идёт';
	@override String get updateVote => 'Изменить опрос';
	@override String get cancelMyVote => 'Отменить мой голос';
	@override String get voteIdMissing => 'ID опроса отсутствует, нельзя открыть детали';
	@override String participantCount({required Object count}) => 'Участников: ${count}';
	@override String get singleChoice => 'Один вариант';
	@override String get multipleChoice => 'Несколько вариантов';
	@override String get endVote => 'Завершить голосование';
	@override String get alreadyVoted => 'Проголосовано';
	@override String selectedCount({required Object count}) => 'Выбрано: ${count}';
	@override String voteCount({required Object count}) => '${count} голосов';
}

// Path: main
class _Translations$main$ru_RU extends Translations$main$zh_CN {
	_Translations$main$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => 'Общие активы';
	@override String get album => 'Фото';
	@override String get appSize => 'Размер приложения';
	@override String get arSa => 'Арабский (Саудовская Аравия)';
	@override String get audio => 'Аудио';
	@override String get barcodeFound => 'Штрих-код найден!';
	@override String get botQianFan => 'Робот Qianfan';
	@override String get liveRoomWhipLabel => 'Адрес трансляции WHIP';
	@override String get liveRoomWhepLabel => 'Адрес приёма WHEP';
	@override String get cache => 'Кэш';
	@override String get camera => 'Камера';
	@override String changeParam({required Object param}) => 'Изменить ${param}';
	@override String get chooseFromAlbum => 'Выбрать из альбома';
	@override String get clean => 'Очистить';
	@override String codeSentToParam({required Object param}) => 'Код подтверждения отправлен на ${param}';
	@override String get collected => 'Сохранено';
	@override String get completed => 'Завершено';
	@override String get copied => 'Скопировано';
	@override String get darkModel => 'Тёмная тема';
	@override String get deDd => 'Немецкий (Германия)';
	@override String get disable => 'Отключено';
	@override String get enUs => 'Английский (США)';
	@override String get enable => 'Включено';
	@override String get expired => 'Истёк';
	@override String get e2eeCollectRotating => 'Идёт ротация ключей, повторите попытку позже';
	@override String get e2eeCollectUnsupported => 'Сервер пока не поддерживает сквозное шифрование избранного, обновите сервер';
	@override String get favorites => 'Избранное';
	@override String get female => 'Женский';
	@override String get followSystem => 'Следовать системе';
	@override String get frFr => 'Французский (Франция)';
	@override String get from => 'От';
	@override String get good => 'Отлично';
	@override String get hangup => 'Завершить';
	@override String get iAm => 'Я';
	@override String get itIt => 'Итальянский (Италия)';
	@override String get jaJp => 'Японский (Япония)';
	@override String get keepSecret => 'Конфиденциально';
	@override String get lastActiveTime => 'Последняя активность';
	@override String get lastSeenHide => 'Скрыть онлайн-статус';
	@override String get lastSeenNever => 'Никогда в сети';
	@override String lastSeenWeeksAgo({required Object param}) => '${param} недель назад';
	@override String lastSeenExactTime({required Object param}) => 'Последний раз в сети ${param}';
	@override String get licenseAgreement => '«Лицензионное соглашение и условия обслуживания»';
	@override String get loudspeaker => 'Динамик';
	@override String get makeYourselfInvisible => 'Сделать себя невидимым';
	@override String get makeYourselfVisible => 'Сделать себя видимым';
	@override String get male => 'Мужской';
	@override String get manage => 'Управление';
	@override String get markStar => 'Избранное';
	@override String get multiSelect => 'Множественный выбор';
	@override String get myFavorites => 'Моё избранное';
	@override String get myLive => 'Моя трансляция';
	@override String get name => 'Имя';
	@override String numUnit({required Object param}) => '${param} шт.';
	@override String get openInBrowser => 'Открыть в браузере';
	@override String get or => 'Или';
	@override String get otherParty => 'Собеседник';
	@override String get packageSize => 'Размер пакета';
	@override String get peerHasHungUp => 'Собеседник завершил вызов';
	@override String get play => 'Воспроизвести';
	@override String pleaseInputParam({required Object param}) => 'Введите ${param}';
	@override String get pleaseSelect => 'Выберите';
	@override String get quote => 'Цитата';
	@override String get recentlyUsed => 'Недавно использованные';
	@override String get releaseEnd => 'Отпустите для завершения';
	@override String get memberDetail => 'Сведения об участнике';
	@override String get replied => 'Ответлено';
	@override String get ringing => 'Звонок...';
	@override String get ruRu => 'Русский (Россия)';
	@override String selectedCount({required Object count}) => 'Выбрано (${count})';
	@override String get selected => 'Выбрано';
	@override String get sent => 'Отправлено';
	@override String get sentByMe => 'Отправлено мной';
	@override String setParam({required Object param}) => 'Установить ${param}';
	@override String get setting => 'Настройки';
	@override String get siginQ => 'Уже есть аккаунт?';
	@override String get source => 'Источник';
	@override String get speakingTooShort => 'Слишком короткое голосовое сообщение';
	@override String get speed => 'Скорость';
	@override String get stillNeeded => 'Ещё нужно';
	@override String get storageSpace => 'Память';
	@override String get text => 'Текст';
	@override String get thisWeek => 'На этой неделе';
	@override String get titleMine => 'Мой';
	@override String get tooBad => 'Очень плохо';
	@override String get tryAgainQ => 'Попробовать снова?';
	@override String get type => 'Тип';
	@override String get unanswered => 'Нет ответа';
	@override String get unnamed => 'Без имени';
	@override String get usedSpace => 'Использованное место';
	@override String get you => 'Вы';
	@override String get zhCn => 'Упрощённый китайский';
	@override String get zhHant => 'Традиционный китайский';
	@override String get bound => 'Привязано';
	@override String get correct => 'Верно';
	@override String get pendingInput => 'Ожидание ввода';
	@override String get lengthCheck => 'Проверка длины';
	@override String get bugReport => 'Сообщить об ошибке';
	@override String get deleting => 'Удаление...';
	@override String get publish => 'Опубликовать';
	@override String get privacyPolicy => 'Политика конфиденциальности';
	@override String get termsOfService => 'Условия использования';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'По умолчанию системы';
	@override String get gradientBlue => 'Градиент синий';
	@override String get gradientPurple => 'Градиент фиолетовый';
	@override String get copiedToClipboard => 'Скопировано в буфер обмена';
	@override String get destroyTime => 'Время уничтожения';
	@override String get previewEffect => 'Эффект предварительного просмотра';
	@override String get thisIsTitleText => 'Это текст заголовка';
	@override String get thisIsAuxiliaryText => 'Это вспомогательный текст';
	@override String get toBeCompleted => 'Требуется завершение';
	@override String get availableCount => 'Доступно';
	@override String get mostUsed => 'Наиболее используемые';
	@override String get school => 'Школа';
	@override String get hobbiesAndInterests => 'Хобби и интересы';
	@override String get interests => 'Интересы';
	@override String get selectFromAlbum => 'Выбрать из альбома';
	@override String get volumeUp => 'Увеличить громкость';
	@override String get volumeDown => 'Уменьшить громкость';
	@override String fastRewind({required Object seconds}) => 'Быстрая перемотка назад ${seconds} сек';
	@override String get pleaseTryAgain => 'Пожалуйста, попробуйте снова';
	@override String get secret => 'Конфиденциально';
	@override String get takePhoto => 'Сделать фото';
	@override String get deletingInProgressPleaseWait => 'Удаление в процессе, пожалуйста, подождите...';
	@override String get collecting => 'Сохранение...';
	@override String get user => 'Пользователь';
	@override String get recommended => 'Рекомендуется';
	@override String get larger => 'Больше';
	@override String get fillIn => 'Заполнить';
	@override String get msgProtectedByComplianceKey => 'Сообщения защищены ключом соответствия';
	@override String inviterLabel({required Object uid}) => 'Пригласивший: ${uid}';
	@override String inviteeLabel({required Object uid}) => 'Приглашённый: ${uid}';
	@override String get mySentTab => 'Отправленные';
	@override String get reject => 'Отклонить';
	@override String get myOrders => 'Мои заказы';
	@override String get purchaseUnlockHint => 'После покупки откроется история сообщений канала и новые публикации.';
	@override String get payingDots => 'Оплата...';
	@override String get purchaseAndUnlock => 'Купить и открыть';
	@override String get orderDetail => 'Детали заказа';
	@override String orderAmountLabel({required Object currency, required Object amount}) => 'Сумма: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => 'Цена: ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'Управление ключами сквозного шифрования';
	@override String get e2eeRecoveryMethods => 'Способы восстановления ключа';
	@override String get e2eeDangerousOps => 'Опасные действия';
	@override String get e2eeKeyIdLabel => 'ID ключа';
	@override String get e2eeWarnIrreversible => '• Это действие необратимо';
	@override String get e2eeWarnNeedRestoreOrNew => '• Нужно восстановить из копии или создать новый ключ';
	@override String get gotIt => 'Понятно';
	@override String get webQRLoggingIn => 'Вход...';
	@override String get webQRExpired => 'Срок действия QR-кода истёк';
	@override String get webQRRefresh => 'Обновить QR-код';
	@override String get webSwitchToQR => 'Войти по QR-коду';
	@override String get e2eeErrDefault => 'Ошибка сквозного шифрования, сообщение не отправлено';
	@override String get e2eeErrPeerDeviceNotReady => 'Настройка безопасности не завершена на устройствах некоторых участников, сообщение не отправлено; повторите попытку позже';
	@override String get liveRoomTitleLabel => 'Название трансляции';
	@override String get liveRoomTitleHint => 'Введите название трансляции';
	@override String get lightModel => 'Светлая тема';
	@override String get complianceKeyInfoAlgorithm => 'Алгоритм';
	@override String get complianceKeyInfoChangedWarning => '⚠️ Комплаенс-ключ сервера не совпадает с локально зафиксированным! Если это не намеренная ротация администратора, немедленно свяжитесь с администратором и прекратите отправку зашифрованных сообщений.';
	@override String get complianceKeyInfoFetchedAt => 'Время получения';
	@override String get complianceKeyInfoFingerprint => 'Отпечаток открытого ключа';
	@override String get complianceKeyInfoHint => 'Ключ комплаенс-аудита используется для двойного шифрования в режиме compliance_e2ee. Если отпечаток выше не совпадает с опубликованным администратором, сервер мог быть подменён.';
	@override String get complianceKeyInfoKeyId => 'ID ключа';
	@override String get complianceKeyInfoLocalPin => 'Локальная фиксация (TOFU)';
	@override String get complianceKeyInfoPinnedAt => 'Время фиксации';
	@override String get complianceKeyInfoPinnedNone => 'Ещё не зафиксирован (зафиксируется автоматически при следующем получении)';
	@override String get complianceKeyInfoRefreshFailed => 'Не удалось получить. Проверьте сеть и повторите';
	@override String get complianceKeyInfoServerKey => 'Открытый ключ сервера';
	@override String get complianceKeyInfoTitle => 'Ключ комплаенс-аудита';
	@override String get e2eeErrComplianceChanged => 'Ключ комплаенс-аудита изменён, сообщение не отправлено. Подтвердите ротацию и повторите';
	@override String get e2eeErrComplianceUnavailable => 'Комплаенс-ключ временно недоступен, сообщение не отправлено. Повторите позже';
	@override String get e2eeErrComplianceExpired => 'Срок действия комплаенс-ключа истёк, обратитесь к администратору';
	@override String get complianceKeyRotationConfirmed => 'Ротация ключа соответствия подтверждена, сообщение можно отправить повторно';
	@override String get complianceKeyRotationNoPending => 'Нет ожидающих подтверждения изменений ключа';
	@override String get e2eeErrDeviceNotReady => 'Безопасная инициализация этого устройства не завершена. Выйдите, войдите заново и повторите';
	@override String get e2eeErrProtocolMismatch => 'Ненормальная конфигурация протокола шифрования. Обновите приложение и повторите';
	@override String get e2eeErrPeerSuiteUnsupported => 'Устройство собеседника не поддерживает требуемый набор шифрования, сообщение не отправлено. Попросите собеседника обновить приложение и повторите попытку';
	@override String get e2eeErrSessionExportFailed => 'Не удалось создать сеансовый ключ группы. Повторите позже';
	@override String get safetyNumberCopied => 'Скопировано';
	@override String get safetyNumberCopy => 'Копировать';
	@override String get safetyNumberHint => 'Сравните код безопасности с собеседником лично или по телефону. Если коды совпадают, ваша связь не прослушивается посредником; если нет — немедленно прекратите разговор и проверьте личность собеседника другим способом. Статус проверки хранится только на этом устройстве.';
	@override String get safetyNumberMarkVerified => 'Отметить как проверенного';
	@override String get safetyNumberMarkedVerified => 'Отмечено как проверенное';
	@override String get safetyNumberNoDevices => 'У собеседника не включено сквозное шифрование';
	@override String get safetyNumberPeerDevice => 'Устройство собеседника';
	@override String get safetyNumberReportRejected => 'Сервер отклонил событие проверки (подпись/срок не совпадают), статус не изменён';
	@override String get safetyNumberReportUnavailable => 'Не удалось получить информацию об устройстве, не отправлено';
	@override String get safetyNumberVerified => '✓ Проверено';
	@override String get safetyNumberNotVerified => 'Не проверено';
	@override String safetyNumberDeviceCount({required Object count}) => 'Устройств: ${count}';
	@override String get safetyNumberReporting => 'Отправка результата проверки...';
	@override String get safetyNumberTitle => 'Проверка кода безопасности';
	@override String get safetyNumberVerifyFailed => 'Не удалось получить код безопасности. Повторите позже';
	@override String get complianceKeyNotConfigured => 'Для этого развёртывания не настроен ключ комплаенс-аудита';
	@override String get mineContent => 'Мои материалы';
	@override String get mineCommonEntries => 'Быстрый доступ';
	@override String get mineManagementSupport => 'Управление и поддержка';
	@override String get mineSettingsSupport => 'Настройки и поддержка';
	@override String get mineStorageUsage => 'Управление памятью';
}

// Path: mention
class _Translations$mention$ru_RU extends Translations$mention$zh_CN {
	_Translations$mention$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => 'Все';
	@override String get mentionAllHint => 'Уведомить всех участников группы';
	@override String get noMatchedMember => 'Нет подходящих участников';
	@override String get title => '@Упоминания';
	@override String get noMention => 'Нет упоминаний';
	@override String get allRead => 'Всё прочитано';
	@override String get mentionAllDenied => 'Только администратор может использовать @все';
	@override String get navInfoMissing => 'Нет данных о позиции сообщения, переход невозможен';
	@override String get pickButtonTooltip => 'Упомянуть участника';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$ru_RU extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get confirm => 'ОК';
	@override String confirmWithCount({required Object count}) => 'ОК(${count})';
	@override String selectedCount({required Object count}) => 'Выбрано: ${count}';
	@override String get emptyFriends => 'Нет друзей';
	@override String get tagLoadFailed => 'Не удалось загрузить метки';
	@override String get searchHint => 'Поиск друзей';
}

// Path: momentNotify
class _Translations$momentNotify$ru_RU extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Взаимодействия';
	@override String get emptyTitle => 'Нет новых уведомлений';
	@override String get emptyHint => 'Здесь появятся лайки и комментарии друзей к вашим Моментам';
	@override String get actionLike => 'оценил(а) ваш Момент';
	@override String get actionComment => 'оставил(а) комментарий';
	@override String get markAllRead => 'Прочитать все';
	@override String get clearAll => 'Очистить всё';
	@override String get clearConfirmTitle => 'Очистить все уведомления?';
	@override String get clearConfirmMessage => 'Это действие нельзя отменить';
	@override String get confirm => 'ОК';
	@override String get cancel => 'Отмена';
	@override String get delete => 'Удалить';
	@override String get loadFailed => 'Не удалось загрузить, попробуйте позже';
}

// Path: organization
class _Translations$organization$ru_RU extends Translations$organization$zh_CN {
	_Translations$organization$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$ru_RU common = _Translations$organization$common$ru_RU._(_root);
	@override late final _Translations$organization$home$ru_RU home = _Translations$organization$home$ru_RU._(_root);
	@override late final _Translations$organization$detail$ru_RU detail = _Translations$organization$detail$ru_RU._(_root);
	@override late final _Translations$organization$members$ru_RU members = _Translations$organization$members$ru_RU._(_root);
	@override late final _Translations$organization$invitations$ru_RU invitations = _Translations$organization$invitations$ru_RU._(_root);
	@override late final _Translations$organization$departments$ru_RU departments = _Translations$organization$departments$ru_RU._(_root);
	@override late final _Translations$organization$picker$ru_RU picker = _Translations$organization$picker$ru_RU._(_root);
	@override late final _Translations$organization$inviteColleagues$ru_RU inviteColleagues = _Translations$organization$inviteColleagues$ru_RU._(_root);
	@override late final _Translations$organization$inviteQr$ru_RU inviteQr = _Translations$organization$inviteQr$ru_RU._(_root);
	@override late final _Translations$organization$directory$ru_RU directory = _Translations$organization$directory$ru_RU._(_root);
	@override late final _Translations$organization$memberDetail$ru_RU memberDetail = _Translations$organization$memberDetail$ru_RU._(_root);
	@override late final _Translations$organization$manage$ru_RU manage = _Translations$organization$manage$ru_RU._(_root);
	@override late final _Translations$organization$contactEntry$ru_RU contactEntry = _Translations$organization$contactEntry$ru_RU._(_root);
	@override late final _Translations$organization$hub$ru_RU hub = _Translations$organization$hub$ru_RU._(_root);
	@override late final _Translations$organization$wsMembers$ru_RU wsMembers = _Translations$organization$wsMembers$ru_RU._(_root);
	@override late final _Translations$organization$tools$ru_RU tools = _Translations$organization$tools$ru_RU._(_root);
	@override late final _Translations$organization$chart$ru_RU chart = _Translations$organization$chart$ru_RU._(_root);
	@override late final _Translations$organization$experienceUi$ru_RU experienceUi = _Translations$organization$experienceUi$ru_RU._(_root);
}

// Path: passport
class _Translations$passport$ru_RU extends Translations$passport$zh_CN {
	_Translations$passport$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'Показать историю входа';
	@override String get hintEmail => 'Введите эл. почту';
	@override String get hintMobile => 'Введите номер мобильного';
	@override String get hintPassword => 'Введите пароль';
	@override String get hintVerifyCode => 'Введите код подтверждения';
	@override String get getVerifyCode => 'Получить код';
	@override String get oneKeyLogin => 'Быстрый вход';
	@override String get qrCodeExpired => 'Срок действия QR-кода истёк, отсканируйте заново';
	@override String get qrCodeUsed => 'Этот QR-код уже использован';
	@override String get qrConnecting => 'Подключение...';
	@override String get qrLoginAction => 'Подтвердить вход';
	@override String get qrLoginCancelled => 'Вход отменён';
	@override String get qrLoginCancelledByMe => 'Вы отменили вход';
	@override String get qrLoginConfirming => 'Выполняется вход...';
	@override String get qrLoginLoggedIn => 'Выполнен вход';
	@override String get qrLoginSuccess => 'Вход выполнен';
	@override String get qrWebLoginDesc => 'Подтвердите вход этого аккаунта в веб-версии';
	@override String get qrWebLoginTitle => 'Подтверждение входа в веб-версии';
	@override String get alipayNotSupportedWeb => 'Вход через Alipay не поддерживается в вебе';
	@override String get oneKeyNotSupportedWeb => 'Вход в один клик не поддерживается в вебе';
	@override String get oneKeyInitFailed => 'Не удалось инициализировать вход в один клик, попробуйте позже';
	@override String get oneKeyNoSimCard => 'Текущая сеть не поддерживается или в телефоне нет SIM-карты';
	@override String get cannotGetScreenSize => 'Не удалось получить размер экрана';
	@override String get oneKeyFailedRetry => 'Не удалось выполнить вход в один клик, проверьте сеть и повторите';
}

// Path: splash
class _Translations$splash$ru_RU extends Translations$splash$zh_CN {
	_Translations$splash$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get slogan => 'Свободно общайтесь — легко и удобно';
}

// Path: talkRecord
class _Translations$talkRecord$ru_RU extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => 'Подготовка загрузки';
	@override String get uploadProgressUpload => 'Загрузка аудио';
	@override String get uploadProgressConfirm => 'Подтверждение аудио';
	@override String get uploadProgressSubmitting => 'Отправка для сохранения';
	@override String get uploadProgressCompleted => 'Отправлено; ожидается обработка аудио';
	@override String get uploadProgressFailed => 'Загрузка не завершена; повторите попытку';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => 'Подтверждено частей: ${confirmed}/${total}';
	@override String get aiServicesTitle => 'Сервисы ИИ';
	@override String get aiServicesSubtitle => 'Используются ваши API-аккаунты. Поставщики взимают плату за использование.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Модель Zhipu GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => 'Расшифровка аудио и временные метки говорящих';
	@override String get aiZhipuPurpose => 'Черновики сводок, решений и действий';
	@override String get aiConfigured => 'Настроено на этом устройстве';
	@override String get aiNotConfigured => 'Не настроено';
	@override String get aiLoading => 'Чтение настроек устройства…';
	@override String get aiDeviceOnlyNotice => 'Ключи хранятся в зашифрованном виде только для этого аккаунта на этом устройстве. Они не передаются в IMBoy, облачные копии или на другие устройства. На новом устройстве введите их заново.';
	@override String get aiEnterprisePolicyNotice => 'Сохранение ключа не разрешает внешнюю обработку. Для корпоративных записей нужны разрешение политики организации и согласие на каждую обработку.';
	@override String get aiMaxNotice => 'Используется общий API Zhipu с отдельной оплатой. Годовой Coding Plan Max не покрывает это использование автоматически. Расшифровки будут отправлены в Zhipu.';
	@override String get aiAudioExternalNotice => 'При расшифровке аудио отправляется в MiniMax; возможна плата. Лимит запроса — 500 секунд и 50 МБ. Процесс проверяет и разбивает аудио.';
	@override String get aiValidationNotice => 'Сохранение не проверяет ключ и не отправляет аудио или текст. Реальная проверка может быть платной и требует отдельного подтверждения.';
	@override String get aiAccountChanged => 'Аккаунт или сервер изменён. Вернитесь и откройте страницу снова. Введённый текст удалён.';
	@override String get aiCredentialChanged => 'Настройки устройства изменены или не завершены. Введите и сохраните ключ заново либо вернитесь и повторите попытку.';
	@override String get aiInvalidKey => 'Введите 16–4096 символов ASCII без пробелов, переносов строк и управляющих символов.';
	@override String get aiStorageFailed => 'Не удалось прочитать или изменить защищённое хранилище. Настройки не подтверждены. Повторите попытку; открытый текст использоваться не будет.';
	@override String get aiUnsupportedPlatform => 'Защищённое хранилище этой платформы ещё не проверено. Сохранение ключей недоступно.';
	@override String get aiKeyPlaceholder => 'Введите API-ключ';
	@override String get aiReplacePlaceholder => 'Введите новый API-ключ; сохранённый ключ не подставляется';
	@override String get aiSaveAction => 'Сохранить на устройстве';
	@override String get aiReplaceAction => 'Заменить ключ устройства';
	@override String get aiDeleteAction => 'Удалить ключ устройства';
	@override String get aiSaving => 'Сохранение…';
	@override String get aiSaved => 'Сохранено на устройстве. Ключ ещё не проверен.';
	@override String get aiDeleted => 'Настройки устройства удалены. Записи и готовые результаты сохранены.';
	@override String get aiReplaceTitle => 'Заменить ключ устройства?';
	@override String get aiReplaceNotice => 'Заменяются только настройки этого сервиса для текущего аккаунта на этом устройстве. Другие аккаунты и записи не изменяются.';
	@override String get aiDeleteTitle => 'Удалить ключ устройства?';
	@override String get aiDeleteNotice => 'Новые запросы к сервису будут остановлены. Записи и результаты сохранятся. Уже отправленные поставщику запросы нельзя отозвать.';
	@override String get aiCancel => 'Отмена';
	@override String get aiDoubaoTitle => 'Сервис Doubao Speech 2.0';
	@override String get aiDoubaoPurpose => 'Транскрипция аудио и временные метки говорящих';
	@override String get aiDoubaoExternalNotice => 'Для транскрипции аудио отправляется в Volcengine Doubao Speech; возможна плата поставщику. Настройте API-ключ на устройстве. Ключи MiniMax не переносятся.';
	@override String get aiDoubaoPendingNotice => 'Транскрипция Doubao пока не подключена. Можно только сохранить настройки устройства. Сохранение не проверяет подключение и не включает транскрипцию.';
	@override String get aiProviderPending => 'Поставщик продолжает обработку. Прогресс сохранён. Продолжите позже для запроса результата без повторной отправки аудио.';
	@override String get aiProviderCancel => 'Остановить транскрипцию';
	@override String get aiProviderCancelNotice => 'Отзывает доступ IMBoy к источнику и операциям. Остановка у поставщика или возврат оплаты не гарантируются.';
	@override String get aiProviderResubmit => 'Отправить аудио повторно';
	@override String get aiProviderResubmitNotice => 'Создаёт новую транскрипцию; возможна повторная оплата. Исходный запрос остаётся. Отправить повторно и согласиться на обработку?';
	@override String get aiProviderCancelled => 'Транскрипция остановлена. Аудио сохранено.';
	@override String get aiProviderResumePreparation => 'Продолжить подготовку';
	@override String get aiProviderResumeNotice => 'Исходная задача ещё не отправлена поставщику. Повторно подготовьте источник аудио с текущими правами и согласием.';
	@override String get actionDelete => 'Удалить запись';
	@override String get actionExport => 'Экспорт текста';
	@override String get actionPendingIntegration => 'Действие появится в следующих версиях (шаринг/экспорт/удаление откроются после интеграции модулей); в текущей сборке это только входная точка.';
	@override String get actionShare => 'Управление доступом';
	@override String get aiAsrOptionalNotice => 'AI-транскрипция — опциональная функция. Сейчас доступен настроенный MiniMax. Для записи звука AI-ключ не нужен.';
	@override String get aiAsrProvider => 'Сервис транскрипции';
	@override String get aiProcessSummarize => 'Сводка на этом устройстве / продолжить';
	@override String get aiProcessTranscribe => 'Транскрипция на этом устройстве / продолжить';
	@override String get aiProcessingBalance => 'Недостаточно средств у поставщика. Прогресс сохранён, обработка остановлена. Автоповтор не выполняется.';
	@override String get aiProcessingComplete => 'Результат обработки отправлен. Проверьте исходный текст и черновик сводки.';
	@override String get aiProcessingConsent => 'Приложение отправляет запросы и проверяет статус только на переднем плане. После приёмки поставщиком обработка и тарификация могут продолжаться после выхода из приложения. На каждом шаге заново проверяются права и текущее согласие. Если есть ID задачи поставщика — только запрос статуса; без ID и при неизвестном результате обработка останавливается без автоповтора. Локальные подсказки не гарантируют лимит расходов аккаунта.';
	@override String get aiProcessingKeyInvalid => 'Поставщик отклонил ключ. Проверьте настройки устройства в разделе Настройки → AI-сервисы; остановлено, автоповтора не будет.';
	@override String get aiProcessingRunning => 'Обработка на этом устройстве. Не закрывайте эту страницу.';
	@override String get aiProcessingStopped => 'Обработка остановлена, аудиозапись сохранена. Проверьте ключ, права, настройки и входные данные устройства; если данные уже отправлены, но результат не подтверждён, повторных вызовов не будет.';
	@override String get aiProcessingUnknown => 'Результат поставщика неизвестен, списание могло произойти. Отправка остановлена; требуется ручная проверка расходов и исходного запуска, автоматический повтор невозможен.';
	@override String get aiUnknownRecoveryConfirm => 'Проверено, допускаю возможное повторное списание';
	@override String get aiUnknownRecoveryIntents => 'Номер блока / номер неизвестного запроса';
	@override String get aiUnknownRecoveryNotice => 'Результаты и расходы по старым запросам ниже проверить нельзя, списание могло произойти. После подтверждения для той же задачи будет создан новый запуск и повторно запрошены только неподтверждённые блоки — возможно повторное списание. Прежние неизвестные факты и результаты сохраняются. Отмена не отправляет запрос восстановления.';
	@override String get aiUnknownRecoveryRun => 'Исходный запуск';
	@override String get aiUnknownRecoveryTitle => 'Проверить неизвестные запуски и повторить запрос';
	@override String get barControlsUnavailable => 'Управление записью предоставляет модуль записи; в текущей сборке это заглушка';
	@override String get barExpandHint => 'Посмотреть статус записи';
	@override String get barInterrupted => 'Запись прервана · возобновление вручную';
	@override String get barOriginOrgFallback => 'Пространство организации';
	@override String get barOriginPersonal => 'Личное пространство';
	@override String get barOriginPrefix => 'Из';
	@override String get barPaused => 'Пауза, время записи не идёт';
	@override String get barRecording => 'Идёт запись · сегменты сохраняются локально';
	@override String get changeConfirmAction => 'Подтвердить изменение';
	@override String get changeConfirmClearParticipants => 'Выбор участников, неприменимый в новом месте, будет очищен';
	@override String get changeConfirmKeepTitle => 'Заполненные заголовок и заметки сохранятся';
	@override String get changeConfirmRecheck => 'Способ обработки будет перепроверен по возможностям нового места';
	@override String changeConfirmTarget({required Object name}) => 'Будет сохранено в: ${name}';
	@override String get changeConfirmTitle => 'Изменить место хранения';
	@override String get cleanupBlockedHoldBody => 'Запись удалена, вложения защищены юридическим удержанием (Hold); очистка продолжится после снятия Hold.';
	@override String get cleanupBlockedHoldTitle => 'Защищено Hold';
	@override String get cleanupBlockedRetentionBody => 'Запись удалена, вложения защищены правилами хранения; очистка продолжится после окончания срока хранения.';
	@override String get cleanupBlockedRetentionTitle => 'Срок хранения не истёк';
	@override String get cleanupCompleteBody => 'Запись и вложения полностью очищены.';
	@override String get cleanupCompleteTitle => 'Очистка завершена';
	@override String get cleanupFailedBody => 'Очистка вложений не завершена. Обновите страницу и проверьте статус; при выполнении условий можно повторить очистку.';
	@override String get cleanupFailedTitle => 'Ошибка очистки';
	@override String get cleanupNoneBody => 'Запись ещё не попала в процесс очистки.';
	@override String get cleanupNoneTitle => 'Очистка не запущена';
	@override String get cleanupPendingBody => 'Отправлено в очередь очистки; попадание в очередь не означает удаления байтов вложений.';
	@override String get cleanupPendingTitle => 'Идёт очистка';
	@override String get cleanupProcessorUnconfirmed => 'Задача обработки ещё останавливается или проверяется; очистка временных аудиокопий не подтверждена. Обновите страницу для статуса.';
	@override String get cleanupRetainedBody => 'Часть вложений всё ещё используется другими законными бизнес-ссылками и физически не удаляется.';
	@override String get cleanupRetainedTitle => 'Вложения используются другими функциями';
	@override String get cleanupRetryAccepted => 'Повтор отправлен, читаем свежий статус очистки; попадание в очередь не означает удаления.';
	@override String get cleanupRetryAction => 'Повторить очистку';
	@override String get cleanupRetryFailedBody => 'Не удалось повторить очистку. Попробуйте позже ещё раз.';
	@override String get cleanupRetryPartial => 'Повтор выполняется только для вложений с исчерпанными попытками и разрешённых к очистке; защищённые вложения сохраняются.';
	@override String get cleanupRetryProtected => 'Вложения защищены удержанием, хранением или другими действующими ссылками — принудительная очистка невозможна.';
	@override String get cleanupRetryReconcile => 'Сверить тот же запрос повтора';
	@override String get cleanupRetryRefreshFailed => 'Не удалось получить свежий статус. Обновите и сверьте.';
	@override String get cleanupRetryUnavailable => 'Пока нельзя подтвердить права на повтор очистки. Обновите статус.';
	@override String get cleanupRetryUnknown => 'Результат отправки не подтверждён. Сначала обновите и сверьте; повторная отправка переиспользует тот же запрос.';
	@override String get cleanupRetryWaiting => 'Условия повтора пока не достигнуты. После истечения возможности загрузки или других ссылок обновите статус.';
	@override String get cleanupRetrying => 'Повтор…';
	@override String get cleanupUnknownBody => 'Не удалось получить статус очистки. Можно обновить и повторить.';
	@override String get cleanupUnknownTitle => 'Статус очистки неизвестен';
	@override String get cleanupWriteOutcomeUnknown => 'Результат записи вложений не подтверждён, очистка не завершена. Состояние защиты сохраняется, проверку выполняет эксплуатация; прогресс можно увидеть после обновления.';
	@override String collabParticipantsCount({required Object count}) => 'Выбрано: ${count}';
	@override String get collabParticipantsEmpty => 'Участники не выбраны';
	@override String get collabParticipantsLabel => 'Участники';
	@override String get collabParticipantsUnavailable => 'Каталог участников ещё не подключён; можно создать запись и потом выдать доступ.';
	@override String get collabSectionSubtitle => 'Необязательно, действует только для записей организации';
	@override String get collabSectionTitle => 'Совместная работа';
	@override String get confirmProcessingUpload => 'Согласиться и загрузить';
	@override String get contextOrgFallback => 'Текущая организация';
	@override String get contextPersonal => 'Личное пространство';
	@override String get contextSectionTitle => 'Текущее пространство';
	@override String get createRecord => 'Создать запись';
	@override String get deleteBackToList => 'К списку';
	@override String get deleteCleanupSectionTitle => 'Статус очистки вложений';
	@override String get deleteConfirmAction => 'Удалить';
	@override String get deleteConfirmBodyPoint1 => 'После удаления текст и сводка записи больше не показываются.';
	@override String get deleteConfirmBodyPoint2 => 'Удаление сначала отзывает доступ у всех; экспортированные или сохранённые копии вернуть нельзя.';
	@override String get deleteConfirmBodyPoint3 => 'Вложения очищаются по правилам хранения и ссылкам; отправка в очистку не означает немедленного удаления байтов.';
	@override String get deleteConfirmDialogContent => 'После удаления текст больше не показывается; экспортированные или сохранённые копии вернуть нельзя.';
	@override String get deleteConfirmTitle => 'Удалить эту запись?';
	@override String get deleteConflictHint => 'Запись обновлена другим пользователем. Обновите и повторите.';
	@override String get deleteDeleting => 'Удаление…';
	@override String get deleteFailedBody => 'Не удалось удалить. Попробуйте позже.';
	@override String get deleteOnlyOwner => 'Удалить запись может только её создатель.';
	@override String get deleteRefreshStatus => 'Обновить статус очистки';
	@override String get deleteStatusFixtureHint => 'Стадия компонента: статус очистки — пример fixture, реальный прогресс появится после интеграции.';
	@override String get deleteStatusNoContentHint => 'Содержимое записи больше не показывается.';
	@override String get deleteStatusTitle => 'Запись удалена';
	@override String get deleteTitle => 'Удалить запись';
	@override String get detailNoSpeechBody => 'Аудиозапись сохранена. В этой записи не оказалось речи, пригодной для транскрипции.';
	@override String get detailNoSpeechTitle => 'Речь для транскрипции не обнаружена';
	@override String get detailRecordOnlyBody => 'Транскрипция не запрашивалась, исходного текста и сводки пока нет; аудиозапись можно прослушать, после встречи можно заказать транскрипцию.';
	@override String get detailRecordOnlyTitle => 'В этой записи сохранено только аудио';
	@override String get detailTranscribeFailedBodyEditor => 'Транскрипция не удалась, аудиозапись доступна для прослушивания. Можно повторить транскрипцию.';
	@override String get detailTranscribeFailedBodyViewer => 'Транскрипция не удалась, аудиозапись доступна для прослушивания. Попросите создателя повторить.';
	@override String get detailTranscribeFailedTitle => 'Ошибка транскрипции';
	@override String get detailTranscribeRetry => 'Повторить транскрипцию';
	@override String get detailTranscribingBody => 'Исходный текст появится здесь после генерации; во время обработки время завершения не показывается.';
	@override String get detailTranscribingTitle => 'Идёт транскрипция';
	@override String get durationLabel => 'Длительность';
	@override String get emptyNeverCreatedSubtitle => 'После живого разговора сохраняйте аудио и транскрипцию здесь';
	@override String get emptyNeverCreatedTitle => 'Записей встреч пока нет';
	@override String get emptyNoMatchSubtitle => 'При текущем фильтре или запросе результатов нет; попробуйте изменить условия';
	@override String get emptyNoMatchTitle => 'Нет подходящих записей';
	@override String get entrySubtitleOrg => 'Командные записи встреч и очных переговоров';
	@override String get entrySubtitlePersonal => 'Аудио и транскрипция очных разговоров';
	@override String get entryTitle => 'Записи встреч';
	@override String get exportBlockedInstancePolicy => 'В текущем инстансе экспорт выключен — экспортировать нельзя.';
	@override String get exportBlockedNoGrant => 'Вашей роли не выдано право экспорта; нужна выдача создателем или разрешение политики.';
	@override String get exportBlockedOrgPolicy => 'Экспорт отключён политикой организации — экспортировать нельзя.';
	@override String get exportBlockedUnknown => 'Не удалось подтвердить текущую политику экспорта — экспортировать нельзя.';
	@override String get exportCapabilitySectionTitle => 'Возможности экспорта';
	@override String get exportConflictHint => 'Запись обновлена другим пользователем. Обновите и повторите.';
	@override String get exportDownload => 'Сохранить файл экспорта';
	@override String get exportDownloadCancelled => 'Сохранение отменено, можно повторить.';
	@override String get exportDownloadFailed => 'Не удалось скачать или сохранить, можно повторить';
	@override String get exportDownloadReady => 'Файл сохранён; это независимая копия — отзыв права её не удалит.';
	@override String get exportDownloading => 'Скачивание и подготовка сохранения…';
	@override String get exportExpiredBody => 'Ссылка на скачивание истекла, сгенерируйте экспорт заново.';
	@override String get exportExpiredTitle => 'Экспорт истёк';
	@override String exportExpiresAt({required Object date}) => 'Действует до ${date}';
	@override String get exportFailedBody => 'Не удалось сгенерировать экспорт, можно повторить.';
	@override String get exportFixtureHint => 'Стадия компонента: ссылка на скачивание — пример fixture, реальный файл не создаётся.';
	@override String get exportFormatHint => 'Экспорт содержит только текст; аудио и сведения о неавторизованных участниках не входят.';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => 'Формат экспорта';
	@override String get exportFormatTxt => 'Текст .txt';
	@override String get exportGenerate => 'Сгенерировать экспорт';
	@override String get exportGenerating => 'Генерация…';
	@override String get exportIndependentCopyAck => 'Я понимаю: независимую копию экспорта вернуть нельзя';
	@override String get exportIndependentCopyBody => 'Экспорт создаёт независимую копию; после генерации вернуть её удалением записи или отзывом прав нельзя.';
	@override String get exportIndependentCopyTitle => 'Об независимой копии';
	@override String get exportQueuedBody => 'Запрос на генерацию отправлен; попадание в очередь не означает готовности, позже обновите статус.';
	@override String get exportQueuedTitle => 'Экспорт в очереди';
	@override String get exportReadyBody => 'Файл экспорта доступен для скачивания; ссылка действует недолго, после истечения нужна регенерация.';
	@override String get exportReadyTitle => 'Экспорт готов';
	@override String get exportRefreshState => 'Обновить статус';
	@override String get exportRegenerate => 'Сгенерировать заново';
	@override String exportRemaining({required Object minutes}) => 'Осталось около ${minutes} мин';
	@override String get exportTitle => 'Экспорт текста';
	@override String get fieldTitleLabel => 'Заголовок';
	@override String get fieldTitlePlaceholder => 'Необязательно, поможет найти позже';
	@override String get filterAll => 'Все';
	@override String get filterOwned => 'Мои';
	@override String get filterShared => 'Доступные мне';
	@override String get grantEditCandidateEmpty => 'Нет кандидатов для выдачи доступа';
	@override String get grantEditCandidateSearchHint => 'Поиск по имени или аккаунту';
	@override String get grantEditCandidateSection => 'Выберите, кому выдать доступ';
	@override String get grantEditCandidatesUnavailable => 'Каталог кандидатов временно недоступен, попробуйте позже.';
	@override String get grantEditConflict => 'Доступ обновлён другим пользователем; вернитесь, обновите список и повторите — ваши настройки сохранены.';
	@override String get grantEditExpiresHint => 'Необязательно; после срока доступ у получателя отзовётся автоматически.';
	@override String grantEditExpiresOn({required Object date}) => 'Истекает ${date}';
	@override String get grantEditExpiresSectionTitle => 'Срок действия';
	@override String get grantEditExportBlockedOrg => 'Экспорт отключён политикой организации, включить его в доступе нельзя.';
	@override String get grantEditExportBlockedUnknown => 'Не удалось подтвердить политику экспорта, включить экспорт нельзя.';
	@override String get grantEditExportSectionTitle => 'Разрешить экспорт';
	@override String get grantEditGranteeLabel => 'Получатель доступа';
	@override String get grantEditRoleEditorHint => 'Может вычитывать текст и спикеров, редактировать общие заметки; управлять доступом или удалять — нет.';
	@override String get grantEditRoleSectionTitle => 'Роль';
	@override String get grantEditRoleViewerHint => 'Может смотреть запись и слушать аудио, изменять содержимое — нет.';
	@override String get grantEditSave => 'Сохранить права';
	@override String get grantEditSaveFailed => 'Не удалось сохранить, попробуйте позже; ваши настройки сохранены.';
	@override String get grantEditSaving => 'Обработка…';
	@override String get grantEditTitle => 'Права доступа';
	@override String get grantEditTitleNew => 'Выдать доступ';
	@override String get invalidBack => 'Назад';
	@override String get invalidBody => 'Содержимое сейчас недоступно для просмотра: его не существует либо у вас нет права.';
	@override String get invalidTitle => 'Временно недоступно';
	@override String get keepRecordingLocal => 'Пока не обрабатывать, оставить на устройстве';
	@override String get listTitle => 'Записи встреч';
	@override String get loadFailedAction => 'Повторить';
	@override String get loadFailedTitle => 'Не удалось загрузить запись';
	@override String get localDraftBadge => 'Локальный черновик';
	@override String get markDefaultText => 'Важное вручную';
	@override String get markPillPrefix => 'Важно';
	@override String maxDurationHint({required Object minutes}) => 'Максимум ${minutes} мин на одну запись';
	@override String get micDeniedMessage => 'Для записи очных разговоров нужен микрофон. Сейчас разрешение отклонено — повторите попытку или включите его в системных настройках.';
	@override String get micDeniedTitle => 'Нужно разрешение на микрофон';
	@override String get micOpenSettings => 'Открыть настройки';
	@override String get micRetry => 'Повторить';
	@override String get microphoneStopUnconfirmed => 'Остановка записи не подтверждена — повторите остановку; если снова не выйдет, закройте приложение и проверьте системный индикатор микрофона.';
	@override String get moreActionsCancel => 'Отмена';
	@override String get moreActionsTitle => 'Ещё действия';
	@override String get notesCancel => 'Отмена';
	@override String get notesConflictHint => 'Заметки обновлены другим пользователем. Обновите и повторите; ваш ввод сохранён.';
	@override String get notesEditAction => 'Редактировать';
	@override String get notesEmpty => 'Дополнительных заметок пока нет';
	@override String get notesFailedHint => 'Не удалось сохранить, попробуйте позже; ваш ввод сохранён.';
	@override String get notesPlaceholder => 'Итоги встречи, контекст и другое';
	@override String get notesReadonlyHint => 'Общие с записью, сейчас только чтение.';
	@override String get notesSave => 'Сохранить заметки';
	@override String get notesSavedHint => 'Заметки сохранены';
	@override String get notesSharedHint => 'Общие с записью; видны всем, кто может смотреть запись.';
	@override String get notesTitle => 'Общие заметки';
	@override String get noticeCheckbox => 'Я уведомил участников о записи и порядке её обработки';
	@override String get noticeHint => 'Перед началом записи подтвердите, что участников уведомили';
	@override String get notificationRequiredMessage => 'Чтобы фоновая запись оставалась заметной, разрешите уведомления приложения и включите канал уведомлений записи в системных настройках. Затем вернитесь и повторите; запись ещё не начата.';
	@override String get notificationRequiredTitle => 'Включить уведомления записи';
	@override String get openNotificationSettings => 'Открыть настройки уведомлений';
	@override String get participantsAddGuest => 'Добавить гостя';
	@override String get participantsConflict => 'Список обновлён и перезагружен. Проверьте и отредактируйте заново.';
	@override String get participantsGuestLabel => 'Имя или метка гостя';
	@override String get participantsInfoHint => 'Участники фиксируют фактическое присутствие: запись автоматически не публикуется, а спикеры не считаются подтверждёнными.';
	@override String get participantsInvalid => 'Выберите до 100 человек; метки гостей — 1–120 знаков без повторов. Права участников могли измениться, проверьте список.';
	@override String get participantsNoResults => 'Подходящих контактов или коллег нет; попробуйте поиск.';
	@override String get participantsRemove => 'Удалить участника';
	@override String get participantsSaveFailed => 'Результат сохранения не подтверждён, выбор сохранён; повторите или обновите.';
	@override String get playbackPauseLabel => 'Пауза';
	@override String get playbackPlayLabel => 'Воспроизведение';
	@override String playbackProgressLabel({required Object position, required Object duration}) => 'Позиция ${position} / ${duration}';
	@override String get playbackTicketFailed => 'Сессия воспроизведения недоступна, можно повторить';
	@override String get playbackUnavailable => 'Нет права воспроизведения';
	@override String get prepareTitle => 'Новая запись встречи';
	@override String get processingReasonLoadFailed => 'Не удалось получить возможности обработки — на этот раз только аудиозапись.';
	@override String get processingReasonQuota => 'Квота транскрипции временно недоступна — сохранено только аудио; на запись это не влияет.';
	@override String get processingReasonUnavailable => 'В текущем инстансе сервис транскрипции не настроен — сохранено только аудио.';
	@override String get processingRecordOnly => 'Только аудио';
	@override String get processingRecordOnlyHint => 'Сохраняется только аудио, прослушивание доступно всегда; после встречи можно заказать транскрипцию.';
	@override String get processingRecoveryHint => 'Уведомление об обработке или настройки обработчика обновлены. После подтверждения загрузка и выбранный способ обработки выполнятся по текущей версии ниже; прежнее согласие на момент записи не меняется.';
	@override String get processingRecoveryTitle => 'Подтвердить обработку записи';
	@override String get processingRecoveryUnavailable => 'Обработчик недоступен. Аудиозапись останется на устройстве, после восстановления можно загрузить снова.';
	@override String get processingSectionTitle => 'Способ обработки';
	@override String get processingSummarize => 'Транскрипция и сводка';
	@override String get processingTranscribe => 'Транскрипция текста';
	@override String get recordingUnavailableMessage => 'Проверьте незавершённые записи, разрешение на микрофон и место в хранилище. Черновики и сегменты сохранены.';
	@override String get recordingUnavailableTitle => 'Пока не удаётся начать запись';
	@override String get resultBack => 'Назад';
	@override String get retentionPolicyLabel => 'Срок хранения';
	@override String get retryRecordingUpload => 'Повторить загрузку';
	@override String get returnToPlayback => 'Вернуться к позиции воспроизведения';
	@override String get roleEditor => 'Редактор';
	@override String get roleEditorHint => 'Вы можете вычитывать текст и спикеров, редактировать общие заметки; доступом и удалением управляет создатель.';
	@override String get roleOwner => 'Создатель';
	@override String get roleViewer => 'Читатель';
	@override String get saveLocationEmpty => 'Нет доступных мест хранения';
	@override String get saveLocationOrgSection => 'Доступные организации';
	@override String get saveLocationPersonalSection => 'Личное';
	@override String get saveLocationTitle => 'Место хранения';
	@override String get saveLocationWorkspaceOptional => 'Без рабочего пространства';
	@override String get saveToChangeAction => 'Изменить';
	@override String get saveToSectionTitle => 'Сохранить в';
	@override String get searchHint => 'Поиск по записям встреч';
	@override String get segmentAdoptServer => 'Взять серверную версию';
	@override String get segmentConflictBody => 'Ваш ввод сохранён; сравните с серверной версией и отправьте заново — при сохранении приоритет у вашего ввода.';
	@override String get segmentConflictTitle => 'Конфликт версий: текст изменён другим пользователем';
	@override String get segmentEditLabel => 'Вычитка текста';
	@override String get segmentEditPlaceholder => 'Правка текста транскрипции';
	@override String get segmentEditTitle => 'Вычитка фрагмента';
	@override String get segmentHumanEditedPill => 'Правка вручную';
	@override String segmentListenLabel({required Object time}) => 'Прослушать ${time}';
	@override String get segmentOriginalLabel => 'Оригинал';
	@override String get segmentResubmit => 'Отправить заново';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => 'Высказывание ${speaker} в ${time}';
	@override String get segmentSave => 'Сохранить вычитку';
	@override String get segmentSaveFailed => 'Не удалось сохранить, попробуйте позже; ввод сохранён.';
	@override String segmentTimeLabel({required Object time}) => 'Отметка ${time}';
	@override String get shareAddEntryOrg => 'Добавить коллегу';
	@override String get shareAddEntryPersonal => 'Добавить контакт';
	@override String get shareAddHintOrg => 'Можно дать доступ коллегам организации с подходящими правами пространства';
	@override String get shareAddHintPersonal => 'Можно дать доступ существующим контактам';
	@override String get shareAllowExportPill => 'Экспорт разрешён';
	@override String get shareCardSendCancelled => 'Отправка отменена, новая карточка не создана.';
	@override String get shareCardSendFailed => 'Не удалось отправить, можно повторить';
	@override String get shareCardSendPending => 'Карточка в очереди отправки, подтверждения сервера пока нет; проверьте в чате — повтор не создаст дубликат сообщения.';
	@override String get shareCardSenderUnavailable => 'Не удаётся открыть выбор чата; вернитесь и повторите.';
	@override String get shareCardSending => 'Обработка…';
	@override String get shareCardSent => 'Карточка отправлена (пример)';
	@override String get shareConflictHint => 'Доступ обновлён другим пользователем. Обновите и повторите.';
	@override String get shareEditorCannotManageAcl => 'Редактор не управляет доступом и не удаляет запись; для изменений обратитесь к создателю.';
	@override String get shareEmptyBody => 'По умолчанию запись видна только вам; после явной выдачи доступа получатель сможет смотреть и слушать.';
	@override String get shareEmptyTitle => 'Доступ ещё никому не выдан';
	@override String shareExpiresPill({required Object date}) => 'Действует до ${date}';
	@override String get shareGrantEditAction => 'Редактировать';
	@override String get shareGrantRevokeAction => 'Отозвать';
	@override String get shareGrantRoleEditor => 'Вычитка и правка';
	@override String get shareGrantRoleViewer => 'Просмотр и прослушивание';
	@override String get shareManageTitle => 'Управление доступом';
	@override String get shareMyPermissionNone => 'У вас нет данных о доступе к этой записи; им управляет создатель.';
	@override String get shareMyPermissionReadonly => 'Вы можете смотреть и слушать запись; доступом управляет создатель.';
	@override String get shareMyPermissionTitle => 'Мои права';
	@override String get shareOwnerRowHint => 'Создатель всегда может просматривать запись и управлять доступом';
	@override String get shareOwnerRowLabel => 'Я · создатель';
	@override String get shareRevokeConfirmAction => 'Отозвать';
	@override String get shareRevokeConfirmBody => 'Доступ к исходной записи пропадёт. Экспортированные или сохранённые копии вернуть нельзя.';
	@override String shareRevokeConfirmTitle({required Object name}) => 'Отозвать доступ у ${name}?';
	@override String get shareRevokeFailedBody => 'Не удалось отозвать, попробуйте позже.';
	@override String get shareRevokeFailedTitle => 'Отзыв не выполнен';
	@override String get shareRosterSectionTitle => 'Кто может смотреть';
	@override String get shareSaveFeedback => 'Права сохранены';
	@override String get shareSendCard => 'Отправить карточку';
	@override String get shareSendCardHint => 'Создаёт карточку записи встречи для коллеги; открывший увидит её по своим правам.';
	@override String get shareSendNeedsGrant => 'Сначала выдайте доступ, затем отправляйте карточку.';
	@override String shareVisibilityOfRecord({required Object visibility}) => 'Текущая видимость записи: ${visibility}';
	@override String get shareVisibilityOwnerOnly => 'Только я';
	@override String get shareVisibilitySectionTitle => 'Текущая видимость';
	@override String shareVisibilityShared({required Object count}) => 'Доступ выдан ${count} чел.';
	@override String get speakerAnonymousPill => 'Аноним';
	@override String get speakerAudition => 'Прослушать фрагмент';
	@override String get speakerClaimConflict => 'Спикер уже закреплён за другим пользователем; создателю нужно исправить вручную.';
	@override String get speakerClaimSelf => 'Это я';
	@override String get speakerDirectoryUnavailable => 'Каталог участников не подключён, коллегу пока выбрать нельзя; задайте отображаемое имя.';
	@override String get speakerManualPill => 'Метка вручную';
	@override String get speakerMarkColleague => 'Отметить коллегу';
	@override String get speakerSelfClaimPill => 'Закреплено за собой';
	@override String get speakerSetName => 'Задать имя';
	@override String get speakerSetNameConfirm => 'Сохранить';
	@override String get speakerSetNameTitle => 'Задать отображаемое имя';
	@override String get speakerSourceHint => 'Эта подпись — ручная метка или само-закрепление, а не удостоверение личности.';
	@override String get speakerUnknown => 'Неизвестный спикер';
	@override String get speakersEntry => 'Вычитка спикеров';
	@override String get speakersScopeHint => 'Настройки спикеров действуют только для этой записи; ручная метка не равна удостоверению личности и голосовой профиль не создаёт.';
	@override String get speakersTitle => 'Вычитка спикеров';
	@override String get startRecording => 'Начать запись';
	@override String get statusAssembling => 'Сборка аудио';
	@override String get statusNoSpeech => 'Речь для транскрипции не обнаружена';
	@override String get statusRecordOnly => 'Только аудио';
	@override String get statusRecording => 'Идёт запись';
	@override String get statusTranscribeFailed => 'Ошибка транскрипции, аудио доступно';
	@override String get statusTranscribeQueued => 'Транскрипция в очереди';
	@override String get statusTranscribeReady => 'Транскрибировано';
	@override String get statusTranscribeRunning => 'Идёт транскрипция';
	@override String get statusUploadFailed => 'Ошибка загрузки, можно повторить';
	@override String get statusUploading => 'Загрузка';
	@override String get statusVerifying => 'Проверка загрузки';
	@override String get summaryActionsTitle => 'Черновик задач';
	@override String get summaryAssigneeUnset => 'Ответственный не назначен';
	@override String get summaryDecisionsTitle => 'Ключевые решения';
	@override String get summaryDraftBadge => 'AI-сводка (черновик) · проверьте перед использованием';
	@override String get summaryFailed => 'Не удалось сгенерировать сводку, попробуйте позже.';
	@override String get summaryJumpToSource => 'Перейти к источнику';
	@override String get summaryNoSource => 'Исходного текста ещё нет, сводку создать нельзя.';
	@override String get summaryNotGenerated => 'Текст сгенерирован, сводка ещё не запрошена.';
	@override String get summaryQueued => 'Сводка в очереди, появится после генерации.';
	@override String get summaryRunning => 'Сводка составляется, появится после готовности.';
	@override String get summarySectionTitle => 'Сводка';
	@override String get summaryStaleBanner => 'Текст или подписи обновлены — сводка может устареть';
	@override String get summaryUnavailable => 'В текущем инстансе сервис сводок не настроен.';
	@override String get tabSummary => 'Сводка';
	@override String get tabTranscript => 'Текст';
	@override String get transcriptEmpty => 'Фрагментов текста пока нет';
	@override String transcriptHitCount({required Object count}) => 'Совпадений: ${count}; нажмите отметку, чтобы перейти к аудио';
	@override String get transcriptNoHit => 'Совпадений нет';
	@override String get transcriptSearchHint => 'Поиск по тексту';
	@override String get transferBackToDetail => 'Вернуться к детали';
	@override String get transferCandidateEmpty => 'Подходящих коллег-кандидатов нет';
	@override String get transferCandidateHint => 'Кандидаты — коллеги организации с подходящими правами пространства; итоговое решение за сервером.';
	@override String get transferCandidateSectionTitle => 'Выбрать нового ответственного';
	@override String get transferConfirmAction => 'Передать';
	@override String get transferConfirmKeepOff => 'После передачи право просмотра не сохранится и управлять записью вы не сможете.';
	@override String get transferConfirmKeepOn => 'После передачи право просмотра сохранится, но управлять будет новый ответственный.';
	@override String transferConfirmTarget({required Object name}) => 'Ответственность будет передана: ${name}';
	@override String get transferConfirmTitle => 'Передать ответственность?';
	@override String get transferConflictHint => 'Запись обновлена другим пользователем. Обновите и повторите.';
	@override String get transferCreatedByHint => 'Запись создателя не меняется; действие не зависит от прав доступа.';
	@override String get transferFailedBody => 'Не удалось передать, попробуйте позже.';
	@override String get transferKeepDefaultHint => 'По умолчанию доступ не сохраняется: после передачи запись будет недоступна.';
	@override String get transferKeepOnHint => 'С сохранением вы сможете смотреть и слушать, но доступом и удалением управляет новый ответственный.';
	@override String get transferKeepSectionTitle => 'Доступ прежнего ответственного';
	@override String get transferKeepViewer => 'Сохранить моё право просмотра';
	@override String get transferOnlyOwner => 'Передать ответственность может только текущий ответственный.';
	@override String get transferPersonalUnsupported => 'Для личных записей передача ответственности пока не поддерживается.';
	@override String get transferScopeHint => 'Передача меняет только ответственного; принадлежность записи (организация и пространство) не меняется.';
	@override String get transferSubmit => 'Передать ответственность';
	@override String get transferSubmitting => 'Передача…';
	@override String get transferSuccessKeptAccess => 'Право просмотра сохранено; доступом управляет новый ответственный.';
	@override String transferSuccessOwner({required Object name}) => 'Новый ответственный: ${name}';
	@override String get transferSuccessScopeUnchanged => 'Принадлежность записи не изменилась (организация и пространство прежние).';
	@override String get transferSuccessTitle => 'Ответственность передана';
	@override String get transferTitle => 'Передача ответственности';
	@override String get untitledRecord => 'Запись без названия';
	@override String get uploadNoticeHint => 'Подтвердите текущее уведомление о записи. Подтверждение действует на эту загрузку; прежнее согласие на момент старта записи не переписывается, место хранения не меняется.';
	@override String get uploadNoticeTitle => 'Подтверждение перед загрузкой';
	@override String get uploadRecording => 'Загрузить аудиозапись';
	@override String get visibilityOwnerOnly => 'Только я';
	@override String get visibilityShared => 'Доступ выдан';
}

// Path: welcome
class _Translations$welcome$ru_RU extends Translations$welcome$zh_CN {
	_Translations$welcome$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'Общайтесь свободно';
	@override String get step1Desc => 'Бесшовное общение В любое время, в любом месте';
	@override String get step2Title => 'Безопасно и приватно';
	@override String get step2Desc => 'Сквозное шифрование Ваши личные моменты остаются только вашими';
	@override String get step3Title => 'Готовы начать?';
	@override String get step3Desc => 'Присоединяйтесь к сообществу Начните общение!';
	@override String get next => 'Далее';
	@override String get getStarted => 'Начать';
	@override String get skip => 'Пропустить';
}

// Path: workspace
class _Translations$workspace$ru_RU extends Translations$workspace$zh_CN {
	_Translations$workspace$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get navOverview => 'Обзор';
	@override String get navProjects => 'Проекты';
	@override String get navChannels => 'Каналы';
	@override String get navGroups => 'Группы';
	@override String get pickerTitle => 'Мои рабочие пространства';
	@override String get switchWorkspace => 'Сменить рабочее пространство';
	@override String get pickerEmptyTitle => 'Пока нет рабочих пространств';
	@override String get pickerEmptySubtitle => 'Создайте рабочее пространство и начните командную работу за 3 минуты (автоматически создаются канал Announcements и группа General)';
	@override String get archivedBadge => 'В архиве';
	@override String get emptyNoWorkspace => 'Сначала выберите или создайте рабочее пространство';
	@override String get experienceModePersonal => 'Личный';
	@override String get switchToPersonal => 'Переключиться на личный';
	@override String get createTitle => 'Создать рабочее пространство';
	@override String get createDesc => 'Одно действие — и всё готово: рабочее пространство, вы (как Owner — участник рабочего пространства), канал Announcements и группа General. Всё выполняется успешно или полностью откатывается.';
	@override String get createNameLabel => 'Название рабочего пространства';
	@override String get createNameHint => 'Например: группа редизайна сайта';
	@override String get createNameRequired => 'Название рабочего пространства не может быть пустым';
	@override String get createSubmit => 'Создать';
	@override String get createEntry => 'Создать рабочее пространство';
	@override String get createSuccess => 'Рабочее пространство создано';
	@override String get createIdempotentHit => 'Рабочее пространство с таким названием уже существует, переходим в него';
	@override String get createTemplateTitle => 'Будет инициализировано автоматически';
	@override String get createTemplateChannel => 'Канал Announcements (вы станете издателем и подписчиком канала)';
	@override String get createTemplateGroup => 'Группа General (вы станете участником группы)';
	@override String get createTemplateOwner => 'Вы станете Owner рабочего пространства (участник рабочего пространства)';
	@override String get overviewTitle => 'Обзор';
	@override String get overviewResources => 'Сводка ресурсов';
	@override String get overviewPinnedContent => 'Закреплённое в каналах';
	@override String get overviewPinnedEmpty => 'В каналах пока нет закреплённого контента; объявления групп здесь не собираются (они находятся в самих группах)';
	@override String get overviewRecentFiles => 'Последние файлы';
	@override String get overviewRecentFilesEmpty => 'Здесь появятся недавно загруженные файлы; вложения также можно посмотреть в каналах';
	@override String get membersTitle => 'Участники рабочего пространства';
	@override String membersCountLabel({required Object count}) => 'Участников: ${count}';
	@override String get membersEmpty => 'Пока нет участников рабочего пространства';
	@override String get membersEmptySubtitle => 'Пригласите зарегистрированных пользователей стать участниками рабочего пространства (Owner / Member / Guest)';
	@override String get membersViewAll => 'Показать все';
	@override String get projectsEmptyTitle => 'Пока нет проектов';
	@override String get projectsEmptySubtitle => 'Проекты нужны для отслеживания чётких целей; такой же сценарий подходит и для сообществ из каналов и групп';
	@override String get channelsEmptyTitle => 'Пока нет каналов рабочего пространства';
	@override String get channelsEmptySubtitle => 'Каналы нужны для постоянных публикаций (объявления/материалы); для обсуждений есть группы';
	@override String channelTileSubtitle({required Object count}) => 'Подписчиков: ${count}';
	@override String get channelDetailTitle => 'Канал';
	@override String get groupsEmptyTitle => 'Вы ещё не вступили ни в одну группу рабочего пространства';
	@override String get groupsEmptySubtitle => 'Группы — пространство обсуждений в реальном времени внутри рабочего пространства (единный вход к чатам)';
	@override String groupTileSubtitle({required Object count}) => 'Участников группы: ${count}';
	@override String get inviteTitle => 'Пригласить участника рабочего пространства';
	@override String get inviteDesc => 'Приглашать можно только зарегистрированных пользователей; вступление в рабочее пространство не добавляет в группы автоматически и не оформляет подписку на каналы — можно одновременно вступить в группу General и отправить приглашение в канал Announcements';
	@override String get inviteSearchHint => 'Поиск по имени пользователя / ID';
	@override String get inviteEntry => 'Пригласить участника рабочего пространства';
	@override String get inviteJoinGroupOption => 'Также вступить в группу General (стать участником группы)';
	@override String get inviteSubscribeChannelOption => 'Также отправить приглашение в канал Announcements';
	@override String get inviteOptionUnavailable => 'Соответствующий ресурс не найден, опция недоступна';
	@override String get inviteSubmit => 'Отправить приглашение';
	@override String get inviteResultsTitle => 'Результаты (три независимых)';
	@override String get inviteResultWorkspace => 'Вступить в рабочее пространство (стать участником рабочего пространства)';
	@override String get inviteResultGroup => 'Вступить в группу General (стать участником группы)';
	@override String get inviteResultChannel => 'Отправить приглашение в канал Announcements (после принятия получатель станет подписчиком)';
	@override String get resultIdle => 'Не выполнено';
	@override String get resultRunning => 'Выполняется';
	@override String get resultSuccess => 'Успешно';
	@override String get resultFailed => 'Не удалось';
	@override String get joinEntry => 'Вступить в рабочее пространство';
	@override String get joinByTeamCode => 'Присоединиться к рабочему пространству по коду команды';
	@override String get joinTitle => 'Вступить в рабочее пространство';
	@override String get joinDesc => 'Введите командный код, чтобы вступить в рабочее пространство';
	@override String get joinCodeLabel => 'Командный код';
	@override String get joinCodeHint => '8 символов: заглавные буквы или цифры';
	@override String get joinSubmit => 'Вступить';
	@override String joinSuccess({required Object name}) => 'Вы вступили в «${name}»';
	@override String get joinAlreadyMember => 'Вы уже состоите в этом рабочем пространстве';
	@override String get joinInvalidCode => 'Командный код недействителен или истёк';
	@override String get joinExpiredCode => 'Срок действия командного кода истёк';
	@override String get inviteCodeSectionTitle => 'Приглашение командным кодом';
	@override String get inviteCodeGenerate => 'Сгенерировать командный код';
	@override String get inviteCodeCopy => _root.common.buttonCopy;
	@override String get inviteCodeRevoke => 'Отозвать';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => 'Действует до ${expiresAt}';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => 'Удалить участника рабочего пространства ${name}';
	@override String get removeMemberDesc => 'После удаления его доступ к рабочему пространству будет отозван; если у него остались незавершённые задачи или ответственные проекты, сервер вернёт список конфликтов и отменит удаление';
	@override String get removeMemberConfirm => 'Подтвердить удаление';
	@override String changeRoleTitle({required Object name}) => 'Изменить роль в рабочем пространстве: ${name}';
	@override String transferTitle({required Object name}) => 'Передать роль главного Owner: ${name}';
	@override String get transferDesc => 'После передачи вы станете обычным участником рабочего пространства (Member), а получатель получит все права управления';
	@override String get transferConfirm => 'Подтвердить передачу';
	@override String get governanceTitle => 'Управление рабочим пространством';
	@override String get brandingEntry => 'Настройки бренда (название / логотип / основной цвет)';
	@override String get archiveEntry => 'Архивировать рабочее пространство';
	@override String get restoreEntry => 'Восстановить рабочее пространство';
	@override String get archiveTitle => 'Архивировать рабочее пространство';
	@override String get archiveDesc => 'После архивации у всех режим только для чтения (операции записи отклоняются сервером); восстановить можно в любой момент';
	@override String get archiveConfirm => 'Подтвердить архивацию';
	@override String get restoreTitle => 'Восстановить рабочее пространство';
	@override String get restoreDesc => 'После восстановления рабочее пространство снова доступно для чтения и записи';
	@override String get restoreConfirm => 'Подтвердить восстановление';
	@override String get archivedBanner => 'Рабочее пространство в архиве: контент доступен для просмотра, запись отключена; Owner может восстановить его на странице участников';
	@override String get brandingTitle => 'Бренд рабочего пространства';
	@override String get brandingNameLabel => 'Название бренда';
	@override String get brandingLogoLabel => 'Адрес логотипа';
	@override String get brandingLogoHint => 'https://... (адрес изображения логотипа рабочего пространства)';
	@override String get brandingColorLabel => 'Основной цвет primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => 'Поддерживается только #RRGGBB / #AARRGGBB; при недопустимом значении используется цвет темы по умолчанию';
	@override String get brandingColorInvalid => 'Неверный формат основного цвета, поддерживается только #RRGGBB / #AARRGGBB';
	@override String get brandingSaved => 'Настройки бренда сохранены';
	@override String get brandingPreview => 'Предпросмотр основного цвета';
	@override String get brandingPreviewApplied => 'Текущий основной цвет применяется внутри рабочего пространства';
	@override String get brandingPreviewFallback => 'Не задано или недопустимое значение — используется цвет темы по умолчанию';
	@override String get projectCreateEntry => 'Новый проект';
	@override String get projectCreateTitle => 'Новый проект';
	@override String get projectNameLabel => 'Название проекта';
	@override String get projectNameHint => 'Например: редизайн сайта';
	@override String get projectNameRequired => 'Название проекта не может быть пустым';
	@override String get projectDescLabel => 'Описание проекта (необязательно)';
	@override String get projectDescHint => 'Что должен дать этот проект?';
	@override String get projectSubmit => 'Создать';
	@override String get projectCreateSuccess => 'Проект создан';
	@override String get projectDetailTitle => 'Детали проекта';
	@override String get projectOwnerLabel => 'Ответственный';
	@override String get projectStatusLabel => 'Статус';
	@override String get projectStatusActive => 'В процессе';
	@override String get projectStatusDone => 'Завершён';
	@override String get projectMarkDone => 'Отметить как завершённый';
	@override String get projectReopen => 'Открыть проект заново';
	@override String get projectStatusChanged => 'Статус проекта обновлён';
	@override String get projectTasksSection => 'Задачи';
	@override String get taskNewEntry => 'Новая задача';
	@override String get taskFormCreateTitle => 'Новая задача';
	@override String get taskFormEditTitle => 'Редактировать задачу';
	@override String get taskTitleLabel => 'Название задачи';
	@override String get taskTitleRequired => 'Название задачи не может быть пустым';
	@override String get taskAssigneeLabel => 'Ответственный (участник рабочего пространства)';
	@override String get taskAssigneeNone => 'Пока не назначать';
	@override String get taskAssigneeRefresh => 'Обновить список кандидатов';
	@override String get taskSubmitCreate => 'Создать задачу';
	@override String get taskSubmitSave => _root.common.buttonSave;
	@override String get taskCreatedToast => 'Задача создана';
	@override String get taskExistingToast => 'Задача с таким названием уже существует, используется она';
	@override String get taskUpdatedToast => 'Задача сохранена';
	@override String get taskFilterAll => 'Все';
	@override String get taskStatusTodo => 'К выполнению';
	@override String get taskStatusDoing => 'В процессе';
	@override String get taskStatusReview => 'На проверке';
	@override String get taskStatusDone => 'Завершено';
	@override String taskAdvanceTo({required Object status}) => 'Перевести в «${status}»';
	@override String taskFallbackMenuTitle({required Object title}) => 'Вернуть «${title}» к...';
	@override String taskStatusMovedToast({required Object status}) => 'Переведено в «${status}»';
	@override String get taskEmptyTitle => 'Пока нет задач';
	@override String get taskEmptySubtitle => 'Отслеживайте выполнение по четырём статусам: к выполнению → в процессе → на проверке → завершено';
	@override String get projectsLoadMore => 'Загрузить ещё';
	@override String get projectW2SectionTitle => 'Совместная работа по проекту';
	@override String get projectMembersEntry => 'Участники';
	@override String get projectMilestonesEntry => 'Этапы';
	@override String get projectChannelsEntry => 'Каналы проекта';
	@override String get projectInsightsEntry => 'Сводка контента';
	@override String get projectNoPermission => 'Нет доступа: просмотр доступен только участникам проекта, ответственному за проект или Owner рабочего пространства';
	@override String get projectGuestReadonly => 'Гость (Guest) имеет доступ к проекту только для чтения';
	@override String get projectLoadMore => 'Загрузить ещё';
	@override String get projectMembersTitle => 'Участники проекта';
	@override String get projectMemberEmptyTitle => 'Пока нет участников проекта';
	@override String get projectMemberEmptySubtitle => 'Ответственный за проект может приглашать зарегистрированных пользователей';
	@override String get projectMemberInviteTitle => 'Пригласить участника проекта';
	@override String get projectMemberInviteFieldHint => 'ID зарегистрированного пользователя для приглашения';
	@override String get projectMemberInviteInvalidUid => 'Введите действительный ID пользователя';
	@override String get projectMemberInviteSubmit => 'Пригласить';
	@override String get projectMemberInviteSuccess => 'Пользователь добавлен в участники проекта';
	@override String get projectMemberInviteExisting => 'Этот пользователь уже участник проекта';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'Удалить участника проекта ${name}';
	@override String get projectMemberRemoveConfirmDesc => 'После удаления пользователь потеряет доступ к содержимому проекта (можно пригласить снова)';
	@override String get projectMemberRemoveSubmit => 'Удалить';
	@override String get projectMemberRemovedToast => 'Удалено';
	@override String get projectMemberAlreadyRemovedToast => 'Этого пользователя уже нет среди участников проекта';
	@override String projectMemberTransferTitle({required Object name}) => 'Передать роль ответственного за проект: ${name}';
	@override String get projectMemberTransferDesc => 'После передачи получатель получит полные права управления проектом';
	@override String get projectMemberTransferConfirm => 'Подтвердить передачу';
	@override String get projectMemberTransferDoneToast => 'Ответственный за проект передан';
	@override String get projectMilestonesTitle => 'Этапы';
	@override String get projectMilestoneEmptyTitle => 'Пока нет этапов';
	@override String get projectMilestoneEmptySubtitle => 'Отмечайте ключевые точки проекта этапами (в плане → достигнут, только вперёд)';
	@override String get projectMilestoneCreateTitle => 'Новый этап';
	@override String get projectMilestoneNameLabel => 'Название';
	@override String get projectMilestoneNameRequired => 'Название этапа не может быть пустым';
	@override String get projectMilestoneDueDateLabel => 'Срок (YYYY-MM-DD, необязательно)';
	@override String get projectMilestoneDueDateInvalid => 'Формат даты — YYYY-MM-DD';
	@override String get projectMilestoneCreateSubmit => 'Создать';
	@override String get projectMilestoneCreatedToast => 'Этап создан';
	@override String get projectMilestoneFilterAll => 'Все';
	@override String get projectMilestoneFilterPlanned => 'В плане';
	@override String get projectMilestoneFilterReached => 'Достигнут';
	@override String get projectMilestoneReach => 'Отметить как достигнутый';
	@override String get projectMilestoneReachedToast => 'Этап достигнут';
	@override String get projectMilestoneAlreadyReachedToast => 'Этот этап уже достигнут';
	@override String get projectMilestoneReachedHint => 'Достигнут (нельзя вернуть назад)';
	@override String get projectMilestoneDueLabel => 'Срок';
	@override String get projectChannelsTitle => 'Каналы проекта';
	@override String get projectChannelEmptyTitle => 'Нет привязанных каналов';
	@override String get projectChannelEmptySubtitle => 'После привязки каналов рабочего пространства их закреплённый контент и последние публикации собираются в этом проекте';
	@override String get projectChannelLinkTitle => 'Выберите каналы для привязки';
	@override String get projectChannelNoCandidate => 'Нет каналов, доступных для привязки';
	@override String get projectChannelLinkedToast => 'Канал привязан';
	@override String get projectChannelLinkExistingToast => 'Этот канал уже привязан';
	@override String projectChannelUnlinkTitle({required Object name}) => 'Отвязать ${name}';
	@override String get projectChannelUnlinkDesc => 'После отвязки контент этого канала больше не будет собираться в проекте';
	@override String get projectChannelUnlinkSubmit => 'Отвязать';
	@override String get projectChannelUnlinkedToast => 'Привязка снята';
	@override String get projectInsightsTabPinned => 'Закреплённые сообщения';
	@override String get projectInsightsTabResources => 'Ссылки на ресурсы';
	@override String get projectInsightsTabActivity => 'События проекта';
	@override String get projectInsightsTabPosts => 'Связанные публикации';
	@override String get projectInsightsPinnedEmpty => 'В привязанных каналах пока нет закреплённого контента';
	@override String get projectInsightsResourcesEmpty => 'В проекте пока нет ссылок на ресурсы';
	@override String get projectInsightsActivityEmpty => 'В проекте пока нет событий';
	@override String get projectInsightsPostsEmpty => 'В привязанных каналах пока нет публикаций';
	@override String projectInsightsPostAuthor({required Object name}) => 'Опубликовано: ${name}';
	@override String get advancedFeatures => 'Расширенные функции';
	@override String get assistantEntry => 'ИИ-ассистент';
	@override String get comingSoon => 'Скоро';
	@override String get createOrJoinEnterprise => 'Создать организацию или присоединиться';
	@override String get featureComingSoon => 'Функция в разработке';
	@override String get filterDm => 'Личные сообщения';
	@override String get filterEdit => 'Изменить';
	@override String get filterEmptyTitle => 'Нет подходящих бесед';
	@override String get filterExternalChat => 'Внешние чаты';
	@override String get filterFlagged => 'С флажком';
	@override String get filterInternalChat => 'Внутренние чаты';
	@override String get filterMentions => 'Упоминания';
	@override String get filterUnread => 'Непрочитанные';
	@override String get filterUnreadEmptyTitle => 'Нет непрочитанных бесед';
	@override String get myCard => 'Моя карточка';
	@override String get orgUnverified => 'Не подтверждена';
	@override String get recordFaceChat => 'Записать личную встречу';
	@override String get smartSummary => 'Умная сводка';
	@override String get tabSchedule => 'Расписание';
	@override String get tabTodo => 'Задачи';
	@override String get takeABreak => 'Немного отдохните';
	@override String get todoEmptyTitle => 'Нет задач';
	@override String get contentProtectedPending => 'Содержимое временно скрыто, ожидается повторная авторизация';
	@override String get contentProtectedRetry => 'Проверить снова';
	@override String get contentRevoked => 'У вас больше нет доступа к этому содержимому рабочего пространства';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$ru_RU extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get alipaySuccess => 'Платёж выполнен';
	@override String get balanceSource => 'Баланс аккаунта';
	@override String get confirmPay => 'Подтвердить оплату';
	@override String get energy => 'За платёж начислено 5 г зелёной энергии';
	@override String get enterPassword => 'Введите платёжный пароль';
	@override String get huabei => 'Huabei (рассрочка)';
	@override String get paymentAmount => 'Сумма:';
	@override String get selectMethod => 'Выберите способ оплаты';
	@override String get storeName => 'Флагманский магазин информационных технологий';
}

// Path: chat.inbox
class _Translations$chat$inbox$ru_RU extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => 'Личные';
	@override String get searchHint => 'Поиск по именам или последним сообщениям';
	@override String get searchHistory => 'Поиск в истории сообщений';
	@override String get unreadEmpty => 'Нет непрочитанных или ожидающих сообщений';
	@override String get emptyFilter => 'В этой категории нет бесед';
	@override String get clearFilters => 'Показать все сообщения';
	@override String get channelLoadFailed => 'Не удалось загрузить сообщения каналов';
	@override String get notificationSettings => 'Настройки уведомлений';
	@override String get channelOnly => 'Показывать только в Каналах';
	@override String get channelOnlyDescription => 'Подписка и уведомления сохранятся. Вернуть канал в Сообщения можно на странице Каналы.';
	@override String get restoreToInbox => 'Показывать в Сообщениях';
	@override String get actionFailed => 'Не удалось выполнить действие. Повторите попытку.';
	@override String get undo => 'Отменить';
	@override String get openChannels => 'Открыть Каналы';
	@override String get channelEmptyDescription => 'Обновите подписки или восстановите скрытые каналы на странице Каналы.';
}

// Path: customerService.governance
class _Translations$customerService$governance$ru_RU extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get actionDone => 'Действие применено';
	@override String get actionFailed => 'Действие не выполнено, попробуйте позже';
	@override String get errorForbidden => 'Нет прав управления: управление поддержкой доступно только owner/admin организации';
	@override String get errorLoadFailed => 'Не удалось загрузить';
	@override String get errorNoDefaultWorkspace => 'В организации не задано рабочее пространство по умолчанию, область управления не определена';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg} (код ${code})';
	@override String get limitAdjustAction => 'Изменить квоту';
	@override String get limitAdjustTitle => 'Квота мест операторов';
	@override String get limitAtCapacity => 'Достигнут предел';
	@override String get limitCardTitle => 'Квота мест операторов';
	@override String get limitClearAction => 'Снять ограничение (без лимита)';
	@override String get limitInputLabel => 'Лимит мест (целое число; пусто = без лимита)';
	@override String get limitInvalidInput => 'Введите целое положительное число';
	@override String get limitSaved => 'Квота обновлена';
	@override String get limitUnlimited => 'Без лимита';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} мест';
	@override String get resumeAction => 'Включить оператора';
	@override String get retry => 'Повторить';
	@override String get scopeNote => 'Это раздел управления организации (owner/admin); 403 от сервера — окончательное решение по правам.';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} обращений';
	@override String get seatEnabledBadge => 'Активен';
	@override String seatIdentityLabel({required Object identity}) => 'Оператор ${identity}';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'Квота мест исчерпана: ${used}/${limit}, добавить оператора нельзя (seat_limit_exceeded)';
	@override String get seatLoadMore => 'Показать ещё';
	@override String get seatSuspendedBadge => 'Приостановлен';
	@override String get seatsEmpty => 'Мест операторов пока нет';
	@override String get seatsSectionTitle => 'Места операторов';
	@override String get suspendAction => 'Приостановить оператора';
	@override String get suspendConfirmBody => 'Приостановленный оператор не принимает новые обращения; текущие не затрагиваются, включить можно в любой момент.';
	@override String get suspendConfirmTitle => 'Приостановить этого оператора?';
	@override String get title => 'Управление поддержкой';
}

// Path: organization.common
class _Translations$organization$common$ru_RU extends Translations$organization$common$zh_CN {
	_Translations$organization$common$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'Ещё действия';
	@override String get rename => 'Переименовать';
	@override String get close => 'Закрыть';
	@override String get reload => 'Обновить';
	@override String get createFailed => 'Не удалось создать';
	@override String get addFailed => 'Не удалось добавить';
	@override String get confirmArchive => 'Подтвердить архивацию';
	@override String get forbidden403 => 'Нет прав на это действие (403)';
	@override String get noMembers => 'Пока нет участников';
	@override String get targetUidHint => 'UID другого пользователя (число)';
	@override String get uidMustBePositive => 'UID пользователя должен быть положительным целым числом';
	@override String get loading => 'Загрузка…';
	@override String get loadMore => 'Загрузить ещё';
	@override String get orgStatusPending => 'На проверке';
	@override String get orgStatusRejected => 'Проверка не пройдена';
}

// Path: organization.home
class _Translations$organization$home$ru_RU extends Translations$organization$home$zh_CN {
	_Translations$organization$home$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get createOrg => 'Создать организацию';
	@override String get orgNameLabel => 'Название организации (1-200 символов)';
	@override String createFailedWith({required Object msg, required Object code}) => 'Не удалось создать: ${msg} (${code})';
	@override String get createSubmittedPendingReview => 'Отправлено. Ожидается проверка со стороны операторов; после одобрения предприятие можно будет использовать';
	@override String get tabOrg => 'Организации';
	@override String get myInvitations => 'Мои приглашения';
	@override String get emptyHint => 'Вы пока не присоединились ни к одной организации\nПотяните вниз, чтобы обновить, или создайте организацию кнопкой справа вверху';
}

// Path: organization.detail
class _Translations$organization$detail$ru_RU extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => 'Покинуть организацию';
	@override String get leaveOrgBody => 'Вы потеряете доступ к каталогу, группам, каналам и файлам. Файлы организации сохранятся. Для повторного вступления нужно приглашение.';
	@override String get leaveFailed => 'Не удалось выйти';
	@override String get leaveOwnerHint => 'Перед выходом передайте права владельца организации';
	@override String get leaveCleanupFailed => 'Вы вышли, но локальные настройки не очищены. Перезапустите приложение и проверьте выбранное пространство';
	@override String get title => 'Об организации';
	@override String get notFound => 'Организация не найдена';
	@override String get archiveOrg => 'Архивировать организацию';
	@override String get archiveConfirmBody => 'После архивации организация переходит в режим только для чтения; все операции записи отклоняются (fail-closed), разблокировать может только восстановление (restore). Участники и данные не удаляются.';
	@override String get restoreOrg => 'Восстановить организацию';
	@override String get restoreConfirmBody => 'После восстановления организация возвращается в состояние active, запись снова открывается.';
	@override String get confirmRestore => 'Подтвердить восстановление';
	@override String get restoreFailed => 'Не удалось восстановить';
	@override String get archiveFailed => 'Не удалось архивировать';
	@override String get renameOrgTitle => 'Переименовать организацию';
	@override String get renameOrgLabel => 'Название организации (1-200 символов)';
	@override String get renameAction => 'Переименовать';
	@override String get renameFailed => 'Не удалось переименовать';
	@override String get deletionPreflight => 'Предпроверка удаления аккаунта';
	@override String get deletionPreflightDesc => 'Посмотрите, какие зависимые домены блокируют удаление этого аккаунта';
	@override String observedAt({required Object ts}) => 'Момент наблюдения: ${ts}';
	@override String factDomains({required Object domains}) => 'Затронутые зависимые домены: ${domains}';
	@override String get noBlockers => 'Нет блокирующих пунктов';
	@override String get blockers => 'Блокирующие пункты:';
	@override String get factUnavailable => 'Факты зависимых доменов недоступны, предпроверка удаления отклонена (fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => 'Предпроверка не пройдена: ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => 'Моя роль: ${role} · Статус: ${status}';
	@override String get archivedBadge => 'Организация в архиве (только чтение)';
	@override String get archivedHint => 'Во время архивации все операции записи отклоняются; доступно только восстановление';
	@override String defaultWsSet({required Object id}) => 'Workspace по умолчанию: ${id}';
	@override String get defaultWsUnset => 'Workspace по умолчанию: не задан';
	@override String get defaultWsNote => 'Только факт-указатель; не означает членства ни в каком workspace';
	@override String get memberList => 'Участники';
	@override String get memberListRestricted => 'Участники (видят только owner/admin)';
	@override String get invitationManage => 'Управление приглашениями';
	@override String get invitationManageRestricted => 'Управление приглашениями (только owner/admin)';
	@override String get deptEntry => 'Справочник отделов';
	@override String get deptEntryRestricted => 'Справочник отделов (управление — только уполномоченным ролям)';
	@override String get more => 'Ещё';
	@override String get archiveEntrySubtitle => 'Переход в режим только для чтения; можно восстановить в любой момент';
	@override String get restoreEntrySubtitle => 'Возврат в active';
}

// Path: organization.members
class _Translations$organization$members$ru_RU extends Translations$organization$members$zh_CN {
	_Translations$organization$members$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Участники';
	@override String loadMoreFailed({required Object err}) => 'Не удалось загрузить ещё: ${err}';
	@override String get changeRole => 'Изменить роль';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => 'Роль «${name}» будет изменена с ${from} на ${to}.';
	@override String get confirmChange => 'Подтвердить изменение';
	@override String get changeRoleFailed => 'Не удалось изменить роль';
	@override String get removeMember => 'Исключить участника';
	@override String removeMemberBody({required Object name}) => '«${name}» будет исключён из этой организации. Его аккаунт не будет удалён.';
	@override String get confirmRemove => 'Подтвердить исключение';
	@override String get removeFailed => 'Не удалось исключить';
	@override String get transferOwner => 'Передать права владельца';
	@override String transferOwnerBody({required Object name}) => 'У организации ровно один owner (C04): подтверждаете назначение «${name}» владельцем?\nВы будете понижены до обычного администратора/участника. Это напрямую влияет на контроль над организацией.';
	@override String get confirmTransfer => 'Подтвердить передачу';
	@override String get transferFailed => 'Не удалось передать';
	@override String get demoteToMember => 'Понизить до участника';
	@override String get promoteToAdmin => 'Повысить до администратора';
	@override String transferOwnerTo({required Object name}) => 'Передать права владельца «${name}»';
	@override String get ownerCannotChangeHere => 'Owner здесь не меняется; используйте «Передать права владельца»';
	@override String get viewDetail => 'Открыть профиль';
	@override String get suspendMember => 'Приостановить участника';
	@override String suspendBody({required Object name}) => 'Приостановить доступ ${name} к этой организации (немедленно; личный аккаунт и другие организации не затрагиваются). Можно восстановить в любой момент.';
	@override String get confirmSuspend => 'Приостановить';
	@override String get suspendFailed => 'Не удалось приостановить';
	@override String get restoreMember => 'Восстановить участника';
	@override String restoreBody({required Object name}) => 'Восстановить доступ ${name} к этой организации.';
	@override String get confirmRestoreMember => 'Восстановить';
	@override String get restoreFailed => 'Не удалось восстановить';
	@override String get offboardMember => 'Вывод (окончательно)';
	@override String offboardBody({required Object name}) => '${name} покидает эту организацию: removed — окончательное состояние, отменить нельзя; для повторного вступления потребуется новое приглашение.';
	@override String get confirmOffboard => 'Вывести';
	@override String get offboardFailed => 'Не удалось вывести';
	@override String get empty => 'Пока нет участников';
}

// Path: organization.invitations
class _Translations$organization$invitations$ru_RU extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'Пригласить участника';
	@override String get invitationCreated => 'Приглашение создано';
	@override String get tokenOnceNotice => 'Токен получения (token) показывается только один раз; сразу скопируйте и передайте его получателю вне приложения:';
	@override String get tokenCopied => 'Токен скопирован';
	@override String get copyToken => 'Скопировать токен';
	@override String inviteFailed({required Object msg, required Object code}) => 'Не удалось пригласить: ${msg} (${code})';
	@override String get acceptTitle => 'Принять приглашение';
	@override String acceptBody({required Object orgId}) => 'Приняв, вы вступите в организацию ${orgId}.\nПриглашение одноразовое; членство определяет сервер.';
	@override String get confirmAccept => 'Принять';
	@override String get acceptFailed => 'Не удалось принять';
	@override String get rejectTitle => 'Отклонить приглашение';
	@override String get rejectBody => 'После отклонения приглашение переходит в конечное состояние и больше не может быть принято.';
	@override String get confirmReject => 'Подтвердить отклонение';
	@override String get rejectFailed => 'Не удалось отклонить';
	@override String get revokeTitle => 'Отозвать приглашение';
	@override String get revokeBody => 'После отзыва приглашение переходит в конечное состояние, и целевой пользователь больше не сможет принять его по токену.';
	@override String get confirmRevoke => 'Подтвердить отзыв';
	@override String get revokeFailed => 'Не удалось отозвать';
	@override String get myInvitations => 'Мои приглашения';
	@override String get manageInvitations => 'Управление приглашениями';
	@override String get createInvitation => 'Создать приглашение';
	@override String get empty => 'Нет приглашений';
	@override String get emptyRecord => 'Записей о приглашениях нет';
	@override String orgLine({required Object orgId}) => 'Организация ${orgId}';
	@override String invitationLine({required Object invitationId}) => 'Приглашение ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => 'Цель ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => 'Нажмите на приглашение, чтобы принять его напрямую — токен не нужен;\nпосле принятия членство определяет сервер.';
	@override String get revokeAction => 'Отозвать';
	@override String get acceptAction => 'Принять приглашение';
	@override String get rejectAction => 'Отклонить';
}

// Path: organization.departments
class _Translations$organization$departments$ru_RU extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Управление отделами';
	@override String statusLine({required Object status}) => 'Статус: ${status}';
	@override String memberUidLine({required Object userId}) => 'Участник ${userId}';
	@override String get viewForbiddenDetail => 'Нет доступа к этому отделу (только действующие участники этой организации)';
	@override String get viewForbidden => 'Нет доступа (только действующие участники этой организации)';
	@override String loadFailedWith({required Object msg, required Object code}) => 'Не удалось загрузить отдел: ${msg} (${code})';
	@override String loadFailed({required Object err}) => 'Не удалось загрузить отдел: ${err}';
	@override String get createSubHere => 'Создать подотдел здесь';
	@override String get movePickParent => 'Переместить (выбрать новый родительский отдел)';
	@override String get addMemberByUid => 'Добавить участника (по UID)';
	@override String get archiveDept => 'Архивировать отдел';
	@override String get createRootDept => 'Создать корневой отдел';
	@override String get deptNameLabel => 'Название отдела';
	@override String createUnder({required Object parent}) => 'Создать внутри «${parent}»';
	@override String get renameDept => 'Переименовать отдел';
	@override String get newNameLabel => 'Новое название';
	@override String get renameFailed => 'Не удалось переименовать';
	@override String get moveDept => 'Переместить отдел';
	@override String get rootLevel => 'Корень организации';
	@override String get moveFailed => 'Не удалось переместить';
	@override String get addDeptMember => 'Добавить участника отдела';
	@override String archiveConfirmBody({required Object name}) => 'После архивации «${name}» отдел переходит в режим только для чтения (членство сохраняется).';
	@override String get archiveFailed => 'Не удалось архивировать';
	@override String get emptyWithHint => 'Отделов пока нет — создайте первый кнопкой справа вверху';
	@override String get empty => 'Пока нет отделов';
	@override String get emptySubtitle => 'Модель совместительства: один участник может состоять в нескольких отделах; участник отдела сначала должен быть участником этой организации.';
	@override String get casConflictHint => 'Отдел был изменён параллельно; актуальное дерево отделов обновлено, повторите попытку.';
	@override String expandNode({required Object name}) => 'Развернуть «${name}»';
	@override String collapseNode({required Object name}) => 'Свернуть «${name}»';
	@override String removeMemberUid({required Object userId}) => 'Убрать участника ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'Участник ${userId} будет убран из «${name}». Его членство в организации и роли в других отделах не затрагиваются (модель совместительства).';
	@override String get removeMemberFailed => 'Не удалось убрать участника из отдела';
	@override String get confirmRemoveMember => 'Подтвердить удаление';
	@override String setDeptAdmin({required Object userId}) => 'Назначить ${userId} админом отдела';
	@override String unsetDeptAdmin({required Object userId}) => 'Снять права админа отдела с ${userId}';
	@override String get setAdminFailed => 'Не удалось настроить админа отдела';
	@override String get memberGovernActions => 'Действия управления участниками';
}

// Path: organization.picker
class _Translations$organization$picker$ru_RU extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Переключить предприятие';
	@override String get switchEnterprise => 'Переключить предприятие';
	@override String get switchFailed => 'Не удалось переключиться';
	@override String get switchFailedRecovered => 'Не удалось переключиться; предыдущий выбор восстановлен';
	@override String get noneSelected => 'Предприятие не выбрано';
	@override String get emptyHint => 'Вы ещё не вступили ни в одно предприятие.\nНажмите «Вступить в предприятие» ниже и введите код приглашения';
	@override String get joinEnterprise => 'Вступить в предприятие';
	@override String get joinOrgIdLabel => 'ID предприятия';
	@override String get joinOrgIdHint => 'Получите у администратора предприятия (числовой ID)';
	@override String get joinOrgIdInvalid => 'Введите корректный ID предприятия (число)';
	@override String get joinCodeLabel => 'Код приглашения предприятия';
	@override String get joinSubmit => 'Вступить';
	@override String get joinInvalidCode => 'Код приглашения предприятия недействителен или отозван';
	@override String get joinExpiredCode => 'Срок действия кода приглашения предприятия истёк';
	@override String joinFailed({required Object msg}) => 'Не удалось вступить: ${msg}';
	@override String get joinScanQr => 'Войти по QR-коду';
	@override String get joinCodeOnlyHint => 'Введите 8-значный код приглашения';
	@override String get joinConfirmTitle => 'Подтвердите вход';
	@override String joinConfirmWith({required Object name}) => 'Вы собираетесь присоединиться к «${name}»';
	@override String joinConfirmWithRole({required Object name, required Object role}) => 'Вступить в «${name}» в роли ${role}?';
	@override String get joinRoleMember => 'Обычный участник';
	@override String get joinRoleAdmin => 'Администратор';
	@override String get joinConfirmSubmit => 'Присоединиться';
	@override String get joinBack => 'Назад';
	@override String get joinQrHint => 'Наведите на QR-код приглашения в организацию';
	@override String get joinQrInvalid => 'Это не QR-код приглашения в организацию';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$ru_RU extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Пригласить коллег';
	@override String get tabInvite => 'Пригласить';
	@override String get tabPossible => 'Возможные коллеги';
	@override String get wechatInvite => 'Пригласить через WeChat';
	@override String get wechatInviteHint => 'Отправьте код приглашения друзьям в WeChat; вход через imboy';
	@override String get faceToFace => 'Пригласить лично';
	@override String get faceToFaceHint => 'Отсканируйте QR-код или введите код приглашения';
	@override String get fromWechatGroup => 'Добавить из групп WeChat';
	@override String get fromWechatGroupHint => 'Поделитесь кодом приглашения в группе WeChat';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] приглашает вас в imboy\nКод приглашения: ${code} (действует 7 дней)\nПрисоединиться по ссылке: ${inviteUrl}\nОткройте приложение imboy и введите код в разделе «Контакты → Присоединиться к организации»';
	@override String get shareToWechat => 'Поделиться приглашением в WeChat';
	@override String get copyInviteCode => 'Скопировать код приглашения';
	@override String get codeValidityHint => 'Код приглашения действует 7 дней; при перевыпуске старый код отзывается сразу';
	@override String get possibleLoadFailed => 'Не удалось загрузить возможных коллег, повторите попытку';
	@override String get revokeFailed => 'Не удалось отозвать, повторите позже';
	@override String get guideCodeMissing => 'Активного кода приглашения нет; сначала попросите администратора его создать';
	@override String get possibleEmptyCta => 'Пригласить коллег';
	@override String get codeLoadFailed => 'Не удалось загрузить код приглашения, повторите попытку';
	@override String get codeMissingHint => 'Активного кода приглашения нет; сгенерируйте его';
	@override String get generateCode => 'Сгенерировать код';
	@override String get generateForbidden => 'Только администраторы могут создавать код приглашения';
	@override String get possibleEmpty => 'Нет ожидающих коллег';
	@override String get possibleEmptyHint => 'Пригласите своих коллег';
	@override String invitedBy({required Object name}) => 'Приглашение от ${name}';
	@override String invitedAt({required Object time}) => 'Приглашение: ${time}';
	@override String get revoke => 'Отозвать';
	@override String get revokeTitle => 'Отозвать приглашение';
	@override String revokeBody({required Object name}) => 'Отозвать приглашение для «${name}»?';
	@override String get revoked => 'Приглашение отозвано';
	@override String get groupStep1 => 'Поделитесь кодом приглашения в вашей группе WeChat';
	@override String get groupStep2 => 'Коллеги копируют код и открывают приложение imboy';
	@override String get groupStep3 => 'Введите код в разделе «Контакты → Присоединиться к организации»';
	@override String codeLabelWith({required Object code}) => 'Код приглашения: ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$ru_RU extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => 'QR-код организации';
	@override String get title => 'Пригласить участников';
	@override String get entryHint => 'Покажите QR-код или поделитесь кодом — другие присоединятся сканированием или вводом';
	@override String get scanHint => 'Другие сканируют этот код сканером imboy, чтобы присоединиться к организации';
	@override String get codeLabel => 'Код приглашения в организацию';
	@override String expiresWith({required Object date}) => 'Действителен до ${date}';
	@override String get generate => 'Создать код приглашения';
	@override String get generateFirst => 'Активного кода нет. Созданный код действует 7 дней; присоединиться можно сканированием или вводом.';
	@override String get regenerate => 'Пересоздать';
	@override String get regenerateTitle => 'Пересоздать код приглашения?';
	@override String get regenerateBody => 'Текущий код будет отозван немедленно; уже отправленные QR-коды и коды перестанут работать.';
	@override String get generateFailed => 'Не удалось создать код, попробуйте позже';
	@override String get loadFailed => 'Не удалось загрузить код приглашения';
	@override String get notAdmin => 'Управлять кодами может только владелец/админ организации';
	@override String get copyCode => 'Копировать код';
	@override String get copied => 'Код приглашения скопирован';
	@override String get inviteDisabledPending => 'Предприятие ожидает проверки; приглашать участников можно будет только после одобрения';
}

// Path: organization.directory
class _Translations$organization$directory$ru_RU extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => 'Прямые подчинённые';
	@override String get structureSection => 'Структура организации';
	@override String get title => 'Справочник';
	@override String get deptSection => 'Отделы';
	@override String get allMembersSection => 'Все участники';
	@override String get membersRestricted => 'Полный список участников доступен только администраторам предприятия; раскройте отдел, чтобы увидеть его участников.';
	@override String get imProfileEntry => 'Открыть профиль IM';
	@override String get myDepartmentsSection => 'Мои отделы';
	@override String get membersSection => 'Участники';
	@override String memberCountWith({required Object count}) => '${count} чел.';
	@override String get searchHint => 'Поиск отделов или участников';
	@override String get emptyDepartments => 'Нет подотделов';
	@override String get emptyMembers => 'Нет участников';
	@override String get emptySearch => 'Ничего не найдено';
	@override String get switchVerifyFailed => 'Целевая организация недоступна, либо вы больше не её участник';
	@override String get switchShellFailed => 'Не удалось загрузить рабочие пространства новой организации';
	@override String get inviteColleaguesRow => 'Пригласить коллег...';
	@override String memberTotal({required Object count}) => 'Всего участников: ${count}';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$ru_RU extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => 'Роль в компании';
	@override String get roleRestricted => 'Доступно только администраторам компании';
	@override String get accountLabel => 'Учётная запись';
	@override String get joinedLabel => 'Дата присоединения';
	@override String get workspacesTitle => 'Доступные рабочие пространства';
	@override String get workspacesEmpty => 'У этого участника пока нет рабочих пространств в компании';
	@override String get workspacesFailed => 'Не удалось загрузить доступные рабочие пространства';
}

// Path: organization.manage
class _Translations$organization$manage$ru_RU extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'Переименовать рабочее пространство';
	@override String renameWorkspaceTitle({required Object name}) => 'Переименовать «${name}»';
	@override String get wsMembersEntry => 'Управление участниками';
	@override String get renameGroup => 'Переименовать';
	@override String renameGroupTitle({required Object name}) => 'Переименовать «${name}»';
	@override String get groupGovernance => 'Участники и роли';
	@override String get renameChannel => 'Переименовать';
	@override String get channelAdmins => 'Администраторы';
	@override String get channelSubscribersEntry => 'Подписчики';
	@override String get entry => 'Управление предприятием';
	@override String get entryRestricted => 'Управление предприятием (только администраторы)';
	@override String get title => 'Управление предприятием';
	@override String get orgNotFound => 'Предприятие не найдено или недоступно для просмотра';
	@override String roleLine({required Object role}) => 'Моя роль: ${role}';
	@override String get readOnlyHint => 'Данные только для чтения; управляющие действия доступны владельцу или администратору';
	@override String get workspaceOwnerHint => 'Здесь показаны только ваши рабочие пространства; действия уровня предприятия (создание пространства, назначение по умолчанию) доступны владельцу или администратору.';
	@override String get forbiddenTitle => 'Нет прав на управление';
	@override String get forbiddenBody => 'Управление предприятием доступно только владельцу и администраторам. Попросите администратора изменить вашу роль.';
	@override String get workspaceSection => 'Рабочие пространства';
	@override String get createWorkspace => 'Создать рабочее пространство';
	@override String get workspaceNameHint => 'Название рабочего пространства';
	@override String get workspaceEmpty => 'Рабочих пространств пока нет';
	@override String get workspaceEmptyHint => 'Вы ещё не вступили ни в одно рабочее пространство этого предприятия. Создайте его в правом верхнем углу.';
	@override String get workspaceScopeNote => 'Показаны только рабочие пространства, в которые вы вступили; остальные пространства предприятия здесь не отображаются.';
	@override String get defaultBadge => 'Пространство по умолчанию';
	@override String get notDefaultBadge => 'Не по умолчанию';
	@override String get archivedBadge => 'В архиве';
	@override String get ownerBadge => 'Я владелец';
	@override String get memberBadge => 'Я участник';
	@override String get setDefault => 'Сделать пространством по умолчанию';
	@override String get archiveWorkspace => 'Архивировать пространство';
	@override String archiveWorkspaceTitle({required Object name}) => 'Архивировать «${name}»?';
	@override String get archiveWorkspaceBody => 'После архивации пространство становится доступным только для чтения, а его группы и каналы перестают принимать записи. Если это пространство по умолчанию, сначала назначьте замену. Архивацию можно отменить.';
	@override String get restoreWorkspace => 'Восстановить пространство';
	@override String get resourceSection => 'Группы и каналы';
	@override String get resourceNeedsWorkspace => 'Для управления группами и каналами сначала нужно рабочее пространство.';
	@override String resourceLoadFailed({required Object err}) => 'Не удалось загрузить: ${err}';
	@override String get retry => 'Повторить';
	@override String get groupSection => 'Группы предприятия';
	@override String get createGroup => 'Создать группу';
	@override String get creationRecoveryUnavailable => 'Результат создания неизвестен, повторите позже';
	@override String groupCreatedRenamePending({required Object gid}) => 'Группа создана (ID: ${gid}); имя не сохранено';
	@override String get groupNameHint => 'Название группы';
	@override String get groupEmpty => 'Групп предприятия пока нет';
	@override String groupMembers({required Object count}) => 'Участников: ${count}';
	@override String get dissolveGroup => 'Распустить группу';
	@override String dissolveGroupTitle({required Object name}) => 'Распустить «${name}»?';
	@override String get dissolveGroupBody => 'Роспуск необратим: участие прекращается, но история сообщений и записи аудита сохраняются.';
	@override String get channelSection => 'Каналы предприятия';
	@override String get createChannel => 'Создать канал';
	@override String get channelNameHint => 'Название канала';
	@override String get channelPolicyNote => 'Каналы предприятия всегда бесплатные и непубличные: они не попадают в общий поиск, участники подписываются через рабочее пространство.';
	@override String get channelEmpty => 'Каналов предприятия пока нет';
	@override String channelSubscribers({required Object count}) => 'Подписчиков: ${count}';
	@override String get createChannelFailed => 'Не удалось создать канал';
	@override String get archiveChannel => 'Архивировать канал';
	@override String archiveChannelTitle({required Object name}) => 'Архивировать «${name}»?';
	@override String get archiveChannelBody => 'После архивации канал исчезает из публичных разделов и больше не виден участникам. Архивацию можно отменить.';
	@override String get restoreChannel => 'Восстановить';
	@override String get archivedChannelSection => 'Архивные каналы';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$ru_RU extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'Открыть справочник';
	@override String get loadFailed => 'Не удалось загрузить данные организации';
}

// Path: organization.hub
class _Translations$organization$hub$ru_RU extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get sectionResources => 'Ресурсы организации';
	@override String get sectionAdmin => 'Зона администратора';
	@override String get zoneMembers => 'Участники';
	@override String get zoneMembersDesc => 'Справочник · просмотр по отделам';
	@override String get zoneDepartments => 'Отделы';
	@override String get zoneDepartmentsDesc => 'Структура и каталог отделов';
	@override String get zoneGroups => 'Группы';
	@override String get zoneGroupsDesc => 'Группы организации · через консоль управления';
	@override String get zoneChannels => 'Каналы';
	@override String get zoneChannelsDesc => 'Каналы организации · через консоль управления';
	@override String get zoneTools => 'Инструменты';
	@override String get zoneToolsDesc => 'Рабочие пространства · проекты и совместная работа';
	@override String get zoneOrgTools => 'Корпоративные инструменты';
	@override String get zoneOrgToolsDesc => 'Проекты и задачи рабочих пространств, доступных в этой организации';
	@override String get adminMembers => 'Управление участниками';
	@override String get adminMembersDesc => 'Роли · удаление участников';
	@override String get adminInvitations => 'Управление приглашениями';
	@override String get adminInvitationsDesc => 'Создание и отзыв приглашений';
	@override String get adminManage => 'Управление организацией';
	@override String get adminManageDesc => 'Рабочие пространства · группы · каналы';
	@override String get adminCsGovernance => 'Управление поддержкой';
	@override String get adminCsGovernanceDesc => 'Квота мест · включение/приостановка операторов';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$ru_RU extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'Участники пространства · ${ws}';
	@override String get invite => 'Пригласить участников';
	@override String get inviteHint => 'Приглашение через существующий мастер (только владелец пространства)';
	@override String get readOnlyHint => 'Просмотр без записи; записи доступны только владельцу пространства.';
	@override String memberCount({required Object count}) => 'Участников: ${count}';
	@override String get notFound => 'Рабочее пространство не найдено или недоступно';
	@override String get roleOwner => 'Владелец';
	@override String get roleMember => 'Участник';
	@override String get roleGuest => 'Гость';
	@override String get changeRole => 'Изменить роль';
	@override String get setRoleMember => 'Назначить участником';
	@override String get setRoleGuest => 'Назначить гостем';
	@override String get transferOwner => 'Передать владельца';
	@override String transferOwnerTitle({required Object name}) => 'Передать владельца «${name}»?';
	@override String get transferOwnerBody => 'После передачи вы перестанете быть владельцем; права управления перейдут другому человеку и могут быть возвращены.';
	@override String get removeMember => 'Удалить участника';
	@override String removeTitle({required Object name}) => 'Удалить «${name}»?';
	@override String get removeBody => 'Участник покинет пространство; если он владеет проектами или имеет незавершённые задачи, сервер отклонит операцию и перечислит конфликты.';
	@override String get archivedReadOnly => 'Пространство в архиве: записи управления отключены сервером.';
}

// Path: organization.tools
class _Translations$organization$tools$ru_RU extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Корпоративные инструменты';
	@override String titleWithOrg({required Object name}) => '${name} · Корпоративные инструменты';
	@override String get scopeNote => 'Показаны только пространства этой организации, в которые вы вступили, и их проекты; задачи и вехи — внутри страницы проекта.';
	@override String get archivedNote => 'Организация в архиве: раздел инструментов только для чтения.';
	@override String get workspaceEmpty => 'Нет вступленных пространств';
	@override String get workspaceEmptyHint => 'Пространства этой организации, в которые вы не вступили, здесь не отображаются.';
	@override String projectCount({required Object count}) => 'Проектов: ${count}';
	@override String get projectsEmpty => 'Проектов пока нет';
	@override String projectsError({required Object err}) => 'Не удалось загрузить проекты: ${err}';
	@override String get moreInWorkspaceShell => 'Все рабочие пространства';
	@override String get moreInWorkspaceShellHint => 'Открыть глобальный переключатель пространств (между организациями).';
}

// Path: organization.chart
class _Translations$organization$chart$ru_RU extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => 'Увеличить';
	@override String get zoomOut => 'Уменьшить';
	@override String get fit => 'По размеру окна';
	@override String get expand => 'Развернуть отделы';
	@override String get collapse => 'Свернуть отделы';
	@override String get gestureHint => 'Перетаскивайте для просмотра · Масштаб щипком';
	@override String directMembers({required Object count}) => 'Прямые подчинённые: ${count}';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$ru_RU extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$ru_RU._(TranslationsRuRu root) : this._root = root, super.internal(root);

	final TranslationsRuRu _root; // ignore: unused_field

	// Translations
	@override String get switchSpace => 'Переключить пространство';
	@override String get personalSpace => 'Личное пространство';
	@override String get enterpriseSpaces => 'Корпоративные пространства';
	@override String get currentSpace => 'Текущее пространство';
	@override String get enterpriseInfo => 'Данные организации';
	@override String get collaborationSpace => 'Пространства для совместной работы';
	@override String get groupContent => 'Контент групп';
	@override String get groupCollaboration => 'Совместная работа в группах';
	@override String get defaultWorkspace => 'Рабочее пространство по умолчанию';
	@override String get defaultAvailable => 'Настроено';
	@override String get defaultUnknown => 'Временно недоступно';
	@override String get defaultHint => 'Чтобы войти, присоединитесь к соответствующему рабочему пространству. Настройка по умолчанию не даёт доступ автоматически.';
	@override String get accountCheck => 'Проверки перед удалением аккаунта';
	@override String workspaceContext({required Object name}) => 'Рабочее пространство: ${name}';
	@override String get noIntro => 'Описание отсутствует';
	@override String get cleanupRecordLabel => 'Записи';
	@override String get cleanupResourcesTruncated => 'Показаны первые 20; после обработки обновите страницу и проверьте остальное.';
	@override String get openPersonalTalkRecords => 'Открыть личные записи встреч';
	@override String get talkRecordCleanupPendingBody => 'Запись удалена, но очистка файлов не завершена. Доступен фактический прогресс; правила хранения и защиты обработки пропустить вручную нельзя.';
	@override String get talkRecordCleanupPendingTitle => 'Идёт очистка аудиофайлов';
	@override String get talkRecordOrganizationOwnerPendingBody => 'Сначала передайте ответственность за записи встреч организации. Передача не снимает исторические ссылки на удостоверение автоматически.';
	@override String get talkRecordOrganizationOwnerPendingTitle => 'Записи встреч организации не переданы';
	@override String get talkRecordPersonalPendingBody => 'Сначала разберите личные записи встреч, затем повторно проверьте условия удаления аккаунта.';
	@override String get talkRecordPersonalPendingTitle => 'Требуется разбор личных записей';
	@override String get talkRecordRetainedIdentityPendingBody => 'Исторические записи всё ещё ссылаются на это удостоверение — удаление аккаунта пока не завершить. Передача записей не гарантирует снятие этих ссылок.';
	@override String get talkRecordRetainedIdentityPendingTitle => 'Требуется проверка исторических ссылок';
	@override String get unknownBlockerTitle => 'Есть ещё незавершённые пункты';
	@override String get viewTalkRecordCleanup => 'Посмотреть прогресс очистки';
}

/// The flat map containing all translations for locale <ru-RU>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsRuRu {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'Аккаунт',
			'account.accountSecurity' => 'Безопасность аккаунта',
			'account.avatar' => 'Аватар',
			'account.accountSecurityEnhance' => 'Повысить безопасность аккаунта',
			'account.bindMobile' => 'Привязать мобильный',
			'account.bindMobileFor' => 'Для входа, восстановления пароля и уведомлений',
			'account.linkEmail' => 'Связать электронную почту',
			'account.linkEmailFor' => 'Для входа, проверки личности и получения счетов',
			'account.codeSentToEmail' => 'Код подтверждения отправлен на электронную почту',
			'account.codeSentToMobile' => 'Код подтверждения отправлен на мобильный',
			'account.currentDevice' => 'Текущее устройство',
			'account.deviceAvailableSpace' => 'Доступное место на устройстве',
			'account.deviceList' => 'Список устройств',
			'account.deviceName' => 'Имя устройства',
			'account.deviceType' => 'Тип устройства',
			'account.deviceUsedSpace' => 'Использованное место на устройстве',
			'account.email' => 'Электронная почта',
			'account.forgotPassword' => 'Забыли пароль?',
			'account.gender' => 'Пол',
			'account.groupQrcode' => 'QR-код группы',
			'account.hintLoginAccount' => 'Аккаунт/Эл. почта',
			'account.logOut' => 'Выйти',
			'account.areYouSureLogOut' => 'Вы уверены, что хотите выйти?',
			'account.login' => 'Войти',
			'account.loginDeviceManagement' => 'Управление устройствами входа',
			'account.loginEmail' => 'Эл. почта для входа',
			'account.logoutAccount' => 'Удалить аккаунт',
			'account.mobile' => 'Мобильный',
			'account.mobileQuickLogin' => 'Быстрый вход',
			'account.myAccount' => 'Мой аккаунт',
			'account.myQrcode' => 'Мой QR-код',
			'account.newPassword' => 'Новый пароль',
			'account.newlyRegisteredPeople' => 'Недавно зарегистрированные',
			'account.nickname' => 'Никнейм',
			'account.nicknameHint' => 'Введите никнейм',
			'account.password' => 'Пароль',
			'account.recoverPassword' => 'Восстановить пароль',
			'account.birthday' => 'Дата рождения',
			'account.region' => 'Регион',
			'account.retypePassword' => 'Введите пароль снова',
			'account.scanQrCode' => 'Сканировать QR-код',
			'account.setNickname' => 'Установить никнейм',
			'account.signature' => 'Подпись',
			'account.signup' => 'Регистрация',
			'account.sourceQrcode' => 'Добавить через сканирование',
			'account.changeEmail' => 'Изменить эл. почту',
			'account.bindEmail' => 'Привязать эл. почту',
			'account.currentEmail' => 'Текущая эл. почта',
			'account.setPassword' => 'Установить пароль',
			'account.setLoginPassword' => 'Установить пароль для входа',
			'account.enhanceAccountSecurity' => 'Повысить безопасность аккаунта',
			'account.passwordLengthRequirement' => 'Пароль: 4-32 символа',
			'account.passwordMinLength' => ({required Object min}) => 'Пароль должен быть не менее ${min} символов',
			'account.pleaseEnterPassword' => 'Пожалуйста, введите пароль',
			'account.changeMobile' => 'Изменить мобильный',
			'account.currentMobile' => 'Текущий мобильный',
			'account.newMobile' => 'Новый мобильный',
			'account.enterMobileHint' => 'Введите номер мобильного',
			'account.privacyLogoutAccount' => 'Удалить аккаунт',
			'account.wallet' => 'Кошелёк',
			'account.changeLoginPassword' => 'Изменить пароль для входа',
			'account.otherDevice' => 'Другое устройство',
			'account.loginPassword' => 'Пароль для входа',
			'account.loginPasswordDesc' => 'Используется для входа в аккаунт IMBoy',
			'account.oldPassword' => 'Старый пароль',
			'account.enterOldPassword' => 'Пожалуйста, введите старый пароль',
			'account.enterNewPassword' => 'Пожалуйста, введите новый пароль',
			'account.enterNewPasswordAgain' => 'Пожалуйста, введите новый пароль ещё раз',
			'account.myQRCode' => 'Мой QR-код',
			'account.profile' => 'Профиль',
			'account.setGender' => 'Установить пол',
			'account.setBirthday' => 'Установить дату рождения',
			'account.nicknameRules' => '• 2–24 символа • Нельзя только пробелы или только эмодзи • Нельзя чувствительные слова • После изменения отображается во всех чатах',
			'account.refreshDeviceKey' => 'Обновить ключ устройства',
			'account.refreshDeviceKeyHint' => 'Если сообщения не расшифровываются, обновите ключ этой кнопкой',
			'account.refreshingDeviceKey' => 'Обновление ключа устройства...',
			'account.deviceKeyRefreshed' => 'Ключ устройства обновлён',
			'account.rechargeTitle' => 'Пополнение',
			'account.rechargeAmountHint' => 'Введите сумму пополнения (юаней), 0.01–10000',
			'account.rechargeAmountExample' => 'Например: 100',
			'account.e2eeDeviceIdLabel' => 'ID устройства',
			'account.webQRLoginTitle' => 'Вход по QR-коду',
			'account.webQRLoginHint' => 'Отсканируйте QR-код приложением ImBoy на телефоне',
			'account.webSwitchToPassword' => 'Войти по паролю',
			'account.webPasswordLoginTitle' => 'Вход по аккаунту',
			'account.webAccountHint' => 'Введите аккаунт/телефон/email',
			'account.webPasswordHint' => 'Введите пароль',
			'account.pleaseRelogin' => 'Войдите заново',
			'account.otherLoginMethods' => 'Другие способы входа',
			'account.logoutCancelRequest' => 'Отменить заявку на удаление',
			'account.logoutCancelledNote' => 'Заявка на удаление отменена',
			'account.logoutPendingBanner' => ({required Object date}) => 'Заявка на удаление подана, ожидаемое завершение — ${date}',
			'account.logoutPendingHeader' => 'Статус заявки на удаление',
			'account.logoutRetainedHeader' => 'О хранении данных',
			'account.logoutRetainedNote' => 'После удаления: журналы аудита и финансовые записи хранятся и анонимизируются в соответствии с законом; ваши группы/рабочие пространства/каналы будут сначала переданы преемникам',
			'account.payCancelled' => 'Оплата отменена',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodComingSoon' => 'Этот способ оплаты скоро станет доступен',
			'account.payMethodMock' => 'Тестовая оплата (среда разработки)',
			'account.payMethodTitle' => 'Выбор способа оплаты',
			'account.payMethodWallet' => 'Баланс кошелька',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.alipaySim.alipaySuccess' => 'Платёж выполнен',
			'account.alipaySim.balanceSource' => 'Баланс аккаунта',
			'account.alipaySim.confirmPay' => 'Подтвердить оплату',
			'account.alipaySim.energy' => 'За платёж начислено 5 г зелёной энергии',
			'account.alipaySim.enterPassword' => 'Введите платёжный пароль',
			'account.alipaySim.huabei' => 'Huabei (рассрочка)',
			'account.alipaySim.paymentAmount' => 'Сумма:',
			'account.alipaySim.selectMethod' => 'Выберите способ оплаты',
			'account.alipaySim.storeName' => 'Флагманский магазин информационных технологий',
			'account.bindAlipay' => 'Привязать Alipay',
			'account.unbindAlipay' => 'Отвязать',
			'account.confirmUnbindAlipay' => 'Подтвердить отвязку',
			'account.loginHistoryTitle' => 'История входов',
			'account.loginHistorySelected' => ({required Object account}) => 'Выбранная учётная запись: ${account}',
			'account.loginHistoryChooseToClear' => 'Выберите сохранённую учётную запись для очистки её данных',
			'account.loginHistoryClear' => 'Очистить данные выбранной учётной записи на устройстве',
			'account.loginHistoryClearTitle' => 'Очистить данные этой учётной записи на устройстве?',
			'account.loginHistoryClearConfirm' => 'Подтвердить очистку',
			'account.loginHistoryClearBody' => ({required Object account}) => 'Удалить все локальные данные учётной записи «${account}» на этом устройстве? После очистки потребуется снова войти. Учётная запись и её данные на сервере не будут удалены.',
			'account.loginHistoryClearFailed' => 'Очистка не завершена',
			'account.loginHistoryIdentityUnavailable' => 'Войдите в эту учётную запись один раз, затем выйдите и повторите попытку. По старой записи нельзя надёжно определить учётную запись, поэтому данные не удалены.',
			'account.loginHistoryCleanupBusy' => 'Выйдите из текущей учётной записи и дождитесь завершения операций входа или очистки, затем повторите попытку.',
			'account.loginHistorySharedData' => 'Эта учётная запись использует общие локальные данные с другой средой входа, поэтому пока нельзя очистить её отдельно.',
			'account.loginHistoryOwnershipUnavailable' => 'На устройстве есть старые общие данные, которые нельзя надёжно отнести к конкретной учётной записи. Данные не были удалены. Сначала разберитесь с этими старыми данными, затем повторите попытку, чтобы не затронуть другие учётные записи.',
			'account.switchAccount' => 'Сменить аккаунт',
			'agent.plazaTitle' => 'ИИ-ассистенты',
			'agent.transparencyBanner' => 'Все участники здесь — ИИ-ассистенты с чётко обозначенным статусом. В зашифрованных чатах — только настоящие люди.',
			'agent.searchHint' => 'Поиск ассистентов',
			'agent.emptyTitle' => 'Пока нет ИИ-ассистентов. Загляните позже.',
			'agent.searchEmpty' => 'Нет подходящих ассистентов',
			'agent.sendMessage' => 'Написать',
			'agent.badgeAi' => 'ИИ',
			'agent.badgeOfficial' => 'Официальный',
			'agent.badgeAiA11y' => 'ИИ-ассистент',
			'agent.badgeOfficialA11y' => 'Официальный аккаунт',
			'agent.legacyBotGoPlaza' => 'Перейти в ИИ-ассистенты',
			'agent.legacyBotMigrated' => 'Этот вход для ботов обновлён. Общайтесь с ассистентами в разделе ИИ-ассистенты',
			'agentTask.title' => 'ИИ-задачи',
			'agentTask.working' => 'Выполняется',
			'agentTask.submitted' => 'Отправлено',
			'agentTask.progress' => 'В процессе',
			'agentTask.completed' => 'Завершено',
			'agentTask.failed' => 'Ошибка выполнения',
			'agentTask.cancelled' => 'Отменено',
			'agentTask.awaitingApproval' => 'Ожидает утверждения',
			'agentTask.approve' => 'Утвердить',
			'agentTask.reject' => 'Отклонить',
			'appeal.title' => 'Меры и обжалование',
			'appeal.actionsSection' => 'Меры в отношении меня',
			'appeal.actionsEmpty' => 'Мер нет',
			'appeal.appealsSection' => 'Мои обжалования',
			'appeal.appealsEmpty' => 'Обжалований нет',
			'appeal.dialogTitle' => 'Подать обжалование',
			'appeal.reasonPlaceholder' => 'Укажите причину (обязательно)',
			'appeal.submit' => 'Отправить',
			'appeal.submitFailed' => 'Не удалось отправить',
			'appeal.appealedTag' => 'Обжаловано',
			'appeal.appealableTag' => 'Можно обжаловать',
			'appeal.actionWarning' => 'Предупреждение',
			'appeal.actionGroupMute' => 'Мут в группе',
			'appeal.actionGroupKick' => 'Исключён из группы',
			'appeal.actionReject' => 'Контент отклонён',
			'appeal.actionAccountRestrict' => 'Аккаунт ограничен',
			'appeal.actionContentRemoval' => 'Контент удалён',
			'appeal.statusPending' => 'На рассмотрении',
			'appeal.statusAccepted' => 'Отменено',
			'appeal.statusRejected' => 'Оставлено',
			'appeal.allClearTitle' => 'Всё в порядке',
			'appeal.allClearSubtitle' => 'Меры против вас отсутствуют, подавать апелляцию не требуется.',
			'attachmentManager.allChannels' => 'Все каналы',
			'attachmentManager.allGroups' => 'Все группы',
			'attachmentManager.allPeople' => 'Все загрузившие',
			'attachmentManager.cacheAction' => 'Очистить временный кэш',
			'attachmentManager.cacheConfirmBody' => 'Будут очищены временные загрузки и предпросмотры; история чатов, ключи шифрования и корпоративные облачные вложения не удаляются. Часть содержимого при повторном просмотре загрузится заново.',
			'attachmentManager.cacheConfirmTitle' => 'Очистить временный кэш?',
			'attachmentManager.cacheFailed' => 'Не удалось очистить кэш, попробуйте позже',
			'attachmentManager.centerHint' => 'Поиск вложений групп, каналов и очных разговоров, доступных вам в этом пространстве.',
			'attachmentManager.clearFilters' => 'Сбросить фильтры',
			'attachmentManager.clearFiltersAction' => 'Сбросить фильтры',
			'attachmentManager.dateRange' => 'Период',
			'attachmentManager.emptyHint' => 'Попробуйте изменить запрос или фильтры',
			'attachmentManager.emptyLocal' => 'Нет вложений, доступных на устройстве',
			'attachmentManager.emptySearch' => 'Подходящих вложений не найдено',
			'attachmentManager.enterpriseBoundary' => 'Вложения с отметкой «Корпоративное хранение» остаются в облаке организации и не удаляются при очистке кэша или истории чатов; доступ по-прежнему определяется правами исходной группы, канала или записи встречи.',
			'attachmentManager.enterpriseHint' => 'Выберите группу текущего пространства, чтобы просмотреть её облачные файлы.',
			'attachmentManager.enterpriseRetained' => 'Корпоративное хранение',
			'attachmentManager.enterpriseTitle' => 'Вложения организации',
			'attachmentManager.enterpriseUnmanaged' => 'Хранение не оформлено',
			'attachmentManager.governanceAction' => 'Управление вложениями',
			'attachmentManager.governanceExtendAction' => 'Продлить хранение',
			'attachmentManager.governanceExtendUntil' => 'Продлить хранение до',
			'attachmentManager.governanceHoldAction' => 'Установить удержание',
			'attachmentManager.governanceHoldReason' => 'Причина удержания (до 200 символов)',
			'attachmentManager.governancePhysicalPending' => 'Согласие на очистку не означает удаления файла; фактический прогресс смотрите в статусе очистки.',
			'attachmentManager.governancePurgeAction' => 'Согласовать очистку',
			'attachmentManager.governancePurgeApproved' => 'Очистка согласована',
			'attachmentManager.governancePurgeConfirm' => 'Согласовать очистку вложения? Решение необратимо; для запуска очистки должны пройти все защиты по ссылкам, загрузке и обработке.',
			'attachmentManager.governanceRefreshConflict' => 'Версия записи изменилась. Обновите, сверьте и отправьте снова.',
			'attachmentManager.governanceReleaseHoldAction' => 'Снять удержание',
			'attachmentManager.groupSource' => 'Вложения группы',
			'attachmentManager.loadFailed' => 'Не удалось загрузить вложения, повторите',
			'attachmentManager.loadMore' => 'Показать ещё',
			'attachmentManager.localOnly' => 'Локальный индекс сообщений',
			'attachmentManager.moreFailed' => 'Не удалось загрузить ещё, повторите позже.',
			'attachmentManager.openSource' => 'Открыть исходное сообщение',
			'attachmentManager.organizationCenterHint' => 'Поиск доступных вам вложений организации, включая записи встреч вне рабочих пространств.',
			'attachmentManager.personSearch' => 'Имя, аккаунт или номер загрузившего',
			'attachmentManager.personalBoundary' => 'Видимость на устройстве — не облачная резервная копия. Очистка кэша сохраняет индекс сообщений; после удаления истории чата автоматического восстановления нет. Для зашифрованного содержимого нужен доступный ключ.',
			'attachmentManager.personalHint' => 'Поиск вложений по локальной истории чатов; нажмите файл, чтобы вернуться к исходному сообщению.',
			'attachmentManager.personalTitle' => 'Вложения на устройстве',
			'attachmentManager.resultCount' => ({required Object count}) => 'Всего вложений: ${count}',
			'attachmentManager.retryAction' => 'Повторить',
			'attachmentManager.searchGroupsHint' => 'Поиск групп',
			'attachmentManager.searchHint' => 'Поиск по имени вложения',
			'attachmentManager.selectChannelTitle' => 'Выбор канала',
			'attachmentManager.selectGroupTitle' => 'Выбор группы',
			'attachmentManager.sourceAll' => 'Все источники',
			'attachmentManager.sourceChannels' => 'Каналы',
			'attachmentManager.sourceGroups' => 'Группы',
			'attachmentManager.sourceTalkRecords' => 'Записи встреч',
			'attachmentManager.storageHint' => 'Здесь управление занятым местом; для поиска и просмотра вложений используйте раздел на устройстве.',
			'attachmentManager.talkRecordSourceHint' => 'Просмотр записей встреч; воспроизведение и экспорт по правам записи.',
			'attachmentManager.title' => 'Вложения',
			'attachmentManager.unavailableSource' => 'Исходный чат больше не существует, безопасно открыть вложение нельзя',
			'billing.title' => 'Подписки',
			'billing.planPeriodMonthly' => 'Ежемесячно',
			'billing.planPeriodYearly' => 'Ежегодно',
			'billing.subscribe' => 'Подписаться',
			'billing.currentPlan' => 'Текущий план',
			'billing.noPlans' => 'Пока нет доступных тарифов. Скоро',
			'billing.loadFailed' => 'Не удалось загрузить. Потяните вниз, чтобы повторить',
			'billing.retry' => 'Повторить',
			'billing.paySuccess' => 'Подписка оформлена',
			'billing.payFailed' => 'Оплата не удалась',
			'billing.payCancelled' => 'Оплата отменена',
			'billing.payMethodTitle' => 'Выберите способ оплаты',
			'billing.payMethodMock' => 'Тестовая оплата (только для разработки)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'Этот способ оплаты скоро появится',
			'billing.quotaUnlimited' => 'Без ограничений',
			'channel.composeLeaveImagesLost' => 'Выбранные изображения не будут сохранены. Всё равно выйти?',
			'channel.title' => 'Каналы',
			'channel.loading' => 'Загрузка...',
			'channel.subscribed' => 'Подписан',
			'channel.managed' => 'Управляемый',
			'channel.writeArticle' => 'Написать публикацию',
			'channel.discover' => 'Обзор',
			'channel.create' => 'Создать канал',
			'channel.creationRecoveryUnavailable' => 'Результат создания неизвестен, попробуйте позже',
			'channel.searchHint' => 'Поиск по названию или ID',
			'channel.noResults' => 'Каналы не найдены',
			'channel.noRecommendedChannels' => 'Нет рекомендуемых каналов Проверьте позже',
			'channel.noSubscribedChannels' => 'Нет подписок Найдите больше каналов',
			'channel.noManagedChannels' => 'Нет управляемых каналов Создайте канал для начала',
			'channel.subscribers' => 'подписчиков',
			'channel.subscribe' => 'Подписаться',
			'channel.subscribeSuccess' => 'Подписка оформлена',
			'channel.subscribeFailed' => 'Ошибка подписки',
			'channel.unsubscribe' => 'Отписаться',
			'channel.unsubscribeConfirm' => 'Отписаться',
			'channel.unsubscribeConfirmDesc' => 'Вы уверены, что хотите отписаться? Вы не будете получать сообщения.',
			'channel.share' => 'Поделиться',
			'channel.shareNotImplemented' => 'Функция скоро будет доступна',
			'channel.nameLabel' => 'Название канала',
			'channel.nameHint' => 'Введите название канала',
			'channel.nameRequired' => 'Название обязательно',
			'channel.nameTooLong' => 'Название не должно превышать 50 символов',
			'channel.descriptionLabel' => 'Описание',
			'channel.descriptionHint' => 'Опишите ваш канал (опционально)',
			'channel.customIdLabel' => 'Пользовательский ID (опционально)',
			'channel.customIdHint' => 'напр: my_channel',
			'channel.customIdHelper' => 'Позволяет искать по ID',
			'channel.customIdInvalid' => 'Только буквы, цифры и подчеркивания',
			'channel.customIdLength' => 'Должно быть 4-30 символов',
			'channel.typePublic' => 'Публичный',
			'channel.typePrivate' => 'Приватный',
			'channel.typePublicDesc' => 'Любой может найти и подписаться',
			'channel.typePrivateDesc' => 'Доступ только по ссылке-приглашению',
			'channel.createTips' => 'После создания вы сможете отправлять сообщения подписчикам. Только админы могут публиковать.',
			'channel.today' => 'Сегодня',
			'channel.yesterday' => 'Вчера',
			'channel.daysAgo' => 'дней назад',
			'channel.messages' => 'Сообщения',
			'channel.views' => 'Просмотры',
			'channel.editChannel' => 'Редактировать канал',
			'channel.editChannelNotImplemented' => 'Редактирование канала скоро будет доступно',
			'channel.manageAdmins' => 'Управление админами',
			'channel.manageAdminsNotImplemented' => 'Управление админами скоро будет доступно',
			'channel.manageSubscribers' => 'Управление подписчиками',
			'channel.manageSubscribersNotImplemented' => 'Управление подписчиками скоро будет доступно',
			'channel.deleteChannel' => 'Удалить канал',
			'channel.deleteChannelConfirm' => 'Вы уверены, что хотите удалить этот канал? Это действие необратимо.',
			'channel.deleteChannelNotImplemented' => 'Удаление канала скоро будет доступно',
			'channel.channelDeleted' => 'Канал удалён',
			'channel.deleteChannelFailed' => 'Ошибка удаления канала',
			'channel.writeMessage' => 'Написать сообщение...',
			'channel.publishFailed' => 'Ошибка публикации',
			'channel.pinMessage' => 'Закрепить сообщение',
			'channel.unpinMessage' => 'Открепить',
			'channel.pinMessageNotImplemented' => 'Функция закрепления скоро будет доступна',
			'channel.unpinMessageNotImplemented' => 'Функция открепления скоро будет доступна',
			'channel.messagePinned' => 'Сообщение закреплено',
			'channel.messageUnpinned' => 'Сообщение откреплено',
			'channel.deleteMessage' => 'Удалить сообщение',
			'channel.deleteMessageConfirm' => 'Вы уверены, что хотите удалить это сообщение?',
			'channel.messageDeleted' => 'Сообщение удалено',
			'channel.addAdmin' => 'Добавить администратора',
			'channel.addAdminSuccess' => 'Администратор успешно добавлен',
			'channel.addAdminFailed' => 'Не удалось добавить администратора',
			'channel.removeAdmin' => 'Удалить администратора',
			'channel.removeAdminConfirm' => 'Вы уверены, что хотите удалить этого администратора?',
			'channel.removeAdminSuccess' => 'Администратор удалён',
			'channel.removeAdminFailed' => 'Не удалось удалить администратора',
			'channel.changeRole' => 'Изменить роль',
			'channel.updateRoleSuccess' => 'Роль успешно обновлена',
			'channel.updateRoleFailed' => 'Не удалось обновить роль',
			'channel.selectFromContacts' => 'Выбрать из контактов',
			'channel.searchContactsHint' => 'Поиск по нику или аккаунту',
			'channel.noContactsToAdd' => 'Все друзья уже администраторы',
			'channel.selectRole' => 'Выбрать роль',
			'channel.noAdmins' => 'Нет администраторов',
			'channel.roleCreator' => 'Создатель',
			'channel.roleAdmin' => 'Администратор',
			'channel.roleAdminDesc' => 'Может управлять каналом',
			'channel.roleEditor' => 'Редактор',
			'channel.roleEditorDesc' => 'Может публиковать сообщения',
			'channel.searchSubscribers' => 'Поиск подписчиков',
			'channel.subscriberSearchHint' => 'Поиск по имени или ID',
			'channel.noSearchResults' => 'Подходящие подписчики не найдены',
			'channel.noSubscribers' => 'Нет подписчиков',
			'channel.removeSubscriber' => 'Удалить подписчика',
			'channel.removeSubscriberConfirm' => 'Вы уверены, что хотите удалить этого подписчика?',
			'channel.removeSubscriberSuccess' => 'Подписчик удалён',
			'channel.removeSubscriberFailed' => 'Не удалось удалить подписчика',
			'channel.subscribedAt' => 'Подписан',
			'channel.viewProfile' => 'Посмотреть профиль',
			'channel.inviteFromContacts' => 'Пригласить друга',
			'channel.inviteSearchHint' => 'Поиск по нику или аккаунту',
			'channel.noContactsToInvite' => 'Все друзья уже приглашены или подписаны',
			'channel.inviteSuccess' => 'Приглашение отправлено',
			'channel.inviteFailed' => 'Не удалось отправить приглашение',
			'channel.updateSuccess' => 'Канал успешно обновлён',
			'channel.updateFailed' => 'Не удалось обновить канал',
			'channel.typeCannotChange' => 'Нельзя изменить после создания',
			'channel.stats' => 'Статистика',
			'channel.shareToChat' => 'Отправить другу',
			'channel.qrcode' => 'QR-код канала',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'QR-код действителен ${days} дней (до ${date})',
			'channel.defaultName' => 'Канал без названия',
			'channel.noMessagesManaged' => 'В канале пока нет опубликованных материалов',
			'channel.noMessagesManagedDesc' => 'Как владелец канала, вы можете опубликовать первый материал ниже',
			'channel.noMessagesVisitor' => 'Подпишитесь, чтобы просматривать содержимое канала',
			'channel.noMessagesVisitorDesc' => 'Содержимое канала будет доступно после подписки',
			'channel.noMessagesSubscribed' => 'В канале пока нет опубликованных материалов',
			'channel.noMessagesSubscribedDesc' => 'Подписка оформлена! Дождитесь новых публикаций автора',
			'channel.continueEditing' => 'Продолжить редактирование',
			'channel.publishFirstContent' => 'Опубликовать первый материал',
			'channel.noSubscribersDesc' => 'Подписчиков пока нет, поделитесь каналом с друзьями',
			'channel.emoji' => 'Эмодзи',
			'channel.justNow' => 'Только что',
			'channel.minutesAgo' => 'мин. назад',
			'channel.hoursAgo' => 'ч. назад',
			'channel.weeksAgo' => 'нед. назад',
			'channel.visibilityLabel' => 'Видимость',
			'channel.accessTypeLabel' => 'Платность',
			'channel.accessTypeFree' => 'Бесплатно',
			'channel.accessTypePaid' => 'Платно',
			'channel.typePublicPaidDesc' => 'Любой может найти канал и подписаться после покупки',
			'channel.typePrivatePaidDesc' => 'Только приглашённые пользователи могут перейти к покупке и подписаться после оплаты',
			'channel.addImage' => 'Добавить изображение',
			'channel.allCategories' => 'Все',
			'channel.articleBodyHint' => 'Напишите что-нибудь... Поддерживается жирный, курсив, заголовки, списки и др.',
			'channel.cancelOrder' => 'Отменить заказ',
			'channel.cancelOrderConfirmMessage' => 'Отменить этот неоплаченный заказ? После отмены оплата будет невозможна.',
			'channel.cancelOrderConfirmTitle' => 'Подтвердить отмену заказа',
			'channel.cancelOrderSuccess' => 'Заказ отменён',
			'channel.channelNotFound' => 'Канал не существует',
			'channel.comment' => 'Комментарий',
			'channel.commentDeleteNoPermission' => 'Нет прав на удаление этого комментария',
			'channel.commentFailed' => 'Не удалось прокомментировать',
			'channel.coverLabel' => 'Обложка',
			'channel.coverSet' => 'Установлено как обложка',
			'channel.deleteComment' => 'Удалить комментарий',
			'channel.deleteCommentConfirm' => 'Удалить этот комментарий?',
			'channel.formatBold' => 'Жирный',
			'channel.formatHeading' => 'Заголовок',
			'channel.formatItalic' => 'Курсив',
			'channel.formatLink' => 'Ссылка',
			'channel.formatList' => 'Список',
			'channel.formatQuote' => 'Цитата',
			'channel.formatStrikethrough' => 'Зачёркнутый',
			'channel.like' => 'Нравится',
			'channel.linkTextPlaceholder' => 'Текст ссылки',
			'channel.myOrders' => 'Мои заказы',
			'channel.noComments' => 'Пока нет комментариев',
			'channel.noOrders' => 'Нет заказов',
			'channel.orderAmount' => 'Сумма',
			'channel.orderChannel' => 'Канал',
			'channel.orderContinuePay' => 'Продолжить оплату',
			'channel.orderCreatedAt' => 'Время заказа',
			'channel.orderDetail' => 'Детали заказа',
			'channel.orderNo' => 'Номер заказа',
			'channel.orderPaidAt' => 'Время оплаты',
			'channel.orderPaymentMethod' => 'Способ оплаты',
			'channel.orderStatusCancelled' => 'Отменён',
			'channel.orderStatusExpired' => 'Истёк',
			'channel.paywallUnavailable' => 'Платные функции недоступны',
			'channel.paywallUnavailableHint' => 'Платный контент этого канала пока недоступен. Загляните позже.',
			'channel.orderStatusLabel' => 'Статус',
			'channel.orderStatusPaid' => 'Оплачен',
			'channel.orderStatusPending' => 'Ожидает оплаты',
			'channel.orderStatusRefunded' => 'Возвращён',
			'channel.orderStatusRefunding' => 'Возврат в обработке',
			'channel.orderSubscriptionPeriod' => 'Период подписки',
			'channel.orderValidUntil' => 'Действует до',
			'channel.payAlipay' => 'Alipay',
			'channel.payWallet' => 'Баланс кошелька',
			'channel.payWechat' => 'WeChat Pay',
			'channel.preview' => 'Предпросмотр',
			'channel.publish' => 'Опубликовать',
			'channel.readFull' => 'Читать полностью',
			'channel.refundApply' => 'Запросить возврат',
			'channel.refundConfirmMessage' => 'Запросить возврат по этому заказу? После возврата подписка будет отменена.',
			'channel.refundConfirmTitle' => 'Подтвердить возврат',
			'channel.refundSuccess' => 'Заявка на возврат отправлена',
			'channel.reply' => 'Ответить',
			'channel.replyTo' => 'Ответ на',
			'channel.sortNewest' => 'Сначала новые',
			'channel.sortPopular' => 'Популярные',
			'channel.titleOptional' => 'Заголовок (необязательно)',
			'channel.writeComment' => 'Написать комментарий...',
			'channel.info' => 'Информация о канале',
			'channel.settings' => 'Настройки канала',
			'channel.inviteAdmins' => 'Пригласить администраторов',
			'channel.shareToMyStatus' => 'Поделиться в мой статус',
			'channel.creator' => 'Создатель',
			'channel.admin' => 'Админ',
			'channel.editor' => 'Редактор',
			'channel.privacyTitle' => 'Публичные каналы и конфиденциальность',
			'channel.privacyDesc' => 'Этот канал может найти и подписаться любой. Ваш номер телефона полностью скрыт от других подписчиков и администраторов канала.',
			'channel.aboutThisChannel' => 'Об этом канале',
			'channel.changePhoto' => 'Изменить фото',
			'channel.addPhoto' => 'Добавить фото',
			'channel.addDescription' => 'Добавить описание',
			'channel.channelCreated' => ({required Object name}) => 'Канал "${name}" создан',
			'channel.startGrowing' => ({required Object name}) => 'Развивайте "${name}"',
			'channel.shareInviteText' => ({required Object name, required Object url}) => 'Подписывайтесь на мой канал "${name}": ${url}',
			'channel.discussion' => 'Обсуждение',
			'channel.joinDiscussion' => 'Присоединиться к обсуждению',
			'channel.discussionIneligible' => 'Подпишитесь на этот канал, чтобы присоединиться к его обсуждению',
			'channel.essence' => 'Избранные публикации',
			'channel.allPosts' => 'Все публикации',
			'channel.editPostTags' => 'Изменить теги',
			'channel.linkTitle' => 'Ссылка на канал',
			'channel.copyLink' => 'Копировать ссылку',
			'channel.shareLink' => 'Поделиться ссылкой',
			'channel.linkAccessHint' => 'Ссылка открывает канал. Доступ и подписка по-прежнему зависят от разрешений канала. Корпоративные каналы доступны только участникам с соответствующими правами.',
			'channel.personalChannelLabel' => 'Личный канал',
			'channel.enterpriseChannelLabel' => 'Внутренний канал компании',
			'channel.subscribePending' => 'Подписка оформлена, обновление',
			'channel.subscribeRefresh' => 'Обновить подписку',
			'channel.unseenUpdatesBanner' => ({required Object count}) => 'Новых обновлений: ${count}',
			'channel.editLeaveUnsaved' => 'Изменения не сохранены. Отменить их и выйти?',
			'channel.avatarNotUploaded' => 'Фото профиля не загружено. Повторите попытку или восстановите его перед сохранением.',
			'channel.restoreAvatar' => 'Восстановить фото',
			'chat.bankCard' => 'Банковская карта',
			'chat.receivePayment' => 'Приём и оплата',
			'chat.alreadyMember' => 'Уже участник',
			'chat.awaitingReply' => 'Ожидает ответа',
			'chat.businessCard' => 'Визитка',
			'chat.busyTryAgainLater' => 'Собеседник занят, попробуйте позже',
			'chat.later' => 'Позже',
			'chat.peerIsTyping' => ({required Object name}) => '${name} печатает...',
			'chat.chatHoldDownTalk' => 'Нажмите и удерживайте для разговора',
			'chat.chatMessage' => 'Сообщение чата',
			'chat.chatSettingMute' => 'Без звука',
			'chat.chatSettingMuted' => 'Без звука включено',
			'chat.chatSettingUnmuted' => 'Без звука отключено',
			'chat.chatStatusSending' => 'Отправка',
			'chat.chatStatusSent' => 'Отправлено',
			'chat.chatStatusDelivered' => 'Доставлено',
			'chat.chatStatusSeen' => 'Прочитано',
			'chat.createGroupF2f' => 'Создать группу лицом к лицу',
			'chat.displayProfile' => 'Показать ваш профиль',
			'chat.file' => 'Файл',
			'chat.unknownFile' => 'Неизвестный файл',
			'chat.fileSize' => 'Размер файла',
			'chat.forward' => 'Переслать',
			'chat.forwardTo' => 'Переслать',
			'chat.forwardToFriend' => 'Переслать другу',
			'chat.forwardedToChats' => ({required Object count}) => 'Переслано в ${count} чатов',
			'chat.batchForwardTargetLimit' => ({required Object max}) => 'Можно выбрать не более ${max} чатов',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => 'Пересылка ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => 'Пересылка завершена: успешно ${success}, не удалось ${failed}',
			'chat.batchForwardRetryFailed' => 'Повторить только неудачные',
			'chat.batchForwardLimitMessages' => ({required Object max}) => 'Можно переслать не более ${max} сообщений',
			'chat.bundleTitle' => 'История чата',
			'chat.bundlePreview' => ({required Object count}) => '[История чата] ${count} сообщений',
			'chat.great' => 'Превосходно',
			'chat.groupFile' => 'Файлы группы',
			'chat.groupFileImagePreview' => 'Просмотр изображения',
			'chat.groupFileVideoPreview' => 'Просмотр видео',
			'chat.groupFileAudioPreview' => 'Прослушивание аудио',
			'chat.groupFileMediaPause' => 'Пауза',
			'chat.groupFileMediaPlay' => 'Воспроизвести',
			'chat.groupFileUrlMissing' => 'Адрес файла отсутствует, не удаётся открыть',
			'chat.groupFileUrlInvalid' => 'Недействительный адрес файла',
			'chat.groupFilePreview' => 'Предпросмотр файла',
			'chat.groupFileUnnamed' => 'Файл без названия',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => 'В категории ${category} нет файлов',
			'chat.groupFileEmpty' => 'Нет файлов группы',
			'chat.groupFileCategoryDoc' => 'Документы',
			'chat.groupFileCategoryImage' => 'Изображения',
			'chat.groupFileCategoryVideo' => 'Видео',
			'chat.groupFileCategoryAudio' => 'Аудио',
			'chat.groupFileCategoryOther' => 'Другое',
			'chat.groupChat' => 'Групповой чат',
			'chat.image' => 'Изображение',
			'chat.imageMessage' => '[Изображение]',
			'chat.initiateChat' => 'Начать групповой чат',
			'chat.exportMyData' => 'Экспорт моих данных',
			'chat.exportDataDesc' => 'Экспорт личных данных, контактов и истории чатов',
			'chat.customMessage' => 'Пользовательское сообщение',
			'chat.card' => 'Карточка',
			'chat.messageWasWithdrawn' => 'отозвал сообщение',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param} отозвал сообщение',
			'chat.offline' => 'Не в сети',
			'chat.online' => 'В сети',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param} уже существует',
			'chat.pin' => 'Закрепить',
			'chat.pinned' => 'Закреплено',
			'chat.rating' => 'Рейтинг',
			'chat.readAgreeParam' => ({required Object param}) => 'Прочитал и согласен с ${param}',
			'chat.remindMeLater' => 'Напомнить позже',
			'chat.quickReplyManage' => 'Управление быстрыми ответами',
			'chat.quickReplyEmpty' => 'Нет быстрых ответов. Нажмите в правом нижнем углу, чтобы добавить',
			'chat.quickReplyDuplicate' => 'Такой ответ уже существует',
			'chat.quickReplyMaxReached' => ({required Object max}) => 'Максимум ${max}',
			'chat.quickReplyHint' => 'Введите текст...',
			'chat.muteMember' => 'Замьютить участника',
			'chat.unmuteMember' => 'Размьютить',
			'chat.muted' => 'Замьючен',
			'chat.mutedFor' => ({required Object label}) => 'Мут ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} мин',
			'chat.muteUnitHours' => ({required Object count}) => '${count} ч',
			'chat.muteUnitDays' => ({required Object count}) => '${count} дн.',
			'chat.youAreMuted' => 'Вы в муте',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'Вы в муте, осталось ${minutes} мин',
			'chat.repliedAt' => 'Ответлено в',
			'chat.reply' => 'Ответить',
			'chat.resendCode' => 'Отправить код снова',
			'chat.revoke' => 'Отозвать',
			'chat.scanQrCodeBusinessCard' => 'Сканировать QR-код визитки',
			'chat.scanQrEntry' => 'Сканировать QR-код',
			'chat.privateChat' => 'Личный чат',
			'chat.sendFriendRequest' => 'Отправить запрос дружбы',
			'chat.sendMsgRejected' => 'Сообщение отклонено собеседником',
			'chat.sendMessage' => 'Отправить сообщение',
			'chat.sendTo' => 'Отправить',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => 'Отправка...',
			'chat.socialProfile' => 'Социальный профиль',
			'chat.sureOpenTheFile' => 'Открыть файл?',
			'chat.titleMessage' => 'Сообщения',
			'chat.unpin' => 'Открепить',
			'chat.userData' => 'Данные пользователя',
			'chat.video' => 'Видео',
			'chat.videoMessage' => '[Видео]',
			'chat.viewAttachments' => 'Просмотреть вложения',
			'chat.viewLargeImage' => 'Открыть полностью',
			'chat.voice' => 'Голос',
			'chat.voiceMessage' => 'Голосовое сообщение',
			'chat.youWithdrewAMessage' => 'Вы отозвали сообщение',
			'chat.formatCheck' => 'Проверка формата',
			'chat.featureRequest' => 'Запрос функции',
			'chat.chatResend' => 'Отправить снова',
			'chat.profileExportProfile' => 'Экспортировать профиль',
			'chat.momentsSend' => 'Отправить',
			'chat.loginExpiredMessage' => 'Срок входа истёк, войдите снова',
			'chat.customImage' => 'Пользовательское изображение',
			'chat.burnAfterReading' => 'Удалить после прочтения',
			'chat.goodReadability' => 'Хорошая читаемость',
			'chat.profileCompleteness' => 'Полнота профиля',
			'chat.tagStatistics' => 'Статистика тегов',
			'chat.unsupportedMessageType' => 'Неподдерживаемый тип сообщения',
			'chat.passwordMismatch' => 'Пароли не совпадают',
			'chat.pleaseTryAgainLater' => 'Пожалуйста, попробуйте позже',
			'chat.historyUnavailable' => 'История сообщений временно недоступна',
			'chat.historyUnavailableHint' => 'Архив истории на сервере отключён или недоступен. Нажмите «Повторить», чтобы синхронизировать заново',
			'chat.momentsRecordVideo' => 'Снять видео',
			'chat.momentsVisibilityPrivate' => 'Только я',
			'chat.momentsMediaTooManyImages' => 'Можно выбрать не более 9 изображений',
			'chat.momentsMediaTooManyVideos' => 'Можно выбрать только 1 видео',
			'chat.momentsMediaMixedImageAndVideo' => 'Нельзя прикрепить изображения и видео одновременно',
			'chat.momentsReplyPrefix' => 'Ответ @',
			'chat.momentsReplySeparator' => ': ',
			'chat.momentsReplyingTo' => 'Ответ @{name}',
			'chat.sendNewMessage' => 'Отправить новое сообщение',
			'chat.markRead' => 'Пометить как прочитанное',
			'chat.markUnread' => 'Пометить как непрочитанное',
			'chat.manualPendingBadge' => 'К обработке',
			'chat.cancelManualPending' => 'Снять отметку к обработке',
			'chat.manualPendingOff' => 'Не отмечено к обработке',
			'chat.manualPendingConflict' => ({required Object param}) => 'Текущее состояние сервера: ${param}',
			'chat.pleaseEnterSignature' => 'Введите подпись',
			'chat.exportProfile' => 'Экспортировать профиль',
			'chat.setSignature' => 'Установить подпись',
			'chat.setAvatar' => 'Установить аватар',
			'chat.fastForward' => ({required Object seconds}) => 'Быстрая перемотка вперёд ${seconds} сек',
			'chat.messageId' => 'ID сообщения',
			'chat.chatType' => 'Тип чата',
			'chat.deletingMessage' => 'Удаление...',
			'chat.deletingLocalMessage' => 'Удаление локального сообщения...',
			'chat.quickReplyReceived' => 'Получено',
			'chat.quickReplyThanks' => 'Спасибо',
			'chat.quickReplyWait' => 'Минутку',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} групп',
			'chat.groupAlbumCreateTitle' => 'Создать альбом группы',
			'chat.groupAlbumCreated' => 'Альбом создан',
			'chat.profileCompleted' => 'Профиль заполнен!',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% заполнено',
			'chat.createdAtLabel' => ({required Object time}) => 'Создано: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => 'Истекает: ${time}',
			'chat.myReceivedTab' => 'Полученные',
			'chat.orderStatusLabel' => ({required Object status}) => 'Статус: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => 'Создано: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => 'Оплачено: ${time}',
			'chat.orderStatusPending' => 'Ожидает оплаты',
			'chat.orderStatusPaid' => 'Оплачено',
			'chat.orderStatusRefunded' => 'Возврат оформлен',
			'chat.orderStatusExpired' => 'Истекло',
			'chat.defaultFileName' => 'Файл',
			'chat.fileUrlInvalid' => 'Недействительная ссылка на файл',
			'chat.e2eeStatusAvailable' => 'Доступно',
			'chat.e2eeGenerateNewKey' => 'Создать новый ключ',
			'chat.e2eeGenerateNewKeyDesc' => 'Создать новую пару ключей E2EE (старые сообщения нельзя будет расшифровать)',
			'chat.e2eeActivated' => 'Активно',
			'chat.e2eeCreatedAtLabel' => 'Создан',
			'chat.e2eeGeneratingKey' => 'Создание ключа, подождите...',
			'chat.e2eeNewKeyGenerated' => 'Новая пара ключей E2EE создана!',
			'chat.webFeatureMultiDevice' => 'Синхронизация устройств',
			'chat.webFeatureMultiDeviceDesc' => 'Переключайтесь между телефоном и ПК, сообщения синхронизируются в реальном времени',
			'chat.webFeatureE2EE' => 'Сквозное шифрование',
			'chat.webFeatureE2EEDesc' => 'Все сообщения зашифрованы сквозным шифрованием для защиты конфиденциальности',
			'chat.webFeatureFileTransfer' => 'Передача файлов',
			'chat.webFeatureFileTransferDesc' => 'Перетащите файл, чтобы отправить; поддерживаются разные форматы',
			'chat.webQRStatusWaiting' => 'Откройте ImBoy на телефоне > Сообщения > Сканировать справа вверху',
			'chat.webQRStatusScanned' => 'Нажмите «Подтвердить вход» на телефоне',
			'chat.webQRStatusVerifying' => 'Проверка...',
			'chat.webQRStatusExpired' => 'Обновите и отсканируйте снова',
			'chat.e2eeErrInvalidFormat' => 'Неверный формат сообщения, шифрование не выполнено',
			'chat.e2eeRecreatingKey' => 'Создание ключа заново...',
			'chat.e2eeKeyRecreated' => 'Ключ создан заново',
			'chat.e2eeRecoveryNewDeviceTitle' => 'Обнаружен вход с нового устройства',
			'chat.e2eeRecoveryNewDeviceBody' => 'Для защиты сообщений на этом устройстве создан новый ключ сквозного шифрования.\nПрошлые сообщения зашифрованы ключом со старого устройства, и их можно будет увидеть только после восстановления ключа. Вы можете восстановить его через «Импорт локальной резервной копии».',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'Не удалось расшифровать сообщение',
			'chat.e2eeRecoveryDecryptFailedBody' => 'Это сообщение зашифровано ключом другого устройства.\n\nЕсли вы сменили устройство или переустановили приложение, восстановите ключ шифрования, чтобы прочитать прошлые сообщения.',
			'chat.e2eeRecoveryLater' => 'Позже',
			'chat.e2eeRecoveryGoRecover' => 'Восстановить',
			'chat.e2eeRecoveryBannerText' => 'Обнаружены зашифрованные прошлые сообщения. Для просмотра восстановите ключ. Нажмите, чтобы перейти',
			'chat.liveRoomCreateTitle' => 'Создать трансляцию',
			'chat.liveRoomCreating' => 'Создание...',
			'chat.liveRoomWatch' => 'Смотреть трансляцию',
			'chat.switchToVoiceInput' => 'Переключиться на голосовой ввод',
			'chat.switchToKeyboardInput' => 'Переключиться на ввод с клавиатуры',
			'chat.extraItems' => 'Дополнительно',
			'chat.messageInputHint' => 'Напишите сообщение...',
			'chat.invalidMessageType' => '[Неподдерживаемое сообщение]',
			'chat.alipayLoginInterrupted' => 'Процесс входа через Alipay прерван системой, попробуйте снова',
			'chat.burnReadBadge' => 'Сгорает',
			'chat.convertToText' => 'В текст',
			'chat.releaseConvertToText' => 'Отпустите — в текст',
			'chat.voiceReleaseCancel' => 'Отпустите — отмена',
			'chat.voiceReleaseCancelSend' => 'Отпустите — отменить отправку',
			'chat.voiceSlideHint' => 'Вверх — отмена / в текст',
			'chat.encryptedMessagePlaceholder' => '[Зашифрованное сообщение]',
			'chat.e2eeDecryptStoreUnavailable' => 'Зашифрованное хранилище временно недоступно, расшифровать это сообщение не удалось. Перезапустите приложение и попробуйте снова',
			'chat.invalidMessagePlaceholder' => '[Недействительное сообщение]',
			'chat.videoCallPlaceholder' => '[Видеозвонок]',
			'chat.voiceCallPlaceholder' => '[Аудиозвонок]',
			'chat.notFriendCannotSend' => 'Не друзья, отправка невозможна',
			'chat.inbox.filterDirect' => 'Личные',
			'chat.inbox.searchHint' => 'Поиск по именам или последним сообщениям',
			'chat.inbox.searchHistory' => 'Поиск в истории сообщений',
			'chat.inbox.unreadEmpty' => 'Нет непрочитанных или ожидающих сообщений',
			'chat.inbox.emptyFilter' => 'В этой категории нет бесед',
			'chat.inbox.clearFilters' => 'Показать все сообщения',
			'chat.inbox.channelLoadFailed' => 'Не удалось загрузить сообщения каналов',
			'chat.inbox.notificationSettings' => 'Настройки уведомлений',
			'chat.inbox.channelOnly' => 'Показывать только в Каналах',
			'chat.inbox.channelOnlyDescription' => 'Подписка и уведомления сохранятся. Вернуть канал в Сообщения можно на странице Каналы.',
			'chat.inbox.restoreToInbox' => 'Показывать в Сообщениях',
			'chat.inbox.actionFailed' => 'Не удалось выполнить действие. Повторите попытку.',
			'chat.inbox.undo' => 'Отменить',
			'chat.inbox.openChannels' => 'Открыть Каналы',
			'chat.inbox.channelEmptyDescription' => 'Обновите подписки или восстановите скрытые каналы на странице Каналы.',
			'chat.multiSelect' => 'Выбрать',
			'chat.multiSelectCount' => ({required Object count}) => 'Выбрано: ${count}',
			'chat.multiSelectLimit' => ({required Object count}) => 'Можно выбрать не более ${count} сообщений',
			'chat.multiSelectUnavailable' => 'Это сообщение нельзя выбрать',
			'chat.multiSelectCancel' => 'Отмена',
			'chat.multiSelectDeselectAll' => 'Снять выделение',
			'chat.multiSelectForwardEach' => 'Переслать по отдельности',
			'chat.multiSelectForwardBundle' => 'Переслать вместе',
			'chat.multiSelectExport' => 'Экспортировать',
			'chat.exportE2eeConfirmTitle' => 'Экспортировать зашифрованный чат',
			'chat.exportE2eeConfirmBody' => 'Экспортированное содержимое покинет зашифрованную среду. Любой, кто получит файл, сможет его прочитать.',
			'chat.exportConfirmOk' => 'Всё равно экспортировать',
			'chat.exportConfirmCancel' => 'Отмена',
			'chat.exportShared' => 'Отправлено',
			'chat.exportFailed' => 'Ошибка экспорта',
			'chat.exportNothingToExport' => 'Нет сообщений для экспорта',
			'chat.exportPlaceholderImage' => '[Изображение]',
			'chat.exportPlaceholderVoice' => '[Голосовое сообщение]',
			'chat.exportPlaceholderVideo' => '[Видео]',
			'chat.exportPlaceholderFile' => '[Файл]',
			'chat.exportPlaceholderLocation' => '[Локация]',
			'chat.exportPlaceholderExpression' => '[Стикер]',
			'chat.exportPlaceholderMessage' => '[Сообщение]',
			'chat.exportLabelConversation' => 'Чат',
			'chat.exportLabelExportedAt' => 'Время экспорта',
			'chat.exportLabelCount' => 'Количество',
			'chat.exportHtmlTitle' => 'История чата IMBoy',
			'chat.exportHtmlLang' => 'ru-RU',
			'chat.unknownSender' => 'Неизвестный отправитель',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds} с',
			'chat.bundleInvalidOrEmpty' => 'Неверная или пустая история чата',
			'chat.bundleForwardedBy' => ({required Object name}) => 'Переслано: ${name}',
			'chat.retrySubmitted' => 'Запрошена повторная отправка. Ожидаем подтверждения.',
			'chat.retryAwaitingConfirmation' => 'Отправка пока не подтверждена. Не отправляйте сообщение повторно.',
			'chat.chatStatusOutcomeUnknown' => 'Попытка отклонена; результат доставки не подтверждён',
			'chat.e2eeMsgBeforeDevice' => 'Сообщение отправлено до подключения этого устройства и не может быть показано на нём',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'Сообщение зашифровано без этого устройства (например, история до смены устройства) и не может быть расшифровано здесь; на новые сообщения этого устройства это не влияет',
			'common.about' => 'О приложении',
			'common.aboutApp' => 'О приложении',
			'common.accept' => 'Принять',
			'common.acceptFriendRequest' => 'Подтвердить запрос дружбы',
			'common.addFriend' => 'Добавить друга',
			'common.dataNotFound' => 'Данные страницы отсутствуют или устарели',
			'common.smallChange' => 'Баланс',
			'common.addTag' => 'Добавить тег',
			'common.addToContacts' => 'Добавить в контакты',
			'common.addToDenylist' => 'Добавить в чёрный список',
			'common.added' => 'Добавлено',
			'common.addedToDenylistTips' => 'Добавлено в чёрный список. Вы не будете получать сообщения',
			'common.all' => 'Все',
			'common.allTime' => 'Всё время',
			'common.allTypes' => 'Все типы',
			'common.allowSearchMe' => 'Разрешить поиск меня',
			'common.allowedBeSearched' => 'Недавно зарегистрированные друзья, разрешившие поиск',
			'common.appSizeTips' => 'Включает APK, библиотеки и файлы приложения',
			'common.applyAddFriend' => 'Запрос на добавление друга',
			'common.awaitingVerification' => 'Ожидает проверки',
			'common.buttonAccomplish' => 'Завершить',
			'common.buttonAdd' => 'Добавить',
			'common.buttonBack' => 'Назад',
			'common.bindMobileAndEmailTips' => 'Привяжите телефон и эл. почту для безопасности',
			'common.bindNow' => 'Привязать сейчас',
			'common.buttonCancel' => 'Отмена',
			'common.buttonCreate' => 'Создать',
			'common.phoneInputHint' => 'Введите номер телефона',
			'common.buttonMore' => 'Ещё',
			'common.buttonRefresh' => 'Обновить',
			'common.buttonClose' => 'Закрыть',
			'common.buttonConfirm' => 'Подтвердить',
			'common.buttonContinue' => 'Продолжить',
			'common.buttonGotIt' => 'Понятно',
			'common.buttonCopy' => 'Копировать',
			'common.buttonDelete' => 'Удалить',
			'common.buttonLogout' => 'Выйти',
			'common.buttonOk' => 'ОК',
			'common.buttonRetry' => 'Повторить',
			'common.buttonSave' => 'Сохранить',
			'common.buttonSelectFromAlbum' => 'Выбрать из альбома',
			'common.buttonSend' => 'Отправить',
			'common.buttonTakingPictures' => 'Сфотографировать',
			'common.cacheTips' => 'Временные данные приложения. Очистка безопасна',
			'common.callDuration' => 'Длительность звонка',
			'common.callEnded' => 'Звонок завершён',
			'common.calling' => 'Вызов',
			'common.returnToCall' => 'Вернуться к текущему звонку',
			'common.callInProgressHint' => 'Звонок уже идёт',
			'common.networkUnstable' => 'Нестабильная сеть',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => 'Операция выполнена',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'Сбросить',
			'common.clear' => 'Очистить',
			'common.saveTag' => ({required Object count}) => 'Сохранить теги (${count})',
			'common.cancelLogoutBody' => 'Этот аккаунт находится в периоде отмены удаления. Если вы успешно войдёте, процесс удаления будет считаться прекращённым. Чтобы продолжить удаление, не входите в IMBoy в течение 15 дней после подачи заявки.',
			'common.cancelLogoutTitle' => 'Прекратить процесс удаления аккаунта?',
			'common.cancelled' => 'Отменено',
			'common.chatSettingBackground' => 'Фон чата',
			'common.chatSettingPinnedSuccess' => 'Успешно закреплено',
			'common.chatSettingUnpinnedSuccess' => 'Откреплено',
			'common.chatSettings' => 'Настройки чата',
			'common.chatStatusFailed' => 'Не удалось',
			'common.chatErrorInDenylist' => 'Вы в черном списке',
			'common.checkForUpdates' => 'Проверить обновления',
			'common.clearAll' => 'Очистить всё',
			'common.clearChatRecord' => 'Очистить историю чата',
			'common.complaintSuccess' => 'Жалоба отправлена',
			'common.complaintFailed' => 'Не удалось отправить жалобу, попробуйте позже',
			'common.confirmDeleteChatRecord' => 'Удалить историю чата?',
			'common.confirmRecoverSuccess' => 'Пароль успешно изменён.',
			'common.contactSetting' => 'Настройки контактов',
			'common.contactTags' => 'Теги контактов',
			'common.contactInfoNotSynced' => 'Контакты не синхронизированы',
			'common.continueDownloading' => 'Продолжить загрузку',
			'common.copy' => 'Копировать',
			'common.createGroupF2fConfirmTips' => 'Эти друзья также вступят в групповой чат',
			'common.createGroupF2fTips' => 'Введите одинаковые 4 цифры с друзьями для входа в группу',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => 'Удалить коллекцию? Восстановление невозможно',
			'common.deleteContact' => 'Удалить контакт',
			'common.deleteForEveryone' => 'Удалить для всех',
			'common.deleteForMe' => 'Удалить у меня',
			'common.deleteTagTips' => 'После удаления тега контакты в теге не будут удалены',
			'common.deleteThisDevice' => 'Удалить это устройство',
			'common.deleteThisDeviceTips' => 'При следующем входе потребуется проверка безопасности',
			'common.denylistNoteDesc' => 'Заблокированные пользователи не могут отправлять вам сообщения или просматривать вашу ленту',
			'common.denylistNoteTitle' => 'Описание чёрного списка',
			'common.details' => 'Детали',
			'common.deviceDetails' => 'Детали устройства',
			'common.downloaded' => 'Загружено',
			'common.edit' => 'Редактировать',
			'common.editTag' => 'Редактировать тег',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} пуст',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} недействителен',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => 'Длина ${param} должна быть между ${min} и ${max}',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => 'Неверный пароль',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} обязателен',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'Обратная связь',
			'common.feedbackContentRequired' => 'Содержание обратной связи не может быть пустым',
			'common.feedbackDetails' => 'Детали обратной связи',
			'common.feedbackSuccessMsg' => 'Обратная связь получена. Мы обработаем её!',
			'common.followSystemTips' => 'Тёмная тема следует системным настройкам',
			'common.themeBrowserLocalOnly' => 'Настройки темы сохраняются только в этом браузере и не синхронизируются с другими устройствами.',
			'common.genderUpdateFailed' => 'Не удалось установить пол, попробуйте снова',
			'common.groupAnnouncement' => 'Объявление группы',
			'common.groupFileUploadSuccess' => 'Файл загружен',
			'common.groupFileUploadFailed' => 'Не удалось загрузить файл, попробуйте позже',
			'common.groupFileUploadRetry' => ({required Object name}) => 'Повторить загрузку «${name}»',
			'common.groupFileDeleteSuccess' => 'Файл удалён',
			'common.groupFileDeleteFailed' => 'Не удалось удалить, попробуйте позже',
			'common.groupFileUploadTooltip' => 'Загрузить файл',
			'common.groupFileSearch' => 'Поиск по файлам группы',
			'common.groupFileReadFailed' => 'Не удалось прочитать файл, попробуйте ещё раз',
			'common.groupFileDeleteTitle' => 'Удалить файл группы',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'Удалить файл «${name}»?',
			'common.groupFileImageLoadFailed' => 'Не удалось загрузить изображение',
			'common.groupFileOpenFailed' => 'Не удаётся открыть ссылку на файл',
			'common.groupFileCategoryAll' => 'Все',
			'common.groupFileSearchEmpty' => 'Файлы не найдены',
			'common.groupFileAudioLoadFailed' => 'Не удалось загрузить аудио',
			'common.groupFileAudioLoading' => 'Загрузка аудио...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'Действителен ${days} дней (до ${date}). Обновится при повторном входе',
			'common.helpDocument' => 'Справка',
			'common.incomingCall' => ({required Object param}) => 'Входящий вызов от ${param}',
			'common.installNow' => 'Установить сейчас',
			'common.iosAppIdUnknown' => ({required Object param}) => 'Приложение не в AppStore или AppID [${param}] не существует',
			'common.koKr' => 'Корейский (Корея)',
			'common.languageSetting' => 'Настройки языка',
			'common.lastActiveTips' => 'Время последней активности обновляется при входе',
			'common.lastSeenJustNow' => 'Только что в сети',
			'common.lastSeenLongTimeAgo' => 'В сети давно',
			'common.lastSeenMonthsAgo' => ({required Object param}) => '${param} месяцев назад',
			'common.loadError' => 'Не удалось загрузить, попробуйте снова',
			'common.loadMore' => 'Загрузить ещё',
			'common.loading' => 'Загрузка',
			'common.locationMessage' => 'Сообщение о местоположении',
			'common.loginDeviceManagementTips' => 'Управляйте устройствами. После удаления потребуется проверка безопасности',
			'common.logoutFailed' => 'Не удалось выйти',
			'common.messageCall' => 'Отправить сообщение',
			'common.messageContent' => 'Содержание сообщения',
			'common.messageRevoked' => 'Сообщение отозвано',
			'common.quoteMessageNotAvailable' => 'Цитируемое сообщение недоступно',
			'common.quoteMessageUnavailable' => 'Срок хранения сообщения мог истечь, или оно находится вне доступной истории. Повторите попытку или уточните у отправителя.',
			'common.quoteMessageAuthorizationUnavailable' => 'Сейчас невозможно проверить доступ к этому старому сообщению. Повторите попытку позже или обратитесь к администратору переписки.',
			'common.quoteMessageExpired' => 'Срок хранения цитируемого сообщения истёк, восстановление невозможно. Уточните его содержание у отправителя.',
			'common.quoteMessageForbidden' => 'У вас нет доступа к этому цитируемому сообщению. Обратитесь к администратору переписки для проверки прав.',
			'common.quoteMessageLoadFailed' => 'Не удалось загрузить цитируемое сообщение. Проверьте подключение и нажмите ещё раз.',
			'common.quoteMessageUndecryptable' => 'Это устройство не может расшифровать сообщение. Повторите попытку или попросите отправителя переслать его.',
			'common.microphone' => 'Микрофон',
			'common.microphonePermissionNotObtained' => 'Не получено разрешение на микрофон',
			'common.moreInfo' => 'Больше информации',
			'common.nearbyPeopleTips' => 'Находите новых друзей рядом',
			'common.needContinueWorkHard' => 'Нужно продолжать стараться',
			'common.networkErrorWithAction' => ({required Object param}) => '${param} не удалось, проверьте сетевое подключение',
			'common.networkException' => 'Сетевая ошибка',
			'common.errorNetwork' => 'Ошибка сети',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'Нет сети. Включите интернет для просмотра данных',
			'common.newVersionDetected' => 'Обнаружена новая версия',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => 'Обнаружена новая версия ${param}',
			'common.nextStep' => 'Далее',
			'common.nicknameEmojiOnlyError' => 'Никнейм не может содержать только эмодзи',
			'common.nicknameEmptyError' => 'Никнейм не может быть пустым',
			'common.nicknameLengthError' => 'Длина никнейма должна быть от 2 до 24 символов',
			'common.nicknameSensitiveWordError' => 'Никнейм содержит чувствительные слова, введите заново',
			'common.nicknameUpdateFailed' => 'Не удалось изменить никнейм, попробуйте снова',
			'common.nicknameWhitespaceError' => 'Никнейм не может содержать только пробелы',
			'common.noAvatar' => 'Нет аватара',
			'common.noBarcodeFound' => 'Штрих-код не найден!',
			'common.noContacts' => 'Нет контактов',
			'common.noConversationMessages' => 'Нет сообщений в беседе',
			'common.noData' => 'Нет данных',
			'common.noMembersInCurrentTag' => 'В этом теге нет участников',
			'common.noNewFriends' => 'Нет новых друзей',
			'common.noPermission' => 'Нет разрешения',
			'common.noReply' => 'Нет ответов',
			'common.noUpdateDescription' => 'Нет описания обновления',
			'common.notAuthorizedLatLong' => 'Вы ещё не авторизовали получение геолокации',
			'common.notLoggedIn' => 'Вы не вошли в систему',
			'common.notBad' => 'Неплохо',
			'common.notBound' => 'Не привязано',
			'common.notFilled' => 'Не заполнено',
			'common.notInstallAnyMapApp' => 'У вас не установлено картографическое приложение',
			'common.notReceiveCoeQ' => 'Не получили код подтверждения?',
			'common.notSet' => 'Не установлено',
			'common.notTurnedLocationService' => 'Вы ещё не включили службу геолокации',
			'common.nowNewVersion' => 'Новых версий не обнаружено',
			'common.offlineNotification' => 'Уведомление о выходе из сети',
			'common.operationFailedAgainLater' => 'Операция не удалась, попробуйте позже',
			'common.pauseDownloading' => 'Пауза загрузки',
			'common.peerNoResponse' => 'Собеседник не отвечает...',
			'common.permissionAcquisitionFailed' => 'Не удалось получить разрешение',
			'common.personalCard' => 'Личная карточка',
			'common.personalInformation' => 'Личная информация',
			'common.pinCodeFillTips' => 'Заполните все квадраты',
			'common.profileSettings' => 'Настройки профиля',
			'common.reEdit' => 'Редактировать снова',
			'common.regionSearchHint' => 'Поиск по названию региона',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => 'Выбрано: ${region} (уровень ${level}). Можно завершить сейчас или уточнить дальше.',
			'common.releaseFingerCancelSending' => 'Отпустите палец, чтобы отменить отправку',
			'common.removeContactFromTag' => 'Удалить контакт из тега',
			'common.removeMember' => 'Удалить участника',
			'common.atMentionYouTag' => '[@вы] ',
			'common.atMentionLeftMember' => '@покинувший участник',
			'common.muteNotifications' => 'Без уведомлений',
			'common.muteNotificationsHint' => 'Если включено, вы не будете получать уведомления о новых сообщениях, но сможете видеть непрочитанные в списке чатов',
			'common.revokeExpired' => 'Прошло более 2 минут, отзыв невозможен',
			'common.quickReplyAddTitle' => 'Новый быстрый ответ',
			'common.quickReplyEditTitle' => 'Изменить быстрый ответ',
			'common.removeAdmin' => 'Снять права администратора',
			'common.setAdminConfirm' => 'Назначить этого участника администратором?',
			'common.removeAdminConfirm' => 'Снять с этого участника права администратора?',
			'common.unmuteMemberConfirm' => 'Размьютить этого участника?',
			'common.kickMemberConfirm' => 'Удалить этого участника из группы?',
			'common.setAdminSuccess' => 'Администратор назначен',
			'common.setAdminFailed' => 'Не удалось назначить администратора',
			'common.removeAdminSuccess' => 'Права администратора сняты',
			'common.removeAdminFailed' => 'Не удалось снять права администратора',
			'common.muteMemberSuccess' => 'Участник замьючен',
			'common.muteMemberFailed' => 'Не удалось замьютить участника',
			'common.unmuteMemberSuccess' => 'Участник размьючен',
			'common.unmuteMemberFailed' => 'Не удалось размьютить участника',
			'common.kickMemberSuccess' => 'Участник удалён',
			'common.kickMemberFailed' => 'Не удалось удалить участника',
			'common.notMuted' => 'Не замьючен',
			'common.muteDuration' => 'Длительность мьюта',
			'common.muteDuration1hour' => '1 час',
			'common.muteDuration1day' => '1 день',
			'common.muteDuration7days' => '7 дней',
			'common.muteDuration5min' => '5 минут',
			'common.muteDuration10min' => '10 минут',
			'common.muteDuration30min' => '30 минут',
			'common.muteDuration30days' => '30 дней',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} сек',
			'common.throttleWarning' => 'Слишком много запросов, попробуйте позже',
			'common.throttleRetryAfter' => ({required Object seconds}) => 'Слишком много запросов, попробуйте через ${seconds} сек',
			'common.mutedCannotSend' => 'В муте нельзя отправлять сообщения',
			'common.resetFilters' => 'Сбросить фильтры',
			'common.saveQrCode' => 'Сохранить QR-код',
			'common.saveSuccess' => 'Успешно сохранено',
			'common.scanQrcodeAddFriend' => 'Отсканируйте QR-код выше, чтобы добавить меня в друзья',
			'common.search' => 'Поиск',
			'common.searchScope' => 'Область поиска',
			'common.searchAll' => 'Все сообщения',
			'common.searchChatContent' => 'Найти содержание чата',
			'common.searchChatRecord' => 'Найти историю чата',
			'common.searchError' => 'Ошибка поиска',
			'common.searchHint' => 'Введите ключевые слова для поиска сообщений',
			'common.searchHistory' => 'История поиска',
			'common.searchLocation' => 'Найти местоположение',
			'common.searchMessagesHint' => 'Поиск по чату',
			'common.searchNoFound' => 'Результаты поиска пусты :(',
			'common.searchNoResults' => 'Нет результатов поиска',
			'common.noSearchHistory' => 'Нет истории поиска',
			'common.searchResults' => 'Результаты поиска',
			'common.selectAll' => 'Выбрать всё',
			'common.selectContacts' => 'Выбрать контакты',
			'common.selectedRegion' => 'Выбранный регион',
			'common.sendMsgNotFriendTips' => 'Собеседник требует подтверждения. Отправьте запрос дружбы',
			'common.share' => 'Поделиться',
			'common.slideUpCancelSending' => 'Проведите пальцем вверх, чтобы отменить отправку',
			'common.storagePermissionNotObtained' => 'Не получено разрешение на хранение',
			'common.submittedAt' => 'Отправлено:',
			'common.sureDeleteData' => 'Удалить? Восстановление невозможно',
			'common.sureDeleteGroupChatRecord' => 'Удалить историю чата группы?',
			'common.switchEnvironment' => 'Переключить среду',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} день назад', few: '${n} дня назад', many: '${n} дней назад', other: '${n} дня назад', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} час назад', few: '${n} часа назад', many: '${n} часов назад', other: '${n} часа назад', ), 
			'common.timeJustNow' => 'Только что',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ru'))(n, one: '${n} минуту назад', few: '${n} минуты назад', many: '${n} минут назад', other: '${n} минуты назад', ), 
			'common.tipConnectDesc' => 'Нет сети',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => 'Удалить контакт "${param}" и удалить историю чата с этим контактом',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'Занимает ${param1}% памяти устройства (${param2})',
			'common.tipDraft' => 'Черновик',
			'common.tipFailed' => 'Операция не удалась!',
			'common.tipSuccess' => 'Операция успешна!',
			'common.tipTips' => 'Советы',
			'common.titleContact' => 'Контакты',
			'common.today' => 'Сегодня',
			'common.unknown' => 'Неизвестно',
			'common.unknownMessage' => 'Неизвестное сообщение',
			'common.updateLog' => 'Журнал обновлений',
			'common.updateNow' => 'Обновить сейчас',
			'common.uploading' => 'Загрузка…',
			'common.uploadSuccess' => 'Загружено',
			'common.uploadFailed' => 'Не удалось загрузить',
			'common.userDataTips' => 'Включает сообщения, контакты и данные приложения',
			'common.userDisabledOrDeleted' => 'Пользователь отключён или удалён',
			'common.userNotExist' => 'Пользователь не существует',
			'common.version' => 'Версия',
			'common.videoCall' => 'Видеозвонок',
			'common.viewAllGroupMember' => 'Просмотреть всех участников группы',
			'common.voiceCall' => 'Голосовой звонок',
			'common.groupCall' => 'Групповой звонок',
			'common.callDisconnected' => 'Звонок прерван',
			'common.connecting' => 'Подключение…',
			'common.voiceInputNotImplemented' => 'Функция голосового ввода не реализована',
			'common.waitingDownload' => 'Ожидание загрузки',
			'common.waitingPeerAccept' => 'Ожидание принятия приглашения собеседником...',
			'common.warning' => 'Предупреждение:',
			'common.webpageLoading' => 'Загрузка веб-страницы...',
			'common.yesterday' => 'Вчера',
			'common.confirmRemoveFromDenylist' => 'Удалить этого пользователя из чёрного списка?',
			'common.buttonRemove' => 'Удалить',
			'common.removedFromDenylist' => 'Удалено из чёрного списка',
			'common.newEmailAddress' => 'Новый адрес эл. почты',
			'common.emailAddress' => 'Адрес эл. почты',
			'common.enterEmailAddress' => 'Введите адрес эл. почты',
			'common.getVerificationCode' => 'Получить код подтверждения',
			'common.confirmChange' => 'Подтвердить изменение',
			'common.verificationCodeSentToEmail' => 'Код подтверждения будет отправлен на эл. почту',
			'common.verificationCodeSentToMobile' => 'Код подтверждения будет отправлен на телефон',
			'common.sendFailed' => 'Не удалось отправить',
			'common.forceOffline' => 'Выйти из сети',
			'common.forceDeviceOffline' => 'Вывести это устройство из сети',
			'common.forceDeviceOfflineConfirm' => 'Будет отправлена команда выхода из сети на это устройство, продолжить?',
			'common.confirmForceOffline' => 'Подтвердить выход из сети',
			'common.forceOfflineCommandSent' => 'Команда выхода из сети отправлена',
			'common.feedbackSlogan' => 'Ваши предложения - наш стимул к улучшению',
			'common.newFeedback' => 'Новое предложение',
			'common.feedbackHistory' => 'История предложений',
			'common.confirmDelete' => 'Подтвердить удаление',
			'common.verificationCode' => 'Код подтверждения',
			'common.feedbackContent' => 'Содержание предложения',
			'common.officialReply' => 'Официальный ответ',
			'common.setPasswordSecurityTips' => 'Установите пароль для входа и безопасности',
			'common.locationHidden' => 'Ваше местоположение скрыто',
			'common.locationVisible' => 'Ваше местоположение отображается',
			'common.noNearbyPeople' => 'Нет людей рядом',
			'common.clickSearchButtonToFind' => 'Нажмите кнопку поиска выше, чтобы найти людей рядом',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => 'Функция в разработке...',
			'common.addedToDenylist' => 'Добавлено в чёрный список',
			'common.groupAnnouncementPublish' => 'Опубликовать объявление',
			'common.pleaseEnterAnnouncementContent' => 'Пожалуйста, введите содержание объявления',
			'common.selectExpirationDateOptional' => 'Выберите срок действия (необязательно)',
			'common.groupAnnouncementDeleteConfirm' => 'Удалить это объявление?',
			'common.groupAnnouncementDelete' => 'Удалить',
			'common.groupAnnouncementLoadFailed' => 'Не удалось загрузить объявление, попробуйте позже',
			'common.groupAnnouncementPublishFailed' => 'Не удалось опубликовать объявление',
			'common.groupAnnouncementPublishSuccess' => 'Объявление опубликовано',
			'common.groupAnnouncementDeleteFailed' => 'Не удалось удалить объявление',
			'common.groupAnnouncementDeleteSuccess' => 'Объявление удалено',
			'common.privacyClearChatHistory' => 'Очистить историю чата',
			'common.privacyClearChatHistoryConfirm' => 'Вы уверены, что хотите очистить всю историю чата? Это действие нельзя отменить.',
			'common.privacyLogoutAccountConfirm' => 'Удалить аккаунт? Это действие окончательно удалит аккаунт и все данные. Его нельзя отменить.',
			'common.privacySettings' => 'Настройки конфиденциальности',
			'common.searchSettings' => 'Настройки поиска',
			'common.allowSearchByAccount' => 'Разрешить поиск по аккаунту',
			'common.allowSearchByAccountDesc' => 'Другие пользователи могут найти вас через ваш аккаунт',
			'common.allowAddByPhone' => 'Разрешить добавление по мобильному',
			'common.allowAddByPhoneDesc' => 'Другие пользователи могут добавить вас в друзья по вашему номеру мобильного телефона',
			'common.allowAddByQR' => 'Разрешить добавление по QR-коду',
			'common.allowAddByQRDesc' => 'Другие пользователи могут добавить вас в друзья, отсканировав ваш QR-код',
			'common.statusSettings' => 'Настройки статуса',
			'common.showOnlineStatus' => 'Показать онлайн-статус',
			'common.showOnlineStatusDesc' => 'Когда выключено, друзья не видят ваш онлайн-статус и время последнего входа; доставка сообщений не затрагивается',
			'common.allowNearbyVisible' => 'Видимый для находящихся рядом',
			'common.dataSettings' => 'Настройки данных',
			'common.clearChatRecords' => 'Очистить записи чата',
			'common.clearChatRecordsDesc' => 'Очистить все записи чата, это действие нельзя отменить',
			'common.deleteAccountAction' => 'Удалить аккаунт',
			'common.deleteAccountActionDesc' => 'Окончательно удалить аккаунт и все данные. Это действие нельзя отменить.',
			'common.chatHistoryCleared' => 'История чата очищена',
			'common.chatDeleteMessage' => 'Удалить сообщение',
			'common.chatCopy' => 'Копировать',
			'common.chatSaveImage' => 'Сохранить изображение',
			'common.chatDeleteLocalOnly' => 'Только локально',
			'common.chatDeleteFailed' => 'Не удалось удалить',
			'common.chatNetworkErrorDeleteLocal' => 'Не удалось подключиться к сети. Удалить только локальное сообщение?',
			'common.chatDeleteConfirm' => 'Вы уверены, что хотите удалить это сообщение? Это действие нельзя отменить.',
			'common.chatDeleteOnlyLocal' => 'Удалить только у вас, всё ещё видно другим',
			'common.chatDeleteAll' => 'Удалить для всех, нельзя отменить',
			'common.chatInitFailed' => 'Не удалось инициализировать чат',
			'common.cameraShootFailed' => 'Не удалось сделать снимок',
			'common.cameraCapture' => 'Камера',
			'common.cameraModePhoto' => 'Фото',
			'common.cameraModeVideo' => 'Видео',
			'common.cameraRetake' => 'Переснять',
			'common.cameraUse' => 'Использовать',
			'common.cameraNoDevice' => 'Камера не найдена',
			'common.avatarEditAvatar' => 'Редактировать аватар',
			'common.backgroundUseCustomColor' => 'Использовать пользовательский цвет',
			'common.backgroundOnlySolidColor' => 'Применимо только к сплошным фонам',
			'common.backgroundSelectColor' => 'Выбрать цвет',
			'common.profileShareProfile' => 'Поделиться профилем',
			'common.tagClearAllConfirm' => 'Вы уверены, что хотите очистить все теги?',
			'common.tagClearAll' => 'Подтвердить очистку',
			'common.audioPlayFailed' => 'Не удалось воспроизвести',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'Вы были принудительно выведены из сети устройством [${device}]',
			'common.loadingTagDataFailed' => 'Не удалось загрузить данные тегов',
			'common.pleaseEnterContent' => 'Пожалуйста, введите содержание',
			'common.comingSoon' => 'Скоро будет доступно',
			'common.backgroundTransparency' => 'Прозрачность фона',
			'common.defaultBackground' => 'Фон по умолчанию',
			'common.solidColorBackground' => 'Сплошной фон',
			'common.selectImageFailed' => 'Не удалось выбрать изображение',
			'common.locationSelectNotImplemented' => 'Функция выбора местоположения не реализована',
			'common.selectLocationFailed' => 'Не удалось выбрать местоположение',
			'common.sendCardNotImplemented' => 'Функция отправки визитки не реализована',
			'common.voiceSendFailed' => 'Не удалось отправить голосовое',
			'common.featureNotImplemented' => 'Функция не реализована',
			'common.sendCollectionNotImplemented' => 'Функция отправки коллекции не реализована',
			'common.fileOpenNotImplemented' => 'Функция открытия файла не реализована',
			'common.fileShareNotImplemented' => 'Функция обмена файлом не реализована',
			'common.retrySuccess' => 'Повтор успешен',
			'common.deleteSuccess' => 'Успешно удалено',
			'common.localDeleteSuccess' => 'Локальное удаление успешно',
			'common.localDeleteFailed' => 'Локальное удаление не удалось',
			'common.revokeSuccess' => 'Успешно отозвано',
			'common.editContentCannotBeEmpty' => 'Содержание редактирования не может быть пустым',
			'common.editSuccess' => 'Успешно отредактировано',
			'common.enabled' => 'Включено',
			'common.disabled' => 'Отключено',
			'common.fontSizeSettingUpdated' => 'Настройка размера шрифта обновлена',
			'common.fontSizeSetting' => 'Настройка размера шрифта',
			'common.fontTooSmallMayAffect' => 'Шрифт слишком маленький, может повлиять на чтение',
			'common.dragSliderAdjustFontSize' => 'Перетащите ползунок для изменения размера шрифта',
			'common.personalInfo' => 'Личная информация',
			'common.nicknameNotSet' => 'Никнейм не установлен',
			'common.basicInfo' => 'Основная информация',
			'common.contactInfo' => 'Контактная информация',
			'common.editTags' => 'Редактировать теги',
			'common.quickActions' => 'Быстрые действия',
			'common.noNewFriendRequests' => 'Нет новых запросов дружбы',
			'common.pleaseEnterVerificationMessage' => 'Пожалуйста, введите сообщение подтверждения',
			'common.unknownRegion' => 'Неизвестный регион',
			'common.noCommonGroups' => 'Нет общих групп',
			'common.noMoreInfo' => 'Нет больше информации',
			'common.verificationMessage' => 'Сообщение подтверждения',
			'common.burnEnabledMessage' => ({required Object duration}) => 'После включения: Сообщения будут автоматически удалены через ${duration} после прочтения',
			'common.burnDisabledMessage' => 'После отключения: Сообщения не будут автоматически удалены',
			'common.noGroupAnnouncement' => 'Нет объявления группы',
			'common.featureComingSoon' => 'Функция скоро будет доступна',
			'common.understood' => 'Понятно',
			'common.noProblem' => 'Без проблем',
			'common.onMyWay' => 'Уже в пути',
			'common.operationOptions' => 'Операции',
			'common.copyTextContent' => 'Копировать текстовое содержание',
			'common.shareWithOtherFriends' => 'Поделиться с другими друзьями',
			'common.addTagsToFavorites' => 'Добавить теги в избранное',
			'common.addRemarkToFavorites' => 'Добавить примечание в избранное',
			'common.deleteThisCollection' => 'Удалить эту коллекцию',
			'common.changeSuccess' => 'Успешно изменено',
			'common.lengthOk' => 'Длина в порядке',
			'common.confirmNewPassword' => 'Подтвердите новый пароль',
			'common.validationPassed' => 'Проверка пройдена',
			'common.momentsContentHint' => 'Поделитесь чем-нибудь...',
			'common.momentsAddMedia' => 'Добавить медиа',
			'common.momentsAllowUidsLabel' => 'UID с доступом (через запятую)',
			'common.momentsNoData' => 'Нет публикаций',
			'common.momentsDeleteConfirm' => 'Удалить эту публикацию?',
			'common.momentsDeleteCommentConfirm' => 'Удалить этот комментарий?',
			'common.momentsNotFound' => 'Публикация не найдена или нет доступа',
			'common.momentsContentOrMediaRequired' => 'Заполните текст или добавьте медиа',
			'common.momentsPublishFailed' => 'Не удалось опубликовать',
			'common.momentsAllowComment' => 'Разрешить комментарии',
			'common.momentsNoComments' => 'Нет комментариев',
			'common.momentsCommentFailed' => 'Не удалось добавить комментарий, попробуйте позже',
			'common.momentsDeleteFailed' => 'Не удалось удалить, попробуйте позже',
			'common.momentsReportSubmitted' => 'Жалоба отправлена',
			'common.momentsReportFailed' => 'Не удалось отправить жалобу, попробуйте позже',
			'common.momentReportReasonSpam' => 'Спам или реклама',
			'common.momentReportReasonHarassment' => 'Домогательства',
			'common.momentReportReasonPorn' => 'Порнография',
			'common.momentReportReasonFraud' => 'Мошенничество',
			'common.momentReportReasonInfringement' => 'Нарушение авторских прав',
			'common.momentReportReasonOther' => 'Другое',
			'common.momentReportReasonPrompt' => 'Выберите причину',
			'common.momentsLoadMoreComments' => 'Ещё комментарии',
			'common.momentsUploadFailed' => 'Не удалось загрузить медиа, попробуйте позже',
			'common.saveFailed' => 'Не удалось сохранить',
			'common.confirm' => 'Подтвердить',
			'common.success' => 'Успешно',
			'common.personalDisplay' => 'Личное отображение',
			'common.personalSignature' => 'Личная подпись',
			'common.personalBackground' => 'Личный фон',
			'common.expression' => 'Эмодзи',
			'common.extendedInfo' => 'Дополнительная информация',
			'common.profession' => 'Профессия',
			'common.shareFailed' => 'Не удалось поделиться',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => 'Профиль в формате ${param} экспортирован и скопирован в буфер обмена',
			'common.setRegion' => 'Установить регион',
			'common.deleteOperationAbnormal' => 'Неверная операция удаления, попробуйте снова',
			'common.revoking' => 'Отзыв...',
			'common.editing' => 'Редактирование...',
			'common.messageIdCannotBeEmpty' => 'ID сообщения пуст, невозможно выполнить операцию',
			'common.startRevokeMessageFlow' => 'Начало отзыва сообщения',
			'common.revokeMessageTracking' => 'Отслеживание отзыва сообщения',
			'common.useNewActionMechanism' => 'Использовать новый механизм действий',
			'common.revokeMessageSendResult' => 'Результат отправки отзыва сообщения',
			'common.revokeRequestSendComplete' => 'Запрос на отзыв отправлен',
			'common.revokeFailed' => 'Не удалось отозвать',
			'common.revokeMessageException' => 'Исключение при отзыве сообщения',
			'common.revokeOperationAbnormal' => 'Неверная операция отзыва',
			'common.startEditMessageFlow' => 'Начало редактирования сообщения',
			'common.editMessageTracking' => 'Отслеживание редактирования сообщения',
			'common.newContent' => 'Новое содержание',
			'common.editMessageSendResult' => 'Результат отправки редактирования сообщения',
			'common.editRequestSendComplete' => 'Запрос на редактирование отправлен',
			'common.editFailed' => 'Не удалось отредактировать',
			'common.editMessageException' => 'Исключение при редактировании сообщения',
			'common.editOperationAbnormal' => 'Неверная операция редактирования',
			'common.error' => 'Ошибка',
			'common.cannotOpenWebpage' => 'Не удаётся открыть веб-страницу',
			'common.selectImageFailedWithError' => 'Не удалось выбрать изображение',
			'common.reactionAdded' => 'Реакция добавлена',
			'common.reactionCancelled' => 'Реакция отменена',
			'common.retryFailedPleaseCheckNetwork' => 'Ошибка повтора. Проверьте сеть',
			'common.retryAbnormal' => 'Неверная попытка повтора',
			'common.deleteFailedPleaseTryAgain' => 'Ошибка удаления. Попробуйте снова',
			'common.deleteFailedPleaseCheckNetwork' => 'Ошибка удаления. Проверьте сеть',
			'common.seconds' => 'секунды',
			'common.settingFailedPleaseTryAgain' => 'Не удалось выполнить настройку, попробуйте снова',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => 'Частичное удаление успешно: ${success} успешно, ${fail} не удалось',
			'common.recordingCancelled' => 'Запись отменена',
			'common.pullOfflineMessagesFailed' => 'Ошибка загрузки сообщений',
			'common.pullOfflineMessagesAbnormal' => 'Неверное получение офлайн-сообщений',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'Ошибка выхода. Проверьте сеть',
			'common.permissionOnlySupportAndroidAndIos' => 'Поддерживается только на Android и iOS',
			'common.retryingSend' => 'Повтор отправки...',
			'common.quickReplyOk' => 'ОК',
			'common.quickReplyOkThanks' => 'ОК, спасибо',
			'common.noDetailedInfo' => 'Этот пользователь не установил подробную личную информацию',
			'common.noNewRegisteredUsers' => 'Нет новых зарегистрированных пользователей Пожалуйста, попробуйте позже',
			'common.newRegisteredUsersTip' => 'Здесь отображаются недавно зарегистрированные пользователи, вы можете добавить их в друзья',
			'common.notificationFriendRequest' => 'Заявка в друзья',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} хочет добавить вас в друзья',
			'common.notificationGroupInvite' => 'Приглашение в группу',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} приглашает вас в группу ${groupName}',
			'common.youRevokedMessage' => 'Вы отозвали сообщение',
			'common.otherRevokedMessage' => 'Собеседник отозвал сообщение',
			'common.networkFailureTryAgain' => 'Сетевая ошибка, попробуйте снова!',
			'common.networkNotAvailable' => 'Сеть в данный момент недоступна.',
			'common.pleaseCheckNetworkConnection' => 'Пожалуйста, проверьте ваше сетевое подключение.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => 'Нет избранного. Добавьте интересные сообщения!',
			'common.fontPreviewText' => 'Просмотр размера шрифта',
			'common.smaller' => 'Меньше',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => 'Текущий: ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => 'Действует до: ${time}',
			'common.groupAlbumCreateFailed' => 'Не удалось создать, попробуйте позже',
			'common.groupAlbumDeleteTitle' => 'Удалить альбом группы',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'Удалить альбом «${name}»?',
			'common.groupAlbumDeleted' => 'Альбом удалён',
			'common.groupAlbumDeleteFailed' => 'Не удалось удалить, попробуйте позже',
			'common.groupAlbumRenameFailed' => 'Не удалось переименовать, попробуйте позже',
			'common.groupAlbumUploadTooltip' => 'Загрузить фото',
			'common.groupAlbumDeleteTooltip' => 'Удалить альбом',
			'common.groupAlbumNoAlbum' => 'Нет альбомов',
			'common.groupAlbumPhotoReadFailed' => 'Не удалось прочитать фото, попробуйте ещё раз',
			'common.groupAlbumPhotoUploaded' => 'Фото загружено',
			'common.groupAlbumPhotoUploadFailed' => 'Не удалось загрузить фото, попробуйте позже',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => 'Повторить загрузку ${count} неудачных фото',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => 'Загружено: ${success}, не удалось: ${fail}',
			'common.groupAlbumCreateTooltip' => 'Создать альбом',
			'common.groupAlbumPhotoBatchDeleteTitle' => 'Удалить фото',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => 'Удалить выбранные фото (${count})?',
			'common.groupAlbumPhotoDeleteFailed' => 'Не удалось удалить, попробуйте позже',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => 'Удалено фото: ${count}',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => 'Удалено: ${success}, не удалось: ${fail}',
			'common.groupAlbumPhotoDeleteTitle' => 'Удалить фото',
			'common.groupAlbumPhotoDeleteConfirm' => 'Удалить это фото?',
			'common.groupAlbumPhotoDeleted' => 'Фото удалено',
			'common.groupAlbumPhotoBatchDeleteTooltip' => 'Удалить выбранные',
			'common.groupAlbumPhotoExitSelection' => 'Выйти из выбора',
			'common.groupAlbumPhotoOpenFailed' => 'Не удаётся открыть ссылку на фото',
			'common.groupAlbumPhotoNotFound' => 'Фото не найдено или удалено',
			'common.groupAlbumPhotoOpenExternal' => 'Открыть в приложении',
			'common.groupAlbumPhotoCoverUpdated' => 'Обложка установлена',
			'common.groupAlbumPhotoCoverFailed' => 'Не удалось установить обложку, попробуйте позже',
			'common.groupAlbumPhotoNext' => 'Далее',
			'common.groupAlbumPhotoResolution' => 'Разрешение',
			'common.groupAlbumPhotoUploader' => 'Загрузил',
			'common.sectionDisplay' => 'Отображение',
			'common.sectionTheme' => 'Тема',
			'common.selectLanguage' => 'Выбор языка',
			'common.completionSuggestions' => 'Рекомендации:',
			'common.sectionGeneral' => 'Основные',
			'common.sectionPrivacySecurity' => 'Конфиденциальность и безопасность',
			'common.sectionHelpAbout' => 'Справка и о приложении',
			'common.msgOnlyVisibleToParties' => 'Сообщения видны только отправителю и получателю',
			'common.msgNotEncrypted' => 'Сообщения передаются без шифрования',
			'common.unreadCount' => ({required Object count}) => '${count} непрочитанных',
			'common.durationMinutes' => ({required Object count}) => '${count} мин',
			'common.durationSeconds' => ({required Object count}) => '${count} сек',
			'common.rechargeAmountError' => 'Введите сумму от 0.01 до 10000 юаней',
			'common.rechargeSuccess' => 'Счёт пополнен',
			'common.rechargeConfirm' => 'Подтвердить пополнение',
			'common.transactionHistory2' => 'История операций',
			'common.noTransactionHistory' => 'Нет операций',
			'common.transactionTypeIncome' => 'Пополнение',
			'common.transactionTypeExpense' => 'Списание',
			'common.sectionLoginCredentials' => 'Учётные данные',
			'common.channelInvitations' => 'Приглашения в канал',
			'common.acceptInvitationFailed' => 'Не удалось принять приглашение',
			'common.rejectInvitationFailed' => 'Не удалось отклонить приглашение',
			'common.invitationAccepted' => 'Приглашение принято',
			'common.invitationRejected' => 'Приглашение отклонено',
			'common.invitationStatusPending' => 'Ожидает',
			'common.invitationStatusAccepted' => 'Принято',
			'common.invitationStatusRejected' => 'Отклонено',
			'common.invitationStatusExpired' => 'Истекло',
			'common.invitationStatusCancelled' => 'Отменено',
			'common.invitationStatusUnknown' => 'Неизвестно',
			'common.noReceivedInvitations' => 'Нет полученных приглашений',
			'common.noSentInvitations' => 'Нет отправленных приглашений',
			'common.processingDots' => 'Обработка...',
			'common.purchaseFailed' => 'Не удалось купить, попробуйте позже',
			'common.purchaseSuccess' => 'Покупка совершена',
			'common.insufficientBalanceTitle' => 'Недостаточно средств',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => 'Текущий баланс ${currency} ${balance}, требуется ${currency} ${price}. Сначала пополните счёт.',
			'common.goRecharge' => 'Пополнить счёт',
			'common.noOrders' => 'Нет заказов',
			'common.orderDetailLoadFailed' => 'Не удалось загрузить заказ',
			'common.orderNoLabel' => ({required Object no}) => 'Заказ: ${no}',
			'common.orderStatusCancelled' => 'Отменено',
			'common.orderStatusUnknown' => 'Неизвестно',
			'common.fileOpenFailed' => 'Не удаётся открыть этот файл',
			'common.e2eeLocalBackup' => 'Локальная резервная копия',
			'common.e2eeLocalBackupDesc' => 'Экспорт зашифрованной резервной копии на устройство или в облако',
			'common.e2eeDeleteKey' => 'Удалить ключ',
			'common.e2eeDeleteKeyDesc' => 'Удалить ключ с устройства (без возможности восстановления)',
			'common.e2eeCurrentKeyInfo' => 'Текущий ключ',
			'common.e2eeE2EEEnabled' => 'Сквозное шифрование включено',
			'common.e2eeNoKeyDetected' => 'Ключ E2EE не найден',
			'common.e2eeNoKeyDesc' => 'Сначала создайте пару ключей или восстановите из резервной копии',
			'common.e2eeAboutTitle' => 'О сквозном шифровании',
			'common.e2eeInfoPoint1' => '• Сообщения шифруются до отправки, сервер не видит содержимое',
			'common.e2eeInfoPoint2' => '• При смене устройства или удалении ключа старые сообщения могут не расшифроваться',
			'common.e2eeInfoPoint3' => '• Регулярно создавайте резервные копии ключа, чтобы не потерять данные',
			'common.e2eeExportBackup' => 'Экспортировать копию',
			'common.e2eeExportBackupDesc' => 'Создать зашифрованную резервную копию',
			'common.e2eeImportBackup' => 'Импортировать копию',
			'common.e2eeImportBackupDesc' => 'Восстановить ключ из резервной копии',
			'common.e2eeGenerateKeyConfirm' => 'Создать новую пару ключей E2EE?',
			'common.e2eeWarnOldMessagesLost' => '• Старые сообщения нельзя будет расшифровать',
			'common.e2eeWarnNeedNewBackup' => '• Потребуется создать новую резервную копию',
			'common.e2eeConfirmGenerate' => 'Создать',
			'common.aiPlaintextConfirmTitle' => 'Незашифрованный чат с ИИ-ассистентом',
			'common.aiPlaintextConfirmBody' => 'Сообщения и вложения в этом чате НЕ защищены сквозным шифрованием; сервер может их прочитать.',
			'common.aiPlaintextConfirmNote' => 'Это устройство запомнит подтверждение и спросит снова, если личность или ключ собеседника изменятся.',
			'common.aiPlaintextConfirmOk' => 'Понятно, отправить',
			'common.aiPlaintextConfirmCancel' => 'Отмена',
			'common.e2eeDeleteKeyConfirm' => 'Удалить текущий ключ?',
			'common.e2eeWarnCannotRestore' => '• После удаления восстановление невозможно',
			'common.e2eeWarnAllMsgsLost' => '• Все сообщения E2EE нельзя будет расшифровать',
			'common.e2eeConfirmDelete' => 'Удалить',
			'common.e2eeKeyGeneratedSuccess' => 'Ключ создан',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'ID устройства: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'ID ключа: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => 'Создан: ${time}',
			'common.e2eeImportantNote' => 'Важно',
			'common.e2eeWarnOldMayNotDecrypt' => '• Старые сообщения могут не расшифроваться',
			'common.e2eeSuggestBackupNow' => '• Рекомендуем сразу экспортировать копию',
			'common.e2eeGoBackup' => 'Создать копию',
			'common.e2eeKeyGenerateFailed' => 'Не удалось создать ключ, попробуйте ещё раз',
			'common.e2eeKeyDeleted' => 'Ключ удалён',
			'common.e2eeDeleteFailed' => 'Не удалось удалить, попробуйте ещё раз',
			'common.webFeatureNotification' => 'Уведомления на рабочем столе',
			'common.webFeatureNotificationDesc' => 'Получайте уведомления о новых сообщениях даже с закрытой вкладкой',
			'common.webQRConfirmOnPhone' => 'Подтвердите вход на телефоне',
			'common.webQRLoginFailed' => 'Не удалось войти',
			'common.webQRLoginSuccess' => 'Вход выполнен',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'Истекает через ${seconds} сек',
			'common.webQRStatusFailed' => 'Не удалось войти, попробуйте ещё раз',
			'common.webQRStatusSuccess' => 'Перенаправление...',
			'common.webLoginEmptyError' => 'Введите аккаунт и пароль',
			'common.webQRGenerateFailed' => 'Не удалось создать QR-код',
			'common.webQRTokenInvalid' => 'Недействительный токен входа',
			'common.e2eeErrNoRecipientKey' => 'Не удалось получить ключ устройства собеседника, сообщение не отправлено',
			'common.e2eeDecryptFailed' => 'Не удалось расшифровать сообщение',
			'common.e2eeDecryptFailedReasons' => 'Сообщение не удалось расшифровать. Возможные причины:',
			'common.e2eeDecryptReasonOtherDevice' => '• Вы вошли на другом устройстве',
			'common.e2eeDecryptReasonKeyExpired' => '• Срок действия ключа устройства истёк',
			'common.e2eeDecryptReasonDataCorrupt' => '• Повреждены данные приложения',
			'common.e2eeDecryptChooseSolution' => 'Выберите решение:',
			'common.e2eeDecryptRecreateHint' => 'Примечание: после повторного создания собеседнику нужно получить ваш новый ключ; зашифрованные сообщения, не доставленные во время смены, могут не отправиться повторно автоматически. История сообщений не затрагивается.',
			'common.e2eePeerKeyChanged' => 'Код безопасности этого контакта изменился (возможно, переустановлено приложение или сменено устройство). Если для вас важна безопасность, подтвердите личность собеседника другим способом.',
			'common.e2eeDecryptActionRecreateKey' => 'Создать ключ заново (рекомендуется)',
			'common.e2eeDecryptActionRelogin' => 'Войти заново',
			'common.e2eeDecryptActionRemindLater' => 'Напомнить позже',
			'common.e2eeBackupExportTitle' => 'Экспорт резервной копии E2EE',
			'common.e2eeBackupPwdCantRecover' => '• Пароль резервной копии нельзя восстановить, обязательно запомните его!',
			'common.e2eeBackupStoreMultipleNote' => '• Храните копию в нескольких надёжных местах (почта, облако, флешка)',
			'common.e2eeBackupPwdLabel' => 'Пароль резервной копии *',
			'common.e2eeBackupPwdHint' => 'Минимум 12 символов: заглавные и строчные буквы, цифры, спецсимволы',
			'common.e2eeBackupConfirmPwdLabel' => 'Подтвердите пароль *',
			'common.e2eeBackupConfirmPwdHint' => 'Введите пароль ещё раз',
			'common.e2eeBackupNoteLabel' => 'Заметка (необязательно)',
			'common.e2eeBackupNoteHint' => 'Например: копия основного телефона - январь 2026',
			'common.e2eeBackupPwdStrengthLabel' => 'Надёжность пароля',
			'common.e2eeBackupPwdWeak' => 'Слабый - повысьте сложность',
			'common.e2eeBackupPwdMedium' => 'Средний - увеличьте длину или сложность',
			'common.e2eeBackupPwdStrong' => 'Надёжный - подходит',
			'common.e2eeBackupPwdVeryStrong' => 'Очень надёжный - безопасно',
			'common.e2eeBackupGenerateBtn' => 'Создать файл копии',
			'common.e2eeBackupFileGenerated' => 'Файл резервной копии создан!',
			'common.e2eeBackupShareBtn' => 'Отправить через почту/облако',
			'common.e2eeBackupShareContent' => 'Это файл резервной копии ключей Imboy E2EE. Храните в безопасности и не передавайте другим.',
			'common.e2eeBackupErrPwdMismatch' => 'Пароли не совпадают',
			'common.e2eeBackupErrNoKeyData' => 'Не удалось получить данные ключа',
			'common.e2eeBackupErrExportFailed' => 'Не удалось экспортировать, попробуйте ещё раз',
			'common.e2eeBackupErrShareFailed' => 'Не удалось отправить, попробуйте ещё раз',
			'common.e2eeBackupExportSuccessTitle' => 'Резервная копия экспортирована',
			'common.e2eeBackupExportSuccessBody' => 'Резервная копия ключа E2EE успешно создана.',
			'common.e2eeBackupImportantNoteColon' => 'Важно:',
			'common.e2eeBackupKeepSafe' => '• Храните файл копии и пароль в безопасности',
			'common.e2eeBackupStoreMultipleLoc' => '• Храните файл в нескольких надёжных местах',
			'common.e2eeBackupPwdCantRecoverNote' => '• Пароль нельзя восстановить, обязательно запомните его',
			'common.e2eeBackupImportTitle' => 'Импорт резервной копии E2EE',
			'common.e2eeBackupImportGuide' => 'Инструкция по импорту',
			'common.e2eeBackupImportReplaceKey' => '• После импорта текущий ключ E2EE будет заменён',
			'common.e2eeBackupImportTrustedSource' => '• Убедитесь, что файл из надёжного источника',
			'common.e2eeBackupSelectFile' => 'Выбрать файл копии',
			'common.e2eeBackupSelectFileHint' => 'Выберите файл копии (.enc)',
			'common.e2eeBackupInfoTitle' => 'Информация о копии',
			'common.e2eeBackupVersionLabel' => 'Версия',
			'common.e2eeBackupAlgorithmLabel' => 'Алгоритм',
			'common.e2eeBackupFileSizeLabel' => 'Размер файла',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} байт',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'Файл: ${name}',
			'common.e2eeBackupFileValid' => '✓ Формат файла корректен',
			'common.e2eeBackupImportPwdHint' => 'Введите пароль, заданный при создании копии',
			'common.e2eeBackupImportBtn' => 'Импортировать ключ',
			'common.e2eeBackupErrSelectFile' => 'Не удалось выбрать файл, попробуйте ещё раз',
			'common.e2eeBackupErrValidateFailed' => 'Ошибка проверки файла, проверьте формат',
			'common.e2eeBackupErrImportFailed' => 'Не удалось импортировать, проверьте пароль',
			'common.e2eeBackupImportSuccessTitle' => 'Импорт выполнен',
			'common.e2eeBackupImportSuccessBody' => 'Ключ E2EE восстановлен!',
			'common.e2eeBackupImportSuccessNote' => 'Примечание: прочитать соответствующую историю позволяют только групповые сессии, включённые в эту резервную копию и успешно сохранённые. Историю личных чатов восстановить нельзя, поскольку ключи 1:1 не копируются между устройствами.',
			'common.e2eeBackupHistoryGrantTitle' => 'Восстановить исторические ключи групп',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'Это отдельно разрешит устройству восстановить ${count} ключей групп и расшифровывать историю только в пределах поколения членства и диапазона номеров сообщений каждого ключа. Ключи идентификации уже восстановлены; отмена пропустит эти ключи групп.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => 'Исторические ключи групп: ${restored} разрешено и восстановлено, ${omitted} пропущено',
			'common.e2eeBackupErrAccountMismatch' => 'Эта резервная копия принадлежит другой учётной записи; восстановление отклонено',
			'common.e2eeBackupErrStaleBackup' => 'Эта копия старее последнего успешного восстановления на этом устройстве (возможен повтор); отклонено',
			'common.e2eeBackupRestorePartialTitle' => 'Частично завершено',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'Ключи E2EE восстановлены; запись групповых ключей прервана (${written}/${total} записей). Импортируйте тот же файл заново, чтобы продолжить — повторная запись безопасна',
			'common.e2eeBackupSafetyNumberChangedNote' => 'Ключ личности устройства изменён, поэтому номера безопасности с контактами изменятся. Проверьте заново',
			'common.e2eeBackupCreatedAtRow' => 'Дата создания',
			'common.e2eeBackupCloudUploadBtn' => 'Сохранить в облако',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'Сохранено в облаке (версия ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => 'Не удалось создать облачную копию, повторите попытку',
			'common.e2eeBackupCloudRestoreTitle' => 'Восстановить из облачной копии',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'Обнаружена облачная копия (версия ${version})',
			'common.e2eeBackupCloudRestoreBtn' => 'Восстановить из облака',
			'common.e2eeBackupCloudRestoreConfirmNote' => 'Восстановление заменит текущие ключи E2EE на этом устройстве',
			'common.e2eeBackupCloudPwdHint' => 'Введите парольную фразу резервной копии',
			'common.e2eeBackupErrNoCloudBackup' => 'Облачная копия отсутствует',
			'common.e2eeBackupErrCloudPwd' => 'Неверная парольная фраза или копия повреждена',
			'common.e2eeBackupErrCloudRestoreFailed' => 'Не удалось восстановить из облака, повторите попытку',
			'common.e2eeBackupUrlImportTitle' => 'Или импорт по ссылке',
			'common.e2eeBackupUrlImportHint' => 'Вставьте URL файла резервной копии (только HTTPS); он будет загружен и проверен автоматически',
			'common.e2eeBackupUrlFieldLabel' => 'URL файла резервной копии',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'Скачать и проверить',
			'common.e2eeBackupUrlDownloading' => 'Загрузка…',
			'common.e2eeBackupErrUrlInvalid' => 'Недействительный URL, только HTTPS',
			'common.e2eeBackupErrUrlDownload' => 'Ошибка загрузки, проверьте URL и сеть',
			'common.e2eeBackupErrUrlTimeout' => 'Время загрузки истекло, повторите',
			'common.e2eeBackupErrUrlTls' => 'Ошибка защищённого соединения, не удалось проверить сертификат сервера',
			'common.e2eeBackupErrUrlHttp' => 'Сервер вернул ошибку',
			'common.e2eeBackupErrUrlEmpty' => 'Сервер вернул пустое содержимое',
			'common.e2eeBackupErrUrlTooLarge' => 'Файл слишком велик (превышает лимит 10 МБ)',
			'common.passwordEncryptFailed' => 'Не удалось зашифровать пароль',
			'common.initConfigTimeout' => 'Тайм-аут загрузки настроек: проверьте сеть или состояние сервера',
			'common.initConfigNetworkError' => ({required Object code}) => 'Сетевой сбой или сбой сервера (HTTP ${code})',
			'common.initConfigProtocolError' => 'Ошибка протокола ответа сервера',
			'common.initConfigFetchFailed' => 'Не удалось загрузить настройки, проверьте сеть',
			'common.saveFailedRetry' => 'Не удалось сохранить, попробуйте ещё раз',
			'common.downloadFileNotFound' => 'Файл загрузки не найден, попробуйте ещё раз',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'Ошибка проверки файла, перезагрузка (${retry}/${max})',
			'common.downloadHashFailed' => 'Многократная ошибка проверки файла, проверьте сеть и попробуйте ещё раз',
			'common.buttonBackHome' => 'На главную',
			'common.featureNotEnabled' => 'Эта функция отключена',
			'common.featureDisabledName' => ({required Object name}) => 'Функция ${name} отключена и временно недоступна',
			'common.imageLoadFailed' => 'Не удалось загрузить',
			'common.loadFailedWithError' => ({required Object error}) => 'Ошибка загрузки: ${error}',
			'common.webAudioNotSupported' => 'Воспроизведение голосовых сообщений в Web не поддерживается',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'Не удалось создать ключ: ${error}',
			'common.redPacket' => 'Красный конверт',
			'common.transfer' => 'Перевод',
			'common.withdraw' => 'Вывод средств',
			'common.redPacketSend' => 'Отправить конверт',
			'common.redPacketDetail' => 'Детали конверта',
			'common.transferSend' => 'Сделать перевод',
			'common.greetingDefault' => 'Счастья и процветания!',
			'common.transferAmountYuan' => ({required Object amount}) => 'Перевод: ${amount} юаней',
			'common.insufficientBalance' => 'Недостаточно средств',
			'common.withdrawSuccess' => 'Вывод выполнен',
			'common.withdrawConfirm' => 'Подтвердить вывод',
			'common.withdrawFeeNotice' => 'Комиссия и срок зачисления определяются фактическим расчётом',
			'common.withdrawAmountError' => 'Введите сумму не менее 0.01 юаня',
			'common.withdrawAccountEmpty' => 'Введите счёт для вывода',
			'common.withdrawMethod' => 'Способ вывода',
			'common.withdrawAmountLabel' => 'Сумма вывода',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'Баланс кошелька ￥${balance}',
			'common.withdrawAccountHintAlipay' => 'Счёт для вывода (email или номер телефона)',
			'common.withdrawAccountHintWechat' => 'Счёт для вывода (ID WeChat)',
			'common.withdrawAlipayFormatError' => 'Введите корректный email или номер телефона Alipay',
			'common.withdrawWechatFormatError' => 'Введите корректный ID WeChat (6–20 символов, начинается с буквы)',
			'common.withdrawConfirmAmount' => ({required Object amount}) => 'Сумма вывода: ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => 'Метод вывода: ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => 'Счёт для вывода: ${account}',
			'common.showPassword' => 'Показать пароль',
			'common.hidePassword' => 'Скрыть пароль',
			'common.turnOnFlashlight' => 'Включить фонарик',
			'common.turnOffFlashlight' => 'Выключить фонарик',
			'common.pauseScan' => 'Приостановить сканирование',
			'common.resumeScan' => 'Возобновить сканирование',
			'common.enterFullscreen' => 'Включить полноэкранный режим',
			'common.exitFullscreen' => 'Выйти из полноэкранного режима',
			'common.developer' => 'Разработчик',
			'common.fontSizeOptionSmall' => 'Мелкий',
			'common.fontSizeOptionNormal' => 'Стандартный',
			'common.fontSizeOptionMedium' => 'Средний',
			'common.fontSizeOptionLarge' => 'Крупный',
			'common.fontSizeOptionExtraLarge' => 'Очень крупный',
			'common.fontSizeOptionHuge' => 'Огромный',
			'common.searchFailedRetry' => 'Поиск не удался, повторите попытку',
			'common.searchDisabledTitle' => 'Поиск по сообщениям недоступен',
			'common.searchDisabledByEncryption' => 'Включено сквозное шифрование: сервер не может читать сообщения, поэтому полнотекстовый поиск недоступен',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'Формат видео не поддерживается, не удаётся найти соответствующее видео',
			'common.amountMustPositive' => 'Сумма должна быть больше 0',
			'common.answer' => 'Ответить',
			'common.collapse' => 'Свернуть',
			'common.complianceKeyChangedActionConfirm' => 'Подтвердить ротацию',
			'common.complianceKeyChangedActionKeep' => 'Отложить подтверждение',
			'common.complianceKeyChangedBody' => 'Открытый ключ комплаенс-аудита, выданный сервером, не совпадает с локально зафиксированным значением. Если это намеренная ротация ключа администратором, нажмите «Подтвердить ротацию»; иначе не отправляйте зашифрованные сообщения и обратитесь к администратору для проверки.',
			'common.complianceKeyChangedTitle' => 'Ключ комплаенс-аудита изменён',
			'common.declineCall' => 'Отклонить',
			'common.e2eeErrPeerNotOnboarded' => 'Собеседник ещё не входил ни на одном устройстве, зашифрованная отправка пока невозможна; дождитесь его входа и повторите',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'Ключ восстановления скопирован; буфер обмена будет очищен через ${seconds} сек, сохраните его как можно скорее',
			'common.e2eeErrAttachmentSeal' => 'Не удалось запечатать зашифрованное вложение, файл не загружен. Повторите попытку позже',
			'common.e2eeErrForwardPlaintextTarget' => 'Целевой чат не использует сквозное шифрование, переслать зашифрованное вложение невозможно',
			'common.e2eeErrForwardUndecryptable' => 'Не удалось расшифровать исходное зашифрованное вложение на этом устройстве; пересылка не выполнена',
			'common.e2eeRetryFailedMessages' => 'Повторить сообщения с ошибкой расшифровки',
			'common.e2eeRetryFailedDone' => ({required Object count}) => 'Повторно обработано сообщений с ошибкой расшифровки: ${count}',
			'common.e2eeRetryFailedNone' => 'Нет сообщений для повтора',
			'common.e2eeModeStandard' => 'Стандартный режим',
			'common.e2eeModeCompliance' => 'Комплаенс-шифрование',
			'common.e2eeModeStrict' => 'Сквозное шифрование',
			'common.e2eeRecoveryKeySaveNote' => 'Немедленно сохраните этот ключ восстановления (скриншот или менеджер паролей). Если забудете парольную фразу, это единственная возможность расшифровать резервную копию; без него восстановление станет невозможным навсегда.',
			'common.e2eeRecoveryKeyTitle' => 'Ключ восстановления',
			'common.e2eeUseRecoveryKey' => 'Создать ключ восстановления (запасной доступ при забытой парольной фразе)',
			'common.enterAmount' => 'Введите сумму',
			'common.expandFull' => 'Развернуть',
			'common.f2fEnteringGroup' => ({required Object count}) => 'К групповому чату присоединились: ${count} чел.',
			'common.f2fSecretCode' => 'Секретный код',
			'common.hoursAgo' => 'ч. назад',
			'common.minutesAgo' => 'мин. назад',
			'common.initConfigDecryptFailed' => 'Не удалось расшифровать конфигурацию: ключ безопасности приложения не совпадает с серверным. Обновите приложение или обратитесь к администратору',
			'common.justNow' => 'Только что',
			'common.me' => 'Я',
			'common.minimize' => 'Свернуть',
			'common.momentsHasFailedUploads' => 'Часть медиа не загружена. Повторите попытку или удалите их перед публикацией',
			'common.noHistory' => 'Нет истории',
			'common.noNewRegisteredUsersTitle' => 'Новых пользователей пока нет',
			'common.payReceiveSuccess' => 'Платёж получен!',
			'common.purchaseConfirming' => 'Платёж подтверждается, проверьте статус заказа позже',
			'common.reconnecting' => 'Слабое соединение, переподключение...',
			'common.redPacketAmountTooSmall' => 'Общая сумма — не менее количества × 0.01 юаня',
			'common.redPacketBrand' => 'Красный конверт IMBoy',
			'common.redPacketCount' => 'Количество конвертов',
			'common.redPacketCountEmpty' => 'Введите количество конвертов',
			'common.redPacketCountMin' => 'Количество конвертов — не менее 1',
			'common.redPacketCountUnit' => 'шт.',
			'common.redPacketCurrentLucky' => 'Тип: конверт на удачу',
			'common.redPacketCurrentNormal' => 'Тип: обычный конверт',
			'common.redPacketDialogSubtitle' => 'Удачи и благополучия!',
			'common.redPacketDialogTitle' => 'Красный конверт для вас',
			'common.redPacketFetchError' => 'Ошибка загрузки деталей конверта',
			'common.redPacketFetchFailed' => 'Не удалось загрузить детали конверта',
			'common.redPacketGreetingLabel' => 'Подпись / пожелание',
			'common.redPacketNotFound' => 'Конверт не существует или удалён',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'Пользователь: ${uid}',
			'common.redPacketSingleAmount' => 'Сумма на конверт',
			'common.redPacketStuffLucky' => 'Наполнить конверт',
			'common.redPacketStuffNormal' => 'Отправить из кошелька',
			'common.redPacketSwitchToLucky' => 'Переключить на конверт на удачу',
			'common.redPacketSwitchToNormal' => 'Переключить на обычный конверт',
			'common.redPacketTotalAmount' => 'Общая сумма',
			'common.redPacketView' => 'Просмотреть конверт',
			'common.switchCamera' => 'Переключить камеру',
			'common.timeDaysShort' => ({required Object count}) => '${count} д',
			'common.timeHoursShort' => ({required Object count}) => '${count} ч',
			'common.timeMinutesShort' => ({required Object count}) => '${count} мин',
			'common.timeNowShort' => 'сейчас',
			'common.transferAccepted' => 'Получено',
			'common.transferAmountLabel' => 'Сумма перевода',
			'common.transferConfirm' => 'Подтвердить перевод',
			'common.transferDefaultRemark' => 'Перевод другу',
			'common.transferMinAmountError' => 'Минимальная сумма перевода — 0.01 юаня',
			'common.transferPending' => 'Ожидает подтверждения получателем',
			'common.transferReceiving' => 'Получение платежа...',
			'common.transferRefunded' => 'Возвращено',
			'common.transferRemarkLabel' => 'Примечание к переводу',
			'common.transferTapToReceive' => 'Нажмите, чтобы получить',
			'common.uploadPartialFailed' => ({required Object count}) => 'Не удалось загрузить элементов: ${count}',
			'common.voiceSttConverting' => 'Распознавание...',
			'common.voiceSttNotConfigured' => 'Функция распознавания речи не настроена',
			'common.voiceSttPreviewTitle' => 'Предпросмотр распознанного текста',
			'common.retry' => 'Повторить',
			'common.retrying' => 'Повтор…',
			'common.denylistResultUnknown' => 'Результат неизвестен. Сначала проверьте чёрный список.',
			'common.denylistLocalNotSynced' => 'Сервер обработал запрос, но локальное состояние не синхронизировано.',
			'common.friendConfirmResultUnknown' => 'Результат подтверждения неизвестен. Сначала проверьте статус дружбы.',
			'common.legacyUploadRecoveryTitle' => 'Восстановление вложения',
			'common.legacyUploadRecoveryBody' => 'Исходная запись сохранится. Проверьте историю чата; если сообщение не отправлено, выберите файл для нового сообщения.',
			'common.legacyUploadSelectOriginal' => 'Выбрать файл и отправить новое сообщение',
			'common.legacyUploadOutboxCheck' => 'Сообщение уже может быть в очереди. Проверьте историю чата перед повторной отправкой.',
			'common.legacyUploadRecoveryMismatch' => 'Файл не совпадает или восстановление недоступно.',
			'common.legacyUploadRecoveryContinues' => 'Вложение восстановлено; обработка исходного сообщения продолжается.',
			'common.legacyUploadReturnToOriginalPage' => 'Загрузка не завершена. Вернитесь на исходную страницу, снова выберите файл и отправьте.',
			'common.f2fLocationRequired' => 'Включите разрешение и службы геолокации и повторите попытку с друзьями рядом.',
			'common.f2fMemberHint' => 'Нажмите на аватар, чтобы открыть профиль и добавить друга.',
			'common.pleaseSelectLocation' => 'Выберите место',
			'common.myLocation' => 'Моё местоположение',
			'common.searchConversations' => 'Беседы',
			'common.webpageLoadProblem' => 'Возникла проблема при загрузке содержимого страницы. Повторите попытку.',
			'common.webReadOnlySettingsHint' => 'В веб-версии доступен только просмотр. Измените настройку в приложении.',
			'common.legacyUploadCheckLocal' => 'Проверить локальный статус отправки',
			'common.textTooLarge' => 'Текст превышает 64 KiB. Измените его и повторите попытку.',
			'common.e2eeBackupDeviceKeySyncPending' => 'Примечание: синхронизация удостоверения устройства не завершена, это устройство может временно не расшифровывать новые сообщения; после повторного входа синхронизация завершится автоматически',
			'common.e2eeBackupSetupBlockedToast' => 'Сначала завершите настройку резервной копии ключей',
			'common.e2eeBackupSetupBody' => 'Задайте фразу восстановления и загрузите облачную резервную копию — только тогда зашифрованную историю можно вернуть при смене устройства или переустановке; без копии прошлые сообщения на новом устройстве не расшифровать.',
			'common.e2eeBackupSetupBusyHint' => 'Шифрование на устройстве и загрузка в облако; при слабой сети можно нажать «Позже» ниже и пропустить',
			'common.e2eeBackupSetupLater' => 'Позже (напомнит при следующем запуске)',
			'common.e2eeBackupSetupLaterConfirmBody' => 'Если пропустить настройку, эти зашифрованные чаты нельзя будет расшифровать или вернуть после смены устройства или переустановки. При следующем запуске напомним снова.',
			'common.e2eeBackupSetupLaterConfirmLeave' => 'Пропустить',
			'common.e2eeBackupSetupLaterConfirmStay' => 'Продолжить настройку',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'Пропустить настройку копии?',
			'common.e2eeBackupSetupPostponedToast' => 'Отложено; напомним при следующем запуске',
			'common.e2eeBackupSetupPwdHint' => 'Задайте свою фразу восстановления или нажмите ниже для генерации случайного ключа',
			'common.e2eeBackupSetupPwdTooShort' => 'Фраза — минимум 8 символов',
			'common.e2eeBackupSetupSavedNote' => 'Фраза восстановления сохранена в защищённом хранилище устройства; при смене ключей она автоматически используется для повторной выгрузки копии без повторного ввода.',
			'common.e2eeBackupSetupSubmit' => 'Завершить и выгрузить копию в облако',
			'common.e2eeBackupSetupTimeoutToast' => 'Время загрузки истекло. Проверьте сеть и повторите или настройте позже',
			'common.e2eeBackupSetupTitle' => 'Защитите свою шифрованную историю',
			'common.e2eeBackupSetupUploading' => 'Загрузка…',
			'common.e2eeBackupSetupWeakHint' => 'Фраза короткая; рекомендуем 12+ символов или случайный ключ кнопкой «Сгенерировать ключ» ниже',
			'common.attachmentRecoveryUnavailable' => 'Не удалось восстановить исходное вложение. Задача сохранена.',
			'common.attachmentRecoveryContinue' => 'Восстановить выбранное вложение',
			'common.attachmentRecoveryCheckSubmission' => 'Проверьте на исходной странице, отправлены ли изменения.',
			'common.attachmentRecoveryReselect' => 'Выберите файл заново на исходной странице.',
			'complaint.complaint' => 'Жалоба',
			'complaint.e2eeConsentTitle' => 'Отправить зашифрованные доказательства',
			'complaint.e2eeConsentBody' => 'Это сообщение зашифровано сквозным шифрованием; сервер не видит его содержимое. Отправка выдержки раскроет выбранный открытый текст модераторам для проверки. Согласны?',
			'complaint.e2eeConsentSubmit' => 'Согласен и отправить',
			'complaint.e2eeConsentDecline' => 'Только жалоба (без содержимого)',
			'complaintReason.spam' => 'Спам',
			'complaintReason.harassment' => 'Преследование',
			'complaintReason.inappropriate' => 'Неподходящий контент',
			'complaintReason.other' => 'Другое',
			'contact.blocked' => 'Заблокирован',
			'contact.applyChanges' => 'Перезапустите приложение для применения изменений',
			'contact.inputNewTag' => 'Введите новый тег...',
			'contact.denylist' => 'Чёрный список',
			'contact.denylistEmpty' => 'Чёрный список пуст',
			'contact.favoriteGroupTagsEtc' => 'Сохранённые имена, группы, теги и т.д.',
			'contact.newFriend' => 'Новые друзья',
			'contact.recommendToFriend' => 'Порекомендовать другу',
			'contact.remark' => 'Примечание',
			'contact.remarksTags' => 'Примечания и теги',
			'contact.selectAGroup' => 'Выберите группу',
			'contact.selectFriends' => 'Выбрать друзей',
			'contact.tags' => 'Теги',
			'contact.suggestedTags' => 'Рекомендуемые теги',
			'contact.pleaseEnterRemark' => 'Пожалуйста, введите примечание',
			'contact.enterRemark' => 'Введите примечание',
			'contact.pleaseEnterTags' => 'Пожалуйста, введите теги',
			'contact.momentsVisibilityFriends' => 'Только друзья',
			'contact.tagLengthExceeded' => ({required Object param}) => 'Длина тега не может превышать ${param} символов',
			'contact.maxTagsExceeded' => ({required Object param}) => 'Максимум ${param} тегов',
			'contact.selectedTags' => ({required Object param, required Object max}) => 'Выбрано тегов (${param}/${max})',
			'contact.friendRequestSent' => 'Отправлено',
			'contact.channelMaxTagsCount' => 'Можно добавить не более 8 меток',
			'contact.tagInputHint' => 'Введите метку...',
			'customerService.actionDraftWarning' => 'Есть неотправленный черновик; подтверждение действия не отправит его.',
			'customerService.actionSendingWarning' => 'Сообщение отправляется; дождитесь завершения, проверьте и подтвердите.',
			'customerService.actionUnconfirmedWarning' => 'Остались неподтверждённые сообщения; сначала проверьте результат — сейчас подать действие по обращению нельзя.',
			'customerService.actionUploadingWarning' => 'Вложение загружается; дождитесь завершения, проверьте и подтвердите.',
			'customerService.activeEmptyHint' => 'Примите обращение из очереди — оно появится здесь',
			'customerService.activeEmptyTitle' => 'Обращений в работе нет',
			'customerService.attachAction' => 'Вложение',
			'customerService.attachBinaryNoPreview' => 'Бинарное содержимое, предпросмотр недоступен',
			'customerService.attachCancel' => 'Остановить дальнейшие шаги загрузки',
			'customerService.attachCancelled' => 'Вложение отменено до начала загрузки',
			'customerService.attachConfirming' => 'Подтверждение загруженного файла',
			'customerService.attachPreparing' => 'Подготовка вложения',
			'customerService.attachPresigning' => 'Запрос права на загрузку',
			'customerService.attachPreviewTitle' => 'Предпросмотр вложения (защищённый канал организации)',
			'customerService.attachPreviewTruncated' => 'Показана часть текста; в сохранённом файле — полное содержимое.',
			'customerService.attachRetry' => 'Повторить загрузку вложения',
			'customerService.attachSave' => 'Сохранить файл',
			'customerService.attachSaveFailed' => 'Не удалось сохранить, можно повторить.',
			'customerService.attachSaved' => 'Файл сохранён',
			'customerService.attachStatusUnavailable' => ({required Object size}) => 'Временно недоступно · ${size}',
			'customerService.attachTooLarge' => 'Вложение должно быть непустым и не больше 25 МиБ.',
			'customerService.attachUnknown' => 'Результат загрузки полностью не подтверждён; автоповтора и отправки сообщения не было.',
			'customerService.attachUnnamedFile' => 'Вложение',
			'customerService.attachUnsupportedType' => 'Тип файла не поддерживается, выберите другой',
			'customerService.attachUploadFailed' => 'Не удалось загрузить вложение, повторите',
			'customerService.attachUploadStopped' => 'Загрузка не завершена, дальнейшие шаги остановлены. Проверьте права и состояние обращения и выберите файл заново.',
			'customerService.attachUploaded' => 'Вложение загружено',
			'customerService.attachUploadedNotSent' => 'Вложение загружено, но доставка сообщения не подтверждена. Проверьте результат отправки, не загружайте заново.',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'Загрузка байтов: ${sent} / ${total}',
			'customerService.channelUnavailable' => 'Канал сообщений временно недоступен, ожидаем привязку обращения сервером',
			'customerService.claimAction' => 'Принять',
			'customerService.claimConflict' => 'Обращение принял другой оператор или состояние изменилось — очередь обновлена',
			'customerService.claimFailed' => 'Не удалось принять, попробуйте позже',
			'customerService.claimForbidden' => 'Оператор приостановлен, приём недоступен',
			'customerService.claimOffboardingRequired' => 'Идёт передача дел при увольнении, приём временно недоступен',
			'customerService.claimSuccess' => 'Принято',
			'customerService.closeAction' => 'Закрыть обращение',
			'customerService.closeBody' => 'После закрытия клиенту предложат оценку, обращение станет доступным только для чтения.',
			'customerService.closeConflict' => 'Состояние обращения изменилось. Обновите, проверьте и подтвердите заново.',
			'customerService.closeFailed' => 'Не удалось закрыть, попробуйте позже',
			'customerService.closeReasonLabel' => 'Причина (необязательно)',
			'customerService.closeReasonTooLong' => ({required Object max}) => 'Причина — не более ${max} символов',
			'customerService.closeSuccess' => 'Обращение закрыто',
			'customerService.closeTitle' => 'Подтвердить закрытие',
			'customerService.closedEmptyHint' => 'Закрытые обращения отображаются здесь в архиве',
			'customerService.closedEmptyTitle' => 'Закрытых обращений нет',
			'customerService.closedReadonly' => 'Обращение закрыто, содержимое только для просмотра',
			'customerService.countUnavailable' => '--',
			'customerService.entrySubtitle' => 'Принимайте и обрабатывайте обращения клиентов из очереди',
			'customerService.entryTitle' => 'Рабочее место поддержки',
			'customerService.inputHint' => 'Введите ответ…',
			'customerService.loadFailedTitle' => 'Не удалось загрузить',
			'customerService.loadMoreFailed' => 'Не удалось загрузить ещё, потяните вверх для повтора',
			'customerService.loadingMore' => 'Загрузка ещё…',
			'customerService.newMessagesJump' => 'Новые сообщения · к последним',
			'customerService.noMore' => 'Больше ничего нет',
			'customerService.noSeatHint' => 'У вас нет активного места оператора поддержки — обратитесь к администратору организации',
			'customerService.noSeatTitle' => 'Нет доступных мест оператора',
			'customerService.offboardingRequired' => 'Идёт передача дел при увольнении, ведение обращения передано — оно доступно только для чтения',
			'customerService.offlineHint' => 'Нет сети, проверьте подключение и повторите',
			'customerService.orgSelectorLabel' => 'Организация',
			'customerService.presenceAwayAction' => 'Установить «Отошёл»',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} обращений',
			'customerService.presenceMenuLabel' => 'Статус оператора',
			'customerService.presenceResumeAction' => 'Вернуть «Авто»',
			'customerService.presenceStatusAway' => 'Отошёл',
			'customerService.presenceStatusBusy' => 'Занят',
			'customerService.presenceStatusOffline' => 'Офлайн',
			'customerService.presenceStatusOnline' => 'Онлайн',
			'customerService.presenceUnavailable' => 'Статус недоступен',
			'customerService.queuedEmptyHint' => 'Потяните вниз для обновления — новые обращения появятся здесь',
			'customerService.queuedEmptyTitle' => 'Очередь пуста',
			'customerService.ratedReadonly' => 'Обращение завершено оценкой, содержимое только для просмотра',
			'customerService.ratedTitle' => 'Клиент оценил обращение',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'Оценка клиента: ${score} звёзд',
			'customerService.ratingTimeLabel' => ({required Object time}) => 'Время оценки: ${time}',
			'customerService.ratingUnknownTitle' => 'Статус оценки неизвестен',
			'customerService.readOnlySuspended' => 'Оператор приостановлен (suspend), канал сообщений переведён в режим чтения, фоновая отправка и приём остановлены',
			'customerService.seatAtCapacity' => 'Достигнут предел одновременных обращений; закройте обращения в работе или попросите администратора изменить вместимость',
			'customerService.seatDisabledNotice' => 'Место оператора отключено',
			'customerService.seatLabel' => 'Оператор',
			'customerService.seatSuspendedNotice' => 'Оператор приостановлен, очередь доступна только для просмотра',
			'customerService.sendConflict' => 'Состояние обращения изменилось, статус обновлён',
			'customerService.sendFailed' => 'Не удалось отправить, попробуйте позже',
			'customerService.sessionTitle' => 'Обращение поддержки',
			'customerService.sourceLabel' => 'Источник',
			'customerService.sourceWidget' => 'Веб',
			'customerService.tabActive' => 'В работе',
			'customerService.tabClosed' => 'Закрытые',
			'customerService.tabQueued' => 'Очередь',
			'customerService.targetAvailable' => 'Можно передать',
			'customerService.targetBusy' => 'Занят',
			'customerService.title' => 'Рабочее место поддержки',
			'customerService.transferAction' => 'Передать',
			'customerService.transferConfirmBody' => ({required Object name}) => 'Передать обращение ${name}? После передачи вы больше не ведёте его.',
			'customerService.transferConfirmTitle' => 'Подтвердить передачу',
			'customerService.transferConflict' => 'Состояние обращения изменилось. Обновите, проверьте и подтвердите заново.',
			'customerService.transferEmpty' => 'Нет операторов поддержки вашей организации для передачи',
			'customerService.transferFailed' => 'Не удалось передать, попробуйте позже',
			'customerService.transferSuccess' => 'Передано',
			'customerService.transferTitle' => 'Передать оператору организации',
			'customerService.transferredAway' => 'Обращение передано другому оператору и доступно вам только для чтения',
			'customerService.unreadBadgeLabel' => ({required Object n}) => 'Непрочитанных: ${n}',
			'customerService.visitorLabel' => 'Клиент',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} д ${h} ч',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} ч ${m} мин',
			'customerService.waitingJustNow' => 'только что',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} мин',
			'customerService.waitingRatingTitle' => 'Обращение закрыто, ждём оценку клиента',
			'customerService.governance.actionDone' => 'Действие применено',
			'customerService.governance.actionFailed' => 'Действие не выполнено, попробуйте позже',
			'customerService.governance.errorForbidden' => 'Нет прав управления: управление поддержкой доступно только owner/admin организации',
			'customerService.governance.errorLoadFailed' => 'Не удалось загрузить',
			'customerService.governance.errorNoDefaultWorkspace' => 'В организации не задано рабочее пространство по умолчанию, область управления не определена',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg} (код ${code})',
			'customerService.governance.limitAdjustAction' => 'Изменить квоту',
			'customerService.governance.limitAdjustTitle' => 'Квота мест операторов',
			'customerService.governance.limitAtCapacity' => 'Достигнут предел',
			'customerService.governance.limitCardTitle' => 'Квота мест операторов',
			'customerService.governance.limitClearAction' => 'Снять ограничение (без лимита)',
			'customerService.governance.limitInputLabel' => 'Лимит мест (целое число; пусто = без лимита)',
			'customerService.governance.limitInvalidInput' => 'Введите целое положительное число',
			'customerService.governance.limitSaved' => 'Квота обновлена',
			'customerService.governance.limitUnlimited' => 'Без лимита',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} мест',
			'customerService.governance.resumeAction' => 'Включить оператора',
			'customerService.governance.retry' => 'Повторить',
			'customerService.governance.scopeNote' => 'Это раздел управления организации (owner/admin); 403 от сервера — окончательное решение по правам.',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} обращений',
			'customerService.governance.seatEnabledBadge' => 'Активен',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'Оператор ${identity}',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'Квота мест исчерпана: ${used}/${limit}, добавить оператора нельзя (seat_limit_exceeded)',
			'customerService.governance.seatLoadMore' => 'Показать ещё',
			'customerService.governance.seatSuspendedBadge' => 'Приостановлен',
			'customerService.governance.seatsEmpty' => 'Мест операторов пока нет',
			'customerService.governance.seatsSectionTitle' => 'Места операторов',
			'customerService.governance.suspendAction' => 'Приостановить оператора',
			'customerService.governance.suspendConfirmBody' => 'Приостановленный оператор не принимает новые обращения; текущие не затрагиваются, включить можно в любой момент.',
			'customerService.governance.suspendConfirmTitle' => 'Приостановить этого оператора?',
			'customerService.governance.title' => 'Управление поддержкой',
			'discovery.findNearbyPeople' => 'Найти людей рядом',
			'discovery.moment' => 'Моменты',
			'discovery.nearbyPeopleExplain' => 'Пользователи рядом могут просматривать ваш профиль и отправлять вам сообщения. Это может помочь вам найти новых друзей, но также может привлечь чрезмерное внимание. Вы можете в любое время прекратить публикацию вашего профиля.\nВаш номер телефона будет скрыт.',
			'discovery.peopleNearby' => 'Люди рядом',
			'discovery.scanResult' => 'Результат сканирования',
			'discovery.myChannels' => 'Мои каналы',
			'discovery.otherUsersCanFindMe' => 'Другие пользователи могут найти меня через поиск',
			'discovery.momentsDenyUidsLabel' => 'Скрыть от UID (через запятую)',
			'discovery.moments' => 'Моменты',
			'discovery.momentsWriteComment' => 'Написать комментарий...',
			'discovery.momentsVisibility' => 'Видимость',
			'discovery.momentsVisibilityPublic' => 'Все',
			'discovery.momentsVisibilityPartial' => 'Некоторые',
			'discovery.momentsVisibilityExclude' => 'Скрыть от...',
			'discovery.momentsDraftRestored' => 'Восстановлен черновик',
			'discovery.momentsFeedStale' => 'Сетевая ошибка, показан кэш',
			'discovery.momentActionLike' => 'Нравится',
			'discovery.momentActionCancelLike' => 'Убрать лайк',
			'discovery.momentActionComment' => 'Комментарий',
			'discovery.momentActionDelete' => 'Удалить',
			'discovery.momentActionReport' => 'Пожаловаться',
			'discovery.momentActionCancel' => 'Отмена',
			'discovery.momentLikedBy' => ({required Object names}) => '${names} оценили это',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} и еще ${count} оценили это',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count} человек оценили это',
			'discovery.momentContentPlaceholder' => 'О чём вы думаете...',
			'discovery.momentShowFull' => 'Показать полностью',
			'discovery.momentCollapse' => 'Свернуть',
			'discovery.momentsDraftKeepTitle' => 'Сохранить черновик?',
			'discovery.momentsDraftKeepMessage' => 'Сможете продолжить в следующий раз',
			'discovery.momentsDraftDiscard' => 'Не сохранять',
			'discovery.momentsDraftKeep' => 'Сохранить',
			'discovery.openChannel' => 'Открыть канал',
			'discovery.paidChannelLocked' => 'Содержимое платного канала заблокировано',
			'discovery.webQRScanned' => 'Отсканировано',
			'discovery.momentActionMore' => 'Другие действия',
			'discovery.momentAtCount' => ({required Object count}) => '${count} чел.',
			'discovery.momentAtReminded' => ({required Object name}) => 'Напоминание: ${name}',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => 'Напоминание: ${name} и ещё ${count} чел.',
			'discovery.momentAtWho' => 'Кого напомнить?',
			'discovery.momentLocation' => 'Местоположение',
			'discovery.momentLocationNone' => 'Не показывать местоположение',
			'enterpriseAnnouncements.title' => 'Объявления компании',
			'enterpriseAnnouncements.nextPage' => 'Следующая страница',
			'enterpriseApp.title' => 'Корпоративное приложение',
			'enterpriseApp.badgeAppDelegated' => 'Отправлено приложением',
			'enterpriseApp.badgeHumanDelegated' => 'Человек через приложение',
			'enterpriseApp.badgeSystemSent' => 'Системное уведомление',
			'enterpriseApp.originTitle' => 'Происхождение сообщения',
			'enterpriseApp.originSenderApplication' => 'Отправлено приложением (Application)',
			'enterpriseApp.originSenderHuman' => 'Отправлено от имени человека (Human sender)',
			'enterpriseApp.originSenderSystem' => 'Отправлено системой (System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => 'Исходное приложение ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => 'Система-источник ${id}',
			'enterpriseApp.originHosted' => 'Размещено предприятием (не личный чат)',
			'enterpriseApp.originLabelSender' => 'Источник отправителя',
			'enterpriseApp.originLabelEncryption' => 'Шифрование',
			'enterpriseApp.originNonE2ee' => 'Без сквозного шифрования',
			'enterpriseApp.originE2ee' => 'Сквозное шифрование (человек напрямую)',
			'enterpriseApp.originMismatchTitle' => 'Противоречивое происхождение',
			'enterpriseApp.originMismatchHint' => 'Сообщение одновременно содержит корпоративное происхождение и полезную нагрузку со сквозным шифрованием. Оно показывается как нешифрованное корпоративное сообщение, а не как зашифрованное сообщение, отправленное человеком напрямую.',
			'enterpriseApp.originUnrecognized' => 'Метка происхождения не распознана; показано как нешифрованное',
			'enterpriseApp.actionDetails' => 'Подробности',
			'enterpriseApp.cardLinkBadge' => 'Карточка ссылки',
			'enterpriseApp.cardLinkOpen' => 'Открыть ссылку',
			'enterpriseApp.cardActionBadge' => 'Карточка действия',
			'enterpriseApp.cardActionOpen' => 'Выполнить действие',
			'enterpriseApp.cardActionUnavailable' => 'Действие пока недоступно',
			'enterpriseApp.cardPayloadInvalid' => 'Содержимое карточки недоступно',
			'enterpriseApp.groupTitle' => 'Корпоративная группа',
			'enterpriseApp.groupArchivedBadge' => 'В архиве',
			'enterpriseApp.groupActionArchive' => 'Архивировать',
			'enterpriseApp.groupArchiveTitle' => 'Архивировать корпоративную группу',
			'enterpriseApp.groupArchiveHint' => 'Архивирование необратимо: группа становится невидимой для всех корпоративных API и не может быть восстановлена.',
			'enterpriseApp.groupActionRename' => 'Переименовать группу',
			'enterpriseApp.groupRenameHint' => 'Новое название группы',
			'enterpriseApp.groupMembersTitle' => 'Участники и роли',
			'enterpriseApp.groupRoleMember' => 'Участник',
			'enterpriseApp.groupRoleGuest' => 'Гость',
			'enterpriseApp.groupRoleAdmin' => 'Администратор',
			'enterpriseApp.groupRoleOwner' => 'Владелец',
			'enterpriseApp.groupRoleViceOwner' => 'Заместитель владельца',
			'enterpriseApp.groupRoleOwnerLocked' => 'Роль владельца нельзя изменить и нельзя назначить приложением',
			'enterpriseApp.groupOverLimit' => 'Число участников превышает лимит страницы; загрузка остановлена',
			'enterpriseApp.groupEmpty' => 'Корпоративных групп нет',
			'enterpriseApp.directoryTitle' => 'Поиск участников',
			'enterpriseApp.directoryHint' => 'Поиск по имени или табельному номеру',
			'enterpriseApp.directoryEmpty' => 'Подходящих участников нет',
			'enterpriseApp.directoryBounded' => 'Ограниченный справочник: только постранично, без полного экспорта',
			'enterpriseApp.directoryLoadMore' => 'Загрузить ещё',
			'enterpriseApp.directoryEnd' => 'Конец списка',
			'enterpriseApp.retentionTitle' => 'Хранение вложений',
			'enterpriseApp.retentionUntil' => ({required Object time}) => 'Хранится до ${time}',
			'enterpriseApp.holdNone' => 'Без блокировки',
			'enterpriseApp.holdHeld' => 'Заблокировано',
			'enterpriseApp.holdReason' => ({required Object reason}) => 'Причина блокировки: ${reason}',
			'enterpriseApp.purgeLive' => 'Не удалено',
			'enterpriseApp.purgePurged' => 'Удалено',
			'enterpriseApp.retentionNoDelete' => 'Записи управления нельзя удалить',
			'enterpriseApp.retentionExtendOnly' => 'Срок хранения можно только продлить, сократить нельзя',
			'enterpriseApp.purgeBlockedHold' => 'Действует блокировка; удаление невозможно',
			'enterpriseApp.purgeBlockedRetention' => 'Срок хранения не истёк; удаление невозможно',
			'enterpriseApp.purgeBlockedPurged' => 'Уже удалено; откат невозможен',
			'enterpriseApp.actionRetry' => 'Повторить',
			'enterpriseApp.actionSignIn' => 'Войти заново',
			'enterpriseApp.error400Title' => 'Запрос отклонён',
			'enterpriseApp.error400Hint' => 'Отправленное содержимое недопустимо. Проверьте и повторите.',
			'enterpriseApp.error401Title' => 'Сессия истекла',
			'enterpriseApp.error401Hint' => 'Войдите заново и повторите попытку.',
			'enterpriseApp.error403Title' => 'Приложение отключено',
			'enterpriseApp.error403Hint' => 'Это приложение или его организация отключены. Обратитесь к администратору.',
			'enterpriseApp.error403ScopeTitle' => 'Недостаточные права',
			'enterpriseApp.error403ScopeHint' => 'Текущим учётным данным не выдан требуемый объём прав для этой операции.',
			'enterpriseApp.error403BoundaryTitle' => 'Вне границы предприятия',
			'enterpriseApp.error403BoundaryHint' => 'Этот ресурс не принадлежит предприятию или рабочему пространству текущего приложения.',
			'enterpriseApp.error404Title' => 'Ресурс не найден',
			'enterpriseApp.error404Hint' => 'Ресурс не существует или находится вне доступной области предприятия.',
			'enterpriseApp.error409Title' => 'Конфликт операции',
			'enterpriseApp.error409Hint' => 'Повторная отправка или состояние изменилось. Обновите и повторите.',
			'enterpriseApp.error422IdentityTitle' => 'Идентичность не сопоставлена',
			'enterpriseApp.error422IdentityHint' => 'У этого участника ещё не привязана внешняя корпоративная идентичность. Сначала привяжите её.',
			'enterpriseApp.error429Title' => 'Слишком много запросов',
			'enterpriseApp.error429Hint' => 'Достигнут лимит частоты корпоративного API. Повторите позже.',
			'enterpriseApp.error500Title' => 'Внутренняя ошибка сервиса',
			'enterpriseApp.error500Hint' => 'Сервис временно недоступен. Повторите позже.',
			'enterpriseApp.error503Title' => 'Сервис недоступен',
			'enterpriseApp.error503Hint' => 'Корпоративный шлюз безопасности закрыт. Повторите позже.',
			'enterpriseApp.errorUnboundTitle' => 'В этой сборке корпоративный канал не подключён',
			'enterpriseApp.errorUnboundHint' => 'Корпоративным API управления нужны учётные данные Root системного уровня, которые никогда не встраиваются в клиент. Попросите владельца развёртывания подключить канал.',
			'enterpriseApp.errorNetworkTitle' => 'Сеть недоступна',
			'enterpriseApp.errorNetworkHint' => 'Проверьте подключение и повторите.',
			'enterpriseApp.errorUnknownTitle' => 'Неизвестный результат',
			'enterpriseApp.errorUnknownHint' => 'Сервис вернул нераспознанный результат. Повторите позже.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => 'Подключение к корпоративному рабочему пространству…',
			'enterpriseOa.statusErrorTitle' => 'Не удалось загрузить OA',
			'enterpriseOa.statusErrorHint' => 'Сетевая ошибка или сервис временно недоступен. Повторите попытку позже.',
			'enterpriseOa.statusExpiredTitle' => 'Вход истёк',
			'enterpriseOa.statusExpiredHint' => 'Код единого входа OA истёк или уже был использован. Войдите снова.',
			'enterpriseOa.statusLoggedOutTitle' => 'Вы вышли из OA',
			'enterpriseOa.statusLoggedOutHint' => 'Сеанс OA завершён. Требуется повторный единый вход.',
			'enterpriseOa.statusMismatchTitle' => 'Переход за пределы корпоративного OA заблокирован',
			'enterpriseOa.statusMismatchHint' => 'Обнаружен переход на неавторизованный адрес. Загрузка остановлена для защиты вашей учётной записи.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'Заблокировано: ${host}',
			'enterpriseOa.statusOa401Title' => 'Сеанс OA не авторизован',
			'enterpriseOa.statusOa401Hint' => 'Сервис OA вернул «не авторизовано». Войдите снова.',
			'enterpriseOa.actionRetry' => 'Повторить',
			'enterpriseOa.actionRestartSso' => 'Войти снова',
			'enterpriseOa.webviewSlotHint' => 'Контейнер страницы OA (интеграция в W3)',
			'enterpriseOa.badgeDelegated' => 'Через OA',
			'enterpriseOa.markerNoE2ee' => 'Корпоративное хранение · без сквозного шифрования',
			'enterpriseOa.senderVia' => ({required Object origin}) => 'отправлено через ${origin}',
			'enterpriseOa.ssoIssuing' => 'Запрос кода единого входа…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'Код действует ${seconds} сек. Войдите как можно скорее.',
			'enterpriseOa.workbenchTitle' => 'Рабочая панель',
			'enterpriseOa.inboundTitle' => 'Вход с учётной записью OA',
			'enterpriseOa.startInbound' => 'Подтвердить личность через OA',
			'enterpriseOa.accountChoice' => 'Свяжите существующую учётную запись IMBoy или явно создайте новую.',
			'enterpriseOa.confirmLink' => 'Подтвердить привязку текущей учётной записи',
			'enterpriseOa.useExistingAccount' => 'Войти в существующую учётную запись IMBoy',
			'enterpriseOa.confirmCreate' => 'Подтвердить создание учётной записи IMBoy',
			'enterpriseOa.apps' => 'Приложения',
			'enterpriseOa.ssoInboundTitle' => 'Вход через сторонний аккаунт',
			'enterpriseOa.ssoStartInbound' => 'Войти с корпоративной учётной записью',
			'error.restartRequired' => 'Требуется перезапуск приложения',
			'error.pleaseCheckNetwork' => 'Пожалуйста, проверьте настройки сети.',
			'error.networkTroubleshootingStep1' => '1. Включите Wi-Fi в настройках телефона',
			'error.networkTroubleshootingStep2' => '2. Включите мобильные данные',
			'error.networkTroubleshootingStep3' => '3. Проверьте интернет или обратитесь к оператору',
			'error.suggestCheckNetwork' => 'Рекомендуется проверить настройки сети.',
			'error.e2eeErrTimeout' => 'Превышено время шифрования, проверьте сеть и попробуйте ещё раз',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => 'Сетевая ошибка, шифрование не выполнено, сообщение не отправлено',
			'error.e2eeErrPolicyNotReady' => 'Политика сквозного шифрования ещё не готова, повторите попытку позже',
			'error.liveRoomTitleRequired' => 'Введите название',
			'group.enterSameGroup' => 'Войти в одну группу с друзьями рядом',
			'group.enterTheGroup' => 'Войти в эту группу',
			'group.groupAlias' => 'Мой никнейм в этой группе',
			'group.groupAlbum' => 'Альбом группы',
			'group.groupDissolve' => 'Роспуск группы',
			'group.groupLeave' => 'Покинуть группу',
			'group.groupMembers' => 'Участники группы',
			'group.groupName' => 'Название группы',
			'group.mutualGroupsWithHer' => 'Общие группы',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'Гость',
			'group.setAdmin' => 'Назначить администратором',
			'group.selectGroup' => 'Выбрать групповой чат',
			'group.sureToDissolveGroup' => 'Распустить эту группу?',
			'group.sureToLeaveGroup' => 'Покинуть эту группу?',
			'group.groupAlbumNameHint' => 'Введите название альбома',
			'group.groupAlbumRenameTitle' => 'Переименовать альбом',
			'group.groupAlbumRenamed' => 'Альбом переименован',
			'group.groupAlbumUnnamed' => 'Альбом без названия',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} фото',
			'group.groupAlbumPhotoIdMissing' => 'ID фото отсутствует, нельзя открыть детали',
			'group.groupAlbumPhotoListTitle' => 'Фото альбома',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => 'Выбрано: ${count}',
			'group.groupAlbumPhotoEmpty' => 'Нет фото',
			'group.groupAlbumPhotoUrlMissing' => 'Адрес фото отсутствует, не удаётся открыть',
			'group.groupAlbumPhotoUrlInvalid' => 'Недействительный адрес фото',
			'group.groupAlbumPhotoDetailTitle' => 'Информация о фото',
			'group.groupAlbumPhotoSetCover' => 'Сделать обложкой',
			'group.groupAlbumPhotoPrev' => 'Назад',
			'group.groupAlbumPhotoLikeCount' => 'Лайки',
			'group.groupAlbumPhotoCommentCount' => 'Комментарии',
			'group.groupAlbumPhotoMyLike' => 'Мой лайк',
			'group.groupAlbumPhotoIdLabel' => 'ID фото',
			'group.e2eeKeyManagement' => 'Управление ключами E2EE',
			'group.e2eeKeyManagementSubtitle' => 'Резервное копирование, восстановление и управление ключами сквозного шифрования',
			'group.e2eeTitle' => 'Сквозное шифрование',
			'group.e2eeEnableConfirm' => 'После включения сообщения группы будут защищены сквозным шифрованием и доступны только на устройствах участников. Это действие необратимо. Включить?',
			'group.enterGroupChat' => 'Войти в групповой чат',
			'group.groupCreated' => 'Групповой чат создан',
			'group.groupCreatedSuccess' => 'Групповой чат создан. Заполните информацию о группе или сразу войдите в чат',
			'group.groupInfo' => 'Информация о группе',
			'group.groupMemberRoleLabel' => 'Участник',
			'group.moreActions' => 'Другие действия',
			'group.noMemberWithRole' => ({required Object roleName}) => 'Пока нет: ${roleName}',
			'group.perfectionGroupInfo' => 'Заполнить информацию о группе',
			'group.touchContactAddMember' => 'Нажмите на контакт, чтобы добавить участника в группу',
			'group.transferAndLeave' => 'Передать и выйти',
			'group.sureToTransferAndLeave' => 'Вы передадите права владельца и покинете группу. Продолжить?',
			'group.transferredButLeaveFailed' => 'Владелец передан, но выход не удался. Повторите попытку',
			'group.noEligibleSuccessor' => 'Нет участников для передачи',
			'group.searchLoadedMembers' => 'Поиск только среди загруженных участников',
			'groupCategory.title' => 'Папки групп',
			'groupCategory.createCategory' => 'Создать папку',
			'groupCategory.categoryName' => 'Название папки',
			'groupCategory.noCategory' => 'Нет папок',
			'groupCategory.deleteCategory' => 'Удалить папку',
			'groupCategory.deleteCategoryConfirm' => 'Удалить эту папку? Группы не будут удалены.',
			'groupCategory.categoryDeleted' => 'Папка удалена',
			'groupCategory.renameCategory' => 'Переименовать папку',
			'groupCategory.categoryRenamed' => 'Папка переименована',
			'groupCategory.renameFailed' => 'Не удалось переименовать, попробуйте ещё раз',
			'groupCategory.deleteFailed' => 'Не удалось удалить, попробуйте ещё раз',
			'groupCategory.categoryDetailTip' => 'Группы в этой папке можно переносить через «В папку» в списке групп',
			'groupDiscovery.title' => 'Обзор групп',
			'groupDiscovery.searchHint' => 'Поиск публичных групп',
			'groupDiscovery.allCategories' => 'Все',
			'groupDiscovery.sortPopular' => 'Популярные',
			'groupDiscovery.sortNewest' => 'Сначала новые',
			'groupDiscovery.emptyTitle' => 'Публичных групп пока нет, загляните позже',
			'groupDiscovery.searchEmpty' => 'Нет подходящих публичных групп',
			'groupList.attrAll' => 'Все',
			'groupList.attrOwner' => 'Мои',
			'groupList.attrManager' => 'Управляю',
			'groupList.attrJoin' => 'Участвую',
			'groupList.refresh' => 'Обновить',
			'groupSchedule.title' => 'События группы',
			'groupSchedule.createSchedule' => 'Создать событие',
			'groupSchedule.scheduleTitle' => 'Название',
			'groupSchedule.selectDate' => 'Выбрать дату',
			'groupSchedule.selectTime' => 'Выбрать время',
			'groupSchedule.location' => 'Место',
			'groupSchedule.noSchedule' => 'Нет событий',
			'groupSchedule.startTime' => 'Начало',
			'groupSchedule.endTime' => 'Конец',
			'groupSchedule.participants' => 'Участники',
			'groupSchedule.statusCancelled' => 'Отменено',
			'groupSchedule.statusInProgress' => 'Идёт',
			'groupSchedule.statusNotStarted' => 'Не начато',
			'groupSchedule.statusEnded' => 'Завершено',
			'groupSchedule.cancelSuccess' => 'Событие отменено',
			'groupSchedule.cancelFailed' => 'Не удалось отменить, попробуйте позже',
			'groupSchedule.confirmAttend' => 'Подтвердить участие',
			'groupSchedule.declineAttend' => 'Не приду',
			'groupSchedule.cancelSchedule' => 'Отменить событие',
			'groupSchedule.scheduleIdMissing' => 'ID события отсутствует, нельзя открыть детали',
			'groupSchedule.untitledSchedule' => 'Событие без названия',
			'groupSchedule.cardViewAndAttend' => 'Подробности и подтверждение',
			'groupSchedule.allParticipants' => ({required Object count}) => 'Все участники (${count})',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => 'Участвуют ${attending}/${total}',
			'groupSchedule.cardViewDetail' => 'Подробнее',
			'groupSchedule.collapseParticipants' => 'Свернуть',
			'groupSchedule.duration' => ({required Object minutes}) => 'Около ${minutes} мин',
			'groupSchedule.hintToday' => 'сегодня',
			'groupSchedule.hintTomorrow' => 'завтра',
			'groupSchedule.organizer' => 'Организатор',
			'groupSchedule.participantAttending' => 'Участвует',
			'groupSchedule.participantDeclined' => 'Отклонил',
			'groupSchedule.participantPending' => 'Ожидает ответа',
			'groupSchedule.remindBefore' => ({required Object minutes}) => 'Напомнить за ${minutes} мин',
			'groupSchedule.sectionLater' => 'Позже',
			'groupSchedule.sectionThisWeek' => 'На этой неделе',
			'groupSchedule.sectionToday' => 'Сегодня',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => 'Начало ${hint} в ${time}',
			'groupTag.title' => 'Метки групп',
			'groupTag.addTag' => 'Добавить метку',
			'groupTag.tagName' => 'Название метки',
			'groupTag.noTag' => 'Нет меток',
			'groupTag.removeTitle' => 'Удалить метку',
			'groupTag.removeConfirm' => 'Удалить эту метку?',
			'groupTask.title' => 'Задачи',
			'groupTask.createTask' => 'Создать задачу',
			'groupTask.editTask' => 'Редактировать задачу',
			'groupTask.taskTitle' => 'Название задачи',
			'groupTask.taskDescription' => 'Описание задачи',
			'groupTask.deadline' => 'Срок',
			'groupTask.noDeadline' => 'Без срока',
			'groupTask.noTask' => 'Нет задач',
			'groupTask.all' => 'Все',
			'groupTask.pending' => 'В работе',
			'groupTask.completed' => 'Завершено',
			'groupTask.taskSubmitted' => 'Задача отправлена',
			'groupTask.submitTask' => 'Отправить задачу',
			'groupTask.overdue' => 'Просрочено',
			'groupTask.daysLeft' => ({required Object days}) => 'Срок через ${days} дн.',
			'groupTask.hoursLeft' => ({required Object hours}) => 'Срок через ${hours} ч',
			'groupTask.dueSoon' => 'Скоро срок',
			'groupTask.submitFailed' => 'Не удалось отправить, попробуйте позже',
			'groupTask.pendingReview' => 'На проверке',
			'groupTask.taskIdMissing' => 'ID задачи отсутствует, нельзя открыть детали',
			'groupTask.taskIdMissingSubmit' => 'ID задачи отсутствует, нельзя отправить',
			'groupTask.publishedAt' => ({required Object time}) => 'Опубликовано ${time}',
			'groupTask.completedAt' => ({required Object time}) => 'Завершено ${time}',
			'groupVote.title' => 'Опросы группы',
			'groupVote.createVote' => 'Создать опрос',
			'groupVote.voteTitle' => 'Вопрос опроса',
			'groupVote.noVote' => 'Нет опросов',
			'groupVote.voteEnded' => 'Опрос завершён',
			'groupVote.totalVotes' => ({required Object count}) => 'Всего ${count} голосов',
			'groupVote.voteSuccess' => 'Голос принят',
			'groupVote.cancelVoteSuccess' => 'Голос отменён',
			'groupVote.eachOptionPerLine' => 'По одному варианту на строку',
			'groupVote.statusInProgress' => 'Идёт',
			'groupVote.updateVote' => 'Изменить опрос',
			'groupVote.cancelMyVote' => 'Отменить мой голос',
			'groupVote.voteIdMissing' => 'ID опроса отсутствует, нельзя открыть детали',
			'groupVote.participantCount' => ({required Object count}) => 'Участников: ${count}',
			'groupVote.singleChoice' => 'Один вариант',
			'groupVote.multipleChoice' => 'Несколько вариантов',
			'groupVote.endVote' => 'Завершить голосование',
			'groupVote.alreadyVoted' => 'Проголосовано',
			'groupVote.selectedCount' => ({required Object count}) => 'Выбрано: ${count}',
			'groupVote.voteCount' => ({required Object count}) => '${count} голосов',
			'main.totalAssets' => 'Общие активы',
			'main.album' => 'Фото',
			'main.appSize' => 'Размер приложения',
			'main.arSa' => 'Арабский (Саудовская Аравия)',
			'main.audio' => 'Аудио',
			'main.barcodeFound' => 'Штрих-код найден!',
			'main.botQianFan' => 'Робот Qianfan',
			'main.liveRoomWhipLabel' => 'Адрес трансляции WHIP',
			'main.liveRoomWhepLabel' => 'Адрес приёма WHEP',
			'main.cache' => 'Кэш',
			'main.camera' => 'Камера',
			'main.changeParam' => ({required Object param}) => 'Изменить ${param}',
			'main.chooseFromAlbum' => 'Выбрать из альбома',
			'main.clean' => 'Очистить',
			'main.codeSentToParam' => ({required Object param}) => 'Код подтверждения отправлен на ${param}',
			'main.collected' => 'Сохранено',
			'main.completed' => 'Завершено',
			'main.copied' => 'Скопировано',
			'main.darkModel' => 'Тёмная тема',
			'main.deDd' => 'Немецкий (Германия)',
			'main.disable' => 'Отключено',
			'main.enUs' => 'Английский (США)',
			'main.enable' => 'Включено',
			'main.expired' => 'Истёк',
			'main.e2eeCollectRotating' => 'Идёт ротация ключей, повторите попытку позже',
			'main.e2eeCollectUnsupported' => 'Сервер пока не поддерживает сквозное шифрование избранного, обновите сервер',
			'main.favorites' => 'Избранное',
			'main.female' => 'Женский',
			'main.followSystem' => 'Следовать системе',
			'main.frFr' => 'Французский (Франция)',
			'main.from' => 'От',
			'main.good' => 'Отлично',
			'main.hangup' => 'Завершить',
			'main.iAm' => 'Я',
			'main.itIt' => 'Итальянский (Италия)',
			'main.jaJp' => 'Японский (Япония)',
			'main.keepSecret' => 'Конфиденциально',
			'main.lastActiveTime' => 'Последняя активность',
			'main.lastSeenHide' => 'Скрыть онлайн-статус',
			'main.lastSeenNever' => 'Никогда в сети',
			'main.lastSeenWeeksAgo' => ({required Object param}) => '${param} недель назад',
			'main.lastSeenExactTime' => ({required Object param}) => 'Последний раз в сети ${param}',
			'main.licenseAgreement' => '«Лицензионное соглашение и условия обслуживания»',
			'main.loudspeaker' => 'Динамик',
			'main.makeYourselfInvisible' => 'Сделать себя невидимым',
			'main.makeYourselfVisible' => 'Сделать себя видимым',
			'main.male' => 'Мужской',
			'main.manage' => 'Управление',
			'main.markStar' => 'Избранное',
			'main.multiSelect' => 'Множественный выбор',
			'main.myFavorites' => 'Моё избранное',
			'main.myLive' => 'Моя трансляция',
			'main.name' => 'Имя',
			'main.numUnit' => ({required Object param}) => '${param} шт.',
			'main.openInBrowser' => 'Открыть в браузере',
			'main.or' => 'Или',
			'main.otherParty' => 'Собеседник',
			'main.packageSize' => 'Размер пакета',
			'main.peerHasHungUp' => 'Собеседник завершил вызов',
			'main.play' => 'Воспроизвести',
			'main.pleaseInputParam' => ({required Object param}) => 'Введите ${param}',
			'main.pleaseSelect' => 'Выберите',
			'main.quote' => 'Цитата',
			'main.recentlyUsed' => 'Недавно использованные',
			'main.releaseEnd' => 'Отпустите для завершения',
			'main.memberDetail' => 'Сведения об участнике',
			'main.replied' => 'Ответлено',
			'main.ringing' => 'Звонок...',
			'main.ruRu' => 'Русский (Россия)',
			'main.selectedCount' => ({required Object count}) => 'Выбрано (${count})',
			'main.selected' => 'Выбрано',
			'main.sent' => 'Отправлено',
			'main.sentByMe' => 'Отправлено мной',
			'main.setParam' => ({required Object param}) => 'Установить ${param}',
			'main.setting' => 'Настройки',
			'main.siginQ' => 'Уже есть аккаунт?',
			'main.source' => 'Источник',
			'main.speakingTooShort' => 'Слишком короткое голосовое сообщение',
			'main.speed' => 'Скорость',
			'main.stillNeeded' => 'Ещё нужно',
			'main.storageSpace' => 'Память',
			'main.text' => 'Текст',
			'main.thisWeek' => 'На этой неделе',
			'main.titleMine' => 'Мой',
			'main.tooBad' => 'Очень плохо',
			'main.tryAgainQ' => 'Попробовать снова?',
			'main.type' => 'Тип',
			'main.unanswered' => 'Нет ответа',
			'main.unnamed' => 'Без имени',
			'main.usedSpace' => 'Использованное место',
			'main.you' => 'Вы',
			'main.zhCn' => 'Упрощённый китайский',
			'main.zhHant' => 'Традиционный китайский',
			'main.bound' => 'Привязано',
			'main.correct' => 'Верно',
			'main.pendingInput' => 'Ожидание ввода',
			'main.lengthCheck' => 'Проверка длины',
			'main.bugReport' => 'Сообщить об ошибке',
			'main.deleting' => 'Удаление...',
			'main.publish' => 'Опубликовать',
			'main.privacyPolicy' => 'Политика конфиденциальности',
			'main.termsOfService' => 'Условия использования',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'По умолчанию системы',
			'main.gradientBlue' => 'Градиент синий',
			'main.gradientPurple' => 'Градиент фиолетовый',
			'main.copiedToClipboard' => 'Скопировано в буфер обмена',
			'main.destroyTime' => 'Время уничтожения',
			'main.previewEffect' => 'Эффект предварительного просмотра',
			'main.thisIsTitleText' => 'Это текст заголовка',
			'main.thisIsAuxiliaryText' => 'Это вспомогательный текст',
			'main.toBeCompleted' => 'Требуется завершение',
			'main.availableCount' => 'Доступно',
			'main.mostUsed' => 'Наиболее используемые',
			'main.school' => 'Школа',
			'main.hobbiesAndInterests' => 'Хобби и интересы',
			'main.interests' => 'Интересы',
			'main.selectFromAlbum' => 'Выбрать из альбома',
			'main.volumeUp' => 'Увеличить громкость',
			'main.volumeDown' => 'Уменьшить громкость',
			'main.fastRewind' => ({required Object seconds}) => 'Быстрая перемотка назад ${seconds} сек',
			'main.pleaseTryAgain' => 'Пожалуйста, попробуйте снова',
			'main.secret' => 'Конфиденциально',
			'main.takePhoto' => 'Сделать фото',
			'main.deletingInProgressPleaseWait' => 'Удаление в процессе, пожалуйста, подождите...',
			'main.collecting' => 'Сохранение...',
			'main.user' => 'Пользователь',
			'main.recommended' => 'Рекомендуется',
			'main.larger' => 'Больше',
			'main.fillIn' => 'Заполнить',
			'main.msgProtectedByComplianceKey' => 'Сообщения защищены ключом соответствия',
			'main.inviterLabel' => ({required Object uid}) => 'Пригласивший: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => 'Приглашённый: ${uid}',
			'main.mySentTab' => 'Отправленные',
			'main.reject' => 'Отклонить',
			'main.myOrders' => 'Мои заказы',
			'main.purchaseUnlockHint' => 'После покупки откроется история сообщений канала и новые публикации.',
			'main.payingDots' => 'Оплата...',
			'main.purchaseAndUnlock' => 'Купить и открыть',
			'main.orderDetail' => 'Детали заказа',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => 'Сумма: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => 'Цена: ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'Управление ключами сквозного шифрования',
			'main.e2eeRecoveryMethods' => 'Способы восстановления ключа',
			'main.e2eeDangerousOps' => 'Опасные действия',
			'main.e2eeKeyIdLabel' => 'ID ключа',
			'main.e2eeWarnIrreversible' => '• Это действие необратимо',
			'main.e2eeWarnNeedRestoreOrNew' => '• Нужно восстановить из копии или создать новый ключ',
			'main.gotIt' => 'Понятно',
			'main.webQRLoggingIn' => 'Вход...',
			'main.webQRExpired' => 'Срок действия QR-кода истёк',
			'main.webQRRefresh' => 'Обновить QR-код',
			'main.webSwitchToQR' => 'Войти по QR-коду',
			'main.e2eeErrDefault' => 'Ошибка сквозного шифрования, сообщение не отправлено',
			'main.e2eeErrPeerDeviceNotReady' => 'Настройка безопасности не завершена на устройствах некоторых участников, сообщение не отправлено; повторите попытку позже',
			'main.liveRoomTitleLabel' => 'Название трансляции',
			'main.liveRoomTitleHint' => 'Введите название трансляции',
			'main.lightModel' => 'Светлая тема',
			'main.complianceKeyInfoAlgorithm' => 'Алгоритм',
			'main.complianceKeyInfoChangedWarning' => '⚠️ Комплаенс-ключ сервера не совпадает с локально зафиксированным! Если это не намеренная ротация администратора, немедленно свяжитесь с администратором и прекратите отправку зашифрованных сообщений.',
			'main.complianceKeyInfoFetchedAt' => 'Время получения',
			'main.complianceKeyInfoFingerprint' => 'Отпечаток открытого ключа',
			'main.complianceKeyInfoHint' => 'Ключ комплаенс-аудита используется для двойного шифрования в режиме compliance_e2ee. Если отпечаток выше не совпадает с опубликованным администратором, сервер мог быть подменён.',
			'main.complianceKeyInfoKeyId' => 'ID ключа',
			'main.complianceKeyInfoLocalPin' => 'Локальная фиксация (TOFU)',
			'main.complianceKeyInfoPinnedAt' => 'Время фиксации',
			'main.complianceKeyInfoPinnedNone' => 'Ещё не зафиксирован (зафиксируется автоматически при следующем получении)',
			'main.complianceKeyInfoRefreshFailed' => 'Не удалось получить. Проверьте сеть и повторите',
			'main.complianceKeyInfoServerKey' => 'Открытый ключ сервера',
			'main.complianceKeyInfoTitle' => 'Ключ комплаенс-аудита',
			'main.e2eeErrComplianceChanged' => 'Ключ комплаенс-аудита изменён, сообщение не отправлено. Подтвердите ротацию и повторите',
			'main.e2eeErrComplianceUnavailable' => 'Комплаенс-ключ временно недоступен, сообщение не отправлено. Повторите позже',
			'main.e2eeErrComplianceExpired' => 'Срок действия комплаенс-ключа истёк, обратитесь к администратору',
			'main.complianceKeyRotationConfirmed' => 'Ротация ключа соответствия подтверждена, сообщение можно отправить повторно',
			'main.complianceKeyRotationNoPending' => 'Нет ожидающих подтверждения изменений ключа',
			'main.e2eeErrDeviceNotReady' => 'Безопасная инициализация этого устройства не завершена. Выйдите, войдите заново и повторите',
			'main.e2eeErrProtocolMismatch' => 'Ненормальная конфигурация протокола шифрования. Обновите приложение и повторите',
			'main.e2eeErrPeerSuiteUnsupported' => 'Устройство собеседника не поддерживает требуемый набор шифрования, сообщение не отправлено. Попросите собеседника обновить приложение и повторите попытку',
			'main.e2eeErrSessionExportFailed' => 'Не удалось создать сеансовый ключ группы. Повторите позже',
			'main.safetyNumberCopied' => 'Скопировано',
			'main.safetyNumberCopy' => 'Копировать',
			'main.safetyNumberHint' => 'Сравните код безопасности с собеседником лично или по телефону. Если коды совпадают, ваша связь не прослушивается посредником; если нет — немедленно прекратите разговор и проверьте личность собеседника другим способом. Статус проверки хранится только на этом устройстве.',
			'main.safetyNumberMarkVerified' => 'Отметить как проверенного',
			'main.safetyNumberMarkedVerified' => 'Отмечено как проверенное',
			'main.safetyNumberNoDevices' => 'У собеседника не включено сквозное шифрование',
			'main.safetyNumberPeerDevice' => 'Устройство собеседника',
			'main.safetyNumberReportRejected' => 'Сервер отклонил событие проверки (подпись/срок не совпадают), статус не изменён',
			'main.safetyNumberReportUnavailable' => 'Не удалось получить информацию об устройстве, не отправлено',
			'main.safetyNumberVerified' => '✓ Проверено',
			'main.safetyNumberNotVerified' => 'Не проверено',
			'main.safetyNumberDeviceCount' => ({required Object count}) => 'Устройств: ${count}',
			'main.safetyNumberReporting' => 'Отправка результата проверки...',
			'main.safetyNumberTitle' => 'Проверка кода безопасности',
			'main.safetyNumberVerifyFailed' => 'Не удалось получить код безопасности. Повторите позже',
			'main.complianceKeyNotConfigured' => 'Для этого развёртывания не настроен ключ комплаенс-аудита',
			'main.mineContent' => 'Мои материалы',
			'main.mineCommonEntries' => 'Быстрый доступ',
			'main.mineManagementSupport' => 'Управление и поддержка',
			'main.mineSettingsSupport' => 'Настройки и поддержка',
			'main.mineStorageUsage' => 'Управление памятью',
			'mention.mentionAll' => 'Все',
			'mention.mentionAllHint' => 'Уведомить всех участников группы',
			'mention.noMatchedMember' => 'Нет подходящих участников',
			'mention.title' => '@Упоминания',
			'mention.noMention' => 'Нет упоминаний',
			'mention.allRead' => 'Всё прочитано',
			'mention.mentionAllDenied' => 'Только администратор может использовать @все',
			'mention.navInfoMissing' => 'Нет данных о позиции сообщения, переход невозможен',
			'mention.pickButtonTooltip' => 'Упомянуть участника',
			'momentFriendPicker.confirm' => 'ОК',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => 'ОК(${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => 'Выбрано: ${count}',
			'momentFriendPicker.emptyFriends' => 'Нет друзей',
			'momentFriendPicker.tagLoadFailed' => 'Не удалось загрузить метки',
			'momentFriendPicker.searchHint' => 'Поиск друзей',
			'momentNotify.title' => 'Взаимодействия',
			'momentNotify.emptyTitle' => 'Нет новых уведомлений',
			'momentNotify.emptyHint' => 'Здесь появятся лайки и комментарии друзей к вашим Моментам',
			'momentNotify.actionLike' => 'оценил(а) ваш Момент',
			'momentNotify.actionComment' => 'оставил(а) комментарий',
			'momentNotify.markAllRead' => 'Прочитать все',
			'momentNotify.clearAll' => 'Очистить всё',
			'momentNotify.clearConfirmTitle' => 'Очистить все уведомления?',
			'momentNotify.clearConfirmMessage' => 'Это действие нельзя отменить',
			'momentNotify.confirm' => 'ОК',
			'momentNotify.cancel' => 'Отмена',
			'momentNotify.delete' => 'Удалить',
			'momentNotify.loadFailed' => 'Не удалось загрузить, попробуйте позже',
			'organization.common.moreActions' => 'Ещё действия',
			'organization.common.rename' => 'Переименовать',
			'organization.common.close' => 'Закрыть',
			'organization.common.reload' => 'Обновить',
			'organization.common.createFailed' => 'Не удалось создать',
			'organization.common.addFailed' => 'Не удалось добавить',
			'organization.common.confirmArchive' => 'Подтвердить архивацию',
			'organization.common.forbidden403' => 'Нет прав на это действие (403)',
			'organization.common.noMembers' => 'Пока нет участников',
			'organization.common.targetUidHint' => 'UID другого пользователя (число)',
			'organization.common.uidMustBePositive' => 'UID пользователя должен быть положительным целым числом',
			'organization.common.loading' => 'Загрузка…',
			'organization.common.loadMore' => 'Загрузить ещё',
			'organization.common.orgStatusPending' => 'На проверке',
			'organization.common.orgStatusRejected' => 'Проверка не пройдена',
			'organization.home.createOrg' => 'Создать организацию',
			'organization.home.orgNameLabel' => 'Название организации (1-200 символов)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => 'Не удалось создать: ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => 'Отправлено. Ожидается проверка со стороны операторов; после одобрения предприятие можно будет использовать',
			'organization.home.tabOrg' => 'Организации',
			'organization.home.myInvitations' => 'Мои приглашения',
			'organization.home.emptyHint' => 'Вы пока не присоединились ни к одной организации\nПотяните вниз, чтобы обновить, или создайте организацию кнопкой справа вверху',
			'organization.detail.leaveOrg' => 'Покинуть организацию',
			'organization.detail.leaveOrgBody' => 'Вы потеряете доступ к каталогу, группам, каналам и файлам. Файлы организации сохранятся. Для повторного вступления нужно приглашение.',
			'organization.detail.leaveFailed' => 'Не удалось выйти',
			'organization.detail.leaveOwnerHint' => 'Перед выходом передайте права владельца организации',
			'organization.detail.leaveCleanupFailed' => 'Вы вышли, но локальные настройки не очищены. Перезапустите приложение и проверьте выбранное пространство',
			'organization.detail.title' => 'Об организации',
			'organization.detail.notFound' => 'Организация не найдена',
			'organization.detail.archiveOrg' => 'Архивировать организацию',
			'organization.detail.archiveConfirmBody' => 'После архивации организация переходит в режим только для чтения; все операции записи отклоняются (fail-closed), разблокировать может только восстановление (restore). Участники и данные не удаляются.',
			'organization.detail.restoreOrg' => 'Восстановить организацию',
			'organization.detail.restoreConfirmBody' => 'После восстановления организация возвращается в состояние active, запись снова открывается.',
			'organization.detail.confirmRestore' => 'Подтвердить восстановление',
			'organization.detail.restoreFailed' => 'Не удалось восстановить',
			'organization.detail.archiveFailed' => 'Не удалось архивировать',
			'organization.detail.renameOrgTitle' => 'Переименовать организацию',
			'organization.detail.renameOrgLabel' => 'Название организации (1-200 символов)',
			'organization.detail.renameAction' => 'Переименовать',
			'organization.detail.renameFailed' => 'Не удалось переименовать',
			'organization.detail.deletionPreflight' => 'Предпроверка удаления аккаунта',
			'organization.detail.deletionPreflightDesc' => 'Посмотрите, какие зависимые домены блокируют удаление этого аккаунта',
			'organization.detail.observedAt' => ({required Object ts}) => 'Момент наблюдения: ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => 'Затронутые зависимые домены: ${domains}',
			'organization.detail.noBlockers' => 'Нет блокирующих пунктов',
			'organization.detail.blockers' => 'Блокирующие пункты:',
			'organization.detail.factUnavailable' => 'Факты зависимых доменов недоступны, предпроверка удаления отклонена (fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => 'Предпроверка не пройдена: ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => 'Моя роль: ${role} · Статус: ${status}',
			'organization.detail.archivedBadge' => 'Организация в архиве (только чтение)',
			'organization.detail.archivedHint' => 'Во время архивации все операции записи отклоняются; доступно только восстановление',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'Workspace по умолчанию: ${id}',
			'organization.detail.defaultWsUnset' => 'Workspace по умолчанию: не задан',
			'organization.detail.defaultWsNote' => 'Только факт-указатель; не означает членства ни в каком workspace',
			'organization.detail.memberList' => 'Участники',
			'organization.detail.memberListRestricted' => 'Участники (видят только owner/admin)',
			'organization.detail.invitationManage' => 'Управление приглашениями',
			'organization.detail.invitationManageRestricted' => 'Управление приглашениями (только owner/admin)',
			'organization.detail.deptEntry' => 'Справочник отделов',
			'organization.detail.deptEntryRestricted' => 'Справочник отделов (управление — только уполномоченным ролям)',
			'organization.detail.more' => 'Ещё',
			'organization.detail.archiveEntrySubtitle' => 'Переход в режим только для чтения; можно восстановить в любой момент',
			'organization.detail.restoreEntrySubtitle' => 'Возврат в active',
			'organization.members.title' => 'Участники',
			'organization.members.loadMoreFailed' => ({required Object err}) => 'Не удалось загрузить ещё: ${err}',
			'organization.members.changeRole' => 'Изменить роль',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => 'Роль «${name}» будет изменена с ${from} на ${to}.',
			'organization.members.confirmChange' => 'Подтвердить изменение',
			'organization.members.changeRoleFailed' => 'Не удалось изменить роль',
			'organization.members.removeMember' => 'Исключить участника',
			'organization.members.removeMemberBody' => ({required Object name}) => '«${name}» будет исключён из этой организации. Его аккаунт не будет удалён.',
			'organization.members.confirmRemove' => 'Подтвердить исключение',
			'organization.members.removeFailed' => 'Не удалось исключить',
			'organization.members.transferOwner' => 'Передать права владельца',
			'organization.members.transferOwnerBody' => ({required Object name}) => 'У организации ровно один owner (C04): подтверждаете назначение «${name}» владельцем?\nВы будете понижены до обычного администратора/участника. Это напрямую влияет на контроль над организацией.',
			'organization.members.confirmTransfer' => 'Подтвердить передачу',
			'organization.members.transferFailed' => 'Не удалось передать',
			'organization.members.demoteToMember' => 'Понизить до участника',
			'organization.members.promoteToAdmin' => 'Повысить до администратора',
			'organization.members.transferOwnerTo' => ({required Object name}) => 'Передать права владельца «${name}»',
			'organization.members.ownerCannotChangeHere' => 'Owner здесь не меняется; используйте «Передать права владельца»',
			'organization.members.viewDetail' => 'Открыть профиль',
			'organization.members.suspendMember' => 'Приостановить участника',
			'organization.members.suspendBody' => ({required Object name}) => 'Приостановить доступ ${name} к этой организации (немедленно; личный аккаунт и другие организации не затрагиваются). Можно восстановить в любой момент.',
			'organization.members.confirmSuspend' => 'Приостановить',
			'organization.members.suspendFailed' => 'Не удалось приостановить',
			'organization.members.restoreMember' => 'Восстановить участника',
			'organization.members.restoreBody' => ({required Object name}) => 'Восстановить доступ ${name} к этой организации.',
			'organization.members.confirmRestoreMember' => 'Восстановить',
			'organization.members.restoreFailed' => 'Не удалось восстановить',
			'organization.members.offboardMember' => 'Вывод (окончательно)',
			'organization.members.offboardBody' => ({required Object name}) => '${name} покидает эту организацию: removed — окончательное состояние, отменить нельзя; для повторного вступления потребуется новое приглашение.',
			'organization.members.confirmOffboard' => 'Вывести',
			'organization.members.offboardFailed' => 'Не удалось вывести',
			'organization.members.empty' => 'Пока нет участников',
			'organization.invitations.inviteMember' => 'Пригласить участника',
			'organization.invitations.invitationCreated' => 'Приглашение создано',
			'organization.invitations.tokenOnceNotice' => 'Токен получения (token) показывается только один раз; сразу скопируйте и передайте его получателю вне приложения:',
			'organization.invitations.tokenCopied' => 'Токен скопирован',
			'organization.invitations.copyToken' => 'Скопировать токен',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => 'Не удалось пригласить: ${msg} (${code})',
			'organization.invitations.acceptTitle' => 'Принять приглашение',
			'organization.invitations.acceptBody' => ({required Object orgId}) => 'Приняв, вы вступите в организацию ${orgId}.\nПриглашение одноразовое; членство определяет сервер.',
			'organization.invitations.confirmAccept' => 'Принять',
			'organization.invitations.acceptFailed' => 'Не удалось принять',
			'organization.invitations.rejectTitle' => 'Отклонить приглашение',
			'organization.invitations.rejectBody' => 'После отклонения приглашение переходит в конечное состояние и больше не может быть принято.',
			'organization.invitations.confirmReject' => 'Подтвердить отклонение',
			'organization.invitations.rejectFailed' => 'Не удалось отклонить',
			'organization.invitations.revokeTitle' => 'Отозвать приглашение',
			'organization.invitations.revokeBody' => 'После отзыва приглашение переходит в конечное состояние, и целевой пользователь больше не сможет принять его по токену.',
			'organization.invitations.confirmRevoke' => 'Подтвердить отзыв',
			'organization.invitations.revokeFailed' => 'Не удалось отозвать',
			'organization.invitations.myInvitations' => 'Мои приглашения',
			'organization.invitations.manageInvitations' => 'Управление приглашениями',
			'organization.invitations.createInvitation' => 'Создать приглашение',
			'organization.invitations.empty' => 'Нет приглашений',
			'organization.invitations.emptyRecord' => 'Записей о приглашениях нет',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => 'Организация ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => 'Приглашение ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => 'Цель ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => 'Нажмите на приглашение, чтобы принять его напрямую — токен не нужен;\nпосле принятия членство определяет сервер.',
			'organization.invitations.revokeAction' => 'Отозвать',
			'organization.invitations.acceptAction' => 'Принять приглашение',
			'organization.invitations.rejectAction' => 'Отклонить',
			'organization.departments.title' => 'Управление отделами',
			'organization.departments.statusLine' => ({required Object status}) => 'Статус: ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'Участник ${userId}',
			'organization.departments.viewForbiddenDetail' => 'Нет доступа к этому отделу (только действующие участники этой организации)',
			'organization.departments.viewForbidden' => 'Нет доступа (только действующие участники этой организации)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => 'Не удалось загрузить отдел: ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => 'Не удалось загрузить отдел: ${err}',
			'organization.departments.createSubHere' => 'Создать подотдел здесь',
			'organization.departments.movePickParent' => 'Переместить (выбрать новый родительский отдел)',
			'organization.departments.addMemberByUid' => 'Добавить участника (по UID)',
			'organization.departments.archiveDept' => 'Архивировать отдел',
			'organization.departments.createRootDept' => 'Создать корневой отдел',
			'organization.departments.deptNameLabel' => 'Название отдела',
			'organization.departments.createUnder' => ({required Object parent}) => 'Создать внутри «${parent}»',
			'organization.departments.renameDept' => 'Переименовать отдел',
			'organization.departments.newNameLabel' => 'Новое название',
			'organization.departments.renameFailed' => 'Не удалось переименовать',
			'organization.departments.moveDept' => 'Переместить отдел',
			'organization.departments.rootLevel' => 'Корень организации',
			'organization.departments.moveFailed' => 'Не удалось переместить',
			'organization.departments.addDeptMember' => 'Добавить участника отдела',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => 'После архивации «${name}» отдел переходит в режим только для чтения (членство сохраняется).',
			'organization.departments.archiveFailed' => 'Не удалось архивировать',
			'organization.departments.emptyWithHint' => 'Отделов пока нет — создайте первый кнопкой справа вверху',
			'organization.departments.empty' => 'Пока нет отделов',
			'organization.departments.emptySubtitle' => 'Модель совместительства: один участник может состоять в нескольких отделах; участник отдела сначала должен быть участником этой организации.',
			'organization.departments.casConflictHint' => 'Отдел был изменён параллельно; актуальное дерево отделов обновлено, повторите попытку.',
			'organization.departments.expandNode' => ({required Object name}) => 'Развернуть «${name}»',
			'organization.departments.collapseNode' => ({required Object name}) => 'Свернуть «${name}»',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'Убрать участника ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'Участник ${userId} будет убран из «${name}». Его членство в организации и роли в других отделах не затрагиваются (модель совместительства).',
			'organization.departments.removeMemberFailed' => 'Не удалось убрать участника из отдела',
			'organization.departments.confirmRemoveMember' => 'Подтвердить удаление',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => 'Назначить ${userId} админом отдела',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => 'Снять права админа отдела с ${userId}',
			'organization.departments.setAdminFailed' => 'Не удалось настроить админа отдела',
			'organization.departments.memberGovernActions' => 'Действия управления участниками',
			'organization.picker.title' => 'Переключить предприятие',
			'organization.picker.switchEnterprise' => 'Переключить предприятие',
			'organization.picker.switchFailed' => 'Не удалось переключиться',
			'organization.picker.switchFailedRecovered' => 'Не удалось переключиться; предыдущий выбор восстановлен',
			'organization.picker.noneSelected' => 'Предприятие не выбрано',
			'organization.picker.emptyHint' => 'Вы ещё не вступили ни в одно предприятие.\nНажмите «Вступить в предприятие» ниже и введите код приглашения',
			'organization.picker.joinEnterprise' => 'Вступить в предприятие',
			'organization.picker.joinOrgIdLabel' => 'ID предприятия',
			'organization.picker.joinOrgIdHint' => 'Получите у администратора предприятия (числовой ID)',
			'organization.picker.joinOrgIdInvalid' => 'Введите корректный ID предприятия (число)',
			'organization.picker.joinCodeLabel' => 'Код приглашения предприятия',
			'organization.picker.joinSubmit' => 'Вступить',
			'organization.picker.joinInvalidCode' => 'Код приглашения предприятия недействителен или отозван',
			'organization.picker.joinExpiredCode' => 'Срок действия кода приглашения предприятия истёк',
			'organization.picker.joinFailed' => ({required Object msg}) => 'Не удалось вступить: ${msg}',
			'organization.picker.joinScanQr' => 'Войти по QR-коду',
			'organization.picker.joinCodeOnlyHint' => 'Введите 8-значный код приглашения',
			'organization.picker.joinConfirmTitle' => 'Подтвердите вход',
			'organization.picker.joinConfirmWith' => ({required Object name}) => 'Вы собираетесь присоединиться к «${name}»',
			'organization.picker.joinConfirmWithRole' => ({required Object name, required Object role}) => 'Вступить в «${name}» в роли ${role}?',
			'organization.picker.joinRoleMember' => 'Обычный участник',
			'organization.picker.joinRoleAdmin' => 'Администратор',
			'organization.picker.joinConfirmSubmit' => 'Присоединиться',
			'organization.picker.joinBack' => 'Назад',
			'organization.picker.joinQrHint' => 'Наведите на QR-код приглашения в организацию',
			'organization.picker.joinQrInvalid' => 'Это не QR-код приглашения в организацию',
			'organization.inviteColleagues.title' => 'Пригласить коллег',
			'organization.inviteColleagues.tabInvite' => 'Пригласить',
			'organization.inviteColleagues.tabPossible' => 'Возможные коллеги',
			'organization.inviteColleagues.wechatInvite' => 'Пригласить через WeChat',
			'organization.inviteColleagues.wechatInviteHint' => 'Отправьте код приглашения друзьям в WeChat; вход через imboy',
			'organization.inviteColleagues.faceToFace' => 'Пригласить лично',
			'organization.inviteColleagues.faceToFaceHint' => 'Отсканируйте QR-код или введите код приглашения',
			'organization.inviteColleagues.fromWechatGroup' => 'Добавить из групп WeChat',
			'organization.inviteColleagues.fromWechatGroupHint' => 'Поделитесь кодом приглашения в группе WeChat',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}] приглашает вас в imboy\nКод приглашения: ${code} (действует 7 дней)\nПрисоединиться по ссылке: ${inviteUrl}\nОткройте приложение imboy и введите код в разделе «Контакты → Присоединиться к организации»',
			'organization.inviteColleagues.shareToWechat' => 'Поделиться приглашением в WeChat',
			'organization.inviteColleagues.copyInviteCode' => 'Скопировать код приглашения',
			'organization.inviteColleagues.codeValidityHint' => 'Код приглашения действует 7 дней; при перевыпуске старый код отзывается сразу',
			'organization.inviteColleagues.possibleLoadFailed' => 'Не удалось загрузить возможных коллег, повторите попытку',
			'organization.inviteColleagues.revokeFailed' => 'Не удалось отозвать, повторите позже',
			'organization.inviteColleagues.guideCodeMissing' => 'Активного кода приглашения нет; сначала попросите администратора его создать',
			'organization.inviteColleagues.possibleEmptyCta' => 'Пригласить коллег',
			'organization.inviteColleagues.codeLoadFailed' => 'Не удалось загрузить код приглашения, повторите попытку',
			'organization.inviteColleagues.codeMissingHint' => 'Активного кода приглашения нет; сгенерируйте его',
			'organization.inviteColleagues.generateCode' => 'Сгенерировать код',
			'organization.inviteColleagues.generateForbidden' => 'Только администраторы могут создавать код приглашения',
			'organization.inviteColleagues.possibleEmpty' => 'Нет ожидающих коллег',
			'organization.inviteColleagues.possibleEmptyHint' => 'Пригласите своих коллег',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => 'Приглашение от ${name}',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => 'Приглашение: ${time}',
			'organization.inviteColleagues.revoke' => 'Отозвать',
			'organization.inviteColleagues.revokeTitle' => 'Отозвать приглашение',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => 'Отозвать приглашение для «${name}»?',
			'organization.inviteColleagues.revoked' => 'Приглашение отозвано',
			'organization.inviteColleagues.groupStep1' => 'Поделитесь кодом приглашения в вашей группе WeChat',
			'organization.inviteColleagues.groupStep2' => 'Коллеги копируют код и открывают приложение imboy',
			'organization.inviteColleagues.groupStep3' => 'Введите код в разделе «Контакты → Присоединиться к организации»',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => 'Код приглашения: ${code}',
			'organization.inviteQr.orgQrcode' => 'QR-код организации',
			'organization.inviteQr.title' => 'Пригласить участников',
			'organization.inviteQr.entryHint' => 'Покажите QR-код или поделитесь кодом — другие присоединятся сканированием или вводом',
			'organization.inviteQr.scanHint' => 'Другие сканируют этот код сканером imboy, чтобы присоединиться к организации',
			'organization.inviteQr.codeLabel' => 'Код приглашения в организацию',
			'organization.inviteQr.expiresWith' => ({required Object date}) => 'Действителен до ${date}',
			'organization.inviteQr.generate' => 'Создать код приглашения',
			'organization.inviteQr.generateFirst' => 'Активного кода нет. Созданный код действует 7 дней; присоединиться можно сканированием или вводом.',
			'organization.inviteQr.regenerate' => 'Пересоздать',
			'organization.inviteQr.regenerateTitle' => 'Пересоздать код приглашения?',
			'organization.inviteQr.regenerateBody' => 'Текущий код будет отозван немедленно; уже отправленные QR-коды и коды перестанут работать.',
			'organization.inviteQr.generateFailed' => 'Не удалось создать код, попробуйте позже',
			'organization.inviteQr.loadFailed' => 'Не удалось загрузить код приглашения',
			'organization.inviteQr.notAdmin' => 'Управлять кодами может только владелец/админ организации',
			'organization.inviteQr.copyCode' => 'Копировать код',
			'organization.inviteQr.copied' => 'Код приглашения скопирован',
			'organization.inviteQr.inviteDisabledPending' => 'Предприятие ожидает проверки; приглашать участников можно будет только после одобрения',
			'organization.directory.currentMembersSection' => 'Прямые подчинённые',
			'organization.directory.structureSection' => 'Структура организации',
			'organization.directory.title' => 'Справочник',
			'organization.directory.deptSection' => 'Отделы',
			'organization.directory.allMembersSection' => 'Все участники',
			'organization.directory.membersRestricted' => 'Полный список участников доступен только администраторам предприятия; раскройте отдел, чтобы увидеть его участников.',
			'organization.directory.imProfileEntry' => 'Открыть профиль IM',
			'organization.directory.myDepartmentsSection' => 'Мои отделы',
			'organization.directory.membersSection' => 'Участники',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} чел.',
			'organization.directory.searchHint' => 'Поиск отделов или участников',
			'organization.directory.emptyDepartments' => 'Нет подотделов',
			'organization.directory.emptyMembers' => 'Нет участников',
			'organization.directory.emptySearch' => 'Ничего не найдено',
			'organization.directory.switchVerifyFailed' => 'Целевая организация недоступна, либо вы больше не её участник',
			'organization.directory.switchShellFailed' => 'Не удалось загрузить рабочие пространства новой организации',
			'organization.directory.inviteColleaguesRow' => 'Пригласить коллег...',
			'organization.directory.memberTotal' => ({required Object count}) => 'Всего участников: ${count}',
			'organization.memberDetail.roleLabel' => 'Роль в компании',
			'organization.memberDetail.roleRestricted' => 'Доступно только администраторам компании',
			'organization.memberDetail.accountLabel' => 'Учётная запись',
			'organization.memberDetail.joinedLabel' => 'Дата присоединения',
			'organization.memberDetail.workspacesTitle' => 'Доступные рабочие пространства',
			'organization.memberDetail.workspacesEmpty' => 'У этого участника пока нет рабочих пространств в компании',
			'organization.memberDetail.workspacesFailed' => 'Не удалось загрузить доступные рабочие пространства',
			'organization.manage.renameWorkspace' => 'Переименовать рабочее пространство',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => 'Переименовать «${name}»',
			'organization.manage.wsMembersEntry' => 'Управление участниками',
			'organization.manage.renameGroup' => 'Переименовать',
			'organization.manage.renameGroupTitle' => ({required Object name}) => 'Переименовать «${name}»',
			'organization.manage.groupGovernance' => 'Участники и роли',
			'organization.manage.renameChannel' => 'Переименовать',
			'organization.manage.channelAdmins' => 'Администраторы',
			'organization.manage.channelSubscribersEntry' => 'Подписчики',
			'organization.manage.entry' => 'Управление предприятием',
			'organization.manage.entryRestricted' => 'Управление предприятием (только администраторы)',
			'organization.manage.title' => 'Управление предприятием',
			'organization.manage.orgNotFound' => 'Предприятие не найдено или недоступно для просмотра',
			'organization.manage.roleLine' => ({required Object role}) => 'Моя роль: ${role}',
			'organization.manage.readOnlyHint' => 'Данные только для чтения; управляющие действия доступны владельцу или администратору',
			'organization.manage.workspaceOwnerHint' => 'Здесь показаны только ваши рабочие пространства; действия уровня предприятия (создание пространства, назначение по умолчанию) доступны владельцу или администратору.',
			'organization.manage.forbiddenTitle' => 'Нет прав на управление',
			'organization.manage.forbiddenBody' => 'Управление предприятием доступно только владельцу и администраторам. Попросите администратора изменить вашу роль.',
			'organization.manage.workspaceSection' => 'Рабочие пространства',
			'organization.manage.createWorkspace' => 'Создать рабочее пространство',
			'organization.manage.workspaceNameHint' => 'Название рабочего пространства',
			'organization.manage.workspaceEmpty' => 'Рабочих пространств пока нет',
			'organization.manage.workspaceEmptyHint' => 'Вы ещё не вступили ни в одно рабочее пространство этого предприятия. Создайте его в правом верхнем углу.',
			'organization.manage.workspaceScopeNote' => 'Показаны только рабочие пространства, в которые вы вступили; остальные пространства предприятия здесь не отображаются.',
			'organization.manage.defaultBadge' => 'Пространство по умолчанию',
			'organization.manage.notDefaultBadge' => 'Не по умолчанию',
			'organization.manage.archivedBadge' => 'В архиве',
			'organization.manage.ownerBadge' => 'Я владелец',
			'organization.manage.memberBadge' => 'Я участник',
			'organization.manage.setDefault' => 'Сделать пространством по умолчанию',
			'organization.manage.archiveWorkspace' => 'Архивировать пространство',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => 'Архивировать «${name}»?',
			'organization.manage.archiveWorkspaceBody' => 'После архивации пространство становится доступным только для чтения, а его группы и каналы перестают принимать записи. Если это пространство по умолчанию, сначала назначьте замену. Архивацию можно отменить.',
			'organization.manage.restoreWorkspace' => 'Восстановить пространство',
			'organization.manage.resourceSection' => 'Группы и каналы',
			'organization.manage.resourceNeedsWorkspace' => 'Для управления группами и каналами сначала нужно рабочее пространство.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => 'Не удалось загрузить: ${err}',
			'organization.manage.retry' => 'Повторить',
			'organization.manage.groupSection' => 'Группы предприятия',
			'organization.manage.createGroup' => 'Создать группу',
			'organization.manage.creationRecoveryUnavailable' => 'Результат создания неизвестен, повторите позже',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'Группа создана (ID: ${gid}); имя не сохранено',
			'organization.manage.groupNameHint' => 'Название группы',
			'organization.manage.groupEmpty' => 'Групп предприятия пока нет',
			'organization.manage.groupMembers' => ({required Object count}) => 'Участников: ${count}',
			'organization.manage.dissolveGroup' => 'Распустить группу',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => 'Распустить «${name}»?',
			'organization.manage.dissolveGroupBody' => 'Роспуск необратим: участие прекращается, но история сообщений и записи аудита сохраняются.',
			'organization.manage.channelSection' => 'Каналы предприятия',
			'organization.manage.createChannel' => 'Создать канал',
			'organization.manage.channelNameHint' => 'Название канала',
			'organization.manage.channelPolicyNote' => 'Каналы предприятия всегда бесплатные и непубличные: они не попадают в общий поиск, участники подписываются через рабочее пространство.',
			'organization.manage.channelEmpty' => 'Каналов предприятия пока нет',
			'organization.manage.channelSubscribers' => ({required Object count}) => 'Подписчиков: ${count}',
			'organization.manage.createChannelFailed' => 'Не удалось создать канал',
			'organization.manage.archiveChannel' => 'Архивировать канал',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => 'Архивировать «${name}»?',
			'organization.manage.archiveChannelBody' => 'После архивации канал исчезает из публичных разделов и больше не виден участникам. Архивацию можно отменить.',
			'organization.manage.restoreChannel' => 'Восстановить',
			'organization.manage.archivedChannelSection' => 'Архивные каналы',
			'organization.contactEntry.browserEntry' => 'Открыть справочник',
			'organization.contactEntry.loadFailed' => 'Не удалось загрузить данные организации',
			'organization.hub.sectionResources' => 'Ресурсы организации',
			'organization.hub.sectionAdmin' => 'Зона администратора',
			'organization.hub.zoneMembers' => 'Участники',
			'organization.hub.zoneMembersDesc' => 'Справочник · просмотр по отделам',
			'organization.hub.zoneDepartments' => 'Отделы',
			'organization.hub.zoneDepartmentsDesc' => 'Структура и каталог отделов',
			'organization.hub.zoneGroups' => 'Группы',
			'organization.hub.zoneGroupsDesc' => 'Группы организации · через консоль управления',
			'organization.hub.zoneChannels' => 'Каналы',
			'organization.hub.zoneChannelsDesc' => 'Каналы организации · через консоль управления',
			'organization.hub.zoneTools' => 'Инструменты',
			'organization.hub.zoneToolsDesc' => 'Рабочие пространства · проекты и совместная работа',
			'organization.hub.zoneOrgTools' => 'Корпоративные инструменты',
			'organization.hub.zoneOrgToolsDesc' => 'Проекты и задачи рабочих пространств, доступных в этой организации',
			'organization.hub.adminMembers' => 'Управление участниками',
			'organization.hub.adminMembersDesc' => 'Роли · удаление участников',
			'organization.hub.adminInvitations' => 'Управление приглашениями',
			'organization.hub.adminInvitationsDesc' => 'Создание и отзыв приглашений',
			'organization.hub.adminManage' => 'Управление организацией',
			'organization.hub.adminManageDesc' => 'Рабочие пространства · группы · каналы',
			'organization.hub.adminCsGovernance' => 'Управление поддержкой',
			'organization.hub.adminCsGovernanceDesc' => 'Квота мест · включение/приостановка операторов',
			'organization.wsMembers.title' => ({required Object ws}) => 'Участники пространства · ${ws}',
			'organization.wsMembers.invite' => 'Пригласить участников',
			'organization.wsMembers.inviteHint' => 'Приглашение через существующий мастер (только владелец пространства)',
			'organization.wsMembers.readOnlyHint' => 'Просмотр без записи; записи доступны только владельцу пространства.',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'Участников: ${count}',
			'organization.wsMembers.notFound' => 'Рабочее пространство не найдено или недоступно',
			'organization.wsMembers.roleOwner' => 'Владелец',
			'organization.wsMembers.roleMember' => 'Участник',
			'organization.wsMembers.roleGuest' => 'Гость',
			'organization.wsMembers.changeRole' => 'Изменить роль',
			'organization.wsMembers.setRoleMember' => 'Назначить участником',
			'organization.wsMembers.setRoleGuest' => 'Назначить гостем',
			'organization.wsMembers.transferOwner' => 'Передать владельца',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => 'Передать владельца «${name}»?',
			'organization.wsMembers.transferOwnerBody' => 'После передачи вы перестанете быть владельцем; права управления перейдут другому человеку и могут быть возвращены.',
			'organization.wsMembers.removeMember' => 'Удалить участника',
			'organization.wsMembers.removeTitle' => ({required Object name}) => 'Удалить «${name}»?',
			'organization.wsMembers.removeBody' => 'Участник покинет пространство; если он владеет проектами или имеет незавершённые задачи, сервер отклонит операцию и перечислит конфликты.',
			'organization.wsMembers.archivedReadOnly' => 'Пространство в архиве: записи управления отключены сервером.',
			'organization.tools.title' => 'Корпоративные инструменты',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · Корпоративные инструменты',
			'organization.tools.scopeNote' => 'Показаны только пространства этой организации, в которые вы вступили, и их проекты; задачи и вехи — внутри страницы проекта.',
			'organization.tools.archivedNote' => 'Организация в архиве: раздел инструментов только для чтения.',
			'organization.tools.workspaceEmpty' => 'Нет вступленных пространств',
			'organization.tools.workspaceEmptyHint' => 'Пространства этой организации, в которые вы не вступили, здесь не отображаются.',
			'organization.tools.projectCount' => ({required Object count}) => 'Проектов: ${count}',
			'organization.tools.projectsEmpty' => 'Проектов пока нет',
			'organization.tools.projectsError' => ({required Object err}) => 'Не удалось загрузить проекты: ${err}',
			'organization.tools.moreInWorkspaceShell' => 'Все рабочие пространства',
			'organization.tools.moreInWorkspaceShellHint' => 'Открыть глобальный переключатель пространств (между организациями).',
			'organization.chart.zoomIn' => 'Увеличить',
			'organization.chart.zoomOut' => 'Уменьшить',
			'organization.chart.fit' => 'По размеру окна',
			'organization.chart.expand' => 'Развернуть отделы',
			'organization.chart.collapse' => 'Свернуть отделы',
			'organization.chart.gestureHint' => 'Перетаскивайте для просмотра · Масштаб щипком',
			'organization.chart.directMembers' => ({required Object count}) => 'Прямые подчинённые: ${count}',
			'organization.experienceUi.switchSpace' => 'Переключить пространство',
			'organization.experienceUi.personalSpace' => 'Личное пространство',
			'organization.experienceUi.enterpriseSpaces' => 'Корпоративные пространства',
			'organization.experienceUi.currentSpace' => 'Текущее пространство',
			'organization.experienceUi.enterpriseInfo' => 'Данные организации',
			'organization.experienceUi.collaborationSpace' => 'Пространства для совместной работы',
			'organization.experienceUi.groupContent' => 'Контент групп',
			'organization.experienceUi.groupCollaboration' => 'Совместная работа в группах',
			'organization.experienceUi.defaultWorkspace' => 'Рабочее пространство по умолчанию',
			'organization.experienceUi.defaultAvailable' => 'Настроено',
			'organization.experienceUi.defaultUnknown' => 'Временно недоступно',
			'organization.experienceUi.defaultHint' => 'Чтобы войти, присоединитесь к соответствующему рабочему пространству. Настройка по умолчанию не даёт доступ автоматически.',
			'organization.experienceUi.accountCheck' => 'Проверки перед удалением аккаунта',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'Рабочее пространство: ${name}',
			'organization.experienceUi.noIntro' => 'Описание отсутствует',
			'organization.experienceUi.cleanupRecordLabel' => 'Записи',
			'organization.experienceUi.cleanupResourcesTruncated' => 'Показаны первые 20; после обработки обновите страницу и проверьте остальное.',
			'organization.experienceUi.openPersonalTalkRecords' => 'Открыть личные записи встреч',
			'organization.experienceUi.talkRecordCleanupPendingBody' => 'Запись удалена, но очистка файлов не завершена. Доступен фактический прогресс; правила хранения и защиты обработки пропустить вручную нельзя.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => 'Идёт очистка аудиофайлов',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => 'Сначала передайте ответственность за записи встреч организации. Передача не снимает исторические ссылки на удостоверение автоматически.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => 'Записи встреч организации не переданы',
			'organization.experienceUi.talkRecordPersonalPendingBody' => 'Сначала разберите личные записи встреч, затем повторно проверьте условия удаления аккаунта.',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => 'Требуется разбор личных записей',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => 'Исторические записи всё ещё ссылаются на это удостоверение — удаление аккаунта пока не завершить. Передача записей не гарантирует снятие этих ссылок.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => 'Требуется проверка исторических ссылок',
			'organization.experienceUi.unknownBlockerTitle' => 'Есть ещё незавершённые пункты',
			'organization.experienceUi.viewTalkRecordCleanup' => 'Посмотреть прогресс очистки',
			'passport.loginHistoryToggle' => 'Показать историю входа',
			'passport.hintEmail' => 'Введите эл. почту',
			'passport.hintMobile' => 'Введите номер мобильного',
			'passport.hintPassword' => 'Введите пароль',
			'passport.hintVerifyCode' => 'Введите код подтверждения',
			'passport.getVerifyCode' => 'Получить код',
			'passport.oneKeyLogin' => 'Быстрый вход',
			'passport.qrCodeExpired' => 'Срок действия QR-кода истёк, отсканируйте заново',
			'passport.qrCodeUsed' => 'Этот QR-код уже использован',
			'passport.qrConnecting' => 'Подключение...',
			'passport.qrLoginAction' => 'Подтвердить вход',
			'passport.qrLoginCancelled' => 'Вход отменён',
			'passport.qrLoginCancelledByMe' => 'Вы отменили вход',
			'passport.qrLoginConfirming' => 'Выполняется вход...',
			'passport.qrLoginLoggedIn' => 'Выполнен вход',
			'passport.qrLoginSuccess' => 'Вход выполнен',
			'passport.qrWebLoginDesc' => 'Подтвердите вход этого аккаунта в веб-версии',
			'passport.qrWebLoginTitle' => 'Подтверждение входа в веб-версии',
			'passport.alipayNotSupportedWeb' => 'Вход через Alipay не поддерживается в вебе',
			'passport.oneKeyNotSupportedWeb' => 'Вход в один клик не поддерживается в вебе',
			'passport.oneKeyInitFailed' => 'Не удалось инициализировать вход в один клик, попробуйте позже',
			'passport.oneKeyNoSimCard' => 'Текущая сеть не поддерживается или в телефоне нет SIM-карты',
			'passport.cannotGetScreenSize' => 'Не удалось получить размер экрана',
			'passport.oneKeyFailedRetry' => 'Не удалось выполнить вход в один клик, проверьте сеть и повторите',
			'splash.slogan' => 'Свободно общайтесь — легко и удобно',
			'talkRecord.uploadProgressRegister' => 'Подготовка загрузки',
			'talkRecord.uploadProgressUpload' => 'Загрузка аудио',
			'talkRecord.uploadProgressConfirm' => 'Подтверждение аудио',
			'talkRecord.uploadProgressSubmitting' => 'Отправка для сохранения',
			'talkRecord.uploadProgressCompleted' => 'Отправлено; ожидается обработка аудио',
			'talkRecord.uploadProgressFailed' => 'Загрузка не завершена; повторите попытку',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => 'Подтверждено частей: ${confirmed}/${total}',
			'talkRecord.aiServicesTitle' => 'Сервисы ИИ',
			'talkRecord.aiServicesSubtitle' => 'Используются ваши API-аккаунты. Поставщики взимают плату за использование.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Модель Zhipu GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => 'Расшифровка аудио и временные метки говорящих',
			'talkRecord.aiZhipuPurpose' => 'Черновики сводок, решений и действий',
			'talkRecord.aiConfigured' => 'Настроено на этом устройстве',
			'talkRecord.aiNotConfigured' => 'Не настроено',
			'talkRecord.aiLoading' => 'Чтение настроек устройства…',
			'talkRecord.aiDeviceOnlyNotice' => 'Ключи хранятся в зашифрованном виде только для этого аккаунта на этом устройстве. Они не передаются в IMBoy, облачные копии или на другие устройства. На новом устройстве введите их заново.',
			'talkRecord.aiEnterprisePolicyNotice' => 'Сохранение ключа не разрешает внешнюю обработку. Для корпоративных записей нужны разрешение политики организации и согласие на каждую обработку.',
			'talkRecord.aiMaxNotice' => 'Используется общий API Zhipu с отдельной оплатой. Годовой Coding Plan Max не покрывает это использование автоматически. Расшифровки будут отправлены в Zhipu.',
			'talkRecord.aiAudioExternalNotice' => 'При расшифровке аудио отправляется в MiniMax; возможна плата. Лимит запроса — 500 секунд и 50 МБ. Процесс проверяет и разбивает аудио.',
			'talkRecord.aiValidationNotice' => 'Сохранение не проверяет ключ и не отправляет аудио или текст. Реальная проверка может быть платной и требует отдельного подтверждения.',
			'talkRecord.aiAccountChanged' => 'Аккаунт или сервер изменён. Вернитесь и откройте страницу снова. Введённый текст удалён.',
			'talkRecord.aiCredentialChanged' => 'Настройки устройства изменены или не завершены. Введите и сохраните ключ заново либо вернитесь и повторите попытку.',
			'talkRecord.aiInvalidKey' => 'Введите 16–4096 символов ASCII без пробелов, переносов строк и управляющих символов.',
			'talkRecord.aiStorageFailed' => 'Не удалось прочитать или изменить защищённое хранилище. Настройки не подтверждены. Повторите попытку; открытый текст использоваться не будет.',
			'talkRecord.aiUnsupportedPlatform' => 'Защищённое хранилище этой платформы ещё не проверено. Сохранение ключей недоступно.',
			'talkRecord.aiKeyPlaceholder' => 'Введите API-ключ',
			'talkRecord.aiReplacePlaceholder' => 'Введите новый API-ключ; сохранённый ключ не подставляется',
			'talkRecord.aiSaveAction' => 'Сохранить на устройстве',
			'talkRecord.aiReplaceAction' => 'Заменить ключ устройства',
			'talkRecord.aiDeleteAction' => 'Удалить ключ устройства',
			'talkRecord.aiSaving' => 'Сохранение…',
			'talkRecord.aiSaved' => 'Сохранено на устройстве. Ключ ещё не проверен.',
			'talkRecord.aiDeleted' => 'Настройки устройства удалены. Записи и готовые результаты сохранены.',
			'talkRecord.aiReplaceTitle' => 'Заменить ключ устройства?',
			'talkRecord.aiReplaceNotice' => 'Заменяются только настройки этого сервиса для текущего аккаунта на этом устройстве. Другие аккаунты и записи не изменяются.',
			'talkRecord.aiDeleteTitle' => 'Удалить ключ устройства?',
			'talkRecord.aiDeleteNotice' => 'Новые запросы к сервису будут остановлены. Записи и результаты сохранятся. Уже отправленные поставщику запросы нельзя отозвать.',
			'talkRecord.aiCancel' => 'Отмена',
			'talkRecord.aiDoubaoTitle' => 'Сервис Doubao Speech 2.0',
			'talkRecord.aiDoubaoPurpose' => 'Транскрипция аудио и временные метки говорящих',
			'talkRecord.aiDoubaoExternalNotice' => 'Для транскрипции аудио отправляется в Volcengine Doubao Speech; возможна плата поставщику. Настройте API-ключ на устройстве. Ключи MiniMax не переносятся.',
			'talkRecord.aiDoubaoPendingNotice' => 'Транскрипция Doubao пока не подключена. Можно только сохранить настройки устройства. Сохранение не проверяет подключение и не включает транскрипцию.',
			'talkRecord.aiProviderPending' => 'Поставщик продолжает обработку. Прогресс сохранён. Продолжите позже для запроса результата без повторной отправки аудио.',
			'talkRecord.aiProviderCancel' => 'Остановить транскрипцию',
			'talkRecord.aiProviderCancelNotice' => 'Отзывает доступ IMBoy к источнику и операциям. Остановка у поставщика или возврат оплаты не гарантируются.',
			'talkRecord.aiProviderResubmit' => 'Отправить аудио повторно',
			'talkRecord.aiProviderResubmitNotice' => 'Создаёт новую транскрипцию; возможна повторная оплата. Исходный запрос остаётся. Отправить повторно и согласиться на обработку?',
			'talkRecord.aiProviderCancelled' => 'Транскрипция остановлена. Аудио сохранено.',
			'talkRecord.aiProviderResumePreparation' => 'Продолжить подготовку',
			'talkRecord.aiProviderResumeNotice' => 'Исходная задача ещё не отправлена поставщику. Повторно подготовьте источник аудио с текущими правами и согласием.',
			'talkRecord.actionDelete' => 'Удалить запись',
			'talkRecord.actionExport' => 'Экспорт текста',
			'talkRecord.actionPendingIntegration' => 'Действие появится в следующих версиях (шаринг/экспорт/удаление откроются после интеграции модулей); в текущей сборке это только входная точка.',
			'talkRecord.actionShare' => 'Управление доступом',
			'talkRecord.aiAsrOptionalNotice' => 'AI-транскрипция — опциональная функция. Сейчас доступен настроенный MiniMax. Для записи звука AI-ключ не нужен.',
			'talkRecord.aiAsrProvider' => 'Сервис транскрипции',
			'talkRecord.aiProcessSummarize' => 'Сводка на этом устройстве / продолжить',
			'talkRecord.aiProcessTranscribe' => 'Транскрипция на этом устройстве / продолжить',
			'talkRecord.aiProcessingBalance' => 'Недостаточно средств у поставщика. Прогресс сохранён, обработка остановлена. Автоповтор не выполняется.',
			'talkRecord.aiProcessingComplete' => 'Результат обработки отправлен. Проверьте исходный текст и черновик сводки.',
			'talkRecord.aiProcessingConsent' => 'Приложение отправляет запросы и проверяет статус только на переднем плане. После приёмки поставщиком обработка и тарификация могут продолжаться после выхода из приложения. На каждом шаге заново проверяются права и текущее согласие. Если есть ID задачи поставщика — только запрос статуса; без ID и при неизвестном результате обработка останавливается без автоповтора. Локальные подсказки не гарантируют лимит расходов аккаунта.',
			'talkRecord.aiProcessingKeyInvalid' => 'Поставщик отклонил ключ. Проверьте настройки устройства в разделе Настройки → AI-сервисы; остановлено, автоповтора не будет.',
			'talkRecord.aiProcessingRunning' => 'Обработка на этом устройстве. Не закрывайте эту страницу.',
			'talkRecord.aiProcessingStopped' => 'Обработка остановлена, аудиозапись сохранена. Проверьте ключ, права, настройки и входные данные устройства; если данные уже отправлены, но результат не подтверждён, повторных вызовов не будет.',
			'talkRecord.aiProcessingUnknown' => 'Результат поставщика неизвестен, списание могло произойти. Отправка остановлена; требуется ручная проверка расходов и исходного запуска, автоматический повтор невозможен.',
			'talkRecord.aiUnknownRecoveryConfirm' => 'Проверено, допускаю возможное повторное списание',
			'talkRecord.aiUnknownRecoveryIntents' => 'Номер блока / номер неизвестного запроса',
			'talkRecord.aiUnknownRecoveryNotice' => 'Результаты и расходы по старым запросам ниже проверить нельзя, списание могло произойти. После подтверждения для той же задачи будет создан новый запуск и повторно запрошены только неподтверждённые блоки — возможно повторное списание. Прежние неизвестные факты и результаты сохраняются. Отмена не отправляет запрос восстановления.',
			'talkRecord.aiUnknownRecoveryRun' => 'Исходный запуск',
			'talkRecord.aiUnknownRecoveryTitle' => 'Проверить неизвестные запуски и повторить запрос',
			'talkRecord.barControlsUnavailable' => 'Управление записью предоставляет модуль записи; в текущей сборке это заглушка',
			'talkRecord.barExpandHint' => 'Посмотреть статус записи',
			'talkRecord.barInterrupted' => 'Запись прервана · возобновление вручную',
			'talkRecord.barOriginOrgFallback' => 'Пространство организации',
			'talkRecord.barOriginPersonal' => 'Личное пространство',
			'talkRecord.barOriginPrefix' => 'Из',
			'talkRecord.barPaused' => 'Пауза, время записи не идёт',
			'talkRecord.barRecording' => 'Идёт запись · сегменты сохраняются локально',
			'talkRecord.changeConfirmAction' => 'Подтвердить изменение',
			'talkRecord.changeConfirmClearParticipants' => 'Выбор участников, неприменимый в новом месте, будет очищен',
			'talkRecord.changeConfirmKeepTitle' => 'Заполненные заголовок и заметки сохранятся',
			'talkRecord.changeConfirmRecheck' => 'Способ обработки будет перепроверен по возможностям нового места',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => 'Будет сохранено в: ${name}',
			'talkRecord.changeConfirmTitle' => 'Изменить место хранения',
			'talkRecord.cleanupBlockedHoldBody' => 'Запись удалена, вложения защищены юридическим удержанием (Hold); очистка продолжится после снятия Hold.',
			'talkRecord.cleanupBlockedHoldTitle' => 'Защищено Hold',
			'talkRecord.cleanupBlockedRetentionBody' => 'Запись удалена, вложения защищены правилами хранения; очистка продолжится после окончания срока хранения.',
			'talkRecord.cleanupBlockedRetentionTitle' => 'Срок хранения не истёк',
			'talkRecord.cleanupCompleteBody' => 'Запись и вложения полностью очищены.',
			'talkRecord.cleanupCompleteTitle' => 'Очистка завершена',
			'talkRecord.cleanupFailedBody' => 'Очистка вложений не завершена. Обновите страницу и проверьте статус; при выполнении условий можно повторить очистку.',
			'talkRecord.cleanupFailedTitle' => 'Ошибка очистки',
			'talkRecord.cleanupNoneBody' => 'Запись ещё не попала в процесс очистки.',
			'talkRecord.cleanupNoneTitle' => 'Очистка не запущена',
			'talkRecord.cleanupPendingBody' => 'Отправлено в очередь очистки; попадание в очередь не означает удаления байтов вложений.',
			'talkRecord.cleanupPendingTitle' => 'Идёт очистка',
			'talkRecord.cleanupProcessorUnconfirmed' => 'Задача обработки ещё останавливается или проверяется; очистка временных аудиокопий не подтверждена. Обновите страницу для статуса.',
			'talkRecord.cleanupRetainedBody' => 'Часть вложений всё ещё используется другими законными бизнес-ссылками и физически не удаляется.',
			'talkRecord.cleanupRetainedTitle' => 'Вложения используются другими функциями',
			'talkRecord.cleanupRetryAccepted' => 'Повтор отправлен, читаем свежий статус очистки; попадание в очередь не означает удаления.',
			'talkRecord.cleanupRetryAction' => 'Повторить очистку',
			'talkRecord.cleanupRetryFailedBody' => 'Не удалось повторить очистку. Попробуйте позже ещё раз.',
			'talkRecord.cleanupRetryPartial' => 'Повтор выполняется только для вложений с исчерпанными попытками и разрешённых к очистке; защищённые вложения сохраняются.',
			'talkRecord.cleanupRetryProtected' => 'Вложения защищены удержанием, хранением или другими действующими ссылками — принудительная очистка невозможна.',
			'talkRecord.cleanupRetryReconcile' => 'Сверить тот же запрос повтора',
			'talkRecord.cleanupRetryRefreshFailed' => 'Не удалось получить свежий статус. Обновите и сверьте.',
			'talkRecord.cleanupRetryUnavailable' => 'Пока нельзя подтвердить права на повтор очистки. Обновите статус.',
			'talkRecord.cleanupRetryUnknown' => 'Результат отправки не подтверждён. Сначала обновите и сверьте; повторная отправка переиспользует тот же запрос.',
			'talkRecord.cleanupRetryWaiting' => 'Условия повтора пока не достигнуты. После истечения возможности загрузки или других ссылок обновите статус.',
			'talkRecord.cleanupRetrying' => 'Повтор…',
			'talkRecord.cleanupUnknownBody' => 'Не удалось получить статус очистки. Можно обновить и повторить.',
			'talkRecord.cleanupUnknownTitle' => 'Статус очистки неизвестен',
			'talkRecord.cleanupWriteOutcomeUnknown' => 'Результат записи вложений не подтверждён, очистка не завершена. Состояние защиты сохраняется, проверку выполняет эксплуатация; прогресс можно увидеть после обновления.',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => 'Выбрано: ${count}',
			'talkRecord.collabParticipantsEmpty' => 'Участники не выбраны',
			'talkRecord.collabParticipantsLabel' => 'Участники',
			'talkRecord.collabParticipantsUnavailable' => 'Каталог участников ещё не подключён; можно создать запись и потом выдать доступ.',
			'talkRecord.collabSectionSubtitle' => 'Необязательно, действует только для записей организации',
			'talkRecord.collabSectionTitle' => 'Совместная работа',
			'talkRecord.confirmProcessingUpload' => 'Согласиться и загрузить',
			'talkRecord.contextOrgFallback' => 'Текущая организация',
			'talkRecord.contextPersonal' => 'Личное пространство',
			'talkRecord.contextSectionTitle' => 'Текущее пространство',
			'talkRecord.createRecord' => 'Создать запись',
			'talkRecord.deleteBackToList' => 'К списку',
			'talkRecord.deleteCleanupSectionTitle' => 'Статус очистки вложений',
			'talkRecord.deleteConfirmAction' => 'Удалить',
			'talkRecord.deleteConfirmBodyPoint1' => 'После удаления текст и сводка записи больше не показываются.',
			'talkRecord.deleteConfirmBodyPoint2' => 'Удаление сначала отзывает доступ у всех; экспортированные или сохранённые копии вернуть нельзя.',
			'talkRecord.deleteConfirmBodyPoint3' => 'Вложения очищаются по правилам хранения и ссылкам; отправка в очистку не означает немедленного удаления байтов.',
			'talkRecord.deleteConfirmDialogContent' => 'После удаления текст больше не показывается; экспортированные или сохранённые копии вернуть нельзя.',
			'talkRecord.deleteConfirmTitle' => 'Удалить эту запись?',
			'talkRecord.deleteConflictHint' => 'Запись обновлена другим пользователем. Обновите и повторите.',
			'talkRecord.deleteDeleting' => 'Удаление…',
			'talkRecord.deleteFailedBody' => 'Не удалось удалить. Попробуйте позже.',
			'talkRecord.deleteOnlyOwner' => 'Удалить запись может только её создатель.',
			'talkRecord.deleteRefreshStatus' => 'Обновить статус очистки',
			'talkRecord.deleteStatusFixtureHint' => 'Стадия компонента: статус очистки — пример fixture, реальный прогресс появится после интеграции.',
			'talkRecord.deleteStatusNoContentHint' => 'Содержимое записи больше не показывается.',
			'talkRecord.deleteStatusTitle' => 'Запись удалена',
			'talkRecord.deleteTitle' => 'Удалить запись',
			'talkRecord.detailNoSpeechBody' => 'Аудиозапись сохранена. В этой записи не оказалось речи, пригодной для транскрипции.',
			'talkRecord.detailNoSpeechTitle' => 'Речь для транскрипции не обнаружена',
			'talkRecord.detailRecordOnlyBody' => 'Транскрипция не запрашивалась, исходного текста и сводки пока нет; аудиозапись можно прослушать, после встречи можно заказать транскрипцию.',
			'talkRecord.detailRecordOnlyTitle' => 'В этой записи сохранено только аудио',
			'talkRecord.detailTranscribeFailedBodyEditor' => 'Транскрипция не удалась, аудиозапись доступна для прослушивания. Можно повторить транскрипцию.',
			'talkRecord.detailTranscribeFailedBodyViewer' => 'Транскрипция не удалась, аудиозапись доступна для прослушивания. Попросите создателя повторить.',
			'talkRecord.detailTranscribeFailedTitle' => 'Ошибка транскрипции',
			'talkRecord.detailTranscribeRetry' => 'Повторить транскрипцию',
			'talkRecord.detailTranscribingBody' => 'Исходный текст появится здесь после генерации; во время обработки время завершения не показывается.',
			'talkRecord.detailTranscribingTitle' => 'Идёт транскрипция',
			'talkRecord.durationLabel' => 'Длительность',
			'talkRecord.emptyNeverCreatedSubtitle' => 'После живого разговора сохраняйте аудио и транскрипцию здесь',
			'talkRecord.emptyNeverCreatedTitle' => 'Записей встреч пока нет',
			'talkRecord.emptyNoMatchSubtitle' => 'При текущем фильтре или запросе результатов нет; попробуйте изменить условия',
			'talkRecord.emptyNoMatchTitle' => 'Нет подходящих записей',
			'talkRecord.entrySubtitleOrg' => 'Командные записи встреч и очных переговоров',
			'talkRecord.entrySubtitlePersonal' => 'Аудио и транскрипция очных разговоров',
			'talkRecord.entryTitle' => 'Записи встреч',
			'talkRecord.exportBlockedInstancePolicy' => 'В текущем инстансе экспорт выключен — экспортировать нельзя.',
			'talkRecord.exportBlockedNoGrant' => 'Вашей роли не выдано право экспорта; нужна выдача создателем или разрешение политики.',
			'talkRecord.exportBlockedOrgPolicy' => 'Экспорт отключён политикой организации — экспортировать нельзя.',
			'talkRecord.exportBlockedUnknown' => 'Не удалось подтвердить текущую политику экспорта — экспортировать нельзя.',
			'talkRecord.exportCapabilitySectionTitle' => 'Возможности экспорта',
			'talkRecord.exportConflictHint' => 'Запись обновлена другим пользователем. Обновите и повторите.',
			'talkRecord.exportDownload' => 'Сохранить файл экспорта',
			'talkRecord.exportDownloadCancelled' => 'Сохранение отменено, можно повторить.',
			'talkRecord.exportDownloadFailed' => 'Не удалось скачать или сохранить, можно повторить',
			'talkRecord.exportDownloadReady' => 'Файл сохранён; это независимая копия — отзыв права её не удалит.',
			'talkRecord.exportDownloading' => 'Скачивание и подготовка сохранения…',
			'talkRecord.exportExpiredBody' => 'Ссылка на скачивание истекла, сгенерируйте экспорт заново.',
			'talkRecord.exportExpiredTitle' => 'Экспорт истёк',
			'talkRecord.exportExpiresAt' => ({required Object date}) => 'Действует до ${date}',
			'talkRecord.exportFailedBody' => 'Не удалось сгенерировать экспорт, можно повторить.',
			'talkRecord.exportFixtureHint' => 'Стадия компонента: ссылка на скачивание — пример fixture, реальный файл не создаётся.',
			'talkRecord.exportFormatHint' => 'Экспорт содержит только текст; аудио и сведения о неавторизованных участниках не входят.',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => 'Формат экспорта',
			'talkRecord.exportFormatTxt' => 'Текст .txt',
			'talkRecord.exportGenerate' => 'Сгенерировать экспорт',
			'talkRecord.exportGenerating' => 'Генерация…',
			'talkRecord.exportIndependentCopyAck' => 'Я понимаю: независимую копию экспорта вернуть нельзя',
			'talkRecord.exportIndependentCopyBody' => 'Экспорт создаёт независимую копию; после генерации вернуть её удалением записи или отзывом прав нельзя.',
			'talkRecord.exportIndependentCopyTitle' => 'Об независимой копии',
			'talkRecord.exportQueuedBody' => 'Запрос на генерацию отправлен; попадание в очередь не означает готовности, позже обновите статус.',
			'talkRecord.exportQueuedTitle' => 'Экспорт в очереди',
			'talkRecord.exportReadyBody' => 'Файл экспорта доступен для скачивания; ссылка действует недолго, после истечения нужна регенерация.',
			'talkRecord.exportReadyTitle' => 'Экспорт готов',
			'talkRecord.exportRefreshState' => 'Обновить статус',
			'talkRecord.exportRegenerate' => 'Сгенерировать заново',
			'talkRecord.exportRemaining' => ({required Object minutes}) => 'Осталось около ${minutes} мин',
			'talkRecord.exportTitle' => 'Экспорт текста',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => 'Заголовок',
			'talkRecord.fieldTitlePlaceholder' => 'Необязательно, поможет найти позже',
			'talkRecord.filterAll' => 'Все',
			'talkRecord.filterOwned' => 'Мои',
			'talkRecord.filterShared' => 'Доступные мне',
			'talkRecord.grantEditCandidateEmpty' => 'Нет кандидатов для выдачи доступа',
			'talkRecord.grantEditCandidateSearchHint' => 'Поиск по имени или аккаунту',
			'talkRecord.grantEditCandidateSection' => 'Выберите, кому выдать доступ',
			'talkRecord.grantEditCandidatesUnavailable' => 'Каталог кандидатов временно недоступен, попробуйте позже.',
			'talkRecord.grantEditConflict' => 'Доступ обновлён другим пользователем; вернитесь, обновите список и повторите — ваши настройки сохранены.',
			'talkRecord.grantEditExpiresHint' => 'Необязательно; после срока доступ у получателя отзовётся автоматически.',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => 'Истекает ${date}',
			'talkRecord.grantEditExpiresSectionTitle' => 'Срок действия',
			'talkRecord.grantEditExportBlockedOrg' => 'Экспорт отключён политикой организации, включить его в доступе нельзя.',
			'talkRecord.grantEditExportBlockedUnknown' => 'Не удалось подтвердить политику экспорта, включить экспорт нельзя.',
			'talkRecord.grantEditExportSectionTitle' => 'Разрешить экспорт',
			'talkRecord.grantEditGranteeLabel' => 'Получатель доступа',
			'talkRecord.grantEditRoleEditorHint' => 'Может вычитывать текст и спикеров, редактировать общие заметки; управлять доступом или удалять — нет.',
			'talkRecord.grantEditRoleSectionTitle' => 'Роль',
			'talkRecord.grantEditRoleViewerHint' => 'Может смотреть запись и слушать аудио, изменять содержимое — нет.',
			'talkRecord.grantEditSave' => 'Сохранить права',
			'talkRecord.grantEditSaveFailed' => 'Не удалось сохранить, попробуйте позже; ваши настройки сохранены.',
			'talkRecord.grantEditSaving' => 'Обработка…',
			'talkRecord.grantEditTitle' => 'Права доступа',
			'talkRecord.grantEditTitleNew' => 'Выдать доступ',
			'talkRecord.invalidBack' => 'Назад',
			'talkRecord.invalidBody' => 'Содержимое сейчас недоступно для просмотра: его не существует либо у вас нет права.',
			'talkRecord.invalidTitle' => 'Временно недоступно',
			'talkRecord.keepRecordingLocal' => 'Пока не обрабатывать, оставить на устройстве',
			'talkRecord.listTitle' => 'Записи встреч',
			'talkRecord.loadFailedAction' => 'Повторить',
			'talkRecord.loadFailedTitle' => 'Не удалось загрузить запись',
			'talkRecord.localDraftBadge' => 'Локальный черновик',
			'talkRecord.markDefaultText' => 'Важное вручную',
			'talkRecord.markPillPrefix' => 'Важно',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => 'Максимум ${minutes} мин на одну запись',
			'talkRecord.micDeniedMessage' => 'Для записи очных разговоров нужен микрофон. Сейчас разрешение отклонено — повторите попытку или включите его в системных настройках.',
			'talkRecord.micDeniedTitle' => 'Нужно разрешение на микрофон',
			'talkRecord.micOpenSettings' => 'Открыть настройки',
			'talkRecord.micRetry' => 'Повторить',
			'talkRecord.microphoneStopUnconfirmed' => 'Остановка записи не подтверждена — повторите остановку; если снова не выйдет, закройте приложение и проверьте системный индикатор микрофона.',
			'talkRecord.moreActionsCancel' => 'Отмена',
			'talkRecord.moreActionsTitle' => 'Ещё действия',
			'talkRecord.notesCancel' => 'Отмена',
			'talkRecord.notesConflictHint' => 'Заметки обновлены другим пользователем. Обновите и повторите; ваш ввод сохранён.',
			'talkRecord.notesEditAction' => 'Редактировать',
			'talkRecord.notesEmpty' => 'Дополнительных заметок пока нет',
			'talkRecord.notesFailedHint' => 'Не удалось сохранить, попробуйте позже; ваш ввод сохранён.',
			'talkRecord.notesPlaceholder' => 'Итоги встречи, контекст и другое',
			'talkRecord.notesReadonlyHint' => 'Общие с записью, сейчас только чтение.',
			'talkRecord.notesSave' => 'Сохранить заметки',
			'talkRecord.notesSavedHint' => 'Заметки сохранены',
			'talkRecord.notesSharedHint' => 'Общие с записью; видны всем, кто может смотреть запись.',
			'talkRecord.notesTitle' => 'Общие заметки',
			'talkRecord.noticeCheckbox' => 'Я уведомил участников о записи и порядке её обработки',
			'talkRecord.noticeHint' => 'Перед началом записи подтвердите, что участников уведомили',
			'talkRecord.notificationRequiredMessage' => 'Чтобы фоновая запись оставалась заметной, разрешите уведомления приложения и включите канал уведомлений записи в системных настройках. Затем вернитесь и повторите; запись ещё не начата.',
			'talkRecord.notificationRequiredTitle' => 'Включить уведомления записи',
			'talkRecord.openNotificationSettings' => 'Открыть настройки уведомлений',
			'talkRecord.participantsAddGuest' => 'Добавить гостя',
			'talkRecord.participantsConflict' => 'Список обновлён и перезагружен. Проверьте и отредактируйте заново.',
			'talkRecord.participantsGuestLabel' => 'Имя или метка гостя',
			'talkRecord.participantsInfoHint' => 'Участники фиксируют фактическое присутствие: запись автоматически не публикуется, а спикеры не считаются подтверждёнными.',
			'talkRecord.participantsInvalid' => 'Выберите до 100 человек; метки гостей — 1–120 знаков без повторов. Права участников могли измениться, проверьте список.',
			'talkRecord.participantsNoResults' => 'Подходящих контактов или коллег нет; попробуйте поиск.',
			'talkRecord.participantsRemove' => 'Удалить участника',
			'talkRecord.participantsSaveFailed' => 'Результат сохранения не подтверждён, выбор сохранён; повторите или обновите.',
			'talkRecord.playbackPauseLabel' => 'Пауза',
			'talkRecord.playbackPlayLabel' => 'Воспроизведение',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => 'Позиция ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => 'Сессия воспроизведения недоступна, можно повторить',
			'talkRecord.playbackUnavailable' => 'Нет права воспроизведения',
			'talkRecord.prepareTitle' => 'Новая запись встречи',
			'talkRecord.processingReasonLoadFailed' => 'Не удалось получить возможности обработки — на этот раз только аудиозапись.',
			'talkRecord.processingReasonQuota' => 'Квота транскрипции временно недоступна — сохранено только аудио; на запись это не влияет.',
			'talkRecord.processingReasonUnavailable' => 'В текущем инстансе сервис транскрипции не настроен — сохранено только аудио.',
			'talkRecord.processingRecordOnly' => 'Только аудио',
			'talkRecord.processingRecordOnlyHint' => 'Сохраняется только аудио, прослушивание доступно всегда; после встречи можно заказать транскрипцию.',
			'talkRecord.processingRecoveryHint' => 'Уведомление об обработке или настройки обработчика обновлены. После подтверждения загрузка и выбранный способ обработки выполнятся по текущей версии ниже; прежнее согласие на момент записи не меняется.',
			'talkRecord.processingRecoveryTitle' => 'Подтвердить обработку записи',
			'talkRecord.processingRecoveryUnavailable' => 'Обработчик недоступен. Аудиозапись останется на устройстве, после восстановления можно загрузить снова.',
			'talkRecord.processingSectionTitle' => 'Способ обработки',
			'talkRecord.processingSummarize' => 'Транскрипция и сводка',
			'talkRecord.processingTranscribe' => 'Транскрипция текста',
			'talkRecord.recordingUnavailableMessage' => 'Проверьте незавершённые записи, разрешение на микрофон и место в хранилище. Черновики и сегменты сохранены.',
			'talkRecord.recordingUnavailableTitle' => 'Пока не удаётся начать запись',
			'talkRecord.resultBack' => 'Назад',
			'talkRecord.retentionPolicyLabel' => 'Срок хранения',
			'talkRecord.retryRecordingUpload' => 'Повторить загрузку',
			'talkRecord.returnToPlayback' => 'Вернуться к позиции воспроизведения',
			'talkRecord.roleEditor' => 'Редактор',
			'talkRecord.roleEditorHint' => 'Вы можете вычитывать текст и спикеров, редактировать общие заметки; доступом и удалением управляет создатель.',
			'talkRecord.roleOwner' => 'Создатель',
			'talkRecord.roleViewer' => 'Читатель',
			'talkRecord.saveLocationEmpty' => 'Нет доступных мест хранения',
			'talkRecord.saveLocationOrgSection' => 'Доступные организации',
			'talkRecord.saveLocationPersonalSection' => 'Личное',
			'talkRecord.saveLocationTitle' => 'Место хранения',
			'talkRecord.saveLocationWorkspaceOptional' => 'Без рабочего пространства',
			'talkRecord.saveToChangeAction' => 'Изменить',
			'talkRecord.saveToSectionTitle' => 'Сохранить в',
			'talkRecord.searchHint' => 'Поиск по записям встреч',
			'talkRecord.segmentAdoptServer' => 'Взять серверную версию',
			'talkRecord.segmentConflictBody' => 'Ваш ввод сохранён; сравните с серверной версией и отправьте заново — при сохранении приоритет у вашего ввода.',
			'talkRecord.segmentConflictTitle' => 'Конфликт версий: текст изменён другим пользователем',
			'talkRecord.segmentEditLabel' => 'Вычитка текста',
			'talkRecord.segmentEditPlaceholder' => 'Правка текста транскрипции',
			'talkRecord.segmentEditTitle' => 'Вычитка фрагмента',
			'talkRecord.segmentHumanEditedPill' => 'Правка вручную',
			'talkRecord.segmentListenLabel' => ({required Object time}) => 'Прослушать ${time}',
			'talkRecord.segmentOriginalLabel' => 'Оригинал',
			'talkRecord.segmentResubmit' => 'Отправить заново',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => 'Высказывание ${speaker} в ${time}',
			'talkRecord.segmentSave' => 'Сохранить вычитку',
			'talkRecord.segmentSaveFailed' => 'Не удалось сохранить, попробуйте позже; ввод сохранён.',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => 'Отметка ${time}',
			'talkRecord.shareAddEntryOrg' => 'Добавить коллегу',
			'talkRecord.shareAddEntryPersonal' => 'Добавить контакт',
			'talkRecord.shareAddHintOrg' => 'Можно дать доступ коллегам организации с подходящими правами пространства',
			'talkRecord.shareAddHintPersonal' => 'Можно дать доступ существующим контактам',
			'talkRecord.shareAllowExportPill' => 'Экспорт разрешён',
			'talkRecord.shareCardSendCancelled' => 'Отправка отменена, новая карточка не создана.',
			'talkRecord.shareCardSendFailed' => 'Не удалось отправить, можно повторить',
			'talkRecord.shareCardSendPending' => 'Карточка в очереди отправки, подтверждения сервера пока нет; проверьте в чате — повтор не создаст дубликат сообщения.',
			'talkRecord.shareCardSenderUnavailable' => 'Не удаётся открыть выбор чата; вернитесь и повторите.',
			'talkRecord.shareCardSending' => 'Обработка…',
			'talkRecord.shareCardSent' => 'Карточка отправлена (пример)',
			'talkRecord.shareConflictHint' => 'Доступ обновлён другим пользователем. Обновите и повторите.',
			'talkRecord.shareEditorCannotManageAcl' => 'Редактор не управляет доступом и не удаляет запись; для изменений обратитесь к создателю.',
			'talkRecord.shareEmptyBody' => 'По умолчанию запись видна только вам; после явной выдачи доступа получатель сможет смотреть и слушать.',
			'talkRecord.shareEmptyTitle' => 'Доступ ещё никому не выдан',
			'talkRecord.shareExpiresPill' => ({required Object date}) => 'Действует до ${date}',
			'talkRecord.shareGrantEditAction' => 'Редактировать',
			'talkRecord.shareGrantRevokeAction' => 'Отозвать',
			'talkRecord.shareGrantRoleEditor' => 'Вычитка и правка',
			'talkRecord.shareGrantRoleViewer' => 'Просмотр и прослушивание',
			'talkRecord.shareManageTitle' => 'Управление доступом',
			'talkRecord.shareMyPermissionNone' => 'У вас нет данных о доступе к этой записи; им управляет создатель.',
			'talkRecord.shareMyPermissionReadonly' => 'Вы можете смотреть и слушать запись; доступом управляет создатель.',
			'talkRecord.shareMyPermissionTitle' => 'Мои права',
			'talkRecord.shareOwnerRowHint' => 'Создатель всегда может просматривать запись и управлять доступом',
			'talkRecord.shareOwnerRowLabel' => 'Я · создатель',
			'talkRecord.shareRevokeConfirmAction' => 'Отозвать',
			'talkRecord.shareRevokeConfirmBody' => 'Доступ к исходной записи пропадёт. Экспортированные или сохранённые копии вернуть нельзя.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => 'Отозвать доступ у ${name}?',
			'talkRecord.shareRevokeFailedBody' => 'Не удалось отозвать, попробуйте позже.',
			'talkRecord.shareRevokeFailedTitle' => 'Отзыв не выполнен',
			'talkRecord.shareRosterSectionTitle' => 'Кто может смотреть',
			'talkRecord.shareSaveFeedback' => 'Права сохранены',
			'talkRecord.shareSendCard' => 'Отправить карточку',
			'talkRecord.shareSendCardHint' => 'Создаёт карточку записи встречи для коллеги; открывший увидит её по своим правам.',
			'talkRecord.shareSendNeedsGrant' => 'Сначала выдайте доступ, затем отправляйте карточку.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => 'Текущая видимость записи: ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => 'Только я',
			'talkRecord.shareVisibilitySectionTitle' => 'Текущая видимость',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => 'Доступ выдан ${count} чел.',
			'talkRecord.speakerAnonymousPill' => 'Аноним',
			'talkRecord.speakerAudition' => 'Прослушать фрагмент',
			'talkRecord.speakerClaimConflict' => 'Спикер уже закреплён за другим пользователем; создателю нужно исправить вручную.',
			'talkRecord.speakerClaimSelf' => 'Это я',
			'talkRecord.speakerDirectoryUnavailable' => 'Каталог участников не подключён, коллегу пока выбрать нельзя; задайте отображаемое имя.',
			'talkRecord.speakerManualPill' => 'Метка вручную',
			'talkRecord.speakerMarkColleague' => 'Отметить коллегу',
			'talkRecord.speakerSelfClaimPill' => 'Закреплено за собой',
			'talkRecord.speakerSetName' => 'Задать имя',
			'talkRecord.speakerSetNameConfirm' => 'Сохранить',
			'talkRecord.speakerSetNameTitle' => 'Задать отображаемое имя',
			'talkRecord.speakerSourceHint' => 'Эта подпись — ручная метка или само-закрепление, а не удостоверение личности.',
			'talkRecord.speakerUnknown' => 'Неизвестный спикер',
			'talkRecord.speakersEntry' => 'Вычитка спикеров',
			'talkRecord.speakersScopeHint' => 'Настройки спикеров действуют только для этой записи; ручная метка не равна удостоверению личности и голосовой профиль не создаёт.',
			'talkRecord.speakersTitle' => 'Вычитка спикеров',
			'talkRecord.startRecording' => 'Начать запись',
			'talkRecord.statusAssembling' => 'Сборка аудио',
			'talkRecord.statusNoSpeech' => 'Речь для транскрипции не обнаружена',
			'talkRecord.statusRecordOnly' => 'Только аудио',
			'talkRecord.statusRecording' => 'Идёт запись',
			'talkRecord.statusTranscribeFailed' => 'Ошибка транскрипции, аудио доступно',
			'talkRecord.statusTranscribeQueued' => 'Транскрипция в очереди',
			'talkRecord.statusTranscribeReady' => 'Транскрибировано',
			'talkRecord.statusTranscribeRunning' => 'Идёт транскрипция',
			'talkRecord.statusUploadFailed' => 'Ошибка загрузки, можно повторить',
			'talkRecord.statusUploading' => 'Загрузка',
			'talkRecord.statusVerifying' => 'Проверка загрузки',
			'talkRecord.summaryActionsTitle' => 'Черновик задач',
			'talkRecord.summaryAssigneeUnset' => 'Ответственный не назначен',
			'talkRecord.summaryDecisionsTitle' => 'Ключевые решения',
			'talkRecord.summaryDraftBadge' => 'AI-сводка (черновик) · проверьте перед использованием',
			'talkRecord.summaryFailed' => 'Не удалось сгенерировать сводку, попробуйте позже.',
			'talkRecord.summaryJumpToSource' => 'Перейти к источнику',
			'talkRecord.summaryNoSource' => 'Исходного текста ещё нет, сводку создать нельзя.',
			'talkRecord.summaryNotGenerated' => 'Текст сгенерирован, сводка ещё не запрошена.',
			'talkRecord.summaryQueued' => 'Сводка в очереди, появится после генерации.',
			'talkRecord.summaryRunning' => 'Сводка составляется, появится после готовности.',
			'talkRecord.summarySectionTitle' => 'Сводка',
			'talkRecord.summaryStaleBanner' => 'Текст или подписи обновлены — сводка может устареть',
			'talkRecord.summaryUnavailable' => 'В текущем инстансе сервис сводок не настроен.',
			'talkRecord.tabSummary' => 'Сводка',
			'talkRecord.tabTranscript' => 'Текст',
			'talkRecord.transcriptEmpty' => 'Фрагментов текста пока нет',
			'talkRecord.transcriptHitCount' => ({required Object count}) => 'Совпадений: ${count}; нажмите отметку, чтобы перейти к аудио',
			'talkRecord.transcriptNoHit' => 'Совпадений нет',
			'talkRecord.transcriptSearchHint' => 'Поиск по тексту',
			'talkRecord.transferBackToDetail' => 'Вернуться к детали',
			'talkRecord.transferCandidateEmpty' => 'Подходящих коллег-кандидатов нет',
			'talkRecord.transferCandidateHint' => 'Кандидаты — коллеги организации с подходящими правами пространства; итоговое решение за сервером.',
			'talkRecord.transferCandidateSectionTitle' => 'Выбрать нового ответственного',
			'talkRecord.transferConfirmAction' => 'Передать',
			'talkRecord.transferConfirmKeepOff' => 'После передачи право просмотра не сохранится и управлять записью вы не сможете.',
			'talkRecord.transferConfirmKeepOn' => 'После передачи право просмотра сохранится, но управлять будет новый ответственный.',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => 'Ответственность будет передана: ${name}',
			'talkRecord.transferConfirmTitle' => 'Передать ответственность?',
			'talkRecord.transferConflictHint' => 'Запись обновлена другим пользователем. Обновите и повторите.',
			'talkRecord.transferCreatedByHint' => 'Запись создателя не меняется; действие не зависит от прав доступа.',
			'talkRecord.transferFailedBody' => 'Не удалось передать, попробуйте позже.',
			'talkRecord.transferKeepDefaultHint' => 'По умолчанию доступ не сохраняется: после передачи запись будет недоступна.',
			'talkRecord.transferKeepOnHint' => 'С сохранением вы сможете смотреть и слушать, но доступом и удалением управляет новый ответственный.',
			'talkRecord.transferKeepSectionTitle' => 'Доступ прежнего ответственного',
			'talkRecord.transferKeepViewer' => 'Сохранить моё право просмотра',
			'talkRecord.transferOnlyOwner' => 'Передать ответственность может только текущий ответственный.',
			'talkRecord.transferPersonalUnsupported' => 'Для личных записей передача ответственности пока не поддерживается.',
			'talkRecord.transferScopeHint' => 'Передача меняет только ответственного; принадлежность записи (организация и пространство) не меняется.',
			'talkRecord.transferSubmit' => 'Передать ответственность',
			'talkRecord.transferSubmitting' => 'Передача…',
			'talkRecord.transferSuccessKeptAccess' => 'Право просмотра сохранено; доступом управляет новый ответственный.',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => 'Новый ответственный: ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => 'Принадлежность записи не изменилась (организация и пространство прежние).',
			'talkRecord.transferSuccessTitle' => 'Ответственность передана',
			'talkRecord.transferTitle' => 'Передача ответственности',
			'talkRecord.untitledRecord' => 'Запись без названия',
			'talkRecord.uploadNoticeHint' => 'Подтвердите текущее уведомление о записи. Подтверждение действует на эту загрузку; прежнее согласие на момент старта записи не переписывается, место хранения не меняется.',
			'talkRecord.uploadNoticeTitle' => 'Подтверждение перед загрузкой',
			'talkRecord.uploadRecording' => 'Загрузить аудиозапись',
			'talkRecord.visibilityOwnerOnly' => 'Только я',
			'talkRecord.visibilityShared' => 'Доступ выдан',
			'welcome.step1Title' => 'Общайтесь свободно',
			'welcome.step1Desc' => 'Бесшовное общение В любое время, в любом месте',
			'welcome.step2Title' => 'Безопасно и приватно',
			'welcome.step2Desc' => 'Сквозное шифрование Ваши личные моменты остаются только вашими',
			'welcome.step3Title' => 'Готовы начать?',
			'welcome.step3Desc' => 'Присоединяйтесь к сообществу Начните общение!',
			'welcome.next' => 'Далее',
			'welcome.getStarted' => 'Начать',
			'welcome.skip' => 'Пропустить',
			'workspace.navOverview' => 'Обзор',
			'workspace.navProjects' => 'Проекты',
			'workspace.navChannels' => 'Каналы',
			'workspace.navGroups' => 'Группы',
			'workspace.pickerTitle' => 'Мои рабочие пространства',
			'workspace.switchWorkspace' => 'Сменить рабочее пространство',
			'workspace.pickerEmptyTitle' => 'Пока нет рабочих пространств',
			'workspace.pickerEmptySubtitle' => 'Создайте рабочее пространство и начните командную работу за 3 минуты (автоматически создаются канал Announcements и группа General)',
			'workspace.archivedBadge' => 'В архиве',
			'workspace.emptyNoWorkspace' => 'Сначала выберите или создайте рабочее пространство',
			'workspace.experienceModePersonal' => 'Личный',
			'workspace.switchToPersonal' => 'Переключиться на личный',
			'workspace.createTitle' => 'Создать рабочее пространство',
			'workspace.createDesc' => 'Одно действие — и всё готово: рабочее пространство, вы (как Owner — участник рабочего пространства), канал Announcements и группа General. Всё выполняется успешно или полностью откатывается.',
			'workspace.createNameLabel' => 'Название рабочего пространства',
			'workspace.createNameHint' => 'Например: группа редизайна сайта',
			'workspace.createNameRequired' => 'Название рабочего пространства не может быть пустым',
			'workspace.createSubmit' => 'Создать',
			'workspace.createEntry' => 'Создать рабочее пространство',
			'workspace.createSuccess' => 'Рабочее пространство создано',
			'workspace.createIdempotentHit' => 'Рабочее пространство с таким названием уже существует, переходим в него',
			'workspace.createTemplateTitle' => 'Будет инициализировано автоматически',
			'workspace.createTemplateChannel' => 'Канал Announcements (вы станете издателем и подписчиком канала)',
			'workspace.createTemplateGroup' => 'Группа General (вы станете участником группы)',
			'workspace.createTemplateOwner' => 'Вы станете Owner рабочего пространства (участник рабочего пространства)',
			'workspace.overviewTitle' => 'Обзор',
			'workspace.overviewResources' => 'Сводка ресурсов',
			'workspace.overviewPinnedContent' => 'Закреплённое в каналах',
			'workspace.overviewPinnedEmpty' => 'В каналах пока нет закреплённого контента; объявления групп здесь не собираются (они находятся в самих группах)',
			'workspace.overviewRecentFiles' => 'Последние файлы',
			'workspace.overviewRecentFilesEmpty' => 'Здесь появятся недавно загруженные файлы; вложения также можно посмотреть в каналах',
			'workspace.membersTitle' => 'Участники рабочего пространства',
			'workspace.membersCountLabel' => ({required Object count}) => 'Участников: ${count}',
			'workspace.membersEmpty' => 'Пока нет участников рабочего пространства',
			'workspace.membersEmptySubtitle' => 'Пригласите зарегистрированных пользователей стать участниками рабочего пространства (Owner / Member / Guest)',
			'workspace.membersViewAll' => 'Показать все',
			'workspace.projectsEmptyTitle' => 'Пока нет проектов',
			'workspace.projectsEmptySubtitle' => 'Проекты нужны для отслеживания чётких целей; такой же сценарий подходит и для сообществ из каналов и групп',
			'workspace.channelsEmptyTitle' => 'Пока нет каналов рабочего пространства',
			'workspace.channelsEmptySubtitle' => 'Каналы нужны для постоянных публикаций (объявления/материалы); для обсуждений есть группы',
			'workspace.channelTileSubtitle' => ({required Object count}) => 'Подписчиков: ${count}',
			'workspace.channelDetailTitle' => 'Канал',
			'workspace.groupsEmptyTitle' => 'Вы ещё не вступили ни в одну группу рабочего пространства',
			'workspace.groupsEmptySubtitle' => 'Группы — пространство обсуждений в реальном времени внутри рабочего пространства (единный вход к чатам)',
			'workspace.groupTileSubtitle' => ({required Object count}) => 'Участников группы: ${count}',
			'workspace.inviteTitle' => 'Пригласить участника рабочего пространства',
			'workspace.inviteDesc' => 'Приглашать можно только зарегистрированных пользователей; вступление в рабочее пространство не добавляет в группы автоматически и не оформляет подписку на каналы — можно одновременно вступить в группу General и отправить приглашение в канал Announcements',
			'workspace.inviteSearchHint' => 'Поиск по имени пользователя / ID',
			'workspace.inviteEntry' => 'Пригласить участника рабочего пространства',
			'workspace.inviteJoinGroupOption' => 'Также вступить в группу General (стать участником группы)',
			'workspace.inviteSubscribeChannelOption' => 'Также отправить приглашение в канал Announcements',
			'workspace.inviteOptionUnavailable' => 'Соответствующий ресурс не найден, опция недоступна',
			'workspace.inviteSubmit' => 'Отправить приглашение',
			'workspace.inviteResultsTitle' => 'Результаты (три независимых)',
			'workspace.inviteResultWorkspace' => 'Вступить в рабочее пространство (стать участником рабочего пространства)',
			'workspace.inviteResultGroup' => 'Вступить в группу General (стать участником группы)',
			'workspace.inviteResultChannel' => 'Отправить приглашение в канал Announcements (после принятия получатель станет подписчиком)',
			'workspace.resultIdle' => 'Не выполнено',
			'workspace.resultRunning' => 'Выполняется',
			'workspace.resultSuccess' => 'Успешно',
			'workspace.resultFailed' => 'Не удалось',
			'workspace.joinEntry' => 'Вступить в рабочее пространство',
			'workspace.joinByTeamCode' => 'Присоединиться к рабочему пространству по коду команды',
			'workspace.joinTitle' => 'Вступить в рабочее пространство',
			'workspace.joinDesc' => 'Введите командный код, чтобы вступить в рабочее пространство',
			'workspace.joinCodeLabel' => 'Командный код',
			'workspace.joinCodeHint' => '8 символов: заглавные буквы или цифры',
			'workspace.joinSubmit' => 'Вступить',
			'workspace.joinSuccess' => ({required Object name}) => 'Вы вступили в «${name}»',
			'workspace.joinAlreadyMember' => 'Вы уже состоите в этом рабочем пространстве',
			'workspace.joinInvalidCode' => 'Командный код недействителен или истёк',
			'workspace.joinExpiredCode' => 'Срок действия командного кода истёк',
			'workspace.inviteCodeSectionTitle' => 'Приглашение командным кодом',
			'workspace.inviteCodeGenerate' => 'Сгенерировать командный код',
			'workspace.inviteCodeCopy' => _root.common.buttonCopy,
			'workspace.inviteCodeRevoke' => 'Отозвать',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => 'Действует до ${expiresAt}',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => 'Удалить участника рабочего пространства ${name}',
			'workspace.removeMemberDesc' => 'После удаления его доступ к рабочему пространству будет отозван; если у него остались незавершённые задачи или ответственные проекты, сервер вернёт список конфликтов и отменит удаление',
			'workspace.removeMemberConfirm' => 'Подтвердить удаление',
			'workspace.changeRoleTitle' => ({required Object name}) => 'Изменить роль в рабочем пространстве: ${name}',
			'workspace.transferTitle' => ({required Object name}) => 'Передать роль главного Owner: ${name}',
			'workspace.transferDesc' => 'После передачи вы станете обычным участником рабочего пространства (Member), а получатель получит все права управления',
			'workspace.transferConfirm' => 'Подтвердить передачу',
			'workspace.governanceTitle' => 'Управление рабочим пространством',
			'workspace.brandingEntry' => 'Настройки бренда (название / логотип / основной цвет)',
			'workspace.archiveEntry' => 'Архивировать рабочее пространство',
			'workspace.restoreEntry' => 'Восстановить рабочее пространство',
			'workspace.archiveTitle' => 'Архивировать рабочее пространство',
			'workspace.archiveDesc' => 'После архивации у всех режим только для чтения (операции записи отклоняются сервером); восстановить можно в любой момент',
			'workspace.archiveConfirm' => 'Подтвердить архивацию',
			'workspace.restoreTitle' => 'Восстановить рабочее пространство',
			'workspace.restoreDesc' => 'После восстановления рабочее пространство снова доступно для чтения и записи',
			'workspace.restoreConfirm' => 'Подтвердить восстановление',
			'workspace.archivedBanner' => 'Рабочее пространство в архиве: контент доступен для просмотра, запись отключена; Owner может восстановить его на странице участников',
			'workspace.brandingTitle' => 'Бренд рабочего пространства',
			'workspace.brandingNameLabel' => 'Название бренда',
			'workspace.brandingLogoLabel' => 'Адрес логотипа',
			'workspace.brandingLogoHint' => 'https://... (адрес изображения логотипа рабочего пространства)',
			'workspace.brandingColorLabel' => 'Основной цвет primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => 'Поддерживается только #RRGGBB / #AARRGGBB; при недопустимом значении используется цвет темы по умолчанию',
			'workspace.brandingColorInvalid' => 'Неверный формат основного цвета, поддерживается только #RRGGBB / #AARRGGBB',
			'workspace.brandingSaved' => 'Настройки бренда сохранены',
			'workspace.brandingPreview' => 'Предпросмотр основного цвета',
			'workspace.brandingPreviewApplied' => 'Текущий основной цвет применяется внутри рабочего пространства',
			'workspace.brandingPreviewFallback' => 'Не задано или недопустимое значение — используется цвет темы по умолчанию',
			'workspace.projectCreateEntry' => 'Новый проект',
			'workspace.projectCreateTitle' => 'Новый проект',
			'workspace.projectNameLabel' => 'Название проекта',
			'workspace.projectNameHint' => 'Например: редизайн сайта',
			'workspace.projectNameRequired' => 'Название проекта не может быть пустым',
			'workspace.projectDescLabel' => 'Описание проекта (необязательно)',
			'workspace.projectDescHint' => 'Что должен дать этот проект?',
			'workspace.projectSubmit' => 'Создать',
			'workspace.projectCreateSuccess' => 'Проект создан',
			'workspace.projectDetailTitle' => 'Детали проекта',
			'workspace.projectOwnerLabel' => 'Ответственный',
			'workspace.projectStatusLabel' => 'Статус',
			'workspace.projectStatusActive' => 'В процессе',
			'workspace.projectStatusDone' => 'Завершён',
			'workspace.projectMarkDone' => 'Отметить как завершённый',
			'workspace.projectReopen' => 'Открыть проект заново',
			'workspace.projectStatusChanged' => 'Статус проекта обновлён',
			'workspace.projectTasksSection' => 'Задачи',
			'workspace.taskNewEntry' => 'Новая задача',
			'workspace.taskFormCreateTitle' => 'Новая задача',
			'workspace.taskFormEditTitle' => 'Редактировать задачу',
			'workspace.taskTitleLabel' => 'Название задачи',
			'workspace.taskTitleRequired' => 'Название задачи не может быть пустым',
			'workspace.taskAssigneeLabel' => 'Ответственный (участник рабочего пространства)',
			'workspace.taskAssigneeNone' => 'Пока не назначать',
			'workspace.taskAssigneeRefresh' => 'Обновить список кандидатов',
			'workspace.taskSubmitCreate' => 'Создать задачу',
			'workspace.taskSubmitSave' => _root.common.buttonSave,
			'workspace.taskCreatedToast' => 'Задача создана',
			'workspace.taskExistingToast' => 'Задача с таким названием уже существует, используется она',
			'workspace.taskUpdatedToast' => 'Задача сохранена',
			'workspace.taskFilterAll' => 'Все',
			'workspace.taskStatusTodo' => 'К выполнению',
			'workspace.taskStatusDoing' => 'В процессе',
			'workspace.taskStatusReview' => 'На проверке',
			'workspace.taskStatusDone' => 'Завершено',
			'workspace.taskAdvanceTo' => ({required Object status}) => 'Перевести в «${status}»',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => 'Вернуть «${title}» к...',
			'workspace.taskStatusMovedToast' => ({required Object status}) => 'Переведено в «${status}»',
			'workspace.taskEmptyTitle' => 'Пока нет задач',
			'workspace.taskEmptySubtitle' => 'Отслеживайте выполнение по четырём статусам: к выполнению → в процессе → на проверке → завершено',
			'workspace.projectsLoadMore' => 'Загрузить ещё',
			'workspace.projectW2SectionTitle' => 'Совместная работа по проекту',
			'workspace.projectMembersEntry' => 'Участники',
			'workspace.projectMilestonesEntry' => 'Этапы',
			'workspace.projectChannelsEntry' => 'Каналы проекта',
			'workspace.projectInsightsEntry' => 'Сводка контента',
			'workspace.projectNoPermission' => 'Нет доступа: просмотр доступен только участникам проекта, ответственному за проект или Owner рабочего пространства',
			'workspace.projectGuestReadonly' => 'Гость (Guest) имеет доступ к проекту только для чтения',
			'workspace.projectLoadMore' => 'Загрузить ещё',
			'workspace.projectMembersTitle' => 'Участники проекта',
			'workspace.projectMemberEmptyTitle' => 'Пока нет участников проекта',
			'workspace.projectMemberEmptySubtitle' => 'Ответственный за проект может приглашать зарегистрированных пользователей',
			'workspace.projectMemberInviteTitle' => 'Пригласить участника проекта',
			'workspace.projectMemberInviteFieldHint' => 'ID зарегистрированного пользователя для приглашения',
			'workspace.projectMemberInviteInvalidUid' => 'Введите действительный ID пользователя',
			'workspace.projectMemberInviteSubmit' => 'Пригласить',
			'workspace.projectMemberInviteSuccess' => 'Пользователь добавлен в участники проекта',
			'workspace.projectMemberInviteExisting' => 'Этот пользователь уже участник проекта',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'Удалить участника проекта ${name}',
			'workspace.projectMemberRemoveConfirmDesc' => 'После удаления пользователь потеряет доступ к содержимому проекта (можно пригласить снова)',
			'workspace.projectMemberRemoveSubmit' => 'Удалить',
			'workspace.projectMemberRemovedToast' => 'Удалено',
			'workspace.projectMemberAlreadyRemovedToast' => 'Этого пользователя уже нет среди участников проекта',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'Передать роль ответственного за проект: ${name}',
			'workspace.projectMemberTransferDesc' => 'После передачи получатель получит полные права управления проектом',
			'workspace.projectMemberTransferConfirm' => 'Подтвердить передачу',
			'workspace.projectMemberTransferDoneToast' => 'Ответственный за проект передан',
			'workspace.projectMilestonesTitle' => 'Этапы',
			'workspace.projectMilestoneEmptyTitle' => 'Пока нет этапов',
			'workspace.projectMilestoneEmptySubtitle' => 'Отмечайте ключевые точки проекта этапами (в плане → достигнут, только вперёд)',
			'workspace.projectMilestoneCreateTitle' => 'Новый этап',
			'workspace.projectMilestoneNameLabel' => 'Название',
			'workspace.projectMilestoneNameRequired' => 'Название этапа не может быть пустым',
			'workspace.projectMilestoneDueDateLabel' => 'Срок (YYYY-MM-DD, необязательно)',
			'workspace.projectMilestoneDueDateInvalid' => 'Формат даты — YYYY-MM-DD',
			'workspace.projectMilestoneCreateSubmit' => 'Создать',
			'workspace.projectMilestoneCreatedToast' => 'Этап создан',
			'workspace.projectMilestoneFilterAll' => 'Все',
			'workspace.projectMilestoneFilterPlanned' => 'В плане',
			'workspace.projectMilestoneFilterReached' => 'Достигнут',
			'workspace.projectMilestoneReach' => 'Отметить как достигнутый',
			'workspace.projectMilestoneReachedToast' => 'Этап достигнут',
			'workspace.projectMilestoneAlreadyReachedToast' => 'Этот этап уже достигнут',
			'workspace.projectMilestoneReachedHint' => 'Достигнут (нельзя вернуть назад)',
			'workspace.projectMilestoneDueLabel' => 'Срок',
			'workspace.projectChannelsTitle' => 'Каналы проекта',
			'workspace.projectChannelEmptyTitle' => 'Нет привязанных каналов',
			'workspace.projectChannelEmptySubtitle' => 'После привязки каналов рабочего пространства их закреплённый контент и последние публикации собираются в этом проекте',
			'workspace.projectChannelLinkTitle' => 'Выберите каналы для привязки',
			'workspace.projectChannelNoCandidate' => 'Нет каналов, доступных для привязки',
			'workspace.projectChannelLinkedToast' => 'Канал привязан',
			'workspace.projectChannelLinkExistingToast' => 'Этот канал уже привязан',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => 'Отвязать ${name}',
			'workspace.projectChannelUnlinkDesc' => 'После отвязки контент этого канала больше не будет собираться в проекте',
			'workspace.projectChannelUnlinkSubmit' => 'Отвязать',
			'workspace.projectChannelUnlinkedToast' => 'Привязка снята',
			'workspace.projectInsightsTabPinned' => 'Закреплённые сообщения',
			'workspace.projectInsightsTabResources' => 'Ссылки на ресурсы',
			'workspace.projectInsightsTabActivity' => 'События проекта',
			'workspace.projectInsightsTabPosts' => 'Связанные публикации',
			'workspace.projectInsightsPinnedEmpty' => 'В привязанных каналах пока нет закреплённого контента',
			'workspace.projectInsightsResourcesEmpty' => 'В проекте пока нет ссылок на ресурсы',
			'workspace.projectInsightsActivityEmpty' => 'В проекте пока нет событий',
			'workspace.projectInsightsPostsEmpty' => 'В привязанных каналах пока нет публикаций',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => 'Опубликовано: ${name}',
			'workspace.advancedFeatures' => 'Расширенные функции',
			'workspace.assistantEntry' => 'ИИ-ассистент',
			'workspace.comingSoon' => 'Скоро',
			'workspace.createOrJoinEnterprise' => 'Создать организацию или присоединиться',
			'workspace.featureComingSoon' => 'Функция в разработке',
			'workspace.filterDm' => 'Личные сообщения',
			'workspace.filterEdit' => 'Изменить',
			'workspace.filterEmptyTitle' => 'Нет подходящих бесед',
			'workspace.filterExternalChat' => 'Внешние чаты',
			'workspace.filterFlagged' => 'С флажком',
			'workspace.filterInternalChat' => 'Внутренние чаты',
			'workspace.filterMentions' => 'Упоминания',
			'workspace.filterUnread' => 'Непрочитанные',
			'workspace.filterUnreadEmptyTitle' => 'Нет непрочитанных бесед',
			'workspace.myCard' => 'Моя карточка',
			'workspace.orgUnverified' => 'Не подтверждена',
			'workspace.recordFaceChat' => 'Записать личную встречу',
			'workspace.smartSummary' => 'Умная сводка',
			'workspace.tabSchedule' => 'Расписание',
			'workspace.tabTodo' => 'Задачи',
			'workspace.takeABreak' => 'Немного отдохните',
			'workspace.todoEmptyTitle' => 'Нет задач',
			'workspace.contentProtectedPending' => 'Содержимое временно скрыто, ожидается повторная авторизация',
			'workspace.contentProtectedRetry' => 'Проверить снова',
			'workspace.contentRevoked' => 'У вас больше нет доступа к этому содержимому рабочего пространства',
			_ => null,
		};
	}
}
