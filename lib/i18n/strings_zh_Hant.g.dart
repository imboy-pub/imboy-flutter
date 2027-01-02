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
class TranslationsZhHant extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhHant({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhHant,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-Hant>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZhHant _root = this; // ignore: unused_field

	@override 
	TranslationsZhHant $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhHant(meta: meta ?? this.$meta);

	// Translations
	@override late final Translations$account$zh_Hant account = Translations$account$zh_Hant.internal(_root);
	@override late final Translations$agent$zh_Hant agent = Translations$agent$zh_Hant.internal(_root);
	@override late final Translations$agentTask$zh_Hant agentTask = Translations$agentTask$zh_Hant.internal(_root);
	@override late final Translations$appeal$zh_Hant appeal = Translations$appeal$zh_Hant.internal(_root);
	@override late final Translations$attachmentManager$zh_Hant attachmentManager = Translations$attachmentManager$zh_Hant.internal(_root);
	@override late final Translations$billing$zh_Hant billing = Translations$billing$zh_Hant.internal(_root);
	@override late final Translations$channel$zh_Hant channel = Translations$channel$zh_Hant.internal(_root);
	@override late final Translations$chat$zh_Hant chat = Translations$chat$zh_Hant.internal(_root);
	@override late final Translations$common$zh_Hant common = Translations$common$zh_Hant.internal(_root);
	@override late final Translations$complaint$zh_Hant complaint = Translations$complaint$zh_Hant.internal(_root);
	@override late final Translations$complaintReason$zh_Hant complaintReason = Translations$complaintReason$zh_Hant.internal(_root);
	@override late final Translations$contact$zh_Hant contact = Translations$contact$zh_Hant.internal(_root);
	@override late final Translations$customerService$zh_Hant customerService = Translations$customerService$zh_Hant.internal(_root);
	@override late final Translations$discovery$zh_Hant discovery = Translations$discovery$zh_Hant.internal(_root);
	@override late final Translations$enterpriseAnnouncements$zh_Hant enterpriseAnnouncements = Translations$enterpriseAnnouncements$zh_Hant.internal(_root);
	@override late final Translations$enterpriseApp$zh_Hant enterpriseApp = Translations$enterpriseApp$zh_Hant.internal(_root);
	@override late final Translations$enterpriseOa$zh_Hant enterpriseOa = Translations$enterpriseOa$zh_Hant.internal(_root);
	@override late final Translations$error$zh_Hant error = Translations$error$zh_Hant.internal(_root);
	@override late final Translations$group$zh_Hant group = Translations$group$zh_Hant.internal(_root);
	@override late final Translations$groupCategory$zh_Hant groupCategory = Translations$groupCategory$zh_Hant.internal(_root);
	@override late final Translations$groupDiscovery$zh_Hant groupDiscovery = Translations$groupDiscovery$zh_Hant.internal(_root);
	@override late final Translations$groupList$zh_Hant groupList = Translations$groupList$zh_Hant.internal(_root);
	@override late final Translations$groupSchedule$zh_Hant groupSchedule = Translations$groupSchedule$zh_Hant.internal(_root);
	@override late final Translations$groupTag$zh_Hant groupTag = Translations$groupTag$zh_Hant.internal(_root);
	@override late final Translations$groupTask$zh_Hant groupTask = Translations$groupTask$zh_Hant.internal(_root);
	@override late final Translations$groupVote$zh_Hant groupVote = Translations$groupVote$zh_Hant.internal(_root);
	@override late final Translations$main$zh_Hant main = Translations$main$zh_Hant.internal(_root);
	@override late final Translations$mention$zh_Hant mention = Translations$mention$zh_Hant.internal(_root);
	@override late final Translations$momentFriendPicker$zh_Hant momentFriendPicker = Translations$momentFriendPicker$zh_Hant.internal(_root);
	@override late final Translations$momentNotify$zh_Hant momentNotify = Translations$momentNotify$zh_Hant.internal(_root);
	@override late final Translations$organization$zh_Hant organization = Translations$organization$zh_Hant.internal(_root);
	@override late final Translations$passport$zh_Hant passport = Translations$passport$zh_Hant.internal(_root);
	@override late final Translations$splash$zh_Hant splash = Translations$splash$zh_Hant.internal(_root);
	@override late final Translations$talkRecord$zh_Hant talkRecord = Translations$talkRecord$zh_Hant.internal(_root);
	@override late final Translations$welcome$zh_Hant welcome = Translations$welcome$zh_Hant.internal(_root);
	@override late final Translations$workspace$zh_Hant workspace = Translations$workspace$zh_Hant.internal(_root);
}

// Path: account
class Translations$account$zh_Hant extends Translations$account$zh_CN {
	Translations$account$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get account => '帳號';
	@override String get accountSecurity => '帳號安全';
	@override String get avatar => '頭像';
	@override String get accountSecurityEnhance => '提升帳號安全';
	@override String get bindMobile => '綁定手機號';
	@override String get bindMobileFor => '用於登入、找回密碼和接收重要通知';
	@override String get linkEmail => '關聯郵箱';
	@override String get linkEmailFor => '用於登入、身份驗證和接收帳單';
	@override String get codeSentToEmail => '驗證碼已傳送到郵箱';
	@override String get codeSentToMobile => '驗證碼已傳送到手機';
	@override String get currentDevice => '目前裝置';
	@override String get deviceAvailableSpace => '裝置可用空間';
	@override String get deviceList => '裝置清單';
	@override String get deviceName => '裝置名稱';
	@override String get deviceType => '裝置類型';
	@override String get deviceUsedSpace => '裝置已使用空間';
	@override String get email => '郵箱';
	@override String get forgotPassword => '忘記密碼？';
	@override String get gender => '性別';
	@override String get groupQrcode => '群組二維碼';
	@override String get hintLoginAccount => '帳號/郵箱';
	@override String get logOut => '登出';
	@override String get areYouSureLogOut => '確定要登出嗎？';
	@override String get login => '登入';
	@override String get loginDeviceManagement => '登入裝置管理';
	@override String get loginEmail => '登入郵箱';
	@override String get logoutAccount => '註銷帳號';
	@override String logoutPendingBanner({required Object date}) => '註銷申請已提交，預計 ${date} 完成';
	@override String get logoutPendingHeader => '註銷申請狀態';
	@override String get logoutCancelRequest => '撤銷註銷申請';
	@override String get logoutCancelledNote => '註銷申請已撤銷';
	@override String get logoutRetainedHeader => '資料留存說明';
	@override String get logoutRetainedNote => '刪除完成後：稽核日誌與財務紀錄依法留存並匿名化；你擁有的群組/工作區/頻道將優先轉移給繼任成員';
	@override String get mobile => '手機';
	@override String get mobileQuickLogin => '一鍵登入';
	@override String get myAccount => '我的帳號';
	@override String get myQrcode => '我的二維碼';
	@override String get newPassword => '新的密碼';
	@override String get newlyRegisteredPeople => '新註冊的人';
	@override String get nickname => '暱稱';
	@override String get nicknameHint => '請輸入暱稱';
	@override String get password => '密碼';
	@override String get recoverPassword => '找回密碼';
	@override String get birthday => '出生日期';
	@override String get region => '地區';
	@override String get retypePassword => '重新輸入密碼';
	@override String get scanQrCode => '掃一掃';
	@override String get setNickname => '設定暱稱';
	@override String get signature => '個性簽名';
	@override String get signup => '註冊';
	@override String get sourceQrcode => '通過掃一掃新增';
	@override String get changeEmail => '修改郵箱';
	@override String get bindEmail => '綁定郵箱';
	@override String get currentEmail => '目前郵箱';
	@override String get setPassword => '設定密碼';
	@override String get setLoginPassword => '設定登入密碼';
	@override String get enhanceAccountSecurity => '提升帳號安全性';
	@override String get passwordLengthRequirement => '密碼長度為 4-32 的任意字元';
	@override String passwordMinLength({required Object min}) => '密碼至少需要 ${min} 個字元';
	@override String get pleaseEnterPassword => '請輸入密碼';
	@override String get changeMobile => '更換手機號';
	@override String get currentMobile => '目前手機號';
	@override String get newMobile => '新手機號';
	@override String get enterMobileHint => '請輸入手機號';
	@override String get privacyLogoutAccount => '註銷帳號';
	@override String get wallet => '錢包';
	@override String get changeLoginPassword => '修改登入密碼';
	@override String get otherDevice => '其他裝置';
	@override String get loginPassword => '登入密碼';
	@override String get loginPasswordDesc => '用於登入 IMBoy 帳號';
	@override String get oldPassword => '舊密碼';
	@override String get enterOldPassword => '請輸入舊密碼';
	@override String get enterNewPassword => '請輸入新密碼';
	@override String get enterNewPasswordAgain => '請再次輸入新密碼';
	@override String get myQRCode => '我的二維碼';
	@override String get profile => '個人資料';
	@override String get setGender => '設定性別';
	@override String get setBirthday => '設定生日';
	@override String get nicknameRules => '• 暱稱長度為 2-24 個字元 • 不能僅包含空白字元或表情符號 • 不能包含敏感詞彙 • 修改後將在所有聊天中顯示';
	@override String get refreshDeviceKey => '重新整理裝置金鑰';
	@override String get refreshDeviceKeyHint => '如果訊息無法解密，點選此按鈕重新整理金鑰';
	@override String get refreshingDeviceKey => '正在重新整理裝置金鑰...';
	@override String get deviceKeyRefreshed => '裝置金鑰已重新整理';
	@override String get rechargeTitle => '儲值';
	@override String get rechargeAmountHint => '請輸入儲值金額（元），0.01元～10000元';
	@override String get rechargeAmountExample => '範例：100';
	@override String get payMethodTitle => '選擇付款方式';
	@override String get payMethodWallet => '錢包餘額';
	@override String get payMethodMock => '模擬付款（開發環境）';
	@override String get payMethodAlipay => '支付寶';
	@override String get payMethodWechat => '微信付款';
	@override String get payMethodComingSoon => '此付款方式即將開通，敬請期待';
	@override String get payCancelled => '付款已取消';
	@override String get e2eeDeviceIdLabel => '裝置 ID';
	@override String get webQRLoginTitle => '掃碼登入';
	@override String get webQRLoginHint => '使用 ImBoy 手機版掃一掃';
	@override String get webSwitchToPassword => '使用帳號密碼登入';
	@override String get webPasswordLoginTitle => '帳號登入';
	@override String get webAccountHint => '請輸入帳號/手機號/郵箱';
	@override String get webPasswordHint => '請輸入密碼';
	@override String get pleaseRelogin => '請重新登入';
	@override String get otherLoginMethods => '其他登入方式';
	@override late final Translations$account$alipaySim$zh_Hant alipaySim = Translations$account$alipaySim$zh_Hant.internal(_root);
	@override String get bindAlipay => '綁定支付寶';
	@override String get unbindAlipay => '解除綁定';
	@override String get confirmUnbindAlipay => '確認解除綁定';
	@override String get loginHistoryTitle => '歷史登入帳號';
	@override String loginHistorySelected({required Object account}) => '目前選取帳號：${account}';
	@override String get loginHistoryChooseToClear => '請先選擇要清理的歷史帳號';
	@override String get loginHistoryClear => '清理所選帳號的本機資料';
	@override String get loginHistoryClearTitle => '清理此帳號的本機資料？';
	@override String get loginHistoryClearConfirm => '確認清理';
	@override String loginHistoryClearBody({required Object account}) => '是否清理帳號「${account}」在目前裝置上的全部本機資料？清理後需要重新登入，不會刪除伺服器上的帳號和資料。';
	@override String get loginHistoryClearFailed => '清理未完成';
	@override String get loginHistoryIdentityUnavailable => '請先登入此帳號一次，再登出後重試。舊記錄無法可靠識別帳號，本次未清理資料。';
	@override String get loginHistoryCleanupBusy => '請先登出目前帳號，並等待登入或清理作業結束後重試。';
	@override String get loginHistorySharedData => '此帳號與其他登入環境共用本機資料，暫時無法單獨清理。';
	@override String get loginHistoryOwnershipUnavailable => '此裝置有無法確認帳號歸屬的舊版共用資料，本次未清理。為避免影響其他帳號，請先處理舊資料後重試。';
	@override String get switchAccount => '切換帳號';
}

// Path: agent
class Translations$agent$zh_Hant extends Translations$agent$zh_CN {
	Translations$agent$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'AI 助手廣場';
	@override String get transparencyBanner => '這裡的成員都是 AI 助手，身分會明確標註；加密聊天裡，只有真人。';
	@override String get searchHint => '搜尋助手';
	@override String get emptyTitle => '暫無 AI 助手，稍後再來看看';
	@override String get searchEmpty => '無符合的助手';
	@override String get sendMessage => '傳訊息';
	@override String get badgeAi => 'AI';
	@override String get badgeOfficial => '官方認證';
	@override String get badgeAiA11y => 'AI 助理';
	@override String get badgeOfficialA11y => '官方帳號';
	@override String get legacyBotMigrated => '此機器人入口已升級，請到 AI 助手廣場與助手對話';
	@override String get legacyBotGoPlaza => '前往助手廣場';
}

// Path: agentTask
class Translations$agentTask$zh_Hant extends Translations$agentTask$zh_CN {
	Translations$agentTask$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI 任務';
	@override String get working => '執行中';
	@override String get submitted => '已送出';
	@override String get progress => '進行中';
	@override String get completed => '執行完成';
	@override String get failed => '執行失敗';
	@override String get cancelled => '已撤銷';
	@override String get awaitingApproval => '待審批';
	@override String get approve => '核准';
	@override String get reject => '拒絕';
}

// Path: appeal
class Translations$appeal$zh_Hant extends Translations$appeal$zh_CN {
	Translations$appeal$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '處置與申訴';
	@override String get actionsSection => '針對我的處置';
	@override String get actionsEmpty => '暫無處置記錄';
	@override String get appealsSection => '我的申訴';
	@override String get appealsEmpty => '暫無申訴記錄';
	@override String get dialogTitle => '發起申訴';
	@override String get reasonPlaceholder => '請說明申訴理由（必填）';
	@override String get submit => '提交申訴';
	@override String get submitFailed => '申訴提交失敗';
	@override String get appealedTag => '已申訴';
	@override String get appealableTag => '可申訴';
	@override String get actionWarning => '警告';
	@override String get actionGroupMute => '群禁言';
	@override String get actionGroupKick => '移出群聊';
	@override String get actionReject => '駁回內容';
	@override String get actionAccountRestrict => '帳號受限';
	@override String get actionContentRemoval => '內容刪除';
	@override String get statusPending => '待複審';
	@override String get statusAccepted => '已翻案';
	@override String get statusRejected => '已維持';
	@override String get allClearTitle => '一切正常';
	@override String get allClearSubtitle => '沒有針對你的處置，也不需要申訴。';
}

// Path: attachmentManager
class Translations$attachmentManager$zh_Hant extends Translations$attachmentManager$zh_CN {
	Translations$attachmentManager$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get allChannels => '全部頻道';
	@override String get allGroups => '全部群組';
	@override String get allPeople => '全部上傳人';
	@override String get cacheAction => '清理暫存快取';
	@override String get cacheConfirmBody => '將清理暫時下載和預覽快取，不刪除聊天記錄、加密金鑰或企業雲端附件。部分內容再次檢視時需要下載。';
	@override String get cacheConfirmTitle => '清理暫存快取？';
	@override String get cacheFailed => '快取清理失敗，請稍後重試';
	@override String get centerHint => '檢索目前工作區內有權檢視的群組、頻道和面聊附件。';
	@override String get clearFilters => '清除篩選';
	@override String get clearFiltersAction => '清除篩選';
	@override String get dateRange => '時間範圍';
	@override String get emptyHint => '試試調整關鍵字或篩選條件';
	@override String get emptyLocal => '暫無本機可檢視附件';
	@override String get emptySearch => '未找到符合附件';
	@override String get enterpriseBoundary => '已標記「企業留存」的附件由企業雲端保留，不隨本機快取或聊天記錄清理而刪除；檢視權限仍按來源群組、頻道或面聊記錄的權限控制。';
	@override String get enterpriseHint => '選擇目前工作區內的群組檢視雲端檔案。';
	@override String get enterpriseRetained => '企業留存';
	@override String get enterpriseTitle => '企業附件';
	@override String get enterpriseUnmanaged => '未納入留存';
	@override String get governanceAction => '附件治理';
	@override String get governanceExtendAction => '延長留存';
	@override String get governanceExtendUntil => '延長留存至';
	@override String get governanceHoldAction => '設定保全';
	@override String get governanceHoldReason => '保全原因（最多 200 字）';
	@override String get governancePhysicalPending => '批准清理不代表檔案已刪除，實際進度以清理狀態為準。';
	@override String get governancePurgeAction => '批准清理';
	@override String get governancePurgeApproved => '已批准清理';
	@override String get governancePurgeConfirm => '批准此附件清理？批准後不能恢復治理狀態；仍須滿足所有引用、上傳及處理保護條件，才會進入清理。';
	@override String get governanceRefreshConflict => '記錄版本已變化，請重新整理後核對再提交。';
	@override String get governanceReleaseHoldAction => '解除保全';
	@override String get groupSource => '群組附件';
	@override String get loadFailed => '附件載入失敗，請重試';
	@override String get loadMore => '載入更多';
	@override String get localOnly => '本機訊息索引';
	@override String get moreFailed => '載入更多失敗，請重試。';
	@override String get openSource => '檢視來源訊息';
	@override String get organizationCenterHint => '檢索本企業內有權檢視的附件，包含未歸入工作區的面聊記錄。';
	@override String get personSearch => '上傳人姓名、帳號或編號';
	@override String get personalBoundary => '本機可見不代表雲端備份。清快取保留訊息索引；刪除聊天記錄後不會自動恢復。加密內容仍需要可用金鑰。';
	@override String get personalHint => '按本機聊天記錄查找附件，點選檔案返回來源訊息。';
	@override String get personalTitle => '本機附件';
	@override String resultCount({required Object count}) => '共 ${count} 個附件';
	@override String get retryAction => '重試';
	@override String get searchGroupsHint => '搜尋群組';
	@override String get searchHint => '搜尋附件名稱';
	@override String get selectChannelTitle => '選擇頻道';
	@override String get selectGroupTitle => '選擇群組';
	@override String get sourceAll => '全部來源';
	@override String get sourceChannels => '頻道';
	@override String get sourceGroups => '群組';
	@override String get sourceTalkRecords => '面聊記錄';
	@override String get storageHint => '此處管理裝置占用；查找和檢視附件請使用本機附件。';
	@override String get talkRecordSourceHint => '檢視面聊記錄；播放與匯出仍按記錄權限控制。';
	@override String get title => '附件';
	@override String get unavailableSource => '來源對話已不存在，無法安全開啟附件';
}

// Path: billing
class Translations$billing$zh_Hant extends Translations$billing$zh_CN {
	Translations$billing$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '方案訂閱';
	@override String get planPeriodMonthly => '月繳';
	@override String get planPeriodYearly => '年繳';
	@override String get subscribe => '立即訂閱';
	@override String get currentPlan => '目前方案';
	@override String get noPlans => '暫無可售方案，敬請期待';
	@override String get loadFailed => '載入失敗，請下拉重試';
	@override String get retry => '重試';
	@override String get paySuccess => '訂閱成功';
	@override String get payFailed => '付款失敗';
	@override String get payCancelled => '已取消付款';
	@override String get payMethodTitle => '選擇付款方式';
	@override String get payMethodMock => '模擬付款（開發環境）';
	@override String get payMethodAlipay => '支付寶';
	@override String get payMethodWechat => '微信付款';
	@override String get payMethodComingSoon => '該付款方式即將開放，敬請期待';
	@override String get quotaUnlimited => '無上限';
}

// Path: channel
class Translations$channel$zh_Hant extends Translations$channel$zh_CN {
	Translations$channel$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => '已選圖片不會保存，確定離開？';
	@override String get title => '頻道';
	@override String get loading => '載入中...';
	@override String get subscribed => '已訂閱';
	@override String get managed => '我管理的';
	@override String get discover => '發現頻道';
	@override String get create => '建立頻道';
	@override String get creationRecoveryUnavailable => '建立結果未知，請稍後重試';
	@override String get searchHint => '搜尋頻道名稱或ID';
	@override String get noResults => '未找到相關頻道';
	@override String get noRecommendedChannels => '暫無推薦頻道 稍後再來看看吧';
	@override String get noSubscribedChannels => '暫無訂閱的頻道 去發現更多精彩頻道吧';
	@override String get noManagedChannels => '暫無管理的頻道 建立一個頻道開始你的創作';
	@override String get subscribers => '訂閱者';
	@override String get readFull => '閱讀全文';
	@override String get subscribe => '訂閱';
	@override String get subscribeSuccess => '訂閱成功';
	@override String get subscribeFailed => '訂閱失敗';
	@override String get unsubscribe => '取消訂閱';
	@override String get unsubscribeConfirm => '取消訂閱';
	@override String get unsubscribeConfirmDesc => '確定要取消訂閱該頻道嗎？取消後將不再收到頻道訊息。';
	@override String get share => '分享連結';
	@override String get shareNotImplemented => '分享功能即將上線';
	@override String get nameLabel => '頻道名稱';
	@override String get nameHint => '請輸入頻道名稱';
	@override String get nameRequired => '頻道名稱不能為空';
	@override String get nameTooLong => '頻道名稱不能超過50個字元';
	@override String get descriptionLabel => '頻道描述';
	@override String get descriptionHint => '介紹一下你的頻道（選填）';
	@override String get customIdLabel => '自訂ID（選填）';
	@override String get customIdHint => '範例：my_channel';
	@override String get customIdHelper => '設定後可透過ID直接搜尋到頻道';
	@override String get customIdInvalid => '只能包含字母、數字和底線';
	@override String get customIdLength => '長度需要在4-30個字元之間';
	@override String get typePublic => '公開';
	@override String get typePrivate => '私密';
	@override String get typePublicDesc => '任何人都可以搜尋到並訂閱你的頻道';
	@override String get typePrivateDesc => '只有透過邀請連結才能訂閱你的頻道';
	@override String get createTips => '建立頻道後，你可以發布訊息給所有訂閱者。頻道訊息只有管理員可以發布。';
	@override String get today => '今日';
	@override String get yesterday => '昨日';
	@override String get daysAgo => '天以前';
	@override String get messages => '訊息';
	@override String get views => '閱讀';
	@override String get editChannel => '編輯頻道';
	@override String get editChannelNotImplemented => '編輯頻道功能即將上線';
	@override String get manageAdmins => '管理管理員';
	@override String get manageAdminsNotImplemented => '管理管理員功能即將上線';
	@override String get manageSubscribers => '管理訂閱者';
	@override String get manageSubscribersNotImplemented => '管理訂閱者功能即將上線';
	@override String get deleteChannel => '刪除頻道';
	@override String get deleteChannelConfirm => '確定要刪除該頻道嗎？此操作不可恢復。';
	@override String get deleteChannelNotImplemented => '刪除頻道功能即將上線';
	@override String get channelNotFound => '頻道不存在';
	@override String get channelDeleted => '頻道已刪除';
	@override String get deleteChannelFailed => '刪除頻道失敗';
	@override String get writeMessage => '發布訊息...';
	@override String get publishFailed => '發布失敗';
	@override String get writeArticle => '撰寫圖文';
	@override String get publish => '發布';
	@override String get preview => '預覽';
	@override String get addImage => '新增圖片';
	@override String get titleOptional => '標題（選填）';
	@override String get coverLabel => '封面圖片';
	@override String get coverSet => '已設為封面';
	@override String get articleBodyHint => '寫點什麼...支援粗體、斜體、標題、清單等格式';
	@override String get formatBold => '粗體';
	@override String get formatItalic => '斜體';
	@override String get formatStrikethrough => '刪除線';
	@override String get formatHeading => '標題';
	@override String get formatList => '清單';
	@override String get formatQuote => '引言';
	@override String get formatLink => '連結';
	@override String get linkTextPlaceholder => '連結文字';
	@override String get pinMessage => '置頂訊息';
	@override String get unpinMessage => '取消置頂';
	@override String get pinMessageNotImplemented => '置頂功能即將上線';
	@override String get unpinMessageNotImplemented => '取消置頂功能即將上線';
	@override String get messagePinned => '訊息已置頂';
	@override String get messageUnpinned => '已取消置頂';
	@override String get deleteMessage => '刪除訊息';
	@override String get deleteMessageConfirm => '確定要刪除這則訊息嗎？';
	@override String get messageDeleted => '訊息已刪除';
	@override String get addAdmin => '新增管理員';
	@override String get addAdminSuccess => '管理員新增成功';
	@override String get addAdminFailed => '新增管理員失敗';
	@override String get removeAdmin => '移除管理員';
	@override String get removeAdminConfirm => '確定要移除該管理員嗎？';
	@override String get removeAdminSuccess => '管理員已移除';
	@override String get removeAdminFailed => '移除管理員失敗';
	@override String get changeRole => '變更角色';
	@override String get updateRoleSuccess => '角色已變更';
	@override String get updateRoleFailed => '角色更新失敗';
	@override String get selectFromContacts => '從聯絡人選擇';
	@override String get searchContactsHint => '搜尋暱稱或帳號';
	@override String get noContactsToAdd => '所有好友都已是管理員';
	@override String get selectRole => '選擇角色';
	@override String get noAdmins => '暫無管理員';
	@override String get roleCreator => '建立者';
	@override String get roleAdmin => '管理員';
	@override String get roleAdminDesc => '可管理頻道';
	@override String get roleEditor => '編輯';
	@override String get roleEditorDesc => '可釋出訊息';
	@override String get searchSubscribers => '搜尋訂閱者';
	@override String get subscriberSearchHint => '輸入暱稱或ID搜尋';
	@override String get noSearchResults => '未找到符合的訂閱者';
	@override String get noSubscribers => '暫無訂閱者';
	@override String get removeSubscriber => '移除訂閱者';
	@override String get removeSubscriberConfirm => '確定要移除該訂閱者嗎？';
	@override String get removeSubscriberSuccess => '訂閱者已移除';
	@override String get removeSubscriberFailed => '移除訂閱者失敗';
	@override String get subscribedAt => '訂閱於';
	@override String get viewProfile => '查看資料';
	@override String get inviteFromContacts => '邀請好友';
	@override String get inviteSearchHint => '搜尋暱稱或帳號';
	@override String get noContactsToInvite => '所有好友都已被邀請或已訂閱';
	@override String get inviteSuccess => '邀請已傳送';
	@override String get inviteFailed => '邀請傳送失敗';
	@override String get updateSuccess => '頻道更新成功';
	@override String get updateFailed => '頻道更新失敗';
	@override String get typeCannotChange => '建立後不可更改';
	@override String get stats => '統計資訊';
	@override String get shareToChat => '發送給好友';
	@override String get qrcode => '頻道二維碼';
	@override String qrcodeTips({required Object days, required Object date}) => '二維碼${days}天內（${date}前）有效';
	@override String get defaultName => '未命名頻道';
	@override String get myOrders => '我的訂單';
	@override String get noOrders => '尚無訂單紀錄';
	@override String get orderValidUntil => '效期至';
	@override String get orderStatusPending => '待付款';
	@override String get orderStatusPaid => '已付款';
	@override String get orderStatusRefunded => '已退費';
	@override String get orderStatusCancelled => '已撤銷';
	@override String get orderStatusRefunding => '退費中';
	@override String get orderStatusExpired => '已過期';
	@override String get paywallUnavailable => '付費功能未開放';
	@override String get paywallUnavailableHint => '該頻道的付費內容暫未開放，稍後再來看看';
	@override String get orderDetail => '訂單詳情';
	@override String get orderNo => '訂單編號';
	@override String get orderChannel => '頻道';
	@override String get orderAmount => '金額';
	@override String get orderStatusLabel => '狀態';
	@override String get orderPaymentMethod => '付款方式';
	@override String get orderCreatedAt => '下單時間';
	@override String get orderPaidAt => '付款時間';
	@override String get orderSubscriptionPeriod => '訂閱週期';
	@override String get payWallet => '錢包餘額';
	@override String get payAlipay => '支付寶';
	@override String get payWechat => '微信付款';
	@override String get refundApply => '申請退費';
	@override String get refundConfirmTitle => '確認退費';
	@override String get refundConfirmMessage => '確定要對這筆訂單申請退費嗎？退費後將取消訂閱。';
	@override String get refundSuccess => '退費申請已送出';
	@override String get cancelOrder => '取消訂單';
	@override String get cancelOrderConfirmTitle => '確認取消訂單';
	@override String get cancelOrderConfirmMessage => '確定要取消這筆待付款訂單嗎？取消後將無法繼續付款。';
	@override String get cancelOrderSuccess => '訂單已取消';
	@override String get orderContinuePay => '繼續付款';
	@override String get comment => '留言';
	@override String get noComments => '尚無留言';
	@override String get writeComment => '發表留言...';
	@override String get reply => '回覆';
	@override String get replyTo => '回覆';
	@override String get like => '按讚';
	@override String get commentFailed => '留言失敗';
	@override String get deleteComment => '刪除留言';
	@override String get deleteCommentConfirm => '確定刪除這則留言嗎？';
	@override String get commentDeleteNoPermission => '無權刪除這則留言';
	@override String get noMessagesManaged => '頻道尚未發布任何內容';
	@override String get noMessagesManagedDesc => '作為頻道主，你可以點擊下方按鈕發布第一條內容';
	@override String get noMessagesVisitor => '訂閱後查看頻道內容';
	@override String get noMessagesVisitorDesc => '訂閱後即可查看本頻道發布的內容';
	@override String get noMessagesSubscribed => '頻道尚未發布內容';
	@override String get noMessagesSubscribedDesc => '訂閱成功！請耐心等待作者發布新內容';
	@override String get continueEditing => '繼續編輯';
	@override String get publishFirstContent => '發布第一條內容';
	@override String get noSubscribersDesc => '還沒有訂閱者，分享給好友吧';
	@override String get allCategories => '所有';
	@override String get sortPopular => '熱門';
	@override String get sortNewest => '最新發布';
	@override String get emoji => '表情符號';
	@override String get justNow => '剛剛';
	@override String get minutesAgo => '分鐘前';
	@override String get hoursAgo => '小時前';
	@override String get weeksAgo => '週前';
	@override String get visibilityLabel => '可見性';
	@override String get accessTypeLabel => '付費屬性';
	@override String get accessTypeFree => '免費';
	@override String get accessTypePaid => '付費';
	@override String get typePublicPaidDesc => '任何人都可以發現頻道，購買後即可訂閱';
	@override String get typePrivatePaidDesc => '僅受邀使用者可進入購買流程，付款後即可訂閱';
	@override String get info => '頻道資訊';
	@override String get settings => '頻道設定';
	@override String get inviteAdmins => '邀請管理員';
	@override String get shareToMyStatus => '分享至我的動態';
	@override String get creator => '建立者';
	@override String get admin => '管理員';
	@override String get editor => '編輯';
	@override String get privacyTitle => '公開頻道與隱私保護';
	@override String get privacyDesc => '任何人都可以查找並追蹤此頻道。你的電話號碼對其他訂閱者或頻道管理員完全保密。';
	@override String get aboutThisChannel => '關於此頻道';
	@override String get changePhoto => '修改照片';
	@override String get addPhoto => '新增照片';
	@override String get addDescription => '新增描述';
	@override String channelCreated({required Object name}) => '頻道 “${name}” 已建立';
	@override String startGrowing({required Object name}) => '開始發展壯大 “${name}”';
	@override String shareInviteText({required Object name, required Object url}) => '大家快來關注我的頻道【${name}】吧！${url}';
	@override String get discussion => '討論區';
	@override String get joinDiscussion => '加入討論';
	@override String get discussionIneligible => '訂閱該頻道後才能加入其討論群';
	@override String get essence => '精華';
	@override String get allPosts => '全部內容';
	@override String get editPostTags => '編輯標籤';
	@override String get linkTitle => '頻道連結';
	@override String get copyLink => '複製連結';
	@override String get shareLink => '分享連結';
	@override String get linkAccessHint => '連結用於開啟頻道，存取與訂閱仍須符合頻道權限。企業頻道僅限有權限的成員存取。';
	@override String get personalChannelLabel => '個人頻道';
	@override String get enterpriseChannelLabel => '企業內部頻道';
	@override String get subscribePending => '已訂閱，正在重新整理';
	@override String get subscribeRefresh => '重新整理訂閱狀態';
	@override String unseenUpdatesBanner({required Object count}) => '有 ${count} 條新更新';
	@override String get editLeaveUnsaved => '修改尚未儲存，確定放棄並離開？';
	@override String get avatarNotUploaded => '頭像尚未上傳，請重試或還原後再儲存。';
	@override String get restoreAvatar => '還原頭像';
}

// Path: chat
class Translations$chat$zh_Hant extends Translations$chat$zh_CN {
	Translations$chat$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get bankCard => '銀行卡';
	@override String get receivePayment => '收款與付款';
	@override String get alreadyMember => '已經是成員';
	@override String get awaitingReply => '待回覆';
	@override String get businessCard => '電子名片';
	@override String get busyTryAgainLater => '對方正忙，請稍後再試';
	@override String get later => '以後再說';
	@override String peerIsTyping({required Object name}) => '${name} 正在輸入...';
	@override String get chatHoldDownTalk => '按住說話';
	@override String get chatMessage => '聊天訊息';
	@override String get chatSettingMute => '訊息免打擾';
	@override String get chatSettingMuted => '已開啟免打擾';
	@override String get chatSettingUnmuted => '已關閉免打擾';
	@override String get chatStatusSending => '傳送中';
	@override String get chatStatusSent => '已傳送';
	@override String get chatStatusDelivered => '已送達';
	@override String get chatStatusSeen => '已讀';
	@override String get createGroupF2f => '面對面建群組';
	@override String get displayProfile => '顯示你的資料';
	@override String get file => '檔案';
	@override String get unknownFile => '未知檔案';
	@override String get fileSize => '檔案大小';
	@override String get forward => '轉發';
	@override String get forwardTo => '轉發給';
	@override String get forwardToFriend => '轉發給好友';
	@override String forwardedToChats({required Object count}) => '已轉發給 ${count} 個會話';
	@override String batchForwardTargetLimit({required Object max}) => '最多選擇 ${max} 個會話';
	@override String batchForwardProgress({required Object completed, required Object total}) => '正在轉發 ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => '轉發完成：成功 ${success}，失敗 ${failed}';
	@override String get batchForwardRetryFailed => '僅重試失敗';
	@override String batchForwardLimitMessages({required Object max}) => '最多轉發 ${max} 條訊息';
	@override String get bundleTitle => '聊天記錄';
	@override String bundlePreview({required Object count}) => '[聊天記錄] ${count} 條';
	@override String get great => '太棒了';
	@override String get groupFile => '群檔案';
	@override String get groupFileImagePreview => '圖片預覽';
	@override String get groupFileVideoPreview => '影片預覽';
	@override String get groupFileAudioPreview => '音訊預覽';
	@override String get groupFileMediaPause => '暫停';
	@override String get groupFileMediaPlay => '開始播放';
	@override String get groupFileUrlMissing => '檔案地址缺失，無法開啟';
	@override String get groupFileUrlInvalid => '檔案地址無效';
	@override String get groupFilePreview => '檔案預覽';
	@override String get groupFileUnnamed => '未命名檔案';
	@override String groupFileCategoryEmpty({required Object category}) => '${category}暫無檔案';
	@override String get groupFileEmpty => '暫無群檔案';
	@override String get groupFileCategoryDoc => '文件';
	@override String get groupFileCategoryImage => '圖片';
	@override String get groupFileCategoryVideo => '影片';
	@override String get groupFileCategoryAudio => '音訊';
	@override String get groupFileCategoryOther => '其他類別';
	@override String get groupChat => '群組聊天';
	@override String get image => '圖片';
	@override String get imageMessage => '[圖片]';
	@override String get initiateChat => '發起群組聊天';
	@override String get exportMyData => '匯出我的資料';
	@override String get exportDataDesc => '匯出你的個人資訊、聯絡人和聊天記錄';
	@override String get customMessage => '自訂訊息';
	@override String get card => '電子名片';
	@override String get messageWasWithdrawn => '撤回了一則訊息';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param}撤回了一則訊息';
	@override String get offline => '離線';
	@override String get online => '在線';
	@override String paramAlreadyExist({required Object param}) => '${param}已經存在';
	@override String get pin => '置頂';
	@override String get pinned => '已置頂';
	@override String get rating => '評級';
	@override String readAgreeParam({required Object param}) => '已經閱讀並同意${param}';
	@override String get remindMeLater => '下次再說';
	@override String get quickReplyManage => '管理快捷回覆';
	@override String get quickReplyEmpty => '暫無快捷回覆，點選右下角新增';
	@override String get quickReplyDuplicate => '內容已存在';
	@override String quickReplyMaxReached({required Object max}) => '最多 ${max} 條';
	@override String get quickReplyHint => '輸入內容...';
	@override String get muteMember => '禁言成員';
	@override String get unmuteMember => '取消禁言';
	@override String get muted => '已禁言';
	@override String mutedFor({required Object label}) => '已被禁言 ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} 分鐘';
	@override String muteUnitHours({required Object count}) => '${count} 小時';
	@override String muteUnitDays({required Object count}) => '${count} 日';
	@override String get youAreMuted => '你已被設定禁言';
	@override String youAreMutedWithTime({required Object minutes}) => '你已被禁言，剩餘 ${minutes} 分鐘';
	@override String get repliedAt => '回覆於';
	@override String get reply => '回覆';
	@override String get resendCode => '重發驗證碼';
	@override String get revoke => '收回';
	@override String get scanQrCodeBusinessCard => '掃一掃名片';
	@override String get scanQrEntry => '掃一掃';
	@override String get privateChat => '私訊';
	@override String get sendFriendRequest => '傳送新增好友申請';
	@override String get sendMsgRejected => '訊息已發出，但被對方拒收了。';
	@override String get sendMessage => '發訊息';
	@override String get sendTo => '傳送給';
	@override String get send => _root.common.buttonSend;
	@override String get sending => '正在傳送...';
	@override String get socialProfile => '社交資料';
	@override String get sureOpenTheFile => '確定要開啟檔案嗎？';
	@override String get titleMessage => '訊息';
	@override String get unpin => '取消置頂';
	@override String get userData => '使用者資料';
	@override String get video => '影片';
	@override String get videoMessage => '[影片]';
	@override String get viewAttachments => '瀏覽附件';
	@override String get viewLargeImage => '檢視大圖';
	@override String get voice => '語音';
	@override String get voiceMessage => '語音訊息';
	@override String get youWithdrewAMessage => '你撤回了一則訊息';
	@override String get formatCheck => '格式檢查';
	@override String get featureRequest => '功能請求';
	@override String get chatResend => '重新傳送';
	@override String get releaseConvertToText => '放開 轉文字';
	@override String get voiceReleaseCancelSend => '放開 取消傳送';
	@override String get voiceReleaseCancel => '放開 取消';
	@override String get voiceSlideHint => '上滑 取消 / 轉文字';
	@override String get convertToText => '轉文字';
	@override String get profileExportProfile => '匯出資料';
	@override String get momentsSend => '傳送';
	@override String get loginExpiredMessage => '登入過期，請重新登入';
	@override String get alipayLoginInterrupted => '支付寶登入流程被系統中斷，請重試';
	@override String get customImage => '自訂圖片';
	@override String get burnAfterReading => '閱後即焚';
	@override String get burnReadBadge => '閱後';
	@override String get goodReadability => '可讀性良好';
	@override String get profileCompleteness => '資料完善度';
	@override String get tagStatistics => '標籤統計';
	@override String get unsupportedMessageType => '不支援的訊息類型';
	@override String get passwordMismatch => '兩次密碼不一致';
	@override String get pleaseTryAgainLater => '請稍後重試';
	@override String get historyUnavailable => '歷史訊息暫不可用';
	@override String get historyUnavailableHint => '伺服器端歷史歸檔未開啟或暫不可用，點擊重試重新同步';
	@override String get momentsRecordVideo => '拍攝影片';
	@override String get momentsVisibilityPrivate => '僅自己';
	@override String get momentsMediaTooManyImages => '最多隻能選擇 9 張圖片';
	@override String get momentsMediaTooManyVideos => '最多隻能選擇 1 個影片';
	@override String get momentsMediaMixedImageAndVideo => '圖片和影片不能同時釋出';
	@override String get momentsReplyPrefix => '回覆 @';
	@override String get momentsReplySeparator => '：';
	@override String get momentsReplyingTo => '正在回覆 @{name}';
	@override String get sendNewMessage => '傳送新訊息';
	@override String get markRead => '標記已讀';
	@override String get markUnread => '標記未讀';
	@override String get manualPendingBadge => '待處理';
	@override String get cancelManualPending => '取消待處理';
	@override String get manualPendingOff => '非待處理';
	@override String manualPendingConflict({required Object param}) => '伺服器目前狀態：${param}';
	@override String get pleaseEnterSignature => '請輸入個人簽名';
	@override String get exportProfile => '匯出資料';
	@override String get setSignature => '設定個性簽名';
	@override String get setAvatar => '設定頭像';
	@override String fastForward({required Object seconds}) => '快進 ${seconds}秒';
	@override String get messageId => '訊息 ID';
	@override String get chatType => '聊天類型';
	@override String get deletingMessage => '正在刪除...';
	@override String get deletingLocalMessage => '正在刪除本地訊息...';
	@override String get quickReplyReceived => '已收到';
	@override String get quickReplyThanks => '謝謝';
	@override String get quickReplyWait => '請稍候';
	@override String groupCategoryGroupCount({required Object count}) => '${count} 個群聊';
	@override String get groupAlbumCreateTitle => '新建群相簿';
	@override String get groupAlbumCreated => '相簿已建立';
	@override String get profileCompleted => '資料已完善！';
	@override String profileProgress({required Object percent}) => '${percent}% 已完成';
	@override String createdAtLabel({required Object time}) => '建立時間: ${time}';
	@override String expiredAtLabel({required Object time}) => '過期時間: ${time}';
	@override String get myReceivedTab => '我接收的';
	@override String orderStatusLabel({required Object status}) => '狀態: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => '建立時間: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => '支付時間: ${time}';
	@override String get orderStatusPending => '待付款';
	@override String get orderStatusPaid => '已付款';
	@override String get orderStatusRefunded => '已退費';
	@override String get orderStatusExpired => '已過期';
	@override String get defaultFileName => '檔案';
	@override String get fileUrlInvalid => '檔案連結無效';
	@override String get e2eeStatusAvailable => '已啟用';
	@override String get e2eeGenerateNewKey => '生成新金鑰';
	@override String get e2eeGenerateNewKeyDesc => '生成新的 E2EE 金鑰對（舊訊息將無法解密）';
	@override String get e2eeActivated => '已啟用';
	@override String get e2eeCreatedAtLabel => '建立時間';
	@override String get e2eeGeneratingKey => '正在生成金鑰，請稍候...';
	@override String get e2eeNewKeyGenerated => '新的 E2EE 金鑰對已生成！';
	@override String get webFeatureMultiDevice => '多裝置同步';
	@override String get webFeatureMultiDeviceDesc => '在手機和電腦之間無縫切換，訊息實時同步';
	@override String get webFeatureE2EE => '端對端加密';
	@override String get webFeatureE2EEDesc => '所有訊息都經過端對端加密，確保隱私安全';
	@override String get webFeatureFileTransfer => '檔案傳輸';
	@override String get webFeatureFileTransferDesc => '拖拽即可傳送檔案，支援各種格式';
	@override String get webQRStatusWaiting => '開啟 ImBoy 手機版 > 訊息 > 右上角掃一掃';
	@override String get webQRStatusScanned => '請在手機上點選"確認登入"';
	@override String get webQRStatusVerifying => '正在驗證...';
	@override String get webQRStatusExpired => '請點選重新整理重新掃碼';
	@override String get e2eeErrInvalidFormat => '訊息格式錯誤，加密失敗';
	@override String get e2eeRecreatingKey => '正在重新建立金鑰...';
	@override String get e2eeKeyRecreated => '金鑰已重新建立';
	@override String get e2eeRecoveryNewDeviceTitle => '檢測到新裝置登入';
	@override String get e2eeRecoveryNewDeviceBody => '為保護訊息安全，本裝置已產生新的端對端加密金鑰。\n歷史訊息使用舊裝置的金鑰加密，需先恢復金鑰才能查看。你可以透過「本機備份匯入」恢復。';
	@override String get e2eeRecoveryDecryptFailedTitle => '無法解密此訊息';
	@override String get e2eeRecoveryDecryptFailedBody => '此訊息由其他裝置的金鑰加密。\n\n若你更換了裝置或重新安裝了應用，請恢復加密金鑰後再檢視歷史訊息。';
	@override String get e2eeRecoveryLater => '稍後';
	@override String get e2eeRecoveryGoRecover => '去恢復';
	@override String get e2eeRecoveryBannerText => '檢測到加密歷史訊息，需恢復金鑰後才能檢視，點選前往恢復';
	@override String get liveRoomCreateTitle => '建立直播間';
	@override String get liveRoomCreating => '建立中...';
	@override String get liveRoomWatch => '觀看直播';
	@override String get switchToVoiceInput => '切換到語音輸入';
	@override String get switchToKeyboardInput => '切換到鍵盤輸入';
	@override String get extraItems => '附加項';
	@override String get messageInputHint => '說點什麼...';
	@override String get invalidMessageType => '[不支援的訊息]';
	@override String get encryptedMessagePlaceholder => '[加密訊息]';
	@override String get e2eeDecryptStoreUnavailable => '暫時無法存取加密儲存，未能解密此訊息；請重新啟動應用程式後重試';
	@override String get invalidMessagePlaceholder => '[無效訊息]';
	@override String get videoCallPlaceholder => '[視訊通話]';
	@override String get voiceCallPlaceholder => '[語音通話]';
	@override String get notFriendCannotSend => '非好友關係，無法發送訊息';
	@override late final Translations$chat$inbox$zh_Hant inbox = Translations$chat$inbox$zh_Hant.internal(_root);
	@override String get multiSelect => '多選';
	@override String multiSelectCount({required Object count}) => '已選 ${count} 條';
	@override String multiSelectLimit({required Object count}) => '最多選擇 ${count} 條訊息';
	@override String get multiSelectUnavailable => '該訊息不支援多選';
	@override String get multiSelectCancel => '取消';
	@override String get multiSelectDeselectAll => '全不選';
	@override String get multiSelectForwardEach => '逐條轉發';
	@override String get multiSelectForwardBundle => '合併轉發';
	@override String get multiSelectExport => '匯出';
	@override String get exportE2eeConfirmTitle => '導出加密會話';
	@override String get exportE2eeConfirmBody => '導出的內容將離開加密環境，任何獲得該檔案的人都能讀取。';
	@override String get exportConfirmOk => '仍要導出';
	@override String get exportConfirmCancel => '取消';
	@override String get exportShared => '已分享';
	@override String get exportFailed => '導出失敗';
	@override String get exportNothingToExport => '沒有可導出的消息';
	@override String get exportPlaceholderImage => '[圖片]';
	@override String get exportPlaceholderVoice => '[語音]';
	@override String get exportPlaceholderVideo => '[影片]';
	@override String get exportPlaceholderFile => '[檔案]';
	@override String get exportPlaceholderLocation => '[位置]';
	@override String get exportPlaceholderExpression => '[表情]';
	@override String get exportPlaceholderMessage => '[消息]';
	@override String get exportLabelConversation => '會話';
	@override String get exportLabelExportedAt => '導出時間';
	@override String get exportLabelCount => '條數';
	@override String get exportHtmlTitle => 'IMBoy 聊天記錄';
	@override String get exportHtmlLang => 'zh-Hant';
	@override String get unknownSender => '未知發送者';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name}（${size}）';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds}″';
	@override String get bundleInvalidOrEmpty => '聊天記錄無效或為空';
	@override String bundleForwardedBy({required Object name}) => '由 ${name} 轉發';
	@override String get retrySubmitted => '已提交重試，正在等待確認。';
	@override String get retryAwaitingConfirmation => '傳送結果尚未確認，請勿重複傳送。';
	@override String get chatStatusOutcomeUnknown => '本次遭拒，傳送結果待確認';
	@override String get e2eeMsgBeforeDevice => '此訊息傳送於本裝置加入之前，無法在本裝置顯示';
	@override String get e2eeMsgBeforeDeviceTapHint => '該訊息加密時未包含本裝置（如換裝置前的歷史訊息），無法在此解密；不影響本裝置收發的新訊息';
}

// Path: common
class Translations$common$zh_Hant extends Translations$common$zh_CN {
	Translations$common$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get about => '關於';
	@override String get aboutApp => '關於應用';
	@override String get accept => '同意';
	@override String get acceptFriendRequest => '通過好友驗證';
	@override String get addFriend => '新增朋友';
	@override String get dataNotFound => '頁面資料不存在或已失效';
	@override String get smallChange => '零錢';
	@override String get addTag => '新增標籤';
	@override String get addToContacts => '新增到通訊錄';
	@override String get addToDenylist => '加入黑名單';
	@override String get added => '已新增';
	@override String get addedToDenylistTips => '已加入黑名單，你將不再收到對方的訊息';
	@override String get all => '所有';
	@override String get allTime => '所有時間';
	@override String get allTypes => '所有類型';
	@override String get allowSearchMe => '允許搜尋我';
	@override String get allowedBeSearched => '最近新註冊且允許被搜尋到的朋友';
	@override String get appSizeTips => '包含應用程式執行所需的檔案，包括 APK 檔案、最佳化的編譯器輸出，以及解壓縮的原生函式庫。';
	@override String get applyAddFriend => '申請新增好友';
	@override String get awaitingVerification => '等待驗證';
	@override String get buttonAccomplish => '已完成';
	@override String get buttonAdd => '新增';
	@override String get buttonBack => '回上一頁';
	@override String get bindMobileAndEmailTips => '綁定手機號和郵箱，讓你的帳號更安全';
	@override String get bindNow => '立即綁定';
	@override String get buttonCancel => '取消';
	@override String get buttonCreate => '建立';
	@override String get phoneInputHint => '請輸入手機號';
	@override String get buttonMore => '查看更多';
	@override String get buttonRefresh => '重新整理';
	@override String get buttonClose => '關閉';
	@override String get buttonConfirm => '確認';
	@override String get buttonContinue => '繼續';
	@override String get buttonGotIt => '我知道了';
	@override String get buttonCopy => '複製';
	@override String get buttonDelete => '刪除';
	@override String get buttonLogout => '登出';
	@override String get buttonOk => '確定';
	@override String get buttonRetry => '重試';
	@override String get buttonSave => '儲存';
	@override String get buttonSelectFromAlbum => '從相簿選擇';
	@override String get buttonSend => '傳送';
	@override String get buttonTakingPictures => '拍攝照片';
	@override String get cacheTips => '快取是使用應用過程中產生的暫時資料，清理快取不會影響你的正常使用。';
	@override String get callDuration => '通話時長';
	@override String get callEnded => '通話已結束';
	@override String get calling => '正在通話';
	@override String get returnToCall => '返回當前通話';
	@override String get callInProgressHint => '通話進行中，無法發起新的通話';
	@override String get networkUnstable => '網路不穩定';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => '操作已完成';
	@override String get save => _root.common.buttonSave;
	@override String get reset => '重設';
	@override String get clear => '清除';
	@override String saveTag({required Object count}) => '儲存標籤 (${count})';
	@override String get cancelLogoutBody => '此帳號處於註銷反悔期，若登入成功則視作終止註銷流程。如需繼續註銷，請在註銷申請提交後的 15 天內不要登入 IMBoy。';
	@override String get cancelLogoutTitle => '是否終止註銷流程？';
	@override String get cancelled => '已撤銷';
	@override String get chatSettingBackground => '聊天背景圖';
	@override String get chatSettingPinnedSuccess => '置頂成功';
	@override String get chatSettingUnpinnedSuccess => '取消置頂';
	@override String get chatSettings => '聊天設定';
	@override String get chatStatusFailed => '傳送失敗';
	@override String get chatErrorInDenylist => '對方已將你加入黑名單';
	@override String get checkForUpdates => '檢查更新';
	@override String get clearAll => '全部清除';
	@override String get clearChatRecord => '清空聊天記錄';
	@override String get complaintSuccess => '投訴已提交';
	@override String get complaintFailed => '投訴失敗，請稍後再試';
	@override String get confirmDeleteChatRecord => '確定刪除聊天記錄嗎？';
	@override String get confirmRecoverSuccess => '密碼修改成功。';
	@override String get contactSetting => '通訊錄設定';
	@override String get contactTags => '通訊錄標籤';
	@override String get contactInfoNotSynced => '聯絡人資訊未同步';
	@override String get continueDownloading => '繼續下載';
	@override String get copy => '複製';
	@override String get createGroupF2fConfirmTips => '這些朋友也將進入群組聊天';
	@override String get createGroupF2fTips => '和身邊的朋友輸入同樣的四個數字，進入同一個群組聊天';
	@override String get f2fSecretCode => '暗號';
	@override String f2fEnteringGroup({required Object count}) => '${count} 人已加入群組聊天';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => '刪除後無法恢復，確定要刪除這則收藏嗎？';
	@override String get deleteContact => '刪除聯絡人';
	@override String get deleteForEveryone => '刪除所有人的訊息';
	@override String get deleteForMe => '刪除我的訊息';
	@override String get deleteTagTips => '刪除標籤後，標籤中的聯絡人不會被刪除';
	@override String get deleteThisDevice => '刪除該裝置';
	@override String get deleteThisDeviceTips => '刪除後，下次在該裝置登入時需要進行安全驗證。';
	@override String get denylistNoteDesc => '被封鎖的使用者無法給你傳送訊息，也無法檢視你的動態。點擊使用者可以檢視詳情。';
	@override String get denylistNoteTitle => '黑名單說明';
	@override String get details => '詳情';
	@override String get deviceDetails => '裝置詳情';
	@override String get downloaded => '已下載';
	@override String get edit => '編輯';
	@override String get editTag => '編輯標籤';
	@override String errorEmptyDirectory({required Object param}) => '${param} 為空';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param} 是無效的';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => '${param} 長度必須在 ${min} 和 ${max} 之間';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => '密碼錯誤';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param} 是必須的';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => '回饋建議';
	@override String get feedbackContentRequired => '回饋內容不能為空';
	@override String get feedbackDetails => '回饋建議明細';
	@override String get feedbackSuccessMsg => '你的回饋問題我們已經收到了，會盡快處理！';
	@override String get followSystemTips => '開啟後，將跟隨系統開啟或關閉深色模式';
	@override String get themeBrowserLocalOnly => '主題設定僅儲存在目前瀏覽器，不會同步至其他裝置。';
	@override String get genderUpdateFailed => '性別設定失敗，請重試';
	@override String get groupAnnouncement => '群組公告';
	@override String get groupFileUploadSuccess => '檔案上傳成功';
	@override String get groupFileUploadFailed => '檔案上傳失敗，請稍後重試';
	@override String groupFileUploadRetry({required Object name}) => '重試上傳「${name}」';
	@override String get groupFileDeleteSuccess => '檔案已刪除';
	@override String get groupFileDeleteFailed => '刪除失敗，請稍後重試';
	@override String get groupFileUploadTooltip => '上傳檔案';
	@override String get groupFileSearch => '搜尋群檔案';
	@override String get groupFileReadFailed => '檔案讀取失敗，請重試';
	@override String get groupFileDeleteTitle => '刪除群檔案';
	@override String groupFileDeleteConfirm({required Object name}) => '確定刪除檔案「${name}」嗎？';
	@override String get groupFileImageLoadFailed => '圖片載入失敗';
	@override String get groupFileOpenFailed => '無法開啟檔案連結';
	@override String get groupFileCategoryAll => '所有';
	@override String get groupFileSearchEmpty => '未找到匹配檔案';
	@override String get groupFileAudioLoadFailed => '音訊載入失敗';
	@override String get groupFileAudioLoading => '音訊載入中...';
	@override String groupQrcodeTips({required Object days, required Object date}) => '該二維碼 ${days} 天內（${date} 前）有效，重新進入將更新';
	@override String get helpDocument => '說明檔案';
	@override String incomingCall({required Object param}) => '${param} 來電';
	@override String get installNow => '立即安裝';
	@override String iosAppIdUnknown({required Object param}) => 'AppStore 未上架或 AppID[${param}]不存在';
	@override String get koKr => '韓語（韓國）';
	@override String get languageSetting => '語言設定';
	@override String get lastActiveTips => '當裝置處於安全狀態時，會自動延長登入時間以保持朋友訊息的即時收發，此時會更新最近活躍時間。';
	@override String get lastSeenJustNow => '剛剛上線';
	@override String get lastSeenLongTimeAgo => '很久以前上線';
	@override String lastSeenMonthsAgo({required Object param}) => '${param}個月前';
	@override String get loadError => '載入失敗，請重試';
	@override String get loadMore => '載入更多';
	@override String get loading => '載入中';
	@override String get locationMessage => '位置訊息';
	@override String get loginDeviceManagementTips => '你的帳號在以下裝置中登入過，你可以刪除裝置，刪除後在該裝置登入時需進行安全驗證。';
	@override String get logoutFailed => '退出登入失敗';
	@override String get messageCall => '發訊息';
	@override String get messageContent => '訊息內容';
	@override String get messageRevoked => '訊息已撤回';
	@override String get quoteMessageNotAvailable => '引用的訊息不可用';
	@override String get quoteMessageUnavailable => '無法取得這則引用訊息，可能已過期或不在目前可存取的歷史中，請重試或向傳送者確認';
	@override String get quoteMessageAuthorizationUnavailable => '暫時無法確認這則歷史訊息的存取權限，請稍後重試或聯絡對話管理員';
	@override String get quoteMessageExpired => '引用的訊息已過期，無法恢復；請向傳送者確認內容';
	@override String get quoteMessageForbidden => '你沒有權限檢視這則引用訊息，請聯絡對話管理員確認權限';
	@override String get quoteMessageLoadFailed => '引用訊息載入失敗，請檢查網路後再次點擊重試';
	@override String get quoteMessageUndecryptable => '本裝置無法解密這則引用訊息，請重試或請傳送者重新傳送';
	@override String get microphone => '麥克風';
	@override String get microphonePermissionNotObtained => '未獲取麥克風權限';
	@override String get moreInfo => '更多資訊';
	@override String get nearbyPeopleTips => '和附近的人交換聯絡方式，結交新朋友';
	@override String get needContinueWorkHard => '需要繼續加油';
	@override String networkErrorWithAction({required Object param}) => '${param}失敗，請檢查網路連接';
	@override String get networkException => '網路連接異常';
	@override String get errorNetwork => '網路錯誤';
	@override String get networkExceptionPlaseNeedNetworkToViewData => '網路狀態異常，需要開啟網路才能夠檢視資料';
	@override String get newVersionDetected => '檢測到新版本';
	@override String newVersionDetectedWithVersion({required Object param}) => '檢測到新版本 ${param}';
	@override String get nextStep => '下一個步驟';
	@override String get nicknameEmojiOnlyError => '暱稱不能僅包含表情符號';
	@override String get nicknameEmptyError => '暱稱不能為空';
	@override String get nicknameLengthError => '暱稱長度應在 2-24 個字元之間';
	@override String get nicknameSensitiveWordError => '暱稱包含敏感詞，請重新輸入';
	@override String get nicknameUpdateFailed => '暱稱修改失敗，請重試';
	@override String get nicknameWhitespaceError => '暱稱不能僅包含空白字元';
	@override String get noAvatar => '無頭像';
	@override String get noBarcodeFound => '未找到條碼！';
	@override String get noContacts => '無聯絡人';
	@override String get noConversationMessages => '無會話訊息';
	@override String get noData => '暫無資料';
	@override String get noMembersInCurrentTag => '目前標籤無成員';
	@override String get noNewFriends => '沒有新的好友';
	@override String get noPermission => '沒有權限';
	@override String get noReply => '暫無回覆';
	@override String get noUpdateDescription => '無更新說明';
	@override String get notAuthorizedLatLong => '你還沒有授權獲取經緯度';
	@override String get notLoggedIn => '未登入';
	@override String get notBad => '還不錯';
	@override String get notBound => '未綁定';
	@override String get notFilled => '未填寫';
	@override String get notInstallAnyMapApp => '你沒有安裝任何地圖應用哦';
	@override String get notReceiveCoeQ => '沒有收到驗證碼？';
	@override String get notSet => '未設定';
	@override String get notTurnedLocationService => '你還沒有開啟位置服務';
	@override String get nowNewVersion => '未檢測到新版本';
	@override String get offlineNotification => '下線通知';
	@override String get operationFailedAgainLater => '操作失敗，請稍後重試';
	@override String get pauseDownloading => '暫停下載';
	@override String get peerNoResponse => '對方無應答...';
	@override String get permissionAcquisitionFailed => '權限獲取失敗';
	@override String get personalCard => '個人卡片';
	@override String get personalInformation => '個人資訊';
	@override String get pinCodeFillTips => '請把方格填滿';
	@override String get profileSettings => '資料設定';
	@override String get reEdit => '重新編輯';
	@override String get regionSearchHint => '按地區名稱搜尋';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => '已選 ${region}（第 ${level} 級）：可直接點右上角完成，也可繼續選擇下一級';
	@override String get releaseFingerCancelSending => '鬆開手指，取消傳送';
	@override String get removeContactFromTag => '從標籤中移除聯絡人';
	@override String get removeMember => '移出成員';
	@override String get atMentionYouTag => '[提及你]';
	@override String get atMentionLeftMember => '@已退群成員';
	@override String get muteNotifications => '訊息免打擾';
	@override String get muteNotificationsHint => '開啟後不會收到新訊息提醒，但仍可在會話列表看到未讀';
	@override String get revokeExpired => '超過 2 分鐘，無法撤回';
	@override String get quickReplyAddTitle => '新增快捷回覆';
	@override String get quickReplyEditTitle => '編輯快捷回覆';
	@override String get removeAdmin => '取消管理員';
	@override String get setAdminConfirm => '確定要將此成員設為管理員嗎？';
	@override String get removeAdminConfirm => '確定要取消此成員的管理員身分嗎？';
	@override String get unmuteMemberConfirm => '確定要取消禁言此成員嗎？';
	@override String get kickMemberConfirm => '確定要將此成員移出群聊嗎？';
	@override String get setAdminSuccess => '已設為管理員';
	@override String get setAdminFailed => '設定管理員失敗';
	@override String get removeAdminSuccess => '已取消管理員';
	@override String get removeAdminFailed => '取消管理員失敗';
	@override String get muteMemberSuccess => '已禁言';
	@override String get muteMemberFailed => '禁言失敗';
	@override String get unmuteMemberSuccess => '已取消禁言';
	@override String get unmuteMemberFailed => '取消禁言失敗';
	@override String get kickMemberSuccess => '已移出群聊';
	@override String get kickMemberFailed => '移出群聊失敗';
	@override String get notMuted => '未禁言';
	@override String get muteDuration => '禁言時長';
	@override String get muteDuration1hour => '1 小時';
	@override String get muteDuration1day => '1 天';
	@override String get muteDuration7days => '7 天';
	@override String get muteDuration5min => '5分鐘';
	@override String get muteDuration10min => '10分鐘';
	@override String get muteDuration30min => '30分鐘';
	@override String get muteDuration30days => '30 天';
	@override String muteUnitSeconds({required Object count}) => '${count} 秒鐘';
	@override String get throttleWarning => '操作頻率過高，請稍後再試';
	@override String throttleRetryAfter({required Object seconds}) => '操作頻率過高，請 ${seconds} 秒後再試';
	@override String get mutedCannotSend => '禁言期間無法傳送訊息';
	@override String get resetFilters => '重設篩選';
	@override String get saveQrCode => '儲存二維碼';
	@override String get saveSuccess => '儲存成功';
	@override String get scanQrcodeAddFriend => '掃一掃上面的二維碼圖案，加我為好友';
	@override String get search => '搜尋';
	@override String get searchScope => '搜尋範圍';
	@override String get searchAll => '全部訊息';
	@override String get searchChatContent => '搜尋聊天內容';
	@override String get searchChatRecord => '搜尋聊天記錄';
	@override String get searchError => '搜尋錯誤';
	@override String get searchHint => '輸入關鍵詞搜尋訊息';
	@override String get searchHistory => '搜尋記錄';
	@override String get searchLocation => '搜尋地點';
	@override String get searchMessagesHint => '搜尋聊天內容';
	@override String get searchNoFound => '搜尋結果為空 :(';
	@override String get searchNoResults => '無搜尋結果';
	@override String get noSearchHistory => '暫無搜尋記錄';
	@override String get searchResults => '搜尋結果';
	@override String get selectAll => '全選';
	@override String get selectContacts => '選擇通訊錄';
	@override String get selectedRegion => '已選地區';
	@override String get sendMsgNotFriendTips => '對方開啟了好友驗證，你還不是他（她）好友。請先傳送好友驗證請求，對方驗證通過後，才能聊天。';
	@override String get share => '分享出去';
	@override String get slideUpCancelSending => '手指上滑，取消傳送';
	@override String get storagePermissionNotObtained => '未獲取儲存權限';
	@override String get submittedAt => '提交於';
	@override String get sureDeleteData => '確認刪除嗎？刪除後不可恢復。';
	@override String get sureDeleteGroupChatRecord => '確定刪除群組的聊天記錄嗎？';
	@override String get switchEnvironment => '切換環境';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		other: '${n}天前',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		other: '${n}小時前',
	);
	@override String get timeJustNow => '剛剛';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		other: '${n}分鐘前',
	);
	@override String get tipConnectDesc => '無網路';
	@override String tipConnectDescWithParen({required Object param}) => '（${param}）';
	@override String tipDeleteContact({required Object param}) => '將聯絡人「${param}」刪除，同時刪除與該聯絡人的聊天記錄';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => '佔裝置 ${param1}% 儲存空間（${param2}）';
	@override String get tipDraft => '草稿內容';
	@override String get tipFailed => '操作失敗！';
	@override String get tipSuccess => '操作已完成！';
	@override String get tipTips => '小貼士';
	@override String get titleContact => '通訊錄';
	@override String get today => '今日';
	@override String get unknown => '不明';
	@override String get unknownMessage => '未知訊息';
	@override String get updateLog => '更新記錄';
	@override String get updateNow => '立刻更新';
	@override String get uploading => '上傳中';
	@override String get uploadSuccess => '上傳成功';
	@override String get uploadFailed => '上傳失敗';
	@override String get userDataTips => '包含應用執行時必要的檔案，以及聊天訊息、好友關係等所有記錄資料。';
	@override String get userDisabledOrDeleted => '使用者被停用或已刪除';
	@override String get userNotExist => '使用者不存在';
	@override String get version => '軟體版本';
	@override String get videoCall => '影片通話';
	@override String get viewAllGroupMember => '檢視全部群組成員';
	@override String get voiceCall => '語音通話';
	@override String get groupCall => '群通話';
	@override String get callDisconnected => '通話已斷開';
	@override String get connecting => '連接中…';
	@override String get voiceInputNotImplemented => '語音輸入功能暫無實現';
	@override String get waitingDownload => '等待下載';
	@override String get waitingPeerAccept => '等待對方接受邀請...';
	@override String get warning => '警告：';
	@override String get webpageLoading => '網頁載入中...';
	@override String get yesterday => '昨日';
	@override String get confirmRemoveFromDenylist => '確認將此使用者移出黑名單？';
	@override String get buttonRemove => '移除';
	@override String get removedFromDenylist => '已移出黑名單';
	@override String get newEmailAddress => '新郵箱地址';
	@override String get emailAddress => '郵箱地址';
	@override String get enterEmailAddress => '請輸入郵箱地址';
	@override String get getVerificationCode => '獲取驗證碼';
	@override String get confirmChange => '確認更換';
	@override String get verificationCodeSentToEmail => '驗證碼將傳送至該郵箱，請在有效期內完成驗證';
	@override String get verificationCodeSentToMobile => '驗證碼將傳送至該手機，請在有效期內完成驗證';
	@override String get sendFailed => '傳送失敗';
	@override String get forceOffline => '下線';
	@override String get forceDeviceOffline => '讓該裝置下線';
	@override String get forceDeviceOfflineConfirm => '將向該裝置傳送下線指令，確認繼續？';
	@override String get confirmForceOffline => '確認下線';
	@override String get forceOfflineCommandSent => '已傳送下線指令';
	@override String get feedbackSlogan => '你的建議是我們改進的動力';
	@override String get newFeedback => '新建回饋';
	@override String get feedbackHistory => '回饋記錄';
	@override String get confirmDelete => '確認刪除';
	@override String get verificationCode => '驗證碼';
	@override String get feedbackContent => '回饋內容';
	@override String get officialReply => '官方回覆';
	@override String get setPasswordSecurityTips => '為了提升帳號安全，同時防止因無法獲取驗證碼導致無法登入，請設定登入密碼。';
	@override String get locationHidden => '已隱藏你的位置';
	@override String get locationVisible => '已顯示你的位置';
	@override String get noNearbyPeople => '暫無附近的人';
	@override String get clickSearchButtonToFind => '點擊上方的搜尋按鈕搜尋附近的人';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => '功能開發中...';
	@override String get addedToDenylist => '已加入黑名單';
	@override String get groupAnnouncementPublish => '發布公告';
	@override String get pleaseEnterAnnouncementContent => '請輸入公告內容';
	@override String get selectExpirationDateOptional => '選擇有效期（可選）';
	@override String get groupAnnouncementDeleteConfirm => '確定要刪除這則公告嗎？';
	@override String get groupAnnouncementDelete => '刪除';
	@override String get groupAnnouncementLoadFailed => '公告載入失敗，請稍後重試';
	@override String get groupAnnouncementPublishFailed => '公告發布失敗';
	@override String get groupAnnouncementPublishSuccess => '公告已釋出';
	@override String get groupAnnouncementDeleteFailed => '公告刪除失敗';
	@override String get groupAnnouncementDeleteSuccess => '公告已刪除';
	@override String get privacyClearChatHistory => '清除聊天記錄';
	@override String get privacyClearChatHistoryConfirm => '確定要清除所有聊天記錄嗎？此操作不可恢復。';
	@override String get privacyLogoutAccountConfirm => '確定要註銷帳號嗎？此操作將永久刪除你的帳號和所有資料，且不可恢復。';
	@override String get privacySettings => '隱私設定';
	@override String get searchSettings => '搜尋設定';
	@override String get allowSearchByAccount => '允許通過帳號搜尋';
	@override String get allowSearchByAccountDesc => '其他使用者可以通過你的帳號找到你';
	@override String get allowAddByPhone => '允許通過手機號新增';
	@override String get allowAddByPhoneDesc => '其他使用者可以通過你的手機號新增你為好友';
	@override String get allowAddByQR => '允許通過二維碼新增';
	@override String get allowAddByQRDesc => '其他使用者可以通過掃描你的二維碼新增你為好友';
	@override String get statusSettings => '狀態設定';
	@override String get showOnlineStatus => '顯示上線狀態';
	@override String get showOnlineStatusDesc => '關閉後，好友看不到你的上線狀態和最後上線時間；訊息傳送不受影響';
	@override String get allowNearbyVisible => '附近的人可見';
	@override String get dataSettings => '資料設定';
	@override String get clearChatRecords => '清除聊天記錄';
	@override String get clearChatRecordsDesc => '清除所有聊天記錄，此操作不可恢復';
	@override String get deleteAccountAction => '註銷帳號';
	@override String get deleteAccountActionDesc => '永久刪除帳號和所有資料，此操作不可恢復';
	@override String get chatHistoryCleared => '聊天記錄已清除';
	@override String get chatDeleteMessage => '刪除訊息';
	@override String get chatCopy => '複製';
	@override String get chatSaveImage => '儲存圖片';
	@override String get chatDeleteLocalOnly => '僅刪除本地';
	@override String get chatDeleteFailed => '刪除失敗';
	@override String get chatNetworkErrorDeleteLocal => '網路連接失敗，是否僅刪除本地訊息？';
	@override String get chatDeleteConfirm => '確定要刪除這則訊息嗎？此操作無法撤銷。';
	@override String get chatDeleteOnlyLocal => '僅在你這裡刪除，對方仍可見';
	@override String get chatDeleteAll => '從所有人的聊天中刪除，無法撤銷';
	@override String get chatInitFailed => '聊天初始化失敗';
	@override String get cameraShootFailed => '拍攝失敗';
	@override String get cameraCapture => '拍攝';
	@override String get cameraModePhoto => '照片';
	@override String get cameraModeVideo => '影片';
	@override String get cameraRetake => '重拍';
	@override String get cameraUse => '使用';
	@override String get cameraNoDevice => '未偵測到可用的攝影機';
	@override String get avatarEditAvatar => '編輯頭像';
	@override String get backgroundUseCustomColor => '使用自訂顏色';
	@override String get backgroundOnlySolidColor => '僅適用於純色背景';
	@override String get backgroundSelectColor => '選擇顏色';
	@override String get profileShareProfile => '分享資料';
	@override String get tagClearAllConfirm => '確定要清空所有標籤嗎？';
	@override String get tagClearAll => '確認清空';
	@override String get audioPlayFailed => '播放失敗';
	@override String forcedOfflineByDevice({required Object device}) => '你已被裝置【${device}】強制下線';
	@override String get loadingTagDataFailed => '載入標籤資料失敗';
	@override String get pleaseEnterContent => '請輸入內容';
	@override String get comingSoon => '敬請期待';
	@override String get backgroundTransparency => '背景透明程度';
	@override String get defaultBackground => '預設背景';
	@override String get solidColorBackground => '純色背景';
	@override String get selectImageFailed => '選擇圖片失敗';
	@override String get locationSelectNotImplemented => '位置選擇功能暫未實現';
	@override String get selectLocationFailed => '選擇位置失敗';
	@override String get sendCardNotImplemented => '名片傳送功能暫未實現';
	@override String get voiceSendFailed => '語音傳送失敗';
	@override String get featureNotImplemented => '功能暫未實現';
	@override String get sendCollectionNotImplemented => '收藏傳送功能暫未實現';
	@override String get fileOpenNotImplemented => '檔案開啟功能暫未實現';
	@override String get fileShareNotImplemented => '檔案分享功能暫未實現';
	@override String get retrySuccess => '重試成功';
	@override String get deleteSuccess => '刪除成功';
	@override String get localDeleteSuccess => '本地刪除成功';
	@override String get localDeleteFailed => '本地刪除失敗';
	@override String get revokeSuccess => '收回成功';
	@override String get editContentCannotBeEmpty => '編輯內容不能為空';
	@override String get editSuccess => '編輯成功';
	@override String get enabled => '已開啟';
	@override String get disabled => '已關閉';
	@override String get fontSizeSettingUpdated => '字體大小設定已更新';
	@override String get fontSizeSetting => '字體大小設定';
	@override String get fontTooSmallMayAffect => '字體偏小，可能影響閱讀';
	@override String get dragSliderAdjustFontSize => '拖動滑塊調整字體大小';
	@override String get personalInfo => '個人資訊';
	@override String get nicknameNotSet => '未設定暱稱';
	@override String get basicInfo => '基本資訊';
	@override String get contactInfo => '聯絡資訊';
	@override String get editTags => '編輯標籤';
	@override String get quickActions => '快速操作';
	@override String get noNewFriendRequests => '暫時沒有新的好友申請';
	@override String get pleaseEnterVerificationMessage => '請輸入驗證訊息';
	@override String get unknownRegion => '未知地區';
	@override String get noCommonGroups => '暫無共同群組';
	@override String get noMoreInfo => '暫無更多資訊';
	@override String get verificationMessage => '驗證訊息';
	@override String burnEnabledMessage({required Object duration}) => '開啟後：訊息在被閱讀後 ${duration} 自動銷毀';
	@override String get burnDisabledMessage => '關閉後：訊息不會自動銷毀';
	@override String get noGroupAnnouncement => '暫無群組公告';
	@override String get featureComingSoon => '功能暫未實現';
	@override String get understood => '我懂了';
	@override String get noProblem => '沒問題';
	@override String get onMyWay => '馬上到';
	@override String get operationOptions => '操作選項';
	@override String get copyTextContent => '複製文字內容';
	@override String get shareWithOtherFriends => '分享給其他好友';
	@override String get addTagsToFavorites => '為收藏新增標籤';
	@override String get addRemarkToFavorites => '為收藏新增備註';
	@override String get deleteThisCollection => '刪除此收藏';
	@override String get changeSuccess => '更改成功';
	@override String get lengthOk => '長度符合';
	@override String get confirmNewPassword => '確認新密碼';
	@override String get validationPassed => '驗證通過';
	@override String get momentsContentHint => '寫點什麼...';
	@override String get momentsAddMedia => '新增媒體';
	@override String get momentsAllowUidsLabel => '允許可見 UID 列表（逗號分隔）';
	@override String get momentsNoData => '暫無動態';
	@override String get momentsDeleteConfirm => '確定刪除這條動態嗎？';
	@override String get momentsDeleteCommentConfirm => '確定刪除這條評論嗎？';
	@override String get momentsNotFound => '動態不存在或無許可權檢視';
	@override String get momentsContentOrMediaRequired => '內容或媒體至少填寫一項';
	@override String get momentsPublishFailed => '釋出失敗';
	@override String get momentsAllowComment => '允許評論';
	@override String get momentsNoComments => '暫無評論';
	@override String get momentsCommentFailed => '評論失敗，請稍後重試';
	@override String get momentsDeleteFailed => '刪除失敗，請稍後重試';
	@override String get momentsReportSubmitted => '舉報已提交';
	@override String get momentsReportFailed => '舉報失敗，請稍後重試';
	@override String get momentReportReasonSpam => '垃圾廣告';
	@override String get momentReportReasonHarassment => '騷擾霸凌';
	@override String get momentReportReasonPorn => '色情或不雅內容';
	@override String get momentReportReasonFraud => '欺詐詐騙';
	@override String get momentReportReasonInfringement => '侵權抄襲';
	@override String get momentReportReasonOther => '其他原因';
	@override String get momentReportReasonPrompt => '請選擇舉報原因';
	@override String get momentsLoadMoreComments => '載入更多評論';
	@override String get momentsUploadFailed => '媒體上傳失敗，請稍後重試';
	@override String get saveFailed => '儲存失敗';
	@override String get confirm => '確認';
	@override String get success => '執行成功';
	@override String get personalDisplay => '個人展示';
	@override String get personalSignature => '個性簽名';
	@override String get personalBackground => '個人背景';
	@override String get expression => '表情符號';
	@override String get extendedInfo => '擴展資訊';
	@override String get profession => '職業';
	@override String get shareFailed => '分享失敗';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => '${param} 格式資料已匯出並複製到剪貼簿';
	@override String get setRegion => '設定地區';
	@override String get deleteOperationAbnormal => '刪除操作異常，請重試';
	@override String get revoking => '正在收回...';
	@override String get editing => '正在編輯...';
	@override String get messageIdCannotBeEmpty => '訊息 ID 為空，無法操作';
	@override String get startRevokeMessageFlow => '開始撤回訊息流程';
	@override String get revokeMessageTracking => '撤回訊息追蹤';
	@override String get useNewActionMechanism => '使用新的 action 機制';
	@override String get revokeMessageSendResult => '撤回訊息傳送結果';
	@override String get revokeRequestSendComplete => '撤回請求傳送完成';
	@override String get revokeFailed => '撤回失敗';
	@override String get revokeMessageException => '撤回訊息異常';
	@override String get revokeOperationAbnormal => '撤回操作異常';
	@override String get startEditMessageFlow => '開始編輯訊息流程';
	@override String get editMessageTracking => '編輯訊息追蹤';
	@override String get newContent => '新內容';
	@override String get editMessageSendResult => '編輯訊息傳送結果';
	@override String get editRequestSendComplete => '編輯請求傳送完成';
	@override String get editFailed => '編輯失敗';
	@override String get editMessageException => '編輯訊息異常';
	@override String get editOperationAbnormal => '編輯操作異常';
	@override String get error => '錯誤';
	@override String get cannotOpenWebpage => '無法開啟網頁';
	@override String get selectImageFailedWithError => '選擇圖片失敗';
	@override String get reactionAdded => '已新增反應';
	@override String get reactionCancelled => '已取消反應';
	@override String get retryFailedPleaseCheckNetwork => '重試失敗，請檢查網路連接';
	@override String get retryAbnormal => '重試異常';
	@override String get deleteFailedPleaseTryAgain => '刪除失敗，請重試';
	@override String get deleteFailedPleaseCheckNetwork => '刪除失敗，請檢查網路連接';
	@override String get seconds => '秒鐘';
	@override String get settingFailedPleaseTryAgain => '設定失敗，請重試';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => '部分刪除成功：${success} 成功，${fail} 失敗';
	@override String get recordingCancelled => '錄音已取消';
	@override String get pullOfflineMessagesFailed => '拉取離線訊息失敗';
	@override String get pullOfflineMessagesAbnormal => '拉取離線訊息異常';
	@override String get logoutRequestFailedPleaseCheckNetwork => '登出請求失敗，請檢查網路連接';
	@override String get permissionOnlySupportAndroidAndIos => 'Permission 只支援 Android 和 iOS';
	@override String get retryingSend => '正在重試傳送...';
	@override String get quickReplyOk => '好';
	@override String get quickReplyOkThanks => '好的，謝謝';
	@override String get noDetailedInfo => '該使用者還沒有設定個人簽名等詳細資訊';
	@override String get noNewRegisteredUsers => '目前沒有新註冊的使用者 請稍後再來檢視';
	@override String get newRegisteredUsersTip => '這裡顯示最近註冊的使用者，你可以主動新增他們為好友';
	@override String get notificationFriendRequest => '好友請求';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} 請求新增你為好友';
	@override String get notificationGroupInvite => '群邀請';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} 邀請你加入群組 ${groupName}';
	@override String get youRevokedMessage => '你撤回了一則訊息';
	@override String get otherRevokedMessage => '對方撤回了一則訊息';
	@override String get networkFailureTryAgain => '網路故障，請重試！';
	@override String get networkNotAvailable => '目前網路不可用。';
	@override String get pleaseCheckNetworkConnection => '請檢查你的網路連接。';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => '暫無收藏內容，快去收藏一些有趣的訊息吧';
	@override String get fontPreviewText => '這是正文內容，你可以在這裡看到不同字體大小的顯示效果。';
	@override String get smaller => '縮小';
	@override String currentFontScale({required Object param1, required Object param2}) => '目前：${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => '效期至: ${time}';
	@override String get groupAlbumCreateFailed => '建立失敗，請稍後重試';
	@override String get groupAlbumDeleteTitle => '刪除群相簿';
	@override String groupAlbumDeleteConfirm({required Object name}) => '確定刪除相簿「${name}」嗎？';
	@override String get groupAlbumDeleted => '相簿已刪除';
	@override String get groupAlbumDeleteFailed => '刪除失敗，請稍後重試';
	@override String get groupAlbumRenameFailed => '更新失敗，請稍後重試';
	@override String get groupAlbumUploadTooltip => '上傳圖片';
	@override String get groupAlbumDeleteTooltip => '刪除相簿';
	@override String get groupAlbumNoAlbum => '暫無群相簿';
	@override String get groupAlbumPhotoReadFailed => '圖片讀取失敗，請重試';
	@override String get groupAlbumPhotoUploaded => '圖片上傳成功';
	@override String get groupAlbumPhotoUploadFailed => '圖片上傳失敗，請稍後重試';
	@override String groupAlbumUploadRetryFailed({required Object count}) => '重試上傳 ${count} 張失敗圖片';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '已上傳${success}張，${fail}張失敗';
	@override String get groupAlbumCreateTooltip => '新建相簿';
	@override String get groupAlbumPhotoBatchDeleteTitle => '批次刪除圖片';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => '確定刪除選中的 ${count} 張圖片嗎？';
	@override String get groupAlbumPhotoDeleteFailed => '刪除失敗，請稍後重試';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => '已刪除${count}張圖片';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => '已刪除${success}張，${fail}張刪除失敗';
	@override String get groupAlbumPhotoDeleteTitle => '刪除圖片';
	@override String get groupAlbumPhotoDeleteConfirm => '確定刪除這張圖片嗎？';
	@override String get groupAlbumPhotoDeleted => '圖片已刪除';
	@override String get groupAlbumPhotoBatchDeleteTooltip => '批次刪除';
	@override String get groupAlbumPhotoExitSelection => '退出選擇';
	@override String get groupAlbumPhotoOpenFailed => '無法開啟圖片連結';
	@override String get groupAlbumPhotoNotFound => '圖片不存在或已刪除';
	@override String get groupAlbumPhotoOpenExternal => '應用程式內開啟';
	@override String get groupAlbumPhotoCoverUpdated => '已設為相簿封面';
	@override String get groupAlbumPhotoCoverFailed => '設定封面失敗，請稍後重試';
	@override String get groupAlbumPhotoNext => '下一張';
	@override String get groupAlbumPhotoResolution => '解析度';
	@override String get groupAlbumPhotoUploader => '上傳者';
	@override String get sectionDisplay => '顯示';
	@override String get sectionTheme => '主題';
	@override String get selectLanguage => '選擇語言';
	@override String get completionSuggestions => '完善建議：';
	@override String get sectionGeneral => '一般';
	@override String get sectionPrivacySecurity => '隱私與安全';
	@override String get sectionHelpAbout => '幫助與關於';
	@override String get msgOnlyVisibleToParties => '訊息僅收發雙方可讀';
	@override String get msgNotEncrypted => '訊息未加密傳輸';
	@override String unreadCount({required Object count}) => '${count} 則未讀';
	@override String durationMinutes({required Object count}) => '${count}分鐘';
	@override String durationSeconds({required Object count}) => '${count}秒鐘';
	@override String get rechargeAmountError => '請輸入0.01元到10000元之間的金額';
	@override String get rechargeSuccess => '儲值成功';
	@override String get rechargeConfirm => '確認充值';
	@override String get transactionHistory2 => '流水記錄';
	@override String get noTransactionHistory => '暫無流水記錄';
	@override String get transactionTypeIncome => '儲值';
	@override String get transactionTypeExpense => '消費';
	@override String get sectionLoginCredentials => '登入憑證';
	@override String get channelInvitations => '頻道邀請';
	@override String get acceptInvitationFailed => '接受邀請失敗';
	@override String get rejectInvitationFailed => '拒絕邀請失敗';
	@override String get invitationAccepted => '已接受邀請';
	@override String get invitationRejected => '已拒絕邀請';
	@override String get invitationStatusPending => '待處理';
	@override String get invitationStatusAccepted => '已同意';
	@override String get invitationStatusRejected => '已拒絕';
	@override String get invitationStatusExpired => '已過期';
	@override String get invitationStatusCancelled => '已撤銷';
	@override String get invitationStatusUnknown => '不明';
	@override String get noReceivedInvitations => '暫無收到的邀請';
	@override String get noSentInvitations => '暫無發出的邀請';
	@override String get processingDots => '處理中...';
	@override String get purchaseFailed => '購買失敗，請稍後重試';
	@override String get purchaseSuccess => '購買成功';
	@override String get insufficientBalanceTitle => '餘額不足';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => '當前餘額 ${currency} ${balance}，需支付 ${currency} ${price}。請先充值後再購買。';
	@override String get goRecharge => '去儲值';
	@override String get noOrders => '暫無訂單';
	@override String get orderDetailLoadFailed => '訂單詳情載入失敗';
	@override String orderNoLabel({required Object no}) => '訂單號: ${no}';
	@override String get orderStatusCancelled => '已撤銷';
	@override String get orderStatusUnknown => '不明';
	@override String get fileOpenFailed => '無法開啟該檔案';
	@override String get e2eeLocalBackup => '本地備份';
	@override String get e2eeLocalBackupDesc => '匯出加密備份檔案到本地或雲端';
	@override String get e2eeDeleteKey => '刪除金鑰';
	@override String get e2eeDeleteKeyDesc => '刪除本地儲存的金鑰（無法恢復）';
	@override String get e2eeCurrentKeyInfo => '當前金鑰資訊';
	@override String get e2eeE2EEEnabled => '端到端加密已啟用';
	@override String get e2eeNoKeyDetected => '未檢測到 E2EE 金鑰';
	@override String get e2eeNoKeyDesc => '你需要先生成金鑰對或從備份中恢復';
	@override String get e2eeAboutTitle => '關於端到端加密';
	@override String get e2eeInfoPoint1 => '• 你的訊息在傳送前已加密，伺服器無法檢視內容';
	@override String get e2eeInfoPoint2 => '• 更換裝置或刪除金鑰後，舊訊息可能無法解密';
	@override String get e2eeInfoPoint3 => '• 請定期備份金鑰以防資料丟失';
	@override String get e2eeExportBackup => '匯出備份';
	@override String get e2eeExportBackupDesc => '生成加密備份檔案';
	@override String get e2eeImportBackup => '匯入備份';
	@override String get e2eeImportBackupDesc => '從備份檔案恢復金鑰';
	@override String get e2eeGenerateKeyConfirm => '確定要生成新的 E2EE 金鑰對嗎？';
	@override String get e2eeWarnOldMessagesLost => '• 舊訊息將無法解密';
	@override String get e2eeWarnNeedNewBackup => '• 需要重新生成備份檔案';
	@override String get e2eeConfirmGenerate => '確認生成';
	@override String get aiPlaintextConfirmTitle => '與 AI 助手的明文會話';
	@override String get aiPlaintextConfirmBody => '本會話訊息和附件不是端到端加密，伺服器可以看到內容。';
	@override String get aiPlaintextConfirmNote => '確認後本裝置將記住本次確認；對方身分或金鑰變更後會再次詢問。';
	@override String get aiPlaintextConfirmOk => '已知曉，繼續傳送';
	@override String get aiPlaintextConfirmCancel => '取消';
	@override String get e2eeDeleteKeyConfirm => '確定要刪除當前金鑰嗎？';
	@override String get e2eeWarnCannotRestore => '• 刪除後無法恢復';
	@override String get e2eeWarnAllMsgsLost => '• 所有 E2EE 訊息將無法解密';
	@override String get e2eeConfirmDelete => '確認刪除';
	@override String get e2eeKeyGeneratedSuccess => '金鑰生成成功';
	@override String e2eeDeviceIdInfo({required Object id}) => '裝置 ID: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => '金鑰 ID: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => '建立時間: ${time}';
	@override String get e2eeImportantNote => '重要提醒';
	@override String get e2eeWarnOldMayNotDecrypt => '• 舊訊息可能無法解密';
	@override String get e2eeSuggestBackupNow => '• 建議立即匯出備份';
	@override String get e2eeGoBackup => '去備份';
	@override String get e2eeKeyGenerateFailed => '金鑰生成失敗，請重試';
	@override String get e2eeKeyDeleted => '金鑰已刪除';
	@override String get e2eeDeleteFailed => '刪除失敗，請重試';
	@override String get webFeatureNotification => '桌面版通知';
	@override String get webFeatureNotificationDesc => '即使不在頁面也能收到新訊息提醒';
	@override String get webQRConfirmOnPhone => '請在手機上確認登入';
	@override String get webQRLoginFailed => '登入失敗';
	@override String get webQRLoginSuccess => '登入成功';
	@override String webQRExpiresIn({required Object seconds}) => '${seconds} 秒後過期';
	@override String get webQRStatusFailed => '登入失敗，請重試';
	@override String get webQRStatusSuccess => '正在跳轉...';
	@override String get webLoginEmptyError => '請輸入帳號和密碼';
	@override String get webQRGenerateFailed => '生成二維碼失敗';
	@override String get webQRTokenInvalid => '登入令牌無效';
	@override String get e2eeErrNoRecipientKey => '無法獲取對方裝置金鑰，訊息未傳送';
	@override String get e2eeErrPeerNotOnboarded => '對方還沒有在任何裝置上登入過，暫時無法加密傳送；請等對方登入後再試';
	@override String get e2eeDecryptFailed => '訊息無法解密';
	@override String get e2eeDecryptFailedReasons => '此訊息無法解密，可能原因是：';
	@override String get e2eeDecryptReasonOtherDevice => '• 你在其他裝置上登入';
	@override String get e2eeDecryptReasonKeyExpired => '• 裝置金鑰已過期';
	@override String get e2eeDecryptReasonDataCorrupt => '• 應用資料損壞';
	@override String get e2eeDecryptChooseSolution => '請選擇解決方案：';
	@override String get e2eeDecryptRecreateHint => '提示：重建後，對方需重新取得你的新密鑰；重建期間未送達的加密訊息可能不會自動重發。歷史訊息不受影響。';
	@override String get e2eePeerKeyChanged => '對方的安全碼已變更（可能因對方重新安裝應用程式或更換裝置）。若你重視安全，請透過其他管道與對方核實身分。';
	@override String get e2eeDecryptActionRecreateKey => '重新建立金鑰（推薦）';
	@override String get e2eeDecryptActionRelogin => '重新登入';
	@override String get e2eeDecryptActionRemindLater => '稍後提醒我';
	@override String get e2eeBackupExportTitle => '匯出 E2EE 備份';
	@override String get e2eeBackupPwdCantRecover => '• 備份密碼無法找回，請務必牢記！';
	@override String get e2eeBackupStoreMultipleNote => '• 建議將備份檔案儲存到多個安全位置（郵件、雲盤、隨身碟）';
	@override String get e2eeBackupPwdLabel => '備份密碼 *';
	@override String get e2eeBackupPwdHint => '至少 12 位，包含大小寫字母、數字和特殊符號';
	@override String get e2eeBackupConfirmPwdLabel => '確認密碼 *';
	@override String get e2eeBackupConfirmPwdHint => '再次輸入密碼';
	@override String get e2eeBackupNoteLabel => '備註（可選）';
	@override String get e2eeBackupNoteHint => '例如：主手機備份 - 2026年1月';
	@override String get e2eeBackupPwdStrengthLabel => '密碼強度';
	@override String get e2eeBackupPwdWeak => '弱 - 建議增加複雜度';
	@override String get e2eeBackupPwdMedium => '中等 - 建議增加長度或複雜度';
	@override String get e2eeBackupPwdStrong => '強 - 可以使用';
	@override String get e2eeBackupPwdVeryStrong => '非常強 - 安全';
	@override String get e2eeBackupGenerateBtn => '生成備份檔案';
	@override String get e2eeBackupFileGenerated => '備份檔案已生成！';
	@override String get e2eeBackupShareBtn => '透過郵件/雲盤分享';
	@override String get e2eeBackupShareContent => '這是我的 Imboy E2EE 金鑰備份檔案，請妥善保管，切勿洩露給他人。';
	@override String get e2eeBackupErrPwdMismatch => '兩次輸入的密碼不一致';
	@override String get e2eeBackupErrNoKeyData => '無法獲取金鑰資料';
	@override String get e2eeBackupErrExportFailed => '匯出失敗，請重試';
	@override String get e2eeBackupErrShareFailed => '分享失敗，請重試';
	@override String get e2eeBackupExportSuccessTitle => '備份匯出成功';
	@override String get e2eeBackupExportSuccessBody => '你的 E2EE 金鑰備份已成功生成。';
	@override String get e2eeBackupImportantNoteColon => '重要提醒：';
	@override String get e2eeBackupKeepSafe => '• 請妥善保管備份檔案和密碼';
	@override String get e2eeBackupStoreMultipleLoc => '• 建議將檔案儲存到多個安全位置';
	@override String get e2eeBackupPwdCantRecoverNote => '• 密碼無法找回，請務必牢記';
	@override String get e2eeBackupImportTitle => '匯入 E2EE 備份';
	@override String get e2eeBackupImportGuide => '匯入說明';
	@override String get e2eeBackupImportReplaceKey => '• 匯入後，當前的 E2EE 金鑰將被替換';
	@override String get e2eeBackupImportTrustedSource => '• 請確保備份檔案來自可信任的來源';
	@override String get e2eeBackupSelectFile => '選擇備份檔案';
	@override String get e2eeBackupSelectFileHint => '點選選擇備份檔案 (.enc)';
	@override String get e2eeBackupInfoTitle => '備份資訊';
	@override String get e2eeBackupVersionLabel => '版本號';
	@override String get e2eeBackupAlgorithmLabel => '演算法';
	@override String get e2eeBackupFileSizeLabel => '檔案大小';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} 位元組';
	@override String e2eeBackupGeneratedFile({required Object name}) => '檔案：${name}';
	@override String get e2eeBackupFileValid => '✓ 檔案格式有效';
	@override String get e2eeBackupImportPwdHint => '請輸入備份時設定的密碼';
	@override String get e2eeBackupImportBtn => '匯入金鑰';
	@override String get e2eeBackupErrSelectFile => '選擇檔案失敗，請重試';
	@override String get e2eeBackupErrValidateFailed => '檔案驗證失敗，請檢查檔案格式';
	@override String get e2eeBackupErrImportFailed => '匯入失敗，請檢查密碼是否正確';
	@override String get e2eeBackupImportSuccessTitle => '匯入成功';
	@override String get e2eeBackupImportSuccessBody => 'E2EE 金鑰已成功恢復！';
	@override String get e2eeBackupImportSuccessNote => '注意：只有備份中包含且成功寫入的群聊工作階段可用於讀取對應歷史；單聊歷史無法恢復，因為單聊金鑰不跨裝置備份';
	@override String get e2eeBackupHistoryGrantTitle => '恢復歷史群組金鑰';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => '此操作將授權本裝置恢復 ${count} 個群組金鑰，並只依各自的入群世代與訊息序號範圍解密歷史。身分金鑰已單獨恢復；取消不會恢復這些群組金鑰。';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => '歷史群組金鑰：已授權恢復 ${restored} 個，已省略 ${omitted} 個';
	@override String get e2eeBackupErrAccountMismatch => '備份屬於其他帳號，已拒絕恢復';
	@override String get e2eeBackupErrStaleBackup => '該備份早於本機最近一次成功恢復（疑似舊版本重放），已拒絕';
	@override String get e2eeBackupRestorePartialTitle => '部分完成';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'E2EE 金鑰已恢復；群金鑰寫入中斷（已寫入 ${written}/${total} 條）。請重新匯入同一備份以補完剩餘部分（重複寫入安全）';
	@override String get e2eeBackupSafetyNumberChangedNote => '本機身份金鑰已更換，與聯絡人的安全碼將發生變化，請重新核驗';
	@override String get e2eeBackupCreatedAtRow => '建立時間';
	@override String get e2eeBackupCloudUploadBtn => '備份到雲端';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => '已備份到雲端（版本 ${version}）';
	@override String get e2eeBackupErrCloudUploadFailed => '雲端備份失敗，請重試';
	@override String get e2eeBackupCloudRestoreTitle => '從雲端備份恢復';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => '偵測到雲端備份（版本 ${version}）';
	@override String get e2eeBackupCloudRestoreBtn => '從雲端恢復';
	@override String get e2eeBackupCloudRestoreConfirmNote => '恢復後將覆蓋本裝置目前的 E2EE 金鑰';
	@override String get e2eeBackupCloudPwdHint => '請輸入備份口令';
	@override String get e2eeBackupErrNoCloudBackup => '雲端暫無備份';
	@override String get e2eeBackupErrCloudPwd => '口令錯誤或備份損壞';
	@override String get e2eeBackupErrCloudRestoreFailed => '雲端恢復失敗，請重試';
	@override String get e2eeBackupUrlImportTitle => '或從連結匯入';
	@override String get e2eeBackupUrlImportHint => '貼上備份檔所在連結（僅支援 HTTPS），下載後自動校驗';
	@override String get e2eeBackupUrlFieldLabel => '備份檔連結';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => '下載並校驗';
	@override String get e2eeBackupUrlDownloading => '下載中…';
	@override String get e2eeBackupErrUrlInvalid => '連結無效，僅支援 HTTPS';
	@override String get e2eeBackupErrUrlDownload => '下載失敗，請檢查連結與網路';
	@override String get e2eeBackupErrUrlTimeout => '下載逾時，請重試';
	@override String get e2eeBackupErrUrlTls => '安全連線失敗，無法驗證伺服器憑證';
	@override String get e2eeBackupErrUrlHttp => '伺服器回傳錯誤';
	@override String get e2eeBackupErrUrlEmpty => '伺服器回傳的內容為空';
	@override String get e2eeBackupErrUrlTooLarge => '檔案過大（超過 10MB 上限）';
	@override String get passwordEncryptFailed => '密碼加密失敗';
	@override String get initConfigTimeout => '配置獲取超時：請檢查網路連線或服務端狀態';
	@override String initConfigNetworkError({required Object code}) => '網路故障或服務故障 (HTTP ${code})';
	@override String get initConfigProtocolError => '服務故障協議有誤';
	@override String get initConfigFetchFailed => '配置獲取失敗，請檢查網路連線';
	@override String get initConfigDecryptFailed => '配置解密失敗：應用與服務端安全密鑰不一致，請更新應用版本或聯繫管理員';
	@override String get saveFailedRetry => '儲存失敗，請重試';
	@override String get downloadFileNotFound => '下載檔案不存在，請重試';
	@override String downloadHashRetrying({required Object retry, required Object max}) => '檔案校驗失敗，正在重新下載 (${retry}/${max})';
	@override String get downloadHashFailed => '檔案多次校驗失敗，請檢查網路後重試';
	@override String get buttonBackHome => '返回首頁';
	@override String get featureNotEnabled => '當前功能未啟用';
	@override String featureDisabledName({required Object name}) => '${name} 功能未啟用，暫時無法訪問';
	@override String get imageLoadFailed => '載入失敗';
	@override String loadFailedWithError({required Object error}) => '載入失敗: ${error}';
	@override String get webAudioNotSupported => 'Web 平臺暫不支援語音訊息播放';
	@override String e2eeKeyRecreationFailed({required Object error}) => '金鑰建立失敗: ${error}';
	@override String get redPacket => '紅包';
	@override String get transfer => '轉賬';
	@override String get withdraw => '提現';
	@override String get redPacketSend => '發紅包';
	@override String get redPacketDetail => '紅包詳情';
	@override String get transferSend => '發起轉賬';
	@override String get greetingDefault => '恭喜發財，大吉大利';
	@override String transferAmountYuan({required Object amount}) => '轉賬金額：${amount} 元';
	@override String get insufficientBalance => '餘額不足';
	@override String get withdrawSuccess => '提現成功';
	@override String get withdrawConfirm => '確認提現';
	@override String get withdrawFeeNotice => '手續費與到帳時間以實際結算為準';
	@override String get withdrawAmountError => '請輸入不低於0.01元的金額';
	@override String get withdrawAccountEmpty => '請輸入提現帳號';
	@override String get withdrawMethod => '提現方式';
	@override String get withdrawAmountLabel => '提現金額';
	@override String get withdrawAlipay => '支付寶';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => '錢包餘額 ￥${balance}';
	@override String get withdrawAccountHintAlipay => '提現帳號（郵箱或手機號）';
	@override String get withdrawAccountHintWechat => '提現帳號（微信號）';
	@override String get withdrawAlipayFormatError => '請輸入正確的支付寶郵箱或手機號';
	@override String get withdrawWechatFormatError => '請輸入正確的微信號（6-20位，字母開頭）';
	@override String withdrawConfirmAmount({required Object amount}) => '提現金額：￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => '提現方式：${method}';
	@override String withdrawConfirmAccount({required Object account}) => '提現帳號：${account}';
	@override String get showPassword => '顯示密碼';
	@override String get hidePassword => '隱藏密碼';
	@override String get turnOnFlashlight => '打開手電筒';
	@override String get turnOffFlashlight => '關閉手電筒';
	@override String get pauseScan => '暫停掃描';
	@override String get resumeScan => '繼續掃描';
	@override String get enterFullscreen => '進入全螢幕';
	@override String get exitFullscreen => '退出全螢幕';
	@override String get developer => '開發者';
	@override String get fontSizeOptionSmall => '小字';
	@override String get fontSizeOptionNormal => '標準';
	@override String get fontSizeOptionMedium => '中字';
	@override String get fontSizeOptionLarge => '大字';
	@override String get fontSizeOptionExtraLarge => '特大字';
	@override String get fontSizeOptionHuge => '超大字';
	@override String get searchFailedRetry => '搜尋失敗，請重試';
	@override String get searchDisabledTitle => '訊息搜尋未啟用';
	@override String get searchDisabledByEncryption => '已開啟端對端加密，伺服器無法讀取訊息內容，因此不提供全文搜尋';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => '影片格式暫不支援，無法找到對應影片';
	@override String get amountMustPositive => '金額必須大於 0';
	@override String get answer => '接聽';
	@override String get collapse => '收合';
	@override String get complianceKeyChangedActionConfirm => '確認輪替';
	@override String get complianceKeyChangedActionKeep => '暫不確認';
	@override String get complianceKeyChangedBody => '伺服器下發的合規稽核公開金鑰與本地固定值不一致。若這是管理員有意進行的金鑰輪替，請點擊「確認輪替」；否則請勿繼續傳送加密訊息，並請聯絡管理員查明。';
	@override String get complianceKeyChangedTitle => '合規稽核金鑰已變更';
	@override String get declineCall => '拒接';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => '恢復金鑰已複製，${seconds} 秒後將自動清除剪貼簿，請盡快儲存';
	@override String get e2eeErrAttachmentSeal => '加密附件封裝失敗，檔案未上傳；請稍後重試';
	@override String get e2eeErrForwardPlaintextTarget => '目標會話不是端對端加密，無法轉發加密附件';
	@override String get e2eeErrForwardUndecryptable => '原加密附件無法在本機解密，轉發失敗';
	@override String get e2eeRetryFailedMessages => '重試解密失敗的訊息';
	@override String e2eeRetryFailedDone({required Object count}) => '已重試 ${count} 條解密失敗的訊息';
	@override String get e2eeRetryFailedNone => '沒有需要重試的解密失敗訊息';
	@override String get e2eeModeStandard => '標準模式';
	@override String get e2eeModeCompliance => '合規加密';
	@override String get e2eeModeStrict => '端對端加密';
	@override String get e2eeRecoveryKeySaveNote => '請立即儲存這串恢復金鑰（截圖或存入密碼管理員）。忘記密碼時，它是解密備份的唯一憑據；一旦遺失，備份將永久無法還原。';
	@override String get e2eeRecoveryKeyTitle => '恢復金鑰';
	@override String get e2eeUseRecoveryKey => '產生恢復金鑰（忘記密碼時的備用憑據）';
	@override String get enterAmount => '請輸入金額';
	@override String get expandFull => '展開';
	@override String get hoursAgo => '小時前';
	@override String get justNow => '剛剛';
	@override String get me => '本人';
	@override String get minimize => '縮到最小';
	@override String get minutesAgo => '分鐘前';
	@override String get momentsHasFailedUploads => '有媒體上傳失敗，請重試或移除後再發布';
	@override String get noHistory => '暫無歷史紀錄';
	@override String get noNewRegisteredUsersTitle => '暫無新註冊使用者';
	@override String get payReceiveSuccess => '已成功收款！';
	@override String get purchaseConfirming => '付款確認中，請稍後查看訂單狀態';
	@override String get reconnecting => '網路不穩，正在重新連線…';
	@override String get redPacketAmountTooSmall => '總金額至少為份數 × 0.01 元';
	@override String get redPacketBrand => 'IMBoy 紅包';
	@override String get redPacketCount => '紅包數量';
	@override String get redPacketCountEmpty => '請輸入紅包數量';
	@override String get redPacketCountMin => '紅包數量至少須為 1';
	@override String get redPacketCountUnit => '份';
	@override String get redPacketCurrentLucky => '目前為：拼手氣紅包';
	@override String get redPacketCurrentNormal => '目前為：普通紅包';
	@override String get redPacketDialogSubtitle => '大吉大利，恭喜發財';
	@override String get redPacketDialogTitle => '送你一個紅包';
	@override String get redPacketFetchError => '取得紅包詳情時發生異常';
	@override String get redPacketFetchFailed => '取得紅包詳情失敗';
	@override String get redPacketGreetingLabel => '留言 / 祝福語';
	@override String get redPacketNotFound => '紅包不存在或已被刪除';
	@override String redPacketReceiverLabel({required Object uid}) => '使用者：${uid}';
	@override String get redPacketSingleAmount => '單個金額';
	@override String get redPacketStuffLucky => '塞錢發紅包';
	@override String get redPacketStuffNormal => '放入錢包傳送';
	@override String get redPacketSwitchToLucky => '改為拼手氣紅包';
	@override String get redPacketSwitchToNormal => '改為普通紅包';
	@override String get redPacketTotalAmount => '總金額';
	@override String get redPacketView => '查看紅包';
	@override String get switchCamera => '切換鏡頭';
	@override String timeDaysShort({required Object count}) => '${count}d';
	@override String timeHoursShort({required Object count}) => '${count}h';
	@override String timeMinutesShort({required Object count}) => '${count}m';
	@override String get timeNowShort => 'now';
	@override String get transferAccepted => '已收款';
	@override String get transferAmountLabel => '轉帳金額';
	@override String get transferConfirm => '確認轉帳';
	@override String get transferDefaultRemark => '轉帳給好友';
	@override String get transferMinAmountError => '轉帳最低金額為 0.01 元';
	@override String get transferPending => '等待對方確認';
	@override String get transferReceiving => '收款中...';
	@override String get transferRefunded => '已退還';
	@override String get transferRemarkLabel => '轉帳備註';
	@override String get transferTapToReceive => '點擊收款';
	@override String uploadPartialFailed({required Object count}) => '${count} 項上傳失敗';
	@override String get voiceSttConverting => '正在辨識中...';
	@override String get voiceSttNotConfigured => '轉文字功能尚未設定';
	@override String get voiceSttPreviewTitle => '語音轉文字預覽';
	@override String get retry => '重試';
	@override String get retrying => '重試中…';
	@override String get denylistResultUnknown => '操作結果未知，請先核對黑名單。';
	@override String get denylistLocalNotSynced => '伺服器已處理，本機狀態尚未同步。';
	@override String get friendConfirmResultUnknown => '好友確認結果未知，請先核對好友關係。';
	@override String get legacyUploadRecoveryTitle => '附件需要恢復';
	@override String get legacyUploadRecoveryBody => '原上傳紀錄會保留。請先檢查聊天紀錄，確認原訊息未傳送後，再選擇檔案作為新訊息傳送。';
	@override String get legacyUploadSelectOriginal => '選擇檔案並傳送新訊息';
	@override String get legacyUploadOutboxCheck => '訊息可能已進入傳送佇列，請先檢查聊天紀錄，避免重複傳送。';
	@override String get legacyUploadRecoveryMismatch => '所選檔案與原檔案不一致或暫時無法恢復。';
	@override String get legacyUploadRecoveryContinues => '附件已恢復，正在繼續處理原訊息。';
	@override String get legacyUploadReturnToOriginalPage => '原上傳未完成，請返回原頁面重新選擇檔案並提交；原紀錄已保留。';
	@override String get f2fLocationRequired => '請開啟定位權限與定位服務，和身邊朋友一起重試';
	@override String get f2fMemberHint => '點選朋友頭像查看資料並加入好友';
	@override String get pleaseSelectLocation => '請選擇位置';
	@override String get myLocation => '我的位置';
	@override String get searchConversations => '對話';
	@override String get webpageLoadProblem => '網頁內容載入遇到問題，請重試。';
	@override String get webReadOnlySettingsHint => 'Web 端僅供檢視，請在 App 中修改。';
	@override String get legacyUploadCheckLocal => '檢查本機傳送狀態';
	@override String get textTooLarge => '文字超過64 KiB，請修改後重試';
	@override String get e2eeBackupDeviceKeySyncPending => '提示：裝置身分同步暫未完成，本裝置可能暫時無法解密新訊息；重新登入後將自動完成同步';
	@override String get e2eeBackupSetupBlockedToast => '請先完成金鑰備份設定';
	@override String get e2eeBackupSetupBody => '設定復原密語並上傳雲端備份後，換機或重灌才能找回加密聊天歷史；沒有備份，歷史訊息在新裝置上將無法解密。';
	@override String get e2eeBackupSetupBusyHint => '正在本機加密並上傳到雲端，請稍候；網路不佳時可以點下方「稍後再說」先跳過';
	@override String get e2eeBackupSetupLater => '稍後再說（下次啟動仍會提醒）';
	@override String get e2eeBackupSetupLaterConfirmBody => '暫不設定的話，換裝置或重灌後這些加密聊天記錄將無法解密，也無法找回。下次啟動仍會提醒你。';
	@override String get e2eeBackupSetupLaterConfirmLeave => '暫不設定';
	@override String get e2eeBackupSetupLaterConfirmStay => '繼續設定';
	@override String get e2eeBackupSetupLaterConfirmTitle => '暫不設定備份？';
	@override String get e2eeBackupSetupPostponedToast => '已稍後，下次啟動會再次提醒';
	@override String get e2eeBackupSetupPwdHint => '自選復原密語，或點選下方產生隨機復原金鑰';
	@override String get e2eeBackupSetupPwdTooShort => '密語至少 8 位';
	@override String get e2eeBackupSetupSavedNote => '復原密語已存入本機安全儲存；今後金鑰變化時會自動用它重新上傳備份，無需再次輸入。';
	@override String get e2eeBackupSetupSubmit => '完成並上傳雲端備份';
	@override String get e2eeBackupSetupTimeoutToast => '上傳逾時，請檢查網路後重試，或稍後再設定';
	@override String get e2eeBackupSetupTitle => '保護你的加密歷史';
	@override String get e2eeBackupSetupUploading => '正在上傳…';
	@override String get e2eeBackupSetupWeakHint => '密語偏短，建議 12 位以上，或點選下方「產生復原金鑰」改用隨機金鑰';
	@override String get attachmentRecoveryUnavailable => '無法恢復原附件，原任務已保留。';
	@override String get attachmentRecoveryContinue => '恢復所選附件';
	@override String get attachmentRecoveryCheckSubmission => '提交結果待確認，請返回原頁面核對。';
	@override String get attachmentRecoveryReselect => '請返回原頁面重新選擇檔案，發起新上傳。';
}

// Path: complaint
class Translations$complaint$zh_Hant extends Translations$complaint$zh_CN {
	Translations$complaint$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get complaint => '投訴';
	@override String get e2eeConsentTitle => '提交加密訊息證據';
	@override String get e2eeConsentBody => '該訊息為端對端加密訊息，伺服器無法查看其內容。提交內容摘錄會將你選擇的訊息明文隨工單披露給審核員用於核實舉報。是否同意提交？';
	@override String get e2eeConsentSubmit => '同意並提交證據';
	@override String get e2eeConsentDecline => '僅舉報（不提交內容）';
}

// Path: complaintReason
class Translations$complaintReason$zh_Hant extends Translations$complaintReason$zh_CN {
	Translations$complaintReason$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get spam => '垃圾資訊';
	@override String get harassment => '騷擾';
	@override String get inappropriate => '不當內容';
	@override String get other => '其他原因';
}

// Path: contact
class Translations$contact$zh_Hant extends Translations$contact$zh_CN {
	Translations$contact$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get blocked => '已封鎖';
	@override String get applyChanges => '請重新啟動應用以套用變更';
	@override String get inputNewTag => '輸入新標籤...';
	@override String get denylist => '黑名單';
	@override String get denylistEmpty => '黑名單為空';
	@override String get favoriteGroupTagsEtc => '收藏人名、群組名、標籤等';
	@override String get newFriend => '新朋友';
	@override String get recommendToFriend => '把他推薦給好友';
	@override String get remark => '備註';
	@override String get remarksTags => '備註和標籤';
	@override String get selectAGroup => '選擇一個群組';
	@override String get selectFriends => '選擇好友';
	@override String get tags => '標籤';
	@override String get suggestedTags => '建議標籤';
	@override String get pleaseEnterRemark => '請輸入備註名';
	@override String get enterRemark => '請輸入備註名';
	@override String get pleaseEnterTags => '請輸入標籤';
	@override String get momentsVisibilityFriends => '僅好友';
	@override String tagLengthExceeded({required Object param}) => '標籤長度不能超過 ${param} 個字元';
	@override String maxTagsExceeded({required Object param}) => '最多只能新增 ${param} 個標籤';
	@override String selectedTags({required Object param, required Object max}) => '已選標籤 (${param}/${max})';
	@override String get friendRequestSent => '已傳送';
	@override String get channelMaxTagsCount => '最多可新增 8 個標籤';
	@override String get tagInputHint => '輸入標籤...';
}

// Path: customerService
class Translations$customerService$zh_Hant extends Translations$customerService$zh_CN {
	Translations$customerService$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get actionDraftWarning => '目前有未傳送草稿；確認此操作不會傳送草稿。';
	@override String get actionSendingWarning => '訊息正在傳送；請等待終態並核對後確認。';
	@override String get actionUnconfirmedWarning => '仍有訊息尚未確認；請先核對結果，目前不能提交對話操作。';
	@override String get actionUploadingWarning => '附件正在上傳；請等待終態並核對後確認。';
	@override String get activeEmptyHint => '從待接列表接單後，對話會顯示在這裡';
	@override String get activeEmptyTitle => '暫無處理中對話';
	@override String get attachAction => '附件';
	@override String get attachBinaryNoPreview => '二進位內容，暫不支援預覽';
	@override String get attachCancel => '停止後續上傳步驟';
	@override String get attachCancelled => '附件在上傳開始前已取消';
	@override String get attachConfirming => '正在確認已上傳檔案';
	@override String get attachPreparing => '正在準備附件';
	@override String get attachPresigning => '正在申請上傳權限';
	@override String get attachPreviewTitle => '附件預覽（企業安全通道）';
	@override String get attachPreviewTruncated => '只顯示部分文字；儲存檔案仍包含完整內容。';
	@override String get attachRetry => '重試附件上傳';
	@override String get attachSave => '儲存檔案';
	@override String get attachSaveFailed => '儲存失敗，可以重試。';
	@override String get attachSaved => '檔案已儲存';
	@override String attachStatusUnavailable({required Object size}) => '暫不可用 · ${size}';
	@override String get attachTooLarge => '附件須非空且不超過 25 MiB。';
	@override String get attachUnknown => '上傳結果尚未完整確認，未自動重試或傳送訊息。';
	@override String get attachUnnamedFile => '附件';
	@override String get attachUnsupportedType => '暫不支援該檔案類型，請更換檔案';
	@override String get attachUploadFailed => '附件上傳失敗，請重試';
	@override String get attachUploadStopped => '附件上傳未完成，已停止後續操作。請核對權限和對話狀態後重新選擇檔案。';
	@override String get attachUploaded => '附件已上傳';
	@override String get attachUploadedNotSent => '附件已上傳，但訊息傳送結果尚未確認。請核對傳送結果，不要重新上傳。';
	@override String attachUploading({required Object sent, required Object total}) => '正在上傳位元組：${sent} / ${total}';
	@override String get channelUnavailable => '訊息通道暫不可用，等待伺服器補齊對話綁定';
	@override String get claimAction => '接單';
	@override String get claimConflict => '該對話已被其他坐席接單或狀態已變化，已為你重新整理最新佇列';
	@override String get claimFailed => '接單失敗，請稍後重試';
	@override String get claimForbidden => '坐席已被暫停，暫不能接單';
	@override String get claimOffboardingRequired => '目前處於離職交接，暫時不能接單';
	@override String get claimSuccess => '接單成功';
	@override String get closeAction => '關閉對話';
	@override String get closeBody => '關閉後客戶將進入評分環節，對話進入唯讀。';
	@override String get closeConflict => '對話狀態已變化，請重新整理並核對後重新確認。';
	@override String get closeFailed => '關閉失敗，請稍後重試';
	@override String get closeReasonLabel => '關閉原因（可選）';
	@override String closeReasonTooLong({required Object max}) => '關閉原因不能超過 ${max} 字';
	@override String get closeSuccess => '對話已關閉';
	@override String get closeTitle => '確認關閉對話';
	@override String get closedEmptyHint => '已關閉的對話會歸檔顯示在這裡';
	@override String get closedEmptyTitle => '暫無已關閉對話';
	@override String get closedReadonly => '對話已關閉，內容僅供檢視';
	@override String get countUnavailable => '--';
	@override String get entrySubtitle => '接單並處理排隊中的客戶對話';
	@override String get entryTitle => '客服工作台';
	@override String get inputHint => '輸入回覆內容…';
	@override String get loadFailedTitle => '載入失敗';
	@override String get loadMoreFailed => '載入更多失敗，上滑重試';
	@override String get loadingMore => '正在載入更多…';
	@override String get newMessagesJump => '有新訊息 · 檢視最新';
	@override String get noMore => '沒有更多了';
	@override String get noSeatHint => '你還沒有啟用中的客服坐席席位，請聯絡企業管理員開通';
	@override String get noSeatTitle => '暫無可用坐席席位';
	@override String get offboardingRequired => '目前處於離職交接，對話經辦權已移交，此對話已唯讀';
	@override String get offlineHint => '網路不可用，請檢查網路後重試';
	@override String get orgSelectorLabel => '企業';
	@override String get presenceAwayAction => '設為離開';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} 對話';
	@override String get presenceMenuLabel => '坐席狀態';
	@override String get presenceResumeAction => '恢復自動';
	@override String get presenceStatusAway => '離開';
	@override String get presenceStatusBusy => '忙碌';
	@override String get presenceStatusOffline => '離線';
	@override String get presenceStatusOnline => '線上';
	@override String get presenceUnavailable => '狀態不可用';
	@override String get queuedEmptyHint => '下拉重新整理，新對話會出現在這裡';
	@override String get queuedEmptyTitle => '暫無待接對話';
	@override String get ratedReadonly => '對話已評分結束，內容僅供檢視';
	@override String get ratedTitle => '客戶已完成評分';
	@override String ratingScoreLabel({required Object score}) => '客戶評分：${score} 星';
	@override String ratingTimeLabel({required Object time}) => '評分時間：${time}';
	@override String get ratingUnknownTitle => '評價狀態未知';
	@override String get readOnlySuspended => '坐席已被暫停（suspend），訊息通道已切換為唯讀，背景收發已停止';
	@override String get seatAtCapacity => '席位並發已滿（處理中對話達上限），請先關閉處理中的對話或聯絡管理員調整容量';
	@override String get seatDisabledNotice => '席位已停用';
	@override String get seatLabel => '坐席';
	@override String get seatSuspendedNotice => '坐席已被暫停，佇列僅可檢視';
	@override String get sendConflict => '對話狀態已變化，已為你重新整理最新狀態';
	@override String get sendFailed => '傳送失敗，請稍後重試';
	@override String get sessionTitle => '客服對話';
	@override String get sourceLabel => '來源';
	@override String get sourceWidget => '網頁';
	@override String get tabActive => '處理中';
	@override String get tabClosed => '已關閉';
	@override String get tabQueued => '待接';
	@override String get targetAvailable => '可轉接';
	@override String get targetBusy => '忙碌';
	@override String get title => '客服工作台';
	@override String get transferAction => '轉接';
	@override String transferConfirmBody({required Object name}) => '將目前對話轉交給 ${name}？轉接後你將不再經辦此對話。';
	@override String get transferConfirmTitle => '確認轉接';
	@override String get transferConflict => '對話狀態已變化，請重新整理並核對後重新確認。';
	@override String get transferEmpty => '暫無可轉接的同企業客服坐席';
	@override String get transferFailed => '轉接失敗，請稍後重試';
	@override String get transferSuccess => '轉接成功';
	@override String get transferTitle => '轉接給同企業坐席';
	@override String get transferredAway => '對話已轉交給其他坐席，此對話對你唯讀';
	@override String unreadBadgeLabel({required Object n}) => '未讀 ${n} 條';
	@override String get visitorLabel => '客戶';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d} 天 ${h} 小時';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h} 小時 ${m} 分';
	@override String get waitingJustNow => '剛剛';
	@override String waitingMinutes({required Object n}) => '${n} 分鐘';
	@override String get waitingRatingTitle => '對話已關閉，等待客戶評分';
	@override late final Translations$customerService$governance$zh_Hant governance = Translations$customerService$governance$zh_Hant.internal(_root);
}

// Path: discovery
class Translations$discovery$zh_Hant extends Translations$discovery$zh_CN {
	Translations$discovery$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => '搜尋附近的人';
	@override String get moment => '動態';
	@override String get nearbyPeopleExplain => '附近的使用者可以檢視你的個人資料並給你發送訊息。這可能會幫助你找到新朋友，但也可能會引起過多的關注。你可以隨時停止分享你的個人資料。\n你的電話號碼將會被隱藏。';
	@override String get peopleNearby => '附近的朋友';
	@override String get scanResult => '掃描結果';
	@override String get myChannels => '我的頻道';
	@override String get otherUsersCanFindMe => '其他使用者可以通過搜尋找到我';
	@override String get momentsDenyUidsLabel => '不給誰看 UID 列表（逗號分隔）';
	@override String get moments => '動態';
	@override String get momentsWriteComment => '寫評論...';
	@override String get momentsVisibility => '可見性';
	@override String get momentsVisibilityPublic => '公開';
	@override String get momentsVisibilityPartial => '部分可見';
	@override String get momentsVisibilityExclude => '不給誰看';
	@override String get momentsDraftRestored => '已恢復上次未傳送的草稿';
	@override String get momentsFeedStale => '網路異常，顯示的是快取內容';
	@override String get momentActionLike => '讚';
	@override String get momentActionCancelLike => '取消讚';
	@override String get momentActionComment => '評論';
	@override String get momentActionDelete => '刪除';
	@override String get momentActionReport => '舉報';
	@override String get momentActionCancel => '取消動作';
	@override String momentLikedBy({required Object names}) => '${names} 讚了';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} 等${count}人讚了';
	@override String get momentContentPlaceholder => '這一刻的想法...';
	@override String get momentShowFull => '展開全文';
	@override String get momentCollapse => '收合';
	@override String get momentsDraftKeepTitle => '要保留草稿嗎？';
	@override String get momentsDraftKeepMessage => '保留後下次進入可繼續編輯';
	@override String get momentsDraftDiscard => '捨棄';
	@override String get momentsDraftKeep => '保留草稿';
	@override String get momentActionMore => '更多選項';
	@override String momentLikesCountOnly({required Object count}) => '${count} 人按讚';
	@override String get openChannel => '開啟頻道';
	@override String get paidChannelLocked => '付費頻道內容已鎖定';
	@override String get webQRScanned => '已掃描';
	@override String get momentLocation => '打卡地點';
	@override String get momentLocationNone => '不顯示位置';
	@override String get momentAtWho => '提醒誰看';
	@override String momentAtReminded({required Object name}) => '提醒了 ${name} 查看';
	@override String momentAtRemindedMore({required Object name, required Object count}) => '提醒了 ${name} 等${count}人查看';
	@override String momentAtCount({required Object count}) => '${count} 人查看';
}

// Path: enterpriseAnnouncements
class Translations$enterpriseAnnouncements$zh_Hant extends Translations$enterpriseAnnouncements$zh_CN {
	Translations$enterpriseAnnouncements$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '企業公告';
	@override String get nextPage => '下一頁';
}

// Path: enterpriseApp
class Translations$enterpriseApp$zh_Hant extends Translations$enterpriseApp$zh_CN {
	Translations$enterpriseApp$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '企業應用';
	@override String get badgeAppDelegated => '應用代發';
	@override String get badgeHumanDelegated => '人員經應用';
	@override String get badgeSystemSent => '系統通知';
	@override String get originTitle => '訊息來源';
	@override String get originSenderApplication => '應用代發（Application）';
	@override String get originSenderHuman => '人員代發（Human sender）';
	@override String get originSenderSystem => '系統代發（System）';
	@override String originApplicationId({required Object id}) => '來源應用 ${id}';
	@override String originSystemId({required Object id}) => '來源系統 ${id}';
	@override String get originHosted => '企業託管（非個人會話）';
	@override String get originLabelSender => '傳送來源';
	@override String get originLabelEncryption => '加密狀態';
	@override String get originNonE2ee => '非端對端加密';
	@override String get originE2ee => '端對端加密（Human 直發）';
	@override String get originMismatchTitle => '來源資訊不一致';
	@override String get originMismatchHint => '此訊息同時帶有企業應用來源與端對端加密載荷；已依非加密的企業來源顯示，不視為 Human 直發的加密訊息。';
	@override String get originUnrecognized => '來源標記無法辨識，已依非加密顯示';
	@override String get actionDetails => '詳情';
	@override String get cardLinkBadge => '連結卡片';
	@override String get cardLinkOpen => '開啟連結';
	@override String get cardActionBadge => '業務操作卡片';
	@override String get cardActionOpen => '執行操作';
	@override String get cardActionUnavailable => '暫無可執行操作';
	@override String get cardPayloadInvalid => '卡片內容無法顯示';
	@override String get groupTitle => '企業群';
	@override String get groupArchivedBadge => '已封存';
	@override String get groupActionArchive => '封存';
	@override String get groupArchiveTitle => '封存企業群';
	@override String get groupArchiveHint => '封存為單向操作：封存後此群對所有企業介面不可見，且無法還原。';
	@override String get groupActionRename => '修改群名';
	@override String get groupRenameHint => '新群名';
	@override String get groupMembersTitle => '成員與角色';
	@override String get groupRoleMember => '成員';
	@override String get groupRoleGuest => '嘉賓';
	@override String get groupRoleAdmin => '管理員';
	@override String get groupRoleOwner => '群主';
	@override String get groupRoleViceOwner => '副群主';
	@override String get groupRoleOwnerLocked => '群主角色不可變更，也不可經應用指派';
	@override String get groupOverLimit => '成員數超過單頁上限，已停止載入';
	@override String get groupEmpty => '暫無企業群';
	@override String get directoryTitle => '成員檢索';
	@override String get directoryHint => '依姓名或工號檢索';
	@override String get directoryEmpty => '無符合的成員';
	@override String get directoryBounded => '受限目錄：僅分頁回傳，不提供全量匯出';
	@override String get directoryLoadMore => '載入更多';
	@override String get directoryEnd => '已到末頁';
	@override String get retentionTitle => '附件留存治理';
	@override String retentionUntil({required Object time}) => '留存至 ${time}';
	@override String get holdNone => '未凍結';
	@override String get holdHeld => '已凍結';
	@override String holdReason({required Object reason}) => '凍結原因：${reason}';
	@override String get purgeLive => '未清除';
	@override String get purgePurged => '已清除';
	@override String get retentionNoDelete => '治理紀錄不可刪除';
	@override String get retentionExtendOnly => '留存期只可延長，不可縮短';
	@override String get purgeBlockedHold => '凍結生效中，不可清除';
	@override String get purgeBlockedRetention => '留存未到期，不可清除';
	@override String get purgeBlockedPurged => '已清除，不可回復';
	@override String get actionRetry => '重試';
	@override String get actionSignIn => '重新登入';
	@override String get error400Title => '請求不被接受';
	@override String get error400Hint => '提交的內容不符合要求，請檢查後重試。';
	@override String get error401Title => '登入狀態已失效';
	@override String get error401Hint => '請重新登入後再試。';
	@override String get error403Title => '企業應用已停用';
	@override String get error403Hint => '此應用或所屬企業已停用，請聯絡企業管理員。';
	@override String get error403ScopeTitle => '權限範圍不足';
	@override String get error403ScopeHint => '目前憑證未被授予此操作所需的權限範圍。';
	@override String get error403BoundaryTitle => '超出企業邊界';
	@override String get error403BoundaryHint => '此資源不屬於目前應用所在的企業或工作區。';
	@override String get error404Title => '資源不存在';
	@override String get error404Hint => '資源不存在，或不在可存取的企業範圍內。';
	@override String get error409Title => '操作衝突';
	@override String get error409Hint => '重複提交或狀態已變更，請重新載入後重試。';
	@override String get error422IdentityTitle => '身分未對應';
	@override String get error422IdentityHint => '此成員尚未綁定企業外部身分，請先完成綁定。';
	@override String get error429Title => '請求過於頻繁';
	@override String get error429Hint => '已觸發企業介面限流，請稍後再試。';
	@override String get error500Title => '服務內部錯誤';
	@override String get error500Hint => '服務暫時異常，請稍後重試。';
	@override String get error503Title => '服務暫不可用';
	@override String get error503Hint => '企業服務安全閘門已關閉，請稍後再試。';
	@override String get errorUnboundTitle => '目前建置未綁定企業通道';
	@override String get errorUnboundHint => '企業治理介面需要系統級 Root 憑證，用戶端不內建該憑證；請由部署方綁定通道後再使用。';
	@override String get errorNetworkTitle => '網路不可用';
	@override String get errorNetworkHint => '請檢查網路連線後重試。';
	@override String get errorUnknownTitle => '未知結果';
	@override String get errorUnknownHint => '服務回傳了未辨識的結果，請稍後重試。';
}

// Path: enterpriseOa
class Translations$enterpriseOa$zh_Hant extends Translations$enterpriseOa$zh_CN {
	Translations$enterpriseOa$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => '正在連線企業辦公…';
	@override String get statusErrorTitle => '無法載入 OA';
	@override String get statusErrorHint => '網路異常或服務暫不可用，請稍後重試';
	@override String get statusExpiredTitle => '登入已過期';
	@override String get statusExpiredHint => 'OA 單一登入憑證已過期或已被使用，請重新登入';
	@override String get statusLoggedOutTitle => '已登出 OA';
	@override String get statusLoggedOutHint => 'OA 工作階段已登出，需要重新單一登入';
	@override String get statusMismatchTitle => '已阻止離開企業 OA';
	@override String get statusMismatchHint => '偵測到跳轉至未授權位址，已停止載入以保護你的帳號';
	@override String statusMismatchBlockedHost({required Object host}) => '已攔截：${host}';
	@override String get statusOa401Title => 'OA 登入狀態失效';
	@override String get statusOa401Hint => 'OA 服務回傳未授權，請重新單一登入';
	@override String get actionRetry => '重試';
	@override String get actionRestartSso => '重新單一登入';
	@override String get webviewSlotHint => 'OA 頁面容器（整合於 W3 波次）';
	@override String get badgeDelegated => 'OA 代發';
	@override String get markerNoE2ee => '企業託管 · 未端對端加密';
	@override String senderVia({required Object origin}) => '經 ${origin} 代發';
	@override String get ssoIssuing => '正在取得單一登入憑證…';
	@override String ssoCountdown({required Object seconds}) => '憑證 ${seconds} 秒內有效，請盡快完成登入';
	@override String get workbenchTitle => '工作台';
	@override String get apps => '應用';
	@override String get inboundTitle => 'OA 身分登入';
	@override String get startInbound => '透過 OA 驗證身分';
	@override String get accountChoice => '請選擇關聯現有 IMBoy 帳號，或明確建立新帳號。';
	@override String get confirmLink => '確認關聯目前帳號';
	@override String get useExistingAccount => '登入現有 IMBoy 帳號';
	@override String get confirmCreate => '確認建立新的 IMBoy 帳號';
	@override String get ssoInboundTitle => '第三方帳號登入';
	@override String get ssoStartInbound => '使用第三方企業帳號登入';
}

// Path: error
class Translations$error$zh_Hant extends Translations$error$zh_CN {
	Translations$error$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => '需要重新啟動應用';
	@override String get pleaseCheckNetwork => '請檢查你的網路設定。';
	@override String get networkTroubleshootingStep1 => '1.開啟手機設定並把 Wi-Fi 開關保持開啟狀態。';
	@override String get networkTroubleshootingStep2 => '2.開啟手機設定-一般-流動數據，並把流動數據開關保持開啟狀態。';
	@override String get networkTroubleshootingStep3 => '3.如仍無法連接網路，請檢查手機連接的 Wi-Fi 是否已連上互聯網或聯絡電訊商。';
	@override String get suggestCheckNetwork => '建議檢查網路設定。';
	@override String get e2eeErrTimeout => '加密超時，請檢查網路連線後重試';
	@override String get e2eeErrNetwork => '網路錯誤，加密失敗，訊息未傳送';
	@override String get e2eeErrPolicyNotReady => '端對端加密策略尚未就緒，請稍後重試';
	@override String get liveRoomTitleRequired => '標題不能為空';
}

// Path: group
class Translations$group$zh_Hant extends Translations$group$zh_CN {
	Translations$group$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => '與身邊的朋友進入同一個群組聊天';
	@override String get enterTheGroup => '進入該群組';
	@override String get groupAlias => '我在本群組的暱稱';
	@override String get groupAlbum => '群相簿';
	@override String get groupDissolve => '解散群組';
	@override String get groupLeave => '退出群組';
	@override String get groupMembers => '群組成員';
	@override String get groupName => '群組名稱';
	@override String get mutualGroupsWithHer => '我和他的共同群組';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => '嘉賓';
	@override String get groupInfo => '群組資訊';
	@override String get groupMemberRoleLabel => '成員';
	@override String noMemberWithRole({required Object roleName}) => '暫無${roleName}';
	@override String get moreActions => '更多選項';
	@override String get touchContactAddMember => '點擊聯絡人新增為群組成員';
	@override String get groupCreated => '群組已建立';
	@override String get groupCreatedSuccess => '群組建立成功，邀請你完善群組資訊或直接進入群組';
	@override String get enterGroupChat => '進入群組';
	@override String get perfectionGroupInfo => '完善群組資訊';
	@override String get setAdmin => '設為管理員';
	@override String get selectGroup => '選擇群組';
	@override String get sureToDissolveGroup => '確定要解散本群組嗎？';
	@override String get sureToLeaveGroup => '確定要退出本群組嗎？';
	@override String get groupAlbumNameHint => '請輸入相簿名稱';
	@override String get groupAlbumRenameTitle => '重新命名相簿';
	@override String get groupAlbumRenamed => '相簿名稱已更新';
	@override String get groupAlbumUnnamed => '未命名相簿';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} 張圖片';
	@override String get groupAlbumPhotoIdMissing => '圖片ID缺失，無法檢視詳情';
	@override String get groupAlbumPhotoListTitle => '相簿圖片';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '已選擇 ${count} 項';
	@override String get groupAlbumPhotoEmpty => '暫無圖片';
	@override String get groupAlbumPhotoUrlMissing => '圖片地址缺失，無法開啟';
	@override String get groupAlbumPhotoUrlInvalid => '圖片地址無效';
	@override String get groupAlbumPhotoDetailTitle => '圖片詳情';
	@override String get groupAlbumPhotoSetCover => '設為封面';
	@override String get groupAlbumPhotoPrev => '上一張';
	@override String get groupAlbumPhotoLikeCount => '點贊數';
	@override String get groupAlbumPhotoCommentCount => '評論數';
	@override String get groupAlbumPhotoMyLike => '我的點贊';
	@override String get groupAlbumPhotoIdLabel => '圖片ID';
	@override String get e2eeKeyManagement => 'E2EE 金鑰管理';
	@override String get e2eeKeyManagementSubtitle => '備份、恢復和管理端到端加密金鑰';
	@override String get e2eeTitle => '端對端加密';
	@override String get e2eeEnableConfirm => '開啟後，本群訊息將端對端加密，僅群成員裝置可解密。此操作不可撤銷，確定開啟？';
	@override String get transferAndLeave => '轉讓後退出';
	@override String get sureToTransferAndLeave => '轉讓後你將退出本群並失去群主權限，確定繼續嗎？';
	@override String get transferredButLeaveFailed => '已轉讓群主，但退出失敗，請重試退出';
	@override String get noEligibleSuccessor => '暫無可轉讓的成員';
	@override String get searchLoadedMembers => '僅搜尋已載入成員';
}

// Path: groupCategory
class Translations$groupCategory$zh_Hant extends Translations$groupCategory$zh_CN {
	Translations$groupCategory$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '群分組';
	@override String get createCategory => '建立分組';
	@override String get categoryName => '分組名稱';
	@override String get noCategory => '暫無分組';
	@override String get deleteCategory => '刪除分組';
	@override String get deleteCategoryConfirm => '確定要刪除該分組嗎？群聊不會被刪除。';
	@override String get categoryDeleted => '分組已刪除';
	@override String get renameCategory => '重新命名分組';
	@override String get categoryRenamed => '分組重新命名成功';
	@override String get renameFailed => '重新命名失敗，請重試';
	@override String get deleteFailed => '刪除失敗，請重試';
	@override String get categoryDetailTip => '該分組下的群聊可以在群組列表中透過「移入分組」進行管理';
}

// Path: groupDiscovery
class Translations$groupDiscovery$zh_Hant extends Translations$groupDiscovery$zh_CN {
	Translations$groupDiscovery$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '發現群組';
	@override String get searchHint => '搜尋公開群組';
	@override String get allCategories => '所有';
	@override String get sortPopular => '熱門';
	@override String get sortNewest => '最新建立';
	@override String get emptyTitle => '暫無公開群組，稍後再來看看';
	@override String get searchEmpty => '沒有符合的公開群組';
}

// Path: groupList
class Translations$groupList$zh_Hant extends Translations$groupList$zh_CN {
	Translations$groupList$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get attrAll => '所有';
	@override String get attrOwner => '我建立';
	@override String get attrManager => '我管理的';
	@override String get attrJoin => '我加入的';
	@override String get refresh => '重新整理';
}

// Path: groupSchedule
class Translations$groupSchedule$zh_Hant extends Translations$groupSchedule$zh_CN {
	Translations$groupSchedule$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '群組日程';
	@override String get createSchedule => '建立日程';
	@override String get scheduleTitle => '日程標題';
	@override String get selectDate => '選擇日期';
	@override String get selectTime => '選擇時間';
	@override String get location => '地點';
	@override String get noSchedule => '暫無日程';
	@override String get startTime => '開始時間';
	@override String get endTime => '結束時間';
	@override String get participants => '參與人數';
	@override String get statusCancelled => '已撤銷';
	@override String get statusInProgress => '進行中';
	@override String get statusNotStarted => '未開始';
	@override String get statusEnded => '已結束';
	@override String get cancelSuccess => '已取消日程';
	@override String get cancelFailed => '取消失敗，請稍後重試';
	@override String get confirmAttend => '確認參加';
	@override String get declineAttend => '不參加';
	@override String get cancelSchedule => '撤銷日程';
	@override String get scheduleIdMissing => '日程ID缺失，無法檢視詳情';
	@override String get untitledSchedule => '無標題日程';
	@override String get cardViewAndAttend => '查看詳情並確認參加';
	@override String allParticipants({required Object count}) => '全部參與人（${count}）';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total} 人參加';
	@override String get cardViewDetail => '檢視詳情';
	@override String get collapseParticipants => '收起';
	@override String duration({required Object minutes}) => '預計 ${minutes} 分鐘';
	@override String get hintToday => '今天';
	@override String get hintTomorrow => '明天';
	@override String get organizer => '發起人';
	@override String get participantAttending => '已參加';
	@override String get participantDeclined => '已拒絕';
	@override String get participantPending => '待回應';
	@override String remindBefore({required Object minutes}) => '開始前 ${minutes} 分鐘提醒';
	@override String get sectionLater => '更晚';
	@override String get sectionThisWeek => '本週';
	@override String get sectionToday => '今天';
	@override String startsHint({required Object hint, required Object time}) => '${hint} ${time} 開始';
}

// Path: groupTag
class Translations$groupTag$zh_Hant extends Translations$groupTag$zh_CN {
	Translations$groupTag$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '群標籤';
	@override String get addTag => '新增標籤';
	@override String get tagName => '標籤名稱';
	@override String get noTag => '暫無標籤';
	@override String get removeTitle => '移除標籤';
	@override String get removeConfirm => '確定要移除這個標籤嗎？';
}

// Path: groupTask
class Translations$groupTask$zh_Hant extends Translations$groupTask$zh_CN {
	Translations$groupTask$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '待辦';
	@override String get createTask => '建立待辦';
	@override String get editTask => '編輯待辦';
	@override String get taskTitle => '待辦標題';
	@override String get taskDescription => '待辦描述';
	@override String get deadline => '截止時間';
	@override String get noDeadline => '無截止時間';
	@override String get noTask => '暫無待辦';
	@override String get all => '所有';
	@override String get pending => '待處理';
	@override String get completed => '已結案';
	@override String get taskSubmitted => '待辦已提交';
	@override String get submitTask => '提交待辦';
	@override String get overdue => '已過期';
	@override String daysLeft({required Object days}) => '${days} 天後截止';
	@override String hoursLeft({required Object hours}) => '${hours} 小時後截止';
	@override String get dueSoon => '即將截止';
	@override String get submitFailed => '提交失敗，請稍後重試';
	@override String get pendingReview => '待稽核';
	@override String get taskIdMissing => '待辦ID缺失，無法檢視詳情';
	@override String get taskIdMissingSubmit => '待辦ID缺失，無法提交';
	@override String publishedAt({required Object time}) => '${time} 發佈';
	@override String completedAt({required Object time}) => '完成於 ${time}';
}

// Path: groupVote
class Translations$groupVote$zh_Hant extends Translations$groupVote$zh_CN {
	Translations$groupVote$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '群組投票';
	@override String get createVote => '建立投票';
	@override String get voteTitle => '投票標題';
	@override String get noVote => '暫無投票';
	@override String get voteEnded => '投票已結束';
	@override String totalVotes({required Object count}) => '總計 ${count} 票';
	@override String get voteSuccess => '已成功投票';
	@override String get cancelVoteSuccess => '已撤銷投票';
	@override String get eachOptionPerLine => '每行一個選項';
	@override String get statusInProgress => '進行中';
	@override String get updateVote => '變更投票';
	@override String get cancelMyVote => '撤銷我的投票';
	@override String get voteIdMissing => '投票ID缺失，無法檢視詳情';
	@override String participantCount({required Object count}) => '參與人數: ${count}';
	@override String get singleChoice => '單選';
	@override String get multipleChoice => '多選';
	@override String get endVote => '結束投票';
	@override String get alreadyVoted => '已投票';
	@override String selectedCount({required Object count}) => '已選 ${count} 項';
	@override String voteCount({required Object count}) => '${count} 票';
}

// Path: main
class Translations$main$zh_Hant extends Translations$main$zh_CN {
	Translations$main$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => '總資產';
	@override String get album => '相簿';
	@override String get appSize => '應用大小';
	@override String get arSa => '阿拉伯語（沙烏地阿拉伯）';
	@override String get audio => '音訊';
	@override String get barcodeFound => '找到條碼！';
	@override String get botQianFan => '千帆機器人';
	@override String get liveRoomWhipLabel => 'WHIP 推流位址';
	@override String get liveRoomWhepLabel => 'WHEP 拉流位址';
	@override String get cache => '快取';
	@override String get camera => '拍攝';
	@override String changeParam({required Object param}) => '更改${param}';
	@override String get chooseFromAlbum => '從相簿選擇';
	@override String get clean => '清除';
	@override String codeSentToParam({required Object param}) => '驗證碼已傳送到${param}';
	@override String get collected => '已加入收藏';
	@override String get completed => '已完結';
	@override String get copied => '已複製';
	@override String get darkModel => '深色主題';
	@override String get deDd => '德語（德國）';
	@override String get disable => '停用';
	@override String get enUs => '美國英語';
	@override String get enable => '啟用';
	@override String get expired => '已過期';
	@override String get e2eeCollectRotating => '金鑰輪換進行中，請稍後再試';
	@override String get e2eeCollectUnsupported => '伺服器暫不支援端對端加密收藏，請先升級伺服器';
	@override String get favorites => '收藏夾';
	@override String get female => '女生';
	@override String get followSystem => '跟隨系統';
	@override String get frFr => '法語（法國）';
	@override String get from => '來自';
	@override String get good => '好棒';
	@override String get hangup => '掛斷';
	@override String get iAm => '本人是';
	@override String get itIt => '義大利語（義大利）';
	@override String get jaJp => '日語（日本）';
	@override String get keepSecret => '保守祕密';
	@override String get lastActiveTime => '最近活躍時間';
	@override String get lastSeenHide => '隱藏上線狀態';
	@override String get lastSeenNever => '從未上線';
	@override String lastSeenWeeksAgo({required Object param}) => '${param}週前';
	@override String lastSeenExactTime({required Object param}) => '上次上線 ${param}';
	@override String get licenseAgreement => '《軟體許可及服務協議》';
	@override String get loudspeaker => '擴音器';
	@override String get makeYourselfInvisible => '讓自己不可見';
	@override String get makeYourselfVisible => '讓自己可見';
	@override String get male => '男生';
	@override String get manage => '營運管理';
	@override String get markStar => '加入收藏';
	@override String get multiSelect => '多選';
	@override String get myFavorites => '我的收藏夾';
	@override String get myLive => '我的直播間';
	@override String get name => '名稱';
	@override String numUnit({required Object param}) => '${param}個';
	@override String get openInBrowser => '在瀏覽器中開啟';
	@override String get or => '或';
	@override String get otherParty => '對方';
	@override String get packageSize => '套件大小';
	@override String get peerHasHungUp => '對方已掛斷';
	@override String get play => '開始播放';
	@override String pleaseInputParam({required Object param}) => '請輸入${param}';
	@override String get pleaseSelect => '請選擇';
	@override String get quote => '引言';
	@override String get recentlyUsed => '最近使用的';
	@override String get releaseEnd => '鬆開結束';
	@override String get memberDetail => '成員詳情';
	@override String get replied => '已回覆';
	@override String get ringing => '已響鈴...';
	@override String get ruRu => '俄羅斯俄語';
	@override String selectedCount({required Object count}) => '已選 (${count})';
	@override String get selected => '已選';
	@override String get sent => '已傳送';
	@override String get sentByMe => '我傳送的';
	@override String setParam({required Object param}) => '設定${param}';
	@override String get setting => '設定';
	@override String get siginQ => '已經有帳號了？';
	@override String get source => '來源';
	@override String get speakingTooShort => '說話時間太短';
	@override String get speed => '倍速';
	@override String get stillNeeded => '還需';
	@override String get storageSpace => '儲存空間';
	@override String get text => '文字';
	@override String get thisWeek => '本週';
	@override String get titleMine => '個人頁';
	@override String get tooBad => '太糟糕了';
	@override String get tryAgainQ => '想再試一次嗎？';
	@override String get type => '類型';
	@override String get unanswered => '未應答';
	@override String get unnamed => '無名稱';
	@override String get usedSpace => '已使用空間';
	@override String get you => '你';
	@override String get zhCn => '簡體中文';
	@override String get zhHant => '繁體中文';
	@override String get bound => '已綁定';
	@override String get correct => '正確';
	@override String get pendingInput => '待輸入';
	@override String get lengthCheck => '長度檢查';
	@override String get bugReport => '錯誤報告';
	@override String get deleting => '刪除中...';
	@override String get publish => '發布';
	@override String get privacyPolicy => '隱私政策';
	@override String get termsOfService => '服務條款';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => '系統預設';
	@override String get gradientBlue => '漸變藍';
	@override String get gradientPurple => '漸變紫';
	@override String get copiedToClipboard => '已複製到剪貼板';
	@override String get destroyTime => '銷毀時間';
	@override String get previewEffect => '預覽效果';
	@override String get thisIsTitleText => '這是標題文字';
	@override String get thisIsAuxiliaryText => '這是輔助說明文字';
	@override String get toBeCompleted => '待補充';
	@override String get availableCount => '可選擇';
	@override String get mostUsed => '常用';
	@override String get school => '學校';
	@override String get hobbiesAndInterests => '興趣愛好';
	@override String get interests => '興趣愛好';
	@override String get selectFromAlbum => '從相簿選擇';
	@override String get volumeUp => '調高音量';
	@override String get volumeDown => '音量減少';
	@override String fastRewind({required Object seconds}) => '倒轉 ${seconds} 秒';
	@override String get pleaseTryAgain => '請重試';
	@override String get secret => '保守祕密';
	@override String get takePhoto => '拍攝照片';
	@override String get deletingInProgressPleaseWait => '正在刪除中，請稍候...';
	@override String get collecting => '加入收藏中...';
	@override String get user => '使用者';
	@override String get recommended => '推薦';
	@override String get larger => '放大';
	@override String get fillIn => '填寫';
	@override String get msgProtectedByComplianceKey => '訊息受合規金鑰保護';
	@override String inviterLabel({required Object uid}) => '邀請人: ${uid}';
	@override String inviteeLabel({required Object uid}) => '被邀請人: ${uid}';
	@override String get mySentTab => '我發出的';
	@override String get reject => '拒絕';
	@override String get myOrders => '我的訂單';
	@override String get purchaseUnlockHint => '購買後可解鎖頻道歷史訊息與後續更新內容。';
	@override String get payingDots => '付款中...';
	@override String get purchaseAndUnlock => '立即購買並解鎖';
	@override String get orderDetail => '訂單詳情';
	@override String orderAmountLabel({required Object currency, required Object amount}) => '金額: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => '價格：${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => '端到端加密金鑰管理';
	@override String get e2eeRecoveryMethods => '金鑰恢復方法';
	@override String get e2eeDangerousOps => '危險操作';
	@override String get e2eeKeyIdLabel => '金鑰 ID';
	@override String get e2eeWarnIrreversible => '• 此操作不可撤銷';
	@override String get e2eeWarnNeedRestoreOrNew => '• 需要從備份恢復或生成新金鑰';
	@override String get gotIt => '了解了';
	@override String get webQRLoggingIn => '登入中...';
	@override String get webQRExpired => '二維碼已過期';
	@override String get webQRRefresh => '重新整理二維碼';
	@override String get webSwitchToQR => '使用 QR 碼登入';
	@override String get e2eeErrDefault => '端到端加密失敗，訊息未傳送';
	@override String get e2eeErrPeerDeviceNotReady => '有成員的裝置尚未完成安全設定，訊息未傳送；請稍後重試';
	@override String get liveRoomTitleLabel => '直播間標題';
	@override String get liveRoomTitleHint => '請輸入直播間標題';
	@override String get lightModel => '淺色模式';
	@override String get complianceKeyInfoAlgorithm => '演算法';
	@override String get complianceKeyInfoChangedWarning => '⚠️ 伺服器下發的合規公開金鑰與本地固定值不一致！若這不是管理員有意進行的輪替，請立即聯絡管理員，並停止傳送加密訊息。';
	@override String get complianceKeyInfoFetchedAt => '取得時間';
	@override String get complianceKeyInfoFingerprint => '公開金鑰指紋';
	@override String get complianceKeyInfoHint => '合規稽核金鑰用於 compliance_e2ee 模式的雙重加密。若上方指紋與管理員公布的指紋不一致，表示伺服器可能已遭竄改。';
	@override String get complianceKeyInfoKeyId => '金鑰 ID';
	@override String get complianceKeyInfoLocalPin => '裝置端固定（TOFU）';
	@override String get complianceKeyInfoPinnedAt => '固定時間';
	@override String get complianceKeyInfoPinnedNone => '尚未固定（下次取得時自動固定）';
	@override String get complianceKeyInfoRefreshFailed => '取得失敗，請檢查網路後重試';
	@override String get complianceKeyInfoServerKey => '伺服器下發的公開金鑰';
	@override String get complianceKeyInfoTitle => '合規稽核金鑰';
	@override String get e2eeErrComplianceChanged => '合規稽核金鑰已變更，訊息未傳送，請確認輪替後重試';
	@override String get e2eeErrComplianceUnavailable => '合規金鑰暫時無法使用，訊息未傳送，請稍後重試';
	@override String get e2eeErrComplianceExpired => '合規金鑰已過期，請聯絡管理員';
	@override String get complianceKeyRotationConfirmed => '合規金鑰輪換已確認，可重新發送訊息';
	@override String get complianceKeyRotationNoPending => '沒有待確認的金鑰變更';
	@override String get e2eeErrDeviceNotReady => '目前裝置未完成安全初始化，請登出後重新登入再試';
	@override String get e2eeErrProtocolMismatch => '加密協定設定異常，請更新應用程式後重試';
	@override String get e2eeErrPeerSuiteUnsupported => '對方裝置不支援要求的加密套件，訊息未傳送；請讓對方更新應用程式後重試';
	@override String get e2eeErrSessionExportFailed => '群組會話金鑰產生失敗，請稍後重試';
	@override String get safetyNumberCopied => '已複製';
	@override String get safetyNumberCopy => '複製';
	@override String get safetyNumberHint => '請透過面對面或電話與對方比對安全碼。若一致，表示你們的通訊沒有被中間人監聽；若不一致，請立即停止對話，並透過其他管道核實對方身分。驗證狀態僅保存在本機。';
	@override String get safetyNumberMarkVerified => '標記為已驗證';
	@override String get safetyNumberMarkedVerified => '已標記為已驗證';
	@override String get safetyNumberNoDevices => '對方尚未啟用端對端加密';
	@override String get safetyNumberPeerDevice => '對方裝置';
	@override String get safetyNumberReportRejected => '伺服器拒絕了該驗證事件（簽章/時效不符），未標記';
	@override String get safetyNumberReportUnavailable => '無法取得裝置資訊，未上報';
	@override String get safetyNumberVerified => '✓ 已驗證';
	@override String get safetyNumberNotVerified => '未驗證';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} 台裝置';
	@override String get safetyNumberReporting => '正在上報驗證結果...';
	@override String get safetyNumberTitle => '安全碼驗證';
	@override String get safetyNumberVerifyFailed => '取得安全碼失敗，請稍後重試';
	@override String get complianceKeyNotConfigured => '目前部署未配置合規審計金鑰';
	@override String get mineContent => '我的內容';
	@override String get mineCommonEntries => '常用入口';
	@override String get mineManagementSupport => '管理與支援';
	@override String get mineSettingsSupport => '設定與支援';
	@override String get mineStorageUsage => '管理用量';
}

// Path: mention
class Translations$mention$zh_Hant extends Translations$mention$zh_CN {
	Translations$mention$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => '全體成員';
	@override String get mentionAllHint => '通知所有群成員';
	@override String get noMatchedMember => '沒有匹配的成員';
	@override String get title => '@標註';
	@override String get noMention => '暫無@提及';
	@override String get allRead => '全部已讀';
	@override String get mentionAllDenied => '僅管理員可以 @所有人';
	@override String get navInfoMissing => '訊息定位資訊缺失，無法跳轉';
	@override String get pickButtonTooltip => '@標註成員';
}

// Path: momentFriendPicker
class Translations$momentFriendPicker$zh_Hant extends Translations$momentFriendPicker$zh_CN {
	Translations$momentFriendPicker$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get confirm => '確定';
	@override String confirmWithCount({required Object count}) => '確定(${count})';
	@override String selectedCount({required Object count}) => '已選 ${count} 人';
	@override String get emptyFriends => '暫無好友';
	@override String get tagLoadFailed => '標籤載入失敗';
	@override String get searchHint => '搜尋好友';
}

// Path: momentNotify
class Translations$momentNotify$zh_Hant extends Translations$momentNotify$zh_CN {
	Translations$momentNotify$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '互動訊息';
	@override String get emptyTitle => '暫無新訊息';
	@override String get emptyHint => '好友點贊或評論你的朋友圈後，會出現在這裡';
	@override String get actionLike => '讚了你的朋友圈';
	@override String get actionComment => '評論了你';
	@override String get markAllRead => '全部已讀';
	@override String get clearAll => '全部清空';
	@override String get clearConfirmTitle => '清空所有通知？';
	@override String get clearConfirmMessage => '清空後無法恢復';
	@override String get confirm => '確定';
	@override String get cancel => '關閉';
	@override String get delete => '刪除';
	@override String get loadFailed => '載入失敗，請稍後重試';
}

// Path: organization
class Translations$organization$zh_Hant extends Translations$organization$zh_CN {
	Translations$organization$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override late final Translations$organization$common$zh_Hant common = Translations$organization$common$zh_Hant.internal(_root);
	@override late final Translations$organization$home$zh_Hant home = Translations$organization$home$zh_Hant.internal(_root);
	@override late final Translations$organization$detail$zh_Hant detail = Translations$organization$detail$zh_Hant.internal(_root);
	@override late final Translations$organization$members$zh_Hant members = Translations$organization$members$zh_Hant.internal(_root);
	@override late final Translations$organization$invitations$zh_Hant invitations = Translations$organization$invitations$zh_Hant.internal(_root);
	@override late final Translations$organization$departments$zh_Hant departments = Translations$organization$departments$zh_Hant.internal(_root);
	@override late final Translations$organization$picker$zh_Hant picker = Translations$organization$picker$zh_Hant.internal(_root);
	@override late final Translations$organization$inviteColleagues$zh_Hant inviteColleagues = Translations$organization$inviteColleagues$zh_Hant.internal(_root);
	@override late final Translations$organization$inviteQr$zh_Hant inviteQr = Translations$organization$inviteQr$zh_Hant.internal(_root);
	@override late final Translations$organization$directory$zh_Hant directory = Translations$organization$directory$zh_Hant.internal(_root);
	@override late final Translations$organization$memberDetail$zh_Hant memberDetail = Translations$organization$memberDetail$zh_Hant.internal(_root);
	@override late final Translations$organization$manage$zh_Hant manage = Translations$organization$manage$zh_Hant.internal(_root);
	@override late final Translations$organization$contactEntry$zh_Hant contactEntry = Translations$organization$contactEntry$zh_Hant.internal(_root);
	@override late final Translations$organization$hub$zh_Hant hub = Translations$organization$hub$zh_Hant.internal(_root);
	@override late final Translations$organization$wsMembers$zh_Hant wsMembers = Translations$organization$wsMembers$zh_Hant.internal(_root);
	@override late final Translations$organization$tools$zh_Hant tools = Translations$organization$tools$zh_Hant.internal(_root);
	@override late final Translations$organization$chart$zh_Hant chart = Translations$organization$chart$zh_Hant.internal(_root);
	@override late final Translations$organization$experienceUi$zh_Hant experienceUi = Translations$organization$experienceUi$zh_Hant.internal(_root);
}

// Path: passport
class Translations$passport$zh_Hant extends Translations$passport$zh_CN {
	Translations$passport$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => '展開歷史登入記錄';
	@override String get hintEmail => '請輸入郵箱';
	@override String get hintMobile => '請輸入手機號碼';
	@override String get hintPassword => '請輸入密碼';
	@override String get hintVerifyCode => '請輸入驗證碼';
	@override String get getVerifyCode => '獲取驗證碼';
	@override String get oneKeyLogin => '一鍵登入';
	@override String get qrCodeExpired => '二維碼已過期，請重新掃碼';
	@override String get qrCodeUsed => '此二維碼已使用';
	@override String get qrLoginCancelled => '登入已取消';
	@override String get qrLoginConfirming => '登入中...';
	@override String get qrLoginCancelledByMe => '已取消登入';
	@override String get qrConnecting => '連線中...';
	@override String get qrWebLoginTitle => 'Web 端登入確認';
	@override String get qrWebLoginDesc => '請確認是否在 Web 端登入此帳號';
	@override String get qrLoginAction => '確認登入';
	@override String get qrLoginLoggedIn => '已登錄';
	@override String get qrLoginSuccess => '登入成功';
	@override String get alipayNotSupportedWeb => 'Web 平台不支援支付寶登入';
	@override String get oneKeyNotSupportedWeb => 'Web 平台不支援一鍵登入功能';
	@override String get oneKeyInitFailed => '一鍵登入服務初始化失敗，請稍後重試';
	@override String get oneKeyNoSimCard => '目前網路環境不支援，或手機沒有綁定電話卡';
	@override String get cannotGetScreenSize => '無法取得螢幕尺寸';
	@override String get oneKeyFailedRetry => '一鍵登入失敗，請檢查網路後重試';
}

// Path: splash
class Translations$splash$zh_Hant extends Translations$splash$zh_CN {
	Translations$splash$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get slogan => '暢所欲言，自在溝通';
}

// Path: talkRecord
class Translations$talkRecord$zh_Hant extends Translations$talkRecord$zh_CN {
	Translations$talkRecord$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => '準備上傳';
	@override String get uploadProgressUpload => '上傳音訊';
	@override String get uploadProgressConfirm => '確認音訊';
	@override String get uploadProgressSubmitting => '提交儲存';
	@override String get uploadProgressCompleted => '已提交，等待音訊處理';
	@override String get uploadProgressFailed => '上傳未完成，可重試';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => '已確認 ${confirmed}/${total} 段';
	@override String get aiServicesTitle => 'AI 服務';
	@override String get aiServicesSubtitle => '使用你自己的 API 帳戶，費用由供應商收取。';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => '智譜 GLM-5.3-Flash';
	@override String get aiMinimaxPurpose => '音訊轉文字與臨時說話人標籤';
	@override String get aiZhipuPurpose => '摘要草稿、決定與待辦事項';
	@override String get aiConfigured => '本裝置已設定';
	@override String get aiNotConfigured => '尚未設定';
	@override String get aiLoading => '正在讀取本裝置設定…';
	@override String get aiDeviceOnlyNotice => 'Key 僅加密儲存在目前帳號的本裝置，不上傳 IMBoy、不參與雲端備份或換機移轉。換裝置需重新輸入。';
	@override String get aiEnterprisePolicyNotice => '設定 Key 不代表已授權對外處理。企業錄音仍需企業政策允許，傳送前還需本次處理同意。';
	@override String get aiMaxNotice => '使用另行計費的智譜通用 API。Coding Plan 年度 Max 不保證涵蓋此處費用；轉寫文字會傳送至智譜。';
	@override String get aiAudioExternalNotice => '轉寫會將音訊傳送至 MiniMax，可能產生費用。每次最多 500 秒及 50 MB，由處理流程檢查及分段。';
	@override String get aiValidationNotice => '儲存不會驗證 Key 或傳送音訊與文字。實際驗證可能計費，需另行確認。';
	@override String get aiAccountChanged => '帳號或部署已變更，請返回後重新進入。本頁輸入已清空。';
	@override String get aiCredentialChanged => '本裝置設定已變更或尚未完成，請重新輸入並儲存，或返回後重試。';
	@override String get aiInvalidKey => '請輸入 16～4096 個非空白 ASCII 字元，不含換行或控制字元。';
	@override String get aiStorageFailed => '無法讀寫本裝置安全儲存，設定尚未確認。請重試；不會改用明文儲存。';
	@override String get aiUnsupportedPlatform => '此平台尚未驗證本裝置安全儲存，暫不支援儲存 Key。';
	@override String get aiKeyPlaceholder => '輸入 API Key';
	@override String get aiReplacePlaceholder => '輸入新的 API Key，不回填已有金鑰';
	@override String get aiSaveAction => '儲存在本裝置';
	@override String get aiReplaceAction => '替換本裝置金鑰';
	@override String get aiDeleteAction => '刪除本裝置金鑰';
	@override String get aiSaving => '正在儲存…';
	@override String get aiSaved => '已儲存在本裝置，尚未驗證 Key。';
	@override String get aiDeleted => '已刪除本裝置設定，錄音與既有結果保留。';
	@override String get aiReplaceTitle => '替換本裝置金鑰？';
	@override String get aiReplaceNotice => '僅替換目前帳號在本裝置的此服務設定，不影響其他帳號或已儲存記錄。';
	@override String get aiDeleteTitle => '刪除本裝置金鑰？';
	@override String get aiDeleteNotice => '停止此服務的新請求。既有錄音和結果保留；已傳送至供應商的請求無法撤回。';
	@override String get aiCancel => '取消';
	@override String get aiDoubaoTitle => '豆包語音 2.0';
	@override String get aiDoubaoPurpose => '錄音轉寫與臨時說話人標籤';
	@override String get aiDoubaoExternalNotice => '轉寫時音訊會傳送至火山引擎豆包語音，費用由供應商收取。僅設定本裝置 API Key；不會沿用 MiniMax 金鑰。';
	@override String get aiDoubaoPendingNotice => '豆包轉寫流程尚未接通，目前僅可儲存裝置設定。儲存不代表連線已驗證或可以開始轉寫。';
	@override String get aiProviderPending => '供應商仍在處理，進度已儲存。稍後繼續查詢，不會重新提交錄音。';
	@override String get aiProviderCancel => '停止此轉寫';
	@override String get aiProviderCancelNotice => '將撤銷 IMBoy 的來源與操作授權；無法保證供應商停止處理或退款。';
	@override String get aiProviderResubmit => '重新提交錄音';
	@override String get aiProviderResubmitNotice => '將建立新的轉寫，可能重複計費。原請求保留。確認重新提交並同意本次處理？';
	@override String get aiProviderCancelled => '轉寫已停止，已有錄音保留。';
	@override String get aiProviderResumePreparation => '繼續準備轉寫';
	@override String get aiProviderResumeNotice => '原任務尚未提交至供應商。本次將重新準備音訊來源，確認後依目前權限與處理同意繼續。';
	@override String get actionDelete => '刪除記錄';
	@override String get actionExport => '匯出文字';
	@override String get actionPendingIntegration => '該操作待後續版本接入（分享/匯出/刪除由對應模組聯調後開放），目前建置僅提供入口。';
	@override String get actionShare => '分享管理';
	@override String get aiAsrOptionalNotice => 'AI 轉寫為可選功能，目前可使用已設定的 MiniMax。僅錄音無需任何 AI Key。';
	@override String get aiAsrProvider => '轉寫服務';
	@override String get aiProcessSummarize => '本裝置整理摘要 / 繼續';
	@override String get aiProcessTranscribe => '本裝置轉寫 / 繼續';
	@override String get aiProcessingBalance => '供應商餘額不足。已保留進度並停止，不自動重發。';
	@override String get aiProcessingComplete => '處理結果已提交，請核對原文與摘要草稿。';
	@override String get aiProcessingConsent => 'App 僅在前台繼續提交和查詢。供應商受理後可能在離開 App 後繼續處理並計費。每步重驗權限和本次同意。已有供應商任務 ID 時只查詢；無 ID 且結果未知時停止，不自動重新提交。本機提示不能保證帳戶費用上限。';
	@override String get aiProcessingKeyInvalid => '供應商拒絕 Key。請在設定 → AI 服務核對本裝置設定；已停止，不自動重發。';
	@override String get aiProcessingRunning => '正在本裝置處理，請保持此頁開啟。';
	@override String get aiProcessingStopped => '處理已停止，錄音保留。請核對本裝置 Key、權限、設定和輸入；若已外發但結果未確認，不會自動重複呼叫。';
	@override String get aiProcessingUnknown => '供應商結果未知，可能已計費。已停止外發；需人工核對費用與原執行，不能直接重發。';
	@override String get aiUnknownRecoveryConfirm => '已核對，接受可能重複扣費';
	@override String get aiUnknownRecoveryIntents => '塊序號 / 未知請求編號';
	@override String get aiUnknownRecoveryNotice => '無法核實下列舊請求的結果與費用，可能已經扣費。確認後為同一任務建立新執行，僅重新請求未確認塊，可能重複扣費；舊未知事實與結果會保留。取消不會發送恢復請求。';
	@override String get aiUnknownRecoveryRun => '原執行';
	@override String get aiUnknownRecoveryTitle => '核對未知執行並重新請求';
	@override String get barControlsUnavailable => '錄音控制由錄音模組提供，目前建置為佔位展示';
	@override String get barExpandHint => '檢視錄音狀態';
	@override String get barInterrupted => '錄音已中斷 · 恢復需手動繼續';
	@override String get barOriginOrgFallback => '企業空間';
	@override String get barOriginPersonal => '個人空間';
	@override String get barOriginPrefix => '來自';
	@override String get barPaused => '已暫停，不計入錄音時長';
	@override String get barRecording => '正在錄音 · 本機分段儲存';
	@override String get changeConfirmAction => '確認更改';
	@override String get changeConfirmClearParticipants => '不適用於新位置的參與者選擇將被清空';
	@override String get changeConfirmKeepTitle => '已填寫的標題與筆記會保留';
	@override String get changeConfirmRecheck => '處理方式將按新位置的能力重新校驗';
	@override String changeConfirmTarget({required Object name}) => '將儲存到：${name}';
	@override String get changeConfirmTitle => '更改儲存位置';
	@override String get cleanupBlockedHoldBody => '記錄已刪除，附件受合法保留（Hold）保護；Hold 解除後繼續清理。';
	@override String get cleanupBlockedHoldTitle => '受 Hold 保護';
	@override String get cleanupBlockedRetentionBody => '記錄已刪除，附件受留存規則保護；留存期結束後繼續清理。';
	@override String get cleanupBlockedRetentionTitle => '留存期未到';
	@override String get cleanupCompleteBody => '記錄與附件均已清理完成。';
	@override String get cleanupCompleteTitle => '清理完成';
	@override String get cleanupFailedBody => '附件清理未完成。請重新整理檢視狀態；符合條件時可重試清理。';
	@override String get cleanupFailedTitle => '清理失敗';
	@override String get cleanupNoneBody => '記錄尚未進入清理流程。';
	@override String get cleanupNoneTitle => '未提交清理';
	@override String get cleanupPendingBody => '已提交清理佇列；排隊成功不代表附件位元組已刪除。';
	@override String get cleanupPendingTitle => '清理進行中';
	@override String get cleanupProcessorUnconfirmed => '處理任務仍在停止或核查，尚未確認臨時音訊副本已清理。請重新整理檢視進度。';
	@override String get cleanupRetainedBody => '部分附件仍受其他合法業務引用，暫不實體刪除。';
	@override String get cleanupRetainedTitle => '附件仍受其他業務引用';
	@override String get cleanupRetryAccepted => '已提交重試，正在讀取最新清理狀態；排隊不代表附件已刪除。';
	@override String get cleanupRetryAction => '重試清理';
	@override String get cleanupRetryFailedBody => '重試清理失敗，請稍後再次重試。';
	@override String get cleanupRetryPartial => '僅重試已耗盡且允許清理的附件；仍受保護的附件會繼續保留。';
	@override String get cleanupRetryProtected => '附件仍受保全、留存或其他有效引用保護，無法強制清理。';
	@override String get cleanupRetryReconcile => '核對同一重試請求';
	@override String get cleanupRetryRefreshFailed => '未能讀取最新狀態，請重新整理核對。';
	@override String get cleanupRetryUnavailable => '暫無法確認清理重試權限，請重新整理狀態。';
	@override String get cleanupRetryUnknown => '提交結果尚未確認。請先重新整理核對；再次提交會重用同一請求。';
	@override String get cleanupRetryWaiting => '尚未達到可重試條件。上傳能力或其他引用失效後，請重新整理狀態。';
	@override String get cleanupRetrying => '重試中…';
	@override String get cleanupUnknownBody => '暫未能取得清理狀態，可重新整理重試。';
	@override String get cleanupUnknownTitle => '清理狀態未知';
	@override String get cleanupWriteOutcomeUnknown => '附件寫入結果尚未確認，清理暫未完成。系統會保留保護狀態，由維運人員核查；可重新整理檢視進度。';
	@override String collabParticipantsCount({required Object count}) => '已選 ${count} 人';
	@override String get collabParticipantsEmpty => '未選擇參與者';
	@override String get collabParticipantsLabel => '參與者';
	@override String get collabParticipantsUnavailable => '參與者目錄待接入；可建立記錄後再授權共享。';
	@override String get collabSectionSubtitle => '選填，僅對企業記錄生效';
	@override String get collabSectionTitle => '協作資訊';
	@override String get confirmProcessingUpload => '同意處理並上傳';
	@override String get contextOrgFallback => '目前企業';
	@override String get contextPersonal => '個人空間';
	@override String get contextSectionTitle => '目前空間';
	@override String get createRecord => '建立記錄';
	@override String get deleteBackToList => '返回列表';
	@override String get deleteCleanupSectionTitle => '附件清理狀態';
	@override String get deleteConfirmAction => '刪除';
	@override String get deleteConfirmBodyPoint1 => '刪除後不再展示記錄正文與摘要。';
	@override String get deleteConfirmBodyPoint2 => '刪除會先撤銷所有人的存取權；已匯出或儲存的副本無法收回。';
	@override String get deleteConfirmBodyPoint3 => '附件按留存規則與引用情況清理；提交清理不代表位元組已立即刪除。';
	@override String get deleteConfirmDialogContent => '刪除後不再展示正文；已匯出或儲存的副本無法收回。';
	@override String get deleteConfirmTitle => '確認刪除這條記錄？';
	@override String get deleteConflictHint => '記錄已被他人更新，請重新整理後重試。';
	@override String get deleteDeleting => '刪除中…';
	@override String get deleteFailedBody => '刪除失敗，請稍後重試。';
	@override String get deleteOnlyOwner => '只有建立者可以刪除記錄。';
	@override String get deleteRefreshStatus => '重新整理清理狀態';
	@override String get deleteStatusFixtureHint => '元件階段：清理狀態來自 fixture 範例，真實清理進度待聯調。';
	@override String get deleteStatusNoContentHint => '記錄內容已不再展示。';
	@override String get deleteStatusTitle => '記錄已刪除';
	@override String get deleteTitle => '刪除記錄';
	@override String get detailNoSpeechBody => '錄音已保留。本次錄音中沒有可轉寫的語音內容。';
	@override String get detailNoSpeechTitle => '未偵測到可轉寫語音';
	@override String get detailRecordOnlyBody => '未請求轉寫，暫無原文與摘要；錄音可回聽，會後可升級轉寫。';
	@override String get detailRecordOnlyTitle => '本次記錄僅儲存錄音';
	@override String get detailTranscribeFailedBodyEditor => '轉寫失敗，錄音仍可回聽。你可重試轉寫。';
	@override String get detailTranscribeFailedBodyViewer => '轉寫失敗，錄音仍可回聽。請聯絡建立者重試。';
	@override String get detailTranscribeFailedTitle => '轉寫失敗';
	@override String get detailTranscribeRetry => '重試轉寫';
	@override String get detailTranscribingBody => '原文產生後會在此展示；處理中不顯示預計完成時間。';
	@override String get detailTranscribingTitle => '轉寫處理中';
	@override String get durationLabel => '時長';
	@override String get emptyNeverCreatedSubtitle => '面對面溝通後，在這裡儲存錄音與轉寫';
	@override String get emptyNeverCreatedTitle => '還沒有面聊記錄';
	@override String get emptyNoMatchSubtitle => '目前篩選或搜尋詞下沒有結果，可調整後重試';
	@override String get emptyNoMatchTitle => '沒有符合的記錄';
	@override String get entrySubtitleOrg => '會議與面談的團隊協作記錄';
	@override String get entrySubtitlePersonal => '面對面溝通的錄音與轉寫記錄';
	@override String get entryTitle => '面聊記錄';
	@override String get exportBlockedInstancePolicy => '目前實例未開啟匯出能力，暫不能匯出。';
	@override String get exportBlockedNoGrant => '你目前的角色沒有被授予匯出權限；匯出需建立者授權或策略允許。';
	@override String get exportBlockedOrgPolicy => '匯出已被企業策略停用，暫不能匯出。';
	@override String get exportBlockedUnknown => '未能確認目前匯出策略，暫不能匯出。';
	@override String get exportCapabilitySectionTitle => '匯出能力';
	@override String get exportConflictHint => '記錄已被他人更新，請重新整理後重試。';
	@override String get exportDownload => '儲存匯出檔案';
	@override String get exportDownloadCancelled => '已取消儲存，可再次儲存。';
	@override String get exportDownloadFailed => '下載或儲存失敗，可重試';
	@override String get exportDownloadReady => '檔案已儲存；這是獨立副本，撤銷權限不會刪除該副本。';
	@override String get exportDownloading => '正在下載並準備儲存…';
	@override String get exportExpiredBody => '下載連結已過期，請重新產生匯出。';
	@override String get exportExpiredTitle => '匯出已到期';
	@override String exportExpiresAt({required Object date}) => '有效期至 ${date}';
	@override String get exportFailedBody => '產生匯出失敗，可重試。';
	@override String get exportFixtureHint => '元件階段：下載連結為 fixture 範例，不產生真實檔案。';
	@override String get exportFormatHint => '匯出僅包含文字內容，不包含音訊與未授權參與者資訊。';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => '匯出格式';
	@override String get exportFormatTxt => '純文字 .txt';
	@override String get exportGenerate => '產生匯出';
	@override String get exportGenerating => '產生中…';
	@override String get exportIndependentCopyAck => '我已了解匯出的獨立副本無法收回';
	@override String get exportIndependentCopyBody => '匯出產生的是獨立副本；產生後無法透過刪除記錄或撤銷權限收回。';
	@override String get exportIndependentCopyTitle => '獨立副本提示';
	@override String get exportQueuedBody => '已提交產生請求；排隊不代表已產生完成，可稍後重新整理狀態。';
	@override String get exportQueuedTitle => '匯出排隊中';
	@override String get exportReadyBody => '可下載匯出檔案；下載連結短期有效，到期後需重新產生。';
	@override String get exportReadyTitle => '匯出已就緒';
	@override String get exportRefreshState => '重新整理狀態';
	@override String get exportRegenerate => '重新產生';
	@override String exportRemaining({required Object minutes}) => '剩餘約 ${minutes} 分鐘';
	@override String get exportTitle => '匯出文字';
	@override String get fieldTitleLabel => '標題';
	@override String get fieldTitlePlaceholder => '選填，方便日後查找';
	@override String get filterAll => '全部';
	@override String get filterOwned => '我建立';
	@override String get filterShared => '共享給我';
	@override String get grantEditCandidateEmpty => '沒有可授權的候選人';
	@override String get grantEditCandidateSearchHint => '搜尋姓名或帳號';
	@override String get grantEditCandidateSection => '選擇要授權的人';
	@override String get grantEditCandidatesUnavailable => '候選目錄暫不可用，請稍後重試。';
	@override String get grantEditConflict => '授權已被他人更新，請返回重新整理名單後重試；你的設定已保留。';
	@override String get grantEditExpiresHint => '可選；設定後對方到期自動失去存取權。';
	@override String grantEditExpiresOn({required Object date}) => '${date} 到期';
	@override String get grantEditExpiresSectionTitle => '到期時間';
	@override String get grantEditExportBlockedOrg => '匯出已被企業策略停用，不能在授權中開啟。';
	@override String get grantEditExportBlockedUnknown => '未能確認目前匯出策略，暫不能開啟匯出。';
	@override String get grantEditExportSectionTitle => '允許匯出';
	@override String get grantEditGranteeLabel => '被授權人';
	@override String get grantEditRoleEditorHint => '可校對原文與發言人、編輯共享筆記；不能管理分享或刪除。';
	@override String get grantEditRoleSectionTitle => '角色';
	@override String get grantEditRoleViewerHint => '可檢視記錄與回聽音訊，不能修改內容。';
	@override String get grantEditSave => '儲存權限';
	@override String get grantEditSaveFailed => '儲存失敗，請稍後重試；你的設定已保留。';
	@override String get grantEditSaving => '處理中…';
	@override String get grantEditTitle => '編輯權限';
	@override String get grantEditTitleNew => '新增授權';
	@override String get invalidBack => '返回';
	@override String get invalidBody => '該內容目前無法檢視，可能不存在或你沒有檢視權限。';
	@override String get invalidTitle => '暫時無法檢視';
	@override String get keepRecordingLocal => '暫不處理，保留本機';
	@override String get listTitle => '面聊記錄';
	@override String get loadFailedAction => '重試';
	@override String get loadFailedTitle => '記錄載入失敗';
	@override String get localDraftBadge => '本機草稿';
	@override String get markDefaultText => '手動重點';
	@override String get markPillPrefix => '重點';
	@override String maxDurationHint({required Object minutes}) => '單條錄音最長 ${minutes} 分鐘';
	@override String get micDeniedMessage => '面聊記錄需要使用麥克風錄製現場聲音。目前權限被拒絕，可重試或在系統設定中開啟。';
	@override String get micDeniedTitle => '需要麥克風權限';
	@override String get micOpenSettings => '前往設定';
	@override String get micRetry => '重試';
	@override String get microphoneStopUnconfirmed => '錄音停止尚未確認，請重試停止；若仍失敗，請關閉應用並檢查系統麥克風指示。';
	@override String get moreActionsCancel => '取消';
	@override String get moreActionsTitle => '更多操作';
	@override String get notesCancel => '取消';
	@override String get notesConflictHint => '筆記已被他人更新，請重新整理後重試；目前輸入已保留。';
	@override String get notesEditAction => '編輯';
	@override String get notesEmpty => '暫無補充筆記';
	@override String get notesFailedHint => '儲存失敗，請稍後重試；目前輸入已保留。';
	@override String get notesPlaceholder => '補充會議結論、背景資訊等';
	@override String get notesReadonlyHint => '隨記錄共享，目前為唯讀。';
	@override String get notesSave => '儲存筆記';
	@override String get notesSavedHint => '筆記已儲存';
	@override String get notesSharedHint => '隨記錄共享，所有可檢視本記錄的人可見。';
	@override String get notesTitle => '共享補充筆記';
	@override String get noticeCheckbox => '我已告知現場參與者本次錄音及其處理方式';
	@override String get noticeHint => '開始錄音前需先確認已告知';
	@override String get notificationRequiredMessage => '為保持背景錄音可見，請允許應用通知，並在系統設定中開啟錄音通知頻道。開啟後返回此頁重試；本次尚未開始錄音。';
	@override String get notificationRequiredTitle => '開啟錄音通知';
	@override String get openNotificationSettings => '前往通知設定';
	@override String get participantsAddGuest => '新增來賓';
	@override String get participantsConflict => '名單已更新，已重新整理為最新內容。請檢查後重新編輯。';
	@override String get participantsGuestLabel => '來賓名稱或標籤';
	@override String get participantsInfoHint => '參與者僅用於記錄實際參加人員，不會自動共享記錄，也不代表已核實發言人。';
	@override String get participantsInvalid => '請選擇最多100人；來賓標籤須為1–120字且不重複。人員資格可能已變更，請檢查名單。';
	@override String get participantsNoResults => '沒有符合的聯絡人或同事，請嘗試搜尋。';
	@override String get participantsRemove => '移除參與者';
	@override String get participantsSaveFailed => '未能確認儲存結果，目前選擇已保留；請重試或重新整理。';
	@override String get playbackPauseLabel => '暫停';
	@override String get playbackPlayLabel => '播放';
	@override String playbackProgressLabel({required Object position, required Object duration}) => '播放進度 ${position} / ${duration}';
	@override String get playbackTicketFailed => '播放工作階段不可用，可重試';
	@override String get playbackUnavailable => '目前無回放權限';
	@override String get prepareTitle => '新建面聊記錄';
	@override String get processingReasonLoadFailed => '未能取得處理能力，本次按僅錄音處理。';
	@override String get processingReasonQuota => '轉寫配額暫不可用，本次僅儲存錄音；錄音不受影響。';
	@override String get processingReasonUnavailable => '目前實例未設定轉寫服務，本次僅儲存錄音。';
	@override String get processingRecordOnly => '僅錄音';
	@override String get processingRecordOnlyHint => '僅儲存錄音，可隨時回聽；會後可在詳情頁升級轉寫。';
	@override String get processingRecoveryHint => '處理告知或處理器設定已更新。確認後按下方目前版本上傳並執行原先選擇的處理方式；不改變錄音時的歷史告知。';
	@override String get processingRecoveryTitle => '確認錄音處理';
	@override String get processingRecoveryUnavailable => '目前處理器不可用。錄音將保留在本機，恢復後可再次上傳。';
	@override String get processingSectionTitle => '處理方式';
	@override String get processingSummarize => '轉寫並摘要';
	@override String get processingTranscribe => '轉寫文字';
	@override String get recordingUnavailableMessage => '請檢查是否有未結束的錄音、麥克風權限和本機儲存空間。草稿及已有分段已保留。';
	@override String get recordingUnavailableTitle => '暫時無法開始錄音';
	@override String get resultBack => '返回';
	@override String get retentionPolicyLabel => '儲存期限';
	@override String get retryRecordingUpload => '重試上傳';
	@override String get returnToPlayback => '回到播放位置';
	@override String get roleEditor => '編輯者';
	@override String get roleEditorHint => '你可校對原文與發言人、編輯共享筆記；分享與刪除由建立者管理。';
	@override String get roleOwner => '建立者';
	@override String get roleViewer => '讀者';
	@override String get saveLocationEmpty => '暫無可選的儲存位置';
	@override String get saveLocationOrgSection => '有權企業';
	@override String get saveLocationPersonalSection => '個人';
	@override String get saveLocationTitle => '儲存位置';
	@override String get saveLocationWorkspaceOptional => '不指定工作區';
	@override String get saveToChangeAction => '更改';
	@override String get saveToSectionTitle => '儲存到';
	@override String get searchHint => '搜尋面聊記錄';
	@override String get segmentAdoptServer => '採用伺服器稿';
	@override String get segmentConflictBody => '你的輸入已保留，可與伺服器最新稿對比後重新提交；儲存以你的輸入為準。';
	@override String get segmentConflictTitle => '版本衝突：原文已被他人修改';
	@override String get segmentEditLabel => '校對文字';
	@override String get segmentEditPlaceholder => '修改轉寫文字';
	@override String get segmentEditTitle => '片段校對';
	@override String get segmentHumanEditedPill => '人工修訂';
	@override String segmentListenLabel({required Object time}) => '回聽 ${time}';
	@override String get segmentOriginalLabel => '原稿';
	@override String get segmentResubmit => '重新提交';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => '${speaker} 於 ${time} 的發言';
	@override String get segmentSave => '儲存校對';
	@override String get segmentSaveFailed => '儲存失敗，請稍後重試；輸入已保留。';
	@override String segmentTimeLabel({required Object time}) => '時間點 ${time}';
	@override String get shareAddEntryOrg => '新增同事';
	@override String get shareAddEntryPersonal => '新增聯絡人';
	@override String get shareAddHintOrg => '可授權目前企業內符合工作區權限的同事';
	@override String get shareAddHintPersonal => '可授權已有聯絡人';
	@override String get shareAllowExportPill => '可匯出';
	@override String get shareCardSendCancelled => '已取消傳送，未傳送新的卡片。';
	@override String get shareCardSendFailed => '傳送失敗，可重試';
	@override String get shareCardSendPending => '已加入傳送佇列，尚未收到伺服器確認；請在對話中檢視，重試不會重複建立訊息。';
	@override String get shareCardSenderUnavailable => '暫時無法開啟對話選擇器，請返回後重試。';
	@override String get shareCardSending => '處理中…';
	@override String get shareCardSent => '卡片已傳送（範例）';
	@override String get shareConflictHint => '授權已被他人更新，請重新整理後重試。';
	@override String get shareEditorCannotManageAcl => '編輯者不能管理分享權限或刪除記錄；如需調整，請聯絡建立者。';
	@override String get shareEmptyBody => '該記錄預設僅自己可見；明確授權後，對方才能檢視與回聽。';
	@override String get shareEmptyTitle => '尚未授權任何人';
	@override String shareExpiresPill({required Object date}) => '有效期至 ${date}';
	@override String get shareGrantEditAction => '編輯';
	@override String get shareGrantRevokeAction => '撤銷';
	@override String get shareGrantRoleEditor => '可校對與編輯';
	@override String get shareGrantRoleViewer => '可檢視與回聽';
	@override String get shareManageTitle => '分享管理';
	@override String get shareMyPermissionNone => '你目前沒有這條記錄的授權資訊；分享由建立者管理。';
	@override String get shareMyPermissionReadonly => '你可以檢視與回聽本記錄；分享權限由建立者管理。';
	@override String get shareMyPermissionTitle => '我的權限';
	@override String get shareOwnerRowHint => '建立者始終可以檢視與管理分享';
	@override String get shareOwnerRowLabel => '我 · 建立者';
	@override String get shareRevokeConfirmAction => '撤銷';
	@override String get shareRevokeConfirmBody => '將無法繼續存取原記錄。已匯出或儲存的副本無法收回。';
	@override String shareRevokeConfirmTitle({required Object name}) => '撤銷 ${name} 的存取權限？';
	@override String get shareRevokeFailedBody => '撤銷失敗，請稍後重試。';
	@override String get shareRevokeFailedTitle => '未能撤銷';
	@override String get shareRosterSectionTitle => '誰可以檢視';
	@override String get shareSaveFeedback => '權限已儲存';
	@override String get shareSendCard => '傳送卡片';
	@override String get shareSendCardHint => '產生面聊記錄卡片傳送給同事；對方開啟時按其權限檢視。';
	@override String get shareSendNeedsGrant => '先新增授權，才能傳送分享卡片。';
	@override String shareVisibilityOfRecord({required Object visibility}) => '目前記錄可見範圍：${visibility}';
	@override String get shareVisibilityOwnerOnly => '僅自己可見';
	@override String get shareVisibilitySectionTitle => '目前可見範圍';
	@override String shareVisibilityShared({required Object count}) => '已共享給 ${count} 人檢視';
	@override String get speakerAnonymousPill => '匿名';
	@override String get speakerAudition => '試聽片段';
	@override String get speakerClaimConflict => '該說話人已被他人認領，請建立者人工糾正。';
	@override String get speakerClaimSelf => '認領是我';
	@override String get speakerDirectoryUnavailable => '參與者目錄待接入，暫不能選擇同事；可先設定顯示名稱。';
	@override String get speakerManualPill => '人工標記';
	@override String get speakerMarkColleague => '標記同事';
	@override String get speakerSelfClaimPill => '本人認領';
	@override String get speakerSetName => '設定顯示名稱';
	@override String get speakerSetNameConfirm => '儲存';
	@override String get speakerSetNameTitle => '設定顯示名稱';
	@override String get speakerSourceHint => '該署名為人工標記或本人認領，不構成身分驗證。';
	@override String get speakerUnknown => '未知說話人';
	@override String get speakersEntry => '發言人校對';
	@override String get speakersScopeHint => '說話人設定只作用於本記錄；人工標記不等於本人認證，也不會建立聲紋檔案。';
	@override String get speakersTitle => '發言人校對';
	@override String get startRecording => '開始錄音';
	@override String get statusAssembling => '音訊合成中';
	@override String get statusNoSpeech => '未偵測到可轉寫語音';
	@override String get statusRecordOnly => '僅錄音';
	@override String get statusRecording => '錄音中';
	@override String get statusTranscribeFailed => '轉寫失敗，錄音仍可回聽';
	@override String get statusTranscribeQueued => '轉寫排隊中';
	@override String get statusTranscribeReady => '已轉寫';
	@override String get statusTranscribeRunning => '轉寫中';
	@override String get statusUploadFailed => '上傳失敗，可重試';
	@override String get statusUploading => '上傳中';
	@override String get statusVerifying => '上傳校驗中';
	@override String get summaryActionsTitle => '待辦草稿';
	@override String get summaryAssigneeUnset => '負責人未定';
	@override String get summaryDecisionsTitle => '討論重點';
	@override String get summaryDraftBadge => 'AI 整理草稿 · 使用前請核對';
	@override String get summaryFailed => '摘要產生失敗，可稍後重試。';
	@override String get summaryJumpToSource => '檢視原文出處';
	@override String get summaryNoSource => '尚無原文，暫不能產生摘要。';
	@override String get summaryNotGenerated => '已產生原文，尚未請求摘要。';
	@override String get summaryQueued => '摘要已排隊，產生後展示。';
	@override String get summaryRunning => '摘要整理中，產生後展示。';
	@override String get summarySectionTitle => '摘要';
	@override String get summaryStaleBanner => '原文或署名已更新，摘要可能過時';
	@override String get summaryUnavailable => '目前實例未設定摘要服務。';
	@override String get tabSummary => '摘要';
	@override String get tabTranscript => '原文';
	@override String get transcriptEmpty => '暫無原文片段';
	@override String transcriptHitCount({required Object count}) => '命中 ${count} 處，點選時間點回聽定位';
	@override String get transcriptNoHit => '沒有命中片段';
	@override String get transcriptSearchHint => '搜尋原文關鍵字';
	@override String get transferBackToDetail => '返回詳情';
	@override String get transferCandidateEmpty => '沒有符合條件的候選同事';
	@override String get transferCandidateHint => '候選為目前企業內符合工作區權限的同事；最終資格由伺服器裁決。';
	@override String get transferCandidateSectionTitle => '選擇新責任人';
	@override String get transferConfirmAction => '確認移交';
	@override String get transferConfirmKeepOff => '移交後你將不再保留檢視權限，也無法再管理這條記錄。';
	@override String get transferConfirmKeepOn => '移交後你保留檢視權限，但管理權歸新責任人。';
	@override String transferConfirmTarget({required Object name}) => '將把管理責任移交給：${name}';
	@override String get transferConfirmTitle => '確認移交管理責任？';
	@override String get transferConflictHint => '記錄已被他人更新，請重新整理後重試。';
	@override String get transferCreatedByHint => '建立者記錄保持不變；此動作與分享權限相互獨立。';
	@override String get transferFailedBody => '移交失敗，請稍後重試。';
	@override String get transferKeepDefaultHint => '預設不保留：移交後你將無法繼續存取這條記錄。';
	@override String get transferKeepOnHint => '保留後你仍可檢視與回聽，但分享與刪除由新責任人管理。';
	@override String get transferKeepSectionTitle => '原責任人存取';
	@override String get transferKeepViewer => '移交後保留我的檢視權限';
	@override String get transferOnlyOwner => '只有目前管理責任人可以移交管理責任。';
	@override String get transferPersonalUnsupported => '個人記錄暫不支援移交管理責任。';
	@override String get transferScopeHint => '移交僅變更管理責任人；記錄歸屬（企業與工作區）保持不變。';
	@override String get transferSubmit => '移交管理責任';
	@override String get transferSubmitting => '移交中…';
	@override String get transferSuccessKeptAccess => '你仍保留檢視權限；分享管理由新責任人負責。';
	@override String transferSuccessOwner({required Object name}) => '新責任人：${name}';
	@override String get transferSuccessScopeUnchanged => '記錄歸屬保持不變（企業與工作區不變）。';
	@override String get transferSuccessTitle => '管理責任已移交';
	@override String get transferTitle => '移交管理責任';
	@override String get untitledRecord => '未命名記錄';
	@override String get uploadNoticeHint => '請確認目前錄音告知。本次確認用於現在上傳；不會改寫錄音開始時的歷史確認，也不會更改儲存空間。';
	@override String get uploadNoticeTitle => '上傳前確認';
	@override String get uploadRecording => '上傳錄音';
	@override String get visibilityOwnerOnly => '僅自己可見';
	@override String get visibilityShared => '已共享';
}

// Path: welcome
class Translations$welcome$zh_Hant extends Translations$welcome$zh_CN {
	Translations$welcome$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get step1Title => '簡單連接';
	@override String get step1Desc => '體驗無縫溝通的樂趣。 隨時隨地，暢所欲言。';
	@override String get step2Title => '安全又私密';
	@override String get step2Desc => '端到端加密 保護你的個人時刻只屬於你自己。';
	@override String get step3Title => '準備探索？';
	@override String get step3Desc => '加入一個充滿活力的社區。 讓對話開始吧！';
	@override String get next => '下一個步驟';
	@override String get getStarted => '開始使用';
	@override String get skip => '跳過';
}

// Path: workspace
class Translations$workspace$zh_Hant extends Translations$workspace$zh_CN {
	Translations$workspace$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get navOverview => '總覽';
	@override String get navProjects => '專案';
	@override String get navChannels => '頻道';
	@override String get navGroups => '群組';
	@override String get pickerTitle => '我的工作區';
	@override String get switchWorkspace => '切換工作區';
	@override String get pickerEmptyTitle => '還沒有工作區';
	@override String get pickerEmptySubtitle => '建立一個工作區，3 分鐘開啟團隊協作（自動建立 Announcements 頻道與 General 群）';
	@override String get archivedBadge => '已封存';
	@override String get emptyNoWorkspace => '請先選擇或建立一個工作區';
	@override String get experienceModePersonal => '個人';
	@override String get switchToPersonal => '切換到個人';
	@override String get createTitle => '建立工作區';
	@override String get createDesc => '一次建立，自動完成：工作區、你（Owner 工作區成員身分）、Announcements 頻道與 General 群。全部成功或全部還原。';
	@override String get createNameLabel => '工作區名稱';
	@override String get createNameHint => '例如：官網改版專案小組';
	@override String get createNameRequired => '工作區名稱不能為空';
	@override String get createSubmit => '建立';
	@override String get createEntry => '建立工作區';
	@override String get createSuccess => '工作區建立成功';
	@override String get createIdempotentHit => '已存在同名工作區，直接進入';
	@override String get createTemplateTitle => '將自動初始化';
	@override String get createTemplateChannel => 'Announcements 頻道（你成為頻道發布者與訂閱者）';
	@override String get createTemplateGroup => 'General 群（你成為群成員）';
	@override String get createTemplateOwner => '你成為工作區 Owner（工作區成員）';
	@override String get overviewTitle => '總覽';
	@override String get overviewResources => '資源摘要';
	@override String get overviewPinnedContent => '頻道置頂內容';
	@override String get overviewPinnedEmpty => '頻道暫無置頂內容；群組公告不在此聚合（群組公告屬於各個群）';
	@override String get overviewRecentFiles => '最近檔案';
	@override String get overviewRecentFilesEmpty => '最近上傳的檔案會在此顯示；也可在各頻道內查看附件';
	@override String get membersTitle => '工作區成員';
	@override String membersCountLabel({required Object count}) => '${count} 位成員';
	@override String get membersEmpty => '暫無工作區成員';
	@override String get membersEmptySubtitle => '邀請已註冊使用者成為工作區成員（Owner / Member / Guest）';
	@override String get membersViewAll => '查看所有';
	@override String get projectsEmptyTitle => '還沒有專案';
	@override String get projectsEmptySubtitle => '專案用於追蹤明確的交付目標；只有頻道和群組的社群型工作區同樣適用';
	@override String get channelsEmptyTitle => '還沒有工作區頻道';
	@override String get channelsEmptySubtitle => '頻道用於持續發布內容（公告/資料），討論請去群組';
	@override String channelTileSubtitle({required Object count}) => '${count} 位訂閱者';
	@override String get channelDetailTitle => '頻道';
	@override String get groupsEmptyTitle => '你還沒有加入工作區群組';
	@override String get groupsEmptySubtitle => '群組是工作區裡的即時討論空間（聊天唯一入口）';
	@override String groupTileSubtitle({required Object count}) => '${count} 位群成員';
	@override String get inviteTitle => '邀請工作區成員';
	@override String get inviteDesc => '僅支援邀請已註冊使用者；加入工作區不會自動入群或訂閱頻道——可同時加入 General 群，並發送 Announcements 頻道邀請';
	@override String get inviteSearchHint => '依使用者名稱 / 使用者 ID 搜尋';
	@override String get inviteEntry => '邀請工作區成員';
	@override String get inviteJoinGroupOption => '同時加入 General 群（成為群成員）';
	@override String get inviteSubscribeChannelOption => '同時發送 Announcements 頻道邀請';
	@override String get inviteOptionUnavailable => '找不到對應資源，此選項不可用';
	@override String get inviteSubmit => '發送邀請';
	@override String get inviteResultsTitle => '結果（三條獨立）';
	@override String get inviteResultWorkspace => '加入工作區（成為工作區成員）';
	@override String get inviteResultGroup => '加入 General 群（成為群成員）';
	@override String get inviteResultChannel => '發送 Announcements 頻道邀請（對方接受後成為訂閱者）';
	@override String get resultIdle => '未執行';
	@override String get resultRunning => '進行中';
	@override String get resultSuccess => '執行成功';
	@override String get resultFailed => '失敗';
	@override String get joinEntry => '加入工作區';
	@override String get joinByTeamCode => '用團隊碼加入工作區';
	@override String get joinTitle => '加入工作區';
	@override String get joinDesc => '輸入團隊碼即可加入工作區';
	@override String get joinCodeLabel => '團隊碼';
	@override String get joinCodeHint => '8 位大寫字母或數字';
	@override String get joinSubmit => '送出';
	@override String joinSuccess({required Object name}) => '你已加入「${name}」';
	@override String get joinAlreadyMember => '你已在此工作區中';
	@override String get joinInvalidCode => '團隊碼無效或已失效';
	@override String get joinExpiredCode => '團隊碼已過期';
	@override String get inviteCodeSectionTitle => '團隊碼邀請';
	@override String get inviteCodeGenerate => '產生團隊碼';
	@override String get inviteCodeCopy => '複製';
	@override String get inviteCodeRevoke => '撤銷';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => '效期至 ${expiresAt}';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => '移除工作區成員 ${name}';
	@override String get removeMemberDesc => '移除後其工作區存取即失效；若其仍有未完成任務或負責的專案，伺服器端會回傳衝突清單並取消本次移除';
	@override String get removeMemberConfirm => '確認移除';
	@override String changeRoleTitle({required Object name}) => '修改 ${name} 的工作區角色';
	@override String transferTitle({required Object name}) => '轉移主 Owner 給 ${name}';
	@override String get transferDesc => '轉移後你成為一般工作區成員（Member），對方獲得全部治理權';
	@override String get transferConfirm => '確認轉移';
	@override String get governanceTitle => '工作區治理';
	@override String get brandingEntry => '品牌設定（名稱 / Logo / 主色）';
	@override String get archiveEntry => '封存工作區';
	@override String get restoreEntry => '還原工作區';
	@override String get archiveTitle => '封存工作區';
	@override String get archiveDesc => '封存後全員唯讀（寫入操作會被伺服器端拒絕），可隨時還原';
	@override String get archiveConfirm => '確認封存';
	@override String get restoreTitle => '還原工作區';
	@override String get restoreDesc => '還原後工作區即可讀寫';
	@override String get restoreConfirm => '確認還原';
	@override String get archivedBanner => '工作區已封存：內容可查看，寫入操作已停用；Owner 可在成員頁還原';
	@override String get brandingTitle => '工作區品牌';
	@override String get brandingNameLabel => '品牌名稱';
	@override String get brandingLogoLabel => 'Logo 網址';
	@override String get brandingLogoHint => 'https://…（工作區 Logo 圖片網址）';
	@override String get brandingColorLabel => '品牌主色 primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => '僅支援 #RRGGBB / #AARRGGBB；非法值改用預設主題色';
	@override String get brandingColorInvalid => '主色格式不正確，僅支援 #RRGGBB / #AARRGGBB';
	@override String get brandingSaved => '品牌設定已儲存';
	@override String get brandingPreview => '主色預覽';
	@override String get brandingPreviewApplied => '目前主色將在工作區內生效';
	@override String get brandingPreviewFallback => '未設定或非法值時，使用預設主題色';
	@override String get projectCreateEntry => '新增專案';
	@override String get projectCreateTitle => '新增專案';
	@override String get projectNameLabel => '專案名稱';
	@override String get projectNameHint => '例如：官網改版';
	@override String get projectNameRequired => '專案名稱不能為空';
	@override String get projectDescLabel => '專案描述（選填）';
	@override String get projectDescHint => '這個專案要交付什麼？';
	@override String get projectSubmit => '建立';
	@override String get projectCreateSuccess => '專案建立成功';
	@override String get projectDetailTitle => '專案詳情';
	@override String get projectOwnerLabel => '負責人';
	@override String get projectStatusLabel => '狀態';
	@override String get projectStatusActive => '進行中';
	@override String get projectStatusDone => '已結案';
	@override String get projectMarkDone => '標記為已結案';
	@override String get projectReopen => '重新開啟專案';
	@override String get projectStatusChanged => '專案狀態已更新';
	@override String get projectTasksSection => '任務';
	@override String get taskNewEntry => '新增任務';
	@override String get taskFormCreateTitle => '新增任務';
	@override String get taskFormEditTitle => '編輯任務';
	@override String get taskTitleLabel => '任務標題';
	@override String get taskTitleRequired => '任務標題不能為空';
	@override String get taskAssigneeLabel => '負責人（工作區成員）';
	@override String get taskAssigneeNone => '暫不指派';
	@override String get taskAssigneeRefresh => '重新整理負責人候選';
	@override String get taskSubmitCreate => '建立任務';
	@override String get taskSubmitSave => '儲存';
	@override String get taskCreatedToast => '任務已建立';
	@override String get taskExistingToast => '相同標題的任務已存在，直接使用既有任務';
	@override String get taskUpdatedToast => '任務已儲存';
	@override String get taskFilterAll => '所有';
	@override String get taskStatusTodo => '待辦';
	@override String get taskStatusDoing => '進行中';
	@override String get taskStatusReview => '審核中';
	@override String get taskStatusDone => '已結案';
	@override String taskAdvanceTo({required Object status}) => '推進到「${status}」';
	@override String taskFallbackMenuTitle({required Object title}) => '回退 ${title} 至…';
	@override String taskStatusMovedToast({required Object status}) => '已流轉到「${status}」';
	@override String get taskEmptyTitle => '還沒有任務';
	@override String get taskEmptySubtitle => '以四種狀態追蹤執行：待辦 → 進行中 → 審核中 → 已結案';
	@override String get projectsLoadMore => '載入更多';
	@override String get projectW2SectionTitle => '專案協作';
	@override String get projectMembersEntry => '成員';
	@override String get projectMilestonesEntry => '專案里程碑';
	@override String get projectChannelsEntry => '專案頻道';
	@override String get projectInsightsEntry => '內容聚合';
	@override String get projectNoPermission => '無權限：僅專案成員、專案負責人或工作區 Owner 可查看';
	@override String get projectGuestReadonly => '訪客（Guest）身分對專案唯讀';
	@override String get projectLoadMore => '載入更多';
	@override String get projectMembersTitle => '專案成員';
	@override String get projectMemberEmptyTitle => '還沒有專案成員';
	@override String get projectMemberEmptySubtitle => '專案負責人可邀請已註冊使用者加入此專案';
	@override String get projectMemberInviteTitle => '邀請專案成員';
	@override String get projectMemberInviteFieldHint => '要邀請的已註冊使用者 ID';
	@override String get projectMemberInviteInvalidUid => '請輸入有效的使用者 ID';
	@override String get projectMemberInviteSubmit => '邀請';
	@override String get projectMemberInviteSuccess => '已加入專案成員';
	@override String get projectMemberInviteExisting => '該使用者已是專案成員';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => '移除專案成員 ${name}';
	@override String get projectMemberRemoveConfirmDesc => '移除後該使用者將失去此專案內容的存取權（可重新邀請）';
	@override String get projectMemberRemoveSubmit => '移出專案';
	@override String get projectMemberRemovedToast => '已移出專案';
	@override String get projectMemberAlreadyRemovedToast => '該使用者已不在專案成員中';
	@override String projectMemberTransferTitle({required Object name}) => '轉移專案負責人給 ${name}';
	@override String get projectMemberTransferDesc => '轉移後對方獲得此專案的完整管理權';
	@override String get projectMemberTransferConfirm => '確認轉移';
	@override String get projectMemberTransferDoneToast => '專案負責人已轉移';
	@override String get projectMilestonesTitle => '專案里程碑';
	@override String get projectMilestoneEmptyTitle => '還沒有里程碑';
	@override String get projectMilestoneEmptySubtitle => '以里程碑標記專案的關鍵節點（計畫中 → 已達成，單向）';
	@override String get projectMilestoneCreateTitle => '新增里程碑';
	@override String get projectMilestoneNameLabel => '名稱';
	@override String get projectMilestoneNameRequired => '里程碑名稱不能為空';
	@override String get projectMilestoneDueDateLabel => '截止日期（YYYY-MM-DD，選填）';
	@override String get projectMilestoneDueDateInvalid => '日期格式應為 YYYY-MM-DD';
	@override String get projectMilestoneCreateSubmit => '建立';
	@override String get projectMilestoneCreatedToast => '里程碑已建立';
	@override String get projectMilestoneFilterAll => '所有';
	@override String get projectMilestoneFilterPlanned => '計畫中';
	@override String get projectMilestoneFilterReached => '已達成';
	@override String get projectMilestoneReach => '標記達成';
	@override String get projectMilestoneReachedToast => '里程碑已達成';
	@override String get projectMilestoneAlreadyReachedToast => '該里程碑已達成';
	@override String get projectMilestoneReachedHint => '已達成（不可回復）';
	@override String get projectMilestoneDueLabel => '截止日';
	@override String get projectChannelsTitle => '專案頻道';
	@override String get projectChannelEmptyTitle => '還沒有關聯頻道';
	@override String get projectChannelEmptySubtitle => '關聯工作區頻道後，其置頂內容與最近貼文會聚合進此專案';
	@override String get projectChannelLinkTitle => '選擇要關聯的頻道';
	@override String get projectChannelNoCandidate => '沒有可關聯的候選頻道';
	@override String get projectChannelLinkedToast => '頻道已關聯';
	@override String get projectChannelLinkExistingToast => '該頻道已關聯';
	@override String projectChannelUnlinkTitle({required Object name}) => '解除關聯 ${name}';
	@override String get projectChannelUnlinkDesc => '解除後該頻道內容不再聚合進此專案';
	@override String get projectChannelUnlinkSubmit => '解除關聯';
	@override String get projectChannelUnlinkedToast => '已解除關聯';
	@override String get projectInsightsTabPinned => '置頂訊息';
	@override String get projectInsightsTabResources => '資源連結';
	@override String get projectInsightsTabActivity => '專案動態';
	@override String get projectInsightsTabPosts => '相關貼文';
	@override String get projectInsightsPinnedEmpty => '關聯頻道暫無置頂內容';
	@override String get projectInsightsResourcesEmpty => '專案暫無資源連結';
	@override String get projectInsightsActivityEmpty => '專案暫無動態';
	@override String get projectInsightsPostsEmpty => '關聯頻道暫無貼文';
	@override String projectInsightsPostAuthor({required Object name}) => '${name} 發布';
	@override String get advancedFeatures => '進階功能';
	@override String get assistantEntry => '智能助理';
	@override String get comingSoon => '即將上線';
	@override String get createOrJoinEnterprise => '建立 / 加入企業';
	@override String get featureComingSoon => '功能開發中';
	@override String get filterDm => '單聊';
	@override String get filterEdit => '編輯';
	@override String get filterEmptyTitle => '暫無符合條件的會話';
	@override String get filterExternalChat => '外部聊天';
	@override String get filterFlagged => '標記';
	@override String get filterInternalChat => '內部聊天';
	@override String get filterMentions => '@我';
	@override String get filterUnread => '未讀';
	@override String get filterUnreadEmptyTitle => '暫無未讀會話';
	@override String get myCard => '我的名片';
	@override String get orgUnverified => '未認證';
	@override String get recordFaceChat => '記錄面聊';
	@override String get smartSummary => '智能總結';
	@override String get tabSchedule => '日程';
	@override String get tabTodo => '待辦';
	@override String get takeABreak => '休息一下';
	@override String get todoEmptyTitle => '暫無待辦';
	@override String get contentProtectedPending => '內容已暫時隱藏，等待重新授權';
	@override String get contentProtectedRetry => '重新驗證';
	@override String get contentRevoked => '你已無權查看此工作區內容';
}

// Path: account.alipaySim
class Translations$account$alipaySim$zh_Hant extends Translations$account$alipaySim$zh_CN {
	Translations$account$alipaySim$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get selectMethod => '選擇付款方式';
	@override String get confirmPay => '確認付款';
	@override String get enterPassword => '請輸入支付密碼';
	@override String get alipaySuccess => '付款成功';
	@override String get huabei => '花唄分期';
	@override String get energy => '付款成功得綠色能量 5g';
	@override String get storeName => '資訊科技旗艦店';
	@override String get paymentAmount => '金額：';
	@override String get balanceSource => '帳戶餘額';
}

// Path: chat.inbox
class Translations$chat$inbox$zh_Hant extends Translations$chat$inbox$zh_CN {
	Translations$chat$inbox$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => '私訊';
	@override String get searchHint => '搜尋名稱或最新訊息';
	@override String get searchHistory => '搜尋歷史訊息';
	@override String get unreadEmpty => '沒有未讀或待處理訊息';
	@override String get emptyFilter => '此分類沒有對話';
	@override String get clearFilters => '查看所有訊息';
	@override String get channelLoadFailed => '頻道訊息載入失敗';
	@override String get notificationSettings => '通知設定';
	@override String get channelOnly => '僅在頻道頁顯示';
	@override String get channelOnlyDescription => '保留訂閱與通知，可在頻道頁恢復至訊息頁。';
	@override String get restoreToInbox => '在訊息頁顯示';
	@override String get actionFailed => '操作失敗，請重試';
	@override String get undo => '復原';
	@override String get openChannels => '前往頻道';
	@override String get channelEmptyDescription => '在頻道頁更新訂閱清單，也可以恢復已隱藏的頻道。';
}

// Path: customerService.governance
class Translations$customerService$governance$zh_Hant extends Translations$customerService$governance$zh_CN {
	Translations$customerService$governance$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get actionDone => '操作已生效';
	@override String get actionFailed => '操作失敗，請稍後重試';
	@override String get errorForbidden => '無治理權限：客服治理僅對企業 owner/admin 開放';
	@override String get errorLoadFailed => '載入失敗';
	@override String get errorNoDefaultWorkspace => '企業未設定預設工作區，無法確定客服治理作用域';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg}（${code}）';
	@override String get limitAdjustAction => '調整額度';
	@override String get limitAdjustTitle => '調整席位額度';
	@override String get limitAtCapacity => '已達上限';
	@override String get limitCardTitle => '席位額度';
	@override String get limitClearAction => '清除限制（不限）';
	@override String get limitInputLabel => '席位上限（正整數，留空 = 不限）';
	@override String get limitInvalidInput => '請輸入正整數';
	@override String get limitSaved => '額度已更新';
	@override String get limitUnlimited => '不限';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} 席位';
	@override String get resumeAction => '啟用坐席';
	@override String get retry => '重試';
	@override String get scopeNote => '本頁為企業治理面（owner/admin）；伺服器 403 是最終權限裁決。';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} 對話';
	@override String get seatEnabledBadge => '啟用';
	@override String seatIdentityLabel({required Object identity}) => '坐席 ${identity}';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => '席位額度已滿：已用 ${used}/${limit}，無法新增坐席（seat_limit_exceeded）';
	@override String get seatLoadMore => '載入更多';
	@override String get seatSuspendedBadge => '已停用';
	@override String get seatsEmpty => '暫無坐席席位';
	@override String get seatsSectionTitle => '坐席席位';
	@override String get suspendAction => '停用坐席';
	@override String get suspendConfirmBody => '停用後不能再接新對話；進行中的對話不受影響，可隨時再啟用。';
	@override String get suspendConfirmTitle => '停用該坐席？';
	@override String get title => '客服治理';
}

// Path: organization.common
class Translations$organization$common$zh_Hant extends Translations$organization$common$zh_CN {
	Translations$organization$common$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get moreActions => '更多操作';
	@override String get rename => '重新命名';
	@override String get close => '關閉';
	@override String get reload => '重新載入';
	@override String get createFailed => '建立失敗';
	@override String get addFailed => '新增失敗';
	@override String get confirmArchive => '確認封存';
	@override String get forbidden403 => '無權執行該操作（403）';
	@override String get noMembers => '尚無成員';
	@override String get targetUidHint => '對方使用者 UID（數字）';
	@override String get uidMustBePositive => '使用者 UID 必須是正整數';
	@override String get loading => '載入中…';
	@override String get loadMore => '載入更多';
	@override String get orgStatusPending => '審核中';
	@override String get orgStatusRejected => '未通過審核';
}

// Path: organization.home
class Translations$organization$home$zh_Hant extends Translations$organization$home$zh_CN {
	Translations$organization$home$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get createOrg => '建立企業';
	@override String get orgNameLabel => '企業名稱（1-200 字元）';
	@override String createFailedWith({required Object msg, required Object code}) => '建立失敗：${msg} (${code})';
	@override String get createSubmittedPendingReview => '已提交，等待營運審核，審核通過後企業可正常使用';
	@override String get tabOrg => '企業';
	@override String get myInvitations => '我的邀請';
	@override String get emptyHint => '尚未加入任何企業\n下拉重新整理或點擊右上角建立';
}

// Path: organization.detail
class Translations$organization$detail$zh_Hant extends Translations$organization$detail$zh_CN {
	Translations$organization$detail$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => '退出企業';
	@override String get leaveOrgBody => '退出後將失去本企業的通訊錄、群、頻道及資料存取資格；企業資料會保留。重新加入需要邀請。';
	@override String get leaveFailed => '退出失敗';
	@override String get leaveOwnerHint => '請先移交企業負責人，再退出企業';
	@override String get leaveCleanupFailed => '已退出企業，但本機偏好清理失敗，請重新啟動後確認空間';
	@override String get title => '企業詳情';
	@override String get notFound => '企業不存在';
	@override String get archiveOrg => '封存企業';
	@override String get archiveConfirmBody => '封存後企業進入唯讀態，全部寫入操作 fail-closed，僅還原（restore）可解鎖。成員與資料不會被刪除。';
	@override String get restoreOrg => '還原企業';
	@override String get restoreConfirmBody => '還原後企業回到 active 態，寫入入口重新開放。';
	@override String get confirmRestore => '確認還原';
	@override String get restoreFailed => '還原失敗';
	@override String get archiveFailed => '封存失敗';
	@override String get renameOrgTitle => '修改企業名稱';
	@override String get renameOrgLabel => '企業名稱（1-200 字元）';
	@override String get renameAction => '修改名稱';
	@override String get renameFailed => '重新命名失敗';
	@override String get deletionPreflight => '帳號刪除預檢';
	@override String get deletionPreflightDesc => '查看本帳號被哪些依賴域阻塞刪除';
	@override String observedAt({required Object ts}) => '觀察時刻：${ts}';
	@override String factDomains({required Object domains}) => '覆蓋依賴域：${domains}';
	@override String get noBlockers => '無阻塞項';
	@override String get blockers => '阻塞項：';
	@override String get factUnavailable => '依賴域事實不可用，刪除預檢被拒絕（fail-closed）';
	@override String preflightFailed({required Object msg, required Object code}) => '預檢失敗：${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => '我的角色：${role} · 狀態：${status}';
	@override String get archivedBadge => '企業已封存（唯讀）';
	@override String get archivedHint => '封存期間全部寫入操作被拒絕，僅還原操作可用';
	@override String defaultWsSet({required Object id}) => '預設 Workspace：${id}';
	@override String get defaultWsUnset => '預設 Workspace：未設定';
	@override String get defaultWsNote => '指向事實，不代表任何 workspace 成員身分';
	@override String get memberList => '成員列表';
	@override String get memberListRestricted => '成員列表（僅 owner/admin 可查看）';
	@override String get invitationManage => '邀請管理';
	@override String get invitationManageRestricted => '邀請管理（僅 owner/admin 可管理）';
	@override String get deptEntry => '部門目錄';
	@override String get deptEntryRestricted => '部門目錄（管理操作僅限授權者）';
	@override String get more => '更多';
	@override String get archiveEntrySubtitle => '進入唯讀態；可隨時還原';
	@override String get restoreEntrySubtitle => '回到 active 態';
}

// Path: organization.members
class Translations$organization$members$zh_Hant extends Translations$organization$members$zh_CN {
	Translations$organization$members$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '成員';
	@override String loadMoreFailed({required Object err}) => '載入更多失敗：${err}';
	@override String get changeRole => '變更角色';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => '將「${name}」的角色由 ${from} 調整為 ${to}。';
	@override String get confirmChange => '確認變更';
	@override String get changeRoleFailed => '角色變更失敗';
	@override String get removeMember => '移除成員';
	@override String removeMemberBody({required Object name}) => '將「${name}」移出本企業。該操作不會刪除其帳號。';
	@override String get confirmRemove => '確認移除';
	@override String get removeFailed => '移除失敗';
	@override String get transferOwner => '移轉擁有者';
	@override String transferOwnerBody({required Object name}) => '企業有且僅有一個 owner（C04）：確認將「${name}」設為擁有者，\n你將降級為普通管理員／成員。該操作直接影響企業控制權。';
	@override String get confirmTransfer => '確認移轉';
	@override String get transferFailed => '移轉失敗';
	@override String get demoteToMember => '降級為成員';
	@override String get promoteToAdmin => '升級為管理員';
	@override String transferOwnerTo({required Object name}) => '移轉擁有者給「${name}」';
	@override String get ownerCannotChangeHere => 'Owner 不可在此變更；請使用「移轉擁有者」';
	@override String get viewDetail => '查看詳情';
	@override String get suspendMember => '暫停成員';
	@override String suspendBody({required Object name}) => '暫停「${name}」在本企業的存取權限（即時生效；不影響其個人帳號與其他企業）。可隨時恢復。';
	@override String get confirmSuspend => '確認暫停';
	@override String get suspendFailed => '暫停失敗';
	@override String get restoreMember => '恢復成員';
	@override String restoreBody({required Object name}) => '恢復「${name}」在本企業的存取權限。';
	@override String get confirmRestoreMember => '確認恢復';
	@override String get restoreFailed => '恢復失敗';
	@override String get offboardMember => '離場（終態）';
	@override String offboardBody({required Object name}) => '「${name}」將離場本企業：removed 終態、不可復原，如需再次加入須重新邀請。';
	@override String get confirmOffboard => '確認離場';
	@override String get offboardFailed => '離場失敗';
	@override String get empty => '尚無成員';
}

// Path: organization.invitations
class Translations$organization$invitations$zh_Hant extends Translations$organization$invitations$zh_CN {
	Translations$organization$invitations$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => '邀請成員';
	@override String get invitationCreated => '邀請已建立';
	@override String get tokenOnceNotice => '領取令牌（token）只顯示這一次，請立即複製並線下轉交對方：';
	@override String get tokenCopied => '已複製令牌';
	@override String get copyToken => '複製令牌';
	@override String inviteFailed({required Object msg, required Object code}) => '邀請失敗：${msg} (${code})';
	@override String get acceptTitle => '接受邀請';
	@override String acceptBody({required Object orgId}) => '接受後你將加入企業 ${orgId}；\n該邀請一次性生效，成員資格以伺服器為準。';
	@override String get confirmAccept => '確認接受';
	@override String get acceptFailed => '接受失敗';
	@override String get rejectTitle => '拒絕邀請';
	@override String get rejectBody => '拒絕後該邀請進入終態，不可再接受。';
	@override String get confirmReject => '確認拒絕';
	@override String get rejectFailed => '拒絕失敗';
	@override String get revokeTitle => '撤銷邀請';
	@override String get revokeBody => '撤銷後該邀請進入終態，目標使用者無法再憑令牌接受。';
	@override String get confirmRevoke => '確認撤銷';
	@override String get revokeFailed => '撤銷失敗';
	@override String get myInvitations => '我的邀請';
	@override String get manageInvitations => '邀請管理';
	@override String get createInvitation => '建立邀請';
	@override String get empty => '尚無邀請';
	@override String get emptyRecord => '尚無邀請記錄';
	@override String orgLine({required Object orgId}) => '企業 ${orgId}';
	@override String invitationLine({required Object invitationId}) => '邀請 ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => '目標 ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => '點擊邀請即可直接接受（無需令牌）；\n接受成功後成員資格以伺服器為準。';
	@override String get revokeAction => '撤銷';
	@override String get acceptAction => '接受邀請';
	@override String get rejectAction => '拒絕';
}

// Path: organization.departments
class Translations$organization$departments$zh_Hant extends Translations$organization$departments$zh_CN {
	Translations$organization$departments$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '部門管理';
	@override String statusLine({required Object status}) => '狀態：${status}';
	@override String memberUidLine({required Object userId}) => '成員 ${userId}';
	@override String get viewForbiddenDetail => '無權查看該部門（僅限本企業在職成員）';
	@override String get viewForbidden => '無權查看（僅限本企業在職成員）';
	@override String loadFailedWith({required Object msg, required Object code}) => '載入部門失敗：${msg} (${code})';
	@override String loadFailed({required Object err}) => '載入部門失敗：${err}';
	@override String get createSubHere => '在其下新增子部門';
	@override String get movePickParent => '移動（選擇新父部門）';
	@override String get addMemberByUid => '新增成員（按 UID）';
	@override String get archiveDept => '封存部門';
	@override String get createRootDept => '建立根部門';
	@override String get deptNameLabel => '部門名稱';
	@override String createUnder({required Object parent}) => '在「${parent}」下新增';
	@override String get renameDept => '重新命名部門';
	@override String get newNameLabel => '新名稱';
	@override String get renameFailed => '重新命名失敗';
	@override String get moveDept => '移動部門';
	@override String get rootLevel => '企業根目錄';
	@override String get moveFailed => '移動失敗';
	@override String get addDeptMember => '新增部門成員';
	@override String archiveConfirmBody({required Object name}) => '封存「${name}」後該部門進入唯讀態（成員關係保留）。';
	@override String get archiveFailed => '封存失敗';
	@override String get emptyWithHint => '尚無部門，點擊右上角新增';
	@override String get empty => '尚無部門';
	@override String get emptySubtitle => '兼任模型：同一成員可屬多個部門；部門成員須先是本企業成員。';
	@override String get casConflictHint => '部門已被並發修改，已刷新為最新部門樹，請重試操作';
	@override String expandNode({required Object name}) => '展開「${name}」';
	@override String collapseNode({required Object name}) => '收起「${name}」';
	@override String removeMemberUid({required Object userId}) => '移除成員 ${userId}';
	@override String removeMemberConfirm({required Object userId, required Object name}) => '將把成員 ${userId} 移出「${name}」。其企業成員資格與在其他部門的身份不受影響（兼任模型）。';
	@override String get removeMemberFailed => '移除部門成員失敗';
	@override String get confirmRemoveMember => '確認移除';
	@override String setDeptAdmin({required Object userId}) => '設 ${userId} 為部門管理員';
	@override String unsetDeptAdmin({required Object userId}) => '取消 ${userId} 的部門管理員';
	@override String get setAdminFailed => '設置部門管理員失敗';
	@override String get memberGovernActions => '成員治理操作';
}

// Path: organization.picker
class Translations$organization$picker$zh_Hant extends Translations$organization$picker$zh_CN {
	Translations$organization$picker$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '切換企業';
	@override String get switchEnterprise => '切換企業';
	@override String get switchFailed => '切換失敗';
	@override String get switchFailedRecovered => '切換失敗，已恢復原選擇';
	@override String get noneSelected => '未選擇企業';
	@override String get emptyHint => '尚未加入任何企業\n點擊下方「加入企業」輸入企業邀請碼';
	@override String get joinEnterprise => '加入企業';
	@override String get joinOrgIdLabel => '企業 ID';
	@override String get joinOrgIdHint => '向企業管理員獲取（數字 ID）';
	@override String get joinOrgIdInvalid => '請輸入有效的企業 ID（數字）';
	@override String get joinCodeLabel => '企業邀請碼';
	@override String get joinSubmit => '加入';
	@override String get joinInvalidCode => '企業邀請碼無效或已失效';
	@override String get joinExpiredCode => '企業邀請碼已過期';
	@override String joinFailed({required Object msg}) => '加入失敗：${msg}';
	@override String get joinScanQr => '掃碼加入';
	@override String get joinCodeOnlyHint => '輸入 8 位企業邀請碼';
	@override String get joinConfirmTitle => '確認加入企業';
	@override String joinConfirmWith({required Object name}) => '將加入企業「${name}」';
	@override String joinConfirmWithRole({required Object role, required Object name}) => '確認以 ${role} 身份加入「${name}」？';
	@override String get joinRoleMember => '一般成員';
	@override String get joinRoleAdmin => '管理員';
	@override String get joinConfirmSubmit => '確認加入';
	@override String get joinBack => '返回修改';
	@override String get joinQrHint => '對準企業邀請 QR 碼即可自動加入';
	@override String get joinQrInvalid => '不是有效的企業邀請 QR 碼';
}

// Path: organization.inviteColleagues
class Translations$organization$inviteColleagues$zh_Hant extends Translations$organization$inviteColleagues$zh_CN {
	Translations$organization$inviteColleagues$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '邀請同事';
	@override String get tabInvite => '邀請同事';
	@override String get tabPossible => '可能的同事';
	@override String get wechatInvite => '微信邀請同事';
	@override String get wechatInviteHint => '把邀請碼發給微信好友，對方打開 imboy 加入';
	@override String get faceToFace => '面對面邀請同事';
	@override String get faceToFaceHint => '同事掃碼或輸入邀請碼即可加入';
	@override String get fromWechatGroup => '從微信群組中加入';
	@override String get fromWechatGroupHint => '把邀請碼發到微信群組，同事複製後即可加入';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '【${orgName}】邀請你加入 imboy\n邀請碼：${code}（7 天內有效）\n點擊加入：${inviteUrl}\n打開 imboy App，在「通訊錄 → 加入企業」輸入邀請碼即可加入';
	@override String get shareToWechat => '分享邀請到微信';
	@override String get copyInviteCode => '複製邀請碼';
	@override String get codeValidityHint => '邀請碼 7 天內有效；重新生成後舊碼立即失效';
	@override String get possibleLoadFailed => '可能的同事載入失敗，請重試';
	@override String get revokeFailed => '撤銷失敗，請稍後重試';
	@override String get guideCodeMissing => '尚無有效邀請碼，請先聯絡企業管理員產生';
	@override String get possibleEmptyCta => '去邀請同事';
	@override String get codeLoadFailed => '邀請碼載入失敗，請重試';
	@override String get codeMissingHint => '尚無有效邀請碼，生成後即可分享';
	@override String get generateCode => '產生邀請碼';
	@override String get generateForbidden => '僅企業管理員可產生邀請碼，請聯絡管理員';
	@override String get possibleEmpty => '暫無待加入的同事';
	@override String get possibleEmptyHint => '去邀請你的同事加入吧';
	@override String invitedBy({required Object name}) => '${name} 邀請';
	@override String invitedAt({required Object time}) => '邀請於 ${time}';
	@override String get revoke => '撤銷';
	@override String get revokeTitle => '撤銷邀請';
	@override String revokeBody({required Object name}) => '撤銷對「${name}」的邀請？';
	@override String get revoked => '已撤銷邀請';
	@override String get groupStep1 => '把邀請碼分享到你的微信群組';
	@override String get groupStep2 => '同事複製邀請碼，打開 imboy App';
	@override String get groupStep3 => '在「通訊錄 → 加入企業」輸入邀請碼即可加入';
	@override String codeLabelWith({required Object code}) => '邀請碼：${code}';
}

// Path: organization.inviteQr
class Translations$organization$inviteQr$zh_Hant extends Translations$organization$inviteQr$zh_CN {
	Translations$organization$inviteQr$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => '企業二維碼';
	@override String get title => '邀請成員';
	@override String get entryHint => '出示 QR 碼或邀請碼，對方掃碼 / 輸碼即可加入';
	@override String get scanHint => '對方用 imboy「掃一掃」掃描本碼即可加入本企業';
	@override String get codeLabel => '企業邀請碼';
	@override String expiresWith({required Object date}) => '有效期至 ${date}';
	@override String get generate => '產生邀請碼';
	@override String get generateFirst => '尚無有效邀請碼。產生後 7 天有效，對方掃碼或輸入邀請碼即可加入。';
	@override String get regenerate => '重新產生';
	@override String get regenerateTitle => '重新產生邀請碼？';
	@override String get regenerateBody => '舊邀請碼將立即失效，已分享的 QR 碼與口令隨之作廢。';
	@override String get generateFailed => '產生邀請碼失敗，請稍後重試';
	@override String get loadFailed => '邀請碼載入失敗';
	@override String get notAdmin => '僅企業 Owner/Admin 可管理邀請碼';
	@override String get copyCode => '複製邀請碼';
	@override String get copied => '已複製邀請碼';
	@override String get inviteDisabledPending => '企業待審核，審核通過後才能邀請成員';
}

// Path: organization.directory
class Translations$organization$directory$zh_Hant extends Translations$organization$directory$zh_CN {
	Translations$organization$directory$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => '本級成員';
	@override String get structureSection => '組織架構';
	@override String get title => '通訊錄';
	@override String get deptSection => '部門';
	@override String get allMembersSection => '全部成員';
	@override String get membersRestricted => '全員名單僅企業管理員可見；可展開部門查看部門成員。';
	@override String get imProfileEntry => '查看 IM 資料';
	@override String get myDepartmentsSection => '我的部門';
	@override String get membersSection => '成員';
	@override String memberCountWith({required Object count}) => '${count} 人';
	@override String get searchHint => '搜尋部門或成員';
	@override String get emptyDepartments => '暫無子部門';
	@override String get emptyMembers => '暫無成員';
	@override String get emptySearch => '無符合結果';
	@override String get switchVerifyFailed => '目標企業不可用或你已不是其成員';
	@override String get switchShellFailed => '新企業工作區載入失敗';
	@override String get inviteColleaguesRow => '邀請同事...';
	@override String memberTotal({required Object count}) => '共${count}人';
}

// Path: organization.memberDetail
class Translations$organization$memberDetail$zh_Hant extends Translations$organization$memberDetail$zh_CN {
	Translations$organization$memberDetail$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => '企業角色';
	@override String get roleRestricted => '僅企業管理員可查看';
	@override String get accountLabel => '登入帳號';
	@override String get joinedLabel => '加入時間';
	@override String get workspacesTitle => '有權工作區';
	@override String get workspacesEmpty => '該成員在本企業內暫無工作區';
	@override String get workspacesFailed => '有權工作區載入失敗';
}

// Path: organization.manage
class Translations$organization$manage$zh_Hant extends Translations$organization$manage$zh_CN {
	Translations$organization$manage$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => '重新命名工作區';
	@override String renameWorkspaceTitle({required Object name}) => '重新命名「${name}」';
	@override String get wsMembersEntry => '成員治理';
	@override String get renameGroup => '重新命名';
	@override String renameGroupTitle({required Object name}) => '重新命名「${name}」';
	@override String get groupGovernance => '成員與角色';
	@override String get renameChannel => '重新命名';
	@override String get channelAdmins => '管理員';
	@override String get channelSubscribersEntry => '訂閱者';
	@override String get entry => '企業管理';
	@override String get entryRestricted => '企業管理（僅管理員）';
	@override String get title => '企業管理';
	@override String get orgNotFound => '企業不存在或你無權檢視';
	@override String roleLine({required Object role}) => '我的角色：${role}';
	@override String get readOnlyHint => '企業現狀唯讀；管理動作僅企業擁有者／管理員可用';
	@override String get workspaceOwnerHint => '這裡只顯示你擁有的工作區；企業層級動作（新增工作區、設為預設）需企業擁有者／管理員。';
	@override String get forbiddenTitle => '無管理權限';
	@override String get forbiddenBody => '企業管理僅對企業擁有者與管理員開放；需要時請聯絡管理員調整你的角色。';
	@override String get workspaceSection => '工作區';
	@override String get createWorkspace => '新增工作區';
	@override String get workspaceNameHint => '工作區名稱';
	@override String get workspaceEmpty => '尚無工作區';
	@override String get workspaceEmptyHint => '目前企業下還沒有你加入的工作區，可用右上方新增。';
	@override String get workspaceScopeNote => '這裡只列出你已加入的工作區；同企業內你未加入的工作區不會出現。';
	@override String get defaultBadge => '預設工作區';
	@override String get notDefaultBadge => '非預設';
	@override String get archivedBadge => '已封存';
	@override String get ownerBadge => '我是擁有者';
	@override String get memberBadge => '我是成員';
	@override String get setDefault => '設為預設工作區';
	@override String get archiveWorkspace => '封存工作區';
	@override String archiveWorkspaceTitle({required Object name}) => '封存「${name}」？';
	@override String get archiveWorkspaceBody => '封存後該工作區進入唯讀，其群與頻道一併停寫；若它是企業預設工作區，請先指定替代工作區。封存可還原。';
	@override String get restoreWorkspace => '還原工作區';
	@override String get resourceSection => '群與頻道';
	@override String get resourceNeedsWorkspace => '需要先有工作區，才能治理群與頻道。';
	@override String resourceLoadFailed({required Object err}) => '載入失敗：${err}';
	@override String get retry => '重試';
	@override String get groupSection => '企業群';
	@override String get createGroup => '新增群';
	@override String get creationRecoveryUnavailable => '建立結果未知，請稍後重試';
	@override String groupCreatedRenamePending({required Object gid}) => '群組已建立（ID：${gid}），名稱未儲存';
	@override String get groupNameHint => '群名稱';
	@override String get groupEmpty => '尚無企業群';
	@override String groupMembers({required Object count}) => '成員 ${count}';
	@override String get dissolveGroup => '解散群';
	@override String dissolveGroupTitle({required Object name}) => '解散「${name}」？';
	@override String get dissolveGroupBody => '解散不可還原；成員關係會終止，但歷史訊息與稽核記錄保留。';
	@override String get channelSection => '企業頻道';
	@override String get createChannel => '新增頻道';
	@override String get channelNameHint => '頻道名稱';
	@override String get channelPolicyNote => '企業頻道固定為「免費 + 非公開」：不進入公開探索，成員經工作區訂閱。';
	@override String get channelEmpty => '尚無企業頻道';
	@override String channelSubscribers({required Object count}) => '訂閱 ${count}';
	@override String get createChannelFailed => '頻道建立失敗';
	@override String get archiveChannel => '封存頻道';
	@override String archiveChannelTitle({required Object name}) => '封存「${name}」？';
	@override String get archiveChannelBody => '封存後頻道退出公開面，成員不再看到；封存可還原。';
	@override String get restoreChannel => '還原';
	@override String get archivedChannelSection => '已封存頻道';
}

// Path: organization.contactEntry
class Translations$organization$contactEntry$zh_Hant extends Translations$organization$contactEntry$zh_CN {
	Translations$organization$contactEntry$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => '進入通訊錄';
	@override String get loadFailed => '企業資訊載入失敗';
}

// Path: organization.hub
class Translations$organization$hub$zh_Hant extends Translations$organization$hub$zh_CN {
	Translations$organization$hub$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get sectionResources => '企業資源';
	@override String get sectionAdmin => '管理員區';
	@override String get zoneMembers => '成員';
	@override String get zoneMembersDesc => '企業通訊錄 · 按部門瀏覽';
	@override String get zoneDepartments => '部門';
	@override String get zoneDepartmentsDesc => '部門目錄與層級';
	@override String get zoneGroups => '群';
	@override String get zoneGroupsDesc => '企業群 · 經企業管理查看';
	@override String get zoneChannels => '頻道';
	@override String get zoneChannelsDesc => '企業頻道 · 經企業管理查看';
	@override String get zoneTools => '工具';
	@override String get zoneToolsDesc => '工作區 · 項目與協作';
	@override String get zoneOrgTools => '企業協作工具';
	@override String get zoneOrgToolsDesc => '本企業已授權的工作區專案與任務';
	@override String get adminMembers => '成員治理';
	@override String get adminMembersDesc => '角色調整 · 移除成員';
	@override String get adminInvitations => '邀請管理';
	@override String get adminInvitationsDesc => '邀請建立與撤銷';
	@override String get adminManage => '企業管理';
	@override String get adminManageDesc => '工作區 · 群 · 頻道治理';
	@override String get adminCsGovernance => '客服治理';
	@override String get adminCsGovernanceDesc => '席位額度 · 坐席啟停';
}

// Path: organization.wsMembers
class Translations$organization$wsMembers$zh_Hant extends Translations$organization$wsMembers$zh_CN {
	Translations$organization$wsMembers$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => '工作區成員 · ${ws}';
	@override String get invite => '邀請成員';
	@override String get inviteHint => '經既有嚮導選擇聯絡人發出邀請（僅工作區所有者）';
	@override String get readOnlyHint => '目前唯讀；寫操作僅工作區所有者可用';
	@override String memberCount({required Object count}) => '成員 ${count}';
	@override String get notFound => '工作區不存在或你無權查看';
	@override String get roleOwner => '所有者';
	@override String get roleMember => '成員';
	@override String get roleGuest => '訪客';
	@override String get changeRole => '更改角色';
	@override String get setRoleMember => '設為成員';
	@override String get setRoleGuest => '設為訪客';
	@override String get transferOwner => '轉讓所有者';
	@override String transferOwnerTitle({required Object name}) => '轉讓「${name}」的所有者？';
	@override String get transferOwnerBody => '轉讓後你不再是該工作區所有者，寫治理權限隨之移交給對方；新所有者可再轉回。';
	@override String get removeMember => '移除成員';
	@override String removeTitle({required Object name}) => '移除「${name}」？';
	@override String get removeBody => '移除後對方退出該工作區；若對方仍是專案所有者或有未完成任務，伺服器會拒絕並列出衝突。';
	@override String get archivedReadOnly => '工作區已歸檔：成員治理寫操作已被伺服器停用。';
}

// Path: organization.tools
class Translations$organization$tools$zh_Hant extends Translations$organization$tools$zh_CN {
	Translations$organization$tools$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get title => '企業工具';
	@override String titleWithOrg({required Object name}) => '${name} · 企業工具';
	@override String get scopeNote => '這裡只列出你已加入的本企業工作區與其專案；任務、里程碑等在專案詳情內。';
	@override String get archivedNote => '企業已歸檔：工具區唯讀。';
	@override String get workspaceEmpty => '暫無已加入的工作區';
	@override String get workspaceEmptyHint => '同企業內你未加入的工作區不會出現在這裡。';
	@override String projectCount({required Object count}) => '專案 ${count}';
	@override String get projectsEmpty => '暫無專案';
	@override String projectsError({required Object err}) => '專案載入失敗：${err}';
	@override String get moreInWorkspaceShell => '瀏覽全部工作區';
	@override String get moreInWorkspaceShellHint => '開啟全域工作區切換器（跨企業）。';
}

// Path: organization.chart
class Translations$organization$chart$zh_Hant extends Translations$organization$chart$zh_CN {
	Translations$organization$chart$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => '放大';
	@override String get zoomOut => '縮小';
	@override String get fit => '適應視窗';
	@override String get expand => '展開下級部門';
	@override String get collapse => '收起下級部門';
	@override String get gestureHint => '拖曳查看 · 雙指縮放';
	@override String directMembers({required Object count}) => '本級 ${count} 人';
}

// Path: organization.experienceUi
class Translations$organization$experienceUi$zh_Hant extends Translations$organization$experienceUi$zh_CN {
	Translations$organization$experienceUi$zh_Hant.internal(TranslationsZhHant root) : this._root = root, super.internal(root);

	final TranslationsZhHant _root; // ignore: unused_field

	// Translations
	@override String get switchSpace => '切換空間';
	@override String get personalSpace => '個人空間';
	@override String get enterpriseSpaces => '企業空間';
	@override String get currentSpace => '目前空間';
	@override String get enterpriseInfo => '企業資料';
	@override String get collaborationSpace => '協作空間';
	@override String get groupContent => '群内容';
	@override String get groupCollaboration => '群协作';
	@override String get defaultWorkspace => '默认工作区';
	@override String get defaultAvailable => '已设置';
	@override String get defaultUnknown => '暂时无法获取';
	@override String get defaultHint => '加入相应工作区后可进入，默认设置不会自动授予访问权限。';
	@override String get accountCheck => '注销前检查';
	@override String workspaceContext({required Object name}) => '工作区：${name}';
	@override String get noIntro => '暫無簡介';
	@override String get cleanupRecordLabel => '記錄';
	@override String get cleanupResourcesTruncated => '僅顯示前 20 條，處理後請重新整理檢查剩餘項。';
	@override String get openPersonalTalkRecords => '檢視個人面聊記錄';
	@override String get talkRecordCleanupPendingBody => '記錄已刪除，檔案清理尚未完成。可檢視真實進度；保留規則或處理保護不能被手動跳過。';
	@override String get talkRecordCleanupPendingTitle => '錄音檔案仍在清理';
	@override String get talkRecordOrganizationOwnerPendingBody => '請先移交企業面聊記錄的管理責任。移交不會自動解除歷史身分引用。';
	@override String get talkRecordOrganizationOwnerPendingTitle => '企業面聊記錄尚未移交';
	@override String get talkRecordPersonalPendingBody => '請先處理個人面聊記錄，再重新檢查註銷條件。';
	@override String get talkRecordPersonalPendingTitle => '個人面聊記錄待處理';
	@override String get talkRecordRetainedIdentityPendingBody => '歷史記錄仍引用此身分，目前無法完成註銷。移交記錄不保證解除這些引用。';
	@override String get talkRecordRetainedIdentityPendingTitle => '歷史身分引用待核查';
	@override String get unknownBlockerTitle => '還有待處理事項';
	@override String get viewTalkRecordCleanup => '檢視清理進度';
}

/// The flat map containing all translations for locale <zh-Hant>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhHant {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => '帳號',
			'account.accountSecurity' => '帳號安全',
			'account.avatar' => '頭像',
			'account.accountSecurityEnhance' => '提升帳號安全',
			'account.bindMobile' => '綁定手機號',
			'account.bindMobileFor' => '用於登入、找回密碼和接收重要通知',
			'account.linkEmail' => '關聯郵箱',
			'account.linkEmailFor' => '用於登入、身份驗證和接收帳單',
			'account.codeSentToEmail' => '驗證碼已傳送到郵箱',
			'account.codeSentToMobile' => '驗證碼已傳送到手機',
			'account.currentDevice' => '目前裝置',
			'account.deviceAvailableSpace' => '裝置可用空間',
			'account.deviceList' => '裝置清單',
			'account.deviceName' => '裝置名稱',
			'account.deviceType' => '裝置類型',
			'account.deviceUsedSpace' => '裝置已使用空間',
			'account.email' => '郵箱',
			'account.forgotPassword' => '忘記密碼？',
			'account.gender' => '性別',
			'account.groupQrcode' => '群組二維碼',
			'account.hintLoginAccount' => '帳號/郵箱',
			'account.logOut' => '登出',
			'account.areYouSureLogOut' => '確定要登出嗎？',
			'account.login' => '登入',
			'account.loginDeviceManagement' => '登入裝置管理',
			'account.loginEmail' => '登入郵箱',
			'account.logoutAccount' => '註銷帳號',
			'account.logoutPendingBanner' => ({required Object date}) => '註銷申請已提交，預計 ${date} 完成',
			'account.logoutPendingHeader' => '註銷申請狀態',
			'account.logoutCancelRequest' => '撤銷註銷申請',
			'account.logoutCancelledNote' => '註銷申請已撤銷',
			'account.logoutRetainedHeader' => '資料留存說明',
			'account.logoutRetainedNote' => '刪除完成後：稽核日誌與財務紀錄依法留存並匿名化；你擁有的群組/工作區/頻道將優先轉移給繼任成員',
			'account.mobile' => '手機',
			'account.mobileQuickLogin' => '一鍵登入',
			'account.myAccount' => '我的帳號',
			'account.myQrcode' => '我的二維碼',
			'account.newPassword' => '新的密碼',
			'account.newlyRegisteredPeople' => '新註冊的人',
			'account.nickname' => '暱稱',
			'account.nicknameHint' => '請輸入暱稱',
			'account.password' => '密碼',
			'account.recoverPassword' => '找回密碼',
			'account.birthday' => '出生日期',
			'account.region' => '地區',
			'account.retypePassword' => '重新輸入密碼',
			'account.scanQrCode' => '掃一掃',
			'account.setNickname' => '設定暱稱',
			'account.signature' => '個性簽名',
			'account.signup' => '註冊',
			'account.sourceQrcode' => '通過掃一掃新增',
			'account.changeEmail' => '修改郵箱',
			'account.bindEmail' => '綁定郵箱',
			'account.currentEmail' => '目前郵箱',
			'account.setPassword' => '設定密碼',
			'account.setLoginPassword' => '設定登入密碼',
			'account.enhanceAccountSecurity' => '提升帳號安全性',
			'account.passwordLengthRequirement' => '密碼長度為 4-32 的任意字元',
			'account.passwordMinLength' => ({required Object min}) => '密碼至少需要 ${min} 個字元',
			'account.pleaseEnterPassword' => '請輸入密碼',
			'account.changeMobile' => '更換手機號',
			'account.currentMobile' => '目前手機號',
			'account.newMobile' => '新手機號',
			'account.enterMobileHint' => '請輸入手機號',
			'account.privacyLogoutAccount' => '註銷帳號',
			'account.wallet' => '錢包',
			'account.changeLoginPassword' => '修改登入密碼',
			'account.otherDevice' => '其他裝置',
			'account.loginPassword' => '登入密碼',
			'account.loginPasswordDesc' => '用於登入 IMBoy 帳號',
			'account.oldPassword' => '舊密碼',
			'account.enterOldPassword' => '請輸入舊密碼',
			'account.enterNewPassword' => '請輸入新密碼',
			'account.enterNewPasswordAgain' => '請再次輸入新密碼',
			'account.myQRCode' => '我的二維碼',
			'account.profile' => '個人資料',
			'account.setGender' => '設定性別',
			'account.setBirthday' => '設定生日',
			'account.nicknameRules' => '• 暱稱長度為 2-24 個字元 • 不能僅包含空白字元或表情符號 • 不能包含敏感詞彙 • 修改後將在所有聊天中顯示',
			'account.refreshDeviceKey' => '重新整理裝置金鑰',
			'account.refreshDeviceKeyHint' => '如果訊息無法解密，點選此按鈕重新整理金鑰',
			'account.refreshingDeviceKey' => '正在重新整理裝置金鑰...',
			'account.deviceKeyRefreshed' => '裝置金鑰已重新整理',
			'account.rechargeTitle' => '儲值',
			'account.rechargeAmountHint' => '請輸入儲值金額（元），0.01元～10000元',
			'account.rechargeAmountExample' => '範例：100',
			'account.payMethodTitle' => '選擇付款方式',
			'account.payMethodWallet' => '錢包餘額',
			'account.payMethodMock' => '模擬付款（開發環境）',
			'account.payMethodAlipay' => '支付寶',
			'account.payMethodWechat' => '微信付款',
			'account.payMethodComingSoon' => '此付款方式即將開通，敬請期待',
			'account.payCancelled' => '付款已取消',
			'account.e2eeDeviceIdLabel' => '裝置 ID',
			'account.webQRLoginTitle' => '掃碼登入',
			'account.webQRLoginHint' => '使用 ImBoy 手機版掃一掃',
			'account.webSwitchToPassword' => '使用帳號密碼登入',
			'account.webPasswordLoginTitle' => '帳號登入',
			'account.webAccountHint' => '請輸入帳號/手機號/郵箱',
			'account.webPasswordHint' => '請輸入密碼',
			'account.pleaseRelogin' => '請重新登入',
			'account.otherLoginMethods' => '其他登入方式',
			'account.alipaySim.selectMethod' => '選擇付款方式',
			'account.alipaySim.confirmPay' => '確認付款',
			'account.alipaySim.enterPassword' => '請輸入支付密碼',
			'account.alipaySim.alipaySuccess' => '付款成功',
			'account.alipaySim.huabei' => '花唄分期',
			'account.alipaySim.energy' => '付款成功得綠色能量 5g',
			'account.alipaySim.storeName' => '資訊科技旗艦店',
			'account.alipaySim.paymentAmount' => '金額：',
			'account.alipaySim.balanceSource' => '帳戶餘額',
			'account.bindAlipay' => '綁定支付寶',
			'account.unbindAlipay' => '解除綁定',
			'account.confirmUnbindAlipay' => '確認解除綁定',
			'account.loginHistoryTitle' => '歷史登入帳號',
			'account.loginHistorySelected' => ({required Object account}) => '目前選取帳號：${account}',
			'account.loginHistoryChooseToClear' => '請先選擇要清理的歷史帳號',
			'account.loginHistoryClear' => '清理所選帳號的本機資料',
			'account.loginHistoryClearTitle' => '清理此帳號的本機資料？',
			'account.loginHistoryClearConfirm' => '確認清理',
			'account.loginHistoryClearBody' => ({required Object account}) => '是否清理帳號「${account}」在目前裝置上的全部本機資料？清理後需要重新登入，不會刪除伺服器上的帳號和資料。',
			'account.loginHistoryClearFailed' => '清理未完成',
			'account.loginHistoryIdentityUnavailable' => '請先登入此帳號一次，再登出後重試。舊記錄無法可靠識別帳號，本次未清理資料。',
			'account.loginHistoryCleanupBusy' => '請先登出目前帳號，並等待登入或清理作業結束後重試。',
			'account.loginHistorySharedData' => '此帳號與其他登入環境共用本機資料，暫時無法單獨清理。',
			'account.loginHistoryOwnershipUnavailable' => '此裝置有無法確認帳號歸屬的舊版共用資料，本次未清理。為避免影響其他帳號，請先處理舊資料後重試。',
			'account.switchAccount' => '切換帳號',
			'agent.plazaTitle' => 'AI 助手廣場',
			'agent.transparencyBanner' => '這裡的成員都是 AI 助手，身分會明確標註；加密聊天裡，只有真人。',
			'agent.searchHint' => '搜尋助手',
			'agent.emptyTitle' => '暫無 AI 助手，稍後再來看看',
			'agent.searchEmpty' => '無符合的助手',
			'agent.sendMessage' => '傳訊息',
			'agent.badgeAi' => 'AI',
			'agent.badgeOfficial' => '官方認證',
			'agent.badgeAiA11y' => 'AI 助理',
			'agent.badgeOfficialA11y' => '官方帳號',
			'agent.legacyBotMigrated' => '此機器人入口已升級，請到 AI 助手廣場與助手對話',
			'agent.legacyBotGoPlaza' => '前往助手廣場',
			'agentTask.title' => 'AI 任務',
			'agentTask.working' => '執行中',
			'agentTask.submitted' => '已送出',
			'agentTask.progress' => '進行中',
			'agentTask.completed' => '執行完成',
			'agentTask.failed' => '執行失敗',
			'agentTask.cancelled' => '已撤銷',
			'agentTask.awaitingApproval' => '待審批',
			'agentTask.approve' => '核准',
			'agentTask.reject' => '拒絕',
			'appeal.title' => '處置與申訴',
			'appeal.actionsSection' => '針對我的處置',
			'appeal.actionsEmpty' => '暫無處置記錄',
			'appeal.appealsSection' => '我的申訴',
			'appeal.appealsEmpty' => '暫無申訴記錄',
			'appeal.dialogTitle' => '發起申訴',
			'appeal.reasonPlaceholder' => '請說明申訴理由（必填）',
			'appeal.submit' => '提交申訴',
			'appeal.submitFailed' => '申訴提交失敗',
			'appeal.appealedTag' => '已申訴',
			'appeal.appealableTag' => '可申訴',
			'appeal.actionWarning' => '警告',
			'appeal.actionGroupMute' => '群禁言',
			'appeal.actionGroupKick' => '移出群聊',
			'appeal.actionReject' => '駁回內容',
			'appeal.actionAccountRestrict' => '帳號受限',
			'appeal.actionContentRemoval' => '內容刪除',
			'appeal.statusPending' => '待複審',
			'appeal.statusAccepted' => '已翻案',
			'appeal.statusRejected' => '已維持',
			'appeal.allClearTitle' => '一切正常',
			'appeal.allClearSubtitle' => '沒有針對你的處置，也不需要申訴。',
			'attachmentManager.allChannels' => '全部頻道',
			'attachmentManager.allGroups' => '全部群組',
			'attachmentManager.allPeople' => '全部上傳人',
			'attachmentManager.cacheAction' => '清理暫存快取',
			'attachmentManager.cacheConfirmBody' => '將清理暫時下載和預覽快取，不刪除聊天記錄、加密金鑰或企業雲端附件。部分內容再次檢視時需要下載。',
			'attachmentManager.cacheConfirmTitle' => '清理暫存快取？',
			'attachmentManager.cacheFailed' => '快取清理失敗，請稍後重試',
			'attachmentManager.centerHint' => '檢索目前工作區內有權檢視的群組、頻道和面聊附件。',
			'attachmentManager.clearFilters' => '清除篩選',
			'attachmentManager.clearFiltersAction' => '清除篩選',
			'attachmentManager.dateRange' => '時間範圍',
			'attachmentManager.emptyHint' => '試試調整關鍵字或篩選條件',
			'attachmentManager.emptyLocal' => '暫無本機可檢視附件',
			'attachmentManager.emptySearch' => '未找到符合附件',
			'attachmentManager.enterpriseBoundary' => '已標記「企業留存」的附件由企業雲端保留，不隨本機快取或聊天記錄清理而刪除；檢視權限仍按來源群組、頻道或面聊記錄的權限控制。',
			'attachmentManager.enterpriseHint' => '選擇目前工作區內的群組檢視雲端檔案。',
			'attachmentManager.enterpriseRetained' => '企業留存',
			'attachmentManager.enterpriseTitle' => '企業附件',
			'attachmentManager.enterpriseUnmanaged' => '未納入留存',
			'attachmentManager.governanceAction' => '附件治理',
			'attachmentManager.governanceExtendAction' => '延長留存',
			'attachmentManager.governanceExtendUntil' => '延長留存至',
			'attachmentManager.governanceHoldAction' => '設定保全',
			'attachmentManager.governanceHoldReason' => '保全原因（最多 200 字）',
			'attachmentManager.governancePhysicalPending' => '批准清理不代表檔案已刪除，實際進度以清理狀態為準。',
			'attachmentManager.governancePurgeAction' => '批准清理',
			'attachmentManager.governancePurgeApproved' => '已批准清理',
			'attachmentManager.governancePurgeConfirm' => '批准此附件清理？批准後不能恢復治理狀態；仍須滿足所有引用、上傳及處理保護條件，才會進入清理。',
			'attachmentManager.governanceRefreshConflict' => '記錄版本已變化，請重新整理後核對再提交。',
			'attachmentManager.governanceReleaseHoldAction' => '解除保全',
			'attachmentManager.groupSource' => '群組附件',
			'attachmentManager.loadFailed' => '附件載入失敗，請重試',
			'attachmentManager.loadMore' => '載入更多',
			'attachmentManager.localOnly' => '本機訊息索引',
			'attachmentManager.moreFailed' => '載入更多失敗，請重試。',
			'attachmentManager.openSource' => '檢視來源訊息',
			'attachmentManager.organizationCenterHint' => '檢索本企業內有權檢視的附件，包含未歸入工作區的面聊記錄。',
			'attachmentManager.personSearch' => '上傳人姓名、帳號或編號',
			'attachmentManager.personalBoundary' => '本機可見不代表雲端備份。清快取保留訊息索引；刪除聊天記錄後不會自動恢復。加密內容仍需要可用金鑰。',
			'attachmentManager.personalHint' => '按本機聊天記錄查找附件，點選檔案返回來源訊息。',
			'attachmentManager.personalTitle' => '本機附件',
			'attachmentManager.resultCount' => ({required Object count}) => '共 ${count} 個附件',
			'attachmentManager.retryAction' => '重試',
			'attachmentManager.searchGroupsHint' => '搜尋群組',
			'attachmentManager.searchHint' => '搜尋附件名稱',
			'attachmentManager.selectChannelTitle' => '選擇頻道',
			'attachmentManager.selectGroupTitle' => '選擇群組',
			'attachmentManager.sourceAll' => '全部來源',
			'attachmentManager.sourceChannels' => '頻道',
			'attachmentManager.sourceGroups' => '群組',
			'attachmentManager.sourceTalkRecords' => '面聊記錄',
			'attachmentManager.storageHint' => '此處管理裝置占用；查找和檢視附件請使用本機附件。',
			'attachmentManager.talkRecordSourceHint' => '檢視面聊記錄；播放與匯出仍按記錄權限控制。',
			'attachmentManager.title' => '附件',
			'attachmentManager.unavailableSource' => '來源對話已不存在，無法安全開啟附件',
			'billing.title' => '方案訂閱',
			'billing.planPeriodMonthly' => '月繳',
			'billing.planPeriodYearly' => '年繳',
			'billing.subscribe' => '立即訂閱',
			'billing.currentPlan' => '目前方案',
			'billing.noPlans' => '暫無可售方案，敬請期待',
			'billing.loadFailed' => '載入失敗，請下拉重試',
			'billing.retry' => '重試',
			'billing.paySuccess' => '訂閱成功',
			'billing.payFailed' => '付款失敗',
			'billing.payCancelled' => '已取消付款',
			'billing.payMethodTitle' => '選擇付款方式',
			'billing.payMethodMock' => '模擬付款（開發環境）',
			'billing.payMethodAlipay' => '支付寶',
			'billing.payMethodWechat' => '微信付款',
			'billing.payMethodComingSoon' => '該付款方式即將開放，敬請期待',
			'billing.quotaUnlimited' => '無上限',
			'channel.composeLeaveImagesLost' => '已選圖片不會保存，確定離開？',
			'channel.title' => '頻道',
			'channel.loading' => '載入中...',
			'channel.subscribed' => '已訂閱',
			'channel.managed' => '我管理的',
			'channel.discover' => '發現頻道',
			'channel.create' => '建立頻道',
			'channel.creationRecoveryUnavailable' => '建立結果未知，請稍後重試',
			'channel.searchHint' => '搜尋頻道名稱或ID',
			'channel.noResults' => '未找到相關頻道',
			'channel.noRecommendedChannels' => '暫無推薦頻道 稍後再來看看吧',
			'channel.noSubscribedChannels' => '暫無訂閱的頻道 去發現更多精彩頻道吧',
			'channel.noManagedChannels' => '暫無管理的頻道 建立一個頻道開始你的創作',
			'channel.subscribers' => '訂閱者',
			'channel.readFull' => '閱讀全文',
			'channel.subscribe' => '訂閱',
			'channel.subscribeSuccess' => '訂閱成功',
			'channel.subscribeFailed' => '訂閱失敗',
			'channel.unsubscribe' => '取消訂閱',
			'channel.unsubscribeConfirm' => '取消訂閱',
			'channel.unsubscribeConfirmDesc' => '確定要取消訂閱該頻道嗎？取消後將不再收到頻道訊息。',
			'channel.share' => '分享連結',
			'channel.shareNotImplemented' => '分享功能即將上線',
			'channel.nameLabel' => '頻道名稱',
			'channel.nameHint' => '請輸入頻道名稱',
			'channel.nameRequired' => '頻道名稱不能為空',
			'channel.nameTooLong' => '頻道名稱不能超過50個字元',
			'channel.descriptionLabel' => '頻道描述',
			'channel.descriptionHint' => '介紹一下你的頻道（選填）',
			'channel.customIdLabel' => '自訂ID（選填）',
			'channel.customIdHint' => '範例：my_channel',
			'channel.customIdHelper' => '設定後可透過ID直接搜尋到頻道',
			'channel.customIdInvalid' => '只能包含字母、數字和底線',
			'channel.customIdLength' => '長度需要在4-30個字元之間',
			'channel.typePublic' => '公開',
			'channel.typePrivate' => '私密',
			'channel.typePublicDesc' => '任何人都可以搜尋到並訂閱你的頻道',
			'channel.typePrivateDesc' => '只有透過邀請連結才能訂閱你的頻道',
			'channel.createTips' => '建立頻道後，你可以發布訊息給所有訂閱者。頻道訊息只有管理員可以發布。',
			'channel.today' => '今日',
			'channel.yesterday' => '昨日',
			'channel.daysAgo' => '天以前',
			'channel.messages' => '訊息',
			'channel.views' => '閱讀',
			'channel.editChannel' => '編輯頻道',
			'channel.editChannelNotImplemented' => '編輯頻道功能即將上線',
			'channel.manageAdmins' => '管理管理員',
			'channel.manageAdminsNotImplemented' => '管理管理員功能即將上線',
			'channel.manageSubscribers' => '管理訂閱者',
			'channel.manageSubscribersNotImplemented' => '管理訂閱者功能即將上線',
			'channel.deleteChannel' => '刪除頻道',
			'channel.deleteChannelConfirm' => '確定要刪除該頻道嗎？此操作不可恢復。',
			'channel.deleteChannelNotImplemented' => '刪除頻道功能即將上線',
			'channel.channelNotFound' => '頻道不存在',
			'channel.channelDeleted' => '頻道已刪除',
			'channel.deleteChannelFailed' => '刪除頻道失敗',
			'channel.writeMessage' => '發布訊息...',
			'channel.publishFailed' => '發布失敗',
			'channel.writeArticle' => '撰寫圖文',
			'channel.publish' => '發布',
			'channel.preview' => '預覽',
			'channel.addImage' => '新增圖片',
			'channel.titleOptional' => '標題（選填）',
			'channel.coverLabel' => '封面圖片',
			'channel.coverSet' => '已設為封面',
			'channel.articleBodyHint' => '寫點什麼...支援粗體、斜體、標題、清單等格式',
			'channel.formatBold' => '粗體',
			'channel.formatItalic' => '斜體',
			'channel.formatStrikethrough' => '刪除線',
			'channel.formatHeading' => '標題',
			'channel.formatList' => '清單',
			'channel.formatQuote' => '引言',
			'channel.formatLink' => '連結',
			'channel.linkTextPlaceholder' => '連結文字',
			'channel.pinMessage' => '置頂訊息',
			'channel.unpinMessage' => '取消置頂',
			'channel.pinMessageNotImplemented' => '置頂功能即將上線',
			'channel.unpinMessageNotImplemented' => '取消置頂功能即將上線',
			'channel.messagePinned' => '訊息已置頂',
			'channel.messageUnpinned' => '已取消置頂',
			'channel.deleteMessage' => '刪除訊息',
			'channel.deleteMessageConfirm' => '確定要刪除這則訊息嗎？',
			'channel.messageDeleted' => '訊息已刪除',
			'channel.addAdmin' => '新增管理員',
			'channel.addAdminSuccess' => '管理員新增成功',
			'channel.addAdminFailed' => '新增管理員失敗',
			'channel.removeAdmin' => '移除管理員',
			'channel.removeAdminConfirm' => '確定要移除該管理員嗎？',
			'channel.removeAdminSuccess' => '管理員已移除',
			'channel.removeAdminFailed' => '移除管理員失敗',
			'channel.changeRole' => '變更角色',
			'channel.updateRoleSuccess' => '角色已變更',
			'channel.updateRoleFailed' => '角色更新失敗',
			'channel.selectFromContacts' => '從聯絡人選擇',
			'channel.searchContactsHint' => '搜尋暱稱或帳號',
			'channel.noContactsToAdd' => '所有好友都已是管理員',
			'channel.selectRole' => '選擇角色',
			'channel.noAdmins' => '暫無管理員',
			'channel.roleCreator' => '建立者',
			'channel.roleAdmin' => '管理員',
			'channel.roleAdminDesc' => '可管理頻道',
			'channel.roleEditor' => '編輯',
			'channel.roleEditorDesc' => '可釋出訊息',
			'channel.searchSubscribers' => '搜尋訂閱者',
			'channel.subscriberSearchHint' => '輸入暱稱或ID搜尋',
			'channel.noSearchResults' => '未找到符合的訂閱者',
			'channel.noSubscribers' => '暫無訂閱者',
			'channel.removeSubscriber' => '移除訂閱者',
			'channel.removeSubscriberConfirm' => '確定要移除該訂閱者嗎？',
			'channel.removeSubscriberSuccess' => '訂閱者已移除',
			'channel.removeSubscriberFailed' => '移除訂閱者失敗',
			'channel.subscribedAt' => '訂閱於',
			'channel.viewProfile' => '查看資料',
			'channel.inviteFromContacts' => '邀請好友',
			'channel.inviteSearchHint' => '搜尋暱稱或帳號',
			'channel.noContactsToInvite' => '所有好友都已被邀請或已訂閱',
			'channel.inviteSuccess' => '邀請已傳送',
			'channel.inviteFailed' => '邀請傳送失敗',
			'channel.updateSuccess' => '頻道更新成功',
			'channel.updateFailed' => '頻道更新失敗',
			'channel.typeCannotChange' => '建立後不可更改',
			'channel.stats' => '統計資訊',
			'channel.shareToChat' => '發送給好友',
			'channel.qrcode' => '頻道二維碼',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => '二維碼${days}天內（${date}前）有效',
			'channel.defaultName' => '未命名頻道',
			'channel.myOrders' => '我的訂單',
			'channel.noOrders' => '尚無訂單紀錄',
			'channel.orderValidUntil' => '效期至',
			'channel.orderStatusPending' => '待付款',
			'channel.orderStatusPaid' => '已付款',
			'channel.orderStatusRefunded' => '已退費',
			'channel.orderStatusCancelled' => '已撤銷',
			'channel.orderStatusRefunding' => '退費中',
			'channel.orderStatusExpired' => '已過期',
			'channel.paywallUnavailable' => '付費功能未開放',
			'channel.paywallUnavailableHint' => '該頻道的付費內容暫未開放，稍後再來看看',
			'channel.orderDetail' => '訂單詳情',
			'channel.orderNo' => '訂單編號',
			'channel.orderChannel' => '頻道',
			'channel.orderAmount' => '金額',
			'channel.orderStatusLabel' => '狀態',
			'channel.orderPaymentMethod' => '付款方式',
			'channel.orderCreatedAt' => '下單時間',
			'channel.orderPaidAt' => '付款時間',
			'channel.orderSubscriptionPeriod' => '訂閱週期',
			'channel.payWallet' => '錢包餘額',
			'channel.payAlipay' => '支付寶',
			'channel.payWechat' => '微信付款',
			'channel.refundApply' => '申請退費',
			'channel.refundConfirmTitle' => '確認退費',
			'channel.refundConfirmMessage' => '確定要對這筆訂單申請退費嗎？退費後將取消訂閱。',
			'channel.refundSuccess' => '退費申請已送出',
			'channel.cancelOrder' => '取消訂單',
			'channel.cancelOrderConfirmTitle' => '確認取消訂單',
			'channel.cancelOrderConfirmMessage' => '確定要取消這筆待付款訂單嗎？取消後將無法繼續付款。',
			'channel.cancelOrderSuccess' => '訂單已取消',
			'channel.orderContinuePay' => '繼續付款',
			'channel.comment' => '留言',
			'channel.noComments' => '尚無留言',
			'channel.writeComment' => '發表留言...',
			'channel.reply' => '回覆',
			'channel.replyTo' => '回覆',
			'channel.like' => '按讚',
			'channel.commentFailed' => '留言失敗',
			'channel.deleteComment' => '刪除留言',
			'channel.deleteCommentConfirm' => '確定刪除這則留言嗎？',
			'channel.commentDeleteNoPermission' => '無權刪除這則留言',
			'channel.noMessagesManaged' => '頻道尚未發布任何內容',
			'channel.noMessagesManagedDesc' => '作為頻道主，你可以點擊下方按鈕發布第一條內容',
			'channel.noMessagesVisitor' => '訂閱後查看頻道內容',
			'channel.noMessagesVisitorDesc' => '訂閱後即可查看本頻道發布的內容',
			'channel.noMessagesSubscribed' => '頻道尚未發布內容',
			'channel.noMessagesSubscribedDesc' => '訂閱成功！請耐心等待作者發布新內容',
			'channel.continueEditing' => '繼續編輯',
			'channel.publishFirstContent' => '發布第一條內容',
			'channel.noSubscribersDesc' => '還沒有訂閱者，分享給好友吧',
			'channel.allCategories' => '所有',
			'channel.sortPopular' => '熱門',
			'channel.sortNewest' => '最新發布',
			'channel.emoji' => '表情符號',
			'channel.justNow' => '剛剛',
			'channel.minutesAgo' => '分鐘前',
			'channel.hoursAgo' => '小時前',
			'channel.weeksAgo' => '週前',
			'channel.visibilityLabel' => '可見性',
			'channel.accessTypeLabel' => '付費屬性',
			'channel.accessTypeFree' => '免費',
			'channel.accessTypePaid' => '付費',
			'channel.typePublicPaidDesc' => '任何人都可以發現頻道，購買後即可訂閱',
			'channel.typePrivatePaidDesc' => '僅受邀使用者可進入購買流程，付款後即可訂閱',
			'channel.info' => '頻道資訊',
			'channel.settings' => '頻道設定',
			'channel.inviteAdmins' => '邀請管理員',
			'channel.shareToMyStatus' => '分享至我的動態',
			'channel.creator' => '建立者',
			'channel.admin' => '管理員',
			'channel.editor' => '編輯',
			'channel.privacyTitle' => '公開頻道與隱私保護',
			'channel.privacyDesc' => '任何人都可以查找並追蹤此頻道。你的電話號碼對其他訂閱者或頻道管理員完全保密。',
			'channel.aboutThisChannel' => '關於此頻道',
			'channel.changePhoto' => '修改照片',
			'channel.addPhoto' => '新增照片',
			'channel.addDescription' => '新增描述',
			'channel.channelCreated' => ({required Object name}) => '頻道 “${name}” 已建立',
			'channel.startGrowing' => ({required Object name}) => '開始發展壯大 “${name}”',
			'channel.shareInviteText' => ({required Object name, required Object url}) => '大家快來關注我的頻道【${name}】吧！${url}',
			'channel.discussion' => '討論區',
			'channel.joinDiscussion' => '加入討論',
			'channel.discussionIneligible' => '訂閱該頻道後才能加入其討論群',
			'channel.essence' => '精華',
			'channel.allPosts' => '全部內容',
			'channel.editPostTags' => '編輯標籤',
			'channel.linkTitle' => '頻道連結',
			'channel.copyLink' => '複製連結',
			'channel.shareLink' => '分享連結',
			'channel.linkAccessHint' => '連結用於開啟頻道，存取與訂閱仍須符合頻道權限。企業頻道僅限有權限的成員存取。',
			'channel.personalChannelLabel' => '個人頻道',
			'channel.enterpriseChannelLabel' => '企業內部頻道',
			'channel.subscribePending' => '已訂閱，正在重新整理',
			'channel.subscribeRefresh' => '重新整理訂閱狀態',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '有 ${count} 條新更新',
			'channel.editLeaveUnsaved' => '修改尚未儲存，確定放棄並離開？',
			'channel.avatarNotUploaded' => '頭像尚未上傳，請重試或還原後再儲存。',
			'channel.restoreAvatar' => '還原頭像',
			'chat.bankCard' => '銀行卡',
			'chat.receivePayment' => '收款與付款',
			'chat.alreadyMember' => '已經是成員',
			'chat.awaitingReply' => '待回覆',
			'chat.businessCard' => '電子名片',
			'chat.busyTryAgainLater' => '對方正忙，請稍後再試',
			'chat.later' => '以後再說',
			'chat.peerIsTyping' => ({required Object name}) => '${name} 正在輸入...',
			'chat.chatHoldDownTalk' => '按住說話',
			'chat.chatMessage' => '聊天訊息',
			'chat.chatSettingMute' => '訊息免打擾',
			'chat.chatSettingMuted' => '已開啟免打擾',
			'chat.chatSettingUnmuted' => '已關閉免打擾',
			'chat.chatStatusSending' => '傳送中',
			'chat.chatStatusSent' => '已傳送',
			'chat.chatStatusDelivered' => '已送達',
			'chat.chatStatusSeen' => '已讀',
			'chat.createGroupF2f' => '面對面建群組',
			'chat.displayProfile' => '顯示你的資料',
			'chat.file' => '檔案',
			'chat.unknownFile' => '未知檔案',
			'chat.fileSize' => '檔案大小',
			'chat.forward' => '轉發',
			'chat.forwardTo' => '轉發給',
			'chat.forwardToFriend' => '轉發給好友',
			'chat.forwardedToChats' => ({required Object count}) => '已轉發給 ${count} 個會話',
			'chat.batchForwardTargetLimit' => ({required Object max}) => '最多選擇 ${max} 個會話',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => '正在轉發 ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => '轉發完成：成功 ${success}，失敗 ${failed}',
			'chat.batchForwardRetryFailed' => '僅重試失敗',
			'chat.batchForwardLimitMessages' => ({required Object max}) => '最多轉發 ${max} 條訊息',
			'chat.bundleTitle' => '聊天記錄',
			'chat.bundlePreview' => ({required Object count}) => '[聊天記錄] ${count} 條',
			'chat.great' => '太棒了',
			'chat.groupFile' => '群檔案',
			'chat.groupFileImagePreview' => '圖片預覽',
			'chat.groupFileVideoPreview' => '影片預覽',
			'chat.groupFileAudioPreview' => '音訊預覽',
			'chat.groupFileMediaPause' => '暫停',
			'chat.groupFileMediaPlay' => '開始播放',
			'chat.groupFileUrlMissing' => '檔案地址缺失，無法開啟',
			'chat.groupFileUrlInvalid' => '檔案地址無效',
			'chat.groupFilePreview' => '檔案預覽',
			'chat.groupFileUnnamed' => '未命名檔案',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => '${category}暫無檔案',
			'chat.groupFileEmpty' => '暫無群檔案',
			'chat.groupFileCategoryDoc' => '文件',
			'chat.groupFileCategoryImage' => '圖片',
			'chat.groupFileCategoryVideo' => '影片',
			'chat.groupFileCategoryAudio' => '音訊',
			'chat.groupFileCategoryOther' => '其他類別',
			'chat.groupChat' => '群組聊天',
			'chat.image' => '圖片',
			'chat.imageMessage' => '[圖片]',
			'chat.initiateChat' => '發起群組聊天',
			'chat.exportMyData' => '匯出我的資料',
			'chat.exportDataDesc' => '匯出你的個人資訊、聯絡人和聊天記錄',
			'chat.customMessage' => '自訂訊息',
			'chat.card' => '電子名片',
			'chat.messageWasWithdrawn' => '撤回了一則訊息',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param}撤回了一則訊息',
			'chat.offline' => '離線',
			'chat.online' => '在線',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param}已經存在',
			'chat.pin' => '置頂',
			'chat.pinned' => '已置頂',
			'chat.rating' => '評級',
			'chat.readAgreeParam' => ({required Object param}) => '已經閱讀並同意${param}',
			'chat.remindMeLater' => '下次再說',
			'chat.quickReplyManage' => '管理快捷回覆',
			'chat.quickReplyEmpty' => '暫無快捷回覆，點選右下角新增',
			'chat.quickReplyDuplicate' => '內容已存在',
			'chat.quickReplyMaxReached' => ({required Object max}) => '最多 ${max} 條',
			'chat.quickReplyHint' => '輸入內容...',
			'chat.muteMember' => '禁言成員',
			'chat.unmuteMember' => '取消禁言',
			'chat.muted' => '已禁言',
			'chat.mutedFor' => ({required Object label}) => '已被禁言 ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} 分鐘',
			'chat.muteUnitHours' => ({required Object count}) => '${count} 小時',
			'chat.muteUnitDays' => ({required Object count}) => '${count} 日',
			'chat.youAreMuted' => '你已被設定禁言',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => '你已被禁言，剩餘 ${minutes} 分鐘',
			'chat.repliedAt' => '回覆於',
			'chat.reply' => '回覆',
			'chat.resendCode' => '重發驗證碼',
			'chat.revoke' => '收回',
			'chat.scanQrCodeBusinessCard' => '掃一掃名片',
			'chat.scanQrEntry' => '掃一掃',
			'chat.privateChat' => '私訊',
			'chat.sendFriendRequest' => '傳送新增好友申請',
			'chat.sendMsgRejected' => '訊息已發出，但被對方拒收了。',
			'chat.sendMessage' => '發訊息',
			'chat.sendTo' => '傳送給',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => '正在傳送...',
			'chat.socialProfile' => '社交資料',
			'chat.sureOpenTheFile' => '確定要開啟檔案嗎？',
			'chat.titleMessage' => '訊息',
			'chat.unpin' => '取消置頂',
			'chat.userData' => '使用者資料',
			'chat.video' => '影片',
			'chat.videoMessage' => '[影片]',
			'chat.viewAttachments' => '瀏覽附件',
			'chat.viewLargeImage' => '檢視大圖',
			'chat.voice' => '語音',
			'chat.voiceMessage' => '語音訊息',
			'chat.youWithdrewAMessage' => '你撤回了一則訊息',
			'chat.formatCheck' => '格式檢查',
			'chat.featureRequest' => '功能請求',
			'chat.chatResend' => '重新傳送',
			'chat.releaseConvertToText' => '放開 轉文字',
			'chat.voiceReleaseCancelSend' => '放開 取消傳送',
			'chat.voiceReleaseCancel' => '放開 取消',
			'chat.voiceSlideHint' => '上滑 取消 / 轉文字',
			'chat.convertToText' => '轉文字',
			'chat.profileExportProfile' => '匯出資料',
			'chat.momentsSend' => '傳送',
			'chat.loginExpiredMessage' => '登入過期，請重新登入',
			'chat.alipayLoginInterrupted' => '支付寶登入流程被系統中斷，請重試',
			'chat.customImage' => '自訂圖片',
			'chat.burnAfterReading' => '閱後即焚',
			'chat.burnReadBadge' => '閱後',
			'chat.goodReadability' => '可讀性良好',
			'chat.profileCompleteness' => '資料完善度',
			'chat.tagStatistics' => '標籤統計',
			'chat.unsupportedMessageType' => '不支援的訊息類型',
			'chat.passwordMismatch' => '兩次密碼不一致',
			'chat.pleaseTryAgainLater' => '請稍後重試',
			'chat.historyUnavailable' => '歷史訊息暫不可用',
			'chat.historyUnavailableHint' => '伺服器端歷史歸檔未開啟或暫不可用，點擊重試重新同步',
			'chat.momentsRecordVideo' => '拍攝影片',
			'chat.momentsVisibilityPrivate' => '僅自己',
			'chat.momentsMediaTooManyImages' => '最多隻能選擇 9 張圖片',
			'chat.momentsMediaTooManyVideos' => '最多隻能選擇 1 個影片',
			'chat.momentsMediaMixedImageAndVideo' => '圖片和影片不能同時釋出',
			'chat.momentsReplyPrefix' => '回覆 @',
			'chat.momentsReplySeparator' => '：',
			'chat.momentsReplyingTo' => '正在回覆 @{name}',
			'chat.sendNewMessage' => '傳送新訊息',
			'chat.markRead' => '標記已讀',
			'chat.markUnread' => '標記未讀',
			'chat.manualPendingBadge' => '待處理',
			'chat.cancelManualPending' => '取消待處理',
			'chat.manualPendingOff' => '非待處理',
			'chat.manualPendingConflict' => ({required Object param}) => '伺服器目前狀態：${param}',
			'chat.pleaseEnterSignature' => '請輸入個人簽名',
			'chat.exportProfile' => '匯出資料',
			'chat.setSignature' => '設定個性簽名',
			'chat.setAvatar' => '設定頭像',
			'chat.fastForward' => ({required Object seconds}) => '快進 ${seconds}秒',
			'chat.messageId' => '訊息 ID',
			'chat.chatType' => '聊天類型',
			'chat.deletingMessage' => '正在刪除...',
			'chat.deletingLocalMessage' => '正在刪除本地訊息...',
			'chat.quickReplyReceived' => '已收到',
			'chat.quickReplyThanks' => '謝謝',
			'chat.quickReplyWait' => '請稍候',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} 個群聊',
			'chat.groupAlbumCreateTitle' => '新建群相簿',
			'chat.groupAlbumCreated' => '相簿已建立',
			'chat.profileCompleted' => '資料已完善！',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% 已完成',
			'chat.createdAtLabel' => ({required Object time}) => '建立時間: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => '過期時間: ${time}',
			'chat.myReceivedTab' => '我接收的',
			'chat.orderStatusLabel' => ({required Object status}) => '狀態: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => '建立時間: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => '支付時間: ${time}',
			'chat.orderStatusPending' => '待付款',
			'chat.orderStatusPaid' => '已付款',
			'chat.orderStatusRefunded' => '已退費',
			'chat.orderStatusExpired' => '已過期',
			'chat.defaultFileName' => '檔案',
			'chat.fileUrlInvalid' => '檔案連結無效',
			'chat.e2eeStatusAvailable' => '已啟用',
			'chat.e2eeGenerateNewKey' => '生成新金鑰',
			'chat.e2eeGenerateNewKeyDesc' => '生成新的 E2EE 金鑰對（舊訊息將無法解密）',
			'chat.e2eeActivated' => '已啟用',
			'chat.e2eeCreatedAtLabel' => '建立時間',
			'chat.e2eeGeneratingKey' => '正在生成金鑰，請稍候...',
			'chat.e2eeNewKeyGenerated' => '新的 E2EE 金鑰對已生成！',
			'chat.webFeatureMultiDevice' => '多裝置同步',
			'chat.webFeatureMultiDeviceDesc' => '在手機和電腦之間無縫切換，訊息實時同步',
			'chat.webFeatureE2EE' => '端對端加密',
			'chat.webFeatureE2EEDesc' => '所有訊息都經過端對端加密，確保隱私安全',
			'chat.webFeatureFileTransfer' => '檔案傳輸',
			'chat.webFeatureFileTransferDesc' => '拖拽即可傳送檔案，支援各種格式',
			'chat.webQRStatusWaiting' => '開啟 ImBoy 手機版 > 訊息 > 右上角掃一掃',
			'chat.webQRStatusScanned' => '請在手機上點選"確認登入"',
			'chat.webQRStatusVerifying' => '正在驗證...',
			'chat.webQRStatusExpired' => '請點選重新整理重新掃碼',
			'chat.e2eeErrInvalidFormat' => '訊息格式錯誤，加密失敗',
			'chat.e2eeRecreatingKey' => '正在重新建立金鑰...',
			'chat.e2eeKeyRecreated' => '金鑰已重新建立',
			'chat.e2eeRecoveryNewDeviceTitle' => '檢測到新裝置登入',
			'chat.e2eeRecoveryNewDeviceBody' => '為保護訊息安全，本裝置已產生新的端對端加密金鑰。\n歷史訊息使用舊裝置的金鑰加密，需先恢復金鑰才能查看。你可以透過「本機備份匯入」恢復。',
			'chat.e2eeRecoveryDecryptFailedTitle' => '無法解密此訊息',
			'chat.e2eeRecoveryDecryptFailedBody' => '此訊息由其他裝置的金鑰加密。\n\n若你更換了裝置或重新安裝了應用，請恢復加密金鑰後再檢視歷史訊息。',
			'chat.e2eeRecoveryLater' => '稍後',
			'chat.e2eeRecoveryGoRecover' => '去恢復',
			'chat.e2eeRecoveryBannerText' => '檢測到加密歷史訊息，需恢復金鑰後才能檢視，點選前往恢復',
			'chat.liveRoomCreateTitle' => '建立直播間',
			'chat.liveRoomCreating' => '建立中...',
			'chat.liveRoomWatch' => '觀看直播',
			'chat.switchToVoiceInput' => '切換到語音輸入',
			'chat.switchToKeyboardInput' => '切換到鍵盤輸入',
			'chat.extraItems' => '附加項',
			'chat.messageInputHint' => '說點什麼...',
			'chat.invalidMessageType' => '[不支援的訊息]',
			'chat.encryptedMessagePlaceholder' => '[加密訊息]',
			'chat.e2eeDecryptStoreUnavailable' => '暫時無法存取加密儲存，未能解密此訊息；請重新啟動應用程式後重試',
			'chat.invalidMessagePlaceholder' => '[無效訊息]',
			'chat.videoCallPlaceholder' => '[視訊通話]',
			'chat.voiceCallPlaceholder' => '[語音通話]',
			'chat.notFriendCannotSend' => '非好友關係，無法發送訊息',
			'chat.inbox.filterDirect' => '私訊',
			'chat.inbox.searchHint' => '搜尋名稱或最新訊息',
			'chat.inbox.searchHistory' => '搜尋歷史訊息',
			'chat.inbox.unreadEmpty' => '沒有未讀或待處理訊息',
			'chat.inbox.emptyFilter' => '此分類沒有對話',
			'chat.inbox.clearFilters' => '查看所有訊息',
			'chat.inbox.channelLoadFailed' => '頻道訊息載入失敗',
			'chat.inbox.notificationSettings' => '通知設定',
			'chat.inbox.channelOnly' => '僅在頻道頁顯示',
			'chat.inbox.channelOnlyDescription' => '保留訂閱與通知，可在頻道頁恢復至訊息頁。',
			'chat.inbox.restoreToInbox' => '在訊息頁顯示',
			'chat.inbox.actionFailed' => '操作失敗，請重試',
			'chat.inbox.undo' => '復原',
			'chat.inbox.openChannels' => '前往頻道',
			'chat.inbox.channelEmptyDescription' => '在頻道頁更新訂閱清單，也可以恢復已隱藏的頻道。',
			'chat.multiSelect' => '多選',
			'chat.multiSelectCount' => ({required Object count}) => '已選 ${count} 條',
			'chat.multiSelectLimit' => ({required Object count}) => '最多選擇 ${count} 條訊息',
			'chat.multiSelectUnavailable' => '該訊息不支援多選',
			'chat.multiSelectCancel' => '取消',
			'chat.multiSelectDeselectAll' => '全不選',
			'chat.multiSelectForwardEach' => '逐條轉發',
			'chat.multiSelectForwardBundle' => '合併轉發',
			'chat.multiSelectExport' => '匯出',
			'chat.exportE2eeConfirmTitle' => '導出加密會話',
			'chat.exportE2eeConfirmBody' => '導出的內容將離開加密環境，任何獲得該檔案的人都能讀取。',
			'chat.exportConfirmOk' => '仍要導出',
			'chat.exportConfirmCancel' => '取消',
			'chat.exportShared' => '已分享',
			'chat.exportFailed' => '導出失敗',
			'chat.exportNothingToExport' => '沒有可導出的消息',
			'chat.exportPlaceholderImage' => '[圖片]',
			'chat.exportPlaceholderVoice' => '[語音]',
			'chat.exportPlaceholderVideo' => '[影片]',
			'chat.exportPlaceholderFile' => '[檔案]',
			'chat.exportPlaceholderLocation' => '[位置]',
			'chat.exportPlaceholderExpression' => '[表情]',
			'chat.exportPlaceholderMessage' => '[消息]',
			'chat.exportLabelConversation' => '會話',
			'chat.exportLabelExportedAt' => '導出時間',
			'chat.exportLabelCount' => '條數',
			'chat.exportHtmlTitle' => 'IMBoy 聊天記錄',
			'chat.exportHtmlLang' => 'zh-Hant',
			'chat.unknownSender' => '未知發送者',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name}（${size}）',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds}″',
			'chat.bundleInvalidOrEmpty' => '聊天記錄無效或為空',
			'chat.bundleForwardedBy' => ({required Object name}) => '由 ${name} 轉發',
			'chat.retrySubmitted' => '已提交重試，正在等待確認。',
			'chat.retryAwaitingConfirmation' => '傳送結果尚未確認，請勿重複傳送。',
			'chat.chatStatusOutcomeUnknown' => '本次遭拒，傳送結果待確認',
			'chat.e2eeMsgBeforeDevice' => '此訊息傳送於本裝置加入之前，無法在本裝置顯示',
			'chat.e2eeMsgBeforeDeviceTapHint' => '該訊息加密時未包含本裝置（如換裝置前的歷史訊息），無法在此解密；不影響本裝置收發的新訊息',
			'common.about' => '關於',
			'common.aboutApp' => '關於應用',
			'common.accept' => '同意',
			'common.acceptFriendRequest' => '通過好友驗證',
			'common.addFriend' => '新增朋友',
			'common.dataNotFound' => '頁面資料不存在或已失效',
			'common.smallChange' => '零錢',
			'common.addTag' => '新增標籤',
			'common.addToContacts' => '新增到通訊錄',
			'common.addToDenylist' => '加入黑名單',
			'common.added' => '已新增',
			'common.addedToDenylistTips' => '已加入黑名單，你將不再收到對方的訊息',
			'common.all' => '所有',
			'common.allTime' => '所有時間',
			'common.allTypes' => '所有類型',
			'common.allowSearchMe' => '允許搜尋我',
			'common.allowedBeSearched' => '最近新註冊且允許被搜尋到的朋友',
			'common.appSizeTips' => '包含應用程式執行所需的檔案，包括 APK 檔案、最佳化的編譯器輸出，以及解壓縮的原生函式庫。',
			'common.applyAddFriend' => '申請新增好友',
			'common.awaitingVerification' => '等待驗證',
			'common.buttonAccomplish' => '已完成',
			'common.buttonAdd' => '新增',
			'common.buttonBack' => '回上一頁',
			'common.bindMobileAndEmailTips' => '綁定手機號和郵箱，讓你的帳號更安全',
			'common.bindNow' => '立即綁定',
			'common.buttonCancel' => '取消',
			'common.buttonCreate' => '建立',
			'common.phoneInputHint' => '請輸入手機號',
			'common.buttonMore' => '查看更多',
			'common.buttonRefresh' => '重新整理',
			'common.buttonClose' => '關閉',
			'common.buttonConfirm' => '確認',
			'common.buttonContinue' => '繼續',
			'common.buttonGotIt' => '我知道了',
			'common.buttonCopy' => '複製',
			'common.buttonDelete' => '刪除',
			'common.buttonLogout' => '登出',
			'common.buttonOk' => '確定',
			'common.buttonRetry' => '重試',
			'common.buttonSave' => '儲存',
			'common.buttonSelectFromAlbum' => '從相簿選擇',
			'common.buttonSend' => '傳送',
			'common.buttonTakingPictures' => '拍攝照片',
			'common.cacheTips' => '快取是使用應用過程中產生的暫時資料，清理快取不會影響你的正常使用。',
			'common.callDuration' => '通話時長',
			'common.callEnded' => '通話已結束',
			'common.calling' => '正在通話',
			'common.returnToCall' => '返回當前通話',
			'common.callInProgressHint' => '通話進行中，無法發起新的通話',
			'common.networkUnstable' => '網路不穩定',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => '操作已完成',
			'common.save' => _root.common.buttonSave,
			'common.reset' => '重設',
			'common.clear' => '清除',
			'common.saveTag' => ({required Object count}) => '儲存標籤 (${count})',
			'common.cancelLogoutBody' => '此帳號處於註銷反悔期，若登入成功則視作終止註銷流程。如需繼續註銷，請在註銷申請提交後的 15 天內不要登入 IMBoy。',
			'common.cancelLogoutTitle' => '是否終止註銷流程？',
			'common.cancelled' => '已撤銷',
			'common.chatSettingBackground' => '聊天背景圖',
			'common.chatSettingPinnedSuccess' => '置頂成功',
			'common.chatSettingUnpinnedSuccess' => '取消置頂',
			'common.chatSettings' => '聊天設定',
			'common.chatStatusFailed' => '傳送失敗',
			'common.chatErrorInDenylist' => '對方已將你加入黑名單',
			'common.checkForUpdates' => '檢查更新',
			'common.clearAll' => '全部清除',
			'common.clearChatRecord' => '清空聊天記錄',
			'common.complaintSuccess' => '投訴已提交',
			'common.complaintFailed' => '投訴失敗，請稍後再試',
			'common.confirmDeleteChatRecord' => '確定刪除聊天記錄嗎？',
			'common.confirmRecoverSuccess' => '密碼修改成功。',
			'common.contactSetting' => '通訊錄設定',
			'common.contactTags' => '通訊錄標籤',
			'common.contactInfoNotSynced' => '聯絡人資訊未同步',
			'common.continueDownloading' => '繼續下載',
			'common.copy' => '複製',
			'common.createGroupF2fConfirmTips' => '這些朋友也將進入群組聊天',
			'common.createGroupF2fTips' => '和身邊的朋友輸入同樣的四個數字，進入同一個群組聊天',
			'common.f2fSecretCode' => '暗號',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count} 人已加入群組聊天',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => '刪除後無法恢復，確定要刪除這則收藏嗎？',
			'common.deleteContact' => '刪除聯絡人',
			'common.deleteForEveryone' => '刪除所有人的訊息',
			'common.deleteForMe' => '刪除我的訊息',
			'common.deleteTagTips' => '刪除標籤後，標籤中的聯絡人不會被刪除',
			'common.deleteThisDevice' => '刪除該裝置',
			'common.deleteThisDeviceTips' => '刪除後，下次在該裝置登入時需要進行安全驗證。',
			'common.denylistNoteDesc' => '被封鎖的使用者無法給你傳送訊息，也無法檢視你的動態。點擊使用者可以檢視詳情。',
			'common.denylistNoteTitle' => '黑名單說明',
			'common.details' => '詳情',
			'common.deviceDetails' => '裝置詳情',
			'common.downloaded' => '已下載',
			'common.edit' => '編輯',
			'common.editTag' => '編輯標籤',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param} 為空',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param} 是無效的',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => '${param} 長度必須在 ${min} 和 ${max} 之間',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => '密碼錯誤',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param} 是必須的',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => '回饋建議',
			'common.feedbackContentRequired' => '回饋內容不能為空',
			'common.feedbackDetails' => '回饋建議明細',
			'common.feedbackSuccessMsg' => '你的回饋問題我們已經收到了，會盡快處理！',
			'common.followSystemTips' => '開啟後，將跟隨系統開啟或關閉深色模式',
			'common.themeBrowserLocalOnly' => '主題設定僅儲存在目前瀏覽器，不會同步至其他裝置。',
			'common.genderUpdateFailed' => '性別設定失敗，請重試',
			'common.groupAnnouncement' => '群組公告',
			'common.groupFileUploadSuccess' => '檔案上傳成功',
			'common.groupFileUploadFailed' => '檔案上傳失敗，請稍後重試',
			'common.groupFileUploadRetry' => ({required Object name}) => '重試上傳「${name}」',
			'common.groupFileDeleteSuccess' => '檔案已刪除',
			'common.groupFileDeleteFailed' => '刪除失敗，請稍後重試',
			'common.groupFileUploadTooltip' => '上傳檔案',
			'common.groupFileSearch' => '搜尋群檔案',
			'common.groupFileReadFailed' => '檔案讀取失敗，請重試',
			'common.groupFileDeleteTitle' => '刪除群檔案',
			'common.groupFileDeleteConfirm' => ({required Object name}) => '確定刪除檔案「${name}」嗎？',
			'common.groupFileImageLoadFailed' => '圖片載入失敗',
			'common.groupFileOpenFailed' => '無法開啟檔案連結',
			'common.groupFileCategoryAll' => '所有',
			'common.groupFileSearchEmpty' => '未找到匹配檔案',
			'common.groupFileAudioLoadFailed' => '音訊載入失敗',
			'common.groupFileAudioLoading' => '音訊載入中...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => '該二維碼 ${days} 天內（${date} 前）有效，重新進入將更新',
			'common.helpDocument' => '說明檔案',
			'common.incomingCall' => ({required Object param}) => '${param} 來電',
			'common.installNow' => '立即安裝',
			'common.iosAppIdUnknown' => ({required Object param}) => 'AppStore 未上架或 AppID[${param}]不存在',
			'common.koKr' => '韓語（韓國）',
			'common.languageSetting' => '語言設定',
			'common.lastActiveTips' => '當裝置處於安全狀態時，會自動延長登入時間以保持朋友訊息的即時收發，此時會更新最近活躍時間。',
			'common.lastSeenJustNow' => '剛剛上線',
			'common.lastSeenLongTimeAgo' => '很久以前上線',
			'common.lastSeenMonthsAgo' => ({required Object param}) => '${param}個月前',
			'common.loadError' => '載入失敗，請重試',
			'common.loadMore' => '載入更多',
			'common.loading' => '載入中',
			'common.locationMessage' => '位置訊息',
			'common.loginDeviceManagementTips' => '你的帳號在以下裝置中登入過，你可以刪除裝置，刪除後在該裝置登入時需進行安全驗證。',
			'common.logoutFailed' => '退出登入失敗',
			'common.messageCall' => '發訊息',
			'common.messageContent' => '訊息內容',
			'common.messageRevoked' => '訊息已撤回',
			'common.quoteMessageNotAvailable' => '引用的訊息不可用',
			'common.quoteMessageUnavailable' => '無法取得這則引用訊息，可能已過期或不在目前可存取的歷史中，請重試或向傳送者確認',
			'common.quoteMessageAuthorizationUnavailable' => '暫時無法確認這則歷史訊息的存取權限，請稍後重試或聯絡對話管理員',
			'common.quoteMessageExpired' => '引用的訊息已過期，無法恢復；請向傳送者確認內容',
			'common.quoteMessageForbidden' => '你沒有權限檢視這則引用訊息，請聯絡對話管理員確認權限',
			'common.quoteMessageLoadFailed' => '引用訊息載入失敗，請檢查網路後再次點擊重試',
			'common.quoteMessageUndecryptable' => '本裝置無法解密這則引用訊息，請重試或請傳送者重新傳送',
			'common.microphone' => '麥克風',
			'common.microphonePermissionNotObtained' => '未獲取麥克風權限',
			'common.moreInfo' => '更多資訊',
			'common.nearbyPeopleTips' => '和附近的人交換聯絡方式，結交新朋友',
			'common.needContinueWorkHard' => '需要繼續加油',
			'common.networkErrorWithAction' => ({required Object param}) => '${param}失敗，請檢查網路連接',
			'common.networkException' => '網路連接異常',
			'common.errorNetwork' => '網路錯誤',
			'common.networkExceptionPlaseNeedNetworkToViewData' => '網路狀態異常，需要開啟網路才能夠檢視資料',
			'common.newVersionDetected' => '檢測到新版本',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => '檢測到新版本 ${param}',
			'common.nextStep' => '下一個步驟',
			'common.nicknameEmojiOnlyError' => '暱稱不能僅包含表情符號',
			'common.nicknameEmptyError' => '暱稱不能為空',
			'common.nicknameLengthError' => '暱稱長度應在 2-24 個字元之間',
			'common.nicknameSensitiveWordError' => '暱稱包含敏感詞，請重新輸入',
			'common.nicknameUpdateFailed' => '暱稱修改失敗，請重試',
			'common.nicknameWhitespaceError' => '暱稱不能僅包含空白字元',
			'common.noAvatar' => '無頭像',
			'common.noBarcodeFound' => '未找到條碼！',
			'common.noContacts' => '無聯絡人',
			'common.noConversationMessages' => '無會話訊息',
			'common.noData' => '暫無資料',
			'common.noMembersInCurrentTag' => '目前標籤無成員',
			'common.noNewFriends' => '沒有新的好友',
			'common.noPermission' => '沒有權限',
			'common.noReply' => '暫無回覆',
			'common.noUpdateDescription' => '無更新說明',
			'common.notAuthorizedLatLong' => '你還沒有授權獲取經緯度',
			'common.notLoggedIn' => '未登入',
			'common.notBad' => '還不錯',
			'common.notBound' => '未綁定',
			'common.notFilled' => '未填寫',
			'common.notInstallAnyMapApp' => '你沒有安裝任何地圖應用哦',
			'common.notReceiveCoeQ' => '沒有收到驗證碼？',
			'common.notSet' => '未設定',
			'common.notTurnedLocationService' => '你還沒有開啟位置服務',
			'common.nowNewVersion' => '未檢測到新版本',
			'common.offlineNotification' => '下線通知',
			'common.operationFailedAgainLater' => '操作失敗，請稍後重試',
			'common.pauseDownloading' => '暫停下載',
			'common.peerNoResponse' => '對方無應答...',
			'common.permissionAcquisitionFailed' => '權限獲取失敗',
			'common.personalCard' => '個人卡片',
			'common.personalInformation' => '個人資訊',
			'common.pinCodeFillTips' => '請把方格填滿',
			'common.profileSettings' => '資料設定',
			'common.reEdit' => '重新編輯',
			'common.regionSearchHint' => '按地區名稱搜尋',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => '已選 ${region}（第 ${level} 級）：可直接點右上角完成，也可繼續選擇下一級',
			'common.releaseFingerCancelSending' => '鬆開手指，取消傳送',
			'common.removeContactFromTag' => '從標籤中移除聯絡人',
			'common.removeMember' => '移出成員',
			'common.atMentionYouTag' => '[提及你]',
			'common.atMentionLeftMember' => '@已退群成員',
			'common.muteNotifications' => '訊息免打擾',
			'common.muteNotificationsHint' => '開啟後不會收到新訊息提醒，但仍可在會話列表看到未讀',
			'common.revokeExpired' => '超過 2 分鐘，無法撤回',
			'common.quickReplyAddTitle' => '新增快捷回覆',
			'common.quickReplyEditTitle' => '編輯快捷回覆',
			'common.removeAdmin' => '取消管理員',
			'common.setAdminConfirm' => '確定要將此成員設為管理員嗎？',
			'common.removeAdminConfirm' => '確定要取消此成員的管理員身分嗎？',
			'common.unmuteMemberConfirm' => '確定要取消禁言此成員嗎？',
			'common.kickMemberConfirm' => '確定要將此成員移出群聊嗎？',
			'common.setAdminSuccess' => '已設為管理員',
			'common.setAdminFailed' => '設定管理員失敗',
			'common.removeAdminSuccess' => '已取消管理員',
			'common.removeAdminFailed' => '取消管理員失敗',
			'common.muteMemberSuccess' => '已禁言',
			'common.muteMemberFailed' => '禁言失敗',
			'common.unmuteMemberSuccess' => '已取消禁言',
			'common.unmuteMemberFailed' => '取消禁言失敗',
			'common.kickMemberSuccess' => '已移出群聊',
			'common.kickMemberFailed' => '移出群聊失敗',
			'common.notMuted' => '未禁言',
			'common.muteDuration' => '禁言時長',
			'common.muteDuration1hour' => '1 小時',
			'common.muteDuration1day' => '1 天',
			'common.muteDuration7days' => '7 天',
			'common.muteDuration5min' => '5分鐘',
			'common.muteDuration10min' => '10分鐘',
			'common.muteDuration30min' => '30分鐘',
			'common.muteDuration30days' => '30 天',
			'common.muteUnitSeconds' => ({required Object count}) => '${count} 秒鐘',
			'common.throttleWarning' => '操作頻率過高，請稍後再試',
			'common.throttleRetryAfter' => ({required Object seconds}) => '操作頻率過高，請 ${seconds} 秒後再試',
			'common.mutedCannotSend' => '禁言期間無法傳送訊息',
			'common.resetFilters' => '重設篩選',
			'common.saveQrCode' => '儲存二維碼',
			'common.saveSuccess' => '儲存成功',
			'common.scanQrcodeAddFriend' => '掃一掃上面的二維碼圖案，加我為好友',
			'common.search' => '搜尋',
			'common.searchScope' => '搜尋範圍',
			'common.searchAll' => '全部訊息',
			'common.searchChatContent' => '搜尋聊天內容',
			'common.searchChatRecord' => '搜尋聊天記錄',
			'common.searchError' => '搜尋錯誤',
			'common.searchHint' => '輸入關鍵詞搜尋訊息',
			'common.searchHistory' => '搜尋記錄',
			'common.searchLocation' => '搜尋地點',
			'common.searchMessagesHint' => '搜尋聊天內容',
			'common.searchNoFound' => '搜尋結果為空 :(',
			'common.searchNoResults' => '無搜尋結果',
			'common.noSearchHistory' => '暫無搜尋記錄',
			'common.searchResults' => '搜尋結果',
			'common.selectAll' => '全選',
			'common.selectContacts' => '選擇通訊錄',
			'common.selectedRegion' => '已選地區',
			'common.sendMsgNotFriendTips' => '對方開啟了好友驗證，你還不是他（她）好友。請先傳送好友驗證請求，對方驗證通過後，才能聊天。',
			'common.share' => '分享出去',
			'common.slideUpCancelSending' => '手指上滑，取消傳送',
			'common.storagePermissionNotObtained' => '未獲取儲存權限',
			'common.submittedAt' => '提交於',
			'common.sureDeleteData' => '確認刪除嗎？刪除後不可恢復。',
			'common.sureDeleteGroupChatRecord' => '確定刪除群組的聊天記錄嗎？',
			'common.switchEnvironment' => '切換環境',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, other: '${n}天前', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, other: '${n}小時前', ), 
			'common.timeJustNow' => '剛剛',
			_ => null,
		} ?? switch (path) {
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, other: '${n}分鐘前', ), 
			'common.tipConnectDesc' => '無網路',
			'common.tipConnectDescWithParen' => ({required Object param}) => '（${param}）',
			'common.tipDeleteContact' => ({required Object param}) => '將聯絡人「${param}」刪除，同時刪除與該聯絡人的聊天記錄',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => '佔裝置 ${param1}% 儲存空間（${param2}）',
			'common.tipDraft' => '草稿內容',
			'common.tipFailed' => '操作失敗！',
			'common.tipSuccess' => '操作已完成！',
			'common.tipTips' => '小貼士',
			'common.titleContact' => '通訊錄',
			'common.today' => '今日',
			'common.unknown' => '不明',
			'common.unknownMessage' => '未知訊息',
			'common.updateLog' => '更新記錄',
			'common.updateNow' => '立刻更新',
			'common.uploading' => '上傳中',
			'common.uploadSuccess' => '上傳成功',
			'common.uploadFailed' => '上傳失敗',
			'common.userDataTips' => '包含應用執行時必要的檔案，以及聊天訊息、好友關係等所有記錄資料。',
			'common.userDisabledOrDeleted' => '使用者被停用或已刪除',
			'common.userNotExist' => '使用者不存在',
			'common.version' => '軟體版本',
			'common.videoCall' => '影片通話',
			'common.viewAllGroupMember' => '檢視全部群組成員',
			'common.voiceCall' => '語音通話',
			'common.groupCall' => '群通話',
			'common.callDisconnected' => '通話已斷開',
			'common.connecting' => '連接中…',
			'common.voiceInputNotImplemented' => '語音輸入功能暫無實現',
			'common.waitingDownload' => '等待下載',
			'common.waitingPeerAccept' => '等待對方接受邀請...',
			'common.warning' => '警告：',
			'common.webpageLoading' => '網頁載入中...',
			'common.yesterday' => '昨日',
			'common.confirmRemoveFromDenylist' => '確認將此使用者移出黑名單？',
			'common.buttonRemove' => '移除',
			'common.removedFromDenylist' => '已移出黑名單',
			'common.newEmailAddress' => '新郵箱地址',
			'common.emailAddress' => '郵箱地址',
			'common.enterEmailAddress' => '請輸入郵箱地址',
			'common.getVerificationCode' => '獲取驗證碼',
			'common.confirmChange' => '確認更換',
			'common.verificationCodeSentToEmail' => '驗證碼將傳送至該郵箱，請在有效期內完成驗證',
			'common.verificationCodeSentToMobile' => '驗證碼將傳送至該手機，請在有效期內完成驗證',
			'common.sendFailed' => '傳送失敗',
			'common.forceOffline' => '下線',
			'common.forceDeviceOffline' => '讓該裝置下線',
			'common.forceDeviceOfflineConfirm' => '將向該裝置傳送下線指令，確認繼續？',
			'common.confirmForceOffline' => '確認下線',
			'common.forceOfflineCommandSent' => '已傳送下線指令',
			'common.feedbackSlogan' => '你的建議是我們改進的動力',
			'common.newFeedback' => '新建回饋',
			'common.feedbackHistory' => '回饋記錄',
			'common.confirmDelete' => '確認刪除',
			'common.verificationCode' => '驗證碼',
			'common.feedbackContent' => '回饋內容',
			'common.officialReply' => '官方回覆',
			'common.setPasswordSecurityTips' => '為了提升帳號安全，同時防止因無法獲取驗證碼導致無法登入，請設定登入密碼。',
			'common.locationHidden' => '已隱藏你的位置',
			'common.locationVisible' => '已顯示你的位置',
			'common.noNearbyPeople' => '暫無附近的人',
			'common.clickSearchButtonToFind' => '點擊上方的搜尋按鈕搜尋附近的人',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => '功能開發中...',
			'common.addedToDenylist' => '已加入黑名單',
			'common.groupAnnouncementPublish' => '發布公告',
			'common.pleaseEnterAnnouncementContent' => '請輸入公告內容',
			'common.selectExpirationDateOptional' => '選擇有效期（可選）',
			'common.groupAnnouncementDeleteConfirm' => '確定要刪除這則公告嗎？',
			'common.groupAnnouncementDelete' => '刪除',
			'common.groupAnnouncementLoadFailed' => '公告載入失敗，請稍後重試',
			'common.groupAnnouncementPublishFailed' => '公告發布失敗',
			'common.groupAnnouncementPublishSuccess' => '公告已釋出',
			'common.groupAnnouncementDeleteFailed' => '公告刪除失敗',
			'common.groupAnnouncementDeleteSuccess' => '公告已刪除',
			'common.privacyClearChatHistory' => '清除聊天記錄',
			'common.privacyClearChatHistoryConfirm' => '確定要清除所有聊天記錄嗎？此操作不可恢復。',
			'common.privacyLogoutAccountConfirm' => '確定要註銷帳號嗎？此操作將永久刪除你的帳號和所有資料，且不可恢復。',
			'common.privacySettings' => '隱私設定',
			'common.searchSettings' => '搜尋設定',
			'common.allowSearchByAccount' => '允許通過帳號搜尋',
			'common.allowSearchByAccountDesc' => '其他使用者可以通過你的帳號找到你',
			'common.allowAddByPhone' => '允許通過手機號新增',
			'common.allowAddByPhoneDesc' => '其他使用者可以通過你的手機號新增你為好友',
			'common.allowAddByQR' => '允許通過二維碼新增',
			'common.allowAddByQRDesc' => '其他使用者可以通過掃描你的二維碼新增你為好友',
			'common.statusSettings' => '狀態設定',
			'common.showOnlineStatus' => '顯示上線狀態',
			'common.showOnlineStatusDesc' => '關閉後，好友看不到你的上線狀態和最後上線時間；訊息傳送不受影響',
			'common.allowNearbyVisible' => '附近的人可見',
			'common.dataSettings' => '資料設定',
			'common.clearChatRecords' => '清除聊天記錄',
			'common.clearChatRecordsDesc' => '清除所有聊天記錄，此操作不可恢復',
			'common.deleteAccountAction' => '註銷帳號',
			'common.deleteAccountActionDesc' => '永久刪除帳號和所有資料，此操作不可恢復',
			'common.chatHistoryCleared' => '聊天記錄已清除',
			'common.chatDeleteMessage' => '刪除訊息',
			'common.chatCopy' => '複製',
			'common.chatSaveImage' => '儲存圖片',
			'common.chatDeleteLocalOnly' => '僅刪除本地',
			'common.chatDeleteFailed' => '刪除失敗',
			'common.chatNetworkErrorDeleteLocal' => '網路連接失敗，是否僅刪除本地訊息？',
			'common.chatDeleteConfirm' => '確定要刪除這則訊息嗎？此操作無法撤銷。',
			'common.chatDeleteOnlyLocal' => '僅在你這裡刪除，對方仍可見',
			'common.chatDeleteAll' => '從所有人的聊天中刪除，無法撤銷',
			'common.chatInitFailed' => '聊天初始化失敗',
			'common.cameraShootFailed' => '拍攝失敗',
			'common.cameraCapture' => '拍攝',
			'common.cameraModePhoto' => '照片',
			'common.cameraModeVideo' => '影片',
			'common.cameraRetake' => '重拍',
			'common.cameraUse' => '使用',
			'common.cameraNoDevice' => '未偵測到可用的攝影機',
			'common.avatarEditAvatar' => '編輯頭像',
			'common.backgroundUseCustomColor' => '使用自訂顏色',
			'common.backgroundOnlySolidColor' => '僅適用於純色背景',
			'common.backgroundSelectColor' => '選擇顏色',
			'common.profileShareProfile' => '分享資料',
			'common.tagClearAllConfirm' => '確定要清空所有標籤嗎？',
			'common.tagClearAll' => '確認清空',
			'common.audioPlayFailed' => '播放失敗',
			'common.forcedOfflineByDevice' => ({required Object device}) => '你已被裝置【${device}】強制下線',
			'common.loadingTagDataFailed' => '載入標籤資料失敗',
			'common.pleaseEnterContent' => '請輸入內容',
			'common.comingSoon' => '敬請期待',
			'common.backgroundTransparency' => '背景透明程度',
			'common.defaultBackground' => '預設背景',
			'common.solidColorBackground' => '純色背景',
			'common.selectImageFailed' => '選擇圖片失敗',
			'common.locationSelectNotImplemented' => '位置選擇功能暫未實現',
			'common.selectLocationFailed' => '選擇位置失敗',
			'common.sendCardNotImplemented' => '名片傳送功能暫未實現',
			'common.voiceSendFailed' => '語音傳送失敗',
			'common.featureNotImplemented' => '功能暫未實現',
			'common.sendCollectionNotImplemented' => '收藏傳送功能暫未實現',
			'common.fileOpenNotImplemented' => '檔案開啟功能暫未實現',
			'common.fileShareNotImplemented' => '檔案分享功能暫未實現',
			'common.retrySuccess' => '重試成功',
			'common.deleteSuccess' => '刪除成功',
			'common.localDeleteSuccess' => '本地刪除成功',
			'common.localDeleteFailed' => '本地刪除失敗',
			'common.revokeSuccess' => '收回成功',
			'common.editContentCannotBeEmpty' => '編輯內容不能為空',
			'common.editSuccess' => '編輯成功',
			'common.enabled' => '已開啟',
			'common.disabled' => '已關閉',
			'common.fontSizeSettingUpdated' => '字體大小設定已更新',
			'common.fontSizeSetting' => '字體大小設定',
			'common.fontTooSmallMayAffect' => '字體偏小，可能影響閱讀',
			'common.dragSliderAdjustFontSize' => '拖動滑塊調整字體大小',
			'common.personalInfo' => '個人資訊',
			'common.nicknameNotSet' => '未設定暱稱',
			'common.basicInfo' => '基本資訊',
			'common.contactInfo' => '聯絡資訊',
			'common.editTags' => '編輯標籤',
			'common.quickActions' => '快速操作',
			'common.noNewFriendRequests' => '暫時沒有新的好友申請',
			'common.pleaseEnterVerificationMessage' => '請輸入驗證訊息',
			'common.unknownRegion' => '未知地區',
			'common.noCommonGroups' => '暫無共同群組',
			'common.noMoreInfo' => '暫無更多資訊',
			'common.verificationMessage' => '驗證訊息',
			'common.burnEnabledMessage' => ({required Object duration}) => '開啟後：訊息在被閱讀後 ${duration} 自動銷毀',
			'common.burnDisabledMessage' => '關閉後：訊息不會自動銷毀',
			'common.noGroupAnnouncement' => '暫無群組公告',
			'common.featureComingSoon' => '功能暫未實現',
			'common.understood' => '我懂了',
			'common.noProblem' => '沒問題',
			'common.onMyWay' => '馬上到',
			'common.operationOptions' => '操作選項',
			'common.copyTextContent' => '複製文字內容',
			'common.shareWithOtherFriends' => '分享給其他好友',
			'common.addTagsToFavorites' => '為收藏新增標籤',
			'common.addRemarkToFavorites' => '為收藏新增備註',
			'common.deleteThisCollection' => '刪除此收藏',
			'common.changeSuccess' => '更改成功',
			'common.lengthOk' => '長度符合',
			'common.confirmNewPassword' => '確認新密碼',
			'common.validationPassed' => '驗證通過',
			'common.momentsContentHint' => '寫點什麼...',
			'common.momentsAddMedia' => '新增媒體',
			'common.momentsAllowUidsLabel' => '允許可見 UID 列表（逗號分隔）',
			'common.momentsNoData' => '暫無動態',
			'common.momentsDeleteConfirm' => '確定刪除這條動態嗎？',
			'common.momentsDeleteCommentConfirm' => '確定刪除這條評論嗎？',
			'common.momentsNotFound' => '動態不存在或無許可權檢視',
			'common.momentsContentOrMediaRequired' => '內容或媒體至少填寫一項',
			'common.momentsPublishFailed' => '釋出失敗',
			'common.momentsAllowComment' => '允許評論',
			'common.momentsNoComments' => '暫無評論',
			'common.momentsCommentFailed' => '評論失敗，請稍後重試',
			'common.momentsDeleteFailed' => '刪除失敗，請稍後重試',
			'common.momentsReportSubmitted' => '舉報已提交',
			'common.momentsReportFailed' => '舉報失敗，請稍後重試',
			'common.momentReportReasonSpam' => '垃圾廣告',
			'common.momentReportReasonHarassment' => '騷擾霸凌',
			'common.momentReportReasonPorn' => '色情或不雅內容',
			'common.momentReportReasonFraud' => '欺詐詐騙',
			'common.momentReportReasonInfringement' => '侵權抄襲',
			'common.momentReportReasonOther' => '其他原因',
			'common.momentReportReasonPrompt' => '請選擇舉報原因',
			'common.momentsLoadMoreComments' => '載入更多評論',
			'common.momentsUploadFailed' => '媒體上傳失敗，請稍後重試',
			'common.saveFailed' => '儲存失敗',
			'common.confirm' => '確認',
			'common.success' => '執行成功',
			'common.personalDisplay' => '個人展示',
			'common.personalSignature' => '個性簽名',
			'common.personalBackground' => '個人背景',
			'common.expression' => '表情符號',
			'common.extendedInfo' => '擴展資訊',
			'common.profession' => '職業',
			'common.shareFailed' => '分享失敗',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => '${param} 格式資料已匯出並複製到剪貼簿',
			'common.setRegion' => '設定地區',
			'common.deleteOperationAbnormal' => '刪除操作異常，請重試',
			'common.revoking' => '正在收回...',
			'common.editing' => '正在編輯...',
			'common.messageIdCannotBeEmpty' => '訊息 ID 為空，無法操作',
			'common.startRevokeMessageFlow' => '開始撤回訊息流程',
			'common.revokeMessageTracking' => '撤回訊息追蹤',
			'common.useNewActionMechanism' => '使用新的 action 機制',
			'common.revokeMessageSendResult' => '撤回訊息傳送結果',
			'common.revokeRequestSendComplete' => '撤回請求傳送完成',
			'common.revokeFailed' => '撤回失敗',
			'common.revokeMessageException' => '撤回訊息異常',
			'common.revokeOperationAbnormal' => '撤回操作異常',
			'common.startEditMessageFlow' => '開始編輯訊息流程',
			'common.editMessageTracking' => '編輯訊息追蹤',
			'common.newContent' => '新內容',
			'common.editMessageSendResult' => '編輯訊息傳送結果',
			'common.editRequestSendComplete' => '編輯請求傳送完成',
			'common.editFailed' => '編輯失敗',
			'common.editMessageException' => '編輯訊息異常',
			'common.editOperationAbnormal' => '編輯操作異常',
			'common.error' => '錯誤',
			'common.cannotOpenWebpage' => '無法開啟網頁',
			'common.selectImageFailedWithError' => '選擇圖片失敗',
			'common.reactionAdded' => '已新增反應',
			'common.reactionCancelled' => '已取消反應',
			'common.retryFailedPleaseCheckNetwork' => '重試失敗，請檢查網路連接',
			'common.retryAbnormal' => '重試異常',
			'common.deleteFailedPleaseTryAgain' => '刪除失敗，請重試',
			'common.deleteFailedPleaseCheckNetwork' => '刪除失敗，請檢查網路連接',
			'common.seconds' => '秒鐘',
			'common.settingFailedPleaseTryAgain' => '設定失敗，請重試',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => '部分刪除成功：${success} 成功，${fail} 失敗',
			'common.recordingCancelled' => '錄音已取消',
			'common.pullOfflineMessagesFailed' => '拉取離線訊息失敗',
			'common.pullOfflineMessagesAbnormal' => '拉取離線訊息異常',
			'common.logoutRequestFailedPleaseCheckNetwork' => '登出請求失敗，請檢查網路連接',
			'common.permissionOnlySupportAndroidAndIos' => 'Permission 只支援 Android 和 iOS',
			'common.retryingSend' => '正在重試傳送...',
			'common.quickReplyOk' => '好',
			'common.quickReplyOkThanks' => '好的，謝謝',
			'common.noDetailedInfo' => '該使用者還沒有設定個人簽名等詳細資訊',
			'common.noNewRegisteredUsers' => '目前沒有新註冊的使用者 請稍後再來檢視',
			'common.newRegisteredUsersTip' => '這裡顯示最近註冊的使用者，你可以主動新增他們為好友',
			'common.notificationFriendRequest' => '好友請求',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} 請求新增你為好友',
			'common.notificationGroupInvite' => '群邀請',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} 邀請你加入群組 ${groupName}',
			'common.youRevokedMessage' => '你撤回了一則訊息',
			'common.otherRevokedMessage' => '對方撤回了一則訊息',
			'common.networkFailureTryAgain' => '網路故障，請重試！',
			'common.networkNotAvailable' => '目前網路不可用。',
			'common.pleaseCheckNetworkConnection' => '請檢查你的網路連接。',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => '暫無收藏內容，快去收藏一些有趣的訊息吧',
			'common.fontPreviewText' => '這是正文內容，你可以在這裡看到不同字體大小的顯示效果。',
			'common.smaller' => '縮小',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => '目前：${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => '效期至: ${time}',
			'common.groupAlbumCreateFailed' => '建立失敗，請稍後重試',
			'common.groupAlbumDeleteTitle' => '刪除群相簿',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => '確定刪除相簿「${name}」嗎？',
			'common.groupAlbumDeleted' => '相簿已刪除',
			'common.groupAlbumDeleteFailed' => '刪除失敗，請稍後重試',
			'common.groupAlbumRenameFailed' => '更新失敗，請稍後重試',
			'common.groupAlbumUploadTooltip' => '上傳圖片',
			'common.groupAlbumDeleteTooltip' => '刪除相簿',
			'common.groupAlbumNoAlbum' => '暫無群相簿',
			'common.groupAlbumPhotoReadFailed' => '圖片讀取失敗，請重試',
			'common.groupAlbumPhotoUploaded' => '圖片上傳成功',
			'common.groupAlbumPhotoUploadFailed' => '圖片上傳失敗，請稍後重試',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => '重試上傳 ${count} 張失敗圖片',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '已上傳${success}張，${fail}張失敗',
			'common.groupAlbumCreateTooltip' => '新建相簿',
			'common.groupAlbumPhotoBatchDeleteTitle' => '批次刪除圖片',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => '確定刪除選中的 ${count} 張圖片嗎？',
			'common.groupAlbumPhotoDeleteFailed' => '刪除失敗，請稍後重試',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => '已刪除${count}張圖片',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => '已刪除${success}張，${fail}張刪除失敗',
			'common.groupAlbumPhotoDeleteTitle' => '刪除圖片',
			'common.groupAlbumPhotoDeleteConfirm' => '確定刪除這張圖片嗎？',
			'common.groupAlbumPhotoDeleted' => '圖片已刪除',
			'common.groupAlbumPhotoBatchDeleteTooltip' => '批次刪除',
			'common.groupAlbumPhotoExitSelection' => '退出選擇',
			'common.groupAlbumPhotoOpenFailed' => '無法開啟圖片連結',
			'common.groupAlbumPhotoNotFound' => '圖片不存在或已刪除',
			'common.groupAlbumPhotoOpenExternal' => '應用程式內開啟',
			'common.groupAlbumPhotoCoverUpdated' => '已設為相簿封面',
			'common.groupAlbumPhotoCoverFailed' => '設定封面失敗，請稍後重試',
			'common.groupAlbumPhotoNext' => '下一張',
			'common.groupAlbumPhotoResolution' => '解析度',
			'common.groupAlbumPhotoUploader' => '上傳者',
			'common.sectionDisplay' => '顯示',
			'common.sectionTheme' => '主題',
			'common.selectLanguage' => '選擇語言',
			'common.completionSuggestions' => '完善建議：',
			'common.sectionGeneral' => '一般',
			'common.sectionPrivacySecurity' => '隱私與安全',
			'common.sectionHelpAbout' => '幫助與關於',
			'common.msgOnlyVisibleToParties' => '訊息僅收發雙方可讀',
			'common.msgNotEncrypted' => '訊息未加密傳輸',
			'common.unreadCount' => ({required Object count}) => '${count} 則未讀',
			'common.durationMinutes' => ({required Object count}) => '${count}分鐘',
			'common.durationSeconds' => ({required Object count}) => '${count}秒鐘',
			'common.rechargeAmountError' => '請輸入0.01元到10000元之間的金額',
			'common.rechargeSuccess' => '儲值成功',
			'common.rechargeConfirm' => '確認充值',
			'common.transactionHistory2' => '流水記錄',
			'common.noTransactionHistory' => '暫無流水記錄',
			'common.transactionTypeIncome' => '儲值',
			'common.transactionTypeExpense' => '消費',
			'common.sectionLoginCredentials' => '登入憑證',
			'common.channelInvitations' => '頻道邀請',
			'common.acceptInvitationFailed' => '接受邀請失敗',
			'common.rejectInvitationFailed' => '拒絕邀請失敗',
			'common.invitationAccepted' => '已接受邀請',
			'common.invitationRejected' => '已拒絕邀請',
			'common.invitationStatusPending' => '待處理',
			'common.invitationStatusAccepted' => '已同意',
			'common.invitationStatusRejected' => '已拒絕',
			'common.invitationStatusExpired' => '已過期',
			'common.invitationStatusCancelled' => '已撤銷',
			'common.invitationStatusUnknown' => '不明',
			'common.noReceivedInvitations' => '暫無收到的邀請',
			'common.noSentInvitations' => '暫無發出的邀請',
			'common.processingDots' => '處理中...',
			'common.purchaseFailed' => '購買失敗，請稍後重試',
			'common.purchaseSuccess' => '購買成功',
			'common.insufficientBalanceTitle' => '餘額不足',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => '當前餘額 ${currency} ${balance}，需支付 ${currency} ${price}。請先充值後再購買。',
			'common.goRecharge' => '去儲值',
			'common.noOrders' => '暫無訂單',
			'common.orderDetailLoadFailed' => '訂單詳情載入失敗',
			'common.orderNoLabel' => ({required Object no}) => '訂單號: ${no}',
			'common.orderStatusCancelled' => '已撤銷',
			'common.orderStatusUnknown' => '不明',
			'common.fileOpenFailed' => '無法開啟該檔案',
			'common.e2eeLocalBackup' => '本地備份',
			'common.e2eeLocalBackupDesc' => '匯出加密備份檔案到本地或雲端',
			'common.e2eeDeleteKey' => '刪除金鑰',
			'common.e2eeDeleteKeyDesc' => '刪除本地儲存的金鑰（無法恢復）',
			'common.e2eeCurrentKeyInfo' => '當前金鑰資訊',
			'common.e2eeE2EEEnabled' => '端到端加密已啟用',
			'common.e2eeNoKeyDetected' => '未檢測到 E2EE 金鑰',
			'common.e2eeNoKeyDesc' => '你需要先生成金鑰對或從備份中恢復',
			'common.e2eeAboutTitle' => '關於端到端加密',
			'common.e2eeInfoPoint1' => '• 你的訊息在傳送前已加密，伺服器無法檢視內容',
			'common.e2eeInfoPoint2' => '• 更換裝置或刪除金鑰後，舊訊息可能無法解密',
			'common.e2eeInfoPoint3' => '• 請定期備份金鑰以防資料丟失',
			'common.e2eeExportBackup' => '匯出備份',
			'common.e2eeExportBackupDesc' => '生成加密備份檔案',
			'common.e2eeImportBackup' => '匯入備份',
			'common.e2eeImportBackupDesc' => '從備份檔案恢復金鑰',
			'common.e2eeGenerateKeyConfirm' => '確定要生成新的 E2EE 金鑰對嗎？',
			'common.e2eeWarnOldMessagesLost' => '• 舊訊息將無法解密',
			'common.e2eeWarnNeedNewBackup' => '• 需要重新生成備份檔案',
			'common.e2eeConfirmGenerate' => '確認生成',
			'common.aiPlaintextConfirmTitle' => '與 AI 助手的明文會話',
			'common.aiPlaintextConfirmBody' => '本會話訊息和附件不是端到端加密，伺服器可以看到內容。',
			'common.aiPlaintextConfirmNote' => '確認後本裝置將記住本次確認；對方身分或金鑰變更後會再次詢問。',
			'common.aiPlaintextConfirmOk' => '已知曉，繼續傳送',
			'common.aiPlaintextConfirmCancel' => '取消',
			'common.e2eeDeleteKeyConfirm' => '確定要刪除當前金鑰嗎？',
			'common.e2eeWarnCannotRestore' => '• 刪除後無法恢復',
			'common.e2eeWarnAllMsgsLost' => '• 所有 E2EE 訊息將無法解密',
			'common.e2eeConfirmDelete' => '確認刪除',
			'common.e2eeKeyGeneratedSuccess' => '金鑰生成成功',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => '裝置 ID: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => '金鑰 ID: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => '建立時間: ${time}',
			'common.e2eeImportantNote' => '重要提醒',
			'common.e2eeWarnOldMayNotDecrypt' => '• 舊訊息可能無法解密',
			'common.e2eeSuggestBackupNow' => '• 建議立即匯出備份',
			'common.e2eeGoBackup' => '去備份',
			'common.e2eeKeyGenerateFailed' => '金鑰生成失敗，請重試',
			'common.e2eeKeyDeleted' => '金鑰已刪除',
			'common.e2eeDeleteFailed' => '刪除失敗，請重試',
			'common.webFeatureNotification' => '桌面版通知',
			'common.webFeatureNotificationDesc' => '即使不在頁面也能收到新訊息提醒',
			'common.webQRConfirmOnPhone' => '請在手機上確認登入',
			'common.webQRLoginFailed' => '登入失敗',
			'common.webQRLoginSuccess' => '登入成功',
			'common.webQRExpiresIn' => ({required Object seconds}) => '${seconds} 秒後過期',
			'common.webQRStatusFailed' => '登入失敗，請重試',
			'common.webQRStatusSuccess' => '正在跳轉...',
			'common.webLoginEmptyError' => '請輸入帳號和密碼',
			'common.webQRGenerateFailed' => '生成二維碼失敗',
			'common.webQRTokenInvalid' => '登入令牌無效',
			'common.e2eeErrNoRecipientKey' => '無法獲取對方裝置金鑰，訊息未傳送',
			'common.e2eeErrPeerNotOnboarded' => '對方還沒有在任何裝置上登入過，暫時無法加密傳送；請等對方登入後再試',
			'common.e2eeDecryptFailed' => '訊息無法解密',
			'common.e2eeDecryptFailedReasons' => '此訊息無法解密，可能原因是：',
			'common.e2eeDecryptReasonOtherDevice' => '• 你在其他裝置上登入',
			'common.e2eeDecryptReasonKeyExpired' => '• 裝置金鑰已過期',
			'common.e2eeDecryptReasonDataCorrupt' => '• 應用資料損壞',
			'common.e2eeDecryptChooseSolution' => '請選擇解決方案：',
			'common.e2eeDecryptRecreateHint' => '提示：重建後，對方需重新取得你的新密鑰；重建期間未送達的加密訊息可能不會自動重發。歷史訊息不受影響。',
			'common.e2eePeerKeyChanged' => '對方的安全碼已變更（可能因對方重新安裝應用程式或更換裝置）。若你重視安全，請透過其他管道與對方核實身分。',
			'common.e2eeDecryptActionRecreateKey' => '重新建立金鑰（推薦）',
			'common.e2eeDecryptActionRelogin' => '重新登入',
			'common.e2eeDecryptActionRemindLater' => '稍後提醒我',
			'common.e2eeBackupExportTitle' => '匯出 E2EE 備份',
			'common.e2eeBackupPwdCantRecover' => '• 備份密碼無法找回，請務必牢記！',
			'common.e2eeBackupStoreMultipleNote' => '• 建議將備份檔案儲存到多個安全位置（郵件、雲盤、隨身碟）',
			'common.e2eeBackupPwdLabel' => '備份密碼 *',
			'common.e2eeBackupPwdHint' => '至少 12 位，包含大小寫字母、數字和特殊符號',
			'common.e2eeBackupConfirmPwdLabel' => '確認密碼 *',
			'common.e2eeBackupConfirmPwdHint' => '再次輸入密碼',
			'common.e2eeBackupNoteLabel' => '備註（可選）',
			'common.e2eeBackupNoteHint' => '例如：主手機備份 - 2026年1月',
			'common.e2eeBackupPwdStrengthLabel' => '密碼強度',
			'common.e2eeBackupPwdWeak' => '弱 - 建議增加複雜度',
			'common.e2eeBackupPwdMedium' => '中等 - 建議增加長度或複雜度',
			'common.e2eeBackupPwdStrong' => '強 - 可以使用',
			'common.e2eeBackupPwdVeryStrong' => '非常強 - 安全',
			'common.e2eeBackupGenerateBtn' => '生成備份檔案',
			'common.e2eeBackupFileGenerated' => '備份檔案已生成！',
			'common.e2eeBackupShareBtn' => '透過郵件/雲盤分享',
			'common.e2eeBackupShareContent' => '這是我的 Imboy E2EE 金鑰備份檔案，請妥善保管，切勿洩露給他人。',
			'common.e2eeBackupErrPwdMismatch' => '兩次輸入的密碼不一致',
			'common.e2eeBackupErrNoKeyData' => '無法獲取金鑰資料',
			'common.e2eeBackupErrExportFailed' => '匯出失敗，請重試',
			'common.e2eeBackupErrShareFailed' => '分享失敗，請重試',
			'common.e2eeBackupExportSuccessTitle' => '備份匯出成功',
			'common.e2eeBackupExportSuccessBody' => '你的 E2EE 金鑰備份已成功生成。',
			'common.e2eeBackupImportantNoteColon' => '重要提醒：',
			'common.e2eeBackupKeepSafe' => '• 請妥善保管備份檔案和密碼',
			'common.e2eeBackupStoreMultipleLoc' => '• 建議將檔案儲存到多個安全位置',
			'common.e2eeBackupPwdCantRecoverNote' => '• 密碼無法找回，請務必牢記',
			'common.e2eeBackupImportTitle' => '匯入 E2EE 備份',
			'common.e2eeBackupImportGuide' => '匯入說明',
			'common.e2eeBackupImportReplaceKey' => '• 匯入後，當前的 E2EE 金鑰將被替換',
			'common.e2eeBackupImportTrustedSource' => '• 請確保備份檔案來自可信任的來源',
			'common.e2eeBackupSelectFile' => '選擇備份檔案',
			'common.e2eeBackupSelectFileHint' => '點選選擇備份檔案 (.enc)',
			'common.e2eeBackupInfoTitle' => '備份資訊',
			'common.e2eeBackupVersionLabel' => '版本號',
			'common.e2eeBackupAlgorithmLabel' => '演算法',
			'common.e2eeBackupFileSizeLabel' => '檔案大小',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} 位元組',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => '檔案：${name}',
			'common.e2eeBackupFileValid' => '✓ 檔案格式有效',
			'common.e2eeBackupImportPwdHint' => '請輸入備份時設定的密碼',
			'common.e2eeBackupImportBtn' => '匯入金鑰',
			'common.e2eeBackupErrSelectFile' => '選擇檔案失敗，請重試',
			'common.e2eeBackupErrValidateFailed' => '檔案驗證失敗，請檢查檔案格式',
			'common.e2eeBackupErrImportFailed' => '匯入失敗，請檢查密碼是否正確',
			'common.e2eeBackupImportSuccessTitle' => '匯入成功',
			'common.e2eeBackupImportSuccessBody' => 'E2EE 金鑰已成功恢復！',
			'common.e2eeBackupImportSuccessNote' => '注意：只有備份中包含且成功寫入的群聊工作階段可用於讀取對應歷史；單聊歷史無法恢復，因為單聊金鑰不跨裝置備份',
			'common.e2eeBackupHistoryGrantTitle' => '恢復歷史群組金鑰',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => '此操作將授權本裝置恢復 ${count} 個群組金鑰，並只依各自的入群世代與訊息序號範圍解密歷史。身分金鑰已單獨恢復；取消不會恢復這些群組金鑰。',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => '歷史群組金鑰：已授權恢復 ${restored} 個，已省略 ${omitted} 個',
			'common.e2eeBackupErrAccountMismatch' => '備份屬於其他帳號，已拒絕恢復',
			'common.e2eeBackupErrStaleBackup' => '該備份早於本機最近一次成功恢復（疑似舊版本重放），已拒絕',
			'common.e2eeBackupRestorePartialTitle' => '部分完成',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'E2EE 金鑰已恢復；群金鑰寫入中斷（已寫入 ${written}/${total} 條）。請重新匯入同一備份以補完剩餘部分（重複寫入安全）',
			'common.e2eeBackupSafetyNumberChangedNote' => '本機身份金鑰已更換，與聯絡人的安全碼將發生變化，請重新核驗',
			'common.e2eeBackupCreatedAtRow' => '建立時間',
			'common.e2eeBackupCloudUploadBtn' => '備份到雲端',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => '已備份到雲端（版本 ${version}）',
			'common.e2eeBackupErrCloudUploadFailed' => '雲端備份失敗，請重試',
			'common.e2eeBackupCloudRestoreTitle' => '從雲端備份恢復',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => '偵測到雲端備份（版本 ${version}）',
			'common.e2eeBackupCloudRestoreBtn' => '從雲端恢復',
			'common.e2eeBackupCloudRestoreConfirmNote' => '恢復後將覆蓋本裝置目前的 E2EE 金鑰',
			'common.e2eeBackupCloudPwdHint' => '請輸入備份口令',
			'common.e2eeBackupErrNoCloudBackup' => '雲端暫無備份',
			'common.e2eeBackupErrCloudPwd' => '口令錯誤或備份損壞',
			'common.e2eeBackupErrCloudRestoreFailed' => '雲端恢復失敗，請重試',
			'common.e2eeBackupUrlImportTitle' => '或從連結匯入',
			'common.e2eeBackupUrlImportHint' => '貼上備份檔所在連結（僅支援 HTTPS），下載後自動校驗',
			'common.e2eeBackupUrlFieldLabel' => '備份檔連結',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => '下載並校驗',
			'common.e2eeBackupUrlDownloading' => '下載中…',
			'common.e2eeBackupErrUrlInvalid' => '連結無效，僅支援 HTTPS',
			'common.e2eeBackupErrUrlDownload' => '下載失敗，請檢查連結與網路',
			'common.e2eeBackupErrUrlTimeout' => '下載逾時，請重試',
			'common.e2eeBackupErrUrlTls' => '安全連線失敗，無法驗證伺服器憑證',
			'common.e2eeBackupErrUrlHttp' => '伺服器回傳錯誤',
			'common.e2eeBackupErrUrlEmpty' => '伺服器回傳的內容為空',
			'common.e2eeBackupErrUrlTooLarge' => '檔案過大（超過 10MB 上限）',
			'common.passwordEncryptFailed' => '密碼加密失敗',
			'common.initConfigTimeout' => '配置獲取超時：請檢查網路連線或服務端狀態',
			'common.initConfigNetworkError' => ({required Object code}) => '網路故障或服務故障 (HTTP ${code})',
			'common.initConfigProtocolError' => '服務故障協議有誤',
			'common.initConfigFetchFailed' => '配置獲取失敗，請檢查網路連線',
			'common.initConfigDecryptFailed' => '配置解密失敗：應用與服務端安全密鑰不一致，請更新應用版本或聯繫管理員',
			'common.saveFailedRetry' => '儲存失敗，請重試',
			'common.downloadFileNotFound' => '下載檔案不存在，請重試',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => '檔案校驗失敗，正在重新下載 (${retry}/${max})',
			'common.downloadHashFailed' => '檔案多次校驗失敗，請檢查網路後重試',
			'common.buttonBackHome' => '返回首頁',
			'common.featureNotEnabled' => '當前功能未啟用',
			_ => null,
		} ?? switch (path) {
			'common.featureDisabledName' => ({required Object name}) => '${name} 功能未啟用，暫時無法訪問',
			'common.imageLoadFailed' => '載入失敗',
			'common.loadFailedWithError' => ({required Object error}) => '載入失敗: ${error}',
			'common.webAudioNotSupported' => 'Web 平臺暫不支援語音訊息播放',
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => '金鑰建立失敗: ${error}',
			'common.redPacket' => '紅包',
			'common.transfer' => '轉賬',
			'common.withdraw' => '提現',
			'common.redPacketSend' => '發紅包',
			'common.redPacketDetail' => '紅包詳情',
			'common.transferSend' => '發起轉賬',
			'common.greetingDefault' => '恭喜發財，大吉大利',
			'common.transferAmountYuan' => ({required Object amount}) => '轉賬金額：${amount} 元',
			'common.insufficientBalance' => '餘額不足',
			'common.withdrawSuccess' => '提現成功',
			'common.withdrawConfirm' => '確認提現',
			'common.withdrawFeeNotice' => '手續費與到帳時間以實際結算為準',
			'common.withdrawAmountError' => '請輸入不低於0.01元的金額',
			'common.withdrawAccountEmpty' => '請輸入提現帳號',
			'common.withdrawMethod' => '提現方式',
			'common.withdrawAmountLabel' => '提現金額',
			'common.withdrawAlipay' => '支付寶',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => '錢包餘額 ￥${balance}',
			'common.withdrawAccountHintAlipay' => '提現帳號（郵箱或手機號）',
			'common.withdrawAccountHintWechat' => '提現帳號（微信號）',
			'common.withdrawAlipayFormatError' => '請輸入正確的支付寶郵箱或手機號',
			'common.withdrawWechatFormatError' => '請輸入正確的微信號（6-20位，字母開頭）',
			'common.withdrawConfirmAmount' => ({required Object amount}) => '提現金額：￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => '提現方式：${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => '提現帳號：${account}',
			'common.showPassword' => '顯示密碼',
			'common.hidePassword' => '隱藏密碼',
			'common.turnOnFlashlight' => '打開手電筒',
			'common.turnOffFlashlight' => '關閉手電筒',
			'common.pauseScan' => '暫停掃描',
			'common.resumeScan' => '繼續掃描',
			'common.enterFullscreen' => '進入全螢幕',
			'common.exitFullscreen' => '退出全螢幕',
			'common.developer' => '開發者',
			'common.fontSizeOptionSmall' => '小字',
			'common.fontSizeOptionNormal' => '標準',
			'common.fontSizeOptionMedium' => '中字',
			'common.fontSizeOptionLarge' => '大字',
			'common.fontSizeOptionExtraLarge' => '特大字',
			'common.fontSizeOptionHuge' => '超大字',
			'common.searchFailedRetry' => '搜尋失敗，請重試',
			'common.searchDisabledTitle' => '訊息搜尋未啟用',
			'common.searchDisabledByEncryption' => '已開啟端對端加密，伺服器無法讀取訊息內容，因此不提供全文搜尋',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => '影片格式暫不支援，無法找到對應影片',
			'common.amountMustPositive' => '金額必須大於 0',
			'common.answer' => '接聽',
			'common.collapse' => '收合',
			'common.complianceKeyChangedActionConfirm' => '確認輪替',
			'common.complianceKeyChangedActionKeep' => '暫不確認',
			'common.complianceKeyChangedBody' => '伺服器下發的合規稽核公開金鑰與本地固定值不一致。若這是管理員有意進行的金鑰輪替，請點擊「確認輪替」；否則請勿繼續傳送加密訊息，並請聯絡管理員查明。',
			'common.complianceKeyChangedTitle' => '合規稽核金鑰已變更',
			'common.declineCall' => '拒接',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => '恢復金鑰已複製，${seconds} 秒後將自動清除剪貼簿，請盡快儲存',
			'common.e2eeErrAttachmentSeal' => '加密附件封裝失敗，檔案未上傳；請稍後重試',
			'common.e2eeErrForwardPlaintextTarget' => '目標會話不是端對端加密，無法轉發加密附件',
			'common.e2eeErrForwardUndecryptable' => '原加密附件無法在本機解密，轉發失敗',
			'common.e2eeRetryFailedMessages' => '重試解密失敗的訊息',
			'common.e2eeRetryFailedDone' => ({required Object count}) => '已重試 ${count} 條解密失敗的訊息',
			'common.e2eeRetryFailedNone' => '沒有需要重試的解密失敗訊息',
			'common.e2eeModeStandard' => '標準模式',
			'common.e2eeModeCompliance' => '合規加密',
			'common.e2eeModeStrict' => '端對端加密',
			'common.e2eeRecoveryKeySaveNote' => '請立即儲存這串恢復金鑰（截圖或存入密碼管理員）。忘記密碼時，它是解密備份的唯一憑據；一旦遺失，備份將永久無法還原。',
			'common.e2eeRecoveryKeyTitle' => '恢復金鑰',
			'common.e2eeUseRecoveryKey' => '產生恢復金鑰（忘記密碼時的備用憑據）',
			'common.enterAmount' => '請輸入金額',
			'common.expandFull' => '展開',
			'common.hoursAgo' => '小時前',
			'common.justNow' => '剛剛',
			'common.me' => '本人',
			'common.minimize' => '縮到最小',
			'common.minutesAgo' => '分鐘前',
			'common.momentsHasFailedUploads' => '有媒體上傳失敗，請重試或移除後再發布',
			'common.noHistory' => '暫無歷史紀錄',
			'common.noNewRegisteredUsersTitle' => '暫無新註冊使用者',
			'common.payReceiveSuccess' => '已成功收款！',
			'common.purchaseConfirming' => '付款確認中，請稍後查看訂單狀態',
			'common.reconnecting' => '網路不穩，正在重新連線…',
			'common.redPacketAmountTooSmall' => '總金額至少為份數 × 0.01 元',
			'common.redPacketBrand' => 'IMBoy 紅包',
			'common.redPacketCount' => '紅包數量',
			'common.redPacketCountEmpty' => '請輸入紅包數量',
			'common.redPacketCountMin' => '紅包數量至少須為 1',
			'common.redPacketCountUnit' => '份',
			'common.redPacketCurrentLucky' => '目前為：拼手氣紅包',
			'common.redPacketCurrentNormal' => '目前為：普通紅包',
			'common.redPacketDialogSubtitle' => '大吉大利，恭喜發財',
			'common.redPacketDialogTitle' => '送你一個紅包',
			'common.redPacketFetchError' => '取得紅包詳情時發生異常',
			'common.redPacketFetchFailed' => '取得紅包詳情失敗',
			'common.redPacketGreetingLabel' => '留言 / 祝福語',
			'common.redPacketNotFound' => '紅包不存在或已被刪除',
			'common.redPacketReceiverLabel' => ({required Object uid}) => '使用者：${uid}',
			'common.redPacketSingleAmount' => '單個金額',
			'common.redPacketStuffLucky' => '塞錢發紅包',
			'common.redPacketStuffNormal' => '放入錢包傳送',
			'common.redPacketSwitchToLucky' => '改為拼手氣紅包',
			'common.redPacketSwitchToNormal' => '改為普通紅包',
			'common.redPacketTotalAmount' => '總金額',
			'common.redPacketView' => '查看紅包',
			'common.switchCamera' => '切換鏡頭',
			'common.timeDaysShort' => ({required Object count}) => '${count}d',
			'common.timeHoursShort' => ({required Object count}) => '${count}h',
			'common.timeMinutesShort' => ({required Object count}) => '${count}m',
			'common.timeNowShort' => 'now',
			'common.transferAccepted' => '已收款',
			'common.transferAmountLabel' => '轉帳金額',
			'common.transferConfirm' => '確認轉帳',
			'common.transferDefaultRemark' => '轉帳給好友',
			'common.transferMinAmountError' => '轉帳最低金額為 0.01 元',
			'common.transferPending' => '等待對方確認',
			'common.transferReceiving' => '收款中...',
			'common.transferRefunded' => '已退還',
			'common.transferRemarkLabel' => '轉帳備註',
			'common.transferTapToReceive' => '點擊收款',
			'common.uploadPartialFailed' => ({required Object count}) => '${count} 項上傳失敗',
			'common.voiceSttConverting' => '正在辨識中...',
			'common.voiceSttNotConfigured' => '轉文字功能尚未設定',
			'common.voiceSttPreviewTitle' => '語音轉文字預覽',
			'common.retry' => '重試',
			'common.retrying' => '重試中…',
			'common.denylistResultUnknown' => '操作結果未知，請先核對黑名單。',
			'common.denylistLocalNotSynced' => '伺服器已處理，本機狀態尚未同步。',
			'common.friendConfirmResultUnknown' => '好友確認結果未知，請先核對好友關係。',
			'common.legacyUploadRecoveryTitle' => '附件需要恢復',
			'common.legacyUploadRecoveryBody' => '原上傳紀錄會保留。請先檢查聊天紀錄，確認原訊息未傳送後，再選擇檔案作為新訊息傳送。',
			'common.legacyUploadSelectOriginal' => '選擇檔案並傳送新訊息',
			'common.legacyUploadOutboxCheck' => '訊息可能已進入傳送佇列，請先檢查聊天紀錄，避免重複傳送。',
			'common.legacyUploadRecoveryMismatch' => '所選檔案與原檔案不一致或暫時無法恢復。',
			'common.legacyUploadRecoveryContinues' => '附件已恢復，正在繼續處理原訊息。',
			'common.legacyUploadReturnToOriginalPage' => '原上傳未完成，請返回原頁面重新選擇檔案並提交；原紀錄已保留。',
			'common.f2fLocationRequired' => '請開啟定位權限與定位服務，和身邊朋友一起重試',
			'common.f2fMemberHint' => '點選朋友頭像查看資料並加入好友',
			'common.pleaseSelectLocation' => '請選擇位置',
			'common.myLocation' => '我的位置',
			'common.searchConversations' => '對話',
			'common.webpageLoadProblem' => '網頁內容載入遇到問題，請重試。',
			'common.webReadOnlySettingsHint' => 'Web 端僅供檢視，請在 App 中修改。',
			'common.legacyUploadCheckLocal' => '檢查本機傳送狀態',
			'common.textTooLarge' => '文字超過64 KiB，請修改後重試',
			'common.e2eeBackupDeviceKeySyncPending' => '提示：裝置身分同步暫未完成，本裝置可能暫時無法解密新訊息；重新登入後將自動完成同步',
			'common.e2eeBackupSetupBlockedToast' => '請先完成金鑰備份設定',
			'common.e2eeBackupSetupBody' => '設定復原密語並上傳雲端備份後，換機或重灌才能找回加密聊天歷史；沒有備份，歷史訊息在新裝置上將無法解密。',
			'common.e2eeBackupSetupBusyHint' => '正在本機加密並上傳到雲端，請稍候；網路不佳時可以點下方「稍後再說」先跳過',
			'common.e2eeBackupSetupLater' => '稍後再說（下次啟動仍會提醒）',
			'common.e2eeBackupSetupLaterConfirmBody' => '暫不設定的話，換裝置或重灌後這些加密聊天記錄將無法解密，也無法找回。下次啟動仍會提醒你。',
			'common.e2eeBackupSetupLaterConfirmLeave' => '暫不設定',
			'common.e2eeBackupSetupLaterConfirmStay' => '繼續設定',
			'common.e2eeBackupSetupLaterConfirmTitle' => '暫不設定備份？',
			'common.e2eeBackupSetupPostponedToast' => '已稍後，下次啟動會再次提醒',
			'common.e2eeBackupSetupPwdHint' => '自選復原密語，或點選下方產生隨機復原金鑰',
			'common.e2eeBackupSetupPwdTooShort' => '密語至少 8 位',
			'common.e2eeBackupSetupSavedNote' => '復原密語已存入本機安全儲存；今後金鑰變化時會自動用它重新上傳備份，無需再次輸入。',
			'common.e2eeBackupSetupSubmit' => '完成並上傳雲端備份',
			'common.e2eeBackupSetupTimeoutToast' => '上傳逾時，請檢查網路後重試，或稍後再設定',
			'common.e2eeBackupSetupTitle' => '保護你的加密歷史',
			'common.e2eeBackupSetupUploading' => '正在上傳…',
			'common.e2eeBackupSetupWeakHint' => '密語偏短，建議 12 位以上，或點選下方「產生復原金鑰」改用隨機金鑰',
			'common.attachmentRecoveryUnavailable' => '無法恢復原附件，原任務已保留。',
			'common.attachmentRecoveryContinue' => '恢復所選附件',
			'common.attachmentRecoveryCheckSubmission' => '提交結果待確認，請返回原頁面核對。',
			'common.attachmentRecoveryReselect' => '請返回原頁面重新選擇檔案，發起新上傳。',
			'complaint.complaint' => '投訴',
			'complaint.e2eeConsentTitle' => '提交加密訊息證據',
			'complaint.e2eeConsentBody' => '該訊息為端對端加密訊息，伺服器無法查看其內容。提交內容摘錄會將你選擇的訊息明文隨工單披露給審核員用於核實舉報。是否同意提交？',
			'complaint.e2eeConsentSubmit' => '同意並提交證據',
			'complaint.e2eeConsentDecline' => '僅舉報（不提交內容）',
			'complaintReason.spam' => '垃圾資訊',
			'complaintReason.harassment' => '騷擾',
			'complaintReason.inappropriate' => '不當內容',
			'complaintReason.other' => '其他原因',
			'contact.blocked' => '已封鎖',
			'contact.applyChanges' => '請重新啟動應用以套用變更',
			'contact.inputNewTag' => '輸入新標籤...',
			'contact.denylist' => '黑名單',
			'contact.denylistEmpty' => '黑名單為空',
			'contact.favoriteGroupTagsEtc' => '收藏人名、群組名、標籤等',
			'contact.newFriend' => '新朋友',
			'contact.recommendToFriend' => '把他推薦給好友',
			'contact.remark' => '備註',
			'contact.remarksTags' => '備註和標籤',
			'contact.selectAGroup' => '選擇一個群組',
			'contact.selectFriends' => '選擇好友',
			'contact.tags' => '標籤',
			'contact.suggestedTags' => '建議標籤',
			'contact.pleaseEnterRemark' => '請輸入備註名',
			'contact.enterRemark' => '請輸入備註名',
			'contact.pleaseEnterTags' => '請輸入標籤',
			'contact.momentsVisibilityFriends' => '僅好友',
			'contact.tagLengthExceeded' => ({required Object param}) => '標籤長度不能超過 ${param} 個字元',
			'contact.maxTagsExceeded' => ({required Object param}) => '最多只能新增 ${param} 個標籤',
			'contact.selectedTags' => ({required Object param, required Object max}) => '已選標籤 (${param}/${max})',
			'contact.friendRequestSent' => '已傳送',
			'contact.channelMaxTagsCount' => '最多可新增 8 個標籤',
			'contact.tagInputHint' => '輸入標籤...',
			'customerService.actionDraftWarning' => '目前有未傳送草稿；確認此操作不會傳送草稿。',
			'customerService.actionSendingWarning' => '訊息正在傳送；請等待終態並核對後確認。',
			'customerService.actionUnconfirmedWarning' => '仍有訊息尚未確認；請先核對結果，目前不能提交對話操作。',
			'customerService.actionUploadingWarning' => '附件正在上傳；請等待終態並核對後確認。',
			'customerService.activeEmptyHint' => '從待接列表接單後，對話會顯示在這裡',
			'customerService.activeEmptyTitle' => '暫無處理中對話',
			'customerService.attachAction' => '附件',
			'customerService.attachBinaryNoPreview' => '二進位內容，暫不支援預覽',
			'customerService.attachCancel' => '停止後續上傳步驟',
			'customerService.attachCancelled' => '附件在上傳開始前已取消',
			'customerService.attachConfirming' => '正在確認已上傳檔案',
			'customerService.attachPreparing' => '正在準備附件',
			'customerService.attachPresigning' => '正在申請上傳權限',
			'customerService.attachPreviewTitle' => '附件預覽（企業安全通道）',
			'customerService.attachPreviewTruncated' => '只顯示部分文字；儲存檔案仍包含完整內容。',
			'customerService.attachRetry' => '重試附件上傳',
			'customerService.attachSave' => '儲存檔案',
			'customerService.attachSaveFailed' => '儲存失敗，可以重試。',
			'customerService.attachSaved' => '檔案已儲存',
			'customerService.attachStatusUnavailable' => ({required Object size}) => '暫不可用 · ${size}',
			'customerService.attachTooLarge' => '附件須非空且不超過 25 MiB。',
			'customerService.attachUnknown' => '上傳結果尚未完整確認，未自動重試或傳送訊息。',
			'customerService.attachUnnamedFile' => '附件',
			'customerService.attachUnsupportedType' => '暫不支援該檔案類型，請更換檔案',
			'customerService.attachUploadFailed' => '附件上傳失敗，請重試',
			'customerService.attachUploadStopped' => '附件上傳未完成，已停止後續操作。請核對權限和對話狀態後重新選擇檔案。',
			'customerService.attachUploaded' => '附件已上傳',
			'customerService.attachUploadedNotSent' => '附件已上傳，但訊息傳送結果尚未確認。請核對傳送結果，不要重新上傳。',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => '正在上傳位元組：${sent} / ${total}',
			'customerService.channelUnavailable' => '訊息通道暫不可用，等待伺服器補齊對話綁定',
			'customerService.claimAction' => '接單',
			'customerService.claimConflict' => '該對話已被其他坐席接單或狀態已變化，已為你重新整理最新佇列',
			'customerService.claimFailed' => '接單失敗，請稍後重試',
			'customerService.claimForbidden' => '坐席已被暫停，暫不能接單',
			'customerService.claimOffboardingRequired' => '目前處於離職交接，暫時不能接單',
			'customerService.claimSuccess' => '接單成功',
			'customerService.closeAction' => '關閉對話',
			'customerService.closeBody' => '關閉後客戶將進入評分環節，對話進入唯讀。',
			'customerService.closeConflict' => '對話狀態已變化，請重新整理並核對後重新確認。',
			'customerService.closeFailed' => '關閉失敗，請稍後重試',
			'customerService.closeReasonLabel' => '關閉原因（可選）',
			'customerService.closeReasonTooLong' => ({required Object max}) => '關閉原因不能超過 ${max} 字',
			'customerService.closeSuccess' => '對話已關閉',
			'customerService.closeTitle' => '確認關閉對話',
			'customerService.closedEmptyHint' => '已關閉的對話會歸檔顯示在這裡',
			'customerService.closedEmptyTitle' => '暫無已關閉對話',
			'customerService.closedReadonly' => '對話已關閉，內容僅供檢視',
			'customerService.countUnavailable' => '--',
			'customerService.entrySubtitle' => '接單並處理排隊中的客戶對話',
			'customerService.entryTitle' => '客服工作台',
			'customerService.inputHint' => '輸入回覆內容…',
			'customerService.loadFailedTitle' => '載入失敗',
			'customerService.loadMoreFailed' => '載入更多失敗，上滑重試',
			'customerService.loadingMore' => '正在載入更多…',
			'customerService.newMessagesJump' => '有新訊息 · 檢視最新',
			'customerService.noMore' => '沒有更多了',
			'customerService.noSeatHint' => '你還沒有啟用中的客服坐席席位，請聯絡企業管理員開通',
			'customerService.noSeatTitle' => '暫無可用坐席席位',
			'customerService.offboardingRequired' => '目前處於離職交接，對話經辦權已移交，此對話已唯讀',
			'customerService.offlineHint' => '網路不可用，請檢查網路後重試',
			'customerService.orgSelectorLabel' => '企業',
			'customerService.presenceAwayAction' => '設為離開',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 對話',
			'customerService.presenceMenuLabel' => '坐席狀態',
			'customerService.presenceResumeAction' => '恢復自動',
			'customerService.presenceStatusAway' => '離開',
			'customerService.presenceStatusBusy' => '忙碌',
			'customerService.presenceStatusOffline' => '離線',
			'customerService.presenceStatusOnline' => '線上',
			'customerService.presenceUnavailable' => '狀態不可用',
			'customerService.queuedEmptyHint' => '下拉重新整理，新對話會出現在這裡',
			'customerService.queuedEmptyTitle' => '暫無待接對話',
			'customerService.ratedReadonly' => '對話已評分結束，內容僅供檢視',
			'customerService.ratedTitle' => '客戶已完成評分',
			'customerService.ratingScoreLabel' => ({required Object score}) => '客戶評分：${score} 星',
			'customerService.ratingTimeLabel' => ({required Object time}) => '評分時間：${time}',
			'customerService.ratingUnknownTitle' => '評價狀態未知',
			'customerService.readOnlySuspended' => '坐席已被暫停（suspend），訊息通道已切換為唯讀，背景收發已停止',
			'customerService.seatAtCapacity' => '席位並發已滿（處理中對話達上限），請先關閉處理中的對話或聯絡管理員調整容量',
			'customerService.seatDisabledNotice' => '席位已停用',
			'customerService.seatLabel' => '坐席',
			'customerService.seatSuspendedNotice' => '坐席已被暫停，佇列僅可檢視',
			'customerService.sendConflict' => '對話狀態已變化，已為你重新整理最新狀態',
			'customerService.sendFailed' => '傳送失敗，請稍後重試',
			'customerService.sessionTitle' => '客服對話',
			'customerService.sourceLabel' => '來源',
			'customerService.sourceWidget' => '網頁',
			'customerService.tabActive' => '處理中',
			'customerService.tabClosed' => '已關閉',
			'customerService.tabQueued' => '待接',
			'customerService.targetAvailable' => '可轉接',
			'customerService.targetBusy' => '忙碌',
			'customerService.title' => '客服工作台',
			'customerService.transferAction' => '轉接',
			'customerService.transferConfirmBody' => ({required Object name}) => '將目前對話轉交給 ${name}？轉接後你將不再經辦此對話。',
			'customerService.transferConfirmTitle' => '確認轉接',
			'customerService.transferConflict' => '對話狀態已變化，請重新整理並核對後重新確認。',
			'customerService.transferEmpty' => '暫無可轉接的同企業客服坐席',
			'customerService.transferFailed' => '轉接失敗，請稍後重試',
			'customerService.transferSuccess' => '轉接成功',
			'customerService.transferTitle' => '轉接給同企業坐席',
			'customerService.transferredAway' => '對話已轉交給其他坐席，此對話對你唯讀',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '未讀 ${n} 條',
			'customerService.visitorLabel' => '客戶',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d} 天 ${h} 小時',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h} 小時 ${m} 分',
			'customerService.waitingJustNow' => '剛剛',
			'customerService.waitingMinutes' => ({required Object n}) => '${n} 分鐘',
			'customerService.waitingRatingTitle' => '對話已關閉，等待客戶評分',
			'customerService.governance.actionDone' => '操作已生效',
			'customerService.governance.actionFailed' => '操作失敗，請稍後重試',
			'customerService.governance.errorForbidden' => '無治理權限：客服治理僅對企業 owner/admin 開放',
			'customerService.governance.errorLoadFailed' => '載入失敗',
			'customerService.governance.errorNoDefaultWorkspace' => '企業未設定預設工作區，無法確定客服治理作用域',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg}（${code}）',
			'customerService.governance.limitAdjustAction' => '調整額度',
			'customerService.governance.limitAdjustTitle' => '調整席位額度',
			'customerService.governance.limitAtCapacity' => '已達上限',
			'customerService.governance.limitCardTitle' => '席位額度',
			'customerService.governance.limitClearAction' => '清除限制（不限）',
			'customerService.governance.limitInputLabel' => '席位上限（正整數，留空 = 不限）',
			'customerService.governance.limitInvalidInput' => '請輸入正整數',
			'customerService.governance.limitSaved' => '額度已更新',
			'customerService.governance.limitUnlimited' => '不限',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} 席位',
			'customerService.governance.resumeAction' => '啟用坐席',
			'customerService.governance.retry' => '重試',
			'customerService.governance.scopeNote' => '本頁為企業治理面（owner/admin）；伺服器 403 是最終權限裁決。',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 對話',
			'customerService.governance.seatEnabledBadge' => '啟用',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => '坐席 ${identity}',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => '席位額度已滿：已用 ${used}/${limit}，無法新增坐席（seat_limit_exceeded）',
			'customerService.governance.seatLoadMore' => '載入更多',
			'customerService.governance.seatSuspendedBadge' => '已停用',
			'customerService.governance.seatsEmpty' => '暫無坐席席位',
			'customerService.governance.seatsSectionTitle' => '坐席席位',
			'customerService.governance.suspendAction' => '停用坐席',
			'customerService.governance.suspendConfirmBody' => '停用後不能再接新對話；進行中的對話不受影響，可隨時再啟用。',
			'customerService.governance.suspendConfirmTitle' => '停用該坐席？',
			'customerService.governance.title' => '客服治理',
			'discovery.findNearbyPeople' => '搜尋附近的人',
			'discovery.moment' => '動態',
			'discovery.nearbyPeopleExplain' => '附近的使用者可以檢視你的個人資料並給你發送訊息。這可能會幫助你找到新朋友，但也可能會引起過多的關注。你可以隨時停止分享你的個人資料。\n你的電話號碼將會被隱藏。',
			'discovery.peopleNearby' => '附近的朋友',
			'discovery.scanResult' => '掃描結果',
			'discovery.myChannels' => '我的頻道',
			'discovery.otherUsersCanFindMe' => '其他使用者可以通過搜尋找到我',
			'discovery.momentsDenyUidsLabel' => '不給誰看 UID 列表（逗號分隔）',
			'discovery.moments' => '動態',
			'discovery.momentsWriteComment' => '寫評論...',
			'discovery.momentsVisibility' => '可見性',
			'discovery.momentsVisibilityPublic' => '公開',
			'discovery.momentsVisibilityPartial' => '部分可見',
			'discovery.momentsVisibilityExclude' => '不給誰看',
			'discovery.momentsDraftRestored' => '已恢復上次未傳送的草稿',
			'discovery.momentsFeedStale' => '網路異常，顯示的是快取內容',
			'discovery.momentActionLike' => '讚',
			'discovery.momentActionCancelLike' => '取消讚',
			'discovery.momentActionComment' => '評論',
			'discovery.momentActionDelete' => '刪除',
			'discovery.momentActionReport' => '舉報',
			'discovery.momentActionCancel' => '取消動作',
			'discovery.momentLikedBy' => ({required Object names}) => '${names} 讚了',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} 等${count}人讚了',
			'discovery.momentContentPlaceholder' => '這一刻的想法...',
			'discovery.momentShowFull' => '展開全文',
			'discovery.momentCollapse' => '收合',
			'discovery.momentsDraftKeepTitle' => '要保留草稿嗎？',
			'discovery.momentsDraftKeepMessage' => '保留後下次進入可繼續編輯',
			'discovery.momentsDraftDiscard' => '捨棄',
			'discovery.momentsDraftKeep' => '保留草稿',
			'discovery.momentActionMore' => '更多選項',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count} 人按讚',
			'discovery.openChannel' => '開啟頻道',
			'discovery.paidChannelLocked' => '付費頻道內容已鎖定',
			'discovery.webQRScanned' => '已掃描',
			'discovery.momentLocation' => '打卡地點',
			'discovery.momentLocationNone' => '不顯示位置',
			'discovery.momentAtWho' => '提醒誰看',
			'discovery.momentAtReminded' => ({required Object name}) => '提醒了 ${name} 查看',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => '提醒了 ${name} 等${count}人查看',
			'discovery.momentAtCount' => ({required Object count}) => '${count} 人查看',
			'enterpriseAnnouncements.title' => '企業公告',
			'enterpriseAnnouncements.nextPage' => '下一頁',
			'enterpriseApp.title' => '企業應用',
			'enterpriseApp.badgeAppDelegated' => '應用代發',
			'enterpriseApp.badgeHumanDelegated' => '人員經應用',
			'enterpriseApp.badgeSystemSent' => '系統通知',
			'enterpriseApp.originTitle' => '訊息來源',
			'enterpriseApp.originSenderApplication' => '應用代發（Application）',
			'enterpriseApp.originSenderHuman' => '人員代發（Human sender）',
			'enterpriseApp.originSenderSystem' => '系統代發（System）',
			'enterpriseApp.originApplicationId' => ({required Object id}) => '來源應用 ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => '來源系統 ${id}',
			'enterpriseApp.originHosted' => '企業託管（非個人會話）',
			'enterpriseApp.originLabelSender' => '傳送來源',
			'enterpriseApp.originLabelEncryption' => '加密狀態',
			'enterpriseApp.originNonE2ee' => '非端對端加密',
			'enterpriseApp.originE2ee' => '端對端加密（Human 直發）',
			'enterpriseApp.originMismatchTitle' => '來源資訊不一致',
			'enterpriseApp.originMismatchHint' => '此訊息同時帶有企業應用來源與端對端加密載荷；已依非加密的企業來源顯示，不視為 Human 直發的加密訊息。',
			'enterpriseApp.originUnrecognized' => '來源標記無法辨識，已依非加密顯示',
			'enterpriseApp.actionDetails' => '詳情',
			'enterpriseApp.cardLinkBadge' => '連結卡片',
			'enterpriseApp.cardLinkOpen' => '開啟連結',
			'enterpriseApp.cardActionBadge' => '業務操作卡片',
			'enterpriseApp.cardActionOpen' => '執行操作',
			'enterpriseApp.cardActionUnavailable' => '暫無可執行操作',
			'enterpriseApp.cardPayloadInvalid' => '卡片內容無法顯示',
			'enterpriseApp.groupTitle' => '企業群',
			'enterpriseApp.groupArchivedBadge' => '已封存',
			'enterpriseApp.groupActionArchive' => '封存',
			'enterpriseApp.groupArchiveTitle' => '封存企業群',
			'enterpriseApp.groupArchiveHint' => '封存為單向操作：封存後此群對所有企業介面不可見，且無法還原。',
			'enterpriseApp.groupActionRename' => '修改群名',
			'enterpriseApp.groupRenameHint' => '新群名',
			'enterpriseApp.groupMembersTitle' => '成員與角色',
			'enterpriseApp.groupRoleMember' => '成員',
			'enterpriseApp.groupRoleGuest' => '嘉賓',
			'enterpriseApp.groupRoleAdmin' => '管理員',
			'enterpriseApp.groupRoleOwner' => '群主',
			'enterpriseApp.groupRoleViceOwner' => '副群主',
			'enterpriseApp.groupRoleOwnerLocked' => '群主角色不可變更，也不可經應用指派',
			'enterpriseApp.groupOverLimit' => '成員數超過單頁上限，已停止載入',
			'enterpriseApp.groupEmpty' => '暫無企業群',
			'enterpriseApp.directoryTitle' => '成員檢索',
			'enterpriseApp.directoryHint' => '依姓名或工號檢索',
			'enterpriseApp.directoryEmpty' => '無符合的成員',
			'enterpriseApp.directoryBounded' => '受限目錄：僅分頁回傳，不提供全量匯出',
			'enterpriseApp.directoryLoadMore' => '載入更多',
			'enterpriseApp.directoryEnd' => '已到末頁',
			'enterpriseApp.retentionTitle' => '附件留存治理',
			'enterpriseApp.retentionUntil' => ({required Object time}) => '留存至 ${time}',
			'enterpriseApp.holdNone' => '未凍結',
			'enterpriseApp.holdHeld' => '已凍結',
			'enterpriseApp.holdReason' => ({required Object reason}) => '凍結原因：${reason}',
			'enterpriseApp.purgeLive' => '未清除',
			'enterpriseApp.purgePurged' => '已清除',
			'enterpriseApp.retentionNoDelete' => '治理紀錄不可刪除',
			'enterpriseApp.retentionExtendOnly' => '留存期只可延長，不可縮短',
			'enterpriseApp.purgeBlockedHold' => '凍結生效中，不可清除',
			'enterpriseApp.purgeBlockedRetention' => '留存未到期，不可清除',
			'enterpriseApp.purgeBlockedPurged' => '已清除，不可回復',
			'enterpriseApp.actionRetry' => '重試',
			'enterpriseApp.actionSignIn' => '重新登入',
			'enterpriseApp.error400Title' => '請求不被接受',
			'enterpriseApp.error400Hint' => '提交的內容不符合要求，請檢查後重試。',
			'enterpriseApp.error401Title' => '登入狀態已失效',
			'enterpriseApp.error401Hint' => '請重新登入後再試。',
			'enterpriseApp.error403Title' => '企業應用已停用',
			'enterpriseApp.error403Hint' => '此應用或所屬企業已停用，請聯絡企業管理員。',
			'enterpriseApp.error403ScopeTitle' => '權限範圍不足',
			'enterpriseApp.error403ScopeHint' => '目前憑證未被授予此操作所需的權限範圍。',
			'enterpriseApp.error403BoundaryTitle' => '超出企業邊界',
			'enterpriseApp.error403BoundaryHint' => '此資源不屬於目前應用所在的企業或工作區。',
			'enterpriseApp.error404Title' => '資源不存在',
			'enterpriseApp.error404Hint' => '資源不存在，或不在可存取的企業範圍內。',
			'enterpriseApp.error409Title' => '操作衝突',
			'enterpriseApp.error409Hint' => '重複提交或狀態已變更，請重新載入後重試。',
			'enterpriseApp.error422IdentityTitle' => '身分未對應',
			'enterpriseApp.error422IdentityHint' => '此成員尚未綁定企業外部身分，請先完成綁定。',
			'enterpriseApp.error429Title' => '請求過於頻繁',
			'enterpriseApp.error429Hint' => '已觸發企業介面限流，請稍後再試。',
			'enterpriseApp.error500Title' => '服務內部錯誤',
			'enterpriseApp.error500Hint' => '服務暫時異常，請稍後重試。',
			'enterpriseApp.error503Title' => '服務暫不可用',
			'enterpriseApp.error503Hint' => '企業服務安全閘門已關閉，請稍後再試。',
			'enterpriseApp.errorUnboundTitle' => '目前建置未綁定企業通道',
			'enterpriseApp.errorUnboundHint' => '企業治理介面需要系統級 Root 憑證，用戶端不內建該憑證；請由部署方綁定通道後再使用。',
			'enterpriseApp.errorNetworkTitle' => '網路不可用',
			'enterpriseApp.errorNetworkHint' => '請檢查網路連線後重試。',
			'enterpriseApp.errorUnknownTitle' => '未知結果',
			'enterpriseApp.errorUnknownHint' => '服務回傳了未辨識的結果，請稍後重試。',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => '正在連線企業辦公…',
			'enterpriseOa.statusErrorTitle' => '無法載入 OA',
			'enterpriseOa.statusErrorHint' => '網路異常或服務暫不可用，請稍後重試',
			'enterpriseOa.statusExpiredTitle' => '登入已過期',
			'enterpriseOa.statusExpiredHint' => 'OA 單一登入憑證已過期或已被使用，請重新登入',
			'enterpriseOa.statusLoggedOutTitle' => '已登出 OA',
			'enterpriseOa.statusLoggedOutHint' => 'OA 工作階段已登出，需要重新單一登入',
			'enterpriseOa.statusMismatchTitle' => '已阻止離開企業 OA',
			'enterpriseOa.statusMismatchHint' => '偵測到跳轉至未授權位址，已停止載入以保護你的帳號',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => '已攔截：${host}',
			'enterpriseOa.statusOa401Title' => 'OA 登入狀態失效',
			'enterpriseOa.statusOa401Hint' => 'OA 服務回傳未授權，請重新單一登入',
			'enterpriseOa.actionRetry' => '重試',
			'enterpriseOa.actionRestartSso' => '重新單一登入',
			'enterpriseOa.webviewSlotHint' => 'OA 頁面容器（整合於 W3 波次）',
			'enterpriseOa.badgeDelegated' => 'OA 代發',
			'enterpriseOa.markerNoE2ee' => '企業託管 · 未端對端加密',
			'enterpriseOa.senderVia' => ({required Object origin}) => '經 ${origin} 代發',
			'enterpriseOa.ssoIssuing' => '正在取得單一登入憑證…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => '憑證 ${seconds} 秒內有效，請盡快完成登入',
			'enterpriseOa.workbenchTitle' => '工作台',
			'enterpriseOa.apps' => '應用',
			'enterpriseOa.inboundTitle' => 'OA 身分登入',
			'enterpriseOa.startInbound' => '透過 OA 驗證身分',
			'enterpriseOa.accountChoice' => '請選擇關聯現有 IMBoy 帳號，或明確建立新帳號。',
			'enterpriseOa.confirmLink' => '確認關聯目前帳號',
			'enterpriseOa.useExistingAccount' => '登入現有 IMBoy 帳號',
			'enterpriseOa.confirmCreate' => '確認建立新的 IMBoy 帳號',
			'enterpriseOa.ssoInboundTitle' => '第三方帳號登入',
			'enterpriseOa.ssoStartInbound' => '使用第三方企業帳號登入',
			'error.restartRequired' => '需要重新啟動應用',
			'error.pleaseCheckNetwork' => '請檢查你的網路設定。',
			'error.networkTroubleshootingStep1' => '1.開啟手機設定並把 Wi-Fi 開關保持開啟狀態。',
			'error.networkTroubleshootingStep2' => '2.開啟手機設定-一般-流動數據，並把流動數據開關保持開啟狀態。',
			'error.networkTroubleshootingStep3' => '3.如仍無法連接網路，請檢查手機連接的 Wi-Fi 是否已連上互聯網或聯絡電訊商。',
			'error.suggestCheckNetwork' => '建議檢查網路設定。',
			'error.e2eeErrTimeout' => '加密超時，請檢查網路連線後重試',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => '網路錯誤，加密失敗，訊息未傳送',
			'error.e2eeErrPolicyNotReady' => '端對端加密策略尚未就緒，請稍後重試',
			'error.liveRoomTitleRequired' => '標題不能為空',
			'group.enterSameGroup' => '與身邊的朋友進入同一個群組聊天',
			'group.enterTheGroup' => '進入該群組',
			'group.groupAlias' => '我在本群組的暱稱',
			'group.groupAlbum' => '群相簿',
			'group.groupDissolve' => '解散群組',
			'group.groupLeave' => '退出群組',
			'group.groupMembers' => '群組成員',
			'group.groupName' => '群組名稱',
			'group.mutualGroupsWithHer' => '我和他的共同群組',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => '嘉賓',
			'group.groupInfo' => '群組資訊',
			'group.groupMemberRoleLabel' => '成員',
			'group.noMemberWithRole' => ({required Object roleName}) => '暫無${roleName}',
			'group.moreActions' => '更多選項',
			'group.touchContactAddMember' => '點擊聯絡人新增為群組成員',
			'group.groupCreated' => '群組已建立',
			'group.groupCreatedSuccess' => '群組建立成功，邀請你完善群組資訊或直接進入群組',
			'group.enterGroupChat' => '進入群組',
			'group.perfectionGroupInfo' => '完善群組資訊',
			'group.setAdmin' => '設為管理員',
			'group.selectGroup' => '選擇群組',
			'group.sureToDissolveGroup' => '確定要解散本群組嗎？',
			'group.sureToLeaveGroup' => '確定要退出本群組嗎？',
			'group.groupAlbumNameHint' => '請輸入相簿名稱',
			'group.groupAlbumRenameTitle' => '重新命名相簿',
			'group.groupAlbumRenamed' => '相簿名稱已更新',
			'group.groupAlbumUnnamed' => '未命名相簿',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} 張圖片',
			'group.groupAlbumPhotoIdMissing' => '圖片ID缺失，無法檢視詳情',
			'group.groupAlbumPhotoListTitle' => '相簿圖片',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '已選擇 ${count} 項',
			'group.groupAlbumPhotoEmpty' => '暫無圖片',
			'group.groupAlbumPhotoUrlMissing' => '圖片地址缺失，無法開啟',
			'group.groupAlbumPhotoUrlInvalid' => '圖片地址無效',
			'group.groupAlbumPhotoDetailTitle' => '圖片詳情',
			'group.groupAlbumPhotoSetCover' => '設為封面',
			'group.groupAlbumPhotoPrev' => '上一張',
			'group.groupAlbumPhotoLikeCount' => '點贊數',
			'group.groupAlbumPhotoCommentCount' => '評論數',
			'group.groupAlbumPhotoMyLike' => '我的點贊',
			'group.groupAlbumPhotoIdLabel' => '圖片ID',
			'group.e2eeKeyManagement' => 'E2EE 金鑰管理',
			'group.e2eeKeyManagementSubtitle' => '備份、恢復和管理端到端加密金鑰',
			'group.e2eeTitle' => '端對端加密',
			'group.e2eeEnableConfirm' => '開啟後，本群訊息將端對端加密，僅群成員裝置可解密。此操作不可撤銷，確定開啟？',
			'group.transferAndLeave' => '轉讓後退出',
			'group.sureToTransferAndLeave' => '轉讓後你將退出本群並失去群主權限，確定繼續嗎？',
			'group.transferredButLeaveFailed' => '已轉讓群主，但退出失敗，請重試退出',
			'group.noEligibleSuccessor' => '暫無可轉讓的成員',
			'group.searchLoadedMembers' => '僅搜尋已載入成員',
			'groupCategory.title' => '群分組',
			'groupCategory.createCategory' => '建立分組',
			'groupCategory.categoryName' => '分組名稱',
			'groupCategory.noCategory' => '暫無分組',
			'groupCategory.deleteCategory' => '刪除分組',
			'groupCategory.deleteCategoryConfirm' => '確定要刪除該分組嗎？群聊不會被刪除。',
			'groupCategory.categoryDeleted' => '分組已刪除',
			'groupCategory.renameCategory' => '重新命名分組',
			'groupCategory.categoryRenamed' => '分組重新命名成功',
			'groupCategory.renameFailed' => '重新命名失敗，請重試',
			'groupCategory.deleteFailed' => '刪除失敗，請重試',
			'groupCategory.categoryDetailTip' => '該分組下的群聊可以在群組列表中透過「移入分組」進行管理',
			'groupDiscovery.title' => '發現群組',
			'groupDiscovery.searchHint' => '搜尋公開群組',
			'groupDiscovery.allCategories' => '所有',
			'groupDiscovery.sortPopular' => '熱門',
			'groupDiscovery.sortNewest' => '最新建立',
			'groupDiscovery.emptyTitle' => '暫無公開群組，稍後再來看看',
			'groupDiscovery.searchEmpty' => '沒有符合的公開群組',
			'groupList.attrAll' => '所有',
			'groupList.attrOwner' => '我建立',
			'groupList.attrManager' => '我管理的',
			'groupList.attrJoin' => '我加入的',
			'groupList.refresh' => '重新整理',
			'groupSchedule.title' => '群組日程',
			'groupSchedule.createSchedule' => '建立日程',
			'groupSchedule.scheduleTitle' => '日程標題',
			'groupSchedule.selectDate' => '選擇日期',
			'groupSchedule.selectTime' => '選擇時間',
			'groupSchedule.location' => '地點',
			'groupSchedule.noSchedule' => '暫無日程',
			'groupSchedule.startTime' => '開始時間',
			'groupSchedule.endTime' => '結束時間',
			'groupSchedule.participants' => '參與人數',
			'groupSchedule.statusCancelled' => '已撤銷',
			'groupSchedule.statusInProgress' => '進行中',
			'groupSchedule.statusNotStarted' => '未開始',
			'groupSchedule.statusEnded' => '已結束',
			'groupSchedule.cancelSuccess' => '已取消日程',
			'groupSchedule.cancelFailed' => '取消失敗，請稍後重試',
			'groupSchedule.confirmAttend' => '確認參加',
			'groupSchedule.declineAttend' => '不參加',
			'groupSchedule.cancelSchedule' => '撤銷日程',
			'groupSchedule.scheduleIdMissing' => '日程ID缺失，無法檢視詳情',
			'groupSchedule.untitledSchedule' => '無標題日程',
			'groupSchedule.cardViewAndAttend' => '查看詳情並確認參加',
			'groupSchedule.allParticipants' => ({required Object count}) => '全部參與人（${count}）',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total} 人參加',
			'groupSchedule.cardViewDetail' => '檢視詳情',
			'groupSchedule.collapseParticipants' => '收起',
			'groupSchedule.duration' => ({required Object minutes}) => '預計 ${minutes} 分鐘',
			'groupSchedule.hintToday' => '今天',
			'groupSchedule.hintTomorrow' => '明天',
			'groupSchedule.organizer' => '發起人',
			'groupSchedule.participantAttending' => '已參加',
			'groupSchedule.participantDeclined' => '已拒絕',
			'groupSchedule.participantPending' => '待回應',
			'groupSchedule.remindBefore' => ({required Object minutes}) => '開始前 ${minutes} 分鐘提醒',
			'groupSchedule.sectionLater' => '更晚',
			'groupSchedule.sectionThisWeek' => '本週',
			'groupSchedule.sectionToday' => '今天',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => '${hint} ${time} 開始',
			'groupTag.title' => '群標籤',
			'groupTag.addTag' => '新增標籤',
			'groupTag.tagName' => '標籤名稱',
			'groupTag.noTag' => '暫無標籤',
			'groupTag.removeTitle' => '移除標籤',
			'groupTag.removeConfirm' => '確定要移除這個標籤嗎？',
			'groupTask.title' => '待辦',
			'groupTask.createTask' => '建立待辦',
			'groupTask.editTask' => '編輯待辦',
			'groupTask.taskTitle' => '待辦標題',
			'groupTask.taskDescription' => '待辦描述',
			'groupTask.deadline' => '截止時間',
			'groupTask.noDeadline' => '無截止時間',
			'groupTask.noTask' => '暫無待辦',
			'groupTask.all' => '所有',
			'groupTask.pending' => '待處理',
			'groupTask.completed' => '已結案',
			'groupTask.taskSubmitted' => '待辦已提交',
			'groupTask.submitTask' => '提交待辦',
			'groupTask.overdue' => '已過期',
			'groupTask.daysLeft' => ({required Object days}) => '${days} 天後截止',
			'groupTask.hoursLeft' => ({required Object hours}) => '${hours} 小時後截止',
			'groupTask.dueSoon' => '即將截止',
			'groupTask.submitFailed' => '提交失敗，請稍後重試',
			'groupTask.pendingReview' => '待稽核',
			'groupTask.taskIdMissing' => '待辦ID缺失，無法檢視詳情',
			'groupTask.taskIdMissingSubmit' => '待辦ID缺失，無法提交',
			'groupTask.publishedAt' => ({required Object time}) => '${time} 發佈',
			'groupTask.completedAt' => ({required Object time}) => '完成於 ${time}',
			'groupVote.title' => '群組投票',
			'groupVote.createVote' => '建立投票',
			'groupVote.voteTitle' => '投票標題',
			'groupVote.noVote' => '暫無投票',
			'groupVote.voteEnded' => '投票已結束',
			'groupVote.totalVotes' => ({required Object count}) => '總計 ${count} 票',
			'groupVote.voteSuccess' => '已成功投票',
			'groupVote.cancelVoteSuccess' => '已撤銷投票',
			'groupVote.eachOptionPerLine' => '每行一個選項',
			'groupVote.statusInProgress' => '進行中',
			'groupVote.updateVote' => '變更投票',
			'groupVote.cancelMyVote' => '撤銷我的投票',
			'groupVote.voteIdMissing' => '投票ID缺失，無法檢視詳情',
			'groupVote.participantCount' => ({required Object count}) => '參與人數: ${count}',
			'groupVote.singleChoice' => '單選',
			'groupVote.multipleChoice' => '多選',
			'groupVote.endVote' => '結束投票',
			'groupVote.alreadyVoted' => '已投票',
			'groupVote.selectedCount' => ({required Object count}) => '已選 ${count} 項',
			'groupVote.voteCount' => ({required Object count}) => '${count} 票',
			'main.totalAssets' => '總資產',
			'main.album' => '相簿',
			'main.appSize' => '應用大小',
			'main.arSa' => '阿拉伯語（沙烏地阿拉伯）',
			'main.audio' => '音訊',
			'main.barcodeFound' => '找到條碼！',
			'main.botQianFan' => '千帆機器人',
			'main.liveRoomWhipLabel' => 'WHIP 推流位址',
			'main.liveRoomWhepLabel' => 'WHEP 拉流位址',
			'main.cache' => '快取',
			'main.camera' => '拍攝',
			'main.changeParam' => ({required Object param}) => '更改${param}',
			'main.chooseFromAlbum' => '從相簿選擇',
			'main.clean' => '清除',
			'main.codeSentToParam' => ({required Object param}) => '驗證碼已傳送到${param}',
			'main.collected' => '已加入收藏',
			'main.completed' => '已完結',
			'main.copied' => '已複製',
			'main.darkModel' => '深色主題',
			'main.deDd' => '德語（德國）',
			'main.disable' => '停用',
			'main.enUs' => '美國英語',
			'main.enable' => '啟用',
			'main.expired' => '已過期',
			'main.e2eeCollectRotating' => '金鑰輪換進行中，請稍後再試',
			'main.e2eeCollectUnsupported' => '伺服器暫不支援端對端加密收藏，請先升級伺服器',
			'main.favorites' => '收藏夾',
			'main.female' => '女生',
			'main.followSystem' => '跟隨系統',
			'main.frFr' => '法語（法國）',
			'main.from' => '來自',
			'main.good' => '好棒',
			'main.hangup' => '掛斷',
			'main.iAm' => '本人是',
			'main.itIt' => '義大利語（義大利）',
			'main.jaJp' => '日語（日本）',
			'main.keepSecret' => '保守祕密',
			'main.lastActiveTime' => '最近活躍時間',
			'main.lastSeenHide' => '隱藏上線狀態',
			'main.lastSeenNever' => '從未上線',
			'main.lastSeenWeeksAgo' => ({required Object param}) => '${param}週前',
			'main.lastSeenExactTime' => ({required Object param}) => '上次上線 ${param}',
			'main.licenseAgreement' => '《軟體許可及服務協議》',
			'main.loudspeaker' => '擴音器',
			'main.makeYourselfInvisible' => '讓自己不可見',
			'main.makeYourselfVisible' => '讓自己可見',
			'main.male' => '男生',
			'main.manage' => '營運管理',
			'main.markStar' => '加入收藏',
			'main.multiSelect' => '多選',
			'main.myFavorites' => '我的收藏夾',
			'main.myLive' => '我的直播間',
			'main.name' => '名稱',
			'main.numUnit' => ({required Object param}) => '${param}個',
			'main.openInBrowser' => '在瀏覽器中開啟',
			'main.or' => '或',
			'main.otherParty' => '對方',
			'main.packageSize' => '套件大小',
			'main.peerHasHungUp' => '對方已掛斷',
			'main.play' => '開始播放',
			'main.pleaseInputParam' => ({required Object param}) => '請輸入${param}',
			'main.pleaseSelect' => '請選擇',
			'main.quote' => '引言',
			'main.recentlyUsed' => '最近使用的',
			'main.releaseEnd' => '鬆開結束',
			'main.memberDetail' => '成員詳情',
			'main.replied' => '已回覆',
			'main.ringing' => '已響鈴...',
			'main.ruRu' => '俄羅斯俄語',
			'main.selectedCount' => ({required Object count}) => '已選 (${count})',
			'main.selected' => '已選',
			'main.sent' => '已傳送',
			'main.sentByMe' => '我傳送的',
			'main.setParam' => ({required Object param}) => '設定${param}',
			'main.setting' => '設定',
			'main.siginQ' => '已經有帳號了？',
			'main.source' => '來源',
			'main.speakingTooShort' => '說話時間太短',
			'main.speed' => '倍速',
			'main.stillNeeded' => '還需',
			'main.storageSpace' => '儲存空間',
			'main.text' => '文字',
			'main.thisWeek' => '本週',
			'main.titleMine' => '個人頁',
			'main.tooBad' => '太糟糕了',
			'main.tryAgainQ' => '想再試一次嗎？',
			'main.type' => '類型',
			'main.unanswered' => '未應答',
			'main.unnamed' => '無名稱',
			'main.usedSpace' => '已使用空間',
			'main.you' => '你',
			'main.zhCn' => '簡體中文',
			'main.zhHant' => '繁體中文',
			'main.bound' => '已綁定',
			'main.correct' => '正確',
			'main.pendingInput' => '待輸入',
			'main.lengthCheck' => '長度檢查',
			'main.bugReport' => '錯誤報告',
			'main.deleting' => '刪除中...',
			'main.publish' => '發布',
			'main.privacyPolicy' => '隱私政策',
			'main.termsOfService' => '服務條款',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => '系統預設',
			'main.gradientBlue' => '漸變藍',
			'main.gradientPurple' => '漸變紫',
			'main.copiedToClipboard' => '已複製到剪貼板',
			'main.destroyTime' => '銷毀時間',
			'main.previewEffect' => '預覽效果',
			'main.thisIsTitleText' => '這是標題文字',
			'main.thisIsAuxiliaryText' => '這是輔助說明文字',
			'main.toBeCompleted' => '待補充',
			'main.availableCount' => '可選擇',
			'main.mostUsed' => '常用',
			'main.school' => '學校',
			'main.hobbiesAndInterests' => '興趣愛好',
			'main.interests' => '興趣愛好',
			'main.selectFromAlbum' => '從相簿選擇',
			'main.volumeUp' => '調高音量',
			'main.volumeDown' => '音量減少',
			'main.fastRewind' => ({required Object seconds}) => '倒轉 ${seconds} 秒',
			'main.pleaseTryAgain' => '請重試',
			'main.secret' => '保守祕密',
			'main.takePhoto' => '拍攝照片',
			'main.deletingInProgressPleaseWait' => '正在刪除中，請稍候...',
			'main.collecting' => '加入收藏中...',
			'main.user' => '使用者',
			'main.recommended' => '推薦',
			'main.larger' => '放大',
			'main.fillIn' => '填寫',
			'main.msgProtectedByComplianceKey' => '訊息受合規金鑰保護',
			'main.inviterLabel' => ({required Object uid}) => '邀請人: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => '被邀請人: ${uid}',
			'main.mySentTab' => '我發出的',
			'main.reject' => '拒絕',
			'main.myOrders' => '我的訂單',
			'main.purchaseUnlockHint' => '購買後可解鎖頻道歷史訊息與後續更新內容。',
			'main.payingDots' => '付款中...',
			'main.purchaseAndUnlock' => '立即購買並解鎖',
			'main.orderDetail' => '訂單詳情',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => '金額: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => '價格：${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => '端到端加密金鑰管理',
			'main.e2eeRecoveryMethods' => '金鑰恢復方法',
			'main.e2eeDangerousOps' => '危險操作',
			'main.e2eeKeyIdLabel' => '金鑰 ID',
			'main.e2eeWarnIrreversible' => '• 此操作不可撤銷',
			'main.e2eeWarnNeedRestoreOrNew' => '• 需要從備份恢復或生成新金鑰',
			'main.gotIt' => '了解了',
			'main.webQRLoggingIn' => '登入中...',
			'main.webQRExpired' => '二維碼已過期',
			'main.webQRRefresh' => '重新整理二維碼',
			'main.webSwitchToQR' => '使用 QR 碼登入',
			'main.e2eeErrDefault' => '端到端加密失敗，訊息未傳送',
			'main.e2eeErrPeerDeviceNotReady' => '有成員的裝置尚未完成安全設定，訊息未傳送；請稍後重試',
			'main.liveRoomTitleLabel' => '直播間標題',
			'main.liveRoomTitleHint' => '請輸入直播間標題',
			'main.lightModel' => '淺色模式',
			'main.complianceKeyInfoAlgorithm' => '演算法',
			'main.complianceKeyInfoChangedWarning' => '⚠️ 伺服器下發的合規公開金鑰與本地固定值不一致！若這不是管理員有意進行的輪替，請立即聯絡管理員，並停止傳送加密訊息。',
			'main.complianceKeyInfoFetchedAt' => '取得時間',
			'main.complianceKeyInfoFingerprint' => '公開金鑰指紋',
			'main.complianceKeyInfoHint' => '合規稽核金鑰用於 compliance_e2ee 模式的雙重加密。若上方指紋與管理員公布的指紋不一致，表示伺服器可能已遭竄改。',
			'main.complianceKeyInfoKeyId' => '金鑰 ID',
			'main.complianceKeyInfoLocalPin' => '裝置端固定（TOFU）',
			'main.complianceKeyInfoPinnedAt' => '固定時間',
			'main.complianceKeyInfoPinnedNone' => '尚未固定（下次取得時自動固定）',
			'main.complianceKeyInfoRefreshFailed' => '取得失敗，請檢查網路後重試',
			'main.complianceKeyInfoServerKey' => '伺服器下發的公開金鑰',
			'main.complianceKeyInfoTitle' => '合規稽核金鑰',
			'main.e2eeErrComplianceChanged' => '合規稽核金鑰已變更，訊息未傳送，請確認輪替後重試',
			'main.e2eeErrComplianceUnavailable' => '合規金鑰暫時無法使用，訊息未傳送，請稍後重試',
			'main.e2eeErrComplianceExpired' => '合規金鑰已過期，請聯絡管理員',
			'main.complianceKeyRotationConfirmed' => '合規金鑰輪換已確認，可重新發送訊息',
			'main.complianceKeyRotationNoPending' => '沒有待確認的金鑰變更',
			'main.e2eeErrDeviceNotReady' => '目前裝置未完成安全初始化，請登出後重新登入再試',
			'main.e2eeErrProtocolMismatch' => '加密協定設定異常，請更新應用程式後重試',
			'main.e2eeErrPeerSuiteUnsupported' => '對方裝置不支援要求的加密套件，訊息未傳送；請讓對方更新應用程式後重試',
			'main.e2eeErrSessionExportFailed' => '群組會話金鑰產生失敗，請稍後重試',
			'main.safetyNumberCopied' => '已複製',
			'main.safetyNumberCopy' => '複製',
			'main.safetyNumberHint' => '請透過面對面或電話與對方比對安全碼。若一致，表示你們的通訊沒有被中間人監聽；若不一致，請立即停止對話，並透過其他管道核實對方身分。驗證狀態僅保存在本機。',
			'main.safetyNumberMarkVerified' => '標記為已驗證',
			'main.safetyNumberMarkedVerified' => '已標記為已驗證',
			'main.safetyNumberNoDevices' => '對方尚未啟用端對端加密',
			'main.safetyNumberPeerDevice' => '對方裝置',
			'main.safetyNumberReportRejected' => '伺服器拒絕了該驗證事件（簽章/時效不符），未標記',
			'main.safetyNumberReportUnavailable' => '無法取得裝置資訊，未上報',
			'main.safetyNumberVerified' => '✓ 已驗證',
			'main.safetyNumberNotVerified' => '未驗證',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} 台裝置',
			'main.safetyNumberReporting' => '正在上報驗證結果...',
			'main.safetyNumberTitle' => '安全碼驗證',
			'main.safetyNumberVerifyFailed' => '取得安全碼失敗，請稍後重試',
			'main.complianceKeyNotConfigured' => '目前部署未配置合規審計金鑰',
			'main.mineContent' => '我的內容',
			'main.mineCommonEntries' => '常用入口',
			'main.mineManagementSupport' => '管理與支援',
			'main.mineSettingsSupport' => '設定與支援',
			'main.mineStorageUsage' => '管理用量',
			'mention.mentionAll' => '全體成員',
			'mention.mentionAllHint' => '通知所有群成員',
			'mention.noMatchedMember' => '沒有匹配的成員',
			'mention.title' => '@標註',
			'mention.noMention' => '暫無@提及',
			'mention.allRead' => '全部已讀',
			'mention.mentionAllDenied' => '僅管理員可以 @所有人',
			'mention.navInfoMissing' => '訊息定位資訊缺失，無法跳轉',
			'mention.pickButtonTooltip' => '@標註成員',
			'momentFriendPicker.confirm' => '確定',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => '確定(${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '已選 ${count} 人',
			'momentFriendPicker.emptyFriends' => '暫無好友',
			'momentFriendPicker.tagLoadFailed' => '標籤載入失敗',
			'momentFriendPicker.searchHint' => '搜尋好友',
			'momentNotify.title' => '互動訊息',
			'momentNotify.emptyTitle' => '暫無新訊息',
			'momentNotify.emptyHint' => '好友點贊或評論你的朋友圈後，會出現在這裡',
			'momentNotify.actionLike' => '讚了你的朋友圈',
			'momentNotify.actionComment' => '評論了你',
			'momentNotify.markAllRead' => '全部已讀',
			'momentNotify.clearAll' => '全部清空',
			'momentNotify.clearConfirmTitle' => '清空所有通知？',
			'momentNotify.clearConfirmMessage' => '清空後無法恢復',
			'momentNotify.confirm' => '確定',
			'momentNotify.cancel' => '關閉',
			'momentNotify.delete' => '刪除',
			'momentNotify.loadFailed' => '載入失敗，請稍後重試',
			'organization.common.moreActions' => '更多操作',
			'organization.common.rename' => '重新命名',
			'organization.common.close' => '關閉',
			'organization.common.reload' => '重新載入',
			'organization.common.createFailed' => '建立失敗',
			'organization.common.addFailed' => '新增失敗',
			'organization.common.confirmArchive' => '確認封存',
			'organization.common.forbidden403' => '無權執行該操作（403）',
			'organization.common.noMembers' => '尚無成員',
			'organization.common.targetUidHint' => '對方使用者 UID（數字）',
			'organization.common.uidMustBePositive' => '使用者 UID 必須是正整數',
			'organization.common.loading' => '載入中…',
			'organization.common.loadMore' => '載入更多',
			'organization.common.orgStatusPending' => '審核中',
			'organization.common.orgStatusRejected' => '未通過審核',
			'organization.home.createOrg' => '建立企業',
			'organization.home.orgNameLabel' => '企業名稱（1-200 字元）',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => '建立失敗：${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => '已提交，等待營運審核，審核通過後企業可正常使用',
			'organization.home.tabOrg' => '企業',
			'organization.home.myInvitations' => '我的邀請',
			'organization.home.emptyHint' => '尚未加入任何企業\n下拉重新整理或點擊右上角建立',
			'organization.detail.leaveOrg' => '退出企業',
			'organization.detail.leaveOrgBody' => '退出後將失去本企業的通訊錄、群、頻道及資料存取資格；企業資料會保留。重新加入需要邀請。',
			'organization.detail.leaveFailed' => '退出失敗',
			'organization.detail.leaveOwnerHint' => '請先移交企業負責人，再退出企業',
			'organization.detail.leaveCleanupFailed' => '已退出企業，但本機偏好清理失敗，請重新啟動後確認空間',
			'organization.detail.title' => '企業詳情',
			'organization.detail.notFound' => '企業不存在',
			'organization.detail.archiveOrg' => '封存企業',
			'organization.detail.archiveConfirmBody' => '封存後企業進入唯讀態，全部寫入操作 fail-closed，僅還原（restore）可解鎖。成員與資料不會被刪除。',
			'organization.detail.restoreOrg' => '還原企業',
			'organization.detail.restoreConfirmBody' => '還原後企業回到 active 態，寫入入口重新開放。',
			'organization.detail.confirmRestore' => '確認還原',
			'organization.detail.restoreFailed' => '還原失敗',
			'organization.detail.archiveFailed' => '封存失敗',
			'organization.detail.renameOrgTitle' => '修改企業名稱',
			'organization.detail.renameOrgLabel' => '企業名稱（1-200 字元）',
			'organization.detail.renameAction' => '修改名稱',
			'organization.detail.renameFailed' => '重新命名失敗',
			'organization.detail.deletionPreflight' => '帳號刪除預檢',
			'organization.detail.deletionPreflightDesc' => '查看本帳號被哪些依賴域阻塞刪除',
			'organization.detail.observedAt' => ({required Object ts}) => '觀察時刻：${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => '覆蓋依賴域：${domains}',
			'organization.detail.noBlockers' => '無阻塞項',
			'organization.detail.blockers' => '阻塞項：',
			'organization.detail.factUnavailable' => '依賴域事實不可用，刪除預檢被拒絕（fail-closed）',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => '預檢失敗：${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => '我的角色：${role} · 狀態：${status}',
			'organization.detail.archivedBadge' => '企業已封存（唯讀）',
			'organization.detail.archivedHint' => '封存期間全部寫入操作被拒絕，僅還原操作可用',
			'organization.detail.defaultWsSet' => ({required Object id}) => '預設 Workspace：${id}',
			'organization.detail.defaultWsUnset' => '預設 Workspace：未設定',
			'organization.detail.defaultWsNote' => '指向事實，不代表任何 workspace 成員身分',
			'organization.detail.memberList' => '成員列表',
			'organization.detail.memberListRestricted' => '成員列表（僅 owner/admin 可查看）',
			'organization.detail.invitationManage' => '邀請管理',
			'organization.detail.invitationManageRestricted' => '邀請管理（僅 owner/admin 可管理）',
			'organization.detail.deptEntry' => '部門目錄',
			'organization.detail.deptEntryRestricted' => '部門目錄（管理操作僅限授權者）',
			'organization.detail.more' => '更多',
			'organization.detail.archiveEntrySubtitle' => '進入唯讀態；可隨時還原',
			'organization.detail.restoreEntrySubtitle' => '回到 active 態',
			'organization.members.title' => '成員',
			'organization.members.loadMoreFailed' => ({required Object err}) => '載入更多失敗：${err}',
			'organization.members.changeRole' => '變更角色',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => '將「${name}」的角色由 ${from} 調整為 ${to}。',
			'organization.members.confirmChange' => '確認變更',
			'organization.members.changeRoleFailed' => '角色變更失敗',
			'organization.members.removeMember' => '移除成員',
			'organization.members.removeMemberBody' => ({required Object name}) => '將「${name}」移出本企業。該操作不會刪除其帳號。',
			'organization.members.confirmRemove' => '確認移除',
			'organization.members.removeFailed' => '移除失敗',
			'organization.members.transferOwner' => '移轉擁有者',
			'organization.members.transferOwnerBody' => ({required Object name}) => '企業有且僅有一個 owner（C04）：確認將「${name}」設為擁有者，\n你將降級為普通管理員／成員。該操作直接影響企業控制權。',
			'organization.members.confirmTransfer' => '確認移轉',
			'organization.members.transferFailed' => '移轉失敗',
			'organization.members.demoteToMember' => '降級為成員',
			'organization.members.promoteToAdmin' => '升級為管理員',
			'organization.members.transferOwnerTo' => ({required Object name}) => '移轉擁有者給「${name}」',
			'organization.members.ownerCannotChangeHere' => 'Owner 不可在此變更；請使用「移轉擁有者」',
			'organization.members.viewDetail' => '查看詳情',
			'organization.members.suspendMember' => '暫停成員',
			'organization.members.suspendBody' => ({required Object name}) => '暫停「${name}」在本企業的存取權限（即時生效；不影響其個人帳號與其他企業）。可隨時恢復。',
			'organization.members.confirmSuspend' => '確認暫停',
			'organization.members.suspendFailed' => '暫停失敗',
			'organization.members.restoreMember' => '恢復成員',
			'organization.members.restoreBody' => ({required Object name}) => '恢復「${name}」在本企業的存取權限。',
			'organization.members.confirmRestoreMember' => '確認恢復',
			'organization.members.restoreFailed' => '恢復失敗',
			'organization.members.offboardMember' => '離場（終態）',
			'organization.members.offboardBody' => ({required Object name}) => '「${name}」將離場本企業：removed 終態、不可復原，如需再次加入須重新邀請。',
			'organization.members.confirmOffboard' => '確認離場',
			'organization.members.offboardFailed' => '離場失敗',
			'organization.members.empty' => '尚無成員',
			'organization.invitations.inviteMember' => '邀請成員',
			'organization.invitations.invitationCreated' => '邀請已建立',
			'organization.invitations.tokenOnceNotice' => '領取令牌（token）只顯示這一次，請立即複製並線下轉交對方：',
			'organization.invitations.tokenCopied' => '已複製令牌',
			'organization.invitations.copyToken' => '複製令牌',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => '邀請失敗：${msg} (${code})',
			'organization.invitations.acceptTitle' => '接受邀請',
			'organization.invitations.acceptBody' => ({required Object orgId}) => '接受後你將加入企業 ${orgId}；\n該邀請一次性生效，成員資格以伺服器為準。',
			'organization.invitations.confirmAccept' => '確認接受',
			'organization.invitations.acceptFailed' => '接受失敗',
			'organization.invitations.rejectTitle' => '拒絕邀請',
			'organization.invitations.rejectBody' => '拒絕後該邀請進入終態，不可再接受。',
			'organization.invitations.confirmReject' => '確認拒絕',
			'organization.invitations.rejectFailed' => '拒絕失敗',
			'organization.invitations.revokeTitle' => '撤銷邀請',
			'organization.invitations.revokeBody' => '撤銷後該邀請進入終態，目標使用者無法再憑令牌接受。',
			'organization.invitations.confirmRevoke' => '確認撤銷',
			'organization.invitations.revokeFailed' => '撤銷失敗',
			'organization.invitations.myInvitations' => '我的邀請',
			'organization.invitations.manageInvitations' => '邀請管理',
			'organization.invitations.createInvitation' => '建立邀請',
			'organization.invitations.empty' => '尚無邀請',
			'organization.invitations.emptyRecord' => '尚無邀請記錄',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => '企業 ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => '邀請 ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => '目標 ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => '點擊邀請即可直接接受（無需令牌）；\n接受成功後成員資格以伺服器為準。',
			'organization.invitations.revokeAction' => '撤銷',
			'organization.invitations.acceptAction' => '接受邀請',
			'organization.invitations.rejectAction' => '拒絕',
			'organization.departments.title' => '部門管理',
			'organization.departments.statusLine' => ({required Object status}) => '狀態：${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => '成員 ${userId}',
			'organization.departments.viewForbiddenDetail' => '無權查看該部門（僅限本企業在職成員）',
			'organization.departments.viewForbidden' => '無權查看（僅限本企業在職成員）',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => '載入部門失敗：${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => '載入部門失敗：${err}',
			'organization.departments.createSubHere' => '在其下新增子部門',
			'organization.departments.movePickParent' => '移動（選擇新父部門）',
			'organization.departments.addMemberByUid' => '新增成員（按 UID）',
			'organization.departments.archiveDept' => '封存部門',
			'organization.departments.createRootDept' => '建立根部門',
			'organization.departments.deptNameLabel' => '部門名稱',
			'organization.departments.createUnder' => ({required Object parent}) => '在「${parent}」下新增',
			'organization.departments.renameDept' => '重新命名部門',
			'organization.departments.newNameLabel' => '新名稱',
			'organization.departments.renameFailed' => '重新命名失敗',
			'organization.departments.moveDept' => '移動部門',
			'organization.departments.rootLevel' => '企業根目錄',
			'organization.departments.moveFailed' => '移動失敗',
			'organization.departments.addDeptMember' => '新增部門成員',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => '封存「${name}」後該部門進入唯讀態（成員關係保留）。',
			'organization.departments.archiveFailed' => '封存失敗',
			'organization.departments.emptyWithHint' => '尚無部門，點擊右上角新增',
			'organization.departments.empty' => '尚無部門',
			'organization.departments.emptySubtitle' => '兼任模型：同一成員可屬多個部門；部門成員須先是本企業成員。',
			'organization.departments.casConflictHint' => '部門已被並發修改，已刷新為最新部門樹，請重試操作',
			'organization.departments.expandNode' => ({required Object name}) => '展開「${name}」',
			'organization.departments.collapseNode' => ({required Object name}) => '收起「${name}」',
			'organization.departments.removeMemberUid' => ({required Object userId}) => '移除成員 ${userId}',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => '將把成員 ${userId} 移出「${name}」。其企業成員資格與在其他部門的身份不受影響（兼任模型）。',
			'organization.departments.removeMemberFailed' => '移除部門成員失敗',
			'organization.departments.confirmRemoveMember' => '確認移除',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => '設 ${userId} 為部門管理員',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => '取消 ${userId} 的部門管理員',
			'organization.departments.setAdminFailed' => '設置部門管理員失敗',
			'organization.departments.memberGovernActions' => '成員治理操作',
			'organization.picker.title' => '切換企業',
			'organization.picker.switchEnterprise' => '切換企業',
			'organization.picker.switchFailed' => '切換失敗',
			'organization.picker.switchFailedRecovered' => '切換失敗，已恢復原選擇',
			'organization.picker.noneSelected' => '未選擇企業',
			'organization.picker.emptyHint' => '尚未加入任何企業\n點擊下方「加入企業」輸入企業邀請碼',
			'organization.picker.joinEnterprise' => '加入企業',
			'organization.picker.joinOrgIdLabel' => '企業 ID',
			'organization.picker.joinOrgIdHint' => '向企業管理員獲取（數字 ID）',
			'organization.picker.joinOrgIdInvalid' => '請輸入有效的企業 ID（數字）',
			'organization.picker.joinCodeLabel' => '企業邀請碼',
			'organization.picker.joinSubmit' => '加入',
			'organization.picker.joinInvalidCode' => '企業邀請碼無效或已失效',
			'organization.picker.joinExpiredCode' => '企業邀請碼已過期',
			'organization.picker.joinFailed' => ({required Object msg}) => '加入失敗：${msg}',
			'organization.picker.joinScanQr' => '掃碼加入',
			'organization.picker.joinCodeOnlyHint' => '輸入 8 位企業邀請碼',
			'organization.picker.joinConfirmTitle' => '確認加入企業',
			'organization.picker.joinConfirmWith' => ({required Object name}) => '將加入企業「${name}」',
			'organization.picker.joinConfirmWithRole' => ({required Object role, required Object name}) => '確認以 ${role} 身份加入「${name}」？',
			'organization.picker.joinRoleMember' => '一般成員',
			'organization.picker.joinRoleAdmin' => '管理員',
			'organization.picker.joinConfirmSubmit' => '確認加入',
			'organization.picker.joinBack' => '返回修改',
			'organization.picker.joinQrHint' => '對準企業邀請 QR 碼即可自動加入',
			'organization.picker.joinQrInvalid' => '不是有效的企業邀請 QR 碼',
			'organization.inviteColleagues.title' => '邀請同事',
			'organization.inviteColleagues.tabInvite' => '邀請同事',
			'organization.inviteColleagues.tabPossible' => '可能的同事',
			'organization.inviteColleagues.wechatInvite' => '微信邀請同事',
			'organization.inviteColleagues.wechatInviteHint' => '把邀請碼發給微信好友，對方打開 imboy 加入',
			'organization.inviteColleagues.faceToFace' => '面對面邀請同事',
			'organization.inviteColleagues.faceToFaceHint' => '同事掃碼或輸入邀請碼即可加入',
			'organization.inviteColleagues.fromWechatGroup' => '從微信群組中加入',
			'organization.inviteColleagues.fromWechatGroupHint' => '把邀請碼發到微信群組，同事複製後即可加入',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '【${orgName}】邀請你加入 imboy\n邀請碼：${code}（7 天內有效）\n點擊加入：${inviteUrl}\n打開 imboy App，在「通訊錄 → 加入企業」輸入邀請碼即可加入',
			'organization.inviteColleagues.shareToWechat' => '分享邀請到微信',
			'organization.inviteColleagues.copyInviteCode' => '複製邀請碼',
			'organization.inviteColleagues.codeValidityHint' => '邀請碼 7 天內有效；重新生成後舊碼立即失效',
			'organization.inviteColleagues.possibleLoadFailed' => '可能的同事載入失敗，請重試',
			'organization.inviteColleagues.revokeFailed' => '撤銷失敗，請稍後重試',
			'organization.inviteColleagues.guideCodeMissing' => '尚無有效邀請碼，請先聯絡企業管理員產生',
			'organization.inviteColleagues.possibleEmptyCta' => '去邀請同事',
			'organization.inviteColleagues.codeLoadFailed' => '邀請碼載入失敗，請重試',
			'organization.inviteColleagues.codeMissingHint' => '尚無有效邀請碼，生成後即可分享',
			'organization.inviteColleagues.generateCode' => '產生邀請碼',
			'organization.inviteColleagues.generateForbidden' => '僅企業管理員可產生邀請碼，請聯絡管理員',
			'organization.inviteColleagues.possibleEmpty' => '暫無待加入的同事',
			'organization.inviteColleagues.possibleEmptyHint' => '去邀請你的同事加入吧',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => '${name} 邀請',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => '邀請於 ${time}',
			'organization.inviteColleagues.revoke' => '撤銷',
			'organization.inviteColleagues.revokeTitle' => '撤銷邀請',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => '撤銷對「${name}」的邀請？',
			'organization.inviteColleagues.revoked' => '已撤銷邀請',
			'organization.inviteColleagues.groupStep1' => '把邀請碼分享到你的微信群組',
			'organization.inviteColleagues.groupStep2' => '同事複製邀請碼，打開 imboy App',
			'organization.inviteColleagues.groupStep3' => '在「通訊錄 → 加入企業」輸入邀請碼即可加入',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => '邀請碼：${code}',
			'organization.inviteQr.orgQrcode' => '企業二維碼',
			'organization.inviteQr.title' => '邀請成員',
			'organization.inviteQr.entryHint' => '出示 QR 碼或邀請碼，對方掃碼 / 輸碼即可加入',
			'organization.inviteQr.scanHint' => '對方用 imboy「掃一掃」掃描本碼即可加入本企業',
			'organization.inviteQr.codeLabel' => '企業邀請碼',
			'organization.inviteQr.expiresWith' => ({required Object date}) => '有效期至 ${date}',
			'organization.inviteQr.generate' => '產生邀請碼',
			'organization.inviteQr.generateFirst' => '尚無有效邀請碼。產生後 7 天有效，對方掃碼或輸入邀請碼即可加入。',
			'organization.inviteQr.regenerate' => '重新產生',
			'organization.inviteQr.regenerateTitle' => '重新產生邀請碼？',
			'organization.inviteQr.regenerateBody' => '舊邀請碼將立即失效，已分享的 QR 碼與口令隨之作廢。',
			'organization.inviteQr.generateFailed' => '產生邀請碼失敗，請稍後重試',
			'organization.inviteQr.loadFailed' => '邀請碼載入失敗',
			'organization.inviteQr.notAdmin' => '僅企業 Owner/Admin 可管理邀請碼',
			'organization.inviteQr.copyCode' => '複製邀請碼',
			'organization.inviteQr.copied' => '已複製邀請碼',
			'organization.inviteQr.inviteDisabledPending' => '企業待審核，審核通過後才能邀請成員',
			'organization.directory.currentMembersSection' => '本級成員',
			'organization.directory.structureSection' => '組織架構',
			'organization.directory.title' => '通訊錄',
			'organization.directory.deptSection' => '部門',
			'organization.directory.allMembersSection' => '全部成員',
			'organization.directory.membersRestricted' => '全員名單僅企業管理員可見；可展開部門查看部門成員。',
			'organization.directory.imProfileEntry' => '查看 IM 資料',
			'organization.directory.myDepartmentsSection' => '我的部門',
			'organization.directory.membersSection' => '成員',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} 人',
			'organization.directory.searchHint' => '搜尋部門或成員',
			'organization.directory.emptyDepartments' => '暫無子部門',
			'organization.directory.emptyMembers' => '暫無成員',
			'organization.directory.emptySearch' => '無符合結果',
			'organization.directory.switchVerifyFailed' => '目標企業不可用或你已不是其成員',
			'organization.directory.switchShellFailed' => '新企業工作區載入失敗',
			'organization.directory.inviteColleaguesRow' => '邀請同事...',
			'organization.directory.memberTotal' => ({required Object count}) => '共${count}人',
			'organization.memberDetail.roleLabel' => '企業角色',
			'organization.memberDetail.roleRestricted' => '僅企業管理員可查看',
			'organization.memberDetail.accountLabel' => '登入帳號',
			'organization.memberDetail.joinedLabel' => '加入時間',
			'organization.memberDetail.workspacesTitle' => '有權工作區',
			'organization.memberDetail.workspacesEmpty' => '該成員在本企業內暫無工作區',
			'organization.memberDetail.workspacesFailed' => '有權工作區載入失敗',
			'organization.manage.renameWorkspace' => '重新命名工作區',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => '重新命名「${name}」',
			'organization.manage.wsMembersEntry' => '成員治理',
			'organization.manage.renameGroup' => '重新命名',
			'organization.manage.renameGroupTitle' => ({required Object name}) => '重新命名「${name}」',
			'organization.manage.groupGovernance' => '成員與角色',
			'organization.manage.renameChannel' => '重新命名',
			'organization.manage.channelAdmins' => '管理員',
			'organization.manage.channelSubscribersEntry' => '訂閱者',
			'organization.manage.entry' => '企業管理',
			'organization.manage.entryRestricted' => '企業管理（僅管理員）',
			'organization.manage.title' => '企業管理',
			'organization.manage.orgNotFound' => '企業不存在或你無權檢視',
			'organization.manage.roleLine' => ({required Object role}) => '我的角色：${role}',
			'organization.manage.readOnlyHint' => '企業現狀唯讀；管理動作僅企業擁有者／管理員可用',
			'organization.manage.workspaceOwnerHint' => '這裡只顯示你擁有的工作區；企業層級動作（新增工作區、設為預設）需企業擁有者／管理員。',
			'organization.manage.forbiddenTitle' => '無管理權限',
			'organization.manage.forbiddenBody' => '企業管理僅對企業擁有者與管理員開放；需要時請聯絡管理員調整你的角色。',
			'organization.manage.workspaceSection' => '工作區',
			'organization.manage.createWorkspace' => '新增工作區',
			'organization.manage.workspaceNameHint' => '工作區名稱',
			'organization.manage.workspaceEmpty' => '尚無工作區',
			'organization.manage.workspaceEmptyHint' => '目前企業下還沒有你加入的工作區，可用右上方新增。',
			'organization.manage.workspaceScopeNote' => '這裡只列出你已加入的工作區；同企業內你未加入的工作區不會出現。',
			'organization.manage.defaultBadge' => '預設工作區',
			'organization.manage.notDefaultBadge' => '非預設',
			'organization.manage.archivedBadge' => '已封存',
			'organization.manage.ownerBadge' => '我是擁有者',
			'organization.manage.memberBadge' => '我是成員',
			'organization.manage.setDefault' => '設為預設工作區',
			'organization.manage.archiveWorkspace' => '封存工作區',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => '封存「${name}」？',
			'organization.manage.archiveWorkspaceBody' => '封存後該工作區進入唯讀，其群與頻道一併停寫；若它是企業預設工作區，請先指定替代工作區。封存可還原。',
			'organization.manage.restoreWorkspace' => '還原工作區',
			'organization.manage.resourceSection' => '群與頻道',
			'organization.manage.resourceNeedsWorkspace' => '需要先有工作區，才能治理群與頻道。',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => '載入失敗：${err}',
			'organization.manage.retry' => '重試',
			'organization.manage.groupSection' => '企業群',
			'organization.manage.createGroup' => '新增群',
			'organization.manage.creationRecoveryUnavailable' => '建立結果未知，請稍後重試',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => '群組已建立（ID：${gid}），名稱未儲存',
			'organization.manage.groupNameHint' => '群名稱',
			'organization.manage.groupEmpty' => '尚無企業群',
			'organization.manage.groupMembers' => ({required Object count}) => '成員 ${count}',
			'organization.manage.dissolveGroup' => '解散群',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => '解散「${name}」？',
			'organization.manage.dissolveGroupBody' => '解散不可還原；成員關係會終止，但歷史訊息與稽核記錄保留。',
			'organization.manage.channelSection' => '企業頻道',
			'organization.manage.createChannel' => '新增頻道',
			'organization.manage.channelNameHint' => '頻道名稱',
			'organization.manage.channelPolicyNote' => '企業頻道固定為「免費 + 非公開」：不進入公開探索，成員經工作區訂閱。',
			'organization.manage.channelEmpty' => '尚無企業頻道',
			'organization.manage.channelSubscribers' => ({required Object count}) => '訂閱 ${count}',
			'organization.manage.createChannelFailed' => '頻道建立失敗',
			'organization.manage.archiveChannel' => '封存頻道',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => '封存「${name}」？',
			'organization.manage.archiveChannelBody' => '封存後頻道退出公開面，成員不再看到；封存可還原。',
			'organization.manage.restoreChannel' => '還原',
			'organization.manage.archivedChannelSection' => '已封存頻道',
			'organization.contactEntry.browserEntry' => '進入通訊錄',
			'organization.contactEntry.loadFailed' => '企業資訊載入失敗',
			'organization.hub.sectionResources' => '企業資源',
			'organization.hub.sectionAdmin' => '管理員區',
			'organization.hub.zoneMembers' => '成員',
			'organization.hub.zoneMembersDesc' => '企業通訊錄 · 按部門瀏覽',
			'organization.hub.zoneDepartments' => '部門',
			'organization.hub.zoneDepartmentsDesc' => '部門目錄與層級',
			'organization.hub.zoneGroups' => '群',
			'organization.hub.zoneGroupsDesc' => '企業群 · 經企業管理查看',
			'organization.hub.zoneChannels' => '頻道',
			'organization.hub.zoneChannelsDesc' => '企業頻道 · 經企業管理查看',
			'organization.hub.zoneTools' => '工具',
			'organization.hub.zoneToolsDesc' => '工作區 · 項目與協作',
			'organization.hub.zoneOrgTools' => '企業協作工具',
			'organization.hub.zoneOrgToolsDesc' => '本企業已授權的工作區專案與任務',
			'organization.hub.adminMembers' => '成員治理',
			'organization.hub.adminMembersDesc' => '角色調整 · 移除成員',
			'organization.hub.adminInvitations' => '邀請管理',
			'organization.hub.adminInvitationsDesc' => '邀請建立與撤銷',
			'organization.hub.adminManage' => '企業管理',
			'organization.hub.adminManageDesc' => '工作區 · 群 · 頻道治理',
			'organization.hub.adminCsGovernance' => '客服治理',
			'organization.hub.adminCsGovernanceDesc' => '席位額度 · 坐席啟停',
			'organization.wsMembers.title' => ({required Object ws}) => '工作區成員 · ${ws}',
			'organization.wsMembers.invite' => '邀請成員',
			'organization.wsMembers.inviteHint' => '經既有嚮導選擇聯絡人發出邀請（僅工作區所有者）',
			'organization.wsMembers.readOnlyHint' => '目前唯讀；寫操作僅工作區所有者可用',
			'organization.wsMembers.memberCount' => ({required Object count}) => '成員 ${count}',
			'organization.wsMembers.notFound' => '工作區不存在或你無權查看',
			'organization.wsMembers.roleOwner' => '所有者',
			'organization.wsMembers.roleMember' => '成員',
			'organization.wsMembers.roleGuest' => '訪客',
			'organization.wsMembers.changeRole' => '更改角色',
			'organization.wsMembers.setRoleMember' => '設為成員',
			'organization.wsMembers.setRoleGuest' => '設為訪客',
			'organization.wsMembers.transferOwner' => '轉讓所有者',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => '轉讓「${name}」的所有者？',
			'organization.wsMembers.transferOwnerBody' => '轉讓後你不再是該工作區所有者，寫治理權限隨之移交給對方；新所有者可再轉回。',
			'organization.wsMembers.removeMember' => '移除成員',
			'organization.wsMembers.removeTitle' => ({required Object name}) => '移除「${name}」？',
			'organization.wsMembers.removeBody' => '移除後對方退出該工作區；若對方仍是專案所有者或有未完成任務，伺服器會拒絕並列出衝突。',
			'organization.wsMembers.archivedReadOnly' => '工作區已歸檔：成員治理寫操作已被伺服器停用。',
			'organization.tools.title' => '企業工具',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · 企業工具',
			'organization.tools.scopeNote' => '這裡只列出你已加入的本企業工作區與其專案；任務、里程碑等在專案詳情內。',
			'organization.tools.archivedNote' => '企業已歸檔：工具區唯讀。',
			'organization.tools.workspaceEmpty' => '暫無已加入的工作區',
			'organization.tools.workspaceEmptyHint' => '同企業內你未加入的工作區不會出現在這裡。',
			'organization.tools.projectCount' => ({required Object count}) => '專案 ${count}',
			'organization.tools.projectsEmpty' => '暫無專案',
			'organization.tools.projectsError' => ({required Object err}) => '專案載入失敗：${err}',
			'organization.tools.moreInWorkspaceShell' => '瀏覽全部工作區',
			'organization.tools.moreInWorkspaceShellHint' => '開啟全域工作區切換器（跨企業）。',
			'organization.chart.zoomIn' => '放大',
			'organization.chart.zoomOut' => '縮小',
			'organization.chart.fit' => '適應視窗',
			'organization.chart.expand' => '展開下級部門',
			'organization.chart.collapse' => '收起下級部門',
			'organization.chart.gestureHint' => '拖曳查看 · 雙指縮放',
			'organization.chart.directMembers' => ({required Object count}) => '本級 ${count} 人',
			'organization.experienceUi.switchSpace' => '切換空間',
			'organization.experienceUi.personalSpace' => '個人空間',
			'organization.experienceUi.enterpriseSpaces' => '企業空間',
			'organization.experienceUi.currentSpace' => '目前空間',
			'organization.experienceUi.enterpriseInfo' => '企業資料',
			'organization.experienceUi.collaborationSpace' => '協作空間',
			'organization.experienceUi.groupContent' => '群内容',
			'organization.experienceUi.groupCollaboration' => '群协作',
			'organization.experienceUi.defaultWorkspace' => '默认工作区',
			'organization.experienceUi.defaultAvailable' => '已设置',
			'organization.experienceUi.defaultUnknown' => '暂时无法获取',
			'organization.experienceUi.defaultHint' => '加入相应工作区后可进入，默认设置不会自动授予访问权限。',
			'organization.experienceUi.accountCheck' => '注销前检查',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => '工作区：${name}',
			'organization.experienceUi.noIntro' => '暫無簡介',
			'organization.experienceUi.cleanupRecordLabel' => '記錄',
			'organization.experienceUi.cleanupResourcesTruncated' => '僅顯示前 20 條，處理後請重新整理檢查剩餘項。',
			'organization.experienceUi.openPersonalTalkRecords' => '檢視個人面聊記錄',
			'organization.experienceUi.talkRecordCleanupPendingBody' => '記錄已刪除，檔案清理尚未完成。可檢視真實進度；保留規則或處理保護不能被手動跳過。',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => '錄音檔案仍在清理',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => '請先移交企業面聊記錄的管理責任。移交不會自動解除歷史身分引用。',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => '企業面聊記錄尚未移交',
			'organization.experienceUi.talkRecordPersonalPendingBody' => '請先處理個人面聊記錄，再重新檢查註銷條件。',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => '個人面聊記錄待處理',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => '歷史記錄仍引用此身分，目前無法完成註銷。移交記錄不保證解除這些引用。',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => '歷史身分引用待核查',
			'organization.experienceUi.unknownBlockerTitle' => '還有待處理事項',
			'organization.experienceUi.viewTalkRecordCleanup' => '檢視清理進度',
			'passport.loginHistoryToggle' => '展開歷史登入記錄',
			'passport.hintEmail' => '請輸入郵箱',
			'passport.hintMobile' => '請輸入手機號碼',
			'passport.hintPassword' => '請輸入密碼',
			'passport.hintVerifyCode' => '請輸入驗證碼',
			'passport.getVerifyCode' => '獲取驗證碼',
			'passport.oneKeyLogin' => '一鍵登入',
			'passport.qrCodeExpired' => '二維碼已過期，請重新掃碼',
			'passport.qrCodeUsed' => '此二維碼已使用',
			'passport.qrLoginCancelled' => '登入已取消',
			'passport.qrLoginConfirming' => '登入中...',
			'passport.qrLoginCancelledByMe' => '已取消登入',
			'passport.qrConnecting' => '連線中...',
			'passport.qrWebLoginTitle' => 'Web 端登入確認',
			'passport.qrWebLoginDesc' => '請確認是否在 Web 端登入此帳號',
			'passport.qrLoginAction' => '確認登入',
			'passport.qrLoginLoggedIn' => '已登錄',
			'passport.qrLoginSuccess' => '登入成功',
			'passport.alipayNotSupportedWeb' => 'Web 平台不支援支付寶登入',
			'passport.oneKeyNotSupportedWeb' => 'Web 平台不支援一鍵登入功能',
			'passport.oneKeyInitFailed' => '一鍵登入服務初始化失敗，請稍後重試',
			'passport.oneKeyNoSimCard' => '目前網路環境不支援，或手機沒有綁定電話卡',
			'passport.cannotGetScreenSize' => '無法取得螢幕尺寸',
			'passport.oneKeyFailedRetry' => '一鍵登入失敗，請檢查網路後重試',
			'splash.slogan' => '暢所欲言，自在溝通',
			'talkRecord.uploadProgressRegister' => '準備上傳',
			'talkRecord.uploadProgressUpload' => '上傳音訊',
			'talkRecord.uploadProgressConfirm' => '確認音訊',
			'talkRecord.uploadProgressSubmitting' => '提交儲存',
			'talkRecord.uploadProgressCompleted' => '已提交，等待音訊處理',
			'talkRecord.uploadProgressFailed' => '上傳未完成，可重試',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => '已確認 ${confirmed}/${total} 段',
			'talkRecord.aiServicesTitle' => 'AI 服務',
			'talkRecord.aiServicesSubtitle' => '使用你自己的 API 帳戶，費用由供應商收取。',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => '智譜 GLM-5.3-Flash',
			'talkRecord.aiMinimaxPurpose' => '音訊轉文字與臨時說話人標籤',
			'talkRecord.aiZhipuPurpose' => '摘要草稿、決定與待辦事項',
			'talkRecord.aiConfigured' => '本裝置已設定',
			'talkRecord.aiNotConfigured' => '尚未設定',
			'talkRecord.aiLoading' => '正在讀取本裝置設定…',
			'talkRecord.aiDeviceOnlyNotice' => 'Key 僅加密儲存在目前帳號的本裝置，不上傳 IMBoy、不參與雲端備份或換機移轉。換裝置需重新輸入。',
			'talkRecord.aiEnterprisePolicyNotice' => '設定 Key 不代表已授權對外處理。企業錄音仍需企業政策允許，傳送前還需本次處理同意。',
			'talkRecord.aiMaxNotice' => '使用另行計費的智譜通用 API。Coding Plan 年度 Max 不保證涵蓋此處費用；轉寫文字會傳送至智譜。',
			'talkRecord.aiAudioExternalNotice' => '轉寫會將音訊傳送至 MiniMax，可能產生費用。每次最多 500 秒及 50 MB，由處理流程檢查及分段。',
			'talkRecord.aiValidationNotice' => '儲存不會驗證 Key 或傳送音訊與文字。實際驗證可能計費，需另行確認。',
			'talkRecord.aiAccountChanged' => '帳號或部署已變更，請返回後重新進入。本頁輸入已清空。',
			'talkRecord.aiCredentialChanged' => '本裝置設定已變更或尚未完成，請重新輸入並儲存，或返回後重試。',
			'talkRecord.aiInvalidKey' => '請輸入 16～4096 個非空白 ASCII 字元，不含換行或控制字元。',
			'talkRecord.aiStorageFailed' => '無法讀寫本裝置安全儲存，設定尚未確認。請重試；不會改用明文儲存。',
			'talkRecord.aiUnsupportedPlatform' => '此平台尚未驗證本裝置安全儲存，暫不支援儲存 Key。',
			'talkRecord.aiKeyPlaceholder' => '輸入 API Key',
			'talkRecord.aiReplacePlaceholder' => '輸入新的 API Key，不回填已有金鑰',
			'talkRecord.aiSaveAction' => '儲存在本裝置',
			'talkRecord.aiReplaceAction' => '替換本裝置金鑰',
			'talkRecord.aiDeleteAction' => '刪除本裝置金鑰',
			'talkRecord.aiSaving' => '正在儲存…',
			'talkRecord.aiSaved' => '已儲存在本裝置，尚未驗證 Key。',
			'talkRecord.aiDeleted' => '已刪除本裝置設定，錄音與既有結果保留。',
			'talkRecord.aiReplaceTitle' => '替換本裝置金鑰？',
			'talkRecord.aiReplaceNotice' => '僅替換目前帳號在本裝置的此服務設定，不影響其他帳號或已儲存記錄。',
			'talkRecord.aiDeleteTitle' => '刪除本裝置金鑰？',
			'talkRecord.aiDeleteNotice' => '停止此服務的新請求。既有錄音和結果保留；已傳送至供應商的請求無法撤回。',
			'talkRecord.aiCancel' => '取消',
			'talkRecord.aiDoubaoTitle' => '豆包語音 2.0',
			'talkRecord.aiDoubaoPurpose' => '錄音轉寫與臨時說話人標籤',
			'talkRecord.aiDoubaoExternalNotice' => '轉寫時音訊會傳送至火山引擎豆包語音，費用由供應商收取。僅設定本裝置 API Key；不會沿用 MiniMax 金鑰。',
			'talkRecord.aiDoubaoPendingNotice' => '豆包轉寫流程尚未接通，目前僅可儲存裝置設定。儲存不代表連線已驗證或可以開始轉寫。',
			'talkRecord.aiProviderPending' => '供應商仍在處理，進度已儲存。稍後繼續查詢，不會重新提交錄音。',
			'talkRecord.aiProviderCancel' => '停止此轉寫',
			'talkRecord.aiProviderCancelNotice' => '將撤銷 IMBoy 的來源與操作授權；無法保證供應商停止處理或退款。',
			'talkRecord.aiProviderResubmit' => '重新提交錄音',
			'talkRecord.aiProviderResubmitNotice' => '將建立新的轉寫，可能重複計費。原請求保留。確認重新提交並同意本次處理？',
			'talkRecord.aiProviderCancelled' => '轉寫已停止，已有錄音保留。',
			'talkRecord.aiProviderResumePreparation' => '繼續準備轉寫',
			'talkRecord.aiProviderResumeNotice' => '原任務尚未提交至供應商。本次將重新準備音訊來源，確認後依目前權限與處理同意繼續。',
			'talkRecord.actionDelete' => '刪除記錄',
			'talkRecord.actionExport' => '匯出文字',
			'talkRecord.actionPendingIntegration' => '該操作待後續版本接入（分享/匯出/刪除由對應模組聯調後開放），目前建置僅提供入口。',
			'talkRecord.actionShare' => '分享管理',
			'talkRecord.aiAsrOptionalNotice' => 'AI 轉寫為可選功能，目前可使用已設定的 MiniMax。僅錄音無需任何 AI Key。',
			'talkRecord.aiAsrProvider' => '轉寫服務',
			'talkRecord.aiProcessSummarize' => '本裝置整理摘要 / 繼續',
			'talkRecord.aiProcessTranscribe' => '本裝置轉寫 / 繼續',
			'talkRecord.aiProcessingBalance' => '供應商餘額不足。已保留進度並停止，不自動重發。',
			'talkRecord.aiProcessingComplete' => '處理結果已提交，請核對原文與摘要草稿。',
			'talkRecord.aiProcessingConsent' => 'App 僅在前台繼續提交和查詢。供應商受理後可能在離開 App 後繼續處理並計費。每步重驗權限和本次同意。已有供應商任務 ID 時只查詢；無 ID 且結果未知時停止，不自動重新提交。本機提示不能保證帳戶費用上限。',
			'talkRecord.aiProcessingKeyInvalid' => '供應商拒絕 Key。請在設定 → AI 服務核對本裝置設定；已停止，不自動重發。',
			'talkRecord.aiProcessingRunning' => '正在本裝置處理，請保持此頁開啟。',
			'talkRecord.aiProcessingStopped' => '處理已停止，錄音保留。請核對本裝置 Key、權限、設定和輸入；若已外發但結果未確認，不會自動重複呼叫。',
			'talkRecord.aiProcessingUnknown' => '供應商結果未知，可能已計費。已停止外發；需人工核對費用與原執行，不能直接重發。',
			'talkRecord.aiUnknownRecoveryConfirm' => '已核對，接受可能重複扣費',
			'talkRecord.aiUnknownRecoveryIntents' => '塊序號 / 未知請求編號',
			'talkRecord.aiUnknownRecoveryNotice' => '無法核實下列舊請求的結果與費用，可能已經扣費。確認後為同一任務建立新執行，僅重新請求未確認塊，可能重複扣費；舊未知事實與結果會保留。取消不會發送恢復請求。',
			'talkRecord.aiUnknownRecoveryRun' => '原執行',
			'talkRecord.aiUnknownRecoveryTitle' => '核對未知執行並重新請求',
			'talkRecord.barControlsUnavailable' => '錄音控制由錄音模組提供，目前建置為佔位展示',
			'talkRecord.barExpandHint' => '檢視錄音狀態',
			'talkRecord.barInterrupted' => '錄音已中斷 · 恢復需手動繼續',
			'talkRecord.barOriginOrgFallback' => '企業空間',
			'talkRecord.barOriginPersonal' => '個人空間',
			'talkRecord.barOriginPrefix' => '來自',
			'talkRecord.barPaused' => '已暫停，不計入錄音時長',
			'talkRecord.barRecording' => '正在錄音 · 本機分段儲存',
			'talkRecord.changeConfirmAction' => '確認更改',
			'talkRecord.changeConfirmClearParticipants' => '不適用於新位置的參與者選擇將被清空',
			'talkRecord.changeConfirmKeepTitle' => '已填寫的標題與筆記會保留',
			'talkRecord.changeConfirmRecheck' => '處理方式將按新位置的能力重新校驗',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => '將儲存到：${name}',
			'talkRecord.changeConfirmTitle' => '更改儲存位置',
			'talkRecord.cleanupBlockedHoldBody' => '記錄已刪除，附件受合法保留（Hold）保護；Hold 解除後繼續清理。',
			'talkRecord.cleanupBlockedHoldTitle' => '受 Hold 保護',
			'talkRecord.cleanupBlockedRetentionBody' => '記錄已刪除，附件受留存規則保護；留存期結束後繼續清理。',
			'talkRecord.cleanupBlockedRetentionTitle' => '留存期未到',
			'talkRecord.cleanupCompleteBody' => '記錄與附件均已清理完成。',
			'talkRecord.cleanupCompleteTitle' => '清理完成',
			'talkRecord.cleanupFailedBody' => '附件清理未完成。請重新整理檢視狀態；符合條件時可重試清理。',
			'talkRecord.cleanupFailedTitle' => '清理失敗',
			'talkRecord.cleanupNoneBody' => '記錄尚未進入清理流程。',
			'talkRecord.cleanupNoneTitle' => '未提交清理',
			'talkRecord.cleanupPendingBody' => '已提交清理佇列；排隊成功不代表附件位元組已刪除。',
			'talkRecord.cleanupPendingTitle' => '清理進行中',
			'talkRecord.cleanupProcessorUnconfirmed' => '處理任務仍在停止或核查，尚未確認臨時音訊副本已清理。請重新整理檢視進度。',
			'talkRecord.cleanupRetainedBody' => '部分附件仍受其他合法業務引用，暫不實體刪除。',
			'talkRecord.cleanupRetainedTitle' => '附件仍受其他業務引用',
			'talkRecord.cleanupRetryAccepted' => '已提交重試，正在讀取最新清理狀態；排隊不代表附件已刪除。',
			'talkRecord.cleanupRetryAction' => '重試清理',
			'talkRecord.cleanupRetryFailedBody' => '重試清理失敗，請稍後再次重試。',
			'talkRecord.cleanupRetryPartial' => '僅重試已耗盡且允許清理的附件；仍受保護的附件會繼續保留。',
			'talkRecord.cleanupRetryProtected' => '附件仍受保全、留存或其他有效引用保護，無法強制清理。',
			'talkRecord.cleanupRetryReconcile' => '核對同一重試請求',
			'talkRecord.cleanupRetryRefreshFailed' => '未能讀取最新狀態，請重新整理核對。',
			'talkRecord.cleanupRetryUnavailable' => '暫無法確認清理重試權限，請重新整理狀態。',
			'talkRecord.cleanupRetryUnknown' => '提交結果尚未確認。請先重新整理核對；再次提交會重用同一請求。',
			'talkRecord.cleanupRetryWaiting' => '尚未達到可重試條件。上傳能力或其他引用失效後，請重新整理狀態。',
			'talkRecord.cleanupRetrying' => '重試中…',
			'talkRecord.cleanupUnknownBody' => '暫未能取得清理狀態，可重新整理重試。',
			'talkRecord.cleanupUnknownTitle' => '清理狀態未知',
			'talkRecord.cleanupWriteOutcomeUnknown' => '附件寫入結果尚未確認，清理暫未完成。系統會保留保護狀態，由維運人員核查；可重新整理檢視進度。',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '已選 ${count} 人',
			'talkRecord.collabParticipantsEmpty' => '未選擇參與者',
			'talkRecord.collabParticipantsLabel' => '參與者',
			'talkRecord.collabParticipantsUnavailable' => '參與者目錄待接入；可建立記錄後再授權共享。',
			'talkRecord.collabSectionSubtitle' => '選填，僅對企業記錄生效',
			'talkRecord.collabSectionTitle' => '協作資訊',
			'talkRecord.confirmProcessingUpload' => '同意處理並上傳',
			'talkRecord.contextOrgFallback' => '目前企業',
			'talkRecord.contextPersonal' => '個人空間',
			'talkRecord.contextSectionTitle' => '目前空間',
			'talkRecord.createRecord' => '建立記錄',
			'talkRecord.deleteBackToList' => '返回列表',
			'talkRecord.deleteCleanupSectionTitle' => '附件清理狀態',
			'talkRecord.deleteConfirmAction' => '刪除',
			'talkRecord.deleteConfirmBodyPoint1' => '刪除後不再展示記錄正文與摘要。',
			'talkRecord.deleteConfirmBodyPoint2' => '刪除會先撤銷所有人的存取權；已匯出或儲存的副本無法收回。',
			'talkRecord.deleteConfirmBodyPoint3' => '附件按留存規則與引用情況清理；提交清理不代表位元組已立即刪除。',
			'talkRecord.deleteConfirmDialogContent' => '刪除後不再展示正文；已匯出或儲存的副本無法收回。',
			'talkRecord.deleteConfirmTitle' => '確認刪除這條記錄？',
			'talkRecord.deleteConflictHint' => '記錄已被他人更新，請重新整理後重試。',
			'talkRecord.deleteDeleting' => '刪除中…',
			'talkRecord.deleteFailedBody' => '刪除失敗，請稍後重試。',
			'talkRecord.deleteOnlyOwner' => '只有建立者可以刪除記錄。',
			'talkRecord.deleteRefreshStatus' => '重新整理清理狀態',
			'talkRecord.deleteStatusFixtureHint' => '元件階段：清理狀態來自 fixture 範例，真實清理進度待聯調。',
			'talkRecord.deleteStatusNoContentHint' => '記錄內容已不再展示。',
			'talkRecord.deleteStatusTitle' => '記錄已刪除',
			'talkRecord.deleteTitle' => '刪除記錄',
			'talkRecord.detailNoSpeechBody' => '錄音已保留。本次錄音中沒有可轉寫的語音內容。',
			'talkRecord.detailNoSpeechTitle' => '未偵測到可轉寫語音',
			'talkRecord.detailRecordOnlyBody' => '未請求轉寫，暫無原文與摘要；錄音可回聽，會後可升級轉寫。',
			'talkRecord.detailRecordOnlyTitle' => '本次記錄僅儲存錄音',
			'talkRecord.detailTranscribeFailedBodyEditor' => '轉寫失敗，錄音仍可回聽。你可重試轉寫。',
			'talkRecord.detailTranscribeFailedBodyViewer' => '轉寫失敗，錄音仍可回聽。請聯絡建立者重試。',
			'talkRecord.detailTranscribeFailedTitle' => '轉寫失敗',
			'talkRecord.detailTranscribeRetry' => '重試轉寫',
			'talkRecord.detailTranscribingBody' => '原文產生後會在此展示；處理中不顯示預計完成時間。',
			'talkRecord.detailTranscribingTitle' => '轉寫處理中',
			'talkRecord.durationLabel' => '時長',
			'talkRecord.emptyNeverCreatedSubtitle' => '面對面溝通後，在這裡儲存錄音與轉寫',
			'talkRecord.emptyNeverCreatedTitle' => '還沒有面聊記錄',
			'talkRecord.emptyNoMatchSubtitle' => '目前篩選或搜尋詞下沒有結果，可調整後重試',
			'talkRecord.emptyNoMatchTitle' => '沒有符合的記錄',
			'talkRecord.entrySubtitleOrg' => '會議與面談的團隊協作記錄',
			'talkRecord.entrySubtitlePersonal' => '面對面溝通的錄音與轉寫記錄',
			'talkRecord.entryTitle' => '面聊記錄',
			'talkRecord.exportBlockedInstancePolicy' => '目前實例未開啟匯出能力，暫不能匯出。',
			'talkRecord.exportBlockedNoGrant' => '你目前的角色沒有被授予匯出權限；匯出需建立者授權或策略允許。',
			'talkRecord.exportBlockedOrgPolicy' => '匯出已被企業策略停用，暫不能匯出。',
			'talkRecord.exportBlockedUnknown' => '未能確認目前匯出策略，暫不能匯出。',
			'talkRecord.exportCapabilitySectionTitle' => '匯出能力',
			'talkRecord.exportConflictHint' => '記錄已被他人更新，請重新整理後重試。',
			'talkRecord.exportDownload' => '儲存匯出檔案',
			'talkRecord.exportDownloadCancelled' => '已取消儲存，可再次儲存。',
			'talkRecord.exportDownloadFailed' => '下載或儲存失敗，可重試',
			'talkRecord.exportDownloadReady' => '檔案已儲存；這是獨立副本，撤銷權限不會刪除該副本。',
			'talkRecord.exportDownloading' => '正在下載並準備儲存…',
			'talkRecord.exportExpiredBody' => '下載連結已過期，請重新產生匯出。',
			'talkRecord.exportExpiredTitle' => '匯出已到期',
			'talkRecord.exportExpiresAt' => ({required Object date}) => '有效期至 ${date}',
			'talkRecord.exportFailedBody' => '產生匯出失敗，可重試。',
			'talkRecord.exportFixtureHint' => '元件階段：下載連結為 fixture 範例，不產生真實檔案。',
			'talkRecord.exportFormatHint' => '匯出僅包含文字內容，不包含音訊與未授權參與者資訊。',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => '匯出格式',
			'talkRecord.exportFormatTxt' => '純文字 .txt',
			'talkRecord.exportGenerate' => '產生匯出',
			'talkRecord.exportGenerating' => '產生中…',
			'talkRecord.exportIndependentCopyAck' => '我已了解匯出的獨立副本無法收回',
			'talkRecord.exportIndependentCopyBody' => '匯出產生的是獨立副本；產生後無法透過刪除記錄或撤銷權限收回。',
			'talkRecord.exportIndependentCopyTitle' => '獨立副本提示',
			'talkRecord.exportQueuedBody' => '已提交產生請求；排隊不代表已產生完成，可稍後重新整理狀態。',
			'talkRecord.exportQueuedTitle' => '匯出排隊中',
			'talkRecord.exportReadyBody' => '可下載匯出檔案；下載連結短期有效，到期後需重新產生。',
			'talkRecord.exportReadyTitle' => '匯出已就緒',
			'talkRecord.exportRefreshState' => '重新整理狀態',
			'talkRecord.exportRegenerate' => '重新產生',
			'talkRecord.exportRemaining' => ({required Object minutes}) => '剩餘約 ${minutes} 分鐘',
			'talkRecord.exportTitle' => '匯出文字',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => '標題',
			'talkRecord.fieldTitlePlaceholder' => '選填，方便日後查找',
			'talkRecord.filterAll' => '全部',
			'talkRecord.filterOwned' => '我建立',
			'talkRecord.filterShared' => '共享給我',
			'talkRecord.grantEditCandidateEmpty' => '沒有可授權的候選人',
			'talkRecord.grantEditCandidateSearchHint' => '搜尋姓名或帳號',
			'talkRecord.grantEditCandidateSection' => '選擇要授權的人',
			'talkRecord.grantEditCandidatesUnavailable' => '候選目錄暫不可用，請稍後重試。',
			'talkRecord.grantEditConflict' => '授權已被他人更新，請返回重新整理名單後重試；你的設定已保留。',
			'talkRecord.grantEditExpiresHint' => '可選；設定後對方到期自動失去存取權。',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => '${date} 到期',
			'talkRecord.grantEditExpiresSectionTitle' => '到期時間',
			'talkRecord.grantEditExportBlockedOrg' => '匯出已被企業策略停用，不能在授權中開啟。',
			'talkRecord.grantEditExportBlockedUnknown' => '未能確認目前匯出策略，暫不能開啟匯出。',
			'talkRecord.grantEditExportSectionTitle' => '允許匯出',
			'talkRecord.grantEditGranteeLabel' => '被授權人',
			'talkRecord.grantEditRoleEditorHint' => '可校對原文與發言人、編輯共享筆記；不能管理分享或刪除。',
			'talkRecord.grantEditRoleSectionTitle' => '角色',
			'talkRecord.grantEditRoleViewerHint' => '可檢視記錄與回聽音訊，不能修改內容。',
			'talkRecord.grantEditSave' => '儲存權限',
			'talkRecord.grantEditSaveFailed' => '儲存失敗，請稍後重試；你的設定已保留。',
			'talkRecord.grantEditSaving' => '處理中…',
			'talkRecord.grantEditTitle' => '編輯權限',
			'talkRecord.grantEditTitleNew' => '新增授權',
			'talkRecord.invalidBack' => '返回',
			'talkRecord.invalidBody' => '該內容目前無法檢視，可能不存在或你沒有檢視權限。',
			'talkRecord.invalidTitle' => '暫時無法檢視',
			'talkRecord.keepRecordingLocal' => '暫不處理，保留本機',
			'talkRecord.listTitle' => '面聊記錄',
			'talkRecord.loadFailedAction' => '重試',
			'talkRecord.loadFailedTitle' => '記錄載入失敗',
			'talkRecord.localDraftBadge' => '本機草稿',
			'talkRecord.markDefaultText' => '手動重點',
			'talkRecord.markPillPrefix' => '重點',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => '單條錄音最長 ${minutes} 分鐘',
			'talkRecord.micDeniedMessage' => '面聊記錄需要使用麥克風錄製現場聲音。目前權限被拒絕，可重試或在系統設定中開啟。',
			'talkRecord.micDeniedTitle' => '需要麥克風權限',
			'talkRecord.micOpenSettings' => '前往設定',
			'talkRecord.micRetry' => '重試',
			'talkRecord.microphoneStopUnconfirmed' => '錄音停止尚未確認，請重試停止；若仍失敗，請關閉應用並檢查系統麥克風指示。',
			'talkRecord.moreActionsCancel' => '取消',
			'talkRecord.moreActionsTitle' => '更多操作',
			'talkRecord.notesCancel' => '取消',
			'talkRecord.notesConflictHint' => '筆記已被他人更新，請重新整理後重試；目前輸入已保留。',
			'talkRecord.notesEditAction' => '編輯',
			'talkRecord.notesEmpty' => '暫無補充筆記',
			'talkRecord.notesFailedHint' => '儲存失敗，請稍後重試；目前輸入已保留。',
			'talkRecord.notesPlaceholder' => '補充會議結論、背景資訊等',
			'talkRecord.notesReadonlyHint' => '隨記錄共享，目前為唯讀。',
			'talkRecord.notesSave' => '儲存筆記',
			'talkRecord.notesSavedHint' => '筆記已儲存',
			'talkRecord.notesSharedHint' => '隨記錄共享，所有可檢視本記錄的人可見。',
			'talkRecord.notesTitle' => '共享補充筆記',
			'talkRecord.noticeCheckbox' => '我已告知現場參與者本次錄音及其處理方式',
			'talkRecord.noticeHint' => '開始錄音前需先確認已告知',
			'talkRecord.notificationRequiredMessage' => '為保持背景錄音可見，請允許應用通知，並在系統設定中開啟錄音通知頻道。開啟後返回此頁重試；本次尚未開始錄音。',
			'talkRecord.notificationRequiredTitle' => '開啟錄音通知',
			'talkRecord.openNotificationSettings' => '前往通知設定',
			'talkRecord.participantsAddGuest' => '新增來賓',
			'talkRecord.participantsConflict' => '名單已更新，已重新整理為最新內容。請檢查後重新編輯。',
			'talkRecord.participantsGuestLabel' => '來賓名稱或標籤',
			'talkRecord.participantsInfoHint' => '參與者僅用於記錄實際參加人員，不會自動共享記錄，也不代表已核實發言人。',
			'talkRecord.participantsInvalid' => '請選擇最多100人；來賓標籤須為1–120字且不重複。人員資格可能已變更，請檢查名單。',
			'talkRecord.participantsNoResults' => '沒有符合的聯絡人或同事，請嘗試搜尋。',
			'talkRecord.participantsRemove' => '移除參與者',
			'talkRecord.participantsSaveFailed' => '未能確認儲存結果，目前選擇已保留；請重試或重新整理。',
			'talkRecord.playbackPauseLabel' => '暫停',
			'talkRecord.playbackPlayLabel' => '播放',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => '播放進度 ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => '播放工作階段不可用，可重試',
			'talkRecord.playbackUnavailable' => '目前無回放權限',
			'talkRecord.prepareTitle' => '新建面聊記錄',
			'talkRecord.processingReasonLoadFailed' => '未能取得處理能力，本次按僅錄音處理。',
			'talkRecord.processingReasonQuota' => '轉寫配額暫不可用，本次僅儲存錄音；錄音不受影響。',
			'talkRecord.processingReasonUnavailable' => '目前實例未設定轉寫服務，本次僅儲存錄音。',
			'talkRecord.processingRecordOnly' => '僅錄音',
			'talkRecord.processingRecordOnlyHint' => '僅儲存錄音，可隨時回聽；會後可在詳情頁升級轉寫。',
			'talkRecord.processingRecoveryHint' => '處理告知或處理器設定已更新。確認後按下方目前版本上傳並執行原先選擇的處理方式；不改變錄音時的歷史告知。',
			'talkRecord.processingRecoveryTitle' => '確認錄音處理',
			'talkRecord.processingRecoveryUnavailable' => '目前處理器不可用。錄音將保留在本機，恢復後可再次上傳。',
			'talkRecord.processingSectionTitle' => '處理方式',
			'talkRecord.processingSummarize' => '轉寫並摘要',
			'talkRecord.processingTranscribe' => '轉寫文字',
			'talkRecord.recordingUnavailableMessage' => '請檢查是否有未結束的錄音、麥克風權限和本機儲存空間。草稿及已有分段已保留。',
			'talkRecord.recordingUnavailableTitle' => '暫時無法開始錄音',
			'talkRecord.resultBack' => '返回',
			'talkRecord.retentionPolicyLabel' => '儲存期限',
			'talkRecord.retryRecordingUpload' => '重試上傳',
			'talkRecord.returnToPlayback' => '回到播放位置',
			'talkRecord.roleEditor' => '編輯者',
			'talkRecord.roleEditorHint' => '你可校對原文與發言人、編輯共享筆記；分享與刪除由建立者管理。',
			'talkRecord.roleOwner' => '建立者',
			'talkRecord.roleViewer' => '讀者',
			'talkRecord.saveLocationEmpty' => '暫無可選的儲存位置',
			'talkRecord.saveLocationOrgSection' => '有權企業',
			'talkRecord.saveLocationPersonalSection' => '個人',
			'talkRecord.saveLocationTitle' => '儲存位置',
			'talkRecord.saveLocationWorkspaceOptional' => '不指定工作區',
			'talkRecord.saveToChangeAction' => '更改',
			'talkRecord.saveToSectionTitle' => '儲存到',
			'talkRecord.searchHint' => '搜尋面聊記錄',
			'talkRecord.segmentAdoptServer' => '採用伺服器稿',
			'talkRecord.segmentConflictBody' => '你的輸入已保留，可與伺服器最新稿對比後重新提交；儲存以你的輸入為準。',
			'talkRecord.segmentConflictTitle' => '版本衝突：原文已被他人修改',
			'talkRecord.segmentEditLabel' => '校對文字',
			'talkRecord.segmentEditPlaceholder' => '修改轉寫文字',
			'talkRecord.segmentEditTitle' => '片段校對',
			'talkRecord.segmentHumanEditedPill' => '人工修訂',
			'talkRecord.segmentListenLabel' => ({required Object time}) => '回聽 ${time}',
			'talkRecord.segmentOriginalLabel' => '原稿',
			'talkRecord.segmentResubmit' => '重新提交',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => '${speaker} 於 ${time} 的發言',
			'talkRecord.segmentSave' => '儲存校對',
			'talkRecord.segmentSaveFailed' => '儲存失敗，請稍後重試；輸入已保留。',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => '時間點 ${time}',
			'talkRecord.shareAddEntryOrg' => '新增同事',
			'talkRecord.shareAddEntryPersonal' => '新增聯絡人',
			'talkRecord.shareAddHintOrg' => '可授權目前企業內符合工作區權限的同事',
			'talkRecord.shareAddHintPersonal' => '可授權已有聯絡人',
			'talkRecord.shareAllowExportPill' => '可匯出',
			'talkRecord.shareCardSendCancelled' => '已取消傳送，未傳送新的卡片。',
			'talkRecord.shareCardSendFailed' => '傳送失敗，可重試',
			'talkRecord.shareCardSendPending' => '已加入傳送佇列，尚未收到伺服器確認；請在對話中檢視，重試不會重複建立訊息。',
			'talkRecord.shareCardSenderUnavailable' => '暫時無法開啟對話選擇器，請返回後重試。',
			'talkRecord.shareCardSending' => '處理中…',
			'talkRecord.shareCardSent' => '卡片已傳送（範例）',
			'talkRecord.shareConflictHint' => '授權已被他人更新，請重新整理後重試。',
			'talkRecord.shareEditorCannotManageAcl' => '編輯者不能管理分享權限或刪除記錄；如需調整，請聯絡建立者。',
			'talkRecord.shareEmptyBody' => '該記錄預設僅自己可見；明確授權後，對方才能檢視與回聽。',
			'talkRecord.shareEmptyTitle' => '尚未授權任何人',
			'talkRecord.shareExpiresPill' => ({required Object date}) => '有效期至 ${date}',
			'talkRecord.shareGrantEditAction' => '編輯',
			'talkRecord.shareGrantRevokeAction' => '撤銷',
			'talkRecord.shareGrantRoleEditor' => '可校對與編輯',
			'talkRecord.shareGrantRoleViewer' => '可檢視與回聽',
			'talkRecord.shareManageTitle' => '分享管理',
			'talkRecord.shareMyPermissionNone' => '你目前沒有這條記錄的授權資訊；分享由建立者管理。',
			'talkRecord.shareMyPermissionReadonly' => '你可以檢視與回聽本記錄；分享權限由建立者管理。',
			'talkRecord.shareMyPermissionTitle' => '我的權限',
			'talkRecord.shareOwnerRowHint' => '建立者始終可以檢視與管理分享',
			'talkRecord.shareOwnerRowLabel' => '我 · 建立者',
			'talkRecord.shareRevokeConfirmAction' => '撤銷',
			'talkRecord.shareRevokeConfirmBody' => '將無法繼續存取原記錄。已匯出或儲存的副本無法收回。',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => '撤銷 ${name} 的存取權限？',
			'talkRecord.shareRevokeFailedBody' => '撤銷失敗，請稍後重試。',
			'talkRecord.shareRevokeFailedTitle' => '未能撤銷',
			'talkRecord.shareRosterSectionTitle' => '誰可以檢視',
			'talkRecord.shareSaveFeedback' => '權限已儲存',
			'talkRecord.shareSendCard' => '傳送卡片',
			'talkRecord.shareSendCardHint' => '產生面聊記錄卡片傳送給同事；對方開啟時按其權限檢視。',
			'talkRecord.shareSendNeedsGrant' => '先新增授權，才能傳送分享卡片。',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => '目前記錄可見範圍：${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => '僅自己可見',
			'talkRecord.shareVisibilitySectionTitle' => '目前可見範圍',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => '已共享給 ${count} 人檢視',
			'talkRecord.speakerAnonymousPill' => '匿名',
			'talkRecord.speakerAudition' => '試聽片段',
			'talkRecord.speakerClaimConflict' => '該說話人已被他人認領，請建立者人工糾正。',
			'talkRecord.speakerClaimSelf' => '認領是我',
			'talkRecord.speakerDirectoryUnavailable' => '參與者目錄待接入，暫不能選擇同事；可先設定顯示名稱。',
			'talkRecord.speakerManualPill' => '人工標記',
			'talkRecord.speakerMarkColleague' => '標記同事',
			'talkRecord.speakerSelfClaimPill' => '本人認領',
			'talkRecord.speakerSetName' => '設定顯示名稱',
			'talkRecord.speakerSetNameConfirm' => '儲存',
			'talkRecord.speakerSetNameTitle' => '設定顯示名稱',
			'talkRecord.speakerSourceHint' => '該署名為人工標記或本人認領，不構成身分驗證。',
			'talkRecord.speakerUnknown' => '未知說話人',
			'talkRecord.speakersEntry' => '發言人校對',
			'talkRecord.speakersScopeHint' => '說話人設定只作用於本記錄；人工標記不等於本人認證，也不會建立聲紋檔案。',
			'talkRecord.speakersTitle' => '發言人校對',
			'talkRecord.startRecording' => '開始錄音',
			'talkRecord.statusAssembling' => '音訊合成中',
			'talkRecord.statusNoSpeech' => '未偵測到可轉寫語音',
			'talkRecord.statusRecordOnly' => '僅錄音',
			'talkRecord.statusRecording' => '錄音中',
			'talkRecord.statusTranscribeFailed' => '轉寫失敗，錄音仍可回聽',
			'talkRecord.statusTranscribeQueued' => '轉寫排隊中',
			'talkRecord.statusTranscribeReady' => '已轉寫',
			'talkRecord.statusTranscribeRunning' => '轉寫中',
			'talkRecord.statusUploadFailed' => '上傳失敗，可重試',
			'talkRecord.statusUploading' => '上傳中',
			'talkRecord.statusVerifying' => '上傳校驗中',
			'talkRecord.summaryActionsTitle' => '待辦草稿',
			'talkRecord.summaryAssigneeUnset' => '負責人未定',
			'talkRecord.summaryDecisionsTitle' => '討論重點',
			'talkRecord.summaryDraftBadge' => 'AI 整理草稿 · 使用前請核對',
			'talkRecord.summaryFailed' => '摘要產生失敗，可稍後重試。',
			'talkRecord.summaryJumpToSource' => '檢視原文出處',
			'talkRecord.summaryNoSource' => '尚無原文，暫不能產生摘要。',
			'talkRecord.summaryNotGenerated' => '已產生原文，尚未請求摘要。',
			'talkRecord.summaryQueued' => '摘要已排隊，產生後展示。',
			'talkRecord.summaryRunning' => '摘要整理中，產生後展示。',
			'talkRecord.summarySectionTitle' => '摘要',
			'talkRecord.summaryStaleBanner' => '原文或署名已更新，摘要可能過時',
			'talkRecord.summaryUnavailable' => '目前實例未設定摘要服務。',
			'talkRecord.tabSummary' => '摘要',
			'talkRecord.tabTranscript' => '原文',
			'talkRecord.transcriptEmpty' => '暫無原文片段',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '命中 ${count} 處，點選時間點回聽定位',
			'talkRecord.transcriptNoHit' => '沒有命中片段',
			'talkRecord.transcriptSearchHint' => '搜尋原文關鍵字',
			'talkRecord.transferBackToDetail' => '返回詳情',
			'talkRecord.transferCandidateEmpty' => '沒有符合條件的候選同事',
			'talkRecord.transferCandidateHint' => '候選為目前企業內符合工作區權限的同事；最終資格由伺服器裁決。',
			'talkRecord.transferCandidateSectionTitle' => '選擇新責任人',
			'talkRecord.transferConfirmAction' => '確認移交',
			'talkRecord.transferConfirmKeepOff' => '移交後你將不再保留檢視權限，也無法再管理這條記錄。',
			'talkRecord.transferConfirmKeepOn' => '移交後你保留檢視權限，但管理權歸新責任人。',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => '將把管理責任移交給：${name}',
			'talkRecord.transferConfirmTitle' => '確認移交管理責任？',
			'talkRecord.transferConflictHint' => '記錄已被他人更新，請重新整理後重試。',
			'talkRecord.transferCreatedByHint' => '建立者記錄保持不變；此動作與分享權限相互獨立。',
			'talkRecord.transferFailedBody' => '移交失敗，請稍後重試。',
			'talkRecord.transferKeepDefaultHint' => '預設不保留：移交後你將無法繼續存取這條記錄。',
			'talkRecord.transferKeepOnHint' => '保留後你仍可檢視與回聽，但分享與刪除由新責任人管理。',
			'talkRecord.transferKeepSectionTitle' => '原責任人存取',
			'talkRecord.transferKeepViewer' => '移交後保留我的檢視權限',
			'talkRecord.transferOnlyOwner' => '只有目前管理責任人可以移交管理責任。',
			'talkRecord.transferPersonalUnsupported' => '個人記錄暫不支援移交管理責任。',
			'talkRecord.transferScopeHint' => '移交僅變更管理責任人；記錄歸屬（企業與工作區）保持不變。',
			'talkRecord.transferSubmit' => '移交管理責任',
			'talkRecord.transferSubmitting' => '移交中…',
			'talkRecord.transferSuccessKeptAccess' => '你仍保留檢視權限；分享管理由新責任人負責。',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => '新責任人：${name}',
			'talkRecord.transferSuccessScopeUnchanged' => '記錄歸屬保持不變（企業與工作區不變）。',
			'talkRecord.transferSuccessTitle' => '管理責任已移交',
			'talkRecord.transferTitle' => '移交管理責任',
			'talkRecord.untitledRecord' => '未命名記錄',
			'talkRecord.uploadNoticeHint' => '請確認目前錄音告知。本次確認用於現在上傳；不會改寫錄音開始時的歷史確認，也不會更改儲存空間。',
			'talkRecord.uploadNoticeTitle' => '上傳前確認',
			'talkRecord.uploadRecording' => '上傳錄音',
			'talkRecord.visibilityOwnerOnly' => '僅自己可見',
			'talkRecord.visibilityShared' => '已共享',
			'welcome.step1Title' => '簡單連接',
			'welcome.step1Desc' => '體驗無縫溝通的樂趣。 隨時隨地，暢所欲言。',
			'welcome.step2Title' => '安全又私密',
			'welcome.step2Desc' => '端到端加密 保護你的個人時刻只屬於你自己。',
			'welcome.step3Title' => '準備探索？',
			'welcome.step3Desc' => '加入一個充滿活力的社區。 讓對話開始吧！',
			'welcome.next' => '下一個步驟',
			'welcome.getStarted' => '開始使用',
			'welcome.skip' => '跳過',
			'workspace.navOverview' => '總覽',
			'workspace.navProjects' => '專案',
			'workspace.navChannels' => '頻道',
			'workspace.navGroups' => '群組',
			'workspace.pickerTitle' => '我的工作區',
			'workspace.switchWorkspace' => '切換工作區',
			'workspace.pickerEmptyTitle' => '還沒有工作區',
			'workspace.pickerEmptySubtitle' => '建立一個工作區，3 分鐘開啟團隊協作（自動建立 Announcements 頻道與 General 群）',
			'workspace.archivedBadge' => '已封存',
			'workspace.emptyNoWorkspace' => '請先選擇或建立一個工作區',
			'workspace.experienceModePersonal' => '個人',
			'workspace.switchToPersonal' => '切換到個人',
			'workspace.createTitle' => '建立工作區',
			'workspace.createDesc' => '一次建立，自動完成：工作區、你（Owner 工作區成員身分）、Announcements 頻道與 General 群。全部成功或全部還原。',
			'workspace.createNameLabel' => '工作區名稱',
			'workspace.createNameHint' => '例如：官網改版專案小組',
			'workspace.createNameRequired' => '工作區名稱不能為空',
			'workspace.createSubmit' => '建立',
			'workspace.createEntry' => '建立工作區',
			'workspace.createSuccess' => '工作區建立成功',
			'workspace.createIdempotentHit' => '已存在同名工作區，直接進入',
			'workspace.createTemplateTitle' => '將自動初始化',
			'workspace.createTemplateChannel' => 'Announcements 頻道（你成為頻道發布者與訂閱者）',
			'workspace.createTemplateGroup' => 'General 群（你成為群成員）',
			'workspace.createTemplateOwner' => '你成為工作區 Owner（工作區成員）',
			'workspace.overviewTitle' => '總覽',
			'workspace.overviewResources' => '資源摘要',
			'workspace.overviewPinnedContent' => '頻道置頂內容',
			'workspace.overviewPinnedEmpty' => '頻道暫無置頂內容；群組公告不在此聚合（群組公告屬於各個群）',
			'workspace.overviewRecentFiles' => '最近檔案',
			'workspace.overviewRecentFilesEmpty' => '最近上傳的檔案會在此顯示；也可在各頻道內查看附件',
			'workspace.membersTitle' => '工作區成員',
			'workspace.membersCountLabel' => ({required Object count}) => '${count} 位成員',
			'workspace.membersEmpty' => '暫無工作區成員',
			'workspace.membersEmptySubtitle' => '邀請已註冊使用者成為工作區成員（Owner / Member / Guest）',
			'workspace.membersViewAll' => '查看所有',
			'workspace.projectsEmptyTitle' => '還沒有專案',
			'workspace.projectsEmptySubtitle' => '專案用於追蹤明確的交付目標；只有頻道和群組的社群型工作區同樣適用',
			'workspace.channelsEmptyTitle' => '還沒有工作區頻道',
			'workspace.channelsEmptySubtitle' => '頻道用於持續發布內容（公告/資料），討論請去群組',
			'workspace.channelTileSubtitle' => ({required Object count}) => '${count} 位訂閱者',
			'workspace.channelDetailTitle' => '頻道',
			'workspace.groupsEmptyTitle' => '你還沒有加入工作區群組',
			'workspace.groupsEmptySubtitle' => '群組是工作區裡的即時討論空間（聊天唯一入口）',
			'workspace.groupTileSubtitle' => ({required Object count}) => '${count} 位群成員',
			'workspace.inviteTitle' => '邀請工作區成員',
			'workspace.inviteDesc' => '僅支援邀請已註冊使用者；加入工作區不會自動入群或訂閱頻道——可同時加入 General 群，並發送 Announcements 頻道邀請',
			'workspace.inviteSearchHint' => '依使用者名稱 / 使用者 ID 搜尋',
			'workspace.inviteEntry' => '邀請工作區成員',
			'workspace.inviteJoinGroupOption' => '同時加入 General 群（成為群成員）',
			'workspace.inviteSubscribeChannelOption' => '同時發送 Announcements 頻道邀請',
			'workspace.inviteOptionUnavailable' => '找不到對應資源，此選項不可用',
			'workspace.inviteSubmit' => '發送邀請',
			'workspace.inviteResultsTitle' => '結果（三條獨立）',
			'workspace.inviteResultWorkspace' => '加入工作區（成為工作區成員）',
			'workspace.inviteResultGroup' => '加入 General 群（成為群成員）',
			'workspace.inviteResultChannel' => '發送 Announcements 頻道邀請（對方接受後成為訂閱者）',
			'workspace.resultIdle' => '未執行',
			'workspace.resultRunning' => '進行中',
			'workspace.resultSuccess' => '執行成功',
			'workspace.resultFailed' => '失敗',
			'workspace.joinEntry' => '加入工作區',
			'workspace.joinByTeamCode' => '用團隊碼加入工作區',
			'workspace.joinTitle' => '加入工作區',
			'workspace.joinDesc' => '輸入團隊碼即可加入工作區',
			'workspace.joinCodeLabel' => '團隊碼',
			'workspace.joinCodeHint' => '8 位大寫字母或數字',
			'workspace.joinSubmit' => '送出',
			'workspace.joinSuccess' => ({required Object name}) => '你已加入「${name}」',
			'workspace.joinAlreadyMember' => '你已在此工作區中',
			'workspace.joinInvalidCode' => '團隊碼無效或已失效',
			'workspace.joinExpiredCode' => '團隊碼已過期',
			'workspace.inviteCodeSectionTitle' => '團隊碼邀請',
			'workspace.inviteCodeGenerate' => '產生團隊碼',
			'workspace.inviteCodeCopy' => '複製',
			'workspace.inviteCodeRevoke' => '撤銷',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => '效期至 ${expiresAt}',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => '移除工作區成員 ${name}',
			'workspace.removeMemberDesc' => '移除後其工作區存取即失效；若其仍有未完成任務或負責的專案，伺服器端會回傳衝突清單並取消本次移除',
			'workspace.removeMemberConfirm' => '確認移除',
			'workspace.changeRoleTitle' => ({required Object name}) => '修改 ${name} 的工作區角色',
			'workspace.transferTitle' => ({required Object name}) => '轉移主 Owner 給 ${name}',
			'workspace.transferDesc' => '轉移後你成為一般工作區成員（Member），對方獲得全部治理權',
			'workspace.transferConfirm' => '確認轉移',
			'workspace.governanceTitle' => '工作區治理',
			'workspace.brandingEntry' => '品牌設定（名稱 / Logo / 主色）',
			'workspace.archiveEntry' => '封存工作區',
			'workspace.restoreEntry' => '還原工作區',
			'workspace.archiveTitle' => '封存工作區',
			'workspace.archiveDesc' => '封存後全員唯讀（寫入操作會被伺服器端拒絕），可隨時還原',
			'workspace.archiveConfirm' => '確認封存',
			'workspace.restoreTitle' => '還原工作區',
			'workspace.restoreDesc' => '還原後工作區即可讀寫',
			'workspace.restoreConfirm' => '確認還原',
			'workspace.archivedBanner' => '工作區已封存：內容可查看，寫入操作已停用；Owner 可在成員頁還原',
			'workspace.brandingTitle' => '工作區品牌',
			'workspace.brandingNameLabel' => '品牌名稱',
			'workspace.brandingLogoLabel' => 'Logo 網址',
			'workspace.brandingLogoHint' => 'https://…（工作區 Logo 圖片網址）',
			'workspace.brandingColorLabel' => '品牌主色 primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => '僅支援 #RRGGBB / #AARRGGBB；非法值改用預設主題色',
			'workspace.brandingColorInvalid' => '主色格式不正確，僅支援 #RRGGBB / #AARRGGBB',
			'workspace.brandingSaved' => '品牌設定已儲存',
			'workspace.brandingPreview' => '主色預覽',
			'workspace.brandingPreviewApplied' => '目前主色將在工作區內生效',
			'workspace.brandingPreviewFallback' => '未設定或非法值時，使用預設主題色',
			'workspace.projectCreateEntry' => '新增專案',
			'workspace.projectCreateTitle' => '新增專案',
			'workspace.projectNameLabel' => '專案名稱',
			'workspace.projectNameHint' => '例如：官網改版',
			'workspace.projectNameRequired' => '專案名稱不能為空',
			'workspace.projectDescLabel' => '專案描述（選填）',
			'workspace.projectDescHint' => '這個專案要交付什麼？',
			'workspace.projectSubmit' => '建立',
			'workspace.projectCreateSuccess' => '專案建立成功',
			'workspace.projectDetailTitle' => '專案詳情',
			'workspace.projectOwnerLabel' => '負責人',
			'workspace.projectStatusLabel' => '狀態',
			'workspace.projectStatusActive' => '進行中',
			'workspace.projectStatusDone' => '已結案',
			'workspace.projectMarkDone' => '標記為已結案',
			'workspace.projectReopen' => '重新開啟專案',
			'workspace.projectStatusChanged' => '專案狀態已更新',
			'workspace.projectTasksSection' => '任務',
			'workspace.taskNewEntry' => '新增任務',
			'workspace.taskFormCreateTitle' => '新增任務',
			'workspace.taskFormEditTitle' => '編輯任務',
			'workspace.taskTitleLabel' => '任務標題',
			'workspace.taskTitleRequired' => '任務標題不能為空',
			'workspace.taskAssigneeLabel' => '負責人（工作區成員）',
			'workspace.taskAssigneeNone' => '暫不指派',
			'workspace.taskAssigneeRefresh' => '重新整理負責人候選',
			'workspace.taskSubmitCreate' => '建立任務',
			'workspace.taskSubmitSave' => '儲存',
			'workspace.taskCreatedToast' => '任務已建立',
			'workspace.taskExistingToast' => '相同標題的任務已存在，直接使用既有任務',
			'workspace.taskUpdatedToast' => '任務已儲存',
			'workspace.taskFilterAll' => '所有',
			'workspace.taskStatusTodo' => '待辦',
			'workspace.taskStatusDoing' => '進行中',
			'workspace.taskStatusReview' => '審核中',
			'workspace.taskStatusDone' => '已結案',
			'workspace.taskAdvanceTo' => ({required Object status}) => '推進到「${status}」',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => '回退 ${title} 至…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => '已流轉到「${status}」',
			'workspace.taskEmptyTitle' => '還沒有任務',
			'workspace.taskEmptySubtitle' => '以四種狀態追蹤執行：待辦 → 進行中 → 審核中 → 已結案',
			'workspace.projectsLoadMore' => '載入更多',
			'workspace.projectW2SectionTitle' => '專案協作',
			'workspace.projectMembersEntry' => '成員',
			'workspace.projectMilestonesEntry' => '專案里程碑',
			'workspace.projectChannelsEntry' => '專案頻道',
			'workspace.projectInsightsEntry' => '內容聚合',
			'workspace.projectNoPermission' => '無權限：僅專案成員、專案負責人或工作區 Owner 可查看',
			'workspace.projectGuestReadonly' => '訪客（Guest）身分對專案唯讀',
			'workspace.projectLoadMore' => '載入更多',
			'workspace.projectMembersTitle' => '專案成員',
			'workspace.projectMemberEmptyTitle' => '還沒有專案成員',
			'workspace.projectMemberEmptySubtitle' => '專案負責人可邀請已註冊使用者加入此專案',
			'workspace.projectMemberInviteTitle' => '邀請專案成員',
			'workspace.projectMemberInviteFieldHint' => '要邀請的已註冊使用者 ID',
			'workspace.projectMemberInviteInvalidUid' => '請輸入有效的使用者 ID',
			'workspace.projectMemberInviteSubmit' => '邀請',
			'workspace.projectMemberInviteSuccess' => '已加入專案成員',
			'workspace.projectMemberInviteExisting' => '該使用者已是專案成員',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => '移除專案成員 ${name}',
			'workspace.projectMemberRemoveConfirmDesc' => '移除後該使用者將失去此專案內容的存取權（可重新邀請）',
			'workspace.projectMemberRemoveSubmit' => '移出專案',
			'workspace.projectMemberRemovedToast' => '已移出專案',
			'workspace.projectMemberAlreadyRemovedToast' => '該使用者已不在專案成員中',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => '轉移專案負責人給 ${name}',
			'workspace.projectMemberTransferDesc' => '轉移後對方獲得此專案的完整管理權',
			'workspace.projectMemberTransferConfirm' => '確認轉移',
			'workspace.projectMemberTransferDoneToast' => '專案負責人已轉移',
			'workspace.projectMilestonesTitle' => '專案里程碑',
			'workspace.projectMilestoneEmptyTitle' => '還沒有里程碑',
			'workspace.projectMilestoneEmptySubtitle' => '以里程碑標記專案的關鍵節點（計畫中 → 已達成，單向）',
			'workspace.projectMilestoneCreateTitle' => '新增里程碑',
			'workspace.projectMilestoneNameLabel' => '名稱',
			'workspace.projectMilestoneNameRequired' => '里程碑名稱不能為空',
			'workspace.projectMilestoneDueDateLabel' => '截止日期（YYYY-MM-DD，選填）',
			'workspace.projectMilestoneDueDateInvalid' => '日期格式應為 YYYY-MM-DD',
			'workspace.projectMilestoneCreateSubmit' => '建立',
			'workspace.projectMilestoneCreatedToast' => '里程碑已建立',
			'workspace.projectMilestoneFilterAll' => '所有',
			'workspace.projectMilestoneFilterPlanned' => '計畫中',
			'workspace.projectMilestoneFilterReached' => '已達成',
			'workspace.projectMilestoneReach' => '標記達成',
			'workspace.projectMilestoneReachedToast' => '里程碑已達成',
			'workspace.projectMilestoneAlreadyReachedToast' => '該里程碑已達成',
			'workspace.projectMilestoneReachedHint' => '已達成（不可回復）',
			'workspace.projectMilestoneDueLabel' => '截止日',
			'workspace.projectChannelsTitle' => '專案頻道',
			'workspace.projectChannelEmptyTitle' => '還沒有關聯頻道',
			'workspace.projectChannelEmptySubtitle' => '關聯工作區頻道後，其置頂內容與最近貼文會聚合進此專案',
			'workspace.projectChannelLinkTitle' => '選擇要關聯的頻道',
			'workspace.projectChannelNoCandidate' => '沒有可關聯的候選頻道',
			'workspace.projectChannelLinkedToast' => '頻道已關聯',
			'workspace.projectChannelLinkExistingToast' => '該頻道已關聯',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => '解除關聯 ${name}',
			'workspace.projectChannelUnlinkDesc' => '解除後該頻道內容不再聚合進此專案',
			'workspace.projectChannelUnlinkSubmit' => '解除關聯',
			'workspace.projectChannelUnlinkedToast' => '已解除關聯',
			'workspace.projectInsightsTabPinned' => '置頂訊息',
			'workspace.projectInsightsTabResources' => '資源連結',
			'workspace.projectInsightsTabActivity' => '專案動態',
			'workspace.projectInsightsTabPosts' => '相關貼文',
			'workspace.projectInsightsPinnedEmpty' => '關聯頻道暫無置頂內容',
			'workspace.projectInsightsResourcesEmpty' => '專案暫無資源連結',
			'workspace.projectInsightsActivityEmpty' => '專案暫無動態',
			'workspace.projectInsightsPostsEmpty' => '關聯頻道暫無貼文',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => '${name} 發布',
			'workspace.advancedFeatures' => '進階功能',
			'workspace.assistantEntry' => '智能助理',
			'workspace.comingSoon' => '即將上線',
			'workspace.createOrJoinEnterprise' => '建立 / 加入企業',
			'workspace.featureComingSoon' => '功能開發中',
			'workspace.filterDm' => '單聊',
			'workspace.filterEdit' => '編輯',
			'workspace.filterEmptyTitle' => '暫無符合條件的會話',
			'workspace.filterExternalChat' => '外部聊天',
			'workspace.filterFlagged' => '標記',
			'workspace.filterInternalChat' => '內部聊天',
			'workspace.filterMentions' => '@我',
			'workspace.filterUnread' => '未讀',
			'workspace.filterUnreadEmptyTitle' => '暫無未讀會話',
			'workspace.myCard' => '我的名片',
			'workspace.orgUnverified' => '未認證',
			'workspace.recordFaceChat' => '記錄面聊',
			'workspace.smartSummary' => '智能總結',
			'workspace.tabSchedule' => '日程',
			'workspace.tabTodo' => '待辦',
			'workspace.takeABreak' => '休息一下',
			'workspace.todoEmptyTitle' => '暫無待辦',
			'workspace.contentProtectedPending' => '內容已暫時隱藏，等待重新授權',
			'workspace.contentProtectedRetry' => '重新驗證',
			'workspace.contentRevoked' => '你已無權查看此工作區內容',
			_ => null,
		};
	}
}
