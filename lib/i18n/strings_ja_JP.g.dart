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
class TranslationsJaJp extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJaJp({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.jaJp,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja-JP>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsJaJp _root = this; // ignore: unused_field

	@override 
	TranslationsJaJp $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJaJp(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$ja_JP account = _Translations$account$ja_JP._(_root);
	@override late final _Translations$agent$ja_JP agent = _Translations$agent$ja_JP._(_root);
	@override late final _Translations$agentTask$ja_JP agentTask = _Translations$agentTask$ja_JP._(_root);
	@override late final _Translations$appeal$ja_JP appeal = _Translations$appeal$ja_JP._(_root);
	@override late final _Translations$attachmentManager$ja_JP attachmentManager = _Translations$attachmentManager$ja_JP._(_root);
	@override late final _Translations$billing$ja_JP billing = _Translations$billing$ja_JP._(_root);
	@override late final _Translations$channel$ja_JP channel = _Translations$channel$ja_JP._(_root);
	@override late final _Translations$chat$ja_JP chat = _Translations$chat$ja_JP._(_root);
	@override late final _Translations$common$ja_JP common = _Translations$common$ja_JP._(_root);
	@override late final _Translations$complaint$ja_JP complaint = _Translations$complaint$ja_JP._(_root);
	@override late final _Translations$complaintReason$ja_JP complaintReason = _Translations$complaintReason$ja_JP._(_root);
	@override late final _Translations$contact$ja_JP contact = _Translations$contact$ja_JP._(_root);
	@override late final _Translations$customerService$ja_JP customerService = _Translations$customerService$ja_JP._(_root);
	@override late final _Translations$discovery$ja_JP discovery = _Translations$discovery$ja_JP._(_root);
	@override late final _Translations$enterpriseAnnouncements$ja_JP enterpriseAnnouncements = _Translations$enterpriseAnnouncements$ja_JP._(_root);
	@override late final _Translations$enterpriseApp$ja_JP enterpriseApp = _Translations$enterpriseApp$ja_JP._(_root);
	@override late final _Translations$enterpriseOa$ja_JP enterpriseOa = _Translations$enterpriseOa$ja_JP._(_root);
	@override late final _Translations$error$ja_JP error = _Translations$error$ja_JP._(_root);
	@override late final _Translations$group$ja_JP group = _Translations$group$ja_JP._(_root);
	@override late final _Translations$groupCategory$ja_JP groupCategory = _Translations$groupCategory$ja_JP._(_root);
	@override late final _Translations$groupDiscovery$ja_JP groupDiscovery = _Translations$groupDiscovery$ja_JP._(_root);
	@override late final _Translations$groupList$ja_JP groupList = _Translations$groupList$ja_JP._(_root);
	@override late final _Translations$groupSchedule$ja_JP groupSchedule = _Translations$groupSchedule$ja_JP._(_root);
	@override late final _Translations$groupTag$ja_JP groupTag = _Translations$groupTag$ja_JP._(_root);
	@override late final _Translations$groupTask$ja_JP groupTask = _Translations$groupTask$ja_JP._(_root);
	@override late final _Translations$groupVote$ja_JP groupVote = _Translations$groupVote$ja_JP._(_root);
	@override late final _Translations$main$ja_JP main = _Translations$main$ja_JP._(_root);
	@override late final _Translations$mention$ja_JP mention = _Translations$mention$ja_JP._(_root);
	@override late final _Translations$momentFriendPicker$ja_JP momentFriendPicker = _Translations$momentFriendPicker$ja_JP._(_root);
	@override late final _Translations$momentNotify$ja_JP momentNotify = _Translations$momentNotify$ja_JP._(_root);
	@override late final _Translations$organization$ja_JP organization = _Translations$organization$ja_JP._(_root);
	@override late final _Translations$passport$ja_JP passport = _Translations$passport$ja_JP._(_root);
	@override late final _Translations$splash$ja_JP splash = _Translations$splash$ja_JP._(_root);
	@override late final _Translations$talkRecord$ja_JP talkRecord = _Translations$talkRecord$ja_JP._(_root);
	@override late final _Translations$welcome$ja_JP welcome = _Translations$welcome$ja_JP._(_root);
	@override late final _Translations$workspace$ja_JP workspace = _Translations$workspace$ja_JP._(_root);
}

// Path: account
class _Translations$account$ja_JP extends Translations$account$zh_CN {
	_Translations$account$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get account => 'アカウント';
	@override String get accountSecurity => 'アカウントのセキュリティ';
	@override String get avatar => 'プロフィール写真';
	@override String get accountSecurityEnhance => 'アカウントのセキュリティを強化';
	@override String get bindMobile => '携帯電話番号を登録';
	@override String get bindMobileFor => 'ログイン、パスワード回復、重要通知の受信に使用します';
	@override String get linkEmail => 'メールアドレスを関連付け';
	@override String get linkEmailFor => 'ログイン、本人確認、請求書の受信に使用します';
	@override String get codeSentToEmail => '認証コードをメールに送信しました';
	@override String get codeSentToMobile => '認証コードを携帯電話に送信しました';
	@override String get currentDevice => '現在のデバイス';
	@override String get deviceAvailableSpace => 'デバイスの空き容量';
	@override String get deviceList => 'デバイスリスト';
	@override String get deviceName => 'デバイス名';
	@override String get deviceType => 'デバイスタイプ';
	@override String get deviceUsedSpace => 'デバイスの使用容量';
	@override String get email => 'メールアドレス';
	@override String get forgotPassword => 'パスワードをお忘れですか？';
	@override String get gender => '性別';
	@override String get groupQrcode => 'グループQRコード';
	@override String get hintLoginAccount => 'アカウント/メールアドレス';
	@override String get logOut => 'ログアウト';
	@override String get areYouSureLogOut => 'ログアウトしてもよろしいですか？';
	@override String get login => 'ログイン';
	@override String get loginDeviceManagement => 'ログインデバイス管理';
	@override String get loginEmail => 'ログインメールアドレス';
	@override String get logoutAccount => 'アカウントを削除';
	@override String get mobile => '携帯電話';
	@override String get mobileQuickLogin => 'ワンタップログイン';
	@override String get myAccount => 'マイアカウント';
	@override String get myQrcode => 'マイQRコード';
	@override String get newPassword => '新しいパスワード';
	@override String get newlyRegisteredPeople => '新規登録ユーザー';
	@override String get nickname => 'ニックネーム';
	@override String get nicknameHint => 'ニックネームを入力してください';
	@override String get password => 'パスワード';
	@override String get recoverPassword => 'パスワードを再設定';
	@override String get birthday => '誕生日';
	@override String get region => '地域';
	@override String get retypePassword => 'パスワードを再入力';
	@override String get scanQrCode => 'QRコードをスキャン';
	@override String get setNickname => 'ニックネームを設定';
	@override String get signature => 'ステータスメッセージ';
	@override String get signup => '登録';
	@override String get sourceQrcode => 'スキャンして追加';
	@override String get changeEmail => 'メールアドレスを変更';
	@override String get bindEmail => 'メールアドレスを登録';
	@override String get currentEmail => '現在のメールアドレス';
	@override String get setPassword => 'パスワードを設定';
	@override String get setLoginPassword => 'ログインパスワードを設定';
	@override String get enhanceAccountSecurity => 'アカウントのセキュリティを強化';
	@override String get passwordLengthRequirement => 'パスワードの長さは4〜32文字';
	@override String passwordMinLength({required Object min}) => 'パスワードは最低${min}文字である必要があります';
	@override String get pleaseEnterPassword => 'パスワードを入力してください';
	@override String get changeMobile => '携帯電話番号を変更';
	@override String get currentMobile => '現在の携帯電話番号';
	@override String get newMobile => '新しい携帯電話番号';
	@override String get enterMobileHint => '携帯電話番号を入力してください';
	@override String get privacyLogoutAccount => 'アカウントを削除';
	@override String get wallet => 'ウォレット';
	@override String get changeLoginPassword => 'ログインパスワードを変更';
	@override String get otherDevice => '他のデバイス';
	@override String get loginPassword => 'ログインパスワード';
	@override String get loginPasswordDesc => 'IMBoyアカウントのログインに使用されます';
	@override String get oldPassword => '古いパスワード';
	@override String get enterOldPassword => '古いパスワードを入力してください';
	@override String get enterNewPassword => '新しいパスワードを入力してください';
	@override String get enterNewPasswordAgain => '新しいパスワードを再度入力してください';
	@override String get myQRCode => 'マイQRコード';
	@override String get profile => 'プロフィール';
	@override String get setGender => '性別を設定';
	@override String get setBirthday => '誕生日を設定';
	@override String get nicknameRules => '• ニックネームの長さ：2〜24文字 • 空白または絵文字のみにすることはできません • 敏感な単語を含めることはできません • 変更はすべてのチャットに反映されます';
	@override String get refreshDeviceKey => 'デバイスキーを更新';
	@override String get refreshDeviceKeyHint => 'メッセージを復号できない場合は、このボタンでキーを更新してください';
	@override String get refreshingDeviceKey => 'デバイスキーを更新中...';
	@override String get deviceKeyRefreshed => 'デバイスキーを更新しました';
	@override String get rechargeTitle => 'チャージ';
	@override String get rechargeAmountHint => 'チャージ金額を入力（元）。0.01元〜10000元';
	@override String get rechargeAmountExample => '例：100';
	@override String get e2eeDeviceIdLabel => 'デバイス ID';
	@override String get webQRLoginTitle => 'QRコードでログイン';
	@override String get webQRLoginHint => 'ImBoyスマートフォン版でQRコードをスキャン';
	@override String get webSwitchToPassword => 'アカウントとパスワードでログイン';
	@override String get webPasswordLoginTitle => 'アカウントログイン';
	@override String get webAccountHint => 'アカウント/電話番号/メールアドレスを入力';
	@override String get webPasswordHint => 'パスワードを入力';
	@override String get pleaseRelogin => '再度ログインしてください';
	@override String get otherLoginMethods => 'その他のログイン方法';
	@override late final _Translations$account$alipaySim$ja_JP alipaySim = _Translations$account$alipaySim$ja_JP._(_root);
	@override String get payCancelled => '支払いをキャンセルしました';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodComingSoon => 'この支払い方法は近日対応予定です。お楽しみに';
	@override String get payMethodMock => 'テスト支払い（開発環境）';
	@override String get payMethodTitle => '支払い方法を選択';
	@override String get payMethodWallet => 'ウォレット残高';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get logoutCancelRequest => 'アカウント削除申請を取り消す';
	@override String get logoutCancelledNote => 'アカウント削除申請を取り消しました';
	@override String logoutPendingBanner({required Object date}) => 'アカウント削除の申請を受け付けました。完了予定：${date}';
	@override String get logoutPendingHeader => 'アカウント削除申請の状態';
	@override String get logoutRetainedHeader => 'データ保持について';
	@override String get logoutRetainedNote => '削除完了後：監査ログと財務記録は法令に基づき保持され、匿名化されます。あなたが所有するグループ/ワークスペース/チャンネルは、後継メンバーへ優先的に移管されます';
	@override String get bindAlipay => 'Alipayを連携';
	@override String get unbindAlipay => '連携解除';
	@override String get confirmUnbindAlipay => '連携解除の確認';
	@override String get loginHistoryTitle => 'ログイン履歴';
	@override String loginHistorySelected({required Object account}) => '選択中のアカウント：${account}';
	@override String get loginHistoryChooseToClear => 'データを消去するアカウントを選択してください';
	@override String get loginHistoryClear => '選択したアカウントの端末データを消去';
	@override String get loginHistoryClearTitle => 'このアカウントの端末データを消去しますか？';
	@override String get loginHistoryClearConfirm => '消去を確認';
	@override String loginHistoryClearBody({required Object account}) => 'この端末に保存されたアカウント「${account}」のすべてのローカルデータを消去しますか？消去後は再度ログインする必要があります。サーバー上のアカウントとデータは削除されません。';
	@override String get loginHistoryClearFailed => '消去が完了していません';
	@override String get loginHistoryIdentityUnavailable => 'このアカウントに一度ログインし、ログアウトしてから再試行してください。古い履歴ではアカウントを確実に識別できないため、データは消去していません。';
	@override String get loginHistoryCleanupBusy => '現在のアカウントからログアウトし、ログインや消去処理の完了を待ってから再試行してください。';
	@override String get loginHistorySharedData => 'このアカウントは別のログイン環境と端末データを共有しているため、個別に消去できません。';
	@override String get loginHistoryOwnershipUnavailable => 'この端末には、どのアカウントに属するか確認できない旧バージョンの共有データがあります。データは消去されていません。他のアカウントに影響しないよう、古いデータを処理してから再試行してください。';
	@override String get switchAccount => 'アカウントを切り替える';
}

// Path: agent
class _Translations$agent$ja_JP extends Translations$agent$zh_CN {
	_Translations$agent$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'AI アシスタント広場';
	@override String get transparencyBanner => 'ここにいるのはすべて AI アシスタントで、身元は明確に表示されます。暗号化チャットには本物の人間しかいません。';
	@override String get searchHint => 'アシスタントを検索';
	@override String get emptyTitle => 'AI アシスタントはまだありません。後でまた確認してください。';
	@override String get searchEmpty => '一致するアシスタントがありません';
	@override String get sendMessage => 'メッセージ';
	@override String get badgeAi => 'AI';
	@override String get badgeOfficial => '公式';
	@override String get badgeAiA11y => 'AI アシスタント';
	@override String get badgeOfficialA11y => '公式アカウント';
	@override String get legacyBotGoPlaza => 'AI アシスタント広場へ';
	@override String get legacyBotMigrated => 'このボットの入口はアップグレードされました。AI アシスタント広場でアシスタントと会話してください';
}

// Path: agentTask
class _Translations$agentTask$ja_JP extends Translations$agentTask$zh_CN {
	_Translations$agentTask$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'AIタスク';
	@override String get working => '実行中';
	@override String get submitted => '提出済み';
	@override String get progress => '進行中';
	@override String get completed => '完了';
	@override String get failed => '実行に失敗しました';
	@override String get cancelled => 'キャンセル済み';
	@override String get awaitingApproval => '承認待ち';
	@override String get approve => '承認';
	@override String get reject => '拒否';
}

// Path: appeal
class _Translations$appeal$ja_JP extends Translations$appeal$zh_CN {
	_Translations$appeal$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '処分と異議申立て';
	@override String get actionsSection => '自分への処分';
	@override String get actionsEmpty => '処分記録はありません';
	@override String get appealsSection => '自分の申立て';
	@override String get appealsEmpty => '申立てはありません';
	@override String get dialogTitle => '異議を申し立てる';
	@override String get reasonPlaceholder => '理由を記入してください（必須）';
	@override String get submit => '申立てを送信';
	@override String get submitFailed => '送信に失敗しました';
	@override String get appealedTag => '申立て済み';
	@override String get appealableTag => '申立て可能';
	@override String get actionWarning => '警告';
	@override String get actionGroupMute => 'グループミュート';
	@override String get actionGroupKick => 'グループから削除';
	@override String get actionReject => 'コンテンツ却下';
	@override String get actionAccountRestrict => 'アカウント制限';
	@override String get actionContentRemoval => 'コンテンツ削除';
	@override String get statusPending => '審査中';
	@override String get statusAccepted => '取り消し';
	@override String get statusRejected => '維持';
	@override String get allClearTitle => '問題なし';
	@override String get allClearSubtitle => 'あなたに対する処分はなく、申し立ての必要もありません。';
}

// Path: attachmentManager
class _Translations$attachmentManager$ja_JP extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get allChannels => 'すべてのチャンネル';
	@override String get allGroups => 'すべてのグループ';
	@override String get allPeople => 'すべてのアップロード者';
	@override String get cacheAction => '一時キャッシュをクリア';
	@override String get cacheConfirmBody => '一時ダウンロードとプレビューのキャッシュをクリアします。チャット履歴、暗号鍵、企業クラウドの添付ファイルは削除されません。一部のコンテンツは再表示時に再ダウンロードが必要です。';
	@override String get cacheConfirmTitle => '一時キャッシュをクリアしますか？';
	@override String get cacheFailed => 'キャッシュのクリアに失敗しました。しばらくしてからもう一度お試しください';
	@override String get centerHint => 'このワークスペース内で閲覧権限のあるグループ・チャンネル・対面チャットの添付ファイルを検索します。';
	@override String get clearFilters => 'フィルターをクリア';
	@override String get clearFiltersAction => 'フィルターをクリア';
	@override String get dateRange => '期間';
	@override String get emptyHint => 'キーワードやフィルター条件を変えてみてください';
	@override String get emptyLocal => 'この端末で閲覧できる添付ファイルはありません';
	@override String get emptySearch => '一致する添付ファイルが見つかりません';
	@override String get enterpriseBoundary => '「企業保持」のマークが付いた添付ファイルは企業クラウドに保持され、端末キャッシュやチャット履歴のクリアでは削除されません。閲覧権限は元のグループ・チャンネル・対面チャット記録の権限に従います。';
	@override String get enterpriseHint => '現在のワークスペース内のグループを選択してクラウドファイルを表示します。';
	@override String get enterpriseRetained => '企業保持';
	@override String get enterpriseTitle => '企業の添付ファイル';
	@override String get enterpriseUnmanaged => '保持対象外';
	@override String get governanceAction => '添付ファイルガバナンス';
	@override String get governanceExtendAction => '保持期間を延長';
	@override String get governanceExtendUntil => '保持期間を延長する期限';
	@override String get governanceHoldAction => 'リーガルホールドを設定';
	@override String get governanceHoldReason => 'ホールド理由（最大200文字）';
	@override String get governancePhysicalPending => 'クリーンアップを承認してもファイルが削除済みとは限りません。実際の進行状況はクリーンアップ状態で確認してください。';
	@override String get governancePurgeAction => 'クリーンアップを承認';
	@override String get governancePurgeApproved => 'クリーンアップを承認しました';
	@override String get governancePurgeConfirm => 'この添付ファイルのクリーンアップを承認しますか？承認後はガバナンス状態を元に戻せません。クリーンアップには、すべての参照・アップロード・処理の保護条件を満たす必要があります。';
	@override String get governanceRefreshConflict => '記録のバージョンが変化しました。更新して確認してから再送信してください。';
	@override String get governanceReleaseHoldAction => 'リーガルホールドを解除';
	@override String get groupSource => 'グループの添付ファイル';
	@override String get loadFailed => '添付ファイルの読み込みに失敗しました。再試行してください';
	@override String get loadMore => 'さらに読み込む';
	@override String get localOnly => '端末内メッセージインデックス';
	@override String get moreFailed => 'さらに読み込めませんでした。しばらくしてからもう一度お試しください。';
	@override String get openSource => '元のメッセージを表示';
	@override String get organizationCenterHint => 'この企業内で閲覧権限のある添付ファイルを検索します。ワークスペース未分類の対面チャット記録も含まれます。';
	@override String get personSearch => 'アップロード者の氏名・アカウント・番号';
	@override String get personalBoundary => '端末で見える=クラウドバックアップではありません。キャッシュクリアではメッセージインデックスを保持。チャット履歴を削除すると自動復元されません。暗号化コンテンツには利用可能な鍵が必要です。';
	@override String get personalHint => '端末内のチャット履歴から添付ファイルを検索します。ファイルをタップすると元のメッセージに戻ります。';
	@override String get personalTitle => '端末内の添付ファイル';
	@override String resultCount({required Object count}) => '合計 ${count} 件の添付ファイル';
	@override String get retryAction => '再試行';
	@override String get searchGroupsHint => 'グループを検索';
	@override String get searchHint => '添付ファイル名を検索';
	@override String get selectChannelTitle => 'チャンネルを選択';
	@override String get selectGroupTitle => 'グループを選択';
	@override String get sourceAll => 'すべてのソース';
	@override String get sourceChannels => 'チャンネル';
	@override String get sourceGroups => 'グループ';
	@override String get sourceTalkRecords => '対面チャット記録';
	@override String get storageHint => 'ここでは端末の使用容量を管理します。添付ファイルの検索と表示は「端末内の添付ファイル」をご利用ください。';
	@override String get talkRecordSourceHint => '対面チャット記録を表示。再生と書き出しは記録の権限に従います。';
	@override String get title => '添付ファイル';
	@override String get unavailableSource => '元の会話が存在しないため、添付ファイルを安全に開けません';
}

// Path: billing
class _Translations$billing$ja_JP extends Translations$billing$zh_CN {
	_Translations$billing$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'プラン登録';
	@override String get planPeriodMonthly => '月額';
	@override String get planPeriodYearly => '年額';
	@override String get subscribe => '今すぐ登録';
	@override String get currentPlan => '現在のプラン';
	@override String get noPlans => '販売中のプランはまだありません。お楽しみに';
	@override String get loadFailed => '読み込みに失敗しました。下に引いて再試行してください';
	@override String get retry => '再試行';
	@override String get paySuccess => '登録しました';
	@override String get payFailed => '支払いに失敗しました';
	@override String get payCancelled => '支払いをキャンセルしました';
	@override String get payMethodTitle => '支払い方法を選択';
	@override String get payMethodMock => 'テスト決済（開発環境）';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => 'この支払い方法は近日対応予定です';
	@override String get quotaUnlimited => '無制限';
}

// Path: channel
class _Translations$channel$ja_JP extends Translations$channel$zh_CN {
	_Translations$channel$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => '選択した画像は保存されません。移動しますか？';
	@override String get title => 'チャンネル';
	@override String get loading => '読み込み中...';
	@override String get subscribed => '購読済み';
	@override String get managed => '運営中';
	@override String get writeArticle => '投稿を書く';
	@override String get discover => 'チャンネルを探す';
	@override String get create => 'チャンネル作成';
	@override String get creationRecoveryUnavailable => '作成結果は不明です。後でもう一度お試しください';
	@override String get searchHint => 'チャンネル名またはIDを検索';
	@override String get noResults => 'チャンネルが見つかりません';
	@override String get noRecommendedChannels => 'おすすめチャンネルはありません また後でチェックしてください';
	@override String get noSubscribedChannels => '購読中のチャンネルはありません もっとチャンネルを見つけましょう';
	@override String get noManagedChannels => '管理中のチャンネルはありません チャンネルを作成して始めましょう';
	@override String get subscribers => '購読者';
	@override String get subscribe => '購読';
	@override String get subscribeSuccess => '購読しました';
	@override String get subscribeFailed => '購読に失敗しました';
	@override String get unsubscribe => '購読解除';
	@override String get unsubscribeConfirm => '購読解除';
	@override String get unsubscribeConfirmDesc => 'このチャンネルの購読を解除しますか？解除するとメッセージを受け取れなくなります。';
	@override String get share => '共有';
	@override String get shareNotImplemented => '共有機能は近日公開';
	@override String get nameLabel => 'チャンネル名';
	@override String get nameHint => 'チャンネル名を入力';
	@override String get nameRequired => 'チャンネル名は必須です';
	@override String get nameTooLong => 'チャンネル名は50文字以内で入力してください';
	@override String get descriptionLabel => '説明';
	@override String get descriptionHint => 'チャンネルの説明（任意）';
	@override String get customIdLabel => 'カスタムID（任意）';
	@override String get customIdHint => '例：my_channel';
	@override String get customIdHelper => 'IDでチャンネルを検索できるようになります';
	@override String get customIdInvalid => '英数字とアンダースコアのみ使用可能';
	@override String get customIdLength => '4〜30文字で入力してください';
	@override String get typePublic => '公開';
	@override String get typePrivate => '非公開';
	@override String get typePublicDesc => '誰でもチャンネルを見つけて購読できます';
	@override String get typePrivateDesc => '招待リンク経由でのみアクセス可能';
	@override String get createTips => '作成後、すべての購読者にメッセージを配信できます。チャンネルメッセージは管理者のみが配信可能です。';
	@override String get today => '今日';
	@override String get yesterday => '昨日';
	@override String get daysAgo => '日前';
	@override String get messages => 'メッセージ';
	@override String get views => '閲覧';
	@override String get editChannel => 'チャンネルを編集';
	@override String get editChannelNotImplemented => 'チャンネル編集機能は近日公開';
	@override String get manageAdmins => '管理者を管理';
	@override String get manageAdminsNotImplemented => '管理者管理機能は近日公開';
	@override String get manageSubscribers => '購読者を管理';
	@override String get manageSubscribersNotImplemented => '購読者管理機能は近日公開';
	@override String get deleteChannel => 'チャンネルを削除';
	@override String get deleteChannelConfirm => 'このチャンネルを削除してもよろしいですか？この操作は取り消せません。';
	@override String get deleteChannelNotImplemented => 'チャンネル削除機能は近日公開';
	@override String get channelDeleted => 'チャンネルを削除しました';
	@override String get deleteChannelFailed => 'チャンネルの削除に失敗しました';
	@override String get writeMessage => 'メッセージを書く...';
	@override String get publishFailed => '公開に失敗しました';
	@override String get pinMessage => 'メッセージをピン留め';
	@override String get unpinMessage => 'ピン留めを解除';
	@override String get pinMessageNotImplemented => 'ピン留め機能は近日公開';
	@override String get unpinMessageNotImplemented => 'ピン留め解除機能は近日公開';
	@override String get messagePinned => 'メッセージをピン留めしました';
	@override String get messageUnpinned => 'ピン留めを解除しました';
	@override String get deleteMessage => 'メッセージを削除';
	@override String get deleteMessageConfirm => 'このメッセージを削除してもよろしいですか？';
	@override String get messageDeleted => 'メッセージを削除しました';
	@override String get addAdmin => '管理者を追加';
	@override String get addAdminSuccess => '管理者を追加しました';
	@override String get addAdminFailed => '管理者の追加に失敗しました';
	@override String get removeAdmin => '管理者を削除';
	@override String get removeAdminConfirm => 'この管理者を削除してもよろしいですか？';
	@override String get removeAdminSuccess => '管理者を削除しました';
	@override String get removeAdminFailed => '管理者の削除に失敗しました';
	@override String get changeRole => '役割を変更';
	@override String get updateRoleSuccess => '役割を更新しました';
	@override String get updateRoleFailed => '役割の更新に失敗しました';
	@override String get selectFromContacts => '連絡先から選択';
	@override String get searchContactsHint => 'ニックネームまたはアカウントを検索';
	@override String get noContactsToAdd => 'すべての友達がすでに管理者です';
	@override String get selectRole => 'ロールを選択';
	@override String get noAdmins => '管理者がいません';
	@override String get roleCreator => '作成者';
	@override String get roleAdmin => '管理者';
	@override String get roleAdminDesc => 'チャンネルを管理可能';
	@override String get roleEditor => '編集者';
	@override String get roleEditorDesc => 'メッセージを投稿可能';
	@override String get searchSubscribers => '購読者を検索';
	@override String get subscriberSearchHint => 'ニックネームまたはIDで検索';
	@override String get noSearchResults => '一致する購読者が見つかりません';
	@override String get noSubscribers => '購読者がいません';
	@override String get removeSubscriber => '購読者を削除';
	@override String get removeSubscriberConfirm => 'この購読者を削除してもよろしいですか？';
	@override String get removeSubscriberSuccess => '購読者を削除しました';
	@override String get removeSubscriberFailed => '購読者の削除に失敗しました';
	@override String get subscribedAt => '購読日';
	@override String get viewProfile => 'プロフィールを見る';
	@override String get inviteFromContacts => '友達を招待';
	@override String get inviteSearchHint => 'ニックネームまたはアカウントを検索';
	@override String get noContactsToInvite => 'すべての友達は招待済みまたは購読済みです';
	@override String get inviteSuccess => '招待を送信しました';
	@override String get inviteFailed => '招待の送信に失敗しました';
	@override String get updateSuccess => 'チャンネルを更新しました';
	@override String get updateFailed => 'チャンネルの更新に失敗しました';
	@override String get typeCannotChange => '作成後は変更できません';
	@override String get stats => '統計';
	@override String get shareToChat => '友達に送信';
	@override String get qrcode => 'チャンネルQRコード';
	@override String qrcodeTips({required Object days, required Object date}) => 'QRコードは${days}日間（${date}まで）有効です';
	@override String get defaultName => '名前のないチャンネル';
	@override String get noMessagesManaged => 'チャンネルにはまだコンテンツがありません';
	@override String get noMessagesManagedDesc => 'チャンネルの所有者は、下のボタンから最初のコンテンツを公開できます';
	@override String get noMessagesVisitor => '購読してチャンネルのコンテンツを見る';
	@override String get noMessagesVisitorDesc => '購読するとこのチャンネルのコンテンツが表示されます';
	@override String get noMessagesSubscribed => 'チャンネルにはまだコンテンツがありません';
	@override String get noMessagesSubscribedDesc => '購読しました！投稿者の新しいコンテンツをお待ちください';
	@override String get continueEditing => '編集を続ける';
	@override String get publishFirstContent => '最初のコンテンツを公開';
	@override String get noSubscribersDesc => 'まだ購読者はいません。友達にチャンネルを共有しましょう';
	@override String get emoji => '絵文字';
	@override String get justNow => 'たった今';
	@override String get minutesAgo => '分前';
	@override String get hoursAgo => '時間前';
	@override String get weeksAgo => '週間前';
	@override String get visibilityLabel => '公開範囲';
	@override String get accessTypeLabel => '有料設定';
	@override String get accessTypeFree => '無料';
	@override String get accessTypePaid => '有料';
	@override String get typePublicPaidDesc => '誰でもチャンネルを見つけられ、購入後に購読できます';
	@override String get typePrivatePaidDesc => '招待されたユーザーのみ購入フローに進み、支払い後に購読できます';
	@override String get addImage => '画像を追加';
	@override String get allCategories => 'すべて';
	@override String get articleBodyHint => '何か書いてみましょう…太字、斜体、見出し、リストなどの書式に対応';
	@override String get formatBold => '太字';
	@override String get formatHeading => '見出し';
	@override String get formatItalic => 'イタリック';
	@override String get formatLink => 'リンク';
	@override String get formatList => 'リスト';
	@override String get formatQuote => '引用文';
	@override String get formatStrikethrough => '取り消し線';
	@override String get linkTextPlaceholder => 'リンク文字';
	@override String get preview => 'プレビュー';
	@override String get publish => '公開';
	@override String get titleOptional => 'タイトル（任意）';
	@override String get readFull => '全文を読む';
	@override String get comment => 'コメント';
	@override String get writeComment => 'コメントを書く...';
	@override String get noComments => 'コメントはまだありません';
	@override String get commentFailed => 'コメントの送信に失敗しました';
	@override String get commentDeleteNoPermission => 'このコメントを削除する権限がありません';
	@override String get deleteComment => 'コメントを削除';
	@override String get deleteCommentConfirm => 'このコメントを削除しますか？';
	@override String get reply => '返信';
	@override String get replyTo => '返信先';
	@override String get like => 'いいね';
	@override String get myOrders => '注文履歴';
	@override String get noOrders => '注文記録はありません';
	@override String get cancelOrder => '注文をキャンセル';
	@override String get cancelOrderConfirmTitle => '注文キャンセルの確認';
	@override String get cancelOrderConfirmMessage => 'この未払いの注文をキャンセルしますか？キャンセル後は支払いを続けられません。';
	@override String get cancelOrderSuccess => '注文をキャンセルしました';
	@override String get orderAmount => '金額';
	@override String get orderChannel => 'チャンネル';
	@override String get orderContinuePay => '支払いを続ける';
	@override String get orderCreatedAt => '注文日時';
	@override String get orderDetail => '注文詳細';
	@override String get orderNo => '注文番号';
	@override String get orderPaidAt => '支払い日時';
	@override String get orderPaymentMethod => '支払い方法';
	@override String get orderStatusCancelled => 'キャンセル済み';
	@override String get orderStatusExpired => '期限切れ';
	@override String get paywallUnavailable => '有料機能は利用できません';
	@override String get paywallUnavailableHint => 'このチャンネルの有料コンテンツはまだ利用できません。後ほどご確認ください';
	@override String get orderStatusLabel => 'ステータス';
	@override String get orderStatusPaid => '支払い済み';
	@override String get orderStatusPending => '未払い';
	@override String get orderStatusRefunded => '返金済み';
	@override String get orderStatusRefunding => '返金処理中';
	@override String get orderSubscriptionPeriod => '購読期間';
	@override String get orderValidUntil => '有効期限';
	@override String get payAlipay => 'Alipay';
	@override String get payWallet => 'ウォレット残高';
	@override String get payWechat => 'WeChat Pay';
	@override String get refundApply => '返金を申請';
	@override String get refundConfirmTitle => '返金の確認';
	@override String get refundConfirmMessage => 'この注文に返金を申請しますか？返金後は購読が解除されます。';
	@override String get refundSuccess => '返金申請を送信しました';
	@override String get channelNotFound => 'チャンネルが存在しません';
	@override String get coverLabel => '表紙';
	@override String get coverSet => '表紙に設定しました';
	@override String get sortNewest => '新着';
	@override String get sortPopular => '人気';
	@override String get info => 'チャンネル情報';
	@override String get settings => 'チャンネル設定';
	@override String get inviteAdmins => '管理者を招待';
	@override String get shareToMyStatus => 'マイステータスに共有';
	@override String get creator => '作成者';
	@override String get admin => '管理者';
	@override String get editor => '編集者';
	@override String get privacyTitle => '公開チャンネルとプライバシー';
	@override String get privacyDesc => '誰でもこのチャンネルを検索してフォローできます。電話番号は他のフォロワーやチャンネル管理者には一切表示されません。';
	@override String get aboutThisChannel => 'このチャンネルについて';
	@override String get changePhoto => '写真を変更';
	@override String get addPhoto => '写真を追加';
	@override String get addDescription => '説明を追加';
	@override String channelCreated({required Object name}) => 'チャンネル「${name}」を作成しました';
	@override String startGrowing({required Object name}) => '「${name}」を育てよう';
	@override String shareInviteText({required Object name, required Object url}) => '私のチャンネル「${name}」をフォローしてください！${url}';
	@override String get discussion => 'ディスカッション';
	@override String get joinDiscussion => '議論に参加';
	@override String get discussionIneligible => 'このチャンネルを購読するとディスカッショングループに参加できます';
	@override String get essence => '注目の投稿';
	@override String get allPosts => 'すべての投稿';
	@override String get editPostTags => 'タグを編集';
	@override String get linkTitle => 'チャンネルリンク';
	@override String get copyLink => 'リンクをコピー';
	@override String get shareLink => 'リンクを共有';
	@override String get linkAccessHint => 'リンクを開いても、チャンネルの閲覧と購読にはアクセス権限が必要です。企業チャンネルは権限を持つメンバーのみ閲覧できます。';
	@override String get personalChannelLabel => '個人チャンネル';
	@override String get enterpriseChannelLabel => '企業内チャンネル';
	@override String get subscribePending => '購読済み、更新中';
	@override String get subscribeRefresh => '購読状態を更新';
	@override String unseenUpdatesBanner({required Object count}) => '新着更新 ${count} 件';
	@override String get editLeaveUnsaved => '変更は保存されていません。破棄して戻りますか？';
	@override String get avatarNotUploaded => 'プロフィール画像は未アップロードです。再試行するか元に戻してから保存してください。';
	@override String get restoreAvatar => '画像を元に戻す';
}

// Path: chat
class _Translations$chat$ja_JP extends Translations$chat$zh_CN {
	_Translations$chat$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get bankCard => '銀行カード';
	@override String get receivePayment => '送金・支払い';
	@override String get alreadyMember => '既にメンバーです';
	@override String get awaitingReply => '返信待ち';
	@override String get businessCard => '連絡先カード';
	@override String get busyTryAgainLater => '相手が忙しいです。後でもう一度お試しください。';
	@override String get later => '後で';
	@override String peerIsTyping({required Object name}) => '${name}が入力中...';
	@override String get chatHoldDownTalk => '押して話す';
	@override String get chatMessage => 'チャットメッセージ';
	@override String get chatSettingMute => '通知をミュート';
	@override String get chatSettingMuted => 'ミュートをオンにしました';
	@override String get chatSettingUnmuted => 'ミュートをオフにしました';
	@override String get chatStatusSending => '送信中';
	@override String get chatStatusSent => '送信済み';
	@override String get chatStatusDelivered => '配信済み';
	@override String get chatStatusSeen => '既読';
	@override String get createGroupF2f => '対面でグループ作成';
	@override String get displayProfile => 'プロフィールを表示';
	@override String get file => 'ファイル';
	@override String get unknownFile => '不明なファイル';
	@override String get fileSize => 'ファイルサイズ';
	@override String get forward => '転送';
	@override String get forwardTo => '転送先';
	@override String get forwardToFriend => '友達に転送';
	@override String forwardedToChats({required Object count}) => '${count} 件のチャットに転送しました';
	@override String batchForwardTargetLimit({required Object max}) => '最大 ${max} 件のトークを選択できます';
	@override String batchForwardProgress({required Object completed, required Object total}) => '転送中 ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => '転送完了：成功 ${success}、失敗 ${failed}';
	@override String get batchForwardRetryFailed => '失敗分のみ再試行';
	@override String batchForwardLimitMessages({required Object max}) => '最大 ${max} 件のメッセージを転送できます';
	@override String get bundleTitle => 'チャット履歴';
	@override String bundlePreview({required Object count}) => '[チャット履歴] ${count}件';
	@override String get great => '素晴らしい';
	@override String get groupFile => 'グループファイル';
	@override String get groupFileImagePreview => '画像プレビュー';
	@override String get groupFileVideoPreview => '動画プレビュー';
	@override String get groupFileAudioPreview => '音声プレビュー';
	@override String get groupFileMediaPause => '一時停止';
	@override String get groupFileMediaPlay => '再生';
	@override String get groupFileUrlMissing => 'ファイルのアドレスが見つかりません。開けません';
	@override String get groupFileUrlInvalid => 'ファイルのアドレスが無効です';
	@override String get groupFilePreview => 'ファイルプレビュー';
	@override String get groupFileUnnamed => '無題のファイル';
	@override String groupFileCategoryEmpty({required Object category}) => '${category}にファイルはありません';
	@override String get groupFileEmpty => 'グループファイルはありません';
	@override String get groupFileCategoryDoc => 'ドキュメント';
	@override String get groupFileCategoryImage => '画像';
	@override String get groupFileCategoryVideo => '動画';
	@override String get groupFileCategoryAudio => '音声';
	@override String get groupFileCategoryOther => 'その他';
	@override String get groupChat => 'グループチャット';
	@override String get image => '画像';
	@override String get imageMessage => '[画像]';
	@override String get initiateChat => 'グループチャットを開始';
	@override String get exportMyData => 'マイデータを書き出す';
	@override String get exportDataDesc => '個人情報、連絡先、チャット履歴を書き出します';
	@override String get customMessage => 'カスタムメッセージ';
	@override String get card => '名刺';
	@override String get messageWasWithdrawn => 'メッセージを取り消しました';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param}がメッセージを取り消しました';
	@override String get offline => 'オフライン';
	@override String get online => 'オンライン';
	@override String paramAlreadyExist({required Object param}) => '${param}は既に存在します';
	@override String get pin => 'ピン留め';
	@override String get pinned => 'ピン留め済み';
	@override String get rating => '評価';
	@override String readAgreeParam({required Object param}) => '${param}を読んで同意しました';
	@override String get remindMeLater => '後で知らせる';
	@override String get quickReplyManage => 'クイック返信を管理';
	@override String get quickReplyEmpty => 'クイック返信がありません。右下をタップして追加';
	@override String get quickReplyDuplicate => '内容がすでに存在します';
	@override String quickReplyMaxReached({required Object max}) => '最大 ${max} 件';
	@override String get quickReplyHint => '内容を入力...';
	@override String get muteMember => 'メンバーをミュート';
	@override String get unmuteMember => 'ミュート解除';
	@override String get muted => 'ミュート中';
	@override String mutedFor({required Object label}) => 'ミュート ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count} 分';
	@override String muteUnitHours({required Object count}) => '${count} 時間';
	@override String muteUnitDays({required Object count}) => '${count} 日';
	@override String get youAreMuted => 'ミュートされました';
	@override String youAreMutedWithTime({required Object minutes}) => 'ミュートされています。残り ${minutes} 分';
	@override String get repliedAt => '返信日時';
	@override String get reply => '返信';
	@override String get resendCode => '認証コードを再送';
	@override String get revoke => '送信取消';
	@override String get scanQrCodeBusinessCard => 'QRコード名刺をスキャン';
	@override String get scanQrEntry => 'QRコードをスキャン';
	@override String get privateChat => '個人チャット';
	@override String get sendFriendRequest => '友達追加リクエストを送信';
	@override String get sendMsgRejected => 'メッセージは送信されましたが、相手に拒否されました。';
	@override String get sendMessage => 'メッセージ';
	@override String get sendTo => '送信先';
	@override String get send => _root.common.buttonSend;
	@override String get sending => '送信中...';
	@override String get socialProfile => 'ソーシャルプロフィール';
	@override String get sureOpenTheFile => 'ファイルを開いてもよろしいですか？';
	@override String get titleMessage => 'メッセージ';
	@override String get unpin => 'ピン留めを解除';
	@override String get userData => 'ユーザーデータ';
	@override String get video => '動画';
	@override String get videoMessage => '[動画]';
	@override String get viewAttachments => '添付ファイルを表示';
	@override String get viewLargeImage => '拡大表示';
	@override String get voice => '音声';
	@override String get voiceMessage => '音声メッセージ';
	@override String get youWithdrewAMessage => 'あなたがメッセージを取り消しました';
	@override String get formatCheck => '形式チェック';
	@override String get featureRequest => '機能リクエスト';
	@override String get chatResend => '再送信';
	@override String get profileExportProfile => 'プロフィールをエクスポート';
	@override String get momentsSend => '送信';
	@override String get loginExpiredMessage => 'ログインの有効期限が切れました。再度ログインしてください';
	@override String get customImage => 'カスタム画像';
	@override String get burnAfterReading => '閲覧後自動削除';
	@override String get goodReadability => '読みやすい';
	@override String get profileCompleteness => 'プロフィールの完成度';
	@override String get tagStatistics => 'タグ統計';
	@override String get unsupportedMessageType => 'サポートされていないメッセージタイプ';
	@override String get passwordMismatch => 'パスワードが一致しません';
	@override String get pleaseTryAgainLater => '後でもう一度お試しください';
	@override String get historyUnavailable => '履歴メッセージは一時的に利用できません';
	@override String get historyUnavailableHint => 'サーバー側の履歴アーカイブが無効または利用できません。再試行をタップして再同期してください';
	@override String get momentsRecordVideo => '動画を撮影';
	@override String get momentsVisibilityPrivate => '非公開';
	@override String get momentsMediaTooManyImages => '画像は最大9枚まで選択できます';
	@override String get momentsMediaTooManyVideos => '動画は最大1つまで選択できます';
	@override String get momentsMediaMixedImageAndVideo => '画像と動画を同時に公開することはできません';
	@override String get momentsReplyPrefix => '返信 @';
	@override String get momentsReplySeparator => '：';
	@override String get momentsReplyingTo => '@{name}に返信中';
	@override String get sendNewMessage => '新しいメッセージを送信';
	@override String get markRead => '既読にする';
	@override String get markUnread => '未読にする';
	@override String get manualPendingBadge => '要対応';
	@override String get cancelManualPending => '要対応を解除';
	@override String get manualPendingOff => '要対応ではない';
	@override String manualPendingConflict({required Object param}) => 'サーバー側の現在状態：${param}';
	@override String get pleaseEnterSignature => 'ひとことを入力してください';
	@override String get exportProfile => 'プロフィールをエクスポート';
	@override String get setSignature => '署名を設定';
	@override String get setAvatar => 'アバターを設定';
	@override String fastForward({required Object seconds}) => '早送り ${seconds}秒';
	@override String get messageId => 'メッセージID';
	@override String get chatType => 'チャットタイプ';
	@override String get deletingMessage => '削除中...';
	@override String get deletingLocalMessage => 'ローカルメッセージ削除中...';
	@override String get quickReplyReceived => '受信しました';
	@override String get quickReplyThanks => 'ありがとう';
	@override String get quickReplyWait => '少し待ってください';
	@override String groupCategoryGroupCount({required Object count}) => '${count} グループ';
	@override String get groupAlbumCreateTitle => 'グループアルバムを作成';
	@override String get groupAlbumCreated => 'アルバムを作成しました';
	@override String get profileCompleted => 'プロフィールが完了しました！';
	@override String profileProgress({required Object percent}) => '${percent}% 完了';
	@override String createdAtLabel({required Object time}) => '作成日時: ${time}';
	@override String expiredAtLabel({required Object time}) => '有効期限: ${time}';
	@override String get myReceivedTab => '受信';
	@override String orderStatusLabel({required Object status}) => 'ステータス: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => '作成日時: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => '支払日時: ${time}';
	@override String get orderStatusPending => '未払い';
	@override String get orderStatusPaid => '支払済み';
	@override String get orderStatusRefunded => '返金済み';
	@override String get orderStatusExpired => '期限切れ';
	@override String get defaultFileName => 'ファイル';
	@override String get fileUrlInvalid => 'ファイルリンクが無効です';
	@override String get e2eeStatusAvailable => '利用可能';
	@override String get e2eeGenerateNewKey => '新しいキーを生成';
	@override String get e2eeGenerateNewKeyDesc => '新しいE2EEキーペアを生成します（古いメッセージは復号できなくなります）';
	@override String get e2eeActivated => '有効';
	@override String get e2eeCreatedAtLabel => '作成日時';
	@override String get e2eeGeneratingKey => 'キーを生成中です。お待ちください...';
	@override String get e2eeNewKeyGenerated => '新しいE2EEキーペアを生成しました！';
	@override String get webFeatureMultiDevice => 'マルチデバイス同期';
	@override String get webFeatureMultiDeviceDesc => 'スマートフォンとPCをシームレスに切り替え、メッセージをリアルタイム同期';
	@override String get webFeatureE2EE => 'エンドツーエンド暗号化';
	@override String get webFeatureE2EEDesc => 'すべてのメッセージをエンドツーエンドで暗号化し、プライバシーを保護';
	@override String get webFeatureFileTransfer => 'ファイル転送';
	@override String get webFeatureFileTransferDesc => 'ドラッグ&ドロップでファイルを送信、あらゆる形式に対応';
	@override String get webQRStatusWaiting => 'ImBoyスマートフォン版を開く ＞ メッセージ ＞ 右上のスキャン';
	@override String get webQRStatusScanned => 'スマートフォンで「ログインを確認」をタップしてください';
	@override String get webQRStatusVerifying => '確認中...';
	@override String get webQRStatusExpired => '更新ボタンを押して再度スキャンしてください';
	@override String get e2eeErrInvalidFormat => 'メッセージの形式が正しくありません。暗号化に失敗しました';
	@override String get e2eeRecreatingKey => 'キーを再作成中...';
	@override String get e2eeKeyRecreated => 'キーを再作成しました';
	@override String get e2eeRecoveryNewDeviceTitle => '新しいデバイスのログインを検出しました';
	@override String get e2eeRecoveryNewDeviceBody => 'メッセージを保護するため、このデバイスで新しいエンドツーエンド暗号化キーを生成しました。\n過去のメッセージは旧デバイスのキーで暗号化されているため、キーを復元しないと表示できません。「ローカルバックアップのインポート」から復元できます。';
	@override String get e2eeRecoveryDecryptFailedTitle => 'このメッセージを復号できません';
	@override String get e2eeRecoveryDecryptFailedBody => 'このメッセージは別のデバイスのキーで暗号化されています。\n\nデバイスを変更したりアプリを再インストールした場合は、暗号キーを復元してから過去のメッセージを閲覧してください。';
	@override String get e2eeRecoveryLater => '後で';
	@override String get e2eeRecoveryGoRecover => '復元へ';
	@override String get e2eeRecoveryBannerText => '暗号化された過去のメッセージを検出しました。閲覧にはキーの復元が必要です。タップして復元へ';
	@override String get liveRoomCreateTitle => '配信ルームを作成';
	@override String get liveRoomCreating => '作成中...';
	@override String get liveRoomWatch => '配信を見る';
	@override String get switchToVoiceInput => '音声入力に切り替え';
	@override String get switchToKeyboardInput => 'キーボード入力に切り替え';
	@override String get extraItems => '追加項目';
	@override String get messageInputHint => 'メッセージを入力...';
	@override String get invalidMessageType => '[未対応のメッセージ]';
	@override String get alipayLoginInterrupted => 'Alipayログイン処理がシステムによって中断されました。もう一度お試しください';
	@override String get burnReadBadge => '閲後';
	@override String get convertToText => '文字起こし';
	@override String get releaseConvertToText => '離すと文字起こし';
	@override String get voiceReleaseCancel => '離すとキャンセル';
	@override String get voiceReleaseCancelSend => '離すと送信をキャンセル';
	@override String get voiceSlideHint => '上にスワイプでキャンセル / 文字起こし';
	@override String get encryptedMessagePlaceholder => '[暗号化メッセージ]';
	@override String get e2eeDecryptStoreUnavailable => '暗号化ストレージに一時的にアクセスできないため、このメッセージを復号できませんでした。アプリを再起動してもう一度お試しください';
	@override String get invalidMessagePlaceholder => '[無効なメッセージ]';
	@override String get videoCallPlaceholder => '[ビデオ通話]';
	@override String get voiceCallPlaceholder => '[音声通話]';
	@override String get notFriendCannotSend => '友達ではないため送信できません';
	@override late final _Translations$chat$inbox$ja_JP inbox = _Translations$chat$inbox$ja_JP._(_root);
	@override String get multiSelect => '選択';
	@override String multiSelectCount({required Object count}) => '${count}件選択中';
	@override String multiSelectLimit({required Object count}) => '選択できるのは${count}件までです';
	@override String get multiSelectUnavailable => 'このメッセージは選択できません';
	@override String get multiSelectCancel => 'キャンセル';
	@override String get multiSelectDeselectAll => '全選択解除';
	@override String get multiSelectForwardEach => '個別に転送';
	@override String get multiSelectForwardBundle => 'まとめて転送';
	@override String get multiSelectExport => '書き出し';
	@override String get exportE2eeConfirmTitle => '暗号化された会話を書き出す';
	@override String get exportE2eeConfirmBody => '書き出した内容は暗号化環境の外に出ます。ファイルを入手した人は誰でも読み取れます。';
	@override String get exportConfirmOk => 'それでも書き出す';
	@override String get exportConfirmCancel => 'キャンセル';
	@override String get exportShared => '共有しました';
	@override String get exportFailed => '書き出しに失敗しました';
	@override String get exportNothingToExport => '書き出せるメッセージがありません';
	@override String get exportPlaceholderImage => '[画像]';
	@override String get exportPlaceholderVoice => '[音声]';
	@override String get exportPlaceholderVideo => '[動画]';
	@override String get exportPlaceholderFile => '[ファイル]';
	@override String get exportPlaceholderLocation => '[位置]';
	@override String get exportPlaceholderExpression => '[スタンプ]';
	@override String get exportPlaceholderMessage => '[メッセージ]';
	@override String get exportLabelConversation => '会話';
	@override String get exportLabelExportedAt => '書き出し日時';
	@override String get exportLabelCount => '件数';
	@override String get exportHtmlTitle => 'IMBoy チャット履歴';
	@override String get exportHtmlLang => 'ja-JP';
	@override String get unknownSender => '不明な送信者';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name}（${size}）';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds}秒';
	@override String get bundleInvalidOrEmpty => '無効または空のチャット履歴';
	@override String bundleForwardedBy({required Object name}) => '${name} が転送';
	@override String get retrySubmitted => '再送信をリクエストしました。確認を待っています。';
	@override String get retryAwaitingConfirmation => '送信結果を確認できていません。再送信しないでください。';
	@override String get chatStatusOutcomeUnknown => '今回の送信は拒否されました。送信結果は未確認です';
	@override String get e2eeMsgBeforeDevice => 'このメッセージはこのデバイスの参加前に送信されたため、このデバイスでは表示できません';
	@override String get e2eeMsgBeforeDeviceTapHint => 'このメッセージはこのデバイスを含めずに暗号化されています（例: 機種変更前の履歴）。ここでは復号できません。このデバイスで送受信する新しいメッセージには影響しません';
}

// Path: common
class _Translations$common$ja_JP extends Translations$common$zh_CN {
	_Translations$common$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get about => '概要';
	@override String get aboutApp => 'このアプリについて';
	@override String get accept => '承認';
	@override String get acceptFriendRequest => '友達リクエストを承認';
	@override String get addFriend => '友達を追加';
	@override String get dataNotFound => 'ページのデータが存在しないか、期限切れです';
	@override String get smallChange => '残高';
	@override String get addTag => 'タグを追加';
	@override String get addToContacts => '連絡先に追加';
	@override String get addToDenylist => 'ブロックリストに追加';
	@override String get added => '追加済み';
	@override String get addedToDenylistTips => 'ブロックリストに追加しました。相手からのメッセージは届きません。';
	@override String get all => 'すべて';
	@override String get allTime => 'すべての期間';
	@override String get allTypes => 'すべてのタイプ';
	@override String get allowSearchMe => '検索を許可する';
	@override String get allowedBeSearched => '最近新規登録し、検索を許可している友達';
	@override String get appSizeTips => 'アプリ実行に必要なファイルが含まれます。APKファイル、最適化されたコンパイラ出力、解凍されたネイティブライブラリなど。';
	@override String get applyAddFriend => '友達追加リクエスト';
	@override String get awaitingVerification => '検証待ち';
	@override String get buttonAccomplish => '完了';
	@override String get buttonAdd => '追加';
	@override String get buttonBack => '戻る';
	@override String get bindMobileAndEmailTips => '携帯電話番号とメールアドレスを登録して、アカウントのセキュリティを向上させましょう';
	@override String get bindNow => '今すぐ登録';
	@override String get buttonCancel => 'キャンセル';
	@override String get buttonCreate => '作成';
	@override String get phoneInputHint => '電話番号を入力';
	@override String get buttonMore => 'その他';
	@override String get buttonRefresh => '更新';
	@override String get buttonClose => '閉じる';
	@override String get buttonConfirm => '確認';
	@override String get buttonContinue => '続行';
	@override String get buttonGotIt => 'わかりました';
	@override String get buttonCopy => 'コピー';
	@override String get buttonDelete => '削除';
	@override String get buttonLogout => 'ログアウト';
	@override String get buttonOk => 'OK';
	@override String get buttonRetry => 'リトライ';
	@override String get buttonSave => '保存する';
	@override String get buttonSelectFromAlbum => 'アルバムから選択';
	@override String get buttonSend => '送信';
	@override String get buttonTakingPictures => '写真を撮る';
	@override String get cacheTips => 'キャッシュはアプリ使用中に生成される一時データです。キャッシュを削除しても正常な使用には影響しません。';
	@override String get callDuration => '通話時間';
	@override String get callEnded => '通話終了';
	@override String get calling => '通話中';
	@override String get returnToCall => '現在の通話に戻る';
	@override String get callInProgressHint => '通話中のため新しい通話を開始できません';
	@override String get networkUnstable => 'ネットワークが不安定です';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => '操作が完了しました';
	@override String get save => _root.common.buttonSave;
	@override String get reset => 'リセット';
	@override String get clear => '消去';
	@override String saveTag({required Object count}) => 'タグを保存 (${count})';
	@override String get cancelLogoutBody => 'このアカウントはログアウト猶予期間中です。ログインに成功すると、ログアウト処理が中止されます。ログアウトを続ける場合は、ログアウト申請を送信後15日間はIMBoyにログインしないでください。';
	@override String get cancelLogoutTitle => 'ログアウト処理を中止しますか？';
	@override String get cancelled => 'キャンセルしました';
	@override String get chatSettingBackground => 'チャット背景';
	@override String get chatSettingPinnedSuccess => 'ピン留めしました';
	@override String get chatSettingUnpinnedSuccess => 'ピン留めを解除しました';
	@override String get chatSettings => 'チャット設定';
	@override String get chatStatusFailed => '失敗';
	@override String get chatErrorInDenylist => '相手にブロックされています';
	@override String get checkForUpdates => '更新を確認';
	@override String get clearAll => 'すべて削除';
	@override String get clearChatRecord => 'チャット履歴を消去';
	@override String get complaintSuccess => '通報を送信しました';
	@override String get complaintFailed => '通報の送信に失敗しました。後でもう一度お試しください';
	@override String get confirmDeleteChatRecord => 'チャット履歴を削除してもよろしいですか？';
	@override String get confirmRecoverSuccess => 'パスワードを変更しました。';
	@override String get contactSetting => '連絡先設定';
	@override String get contactTags => '連絡先タグ';
	@override String get contactInfoNotSynced => '連絡先情報が未同期です';
	@override String get continueDownloading => 'ダウンロードを続行';
	@override String get copy => 'コピー';
	@override String get createGroupF2fConfirmTips => 'これらの友達もグループチャットに参加します';
	@override String get createGroupF2fTips => '近くの友達と同じ4桁の数字を入力して、同じグループチャットに入ります';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => '削除すると復元できません。このコレクションを削除してもよろしいですか？';
	@override String get deleteContact => '連絡先を削除';
	@override String get deleteForEveryone => 'すべてのユーザーのメッセージを削除';
	@override String get deleteForMe => '自分のメッセージを削除';
	@override String get deleteTagTips => 'タグを削除しても、タグ内の連絡先は削除されません';
	@override String get deleteThisDevice => 'このデバイスを削除';
	@override String get deleteThisDeviceTips => '削除後、次回このデバイスでログインする際にセキュリティ認証が必要です。';
	@override String get denylistNoteDesc => 'ブロックされたユーザーはあなたにメッセージを送信できず、あなたのモーメンツも表示できません。ユーザーをクリックして詳細を確認できます。';
	@override String get denylistNoteTitle => 'ブロックリストについて';
	@override String get details => '詳細';
	@override String get deviceDetails => 'デバイス詳細';
	@override String get downloaded => 'ダウンロード済み';
	@override String get edit => '編集';
	@override String get editTag => 'タグを編集';
	@override String errorEmptyDirectory({required Object param}) => '${param}は空です';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param}は無効です';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => '${param}の長さは${min}から${max}の間である必要があります';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => 'パスワードが間違っています';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param}は必須です';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => 'フィードバック';
	@override String get feedbackContentRequired => 'フィードバック内容を空にすることはできません';
	@override String get feedbackDetails => 'フィードバック詳細';
	@override String get feedbackSuccessMsg => 'フィードバックをいただきありがとうございます。できるだけ早く対応いたします！';
	@override String get followSystemTips => 'オンにすると、システムのダークモードのオン/オフに従います';
	@override String get themeBrowserLocalOnly => 'テーマ設定はこのブラウザーにのみ保存され、他のデバイスには同期されません。';
	@override String get genderUpdateFailed => '性別設定に失敗しました。もう一度お試しください';
	@override String get groupAnnouncement => 'グループのお知らせ';
	@override String get groupFileUploadSuccess => 'ファイルをアップロードしました';
	@override String get groupFileUploadFailed => 'ファイルのアップロードに失敗しました。後でもう一度お試しください';
	@override String groupFileUploadRetry({required Object name}) => '「${name}」のアップロードを再試行';
	@override String get groupFileDeleteSuccess => 'ファイルを削除しました';
	@override String get groupFileDeleteFailed => '削除に失敗しました。後でもう一度お試しください';
	@override String get groupFileUploadTooltip => 'ファイルをアップロード';
	@override String get groupFileSearch => 'グループファイルを検索';
	@override String get groupFileReadFailed => 'ファイルの読み込みに失敗しました。もう一度お試しください';
	@override String get groupFileDeleteTitle => 'グループファイルを削除';
	@override String groupFileDeleteConfirm({required Object name}) => 'ファイル「${name}」を削除しますか？';
	@override String get groupFileImageLoadFailed => '画像の読み込みに失敗しました';
	@override String get groupFileOpenFailed => 'ファイルリンクを開けません';
	@override String get groupFileCategoryAll => 'すべて';
	@override String get groupFileSearchEmpty => '一致するファイルが見つかりません';
	@override String get groupFileAudioLoadFailed => '音声の読み込みに失敗しました';
	@override String get groupFileAudioLoading => '音声を読み込み中...';
	@override String groupQrcodeTips({required Object days, required Object date}) => 'このQRコードは${days}日内（${date}まで）有効です。再度入ると更新されます';
	@override String get helpDocument => 'ヘルプドキュメント';
	@override String incomingCall({required Object param}) => '${param}からの着信';
	@override String get installNow => '今すぐインストール';
	@override String iosAppIdUnknown({required Object param}) => 'AppStoreに未上架またはAppID[${param}]が存在しません';
	@override String get koKr => '韓国語（韓国）';
	@override String get languageSetting => '言語設定';
	@override String get lastActiveTips => 'デバイスが安全な状態のとき、友達メッセージの適時な送受信を維持するためにログイン時間が自動的に延長され、このとき最終アクティブ時間が更新されます。';
	@override String get lastSeenJustNow => 'たった今オンライン';
	@override String get lastSeenLongTimeAgo => 'ずっと前にオンライン';
	@override String lastSeenMonthsAgo({required Object param}) => '${param}ヶ月前';
	@override String get loadError => '読み込みに失敗しました。もう一度お試しください';
	@override String get loadMore => 'もっと読み込む';
	@override String get loading => '読み込み中';
	@override String get locationMessage => '位置メッセージ';
	@override String get loginDeviceManagementTips => 'あなたのアカウントは以下のデバイスでログインしたことがあります。デバイスを削除できます。削除後、次回そのデバイスでログインする際にセキュリティ認証が必要です。';
	@override String get logoutFailed => 'ログアウトに失敗しました';
	@override String get messageCall => 'メッセージを送る';
	@override String get messageContent => 'メッセージ内容';
	@override String get messageRevoked => 'メッセージが取り消されました';
	@override String get quoteMessageNotAvailable => '引用されているメッセージは利用できません';
	@override String get quoteMessageUnavailable => '引用されたメッセージは期限切れか、アクセス可能な履歴の範囲外の可能性があります。再試行するか送信者に確認してください。';
	@override String get quoteMessageAuthorizationUnavailable => 'この過去のメッセージへのアクセス権を確認できません。後でもう一度試すか、会話の管理者に確認してください。';
	@override String get quoteMessageExpired => '引用されたメッセージは期限切れで復元できません。送信者に内容を確認してください。';
	@override String get quoteMessageForbidden => 'この引用メッセージを表示する権限がありません。会話の管理者に権限を確認してください。';
	@override String get quoteMessageLoadFailed => '引用メッセージを読み込めませんでした。接続を確認して、もう一度タップしてください。';
	@override String get quoteMessageUndecryptable => 'この端末では引用メッセージを復号できません。再試行するか、送信者に再送を依頼してください。';
	@override String get microphone => 'マイク';
	@override String get microphonePermissionNotObtained => 'マイク権限が取得できませんでした';
	@override String get moreInfo => '詳細情報';
	@override String get nearbyPeopleTips => '近くの人と連絡先を交換して、新しい友達を作りましょう';
	@override String get needContinueWorkHard => '引き続き頑張る必要があります';
	@override String networkErrorWithAction({required Object param}) => '${param}が失敗しました。ネットワーク接続を確認してください';
	@override String get networkException => 'ネットワーク接続異常';
	@override String get errorNetwork => 'ネットワークエラー';
	@override String get networkExceptionPlaseNeedNetworkToViewData => 'ネットワーク状態が異常です。データを表示するにはネットワークを開く必要があります';
	@override String get newVersionDetected => '新しいバージョンを検出しました';
	@override String newVersionDetectedWithVersion({required Object param}) => '新しいバージョン ${param} を検出しました';
	@override String get nextStep => '次へ';
	@override String get nicknameEmojiOnlyError => 'ニックネームは絵文字のみにすることはできません';
	@override String get nicknameEmptyError => 'ニックネームを空にすることはできません';
	@override String get nicknameLengthError => 'ニックネームの長さは2〜24文字である必要があります';
	@override String get nicknameSensitiveWordError => 'ニックネームに敏感な単語が含まれています。再度入力してください';
	@override String get nicknameUpdateFailed => 'ニックネームの変更に失敗しました。もう一度お試しください';
	@override String get nicknameWhitespaceError => 'ニックネームは空白のみにすることはできません';
	@override String get noAvatar => 'アバターなし';
	@override String get noBarcodeFound => 'バーコードが見つかりません！';
	@override String get noContacts => '連絡先なし';
	@override String get noConversationMessages => 'チャットメッセージなし';
	@override String get noData => 'データなし';
	@override String get noMembersInCurrentTag => '現在のタグにメンバーがいません';
	@override String get noNewFriends => '新しい友達はいません';
	@override String get noPermission => '権限がありません';
	@override String get noReply => '返信なし';
	@override String get noUpdateDescription => '更新説明なし';
	@override String get notAuthorizedLatLong => 'まだ経度緯度の取得を許可していません';
	@override String get notLoggedIn => 'ログインしていません';
	@override String get notBad => '悪くない';
	@override String get notBound => '未登録';
	@override String get notFilled => '未入力';
	@override String get notInstallAnyMapApp => '地図アプリがインストールされていません';
	@override String get notReceiveCoeQ => '認証コードが届きませんか？';
	@override String get notSet => '未設定';
	@override String get notTurnedLocationService => 'まだ位置情報サービスを開いていません';
	@override String get nowNewVersion => '新しいバージョンは検出されませんでした';
	@override String get offlineNotification => 'オフライン通知';
	@override String get operationFailedAgainLater => '操作に失敗しました。後でもう一度お試しください';
	@override String get pauseDownloading => 'ダウンロードを一時停止';
	@override String get peerNoResponse => '相手が応答していません...';
	@override String get permissionAcquisitionFailed => '権限の取得に失敗しました';
	@override String get personalCard => '個人名刺';
	@override String get personalInformation => '個人情報';
	@override String get pinCodeFillTips => 'すべてのマス目を埋めてください';
	@override String get profileSettings => 'プロフィール設定';
	@override String get reEdit => '再編集';
	@override String get regionSearchHint => '地域名で検索';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => '選択中: ${region}（第 ${level} 階層）。このまま完了できます。さらに下の階層を選ぶこともできます。';
	@override String get releaseFingerCancelSending => '指を離して送信をキャンセル';
	@override String get removeContactFromTag => 'タグから連絡先を削除';
	@override String get removeMember => 'メンバーを削除';
	@override String get atMentionYouTag => '[@あなた] ';
	@override String get atMentionLeftMember => '@退会済みメンバー';
	@override String get muteNotifications => '通知をオフ';
	@override String get muteNotificationsHint => 'オンにすると新着通知は届きませんが、会話リストで未読は確認できます';
	@override String get revokeExpired => '2分を超過しているため、取り消せません';
	@override String get quickReplyAddTitle => 'クイック返信を追加';
	@override String get quickReplyEditTitle => 'クイック返信を編集';
	@override String get removeAdmin => '管理者を解除';
	@override String get setAdminConfirm => 'このメンバーを管理者に設定しますか？';
	@override String get removeAdminConfirm => 'このメンバーの管理者権限を解除しますか？';
	@override String get unmuteMemberConfirm => 'このメンバーのミュートを解除しますか？';
	@override String get kickMemberConfirm => 'このメンバーをグループから削除しますか？';
	@override String get setAdminSuccess => '管理者に設定しました';
	@override String get setAdminFailed => '管理者の設定に失敗しました';
	@override String get removeAdminSuccess => '管理者を解除しました';
	@override String get removeAdminFailed => '管理者の解除に失敗しました';
	@override String get muteMemberSuccess => 'ミュートしました';
	@override String get muteMemberFailed => 'ミュートに失敗しました';
	@override String get unmuteMemberSuccess => 'ミュートを解除しました';
	@override String get unmuteMemberFailed => 'ミュート解除に失敗しました';
	@override String get kickMemberSuccess => 'メンバーを削除しました';
	@override String get kickMemberFailed => 'メンバーの削除に失敗しました';
	@override String get notMuted => 'ミュートされていません';
	@override String get muteDuration => 'ミュート期間';
	@override String get muteDuration1hour => '1時間';
	@override String get muteDuration1day => '1日';
	@override String get muteDuration7days => '7日';
	@override String get muteDuration5min => '5分';
	@override String get muteDuration10min => '10分';
	@override String get muteDuration30min => '30分';
	@override String get muteDuration30days => '30日';
	@override String muteUnitSeconds({required Object count}) => '${count}秒';
	@override String get throttleWarning => '操作が頻繁すぎます。後でもう一度お試しください';
	@override String throttleRetryAfter({required Object seconds}) => '操作が頻繁すぎます。${seconds} 秒後にもう一度お試しください';
	@override String get mutedCannotSend => 'ミュート中はメッセージを送信できません';
	@override String get resetFilters => 'フィルターをリセット';
	@override String get saveQrCode => 'QRコードを保存';
	@override String get saveSuccess => '保存しました';
	@override String get scanQrcodeAddFriend => '上のQRコードをスキャンして友達に追加してください';
	@override String get search => '検索';
	@override String get searchScope => '検索範囲';
	@override String get searchAll => 'すべてのメッセージ';
	@override String get searchChatContent => 'チャット内容を検索';
	@override String get searchChatRecord => 'チャット履歴を検索';
	@override String get searchError => '検索エラー';
	@override String get searchHint => 'キーワードを入力してメッセージを検索';
	@override String get searchHistory => '検索履歴';
	@override String get searchLocation => '場所を検索';
	@override String get searchMessagesHint => 'チャット内容を検索';
	@override String get searchNoFound => '検索結果が空です :(';
	@override String get searchNoResults => '検索結果なし';
	@override String get noSearchHistory => '検索履歴なし';
	@override String get searchResults => '検索結果';
	@override String get selectAll => 'すべて選択';
	@override String get selectContacts => '連絡先を選択';
	@override String get selectedRegion => '選択した地域';
	@override String get sendMsgNotFriendTips => '相手が友達認証をオンにしています。まだ友達ではありません。先に友達認証リクエストを送信してください。相手が承認するとチャットできます。';
	@override String get share => '共有';
	@override String get slideUpCancelSending => '指を上にスワイプして送信をキャンセル';
	@override String get storagePermissionNotObtained => 'ストレージ権限が取得できませんでした';
	@override String get submittedAt => '提出日時';
	@override String get sureDeleteData => '削除してもよろしいですか？削除後は復元できません。';
	@override String get sureDeleteGroupChatRecord => 'グループのチャット履歴を削除してもよろしいですか？';
	@override String get switchEnvironment => '環境を切り替え';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		other: '${n}日前',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		other: '${n}時間前',
	);
	@override String get timeJustNow => 'たった今';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n,
		other: '${n}分前',
	);
	@override String get tipConnectDesc => 'ネットワークなし';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => '連絡先「${param}」を削除し、同時にその連絡先とのチャット履歴を削除します';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => 'デバイスの${param1}%ストレージ容量を占めています(${param2})';
	@override String get tipDraft => '下書き';
	@override String get tipFailed => '操作に失敗しました！';
	@override String get tipSuccess => '操作が成功しました！';
	@override String get tipTips => 'ヒント';
	@override String get titleContact => '連絡先';
	@override String get today => '今日';
	@override String get unknown => '不明';
	@override String get unknownMessage => '不明なメッセージ';
	@override String get updateLog => '更新ログ';
	@override String get updateNow => '今すぐ更新';
	@override String get uploading => 'アップロード中';
	@override String get uploadSuccess => 'アップロードしました';
	@override String get uploadFailed => 'アップロードに失敗しました';
	@override String get userDataTips => 'アプリ実行に必要なファイル、チャットメッセージ、友達関係などすべての記録データが含まれます。';
	@override String get userDisabledOrDeleted => 'ユーザーは無効化または削除されました';
	@override String get userNotExist => 'ユーザーが存在しません';
	@override String get version => 'バージョン';
	@override String get videoCall => 'ビデオ通話';
	@override String get viewAllGroupMember => 'すべてのグループメンバーを表示';
	@override String get voiceCall => '音声通話';
	@override String get groupCall => 'グループ通話';
	@override String get callDisconnected => '通話が切断されました';
	@override String get connecting => '接続中…';
	@override String get voiceInputNotImplemented => '音声入力機能は未実装です';
	@override String get waitingDownload => 'ダウンロード待ち';
	@override String get waitingPeerAccept => '相手の承認を待っています...';
	@override String get warning => '注意';
	@override String get webpageLoading => 'ウェブページ読み込み中...';
	@override String get yesterday => '昨日';
	@override String get confirmRemoveFromDenylist => 'このユーザーをブロックリストから削除してもよろしいですか？';
	@override String get buttonRemove => '削除';
	@override String get removedFromDenylist => 'ブロックリストから削除しました';
	@override String get newEmailAddress => '新しいメールアドレス';
	@override String get emailAddress => 'メールアドレス';
	@override String get enterEmailAddress => 'メールアドレスを入力してください';
	@override String get getVerificationCode => '認証コードを取得';
	@override String get confirmChange => '変更を確認';
	@override String get verificationCodeSentToEmail => '認証コードをこのメールアドレスに送信します。有効期限内に確認を完了してください';
	@override String get verificationCodeSentToMobile => '認証コードをこの携帯電話に送信します。有効期限内に確認を完了してください';
	@override String get sendFailed => '送信に失敗しました';
	@override String get forceOffline => 'オフラインにする';
	@override String get forceDeviceOffline => 'このデバイスをオフラインにする';
	@override String get forceDeviceOfflineConfirm => 'このデバイスにオフラインコマンドを送信します。続行しますか？';
	@override String get confirmForceOffline => 'オフラインにする';
	@override String get forceOfflineCommandSent => 'オフラインコマンドを送信しました';
	@override String get feedbackSlogan => 'ご提案は改善の原動力です';
	@override String get newFeedback => '新しいフィードバック';
	@override String get feedbackHistory => 'フィードバック履歴';
	@override String get confirmDelete => '削除確認';
	@override String get verificationCode => '認証コード';
	@override String get feedbackContent => 'フィードバック内容';
	@override String get officialReply => '公式返信';
	@override String get setPasswordSecurityTips => 'アカウントのセキュリティを強化し、認証コードを取得できないためにログインできないのを防ぐために、ログインパスワードを設定してください。';
	@override String get locationHidden => '位置情報を非表示にしました';
	@override String get locationVisible => '位置情報を表示しました';
	@override String get noNearbyPeople => '近くに人はいません';
	@override String get clickSearchButtonToFind => '上の検索ボタンをクリックして近くの人を探してください';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => '機能は開発中です...';
	@override String get addedToDenylist => 'ブロックリストに追加しました';
	@override String get groupAnnouncementPublish => '公告を公開';
	@override String get pleaseEnterAnnouncementContent => '公告内容を入力してください';
	@override String get selectExpirationDateOptional => '有効期限を選択（オプション）';
	@override String get groupAnnouncementDeleteConfirm => 'この公告を削除してもよろしいですか？';
	@override String get groupAnnouncementDelete => '削除';
	@override String get groupAnnouncementLoadFailed => 'お知らせの読み込みに失敗しました。後でもう一度お試しください';
	@override String get groupAnnouncementPublishFailed => 'お知らせの公開に失敗しました';
	@override String get groupAnnouncementPublishSuccess => 'お知らせを公開しました';
	@override String get groupAnnouncementDeleteFailed => 'お知らせの削除に失敗しました';
	@override String get groupAnnouncementDeleteSuccess => 'お知らせを削除しました';
	@override String get privacyClearChatHistory => 'チャット履歴を消去';
	@override String get privacyClearChatHistoryConfirm => 'すべてのチャット履歴を消去してもよろしいですか？この操作は取り消せません。';
	@override String get privacyLogoutAccountConfirm => 'アカウントを削除してもよろしいですか？この操作によりアカウントとすべてのデータが永久に削除され、復元することはできません。';
	@override String get privacySettings => 'プライバシー設定';
	@override String get searchSettings => '検索設定';
	@override String get allowSearchByAccount => 'アカウントで検索を許可';
	@override String get allowSearchByAccountDesc => '他のユーザーがあなたのアカウントであなたを見つけることができます';
	@override String get allowAddByPhone => '電話番号で追加を許可';
	@override String get allowAddByPhoneDesc => '他のユーザーがあなたの電話番号で友達として追加できます';
	@override String get allowAddByQR => 'QRコードで追加を許可';
	@override String get allowAddByQRDesc => '他のユーザーがあなたのQRコードをスキャンして友達として追加できます';
	@override String get statusSettings => 'ステータス設定';
	@override String get showOnlineStatus => 'オンラインステータスを表示';
	@override String get showOnlineStatusDesc => 'オフにすると、友達はあなたのオンライン状態と最終ログイン時間を見ることができません。メッセージの配信には影響しません';
	@override String get allowNearbyVisible => '近くの人に表示';
	@override String get dataSettings => 'データ設定';
	@override String get clearChatRecords => 'チャット履歴を消去';
	@override String get clearChatRecordsDesc => 'すべてのチャット履歴を消去します。この操作は取り消せません';
	@override String get deleteAccountAction => 'アカウントを削除';
	@override String get deleteAccountActionDesc => 'アカウントとすべてのデータを完全に削除します。この操作は取り消せません';
	@override String get chatHistoryCleared => 'チャット履歴を消去しました';
	@override String get chatDeleteMessage => 'メッセージを削除';
	@override String get chatCopy => 'コピー';
	@override String get chatSaveImage => '画像を保存';
	@override String get chatDeleteLocalOnly => 'ローカルのみ削除';
	@override String get chatDeleteFailed => '削除に失敗しました';
	@override String get chatNetworkErrorDeleteLocal => 'ネットワーク接続に失敗しました。ローカルメッセージのみ削除しますか？';
	@override String get chatDeleteConfirm => 'このメッセージを削除してもよろしいですか？この操作は取り消せません。';
	@override String get chatDeleteOnlyLocal => '自分のみ削除、相手には表示されます';
	@override String get chatDeleteAll => 'すべてのユーザーのチャットから削除、取り消せません';
	@override String get chatInitFailed => 'チャットの初期化に失敗しました';
	@override String get cameraShootFailed => '撮影に失敗しました';
	@override String get cameraCapture => '撮影';
	@override String get cameraModePhoto => '写真';
	@override String get cameraModeVideo => '動画';
	@override String get cameraRetake => '撮り直す';
	@override String get cameraUse => '使用する';
	@override String get cameraNoDevice => '利用可能なカメラがありません';
	@override String get avatarEditAvatar => 'アバターを編集';
	@override String get backgroundUseCustomColor => 'カスタム色を使用';
	@override String get backgroundOnlySolidColor => '単色背景にのみ適用されます';
	@override String get backgroundSelectColor => '色を選択';
	@override String get profileShareProfile => 'プロフィールを共有';
	@override String get tagClearAllConfirm => 'すべてのタグを消去してもよろしいですか？';
	@override String get tagClearAll => 'すべて消去';
	@override String get audioPlayFailed => '再生に失敗しました';
	@override String forcedOfflineByDevice({required Object device}) => 'デバイス【${device}】により強制ログアウトされました';
	@override String get loadingTagDataFailed => 'タグデータの読み込みに失敗しました';
	@override String get pleaseEnterContent => '内容を入力してください';
	@override String get comingSoon => '近日公開';
	@override String get backgroundTransparency => '背景の透明度';
	@override String get defaultBackground => 'デフォルト背景';
	@override String get solidColorBackground => '単色背景';
	@override String get selectImageFailed => '画像の選択に失敗しました';
	@override String get locationSelectNotImplemented => '位置選択機能は実装されていません';
	@override String get selectLocationFailed => '位置の選択に失敗しました';
	@override String get sendCardNotImplemented => '名刺送信機能は実装されていません';
	@override String get voiceSendFailed => '音声の送信に失敗しました';
	@override String get featureNotImplemented => 'この機能はまだ実装されていません';
	@override String get sendCollectionNotImplemented => 'コレクション送信機能は実装されていません';
	@override String get fileOpenNotImplemented => 'ファイルを開く機能は実装されていません';
	@override String get fileShareNotImplemented => 'ファイル共有機能は実装されていません';
	@override String get retrySuccess => 'リトライしました';
	@override String get deleteSuccess => '削除しました';
	@override String get localDeleteSuccess => 'ローカル削除に成功しました';
	@override String get localDeleteFailed => 'ローカル削除に失敗しました';
	@override String get revokeSuccess => '取り消しました';
	@override String get editContentCannotBeEmpty => '編集内容を空にすることはできません';
	@override String get editSuccess => '編集しました';
	@override String get enabled => '有効';
	@override String get disabled => '無効';
	@override String get fontSizeSettingUpdated => 'フォントサイズ設定を更新しました';
	@override String get fontSizeSetting => 'フォントサイズ設定';
	@override String get fontTooSmallMayAffect => 'フォントが小さすぎて読みやすさに影響する可能性があります';
	@override String get dragSliderAdjustFontSize => 'スライダーをドラッグしてフォントサイズを調整';
	@override String get personalInfo => '個人情報';
	@override String get nicknameNotSet => 'ニックネームが設定されていません';
	@override String get basicInfo => '基本情報';
	@override String get contactInfo => '連絡先情報';
	@override String get editTags => 'タグを編集';
	@override String get quickActions => 'クイックアクション';
	@override String get noNewFriendRequests => '現在新しい友達リクエストはありません';
	@override String get pleaseEnterVerificationMessage => '認証メッセージを入力してください';
	@override String get unknownRegion => '未知の地域';
	@override String get noCommonGroups => '共通のグループはありません';
	@override String get noMoreInfo => 'これ以上の情報はありません';
	@override String get verificationMessage => '認証メッセージ';
	@override String burnEnabledMessage({required Object duration}) => 'オンにした後：メッセージは閲覧後 ${duration} で自動削除されます';
	@override String get burnDisabledMessage => 'オフにした後：メッセージは自動削除されません';
	@override String get noGroupAnnouncement => 'グループ公告はありません';
	@override String get featureComingSoon => '近日公開';
	@override String get understood => '了解しました';
	@override String get noProblem => '問題ありません';
	@override String get onMyWay => 'すぐに向かいます';
	@override String get operationOptions => '操作オプション';
	@override String get copyTextContent => 'テキストをコピー';
	@override String get shareWithOtherFriends => '他の友達と共有';
	@override String get addTagsToFavorites => 'コレクションにタグを追加';
	@override String get addRemarkToFavorites => 'コレクションに備考を追加';
	@override String get deleteThisCollection => 'このコレクションを削除';
	@override String get changeSuccess => '変更しました';
	@override String get lengthOk => '長さはOKです';
	@override String get confirmNewPassword => '新しいパスワードを確認';
	@override String get validationPassed => '検証に合格しました';
	@override String get momentsContentHint => '何か書く...';
	@override String get momentsAddMedia => 'メディアを追加';
	@override String get momentsAllowUidsLabel => '公開対象 UID リスト（カンマ区切り）';
	@override String get momentsNoData => 'モーメントはありません';
	@override String get momentsDeleteConfirm => 'このモーメントを削除しますか？';
	@override String get momentsDeleteCommentConfirm => 'このコメントを削除しますか？';
	@override String get momentsNotFound => 'モーメントが存在しないか、表示する権限がありません';
	@override String get momentsContentOrMediaRequired => '内容またはメディアを少なくとも1つ入力してください';
	@override String get momentsPublishFailed => '公開に失敗しました';
	@override String get momentsAllowComment => 'コメントを許可';
	@override String get momentsNoComments => 'コメントはありません';
	@override String get momentsCommentFailed => 'コメントの送信に失敗しました。後でもう一度お試しください';
	@override String get momentsDeleteFailed => '削除に失敗しました。後でもう一度お試しください';
	@override String get momentsReportSubmitted => '通報を送信しました';
	@override String get momentsReportFailed => '通報に失敗しました。後でもう一度お試しください';
	@override String get momentReportReasonSpam => 'スパム・広告';
	@override String get momentReportReasonHarassment => '嫌がらせ';
	@override String get momentReportReasonPorn => 'わいせつ';
	@override String get momentReportReasonFraud => '詐欺';
	@override String get momentReportReasonInfringement => '著作権侵害';
	@override String get momentReportReasonOther => 'その他';
	@override String get momentReportReasonPrompt => '理由を選択';
	@override String get momentsLoadMoreComments => 'コメントをさらに読み込む';
	@override String get momentsUploadFailed => 'メディアのアップロードに失敗しました。後でもう一度お試しください';
	@override String get saveFailed => '保存に失敗しました';
	@override String get confirm => '確認';
	@override String get success => '成功しました';
	@override String get personalDisplay => '個人表示';
	@override String get personalSignature => '署名';
	@override String get personalBackground => '個人背景';
	@override String get expression => 'スタンプ';
	@override String get extendedInfo => '拡張情報';
	@override String get profession => '職業';
	@override String get shareFailed => '共有に失敗しました';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => '${param} 形式のプロフィールをエクスポートし、クリップボードにコピーしました';
	@override String get setRegion => '地域を設定';
	@override String get deleteOperationAbnormal => '削除操作が異常です。もう一度お試しください';
	@override String get revoking => '取り消し中...';
	@override String get editing => '編集中...';
	@override String get messageIdCannotBeEmpty => 'メッセージIDが空です。操作を実行できません';
	@override String get startRevokeMessageFlow => 'メッセージ取り消しフローを開始';
	@override String get revokeMessageTracking => 'メッセージ取り消し追跡';
	@override String get useNewActionMechanism => '新しいアクションメカニズムを使用';
	@override String get revokeMessageSendResult => 'メッセージ取り消し送信結果';
	@override String get revokeRequestSendComplete => '取り消しリクエスト送信完了';
	@override String get revokeFailed => '取り消しに失敗しました';
	@override String get revokeMessageException => 'メッセージ取り消し例外';
	@override String get revokeOperationAbnormal => '取り消し操作が異常です';
	@override String get startEditMessageFlow => 'メッセージ編集フローを開始';
	@override String get editMessageTracking => 'メッセージ編集追跡';
	@override String get newContent => '新しいコンテンツ';
	@override String get editMessageSendResult => 'メッセージ編集送信結果';
	@override String get editRequestSendComplete => '編集リクエスト送信完了';
	@override String get editFailed => '編集に失敗しました';
	@override String get editMessageException => 'メッセージ編集例外';
	@override String get editOperationAbnormal => '編集操作が異常です';
	@override String get error => 'エラー';
	@override String get cannotOpenWebpage => 'ウェブページを開けません';
	@override String get selectImageFailedWithError => '画像の選択に失敗しました';
	@override String get reactionAdded => 'リアクションを追加しました';
	@override String get reactionCancelled => 'リアクションをキャンセルしました';
	@override String get retryFailedPleaseCheckNetwork => 'リトライに失敗しました。ネットワーク接続を確認してください';
	@override String get retryAbnormal => 'リトライが異常です';
	@override String get deleteFailedPleaseTryAgain => '削除に失敗しました。もう一度お試しください';
	@override String get deleteFailedPleaseCheckNetwork => '削除に失敗しました。ネットワーク接続を確認してください';
	@override String get seconds => 's';
	@override String get settingFailedPleaseTryAgain => '設定に失敗しました。もう一度お試しください';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => '部分的な削除成功：${success}成功、${fail}失敗';
	@override String get recordingCancelled => '録音がキャンセルされました';
	@override String get pullOfflineMessagesFailed => 'オフラインメッセージのプルに失敗しました';
	@override String get pullOfflineMessagesAbnormal => 'オフラインメッセージのプルが異常です';
	@override String get logoutRequestFailedPleaseCheckNetwork => 'ログアウトリクエストに失敗しました。ネットワーク接続を確認してください';
	@override String get permissionOnlySupportAndroidAndIos => '権限はAndroidとiOSのみサポートしています';
	@override String get retryingSend => '再送信中...';
	@override String get quickReplyOk => 'OK';
	@override String get quickReplyOkThanks => 'OK、ありがとう';
	@override String get noDetailedInfo => '自己紹介などの詳細情報が未設定です';
	@override String get noNewRegisteredUsers => '現在、新規登録ユーザーはいません 後でもう一度確認してください';
	@override String get newRegisteredUsersTip => 'ここには最近登録したユーザーが表示されます。友達として追加できます';
	@override String get notificationFriendRequest => '友達リクエスト';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName} さんが友達追加をリクエストしました';
	@override String get notificationGroupInvite => 'グループへの招待';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName} さんがグループ ${groupName} へ招待しました';
	@override String get youRevokedMessage => 'あなたがメッセージを取り消しました';
	@override String get otherRevokedMessage => '相手がメッセージを取り消しました';
	@override String get networkFailureTryAgain => 'ネットワークエラーです。もう一度お試しください！';
	@override String get networkNotAvailable => '現在ネットワークが利用できません。';
	@override String get pleaseCheckNetworkConnection => 'ネットワーク接続を確認してください。';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => 'お気に入りはまだありません。面白いメッセージを追加しましょう';
	@override String get fontPreviewText => 'これは本文です。ここで異なるフォントサイズの表示効果を確認できます。';
	@override String get smaller => 'より小さい';
	@override String currentFontScale({required Object param1, required Object param2}) => '現在：${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => '有効期限: ${time}';
	@override String get groupAlbumCreateFailed => '作成に失敗しました。後でもう一度お試しください';
	@override String get groupAlbumDeleteTitle => 'グループアルバムを削除';
	@override String groupAlbumDeleteConfirm({required Object name}) => 'アルバム「${name}」を削除しますか？';
	@override String get groupAlbumDeleted => 'アルバムを削除しました';
	@override String get groupAlbumDeleteFailed => '削除に失敗しました。後でもう一度お試しください';
	@override String get groupAlbumRenameFailed => '変更に失敗しました。後でもう一度お試しください';
	@override String get groupAlbumUploadTooltip => '画像をアップロード';
	@override String get groupAlbumDeleteTooltip => 'アルバムを削除';
	@override String get groupAlbumNoAlbum => 'グループアルバムはありません';
	@override String get groupAlbumPhotoReadFailed => '画像の読み込みに失敗しました。もう一度お試しください';
	@override String get groupAlbumPhotoUploaded => '画像をアップロードしました';
	@override String get groupAlbumPhotoUploadFailed => '画像のアップロードに失敗しました。後でもう一度お試しください';
	@override String groupAlbumUploadRetryFailed({required Object count}) => '失敗した${count}枚を再アップロード';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '${success}枚アップロード、${fail}枚失敗';
	@override String get groupAlbumCreateTooltip => 'アルバムを作成';
	@override String get groupAlbumPhotoBatchDeleteTitle => '画像を一括削除';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => '選択した ${count} 枚の画像を削除しますか？';
	@override String get groupAlbumPhotoDeleteFailed => '削除に失敗しました。後でもう一度お試しください';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => '${count} 枚の画像を削除しました';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => '${success} 枚削除、${fail} 枚失敗';
	@override String get groupAlbumPhotoDeleteTitle => '画像を削除';
	@override String get groupAlbumPhotoDeleteConfirm => 'この画像を削除しますか？';
	@override String get groupAlbumPhotoDeleted => '画像を削除しました';
	@override String get groupAlbumPhotoBatchDeleteTooltip => '一括削除';
	@override String get groupAlbumPhotoExitSelection => '選択を終了';
	@override String get groupAlbumPhotoOpenFailed => '画像リンクを開けません';
	@override String get groupAlbumPhotoNotFound => '画像が存在しないか、削除されています';
	@override String get groupAlbumPhotoOpenExternal => 'アプリ内で開く';
	@override String get groupAlbumPhotoCoverUpdated => 'アルバムの表紙に設定しました';
	@override String get groupAlbumPhotoCoverFailed => '表紙の設定に失敗しました。後でもう一度お試しください';
	@override String get groupAlbumPhotoNext => '次へ';
	@override String get groupAlbumPhotoResolution => '解像度';
	@override String get groupAlbumPhotoUploader => '投稿者';
	@override String get sectionDisplay => '表示';
	@override String get sectionTheme => 'テーマ';
	@override String get selectLanguage => '言語を選択';
	@override String get completionSuggestions => '充実のヒント：';
	@override String get sectionGeneral => '一般';
	@override String get sectionPrivacySecurity => 'プライバシーとセキュリティ';
	@override String get sectionHelpAbout => 'ヘルプとアプリ情報';
	@override String get msgOnlyVisibleToParties => 'メッセージは送受信者のみ閲覧できます';
	@override String get msgNotEncrypted => 'メッセージは暗号化されていません';
	@override String unreadCount({required Object count}) => '未読 ${count} 件';
	@override String durationMinutes({required Object count}) => '${count}分';
	@override String durationSeconds({required Object count}) => '${count} 秒';
	@override String get rechargeAmountError => '0.01元〜10000元の金額を入力してください';
	@override String get rechargeSuccess => 'チャージしました';
	@override String get rechargeConfirm => 'チャージを確認';
	@override String get transactionHistory2 => '取引履歴';
	@override String get noTransactionHistory => '取引履歴はありません';
	@override String get transactionTypeIncome => 'チャージ';
	@override String get transactionTypeExpense => '利用';
	@override String get sectionLoginCredentials => 'ログイン情報';
	@override String get channelInvitations => 'チャンネルの招待';
	@override String get acceptInvitationFailed => '招待の承認に失敗しました';
	@override String get rejectInvitationFailed => '招待の辞退に失敗しました';
	@override String get invitationAccepted => '招待を承認しました';
	@override String get invitationRejected => '招待を辞退しました';
	@override String get invitationStatusPending => '承認待ち';
	@override String get invitationStatusAccepted => '承認済み';
	@override String get invitationStatusRejected => '辞退済み';
	@override String get invitationStatusExpired => '期限切れ';
	@override String get invitationStatusCancelled => 'キャンセル済み';
	@override String get invitationStatusUnknown => '不明';
	@override String get noReceivedInvitations => '受信した招待はありません';
	@override String get noSentInvitations => '送信した招待はありません';
	@override String get processingDots => '処理中...';
	@override String get purchaseFailed => '購入に失敗しました。後でもう一度お試しください';
	@override String get purchaseSuccess => '購入しました';
	@override String get insufficientBalanceTitle => '残高不足';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => '現在の残高は ${currency} ${balance}、支払い額は ${currency} ${price} です。チャージ後に購入してください。';
	@override String get goRecharge => 'チャージへ';
	@override String get noOrders => '注文はありません';
	@override String get orderDetailLoadFailed => '注文詳細の読み込みに失敗しました';
	@override String orderNoLabel({required Object no}) => '注文番号: ${no}';
	@override String get orderStatusCancelled => 'キャンセル済み';
	@override String get orderStatusUnknown => '不明';
	@override String get fileOpenFailed => 'このファイルを開けません';
	@override String get e2eeLocalBackup => 'ローカルバックアップ';
	@override String get e2eeLocalBackupDesc => '暗号化バックアップをローカルまたはクラウドに書き出します';
	@override String get e2eeDeleteKey => 'キーを削除';
	@override String get e2eeDeleteKeyDesc => 'ローカルのキーを削除します（復元できません）';
	@override String get e2eeCurrentKeyInfo => '現在のキー情報';
	@override String get e2eeE2EEEnabled => 'エンドツーエンド暗号化が有効です';
	@override String get e2eeNoKeyDetected => 'E2EEキーが検出されませんでした';
	@override String get e2eeNoKeyDesc => 'まずキーペアを生成するか、バックアップから復元してください';
	@override String get e2eeAboutTitle => 'エンドツーエンド暗号化について';
	@override String get e2eeInfoPoint1 => '• メッセージは送信前に暗号化され、サーバーは内容を閲覧できません';
	@override String get e2eeInfoPoint2 => '• デバイスの変更やキーの削除後、古いメッセージは復号できない場合があります';
	@override String get e2eeInfoPoint3 => '• データ損失を防ぐため、定期的にキーをバックアップしてください';
	@override String get e2eeExportBackup => 'バックアップを書き出す';
	@override String get e2eeExportBackupDesc => '暗号化バックアップを生成します';
	@override String get e2eeImportBackup => 'バックアップを読み込む';
	@override String get e2eeImportBackupDesc => 'バックアップファイルからキーを復元します';
	@override String get e2eeGenerateKeyConfirm => '新しいE2EEキーペアを生成しますか？';
	@override String get e2eeWarnOldMessagesLost => '• 古いメッセージは復号できなくなります';
	@override String get e2eeWarnNeedNewBackup => '• バックアップファイルを再作成する必要があります';
	@override String get e2eeConfirmGenerate => '生成';
	@override String get aiPlaintextConfirmTitle => 'AIアシスタントとの平文チャット';
	@override String get aiPlaintextConfirmBody => 'このチャットのメッセージと添付ファイルはエンドツーエンドで暗号化されず、サーバーが内容を参照できます。';
	@override String get aiPlaintextConfirmNote => '確認後もこの端末は確認を記憶し、相手の身元や鍵が変わると再度確認します。';
	@override String get aiPlaintextConfirmOk => '了解して送信';
	@override String get aiPlaintextConfirmCancel => 'キャンセル';
	@override String get e2eeDeleteKeyConfirm => '現在のキーを削除しますか？';
	@override String get e2eeWarnCannotRestore => '• 削除後に復元できません';
	@override String get e2eeWarnAllMsgsLost => '• すべてのE2EEメッセージが復号できなくなります';
	@override String get e2eeConfirmDelete => '削除';
	@override String get e2eeKeyGeneratedSuccess => 'キーを生成しました';
	@override String e2eeDeviceIdInfo({required Object id}) => 'デバイス ID: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => 'キー ID: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => '作成日時: ${time}';
	@override String get e2eeImportantNote => '重要なお知らせ';
	@override String get e2eeWarnOldMayNotDecrypt => '• 古いメッセージは復元できない場合があります';
	@override String get e2eeSuggestBackupNow => '• すぐにバックアップを書き出すことをお勧めします';
	@override String get e2eeGoBackup => 'バックアップへ';
	@override String get e2eeKeyGenerateFailed => 'キーの生成に失敗しました。もう一度お試しください';
	@override String get e2eeKeyDeleted => 'キーを削除しました';
	@override String get e2eeDeleteFailed => '削除に失敗しました。もう一度お試しください';
	@override String get webFeatureNotification => 'デスクトップ通知';
	@override String get webFeatureNotificationDesc => 'アプリを開いていなくても新着メッセージをお知らせ';
	@override String get webQRConfirmOnPhone => 'スマートフォンでログインを確認してください';
	@override String get webQRLoginFailed => 'ログインに失敗しました';
	@override String get webQRLoginSuccess => 'ログインしました';
	@override String webQRExpiresIn({required Object seconds}) => 'あと ${seconds} 秒で期限切れ';
	@override String get webQRStatusFailed => 'ログインに失敗しました。もう一度お試しください';
	@override String get webQRStatusSuccess => '移動しています...';
	@override String get webLoginEmptyError => 'アカウントとパスワードを入力してください';
	@override String get webQRGenerateFailed => 'QRコードの生成に失敗しました';
	@override String get webQRTokenInvalid => 'ログイントークンが無効です';
	@override String get e2eeErrNoRecipientKey => '相手のデバイスキーを取得できません。メッセージは送信されませんでした';
	@override String get e2eeDecryptFailed => 'メッセージを復号できません';
	@override String get e2eeDecryptFailedReasons => 'このメッセージは復号できません。考えられる原因：';
	@override String get e2eeDecryptReasonOtherDevice => '• 別のデバイスでログインしている';
	@override String get e2eeDecryptReasonKeyExpired => '• デバイスキーの有効期限が切れている';
	@override String get e2eeDecryptReasonDataCorrupt => '• アプリのデータが破損している';
	@override String get e2eeDecryptChooseSolution => '解決方法を選択してください：';
	@override String get e2eeDecryptRecreateHint => 'ヒント：再作成後、相手はあなたの新しい鍵を取得し直す必要があります。変更中にまだ配信されていない暗号化メッセージは自動的に再送されない場合があります。メッセージ履歴には影響しません。';
	@override String get e2eePeerKeyChanged => '相手の安全番号が変更されました（アプリの再インストールや端末の変更による可能性があります）。セキュリティを重視する場合は、別の手段で相手の本人確認を行ってください。';
	@override String get e2eeDecryptActionRecreateKey => 'キーを再作成（推奨）';
	@override String get e2eeDecryptActionRelogin => '再度ログイン';
	@override String get e2eeDecryptActionRemindLater => '後で通知';
	@override String get e2eeBackupExportTitle => 'E2EEバックアップを書き出す';
	@override String get e2eeBackupPwdCantRecover => '• バックアップパスワードは復元できません。必ず保管してください！';
	@override String get e2eeBackupStoreMultipleNote => '• バックアップファイルは複数の安全な場所（メール、クラウド、USBメモリ）に保管することをお勧めします';
	@override String get e2eeBackupPwdLabel => 'バックアップパスワード *';
	@override String get e2eeBackupPwdHint => '12文字以上で、大文字・小文字・数字・記号を含めてください';
	@override String get e2eeBackupConfirmPwdLabel => 'パスワード（確認） *';
	@override String get e2eeBackupConfirmPwdHint => 'もう一度パスワードを入力';
	@override String get e2eeBackupNoteLabel => 'メモ（任意）';
	@override String get e2eeBackupNoteHint => '例：メイン端末のバックアップ - 2026年1月';
	@override String get e2eeBackupPwdStrengthLabel => 'パスワードの強度';
	@override String get e2eeBackupPwdWeak => '弱い - 複雑さを上げてください';
	@override String get e2eeBackupPwdMedium => '普通 - 長さか複雑さを上げてください';
	@override String get e2eeBackupPwdStrong => '強い - 使用可能';
	@override String get e2eeBackupPwdVeryStrong => '非常に強い - 安全';
	@override String get e2eeBackupGenerateBtn => 'バックアップファイルを生成';
	@override String get e2eeBackupFileGenerated => 'バックアップファイルを生成しました！';
	@override String get e2eeBackupShareBtn => 'メール/クラウドで共有';
	@override String get e2eeBackupShareContent => 'これは私のImboy E2EEキーのバックアップファイルです。大切に保管し、他人に共有しないでください。';
	@override String get e2eeBackupErrPwdMismatch => '入力したパスワードが一致しません';
	@override String get e2eeBackupErrNoKeyData => 'キーデータを取得できません';
	@override String get e2eeBackupErrExportFailed => '書き出しに失敗しました。もう一度お試しください';
	@override String get e2eeBackupErrShareFailed => '共有に失敗しました。もう一度お試しください';
	@override String get e2eeBackupExportSuccessTitle => 'バックアップの書き出し完了';
	@override String get e2eeBackupExportSuccessBody => 'E2EEキーのバックアップを生成しました。';
	@override String get e2eeBackupImportantNoteColon => '重要なお知らせ：';
	@override String get e2eeBackupKeepSafe => '• バックアップファイルとパスワードは大切に保管してください';
	@override String get e2eeBackupStoreMultipleLoc => '• 複数の安全な場所に保管することをお勧めします';
	@override String get e2eeBackupPwdCantRecoverNote => '• パスワードは復元できません。必ず保管してください';
	@override String get e2eeBackupImportTitle => 'E2EEバックアップを読み込む';
	@override String get e2eeBackupImportGuide => '読み込みの手順';
	@override String get e2eeBackupImportReplaceKey => '• 読み込み後、現在のE2EEキーは置き換えられます';
	@override String get e2eeBackupImportTrustedSource => '• バックアップファイルが信頼できる出典であることを確認してください';
	@override String get e2eeBackupSelectFile => 'バックアップファイルを選択';
	@override String get e2eeBackupSelectFileHint => 'タップしてバックアップファイルを選択 (.enc)';
	@override String get e2eeBackupInfoTitle => 'バックアップ情報';
	@override String get e2eeBackupVersionLabel => 'バージョン';
	@override String get e2eeBackupAlgorithmLabel => 'アルゴリズム';
	@override String get e2eeBackupFileSizeLabel => 'ファイルサイズ';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} バイト';
	@override String e2eeBackupGeneratedFile({required Object name}) => 'ファイル：${name}';
	@override String get e2eeBackupFileValid => '✓ ファイル形式は有効です';
	@override String get e2eeBackupImportPwdHint => 'バックアップ作成時のパスワードを入力';
	@override String get e2eeBackupImportBtn => 'キーを読み込む';
	@override String get e2eeBackupErrSelectFile => 'ファイルの選択に失敗しました。もう一度お試しください';
	@override String get e2eeBackupErrValidateFailed => 'ファイルの検証に失敗しました。ファイル形式を確認してください';
	@override String get e2eeBackupErrImportFailed => '読み込みに失敗しました。パスワードが正しいか確認してください';
	@override String get e2eeBackupImportSuccessTitle => '読み込み完了';
	@override String get e2eeBackupImportSuccessBody => 'E2EEキーを復元しました！';
	@override String get e2eeBackupImportSuccessNote => '注意：このバックアップに含まれ、正常に保存されたグループセッションのみ、対応する履歴を読み取れます。1対1の鍵は端末間でバックアップされないため、個別チャットの履歴は復元できません。';
	@override String get e2eeBackupHistoryGrantTitle => '過去のグループ鍵を復元';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => 'この端末に ${count} 個のグループ鍵の復元を個別に許可し、それぞれの参加世代とメッセージ連番の範囲内だけで履歴を復号します。ID 鍵はすでに復元済みです。キャンセルするとこれらのグループ鍵は復元しません。';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => '過去のグループ鍵：${restored} 個を許可して復元、${omitted} 個を省略';
	@override String get e2eeBackupErrAccountMismatch => 'このバックアップは別のアカウントのものであるため、復元を拒否しました';
	@override String get e2eeBackupErrStaleBackup => 'このバックアップはこの端末で最後に復元したものより古いため（リプレイの疑い）、拒否しました';
	@override String get e2eeBackupRestorePartialTitle => '部分的に完了';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'E2EE 鍵は復元済み。グループ鍵の書き込みが中断されました（${written}/${total} 件完了）。同じバックアップを再インポートすると残りを安全に再開できます';
	@override String get e2eeBackupSafetyNumberChangedNote => '端末の識別鍵が変わったため、連絡先との安全番号が変化します。再確認してください';
	@override String get e2eeBackupCreatedAtRow => '作成日時';
	@override String get e2eeBackupCloudUploadBtn => 'クラウドにバックアップ';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => 'クラウドにバックアップしました（バージョン ${version}）';
	@override String get e2eeBackupErrCloudUploadFailed => 'クラウドバックアップに失敗しました。再試行してください';
	@override String get e2eeBackupCloudRestoreTitle => 'クラウドバックアップから復元';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => 'クラウドバックアップを検出しました（バージョン ${version}）';
	@override String get e2eeBackupCloudRestoreBtn => 'クラウドから復元';
	@override String get e2eeBackupCloudRestoreConfirmNote => '復元すると、この端末の現在の E2EE 鍵が上書きされます';
	@override String get e2eeBackupCloudPwdHint => 'バックアップのパスフレーズを入力してください';
	@override String get e2eeBackupErrNoCloudBackup => 'クラウドバックアップがありません';
	@override String get e2eeBackupErrCloudPwd => 'パスフレーズが間違っているか、バックアップが破損しています';
	@override String get e2eeBackupErrCloudRestoreFailed => 'クラウドからの復元に失敗しました。再試行してください';
	@override String get e2eeBackupUrlImportTitle => 'またはリンクからインポート';
	@override String get e2eeBackupUrlImportHint => 'バックアップファイルの URL を貼り付けてください（HTTPSのみ）。ダウンロード後に自動検証します';
	@override String get e2eeBackupUrlFieldLabel => 'バックアップファイルの URL';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => 'ダウンロードして検証';
	@override String get e2eeBackupUrlDownloading => 'ダウンロード中…';
	@override String get e2eeBackupErrUrlInvalid => 'URLが無効です、HTTPSのみ対応';
	@override String get e2eeBackupErrUrlDownload => 'ダウンロード失敗、URLとネットワークを確認してください';
	@override String get e2eeBackupErrUrlTimeout => 'ダウンロードがタイムアウトしました、再試行してください';
	@override String get e2eeBackupErrUrlTls => '安全な接続に失敗しました、サーバー証明書を検証できません';
	@override String get e2eeBackupErrUrlHttp => 'サーバーがエラーを返しました';
	@override String get e2eeBackupErrUrlEmpty => 'サーバーが空のコンテンツを返しました';
	@override String get e2eeBackupErrUrlTooLarge => 'ファイルが大きすぎます（10MB制限を超過）';
	@override String get passwordEncryptFailed => 'パスワードの暗号化に失敗しました';
	@override String get initConfigTimeout => '設定の取得がタイムアウトしました：ネットワーク接続またはサーバーの状態を確認してください';
	@override String initConfigNetworkError({required Object code}) => 'ネットワークまたはサーバーの障害です (HTTP ${code})';
	@override String get initConfigProtocolError => 'サーバープロトコルに誤りがあります';
	@override String get initConfigFetchFailed => '設定の取得に失敗しました。ネットワーク接続を確認してください';
	@override String get saveFailedRetry => '保存に失敗しました。もう一度お試しください';
	@override String get downloadFileNotFound => 'ダウンロードファイルが存在しません。もう一度お試しください';
	@override String downloadHashRetrying({required Object retry, required Object max}) => 'ファイルの検証に失敗しました。再ダウンロード中 (${retry}/${max})';
	@override String get downloadHashFailed => 'ファイルの検証が複数回失敗しました。ネットワークを確認して再度お試しください';
	@override String get buttonBackHome => 'ホームへ';
	@override String get featureNotEnabled => 'この機能は現在利用できません';
	@override String featureDisabledName({required Object name}) => '${name} 機能が無効のため、一時的に利用できません';
	@override String get imageLoadFailed => '読み込みに失敗しました';
	@override String loadFailedWithError({required Object error}) => '読み込みに失敗しました: ${error}';
	@override String get webAudioNotSupported => 'Web版では音声メッセージの再生に対応していません';
	@override String e2eeKeyRecreationFailed({required Object error}) => 'キーの作成に失敗しました: ${error}';
	@override String get redPacket => 'お年玉';
	@override String get transfer => '送金';
	@override String get withdraw => '出金';
	@override String get redPacketSend => 'お年玉を送る';
	@override String get redPacketDetail => 'お年玉の詳細';
	@override String get transferSend => '送金を開始';
	@override String get greetingDefault => '謹賀新年';
	@override String transferAmountYuan({required Object amount}) => '送金金額：${amount} 元';
	@override String get insufficientBalance => '残高不足';
	@override String get withdrawSuccess => '出金しました';
	@override String get withdrawConfirm => '出金を確認';
	@override String get withdrawFeeNotice => '手数料と着金時間は実際の決済に準じます';
	@override String get withdrawAmountError => '0.01元以上の金額を入力してください';
	@override String get withdrawAccountEmpty => '出金先のアカウントを入力してください';
	@override String get withdrawMethod => '出金方法';
	@override String get withdrawAmountLabel => '出金金額';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => 'ウォレット残高 ￥${balance}';
	@override String get withdrawAccountHintAlipay => '出金先アカウント（メールアドレスまたは電話番号）';
	@override String get withdrawAccountHintWechat => '出金先アカウント（WeChat ID）';
	@override String get withdrawAlipayFormatError => '正しいAlipayのメールアドレスまたは電話番号を入力してください';
	@override String get withdrawWechatFormatError => '正しいWeChat ID（6〜20文字、英字始まり）を入力してください';
	@override String withdrawConfirmAmount({required Object amount}) => '出金金額：￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => '出金方法：${method}';
	@override String withdrawConfirmAccount({required Object account}) => '出金先アカウント：${account}';
	@override String get showPassword => 'パスワードを表示';
	@override String get hidePassword => 'パスワードを隠す';
	@override String get turnOnFlashlight => 'ライトを点ける';
	@override String get turnOffFlashlight => 'ライトを消す';
	@override String get pauseScan => 'スキャンを一時停止';
	@override String get resumeScan => 'スキャンを再開';
	@override String get enterFullscreen => '全画面表示にする';
	@override String get exitFullscreen => '全画面表示を終了';
	@override String get developer => '開発者';
	@override String get fontSizeOptionSmall => '小さめ';
	@override String get fontSizeOptionNormal => '標準';
	@override String get fontSizeOptionMedium => '中くらい';
	@override String get fontSizeOptionLarge => '大きめ';
	@override String get fontSizeOptionExtraLarge => 'かなり大きめ';
	@override String get fontSizeOptionHuge => '極大';
	@override String get searchFailedRetry => '検索に失敗しました。再試行してください';
	@override String get searchDisabledTitle => 'メッセージ検索は利用できません';
	@override String get searchDisabledByEncryption => 'エンドツーエンド暗号化が有効なため、サーバーはメッセージを読み取れず、全文検索は利用できません';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => 'サポートされていない動画形式のため、対応する動画URLが見つかりません';
	@override String get amountMustPositive => '金額は0より大きい値を入力してください';
	@override String get answer => '応答';
	@override String get collapse => '折りたたむ';
	@override String get declineCall => '拒否';
	@override String get expandFull => 'すべて表示';
	@override String get justNow => 'たった今';
	@override String get me => '自分';
	@override String get minimize => '最小化する';
	@override String get noHistory => '履歴はありません';
	@override String get noNewRegisteredUsersTitle => '新規登録ユーザーはいません';
	@override String get reconnecting => '接続が不安定です。再接続中…';
	@override String get switchCamera => 'カメラを切り替え';
	@override String timeDaysShort({required Object count}) => '${count}日';
	@override String timeHoursShort({required Object count}) => '${count}時間';
	@override String timeMinutesShort({required Object count}) => '${count}分';
	@override String get timeNowShort => '今';
	@override String get hoursAgo => '時間前';
	@override String get minutesAgo => '分前';
	@override String f2fEnteringGroup({required Object count}) => '${count}人がグループチャットに参加しました';
	@override String get f2fSecretCode => '合言葉';
	@override String get momentsHasFailedUploads => 'アップロードに失敗したメディアがあります。再試行するか削除してから公開してください';
	@override String get transferAccepted => '受け取りました';
	@override String get transferAmountLabel => '送金金額';
	@override String get transferConfirm => '送金を確認';
	@override String get transferDefaultRemark => '友達へ送金';
	@override String get transferMinAmountError => '送金の最低金額は0.01元です';
	@override String get transferPending => '相手の確認待ち';
	@override String get transferReceiving => '受取処理中...';
	@override String get transferRefunded => '返金されました';
	@override String get transferRemarkLabel => '送金メモ';
	@override String get transferTapToReceive => 'タップして受け取る';
	@override String get payReceiveSuccess => '受取が完了しました！';
	@override String get purchaseConfirming => '支払いの確認中です。注文の状態は後ほどご確認ください';
	@override String get enterAmount => '金額を入力してください';
	@override String uploadPartialFailed({required Object count}) => '${count}件のアップロードに失敗しました';
	@override String get redPacketAmountTooSmall => '合計金額は個数 × 0.01元以上にしてください';
	@override String get redPacketBrand => 'IMBoy お年玉';
	@override String get redPacketCount => 'お年玉の個数';
	@override String get redPacketCountEmpty => 'お年玉の個数を入力してください';
	@override String get redPacketCountMin => 'お年玉の個数は1以上にしてください';
	@override String get redPacketCountUnit => '個';
	@override String get redPacketCurrentLucky => '現在：ランダムお年玉';
	@override String get redPacketCurrentNormal => '現在：均等お年玉';
	@override String get redPacketDialogSubtitle => 'いいことありますように';
	@override String get redPacketDialogTitle => 'お年玉を贈ります';
	@override String get redPacketFetchError => 'お年玉の詳細取得でエラーが発生しました';
	@override String get redPacketFetchFailed => 'お年玉の詳細を取得できませんでした';
	@override String get redPacketGreetingLabel => 'メッセージ / 祝いの言葉';
	@override String get redPacketNotFound => 'お年玉が存在しないか、削除されました';
	@override String redPacketReceiverLabel({required Object uid}) => 'ユーザー：${uid}';
	@override String get redPacketSingleAmount => '1個あたりの金額';
	@override String get redPacketStuffLucky => 'お年玉に金額を設定';
	@override String get redPacketStuffNormal => 'ウォレットから送る';
	@override String get redPacketSwitchToLucky => 'ランダムお年玉に変更';
	@override String get redPacketSwitchToNormal => '均等お年玉に変更';
	@override String get redPacketTotalAmount => '合計金額';
	@override String get redPacketView => 'お年玉を見る';
	@override String get voiceSttConverting => '認識中...';
	@override String get voiceSttNotConfigured => '文字起こし機能は未設定です';
	@override String get voiceSttPreviewTitle => '音声文字起こしプレビュー';
	@override String get e2eeRecoveryKeyTitle => 'リカバリーキー';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => 'リカバリーキーをコピーしました。${seconds}秒後にクリップボードから自動的に消去されます。すぐに保存してください';
	@override String get e2eeErrAttachmentSeal => '暗号化添付ファイルの封印に失敗したため、ファイルはアップロードされていません。後でもう一度お試しください';
	@override String get e2eeErrForwardPlaintextTarget => '転送先の会話はエンドツーエンド暗号化されていないため、暗号化添付ファイルを転送できません';
	@override String get e2eeErrForwardUndecryptable => '元の暗号化添付ファイルをこの端末で復号できませんでした。転送に失敗しました';
	@override String get e2eeRetryFailedMessages => '復号に失敗したメッセージを再試行';
	@override String e2eeRetryFailedDone({required Object count}) => '復号に失敗したメッセージ ${count} 件を再試行しました';
	@override String get e2eeRetryFailedNone => '再試行が必要なメッセージはありません';
	@override String get e2eeModeStandard => '標準モード';
	@override String get e2eeModeCompliance => 'コンプライアンス暗号化';
	@override String get e2eeModeStrict => 'エンドツーエンド暗号化';
	@override String get e2eeRecoveryKeySaveNote => 'このリカバリーキーを今すぐ保存してください（スクリーンショットまたはパスワード管理ツールへ）。パスフレーズを忘れた場合、バックアップを復号する唯一の手段です。紛失するとバックアップは永久に復元できません。';
	@override String get e2eeUseRecoveryKey => 'リカバリーキーを生成（パスフレーズ忘れ時のバックアップ手段）';
	@override String get e2eeErrPeerNotOnboarded => '相手はまだどのデバイスでもログインしたことがないため、暗号化して送信できません。相手のログイン後にもう一度お試しください';
	@override String get complianceKeyChangedTitle => 'コンプライアンス監査キーが変更されました';
	@override String get complianceKeyChangedActionConfirm => 'ローテーションを承認';
	@override String get complianceKeyChangedActionKeep => '今は承認しない';
	@override String get complianceKeyChangedBody => 'サーバーから配信されたコンプライアンス監査の公開鍵が、ローカルの固定値と一致しません。これが管理者による意図的なキーローテーションであれば「ローテーションを承認」をタップしてください。そうでない場合は、暗号化メッセージの送信をやめ、管理者に確認してください。';
	@override String get initConfigDecryptFailed => '設定の復号に失敗しました：アプリとサーバーのセキュリティキーが一致しません。アプリを最新版に更新するか、管理者に連絡してください';
	@override String get retry => '再試行';
	@override String get retrying => '再試行中…';
	@override String get denylistResultUnknown => '操作結果が不明です。再試行する前にブロックリストを確認してください。';
	@override String get denylistLocalNotSynced => 'サーバーでは処理されましたが、ローカルの状態は同期されていません。';
	@override String get friendConfirmResultUnknown => '友達承認の結果は不明です。先に友達関係を確認してください。';
	@override String get legacyUploadRecoveryTitle => '添付ファイルの復元';
	@override String get legacyUploadRecoveryBody => '元のアップロード記録は保持されます。履歴を確認し、元のメッセージが未送信の場合に新しいメッセージとしてファイルを送信してください。';
	@override String get legacyUploadSelectOriginal => 'ファイルを選んで新しいメッセージを送信';
	@override String get legacyUploadOutboxCheck => 'メッセージは送信待ちの可能性があります。再送する前に履歴を確認してください。';
	@override String get legacyUploadRecoveryMismatch => '選択したファイルが一致しないか、復元できません。';
	@override String get legacyUploadRecoveryContinues => '添付ファイルを復元しました。元のメッセージの処理を続けます。';
	@override String get legacyUploadReturnToOriginalPage => 'アップロードが未完了です。元の画面でファイルを選び直して送信してください。';
	@override String get f2fLocationRequired => '位置情報の権限とサービスを有効にして、近くの友達と再試行してください。';
	@override String get f2fMemberHint => '友達のアイコンをタップしてプロフィールを表示し、友達を追加します。';
	@override String get pleaseSelectLocation => '場所を選択してください';
	@override String get myLocation => '現在地';
	@override String get searchConversations => '会話';
	@override String get webpageLoadProblem => 'ページの読み込み中に問題が発生しました。再試行してください。';
	@override String get webReadOnlySettingsHint => 'Webでは閲覧のみです。変更はアプリで行ってください。';
	@override String get legacyUploadCheckLocal => 'ローカルの送信状態を確認';
	@override String get textTooLarge => 'テキストが64 KiBを超えています。編集して再試行してください。';
	@override String get e2eeBackupDeviceKeySyncPending => 'ヒント: デバイス身元の同期がまだ完了していないため、このデバイスでは新しいメッセージを一時的に復号できない場合があります。再ログイン後に自動的に同期が完了します';
	@override String get e2eeBackupSetupBlockedToast => '先に鍵バックアップの設定を完了してください';
	@override String get e2eeBackupSetupBody => '復元パスフレーズを設定してクラウドバックアップをアップロードすると、機種変更や再インストール時に暗号化されたチャット履歴を復元できます。バックアップがない場合、過去のメッセージは新しいデバイスで復号できません。';
	@override String get e2eeBackupSetupBusyHint => 'この端末で暗号化しクラウドへアップロード中です。お待ちください。回線が不安定な場合は下の「後で」で先にスキップできます';
	@override String get e2eeBackupSetupLater => '後で行う（次回起動時にも再度案内します）';
	@override String get e2eeBackupSetupLaterConfirmBody => '設定をスキップすると、機種変更や再インストール後にこれらの暗号化チャット記録を復号・復元できません。次回起動時にも再度案内します。';
	@override String get e2eeBackupSetupLaterConfirmLeave => '設定しない';
	@override String get e2eeBackupSetupLaterConfirmStay => '設定を続ける';
	@override String get e2eeBackupSetupLaterConfirmTitle => 'バックアップ設定をスキップしますか？';
	@override String get e2eeBackupSetupPostponedToast => '後で行いました。次回起動時に再度案内します';
	@override String get e2eeBackupSetupPwdHint => '復元パスフレーズを自分で設定するか、下をタップしてランダムな復元キーを生成';
	@override String get e2eeBackupSetupPwdTooShort => 'パスフレーズは8文字以上にしてください';
	@override String get e2eeBackupSetupSavedNote => '復元パスフレーズはこの端末のセキュアストレージに保存されました。今後の鍵変更時には自動的に再利用されてバックアップが再アップロードされるため、再入力は不要です。';
	@override String get e2eeBackupSetupSubmit => '完了してクラウドバックアップをアップロード';
	@override String get e2eeBackupSetupTimeoutToast => 'アップロードがタイムアウトしました。ネットワークを確認して再試行するか、後で設定してください';
	@override String get e2eeBackupSetupTitle => '暗号化履歴を保護';
	@override String get e2eeBackupSetupUploading => 'アップロード中…';
	@override String get e2eeBackupSetupWeakHint => 'パスフレーズが短いです。12文字以上を推奨します。または下の「復元キーを生成」でランダムキーをご利用ください';
	@override String get attachmentRecoveryUnavailable => '元の添付ファイルを復元できませんでした。タスクは保持されます。';
	@override String get attachmentRecoveryContinue => '選択した添付ファイルを復元';
	@override String get attachmentRecoveryCheckSubmission => '元の画面で送信結果を確認してください。';
	@override String get attachmentRecoveryReselect => '元の画面でファイルを選び直してください。';
}

// Path: complaint
class _Translations$complaint$ja_JP extends Translations$complaint$zh_CN {
	_Translations$complaint$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get complaint => '通報';
	@override String get e2eeConsentTitle => '暗号化メッセージの証拠を提出';
	@override String get e2eeConsentBody => 'このメッセージはエンドツーエンド暗号化されており、サーバーは内容を確認できません。抜粋を提出すると、選択した平文が審査員に開示されます。同意しますか？';
	@override String get e2eeConsentSubmit => '同意して証拠を提出';
	@override String get e2eeConsentDecline => '内容なしで通報のみ';
}

// Path: complaintReason
class _Translations$complaintReason$ja_JP extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get spam => 'スパム';
	@override String get harassment => 'ハラスメント';
	@override String get inappropriate => '不適切な内容';
	@override String get other => 'その他';
}

// Path: contact
class _Translations$contact$ja_JP extends Translations$contact$zh_CN {
	_Translations$contact$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get blocked => 'ブロック済み';
	@override String get applyChanges => '変更を適用するにはアプリを再起動してください';
	@override String get inputNewTag => '新しいタグを入力...';
	@override String get denylist => 'ブロックリスト';
	@override String get denylistEmpty => 'ブロックリストは空です';
	@override String get favoriteGroupTagsEtc => 'コレクション：人名、グループ名、タグなど';
	@override String get newFriend => '新しい友達';
	@override String get recommendToFriend => '友達に推薦する';
	@override String get remark => '備考';
	@override String get remarksTags => '備考とタグ';
	@override String get selectAGroup => 'グループを選択';
	@override String get selectFriends => '友達を選択';
	@override String get tags => 'タグ';
	@override String get suggestedTags => 'おすすめタグ';
	@override String get pleaseEnterRemark => '備考名を入力してください';
	@override String get enterRemark => '備考名を入力してください';
	@override String get pleaseEnterTags => 'タグを入力してください';
	@override String get momentsVisibilityFriends => '友達のみ';
	@override String tagLengthExceeded({required Object param}) => 'タグの長さは${param}文字を超えることはできません';
	@override String maxTagsExceeded({required Object param}) => '最大${param}個のタグを追加できます';
	@override String selectedTags({required Object param, required Object max}) => '選択したタグ (${param}/${max})';
	@override String get friendRequestSent => '送信済み';
	@override String get channelMaxTagsCount => 'タグは最大8個まで追加できます';
	@override String get tagInputHint => 'タグを入力...';
}

// Path: customerService
class _Translations$customerService$ja_JP extends Translations$customerService$zh_CN {
	_Translations$customerService$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get actionDraftWarning => '未送信のドラフトがあります。この操作を確認してもドラフトは送信されません。';
	@override String get actionSendingWarning => 'メッセージを送信中です。完了を待って確認してから操作してください。';
	@override String get actionUnconfirmedWarning => '未確認のメッセージがあります。先に結果を確認してください。現時点では会話の操作を送信できません。';
	@override String get actionUploadingWarning => '添付ファイルをアップロード中です。完了を待って確認してから操作してください。';
	@override String get activeEmptyHint => '受付待ちリストから対応を開始すると、会話がここに表示されます';
	@override String get activeEmptyTitle => '対応中の会話はありません';
	@override String get attachAction => '添付';
	@override String get attachBinaryNoPreview => 'バイナリコンテンツのため、プレビューは対応していません';
	@override String get attachCancel => '以降のアップロード手順を停止';
	@override String get attachCancelled => '添付ファイルはアップロード開始前にキャンセルされました';
	@override String get attachConfirming => 'アップロード済みファイルを確認中';
	@override String get attachPreparing => '添付ファイルを準備中';
	@override String get attachPresigning => 'アップロード権限を申請中';
	@override String get attachPreviewTitle => '添付ファイルプレビュー（企業セキュアチャネル）';
	@override String get attachPreviewTruncated => 'テキストの一部のみ表示しています。保存したファイルには完全な内容が含まれます。';
	@override String get attachRetry => '添付ファイルのアップロードを再試行';
	@override String get attachSave => 'ファイルを保存';
	@override String get attachSaveFailed => '保存に失敗しました。再試行できます。';
	@override String get attachSaved => 'ファイルを保存しました';
	@override String attachStatusUnavailable({required Object size}) => '現在利用不可 · ${size}';
	@override String get attachTooLarge => '添付ファイルは空でなく、25 MiB以下である必要があります。';
	@override String get attachUnknown => 'アップロード結果は完全に確認されていません。自動再試行やメッセージ送信は行っていません。';
	@override String get attachUnnamedFile => '添付ファイル';
	@override String get attachUnsupportedType => 'このファイル形式は対応していません。別のファイルを選んでください';
	@override String get attachUploadFailed => '添付ファイルのアップロードに失敗しました。再試行してください';
	@override String get attachUploadStopped => 'アップロードが完了せず、以降の操作を停止しました。権限と会話状態を確認してから再度ファイルを選択してください。';
	@override String get attachUploaded => '添付ファイルをアップロードしました';
	@override String get attachUploadedNotSent => '添付ファイルはアップロード済みですが、メッセージの送信結果は未確認です。送信結果を確認してください。再アップロードはしないでください。';
	@override String attachUploading({required Object sent, required Object total}) => 'バイトをアップロード中: ${sent} / ${total}';
	@override String get channelUnavailable => 'メッセージチャネルは現在利用できません。サーバーによる会話バインドを待っています';
	@override String get claimAction => '対応開始';
	@override String get claimConflict => 'この会話は他のエージェントが対応を開始したか、状態が変化しました。最新のキューに更新しました';
	@override String get claimFailed => '対応開始に失敗しました。しばらくしてからもう一度お試しください';
	@override String get claimForbidden => 'エージェントは停止中のため、対応を開始できません';
	@override String get claimOffboardingRequired => '離職引き継ぎ中のため、現時点では対応を開始できません';
	@override String get claimSuccess => '対応を開始しました';
	@override String get closeAction => '会話をクローズ';
	@override String get closeBody => 'クローズ後、お客様に評価が案内され、会話は読み取り専用になります。';
	@override String get closeConflict => '会話の状態が変化しました。更新して確認してから再度実行してください。';
	@override String get closeFailed => 'クローズに失敗しました。しばらくしてからもう一度お試しください';
	@override String get closeReasonLabel => '理由（任意）';
	@override String closeReasonTooLong({required Object max}) => '理由は${max}文字以内で入力してください';
	@override String get closeSuccess => '会話をクローズしました';
	@override String get closeTitle => 'クローズの確認';
	@override String get closedEmptyHint => 'クローズ済みの会話はここにアーカイブ表示されます';
	@override String get closedEmptyTitle => 'クローズ済みの会話はありません';
	@override String get closedReadonly => '会話はクローズ済み。内容は閲覧のみ可能';
	@override String get countUnavailable => '--';
	@override String get entrySubtitle => '受付待ちのカスタマー会話を取得して対応します';
	@override String get entryTitle => 'サポートワークスペース';
	@override String get inputHint => '返信内容を入力…';
	@override String get loadFailedTitle => '読み込みに失敗しました';
	@override String get loadMoreFailed => 'さらに読み込めませんでした。上にスワイプして再試行';
	@override String get loadingMore => 'さらに読み込み中…';
	@override String get newMessagesJump => '新着メッセージ · 最新を表示';
	@override String get noMore => 'これ以上ありません';
	@override String get noSeatHint => '有効なサポートエージェント枠がまだありません。企業管理者に有効化を依頼してください';
	@override String get noSeatTitle => '利用可能なエージェント枠がありません';
	@override String get offboardingRequired => '離職引き継ぎ中のため、会話の担当権は移管され、この会話は読み取り専用です';
	@override String get offlineHint => 'ネットワークを利用できません。確認してもう一度お試しください';
	@override String get orgSelectorLabel => '企業';
	@override String get presenceAwayAction => '離席にする';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} 会話';
	@override String get presenceMenuLabel => 'エージェント状態';
	@override String get presenceResumeAction => '自動に戻す';
	@override String get presenceStatusAway => '離席';
	@override String get presenceStatusBusy => '取込中';
	@override String get presenceStatusOffline => 'オフライン';
	@override String get presenceStatusOnline => 'オンライン';
	@override String get presenceUnavailable => '状態を利用できません';
	@override String get queuedEmptyHint => '引き下げて更新すると、新しい会話がここに表示されます';
	@override String get queuedEmptyTitle => '受付待ちの会話はありません';
	@override String get ratedReadonly => '会話は評価されて終了しました。内容は閲覧のみ可能';
	@override String get ratedTitle => 'お客様が評価を完了しました';
	@override String ratingScoreLabel({required Object score}) => 'お客様の評価: ${score} つ星';
	@override String ratingTimeLabel({required Object time}) => '評価日時: ${time}';
	@override String get ratingUnknownTitle => '評価状態は不明';
	@override String get readOnlySuspended => 'エージェントが停止（suspend）されたため、メッセージチャネルは読み取り専用に切り替わり、バックグラウンド送受信は停止しました';
	@override String get seatAtCapacity => 'エージェント枠の同時上限に達しました（対応中会話が上限）。対応中の会話をクローズするか、管理者に容量調整を依頼してください';
	@override String get seatDisabledNotice => 'エージェント枠は無効です';
	@override String get seatLabel => 'エージェント';
	@override String get seatSuspendedNotice => 'エージェントが停止中のため、キューは閲覧のみ可能';
	@override String get sendConflict => '会話の状態が変化しました。最新の状態に更新しました';
	@override String get sendFailed => '送信に失敗しました。しばらくしてからもう一度お試しください';
	@override String get sessionTitle => 'サポート会話';
	@override String get sourceLabel => 'ソース';
	@override String get sourceWidget => 'ウェブ';
	@override String get tabActive => '対応中';
	@override String get tabClosed => 'クローズ済み';
	@override String get tabQueued => '受付待ち';
	@override String get targetAvailable => '転送可能';
	@override String get targetBusy => '取込中';
	@override String get title => 'サポートワークスペース';
	@override String get transferAction => '転送';
	@override String transferConfirmBody({required Object name}) => '現在の会話を ${name} に引き継ぎますか？転送後、この会話の担当から外れます。';
	@override String get transferConfirmTitle => '転送の確認';
	@override String get transferConflict => '会話の状態が変化しました。更新して確認してから再度実行してください。';
	@override String get transferEmpty => '転送できる同じ企業のサポートエージェントがいません';
	@override String get transferFailed => '転送に失敗しました。しばらくしてからもう一度お試しください';
	@override String get transferSuccess => '転送しました';
	@override String get transferTitle => '同じ企業のエージェントへ転送';
	@override String get transferredAway => '会話は他のエージェントに引き継がれました。この会話はあなたには読み取り専用です';
	@override String unreadBadgeLabel({required Object n}) => '未読 ${n} 件';
	@override String get visitorLabel => 'お客様';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d}日 ${h}時間';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h}時間 ${m}分';
	@override String get waitingJustNow => 'たった今';
	@override String waitingMinutes({required Object n}) => '${n}分';
	@override String get waitingRatingTitle => '会話はクローズ済み。お客様の評価を待っています';
	@override late final _Translations$customerService$governance$ja_JP governance = _Translations$customerService$governance$ja_JP._(_root);
}

// Path: discovery
class _Translations$discovery$ja_JP extends Translations$discovery$zh_CN {
	_Translations$discovery$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => '近くの人を探す';
	@override String get moment => 'モーメンツ';
	@override String get nearbyPeopleExplain => '近くのユーザーがあなたのプロフィールを表示してメッセージを送ることができます。これは新しい友達を見つけるのに役立つかもしれませんが、過度な注意を引く可能性もあります。いつでもプロフィールの共有を停止できます。\n電話番号は非表示になります。';
	@override String get peopleNearby => '近くの人';
	@override String get scanResult => 'スキャン結果';
	@override String get myChannels => 'マイチャンネル';
	@override String get otherUsersCanFindMe => '他のユーザーが検索で私を見つけることができます';
	@override String get momentsDenyUidsLabel => '除外対象 UID リスト（カンマ区切り）';
	@override String get moments => 'モーメンツ';
	@override String get momentsWriteComment => 'コメントを書く...';
	@override String get momentsVisibility => '公開範囲';
	@override String get momentsVisibilityPublic => '全員に公開';
	@override String get momentsVisibilityPartial => '一部の友達';
	@override String get momentsVisibilityExclude => '一部の友達を除外';
	@override String get momentsDraftRestored => '前回の未送信下書きを復元しました';
	@override String get momentsFeedStale => '通信エラーのため、キャッシュの内容を表示しています';
	@override String get momentActionLike => 'いいね';
	@override String get momentActionCancelLike => 'いいねを取り消す';
	@override String get momentActionComment => 'コメント';
	@override String get momentActionDelete => '削除';
	@override String get momentActionReport => '通報';
	@override String get momentActionCancel => 'キャンセル';
	@override String momentLikedBy({required Object names}) => '${names}がいいねしました';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} 他${count}人がいいねしました';
	@override String momentLikesCountOnly({required Object count}) => '${count}人がいいねしました';
	@override String get momentContentPlaceholder => '今の思い...';
	@override String get momentShowFull => 'すべて表示';
	@override String get momentCollapse => '折りたたむ';
	@override String get momentsDraftKeepTitle => '下書きを保存しますか？';
	@override String get momentsDraftKeepMessage => '保存すれば次回編集を再開できます';
	@override String get momentsDraftDiscard => '破棄';
	@override String get momentsDraftKeep => '保存';
	@override String get openChannel => 'チャンネルを開く';
	@override String get paidChannelLocked => '有料チャンネルの内容はロックされています';
	@override String get webQRScanned => 'スキャン済み';
	@override String get momentActionMore => 'その他の操作';
	@override String momentAtCount({required Object count}) => '${count}名';
	@override String momentAtReminded({required Object name}) => '${name} さんに通知しました';
	@override String momentAtRemindedMore({required Object name, required Object count}) => '${name} 他${count}名に通知しました';
	@override String get momentAtWho => '誰に通知しますか？';
	@override String get momentLocation => '位置情報';
	@override String get momentLocationNone => '位置情報を表示しない';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$ja_JP extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '企業のお知らせ';
	@override String get nextPage => '次のページ';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$ja_JP extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '企業アプリ';
	@override String get badgeAppDelegated => 'アプリ代送';
	@override String get badgeHumanDelegated => '人がアプリ経由';
	@override String get badgeSystemSent => 'システム通知';
	@override String get originTitle => 'メッセージの出所';
	@override String get originSenderApplication => 'アプリによる代送（Application）';
	@override String get originSenderHuman => '人による代送（Human sender）';
	@override String get originSenderSystem => 'システム送信（System）';
	@override String originApplicationId({required Object id}) => '送信元アプリ ${id}';
	@override String originSystemId({required Object id}) => '送信元システム ${id}';
	@override String get originHosted => '企業ホスト（個人チャットではありません）';
	@override String get originLabelSender => '送信元';
	@override String get originLabelEncryption => '暗号化';
	@override String get originNonE2ee => 'エンドツーエンド暗号化なし';
	@override String get originE2ee => 'エンドツーエンド暗号化（人による直接送信）';
	@override String get originMismatchTitle => '出所情報の不一致';
	@override String get originMismatchHint => 'このメッセージには企業アプリの出所とエンドツーエンド暗号化ペイロードが同時に存在します。暗号化されていない企業ホストのメッセージとして表示し、人の直接送信による暗号化メッセージとしては扱いません。';
	@override String get originUnrecognized => '出所マーカーを認識できません。暗号化なしとして表示します';
	@override String get actionDetails => '詳細';
	@override String get cardLinkBadge => 'リンクカード';
	@override String get cardLinkOpen => 'リンクを開く';
	@override String get cardActionBadge => '業務操作カード';
	@override String get cardActionOpen => '操作を実行';
	@override String get cardActionUnavailable => '実行できる操作はまだありません';
	@override String get cardPayloadInvalid => 'カードの内容を表示できません';
	@override String get groupTitle => '企業グループ';
	@override String get groupArchivedBadge => 'アーカイブ済み';
	@override String get groupActionArchive => 'アーカイブ';
	@override String get groupArchiveTitle => '企業グループをアーカイブ';
	@override String get groupArchiveHint => 'アーカイブは一方通行です。アーカイブ後はすべての企業 API から見えなくなり、元に戻せません。';
	@override String get groupActionRename => 'グループ名を変更';
	@override String get groupRenameHint => '新しいグループ名';
	@override String get groupMembersTitle => 'メンバーとロール';
	@override String get groupRoleMember => 'メンバー';
	@override String get groupRoleGuest => 'ゲスト';
	@override String get groupRoleAdmin => '管理者';
	@override String get groupRoleOwner => 'オーナー';
	@override String get groupRoleViceOwner => '副オーナー';
	@override String get groupRoleOwnerLocked => 'オーナーのロールは変更できず、アプリからも割り当てできません';
	@override String get groupOverLimit => 'メンバー数が1ページの上限を超えたため、読み込みを停止しました';
	@override String get groupEmpty => '企業グループはありません';
	@override String get directoryTitle => 'メンバー検索';
	@override String get directoryHint => '氏名または社員番号で検索';
	@override String get directoryEmpty => '該当するメンバーはいません';
	@override String get directoryBounded => '制限付きディレクトリ：ページ単位のみ、一括エクスポートはありません';
	@override String get directoryLoadMore => 'さらに読み込む';
	@override String get directoryEnd => '末尾です';
	@override String get retentionTitle => '添付ファイルの保持';
	@override String retentionUntil({required Object time}) => '${time} まで保持';
	@override String get holdNone => '保留なし';
	@override String get holdHeld => '保留中';
	@override String holdReason({required Object reason}) => '保留理由：${reason}';
	@override String get purgeLive => '未削除';
	@override String get purgePurged => '削除済み';
	@override String get retentionNoDelete => 'ガバナンス記録は削除できません';
	@override String get retentionExtendOnly => '保持期間は延長のみ可能で、短縮はできません';
	@override String get purgeBlockedHold => '保留が有効なため削除できません';
	@override String get purgeBlockedRetention => '保持期間が経過していないため削除できません';
	@override String get purgeBlockedPurged => '削除済みのため元に戻せません';
	@override String get actionRetry => '再試行';
	@override String get actionSignIn => '再ログイン';
	@override String get error400Title => 'リクエストが受け入れられません';
	@override String get error400Hint => '送信内容が要件を満たしていません。確認して再試行してください。';
	@override String get error401Title => 'ログインの有効期限切れ';
	@override String get error401Hint => '再度ログインしてからお試しください。';
	@override String get error403Title => '企業アプリが無効です';
	@override String get error403Hint => 'このアプリまたは所属企業が無効です。企業管理者にお問い合わせください。';
	@override String get error403ScopeTitle => '権限スコープが不足';
	@override String get error403ScopeHint => '現在の資格情報に、この操作に必要なスコープが付与されていません。';
	@override String get error403BoundaryTitle => '企業境界の外です';
	@override String get error403BoundaryHint => 'このリソースは現在のアプリの企業またはワークスペースに属していません。';
	@override String get error404Title => 'リソースが存在しません';
	@override String get error404Hint => 'リソースが存在しないか、アクセス可能な企業範囲の外にあります。';
	@override String get error409Title => '操作の競合';
	@override String get error409Hint => '重複送信か状態が変化しています。再読み込みして再試行してください。';
	@override String get error422IdentityTitle => 'ID が未マッピング';
	@override String get error422IdentityHint => 'このメンバーは企業の外部 ID をまだ紐付けていません。先に紐付けしてください。';
	@override String get error429Title => 'リクエストが多すぎます';
	@override String get error429Hint => '企業 API のレート制限に達しました。しばらくしてからお試しください。';
	@override String get error500Title => 'サービス内部エラー';
	@override String get error500Hint => 'サービスが一時的に異常です。後でもう一度お試しください。';
	@override String get error503Title => 'サービス利用不可';
	@override String get error503Hint => '企業サービスのセキュリティゲートが閉じています。後でもう一度お試しください。';
	@override String get errorUnboundTitle => 'このビルドには企業チャネルが未接続です';
	@override String get errorUnboundHint => '企業ガバナンス API にはシステムレベルの Root 認証情報が必要で、クライアントには組み込まれません。デプロイ担当者がチャネルを接続してください。';
	@override String get errorNetworkTitle => 'ネットワーク利用不可';
	@override String get errorNetworkHint => '接続を確認して再試行してください。';
	@override String get errorUnknownTitle => '不明な結果';
	@override String get errorUnknownHint => 'サービスが不明な結果を返しました。後でもう一度お試しください。';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$ja_JP extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => '企業ワークスペースに接続中…';
	@override String get statusErrorTitle => 'OA を読み込めません';
	@override String get statusErrorHint => 'ネットワークエラーまたはサービスが一時的に利用できません。後でもう一度お試しください。';
	@override String get statusExpiredTitle => 'ログインの有効期限切れ';
	@override String get statusExpiredHint => 'OA シングルサインオンのコードが期限切れか、すでに使用されました。再度ログインしてください。';
	@override String get statusLoggedOutTitle => 'OA からログアウトしました';
	@override String get statusLoggedOutHint => 'OA セッションが終了しました。再度シングルサインオンが必要です。';
	@override String get statusMismatchTitle => '企業 OA 外への遷移をブロックしました';
	@override String get statusMismatchHint => '許可されていないアドレスへの遷移を検出したため、アカウント保護のため読み込みを停止しました。';
	@override String statusMismatchBlockedHost({required Object host}) => 'ブロック：${host}';
	@override String get statusOa401Title => 'OA セッションが無効です';
	@override String get statusOa401Hint => 'OA サービスが未承認を返しました。再度ログインしてください。';
	@override String get actionRetry => '再試行';
	@override String get actionRestartSso => '再ログイン';
	@override String get webviewSlotHint => 'OA ページコンテナ（W3 で統合）';
	@override String get badgeDelegated => 'OA 代送';
	@override String get markerNoE2ee => '企業管理 · エンドツーエンド暗号化なし';
	@override String senderVia({required Object origin}) => '${origin} 経由で送信';
	@override String get ssoIssuing => 'シングルサインオンコードを取得中…';
	@override String ssoCountdown({required Object seconds}) => 'コードの有効期限は残り ${seconds} 秒です。早めにログインしてください。';
	@override String get workbenchTitle => 'ワークベンチ';
	@override String get inboundTitle => 'OA ID でログイン';
	@override String get startInbound => 'OA で本人確認';
	@override String get accountChoice => '既存の IMBoy アカウントを連携するか、新規作成を明示的に選択してください。';
	@override String get confirmLink => '現在のアカウントとの連携を確認';
	@override String get useExistingAccount => '既存の IMBoy アカウントにログイン';
	@override String get confirmCreate => '新しい IMBoy アカウントの作成を確認';
	@override String get apps => 'アプリ';
	@override String get ssoInboundTitle => '外部アカウントでログイン';
	@override String get ssoStartInbound => '企業アカウントでログイン';
}

// Path: error
class _Translations$error$ja_JP extends Translations$error$zh_CN {
	_Translations$error$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => 'アプリの再起動が必要です';
	@override String get pleaseCheckNetwork => 'ネットワーク設定を確認してください。';
	@override String get networkTroubleshootingStep1 => '1. スマートフォンの設定を開き、Wi-Fiスイッチをオンにします。';
	@override String get networkTroubleshootingStep2 => '2. スマートフォンの設定 - 一般 - モバイルデータ通信を開き、モバイルデータ通信スイッチをオンにします。';
	@override String get networkTroubleshootingStep3 => '3. まだネットワークに接続できない場合、スマートフォンが接続しているWi-Fiがインターネットにアクセスできるかどうかを確認するか、ネットワーク事業者にお問い合わせください。';
	@override String get suggestCheckNetwork => 'ネットワーク設定を確認することをお勧めします。';
	@override String get e2eeErrTimeout => '暗号化がタイムアウトしました。ネットワーク接続を確認して再度お試しください';
	@override String get e2eeErrNetwork => 'ネットワークエラーのため暗号化に失敗しました。メッセージは送信されませんでした';
	@override String get e2eeErrPolicyNotReady => 'エンドツーエンド暗号化のポリシーがまだ準備できていません。後でもう一度お試しください';
	@override String get liveRoomTitleRequired => 'タイトルを入力してください';
}

// Path: group
class _Translations$group$ja_JP extends Translations$group$zh_CN {
	_Translations$group$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => '近くの友達と同じグループチャットに入る';
	@override String get enterTheGroup => 'このグループに入る';
	@override String get groupAlias => 'グループ内のニックネーム';
	@override String get groupAlbum => 'グループアルバム';
	@override String get groupDissolve => 'グループを解散';
	@override String get groupLeave => 'グループを退出';
	@override String get groupMembers => 'グループメンバー';
	@override String get groupName => 'グループ名';
	@override String get mutualGroupsWithHer => '相手との共通グループチャット';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => 'ゲスト';
	@override String get setAdmin => '管理者に設定';
	@override String get selectGroup => 'グループチャットを選択';
	@override String get sureToDissolveGroup => 'このグループを解散してもよろしいですか？';
	@override String get sureToLeaveGroup => 'このグループを退出してもよろしいですか？';
	@override String get groupAlbumNameHint => 'アルバム名を入力';
	@override String get groupAlbumRenameTitle => 'アルバムの名前を変更';
	@override String get groupAlbumRenamed => 'アルバム名を変更しました';
	@override String get groupAlbumUnnamed => '無題のアルバム';
	@override String groupAlbumPhotoCount({required Object count}) => '${count} 枚の画像';
	@override String get groupAlbumPhotoIdMissing => '画像IDがありません。詳細を表示できません';
	@override String get groupAlbumPhotoListTitle => 'アルバムの画像';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '${count} 件選択中';
	@override String get groupAlbumPhotoEmpty => '画像はありません';
	@override String get groupAlbumPhotoUrlMissing => '画像のアドレスが見つかりません。開けません';
	@override String get groupAlbumPhotoUrlInvalid => '画像のアドレスが無効です';
	@override String get groupAlbumPhotoDetailTitle => '画像の詳細';
	@override String get groupAlbumPhotoSetCover => '表紙に設定';
	@override String get groupAlbumPhotoPrev => '前へ';
	@override String get groupAlbumPhotoLikeCount => 'いいね数';
	@override String get groupAlbumPhotoCommentCount => 'コメント数';
	@override String get groupAlbumPhotoMyLike => '自分のいいね';
	@override String get groupAlbumPhotoIdLabel => '画像ID';
	@override String get e2eeKeyManagement => 'E2EEキー管理';
	@override String get e2eeKeyManagementSubtitle => 'エンドツーエンド暗号キーのバックアップ、復元、管理';
	@override String get e2eeTitle => 'エンドツーエンド暗号化';
	@override String get e2eeEnableConfirm => '有効にすると、グループのメッセージはエンドツーエンドで暗号化され、メンバーの端末でのみ復号できます。この操作は取り消せません。有効にしますか？';
	@override String get enterGroupChat => 'グループチャットに入る';
	@override String get groupCreated => 'グループチャットを作成しました';
	@override String get groupCreatedSuccess => 'グループチャットを作成しました。グループ情報を設定するか、そのまま入ることができます';
	@override String get groupInfo => 'グループ情報';
	@override String get groupMemberRoleLabel => 'メンバー';
	@override String get moreActions => 'その他の操作';
	@override String noMemberWithRole({required Object roleName}) => '${roleName}はいません';
	@override String get perfectionGroupInfo => 'グループ情報を設定';
	@override String get touchContactAddMember => '連絡先をタップしてグループメンバーに追加';
	@override String get transferAndLeave => '譲渡して退出的';
	@override String get sureToTransferAndLeave => '譲渡するとグループを退出し、オーナー権限を失います。続行しますか？';
	@override String get transferredButLeaveFailed => 'オーナーは譲渡されましたが、退出に失敗しました。もう一度お試しください';
	@override String get noEligibleSuccessor => '譲渡できるメンバーがいません';
	@override String get searchLoadedMembers => '読み込み済みのメンバーのみ検索';
}

// Path: groupCategory
class _Translations$groupCategory$ja_JP extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループカテゴリ';
	@override String get createCategory => 'カテゴリを作成';
	@override String get categoryName => 'カテゴリ名';
	@override String get noCategory => 'カテゴリはありません';
	@override String get deleteCategory => 'カテゴリを削除';
	@override String get deleteCategoryConfirm => 'このカテゴリを削除しますか？グループは削除されません。';
	@override String get categoryDeleted => 'カテゴリを削除しました';
	@override String get renameCategory => 'カテゴリの名前を変更';
	@override String get categoryRenamed => 'カテゴリの名前を変更しました';
	@override String get renameFailed => '名前の変更に失敗しました。もう一度お試しください';
	@override String get deleteFailed => '削除に失敗しました。もう一度お試しください';
	@override String get categoryDetailTip => 'このカテゴリのグループは、グループリストの「カテゴリに移動」から管理できます';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$ja_JP extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループを見つける';
	@override String get searchHint => '公開グループを検索';
	@override String get allCategories => 'すべて';
	@override String get sortPopular => '人気';
	@override String get sortNewest => '新着';
	@override String get emptyTitle => '公開グループはまだありません。後でもう一度ご覧ください';
	@override String get searchEmpty => '一致する公開グループがありません';
}

// Path: groupList
class _Translations$groupList$ja_JP extends Translations$groupList$zh_CN {
	_Translations$groupList$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get attrAll => 'すべて';
	@override String get attrOwner => '作成済み';
	@override String get attrManager => '管理中';
	@override String get attrJoin => '参加中';
	@override String get refresh => '更新';
}

// Path: groupSchedule
class _Translations$groupSchedule$ja_JP extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループスケジュール';
	@override String get createSchedule => 'スケジュールを作成';
	@override String get scheduleTitle => 'スケジュール名';
	@override String get selectDate => '日付を選択';
	@override String get selectTime => '時刻を選択';
	@override String get location => '場所';
	@override String get noSchedule => 'スケジュールはありません';
	@override String get startTime => '開始時刻';
	@override String get endTime => '終了時刻';
	@override String get participants => '参加者数';
	@override String get statusCancelled => 'キャンセル済み';
	@override String get statusInProgress => '進行中';
	@override String get statusNotStarted => '未開始';
	@override String get statusEnded => '終了';
	@override String get cancelSuccess => 'スケジュールをキャンセルしました';
	@override String get cancelFailed => 'キャンセルに失敗しました。後でもう一度お試しください';
	@override String get confirmAttend => '参加する';
	@override String get declineAttend => '参加しない';
	@override String get cancelSchedule => 'スケジュールをキャンセル';
	@override String get scheduleIdMissing => 'スケジュールIDがありません。詳細を表示できません';
	@override String get untitledSchedule => '無題の予定';
	@override String get cardViewAndAttend => '詳細を見て参加を確認';
	@override String allParticipants({required Object count}) => '全参加者（${count}）';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total} 人が参加';
	@override String get cardViewDetail => '詳細を表示';
	@override String get collapseParticipants => '折りたたむ';
	@override String duration({required Object minutes}) => '約${minutes}分';
	@override String get hintToday => '今日';
	@override String get hintTomorrow => '明日';
	@override String get organizer => '主催者';
	@override String get participantAttending => '参加済み';
	@override String get participantDeclined => '辞退';
	@override String get participantPending => '未回答';
	@override String remindBefore({required Object minutes}) => '開始${minutes}分前に通知';
	@override String get sectionLater => 'それ以降';
	@override String get sectionThisWeek => '今週';
	@override String get sectionToday => '今日';
	@override String startsHint({required Object hint, required Object time}) => '${hint} ${time} 開始';
}

// Path: groupTag
class _Translations$groupTag$ja_JP extends Translations$groupTag$zh_CN {
	_Translations$groupTag$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループタグ';
	@override String get addTag => 'タグを追加';
	@override String get tagName => 'タグ名';
	@override String get noTag => 'タグはありません';
	@override String get removeTitle => 'タグを削除';
	@override String get removeConfirm => 'このタグを削除しますか？';
}

// Path: groupTask
class _Translations$groupTask$ja_JP extends Translations$groupTask$zh_CN {
	_Translations$groupTask$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'ToDo';
	@override String get createTask => 'ToDoを作成';
	@override String get editTask => 'ToDoを編集';
	@override String get taskTitle => 'ToDo名';
	@override String get taskDescription => 'ToDoの説明';
	@override String get deadline => '期限';
	@override String get noDeadline => '期限なし';
	@override String get noTask => 'ToDoはありません';
	@override String get all => 'すべて';
	@override String get pending => '未完了';
	@override String get completed => '完了';
	@override String get taskSubmitted => 'ToDoを提出しました';
	@override String get submitTask => 'ToDoを提出';
	@override String get overdue => '期限切れ';
	@override String daysLeft({required Object days}) => 'あと ${days} 日';
	@override String hoursLeft({required Object hours}) => 'あと ${hours} 時間';
	@override String get dueSoon => '期限が迫っています';
	@override String get submitFailed => '提出に失敗しました。後でもう一度お試しください';
	@override String get pendingReview => '審査待ち';
	@override String get taskIdMissing => 'ToDoIDがありません。詳細を表示できません';
	@override String get taskIdMissingSubmit => 'ToDoIDがありません。提出できません';
	@override String publishedAt({required Object time}) => '${time} に公開';
	@override String completedAt({required Object time}) => '${time} に完了';
}

// Path: groupVote
class _Translations$groupVote$ja_JP extends Translations$groupVote$zh_CN {
	_Translations$groupVote$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'グループ投票';
	@override String get createVote => '投票を作成';
	@override String get voteTitle => '投票タイトル';
	@override String get noVote => '投票はありません';
	@override String get voteEnded => '投票は終了しました';
	@override String totalVotes({required Object count}) => '計 ${count} 票';
	@override String get voteSuccess => '投票しました';
	@override String get cancelVoteSuccess => '投票を取り消しました';
	@override String get eachOptionPerLine => '1行に1つの選択肢';
	@override String get statusInProgress => '進行中';
	@override String get updateVote => '投票を更新';
	@override String get cancelMyVote => '自分の投票を取り消す';
	@override String get voteIdMissing => '投票IDがありません。詳細を表示できません';
	@override String participantCount({required Object count}) => '参加者数: ${count}';
	@override String get singleChoice => '単一選択';
	@override String get multipleChoice => '複数選択';
	@override String get endVote => '投票を終了';
	@override String get alreadyVoted => '投票済み';
	@override String selectedCount({required Object count}) => '${count} 件を選択中';
	@override String voteCount({required Object count}) => '${count} 票';
}

// Path: main
class _Translations$main$ja_JP extends Translations$main$zh_CN {
	_Translations$main$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => '総資産';
	@override String get album => 'フォト';
	@override String get appSize => 'アプリサイズ';
	@override String get arSa => 'アラビア語（サウジアラビア）';
	@override String get audio => 'オーディオ';
	@override String get barcodeFound => 'バーコードが見つかりました！';
	@override String get botQianFan => '千帆ボット';
	@override String get liveRoomWhipLabel => 'WHIP 配信アドレス';
	@override String get liveRoomWhepLabel => 'WHEP 受信アドレス';
	@override String get cache => 'キャッシュ';
	@override String get camera => 'カメラ';
	@override String changeParam({required Object param}) => '${param}を変更';
	@override String get chooseFromAlbum => 'アルバムから選択';
	@override String get clean => 'クリーンアップ';
	@override String codeSentToParam({required Object param}) => '認証コードを${param}に送信しました';
	@override String get collected => 'お気に入りに追加済み';
	@override String get completed => '完了';
	@override String get copied => 'コピーしました';
	@override String get darkModel => 'ダークモード';
	@override String get deDd => 'ドイツ語（ドイツ）';
	@override String get disable => '無効';
	@override String get enUs => 'アメリカ英語';
	@override String get enable => '有効';
	@override String get expired => '期限切れ';
	@override String get e2eeCollectRotating => '鍵のローテーション中です。しばらくしてからもう一度お試しください';
	@override String get e2eeCollectUnsupported => 'サーバーがエンドツーエンド暗号化のお気に入りに未対応です。サーバーをアップグレードしてください';
	@override String get favorites => 'コレクション';
	@override String get female => '女性';
	@override String get followSystem => 'システムに従う';
	@override String get frFr => 'フランス語（フランス）';
	@override String get from => '送信元';
	@override String get good => 'とても良い';
	@override String get hangup => '切断';
	@override String get iAm => '私は';
	@override String get itIt => 'イタリア語（イタリア）';
	@override String get jaJp => '日本語（日本）';
	@override String get keepSecret => '非公開';
	@override String get lastActiveTime => '最終アクティブ時間';
	@override String get lastSeenHide => 'オンラインステータスを非表示';
	@override String get lastSeenNever => '一度もオンラインではない';
	@override String lastSeenWeeksAgo({required Object param}) => '${param}週間前';
	@override String lastSeenExactTime({required Object param}) => '最終オンライン ${param}';
	@override String get licenseAgreement => '《ソフトウェアライセンスおよびサービス契約》';
	@override String get loudspeaker => 'スピーカー';
	@override String get makeYourselfInvisible => '自分を見えなくする';
	@override String get makeYourselfVisible => '自分を見えるようにする';
	@override String get male => '男性';
	@override String get manage => '運営';
	@override String get markStar => 'コレクションに追加';
	@override String get multiSelect => '複数選択';
	@override String get myFavorites => 'マイコレクション';
	@override String get myLive => 'マイライブ';
	@override String get name => '名前';
	@override String numUnit({required Object param}) => '${param}個';
	@override String get openInBrowser => 'ブラウザで開く';
	@override String get or => 'または';
	@override String get otherParty => '相手';
	@override String get packageSize => 'パッケージサイズ';
	@override String get peerHasHungUp => '相手が切断しました';
	@override String get play => '再生';
	@override String pleaseInputParam({required Object param}) => '${param}を入力してください';
	@override String get pleaseSelect => '選択してください';
	@override String get quote => '引用する';
	@override String get recentlyUsed => '最近';
	@override String get releaseEnd => '指を離して終了';
	@override String get memberDetail => 'メンバー詳細';
	@override String get replied => '返信しました';
	@override String get ringing => '呼び出し中...';
	@override String get ruRu => 'ロシア語（ロシア）';
	@override String selectedCount({required Object count}) => '選択済み (${count})';
	@override String get selected => '選択済み';
	@override String get sent => '送信済み';
	@override String get sentByMe => '自分';
	@override String setParam({required Object param}) => '${param}を設定';
	@override String get setting => '設定';
	@override String get siginQ => '既にアカウントをお持ちですか？';
	@override String get source => 'ソース';
	@override String get speakingTooShort => '録音時間が短すぎます';
	@override String get speed => '速度:';
	@override String get stillNeeded => 'あと';
	@override String get storageSpace => 'ストレージ容量';
	@override String get text => 'テキスト';
	@override String get thisWeek => '今週';
	@override String get titleMine => 'マイページ';
	@override String get tooBad => '最悪';
	@override String get tryAgainQ => 'もう一度試しますか？';
	@override String get type => 'タイプ';
	@override String get unanswered => '未応答';
	@override String get unnamed => '名前なし';
	@override String get usedSpace => '使用済み容量';
	@override String get you => 'あなた';
	@override String get zhCn => '簡体字中国語';
	@override String get zhHant => '繁体字中国語';
	@override String get bound => '登録済み';
	@override String get correct => '正しい';
	@override String get pendingInput => '入力待ち';
	@override String get lengthCheck => '長さチェック';
	@override String get bugReport => 'バグ報告';
	@override String get deleting => '削除中...';
	@override String get publish => '公開';
	@override String get privacyPolicy => 'プライバシーポリシー';
	@override String get termsOfService => '利用規約';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => 'システムデフォルト';
	@override String get gradientBlue => 'グラデーションブルー';
	@override String get gradientPurple => 'グラデーションパープル';
	@override String get copiedToClipboard => 'クリップボードにコピーしました';
	@override String get destroyTime => '削除時間';
	@override String get previewEffect => 'プレビュー効果';
	@override String get thisIsTitleText => 'これはタイトルテキストです';
	@override String get thisIsAuxiliaryText => 'これは補助テキストです';
	@override String get toBeCompleted => '未完了';
	@override String get availableCount => '選択可能';
	@override String get mostUsed => '最も使用';
	@override String get school => '出身学校';
	@override String get hobbiesAndInterests => '趣味と興味';
	@override String get interests => '興味・関心';
	@override String get selectFromAlbum => 'アルバムから選択';
	@override String get volumeUp => '音量を上げる';
	@override String get volumeDown => '音量を下げる';
	@override String fastRewind({required Object seconds}) => '巻き戻し ${seconds}秒';
	@override String get pleaseTryAgain => 'もう一度お試しください';
	@override String get secret => '秘密';
	@override String get takePhoto => '写真を撮る';
	@override String get deletingInProgressPleaseWait => '削除中です。お待ちください...';
	@override String get collecting => 'コレクション中...';
	@override String get user => 'ユーザー';
	@override String get recommended => '推奨';
	@override String get larger => 'より大きい';
	@override String get fillIn => '入力';
	@override String get msgProtectedByComplianceKey => 'メッセージはコンプライアンスキーで保護されています';
	@override String inviterLabel({required Object uid}) => '招待者: ${uid}';
	@override String inviteeLabel({required Object uid}) => '招待先: ${uid}';
	@override String get mySentTab => '送信';
	@override String get reject => '辞退';
	@override String get myOrders => '注文履歴';
	@override String get purchaseUnlockHint => '購入すると、チャンネルの過去のメッセージと今後の更新を閲覧できます。';
	@override String get payingDots => '決済中...';
	@override String get purchaseAndUnlock => '今すぐ購入してロック解除';
	@override String get orderDetail => '注文詳細';
	@override String orderAmountLabel({required Object currency, required Object amount}) => '金額: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => '価格：${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => 'エンドツーエンド暗号キー管理';
	@override String get e2eeRecoveryMethods => 'キーの復元方法';
	@override String get e2eeDangerousOps => '危険な操作';
	@override String get e2eeKeyIdLabel => 'キー ID';
	@override String get e2eeWarnIrreversible => '• この操作は取り消せません';
	@override String get e2eeWarnNeedRestoreOrNew => '• バックアップから復元するか、新しいキーを生成する必要があります';
	@override String get gotIt => '了解';
	@override String get webQRLoggingIn => 'ログイン中...';
	@override String get webQRExpired => 'QRコードの有効期限が切れました';
	@override String get webQRRefresh => 'QRコードを更新';
	@override String get webSwitchToQR => 'QRコードでログイン';
	@override String get e2eeErrDefault => 'エンドツーエンド暗号化に失敗しました。メッセージは送信されませんでした';
	@override String get e2eeErrPeerDeviceNotReady => 'メンバーのデバイスでセキュリティ設定が未完了のため、メッセージは送信されませんでした。しばらくしてから再試行してください';
	@override String get liveRoomTitleLabel => '配信ルーム名';
	@override String get liveRoomTitleHint => '配信ルーム名を入力';
	@override String get lightModel => 'ライトモード';
	@override String get safetyNumberTitle => '安全番号の検証';
	@override String get safetyNumberCopy => 'コピー';
	@override String get safetyNumberCopied => 'コピーしました';
	@override String get safetyNumberHint => '対面または電話で、相手と安全番号を照合してください。一致していれば、通信が中間者によって盗聴されていないことを意味します。一致しない場合は、直ちに会話を中止し、別の手段で相手の身元を確認してください。検証状態はこの端末にのみ保存されます。';
	@override String get safetyNumberMarkVerified => '検証済みとしてマーク';
	@override String get safetyNumberMarkedVerified => '検証済みとしてマークしました';
	@override String get safetyNumberNoDevices => '相手はまだエンドツーエンド暗号化を有効にしていません';
	@override String get safetyNumberPeerDevice => '相手のデバイス';
	@override String get safetyNumberReportRejected => 'サーバーがこの検証イベントを拒否しました（署名/有効期限の不一致）。マークされていません';
	@override String get safetyNumberReportUnavailable => 'デバイス情報を取得できないため、未報告です';
	@override String get safetyNumberVerified => '✓ 確認済み';
	@override String get safetyNumberNotVerified => '未確認';
	@override String safetyNumberDeviceCount({required Object count}) => '${count} 台のデバイス';
	@override String get safetyNumberReporting => '検証結果を報告中...';
	@override String get safetyNumberVerifyFailed => '安全番号の取得に失敗しました。後でもう一度お試しください';
	@override String get complianceKeyInfoTitle => 'コンプライアンス監査キー';
	@override String get complianceKeyInfoAlgorithm => 'アルゴリズム';
	@override String get complianceKeyInfoChangedWarning => '⚠️ サーバーから配信されたコンプライアンス公開鍵がローカルの固定値と一致しません！これが管理者による意図的なローテーションでない場合は、直ちに管理者に連絡し、暗号化メッセージの送信を中止してください。';
	@override String get complianceKeyInfoFetchedAt => '取得日時';
	@override String get complianceKeyInfoFingerprint => '公開鍵のフィンガープリント';
	@override String get complianceKeyInfoHint => 'コンプライアンス監査キーは compliance_e2ee モードの二重暗号化に使われます。上のフィンガープリントが管理者が公表したものと一致しない場合、サーバーが改ざんされている可能性があります。';
	@override String get complianceKeyInfoKeyId => 'キーID';
	@override String get complianceKeyInfoLocalPin => 'ローカル固定（TOFU）';
	@override String get complianceKeyInfoPinnedAt => '固定日時';
	@override String get complianceKeyInfoPinnedNone => '未固定（次回の取得時に自動的に固定されます）';
	@override String get complianceKeyInfoRefreshFailed => '取得に失敗しました。ネットワークを確認してからもう一度お試しください';
	@override String get complianceKeyInfoServerKey => 'サーバーから配信された公開鍵';
	@override String get e2eeErrComplianceChanged => 'コンプライアンス監査キーが変更されたため、メッセージは送信されませんでした。ローテーションを確認してからもう一度お試しください';
	@override String get e2eeErrComplianceUnavailable => 'コンプライアンスキーが一時的に利用できないため、メッセージは送信されませんでした。後でもう一度お試しください';
	@override String get e2eeErrComplianceExpired => 'コンプライアンスキーの有効期限が切れました。管理者に連絡してください';
	@override String get complianceKeyRotationConfirmed => 'コンプライアンスキーのローテーションを確認しました。メッセージを再送信できます';
	@override String get complianceKeyRotationNoPending => '確認待ちのキー変更はありません';
	@override String get e2eeErrDeviceNotReady => 'このデバイスはセキュリティの初期化が完了していません。ログアウトして再度ログインしてからお試しください';
	@override String get e2eeErrProtocolMismatch => '暗号化プロトコルの設定に異常があります。アプリを更新してからもう一度お試しください';
	@override String get e2eeErrPeerSuiteUnsupported => '相手のデバイスが要求された暗号スイートに対応していないため、メッセージは送信されませんでした。相手にアプリの更新を依頼してから再試行してください';
	@override String get e2eeErrSessionExportFailed => 'グループセッションキーの生成に失敗しました。後でもう一度お試しください';
	@override String get complianceKeyNotConfigured => 'このデプロイにはコンプライアンス監査キーが設定されていません';
	@override String get mineContent => 'マイコンテンツ';
	@override String get mineCommonEntries => 'よく使う機能';
	@override String get mineManagementSupport => '管理とサポート';
	@override String get mineSettingsSupport => '設定とサポート';
	@override String get mineStorageUsage => '使用量の管理';
}

// Path: mention
class _Translations$mention$ja_JP extends Translations$mention$zh_CN {
	_Translations$mention$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => '全員';
	@override String get mentionAllHint => 'グループ全員に通知';
	@override String get noMatchedMember => '一致するメンバーがいません';
	@override String get title => '@メンション';
	@override String get noMention => '@メンションはありません';
	@override String get allRead => 'すべて既読にする';
	@override String get mentionAllDenied => '管理者のみ @全員 できます';
	@override String get navInfoMissing => 'メッセージの位置情報がありません。移動できません';
	@override String get pickButtonTooltip => '@メンバーを指定';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$ja_JP extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get confirm => '完了';
	@override String confirmWithCount({required Object count}) => '完了(${count})';
	@override String selectedCount({required Object count}) => '${count} 人選択中';
	@override String get emptyFriends => '友達がいません';
	@override String get tagLoadFailed => 'タグの読み込みに失敗しました';
	@override String get searchHint => '友達を検索';
}

// Path: momentNotify
class _Translations$momentNotify$ja_JP extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'アクティビティ';
	@override String get emptyTitle => '新しい通知はありません';
	@override String get emptyHint => '友達からの「いいね」やコメントはここに表示されます';
	@override String get actionLike => 'があなたのモーメントに「いいね」しました';
	@override String get actionComment => 'がコメントしました';
	@override String get markAllRead => 'すべて既読にする';
	@override String get clearAll => 'すべて削除';
	@override String get clearConfirmTitle => 'すべての通知を削除しますか？';
	@override String get clearConfirmMessage => '削除後は復元できません';
	@override String get confirm => 'OK';
	@override String get cancel => 'キャンセル';
	@override String get delete => '削除';
	@override String get loadFailed => '読み込みに失敗しました。後でもう一度お試しください';
}

// Path: organization
class _Translations$organization$ja_JP extends Translations$organization$zh_CN {
	_Translations$organization$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$ja_JP common = _Translations$organization$common$ja_JP._(_root);
	@override late final _Translations$organization$home$ja_JP home = _Translations$organization$home$ja_JP._(_root);
	@override late final _Translations$organization$detail$ja_JP detail = _Translations$organization$detail$ja_JP._(_root);
	@override late final _Translations$organization$members$ja_JP members = _Translations$organization$members$ja_JP._(_root);
	@override late final _Translations$organization$invitations$ja_JP invitations = _Translations$organization$invitations$ja_JP._(_root);
	@override late final _Translations$organization$departments$ja_JP departments = _Translations$organization$departments$ja_JP._(_root);
	@override late final _Translations$organization$picker$ja_JP picker = _Translations$organization$picker$ja_JP._(_root);
	@override late final _Translations$organization$inviteColleagues$ja_JP inviteColleagues = _Translations$organization$inviteColleagues$ja_JP._(_root);
	@override late final _Translations$organization$inviteQr$ja_JP inviteQr = _Translations$organization$inviteQr$ja_JP._(_root);
	@override late final _Translations$organization$directory$ja_JP directory = _Translations$organization$directory$ja_JP._(_root);
	@override late final _Translations$organization$memberDetail$ja_JP memberDetail = _Translations$organization$memberDetail$ja_JP._(_root);
	@override late final _Translations$organization$manage$ja_JP manage = _Translations$organization$manage$ja_JP._(_root);
	@override late final _Translations$organization$contactEntry$ja_JP contactEntry = _Translations$organization$contactEntry$ja_JP._(_root);
	@override late final _Translations$organization$hub$ja_JP hub = _Translations$organization$hub$ja_JP._(_root);
	@override late final _Translations$organization$wsMembers$ja_JP wsMembers = _Translations$organization$wsMembers$ja_JP._(_root);
	@override late final _Translations$organization$tools$ja_JP tools = _Translations$organization$tools$ja_JP._(_root);
	@override late final _Translations$organization$chart$ja_JP chart = _Translations$organization$chart$ja_JP._(_root);
	@override late final _Translations$organization$experienceUi$ja_JP experienceUi = _Translations$organization$experienceUi$ja_JP._(_root);
}

// Path: passport
class _Translations$passport$ja_JP extends Translations$passport$zh_CN {
	_Translations$passport$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => 'ログイン履歴を表示';
	@override String get hintEmail => 'メールアドレスを入力してください';
	@override String get hintMobile => '携帯電話番号を入力してください';
	@override String get hintPassword => 'パスワードを入力してください';
	@override String get hintVerifyCode => '認証コードを入力してください';
	@override String get getVerifyCode => '認証コードを取得';
	@override String get oneKeyLogin => 'ワンタップログイン';
	@override String get qrCodeExpired => 'QRコードの有効期限が切れました。もう一度スキャンしてください';
	@override String get qrCodeUsed => 'このQRコードは使用済みです';
	@override String get qrConnecting => '接続中...';
	@override String get qrLoginAction => 'ログインを承認';
	@override String get qrLoginCancelled => 'ログインがキャンセルされました';
	@override String get qrLoginCancelledByMe => 'ログインをキャンセルしました';
	@override String get qrLoginConfirming => 'ログイン中...';
	@override String get qrLoginLoggedIn => 'ログイン済み';
	@override String get qrLoginSuccess => 'ログインしました';
	@override String get qrWebLoginDesc => 'このアカウントでのWeb版ログインを確認してください';
	@override String get qrWebLoginTitle => 'Web版ログインの確認';
	@override String get alipayNotSupportedWeb => 'WebではAlipayログインに対応していません';
	@override String get oneKeyNotSupportedWeb => 'Webではワンタップログインに対応していません';
	@override String get oneKeyInitFailed => 'ワンタップログインの初期化に失敗しました。後でもう一度お試しください';
	@override String get oneKeyNoSimCard => '現在のネットワークは未対応か、SIMカードが挿入されていません';
	@override String get cannotGetScreenSize => '画面サイズを取得できません';
	@override String get oneKeyFailedRetry => 'ワンタップログインに失敗しました。ネットワークを確認して再試行してください';
}

// Path: splash
class _Translations$splash$ja_JP extends Translations$splash$zh_CN {
	_Translations$splash$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get slogan => '自由に話し、自然に繋がる';
}

// Path: talkRecord
class _Translations$talkRecord$ja_JP extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => 'アップロードを準備中';
	@override String get uploadProgressUpload => '音声をアップロード中';
	@override String get uploadProgressConfirm => '音声を確認中';
	@override String get uploadProgressSubmitting => '保存を送信中';
	@override String get uploadProgressCompleted => '送信済み・音声処理待ち';
	@override String get uploadProgressFailed => 'アップロード未完了・再試行できます';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => '確認済み ${confirmed}/${total} セグメント';
	@override String get aiServicesTitle => 'AI サービス';
	@override String get aiServicesSubtitle => 'ご自身の API アカウントを使用します。料金は提供元が請求します。';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Zhipu GLM-5.3-Flash モデル';
	@override String get aiMinimaxPurpose => '音声の文字起こしと一時的な話者ラベル';
	@override String get aiZhipuPurpose => '要約、決定事項、アクションの下書き';
	@override String get aiConfigured => 'この端末に設定済み';
	@override String get aiNotConfigured => '未設定';
	@override String get aiLoading => '端末の設定を読み込み中…';
	@override String get aiDeviceOnlyNotice => 'キーは現在のアカウントのこの端末にのみ暗号化保存されます。IMBoy への送信、クラウドバックアップ、端末移行の対象外です。別の端末では再入力してください。';
	@override String get aiEnterprisePolicyNotice => 'キーの保存だけでは外部処理は許可されません。企業の録音には企業ポリシーの許可と各処理への同意が必要です。';
	@override String get aiMaxNotice => '別料金の Zhipu 汎用 API を使用します。年間 Coding Plan Max の対象とは限りません。文字起こし結果は Zhipu に送信されます。';
	@override String get aiAudioExternalNotice => '文字起こしでは音声を MiniMax に送信し、料金が発生する場合があります。1 回の上限は 500 秒かつ 50 MB で、処理時に確認・分割します。';
	@override String get aiValidationNotice => '保存ではキーの検証や音声・テキストの送信は行いません。実際の検証には料金が発生する場合があり、別途確認が必要です。';
	@override String get aiAccountChanged => 'アカウントまたは接続先が変わりました。戻って開き直してください。入力は消去しました。';
	@override String get aiCredentialChanged => '端末の設定が変更されたか未完了です。キーを再入力して保存するか、戻って再試行してください。';
	@override String get aiInvalidKey => '空白、改行、制御文字を含まない ASCII 文字を 16～4096 文字入力してください。';
	@override String get aiStorageFailed => '端末の安全な保存領域を読み書きできず、設定を確認できません。再試行してください。平文では保存しません。';
	@override String get aiUnsupportedPlatform => 'このプラットフォームの安全な保存機能は未検証のため、キーを保存できません。';
	@override String get aiKeyPlaceholder => 'API キーを入力';
	@override String get aiReplacePlaceholder => '新しい API キーを入力（保存済みキーは表示しません）';
	@override String get aiSaveAction => 'この端末に保存';
	@override String get aiReplaceAction => '端末のキーを置き換える';
	@override String get aiDeleteAction => '端末のキーを削除';
	@override String get aiSaving => '保存中…';
	@override String get aiSaved => 'この端末に保存しました。キーは未検証です。';
	@override String get aiDeleted => '端末の設定を削除しました。録音と既存の結果は保持されます。';
	@override String get aiReplaceTitle => '端末のキーを置き換えますか？';
	@override String get aiReplaceNotice => 'この端末の現在のアカウントにある、このサービスの設定のみを置き換えます。他のアカウントや録音には影響しません。';
	@override String get aiDeleteTitle => '端末のキーを削除しますか？';
	@override String get aiDeleteNotice => 'このサービスへの新しいリクエストを停止します。既存の録音と結果は保持されます。送信済みのリクエストは取り消せません。';
	@override String get aiCancel => 'キャンセル';
	@override String get aiDoubaoTitle => 'Doubao 音声 2.0';
	@override String get aiDoubaoPurpose => '音声文字起こしと一時的な話者ラベル';
	@override String get aiDoubaoExternalNotice => '音声は文字起こしのため Volcengine Doubao Speech に送信され、料金が発生する場合があります。この端末の API Key を設定してください。MiniMax のキーは引き継ぎません。';
	@override String get aiDoubaoPendingNotice => 'Doubao の文字起こし処理は未接続です。現在は端末の設定のみ保存できます。保存しても接続確認や文字起こしの開始は行いません。';
	@override String get aiProviderPending => '処理は継続中です。進捗は保存済みです。後で結果を確認でき、音声は再送信しません。';
	@override String get aiProviderCancel => '文字起こしを停止';
	@override String get aiProviderCancelNotice => 'IMBoy の音声アクセスと操作権限を取り消します。提供元の処理停止や返金は保証できません。';
	@override String get aiProviderResubmit => '音声を再送信';
	@override String get aiProviderResubmitNotice => '新しい文字起こしを作成するため、重複課金される場合があります。元の依頼は残ります。再送信と今回の処理に同意しますか？';
	@override String get aiProviderCancelled => '停止しました。既存の録音は保持されます。';
	@override String get aiProviderResumePreparation => '文字起こしの準備を続行';
	@override String get aiProviderResumeNotice => '元のタスクは提供元に未送信です。音声ソースを再準備し、現在の権限と同意で続行します。';
	@override String get actionDelete => '記録を削除';
	@override String get actionExport => 'テキストを書き出す';
	@override String get actionPendingIntegration => 'この操作は今後のバージョンで提供されます（共有/書き出し/削除は各モジュールとの連携後に開放）。現在のビルドでは入口のみ表示されます。';
	@override String get actionShare => '共有の管理';
	@override String get aiAsrOptionalNotice => 'AI文字起こしはオプション機能です。現在は設定済みのMiniMaxが利用できます。録音のみならAI Keyは不要です。';
	@override String get aiAsrProvider => '文字起こしサービス';
	@override String get aiProcessSummarize => 'このデバイスで要約 / 続行';
	@override String get aiProcessTranscribe => 'このデバイスで文字起こし / 続行';
	@override String get aiProcessingBalance => '提供元の残高不足です。進行状況を保持して停止しました。自動再送は行いません。';
	@override String get aiProcessingComplete => '処理結果を送信しました。原文と要約ドラフトを確認してください。';
	@override String get aiProcessingConsent => 'Appはフォアグラウンドでのみ送信・照会を続けます。提供元の受理後はAppを離れても処理と課金が続く場合があります。各ステップで権限と今回の同意を再検証します。提供元のタスクIDがある場合は照会のみ。IDがなく結果不明の場合は停止し、自動再送信しません。本体の表示がアカウント課金の上限を保証するものではありません。';
	@override String get aiProcessingKeyInvalid => '提供元がKeyを拒否しました。設定 → AIサービスでこのデバイスの設定を確認してください。停止済みで、自動再送はしません。';
	@override String get aiProcessingRunning => 'このデバイスで処理中です。このページを開いたままにしてください。';
	@override String get aiProcessingStopped => '処理を停止しました。録音は保持されます。このデバイスのKey・権限・設定と入力を確認してください。すでに送信済みで結果未確認の場合、自動再呼び出しは行いません。';
	@override String get aiProcessingUnknown => '提供元の結果が不明です。課金済みの可能性があります。送信を停止しました。費用と元の実行は手動で確認が必要で、そのまま再送はできません。';
	@override String get aiUnknownRecoveryConfirm => '確認済み。二重課金の可能性を受け入れる';
	@override String get aiUnknownRecoveryIntents => 'ブロック番号 / 不明なリクエスト番号';
	@override String get aiUnknownRecoveryNotice => '以下の旧リクエストは結果と費用を検証できず、すでに課金されている可能性があります。確認すると同じタスクで新しい実行を作成し、未確認ブロックのみ再リクエストします。二重課金の可能性があります。旧リクエストの事実と結果は保持されます。キャンセルしても復元リクエストは送信されません。';
	@override String get aiUnknownRecoveryRun => '元の実行';
	@override String get aiUnknownRecoveryTitle => '不明な実行を確認して再リクエスト';
	@override String get barControlsUnavailable => '録音コントロールは録音モジュールが提供します。現在のビルドではプレースホルダー表示です';
	@override String get barExpandHint => '録音状態を表示';
	@override String get barInterrupted => '録音が中断されました · 再開は手動です';
	@override String get barOriginOrgFallback => '企業スペース';
	@override String get barOriginPersonal => '個人スペース';
	@override String get barOriginPrefix => '送信元';
	@override String get barPaused => '一時停止中。録音時間には含まれません';
	@override String get barRecording => '録音中 · 端末内で分割保存';
	@override String get changeConfirmAction => '変更を確認';
	@override String get changeConfirmClearParticipants => '新しい場所に適用されない参加者の選択はクリアされます';
	@override String get changeConfirmKeepTitle => '入力済みのタイトルとメモは保持されます';
	@override String get changeConfirmRecheck => '処理方法は新しい場所の能力で再検証されます';
	@override String changeConfirmTarget({required Object name}) => '保存先: ${name}';
	@override String get changeConfirmTitle => '保存先を変更';
	@override String get cleanupBlockedHoldBody => '記録は削除済みです。添付ファイルはリーガルホールド（Hold）で保護されています。Hold解除後にクリーンアップが続行されます。';
	@override String get cleanupBlockedHoldTitle => 'Holdで保護中';
	@override String get cleanupBlockedRetentionBody => '記録は削除済みです。添付ファイルは保持ルールで保護されています。保持期間終了後にクリーンアップが続行されます。';
	@override String get cleanupBlockedRetentionTitle => '保持期間未了';
	@override String get cleanupCompleteBody => '記録と添付ファイルのクリーンアップが完了しました。';
	@override String get cleanupCompleteTitle => 'クリーンアップ完了';
	@override String get cleanupFailedBody => '添付ファイルのクリーンアップが完了していません。更新して状態を確認してください。条件を満たせば再試行できます。';
	@override String get cleanupFailedTitle => 'クリーンアップ失敗';
	@override String get cleanupNoneBody => '記録はまだクリーンアップ対象になっていません。';
	@override String get cleanupNoneTitle => 'クリーンアップ未実行';
	@override String get cleanupPendingBody => 'クリーンアップキューに送信されました。キュー投入=添付ファイルのバイト削除ではありません。';
	@override String get cleanupPendingTitle => 'クリーンアップ進行中';
	@override String get cleanupProcessorUnconfirmed => '処理タスクは停止または検証中で、一時音声コピーのクリーンアップ完了は未確認です。更新して進行状況を確認してください。';
	@override String get cleanupRetainedBody => '一部の添付ファイルは他の正当な業務から参照されているため、物理削除は見送られます。';
	@override String get cleanupRetainedTitle => '添付ファイルは他の業務から参照中';
	@override String get cleanupRetryAccepted => '再試行を送信しました。最新のクリーンアップ状態を取得中です。キュー投入=削除ではありません。';
	@override String get cleanupRetryAction => 'クリーンアップを再試行';
	@override String get cleanupRetryFailedBody => 'クリーンアップの再試行に失敗しました。しばらくしてからもう一度お試しください。';
	@override String get cleanupRetryPartial => '再試行は、試行回数を使い果たしクリーンアップ可能な添付ファイルのみ対象です。保護中の添付ファイルは保持されます。';
	@override String get cleanupRetryProtected => '添付ファイルはホールド・保持・他の有効な参照で保護されているため、強制クリーンアップはできません。';
	@override String get cleanupRetryReconcile => '同じ再試行リクエストを照合';
	@override String get cleanupRetryRefreshFailed => '最新状態を取得できませんでした。更新して確認してください。';
	@override String get cleanupRetryUnavailable => 'クリーンアップ再試行の権限を確認できません。状態を更新してください。';
	@override String get cleanupRetryUnknown => '送信結果は未確認です。先に更新して確認してください。再送信は同じリクエストを再利用します。';
	@override String get cleanupRetryWaiting => '再試行可能な条件に未達です。アップロード能力や他の参照が失効した後に状態を更新してください。';
	@override String get cleanupRetrying => '再試行中…';
	@override String get cleanupUnknownBody => 'クリーンアップ状態を取得できませんでした。更新して再試行できます。';
	@override String get cleanupUnknownTitle => 'クリーンアップ状態不明';
	@override String get cleanupWriteOutcomeUnknown => '添付ファイルの書き込み結果が未確認のため、クリーンアップは未完了です。保護状態は保持され、運用担当者が確認します。更新して進行状況を確認できます。';
	@override String collabParticipantsCount({required Object count}) => '${count}人を選択中';
	@override String get collabParticipantsEmpty => '参加者が未選択';
	@override String get collabParticipantsLabel => '参加者';
	@override String get collabParticipantsUnavailable => '参加者ディレクトリは未接続です。記録を作成後に共有を許可できます。';
	@override String get collabSectionSubtitle => '任意。企業の記録のみ有効';
	@override String get collabSectionTitle => 'コラボレーション情報';
	@override String get confirmProcessingUpload => '処理に同意してアップロード';
	@override String get contextOrgFallback => '現在の企業';
	@override String get contextPersonal => '個人スペース';
	@override String get contextSectionTitle => '現在のスペース';
	@override String get createRecord => '記録を作成';
	@override String get deleteBackToList => 'リストに戻る';
	@override String get deleteCleanupSectionTitle => '添付ファイルのクリーンアップ状態';
	@override String get deleteConfirmAction => '削除';
	@override String get deleteConfirmBodyPoint1 => '削除後、記録の本文と要約は表示されなくなります。';
	@override String get deleteConfirmBodyPoint2 => '削除すると全員のアクセスを先に取り消します。書き出し済み・保存済みのコピーは回収できません。';
	@override String get deleteConfirmBodyPoint3 => '添付ファイルは保持ルールと参照状況に応じてクリーンアップされます。送信=バイト即時削除ではありません。';
	@override String get deleteConfirmDialogContent => '削除後、本文は表示されません。書き出し済み・保存済みのコピーは回収できません。';
	@override String get deleteConfirmTitle => 'この記録を削除しますか？';
	@override String get deleteConflictHint => '記録が他の人によって更新されました。更新してから再試行してください。';
	@override String get deleteDeleting => '削除中…';
	@override String get deleteFailedBody => '削除に失敗しました。しばらくしてからもう一度お試しください。';
	@override String get deleteOnlyOwner => '作成者のみが記録を削除できます。';
	@override String get deleteRefreshStatus => 'クリーンアップ状態を更新';
	@override String get deleteStatusFixtureHint => 'コンポーネント段階: クリーンアップ状態はfixtureのサンプルです。実際の進行状況は連携後に提供されます。';
	@override String get deleteStatusNoContentHint => '記録の内容は表示されなくなりました。';
	@override String get deleteStatusTitle => '記録は削除済み';
	@override String get deleteTitle => '記録を削除';
	@override String get detailNoSpeechBody => '録音は保持されています。今回の録音に文字起こし可能な音声はありませんでした。';
	@override String get detailNoSpeechTitle => '文字起こし可能な音声を検出できず';
	@override String get detailRecordOnlyBody => '文字起こしを要求していないため、原文と要約はまだありません。録音の再生は可能で、会後に文字起こしへアップグレードできます。';
	@override String get detailRecordOnlyTitle => 'この記録は録音のみ保存';
	@override String get detailTranscribeFailedBodyEditor => '文字起こしに失敗しました。録音は再生できます。文字起こしを再試行できます。';
	@override String get detailTranscribeFailedBodyViewer => '文字起こしに失敗しました。録音は再生できます。作成者に再試行を依頼してください。';
	@override String get detailTranscribeFailedTitle => '文字起こし失敗';
	@override String get detailTranscribeRetry => '文字起こしを再試行';
	@override String get detailTranscribingBody => '原文の生成後にここに表示されます。処理中は完了予定時刻を表示しません。';
	@override String get detailTranscribingTitle => '文字起こし処理中';
	@override String get durationLabel => '長さ';
	@override String get emptyNeverCreatedSubtitle => '対面での会話の後、ここに録音と文字起こしを保存します';
	@override String get emptyNeverCreatedTitle => '対面チャット記録はまだありません';
	@override String get emptyNoMatchSubtitle => '現在のフィルター・検索語では結果がありません。条件を変えて再試行できます';
	@override String get emptyNoMatchTitle => '一致する記録がありません';
	@override String get entrySubtitleOrg => '会議・面談のチームコラボレーション記録';
	@override String get entrySubtitlePersonal => '対面での会話の録音・文字起こし記録';
	@override String get entryTitle => '対面チャット記録';
	@override String get exportBlockedInstancePolicy => '現在のインスタンスは書き出し機能が無効のため、書き出しできません。';
	@override String get exportBlockedNoGrant => '現在の役割には書き出し権限が付与されていません。作成者の許可またはポリシーでの許可が必要です。';
	@override String get exportBlockedOrgPolicy => '書き出しは企業ポリシーで無効化されているため、書き出しできません。';
	@override String get exportBlockedUnknown => '現在の書き出しポリシーを確認できないため、書き出しできません。';
	@override String get exportCapabilitySectionTitle => '書き出し機能';
	@override String get exportConflictHint => '記録が他の人によって更新されました。更新してから再試行してください。';
	@override String get exportDownload => '書き出しファイルを保存';
	@override String get exportDownloadCancelled => '保存をキャンセルしました。再度保存できます。';
	@override String get exportDownloadFailed => 'ダウンロードまたは保存に失敗しました。再試行できます';
	@override String get exportDownloadReady => 'ファイルを保存しました。これは独立したコピーで、権限を取り消してもこのコピーは削除されません。';
	@override String get exportDownloading => 'ダウンロードして保存を準備中…';
	@override String get exportExpiredBody => 'ダウンロードリンクの有効期限が切れました。書き出しを再生成してください。';
	@override String get exportExpiredTitle => '書き出しの期限切れ';
	@override String exportExpiresAt({required Object date}) => '有効期限: ${date}';
	@override String get exportFailedBody => '書き出しの生成に失敗しました。再試行できます。';
	@override String get exportFixtureHint => 'コンポーネント段階: ダウンロードリンクはfixtureのサンプルで、実際のファイルは生成されません。';
	@override String get exportFormatHint => '書き出しにはテキストのみ含まれ、音声と未許可の参加者情報は含まれません。';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => '書き出し形式';
	@override String get exportFormatTxt => 'プレーンテキスト .txt';
	@override String get exportGenerate => '書き出しを生成';
	@override String get exportGenerating => '生成中…';
	@override String get exportIndependentCopyAck => '書き出しの独立コピーは回収できないことを了解しました';
	@override String get exportIndependentCopyBody => '書き出しで生成されるのは独立したコピーです。生成後に記録の削除や権限取り消しでは回収できません。';
	@override String get exportIndependentCopyTitle => '独立コピーについて';
	@override String get exportQueuedBody => '生成リクエストを送信しました。キュー投入=生成完了ではないため、後で状態を更新してください。';
	@override String get exportQueuedTitle => '書き出しキュー待ち';
	@override String get exportReadyBody => '書き出しファイルをダウンロードできます。ダウンロードリンクの有効期間は短く、期限後は再生成が必要です。';
	@override String get exportReadyTitle => '書き出し準備完了';
	@override String get exportRefreshState => '状態を更新';
	@override String get exportRegenerate => '再生成';
	@override String exportRemaining({required Object minutes}) => '残り約${minutes}分';
	@override String get exportTitle => 'テキストを書き出す';
	@override String get fieldTitleLabel => 'タイトル';
	@override String get fieldTitlePlaceholder => '任意。後で探しやすくなります';
	@override String get filterAll => 'すべて';
	@override String get filterOwned => '自分が作成';
	@override String get filterShared => '共有されています';
	@override String get grantEditCandidateEmpty => '許可できる候補がいません';
	@override String get grantEditCandidateSearchHint => '名前またはアカウントを検索';
	@override String get grantEditCandidateSection => '許可する人を選択';
	@override String get grantEditCandidatesUnavailable => '候補ディレクトリは現在利用できません。しばらくしてからもう一度お試しください。';
	@override String get grantEditConflict => '許可が他の人によって更新されました。戻って名簿を更新してから再試行してください。設定は保持されています。';
	@override String get grantEditExpiresHint => '任意。設定すると相手は期限後に自動的にアクセスを失います。';
	@override String grantEditExpiresOn({required Object date}) => '${date} に期限切れ';
	@override String get grantEditExpiresSectionTitle => '有効期限';
	@override String get grantEditExportBlockedOrg => '書き出しは企業ポリシーで無効化されているため、許可で有効にできません。';
	@override String get grantEditExportBlockedUnknown => '現在の書き出しポリシーを確認できないため、書き出しを有効にできません。';
	@override String get grantEditExportSectionTitle => '書き出しを許可';
	@override String get grantEditGranteeLabel => '被許可者';
	@override String get grantEditRoleEditorHint => '原文と発言者の校正、共有メモの編集が可能。共有管理や削除はできません。';
	@override String get grantEditRoleSectionTitle => '役割';
	@override String get grantEditRoleViewerHint => '記録の閲覧と音声の再生は可能。内容の変更はできません。';
	@override String get grantEditSave => '権限を保存';
	@override String get grantEditSaveFailed => '保存に失敗しました。しばらくしてからもう一度お試しください。設定は保持されています。';
	@override String get grantEditSaving => '処理中…';
	@override String get grantEditTitle => '権限を編集';
	@override String get grantEditTitleNew => '許可を追加';
	@override String get invalidBack => '戻る';
	@override String get invalidBody => 'この内容は現在表示できません。存在しないか、閲覧権限がありません。';
	@override String get invalidTitle => '現在表示できません';
	@override String get keepRecordingLocal => '後で処理。この端末に保持';
	@override String get listTitle => '対面チャット記録';
	@override String get loadFailedAction => '再試行';
	@override String get loadFailedTitle => '記録の読み込みに失敗しました';
	@override String get localDraftBadge => '端末内ドラフト';
	@override String get markDefaultText => '手動ハイライト';
	@override String get markPillPrefix => 'ハイライト';
	@override String maxDurationHint({required Object minutes}) => '1回の録音は最長${minutes}分';
	@override String get micDeniedMessage => '対面チャット記録には現場の音声を録音するためマイクの使用が必要です。現在権限が拒否されています。再試行するか、システム設定で有効にしてください。';
	@override String get micDeniedTitle => 'マイクの権限が必要です';
	@override String get micOpenSettings => '設定に移動';
	@override String get micRetry => '再試行';
	@override String get microphoneStopUnconfirmed => '録音の停止が未確認です。停止を再試行してください。それでも失敗する場合は、アプリを終了してシステムのマイク表示を確認してください。';
	@override String get moreActionsCancel => 'キャンセル';
	@override String get moreActionsTitle => 'その他の操作';
	@override String get notesCancel => 'キャンセル';
	@override String get notesConflictHint => 'メモが他の人によって更新されました。更新してから再試行してください。現在の入力は保持されています。';
	@override String get notesEditAction => '編集';
	@override String get notesEmpty => '追加メモはまだありません';
	@override String get notesFailedHint => '保存に失敗しました。しばらくしてからもう一度お試しください。現在の入力は保持されています。';
	@override String get notesPlaceholder => '会議の結論や背景情報などを補足';
	@override String get notesReadonlyHint => '記録と共有されます。現在は読み取り専用です。';
	@override String get notesSave => 'メモを保存';
	@override String get notesSavedHint => 'メモを保存しました';
	@override String get notesSharedHint => '記録と共有され、この記録を閲覧できる全員に表示されます。';
	@override String get notesTitle => '共有の追加メモ';
	@override String get noticeCheckbox => '今回の録音とその扱いについて現場の参加者に通知しました';
	@override String get noticeHint => '録音開始前に通知済みであることを確認する必要があります';
	@override String get notificationRequiredMessage => 'バックグラウンド録音の可視性を保つため、アプリ通知を許可し、システム設定で録音通知チャンネルを有効にしてください。有効化後にこのページへ戻って再試行してください。今回の録音はまだ開始されていません。';
	@override String get notificationRequiredTitle => '録音通知を有効にする';
	@override String get openNotificationSettings => '通知設定に移動';
	@override String get participantsAddGuest => 'ゲストを追加';
	@override String get participantsConflict => '名簿が更新され、最新の内容に反映されました。確認して編集し直してください。';
	@override String get participantsGuestLabel => 'ゲストの名前またはラベル';
	@override String get participantsInfoHint => '参加者は実際の出席者の記録にのみ使用され、記録の自動共有や発言者の確認を意味するものではありません。';
	@override String get participantsInvalid => '最大100人まで選択してください。ゲストラベルは1〜120文字で重複不可です。メンバーの資格は変更されている可能性があるため、名簿を確認してください。';
	@override String get participantsNoResults => '一致する連絡先や同僚がいません。検索をお試しください。';
	@override String get participantsRemove => '参加者を削除';
	@override String get participantsSaveFailed => '保存結果を確認できませんでした。現在の選択は保持されています。再試行するか更新してください。';
	@override String get playbackPauseLabel => '一時停止';
	@override String get playbackPlayLabel => '再生';
	@override String playbackProgressLabel({required Object position, required Object duration}) => '再生位置 ${position} / ${duration}';
	@override String get playbackTicketFailed => '再生セッションを利用できません。再試行できます';
	@override String get playbackUnavailable => '現在再生の権限がありません';
	@override String get prepareTitle => '対面チャット記録を作成';
	@override String get processingReasonLoadFailed => '処理能力を取得できなかったため、今回は録音のみとして扱います。';
	@override String get processingReasonQuota => '文字起こしのクォータが現在利用できないため、今回は録音のみ保存します。録音には影響しません。';
	@override String get processingReasonUnavailable => '現在のインスタンスには文字起こしサービスが未設定のため、今回は録音のみ保存します。';
	@override String get processingRecordOnly => '録音のみ';
	@override String get processingRecordOnlyHint => '録音のみ保存し、いつでも再生できます。会後に詳細ページで文字起こしへアップグレードできます。';
	@override String get processingRecoveryHint => '処理の告知または処理器の設定が更新されました。確認後、下の現在のバージョンでアップロードし、当初選択した処理方法を実行します。録音時の告知履歴は変更されません。';
	@override String get processingRecoveryTitle => '録音の処理を確認';
	@override String get processingRecoveryUnavailable => '現在処理器を利用できません。録音は端末内に保持され、復旧後に再度アップロードできます。';
	@override String get processingSectionTitle => '処理方法';
	@override String get processingSummarize => '文字起こし＋要約';
	@override String get processingTranscribe => 'テキスト化（文字起こし）';
	@override String get recordingUnavailableMessage => '未終了の録音、マイクの権限、端末のストレージ容量を確認してください。ドラフトと既存の分割データは保持されています。';
	@override String get recordingUnavailableTitle => '現在録音を開始できません';
	@override String get resultBack => '戻る';
	@override String get retentionPolicyLabel => '保存期間';
	@override String get retryRecordingUpload => 'アップロードを再試行';
	@override String get returnToPlayback => '再生位置に戻る';
	@override String get roleEditor => '編集者';
	@override String get roleEditorHint => '原文と発言者の校正、共有メモの編集が可能。共有と削除は作成者が管理します。';
	@override String get roleOwner => '作成者';
	@override String get roleViewer => '閲覧者';
	@override String get saveLocationEmpty => '選択できる保存先がありません';
	@override String get saveLocationOrgSection => '権限のある企業';
	@override String get saveLocationPersonalSection => '個人';
	@override String get saveLocationTitle => '保存先';
	@override String get saveLocationWorkspaceOptional => 'ワークスペースを指定しない';
	@override String get saveToChangeAction => '変更';
	@override String get saveToSectionTitle => '保存先';
	@override String get searchHint => '対面チャット記録を検索';
	@override String get segmentAdoptServer => 'サーバー稿を採用';
	@override String get segmentConflictBody => '入力は保持されています。サーバーの最新稿と比較してから再送信できます。保存時はあなたの入力が優先されます。';
	@override String get segmentConflictTitle => 'バージョン競合: 原文が他の人によって変更されました';
	@override String get segmentEditLabel => 'テキストを校正';
	@override String get segmentEditPlaceholder => '文字起こしテキストを修正';
	@override String get segmentEditTitle => '断片の校正';
	@override String get segmentHumanEditedPill => '手動修正';
	@override String segmentListenLabel({required Object time}) => '${time} を再生';
	@override String get segmentOriginalLabel => '原稿';
	@override String get segmentResubmit => '再送信';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => '${speaker} による ${time} の発言';
	@override String get segmentSave => '校正を保存';
	@override String get segmentSaveFailed => '保存に失敗しました。しばらくしてからもう一度お試しください。入力は保持されています。';
	@override String segmentTimeLabel({required Object time}) => '時点 ${time}';
	@override String get shareAddEntryOrg => '同僚を追加';
	@override String get shareAddEntryPersonal => '連絡先を追加';
	@override String get shareAddHintOrg => '現在の企業内でワークスペース権限を満たす同僚を許可できます';
	@override String get shareAddHintPersonal => '既存の連絡先を許可できます';
	@override String get shareAllowExportPill => '書き出し可';
	@override String get shareCardSendCancelled => '送信をキャンセルしました。新しいカードは送信されていません。';
	@override String get shareCardSendFailed => '送信に失敗しました。再試行できます';
	@override String get shareCardSendPending => '送信キューに追加されました。サーバー確認はまだです。会話で確認してください。再試行してもメッセージが重複作成されることはありません。';
	@override String get shareCardSenderUnavailable => '現在、会話選択を開けません。戻ってから再試行してください。';
	@override String get shareCardSending => '処理中…';
	@override String get shareCardSent => 'カードを送信しました（サンプル）';
	@override String get shareConflictHint => '許可が他の人によって更新されました。更新してから再試行してください。';
	@override String get shareEditorCannotManageAcl => '編集者は共有権限の管理や記録の削除はできません。調整が必要な場合は作成者に連絡してください。';
	@override String get shareEmptyBody => 'この記録は既定では自分のみ表示されます。明示的に許可すると、相手が閲覧と再生を行えます。';
	@override String get shareEmptyTitle => 'まだ誰も許可していません';
	@override String shareExpiresPill({required Object date}) => '有効期限: ${date}';
	@override String get shareGrantEditAction => '編集';
	@override String get shareGrantRevokeAction => '取り消す';
	@override String get shareGrantRoleEditor => '校正と編集が可能';
	@override String get shareGrantRoleViewer => '閲覧と再生が可能';
	@override String get shareManageTitle => '共有の管理';
	@override String get shareMyPermissionNone => '現在、この記録の許可情報がありません。共有は作成者が管理します。';
	@override String get shareMyPermissionReadonly => 'この記録の閲覧と再生が可能です。共有権限は作成者が管理します。';
	@override String get shareMyPermissionTitle => '自分の権限';
	@override String get shareOwnerRowHint => '作成者は常に閲覧と共有の管理が可能です';
	@override String get shareOwnerRowLabel => '自分 · 作成者';
	@override String get shareRevokeConfirmAction => '取り消す';
	@override String get shareRevokeConfirmBody => '元の記録にアクセスできなくなります。書き出し済み・保存済みのコピーは回収できません。';
	@override String shareRevokeConfirmTitle({required Object name}) => '${name} のアクセス権を取り消しますか？';
	@override String get shareRevokeFailedBody => '取り消しに失敗しました。しばらくしてからもう一度お試しください。';
	@override String get shareRevokeFailedTitle => '取り消せませんでした';
	@override String get shareRosterSectionTitle => '閲覧できる人';
	@override String get shareSaveFeedback => '権限を保存しました';
	@override String get shareSendCard => 'カードを送信';
	@override String get shareSendCardHint => '対面チャット記録カードを生成して同僚に送信します。相手は自分の権限で閲覧します。';
	@override String get shareSendNeedsGrant => '先に許可を追加すると共有カードを送信できます。';
	@override String shareVisibilityOfRecord({required Object visibility}) => '現在の公開範囲: ${visibility}';
	@override String get shareVisibilityOwnerOnly => '自分のみ表示';
	@override String get shareVisibilitySectionTitle => '現在の公開範囲';
	@override String shareVisibilityShared({required Object count}) => '${count}人に共有済み';
	@override String get speakerAnonymousPill => '匿名';
	@override String get speakerAudition => '断片を試聴';
	@override String get speakerClaimConflict => 'この話者は他の人によってクレーム済みです。作成者が手動で修正してください。';
	@override String get speakerClaimSelf => '自分だとクレーム';
	@override String get speakerDirectoryUnavailable => '参加者ディレクトリが未接続のため、現在同僚を選択できません。表示名を先に設定できます。';
	@override String get speakerManualPill => '手動マーク';
	@override String get speakerMarkColleague => '同僚としてマーク';
	@override String get speakerSelfClaimPill => '本人クレーム済み';
	@override String get speakerSetName => '表示名を設定';
	@override String get speakerSetNameConfirm => '保存';
	@override String get speakerSetNameTitle => '表示名を設定';
	@override String get speakerSourceHint => 'この署名は手動マークまたは本人クレームであり、身分認証ではありません。';
	@override String get speakerUnknown => '不明な話者';
	@override String get speakersEntry => '発言者の校正';
	@override String get speakersScopeHint => '話者の設定はこの記録のみに適用されます。手動マーク=本人認証ではなく、声紋プロファイルも作成しません。';
	@override String get speakersTitle => '発言者の校正';
	@override String get startRecording => '録音を開始';
	@override String get statusAssembling => '音声を結合中';
	@override String get statusNoSpeech => '文字起こし可能な音声なし';
	@override String get statusRecordOnly => '録音のみ';
	@override String get statusRecording => '録音中';
	@override String get statusTranscribeFailed => '文字起こし失敗。録音は再生可能';
	@override String get statusTranscribeQueued => '文字起こし待ち';
	@override String get statusTranscribeReady => '文字起こし済み';
	@override String get statusTranscribeRunning => '文字起こし中';
	@override String get statusUploadFailed => 'アップロード失敗。再試行できます';
	@override String get statusUploading => 'アップロード中';
	@override String get statusVerifying => 'アップロード検証中';
	@override String get summaryActionsTitle => 'TODOドラフト';
	@override String get summaryAssigneeUnset => '担当者未定';
	@override String get summaryDecisionsTitle => '議論のポイント';
	@override String get summaryDraftBadge => 'AI整理ドラフト · 使用前に確認してください';
	@override String get summaryFailed => '要約の生成に失敗しました。後でもう一度お試しください。';
	@override String get summaryJumpToSource => '原文の出所を表示';
	@override String get summaryNoSource => '原文がまだなく、要約を生成できません。';
	@override String get summaryNotGenerated => '原文は生成済みですが、要約は未要求です。';
	@override String get summaryQueued => '要約はキュー待ちです。生成後に表示されます。';
	@override String get summaryRunning => '要約を整理中。生成後に表示されます。';
	@override String get summarySectionTitle => '要約';
	@override String get summaryStaleBanner => '原文または署名が更新されたため、要約が古い可能性があります';
	@override String get summaryUnavailable => '現在のインスタンスには要約サービスが未設定です。';
	@override String get tabSummary => '要約';
	@override String get tabTranscript => '原文';
	@override String get transcriptEmpty => '原文の断片はまだありません';
	@override String transcriptHitCount({required Object count}) => '${count}件が一致。時点をタップして再生位置へ';
	@override String get transcriptNoHit => '一致する断片がありません';
	@override String get transcriptSearchHint => '原文のキーワードを検索';
	@override String get transferBackToDetail => '詳細に戻る';
	@override String get transferCandidateEmpty => '条件を満たす候補の同僚がいません';
	@override String get transferCandidateHint => '候補は現在の企業内でワークスペース権限を満たす同僚です。最終的な資格はサーバーが判定します。';
	@override String get transferCandidateSectionTitle => '新しい責任者を選択';
	@override String get transferConfirmAction => '移管を確認';
	@override String get transferConfirmKeepOff => '移管後、閲覧権限は保持されず、この記録を管理することもできません。';
	@override String get transferConfirmKeepOn => '移管後も閲覧権限は保持されますが、管理権限は新しい責任者に移ります。';
	@override String transferConfirmTarget({required Object name}) => '管理責任を移管します: ${name}';
	@override String get transferConfirmTitle => '管理責任を移管しますか？';
	@override String get transferConflictHint => '記録が他の人によって更新されました。更新してから再試行してください。';
	@override String get transferCreatedByHint => '作成者の記録は変更されません。この操作と共有権限は相互に独立です。';
	@override String get transferFailedBody => '移管に失敗しました。しばらくしてからもう一度お試しください。';
	@override String get transferKeepDefaultHint => '既定では保持しません: 移管後、この記録にアクセスできなくなります。';
	@override String get transferKeepOnHint => '保持すると閲覧と再生は引き続き可能ですが、共有と削除は新しい責任者が管理します。';
	@override String get transferKeepSectionTitle => '元の責任者のアクセス';
	@override String get transferKeepViewer => '移管後も閲覧権限を保持';
	@override String get transferOnlyOwner => '現在の管理責任者のみが管理責任を移管できます。';
	@override String get transferPersonalUnsupported => '個人の記録は現在、管理責任の移管に対応していません。';
	@override String get transferScopeHint => '移管は管理責任者のみ変更します。記録の帰属（企業とワークスペース）は変更されません。';
	@override String get transferSubmit => '管理責任を移管';
	@override String get transferSubmitting => '移管中…';
	@override String get transferSuccessKeptAccess => '閲覧権限は引き続き保持されています。共有の管理は新しい責任者が行います。';
	@override String transferSuccessOwner({required Object name}) => '新しい責任者: ${name}';
	@override String get transferSuccessScopeUnchanged => '記録の帰属は変更されていません（企業とワークスペースは不変）。';
	@override String get transferSuccessTitle => '管理責任を移管しました';
	@override String get transferTitle => '管理責任の移管';
	@override String get untitledRecord => '無題の記録';
	@override String get uploadNoticeHint => '現在の録音の告知を確認してください。今回の確認は今のアップロードに使用されます。録音開始時の告知履歴は書き換えられず、保存スペースも変更されません。';
	@override String get uploadNoticeTitle => 'アップロード前の確認';
	@override String get uploadRecording => '録音をアップロード';
	@override String get visibilityOwnerOnly => '自分のみ表示';
	@override String get visibilityShared => '共有済み';
}

// Path: welcome
class _Translations$welcome$ja_JP extends Translations$welcome$zh_CN {
	_Translations$welcome$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get step1Title => 'シンプルな接続';
	@override String get step1Desc => 'シームレスなコミュニケーションの喜びを体験してください。 いつでも、どこでも。';
	@override String get step2Title => '安全でプライベート';
	@override String get step2Desc => 'エンドツーエンド暗号化 あなたの個人的な瞬間を厳格に保護します。';
	@override String get step3Title => '探索準備はできましたか？';
	@override String get step3Desc => '活気あるコミュニティに参加してください。 会話を始めましょう！';
	@override String get next => '次へ';
	@override String get getStarted => '始める';
	@override String get skip => 'スキップ';
}

// Path: workspace
class _Translations$workspace$ja_JP extends Translations$workspace$zh_CN {
	_Translations$workspace$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get navOverview => '概要';
	@override String get navProjects => 'プロジェクト';
	@override String get navChannels => 'チャンネル';
	@override String get navGroups => 'グループ';
	@override String get pickerTitle => 'マイワークスペース';
	@override String get switchWorkspace => 'ワークスペースを切り替え';
	@override String get pickerEmptyTitle => 'ワークスペースはまだありません';
	@override String get pickerEmptySubtitle => 'ワークスペースを作成して、3分でチームコラボレーションを始めましょう（AnnouncementsチャンネルとGeneralグループを自動作成）';
	@override String get archivedBadge => 'アーカイブ済み';
	@override String get emptyNoWorkspace => 'まずワークスペースを選択または作成してください';
	@override String get experienceModePersonal => '個人';
	@override String get switchToPersonal => '個人に切り替え';
	@override String get createTitle => 'ワークスペースを作成';
	@override String get createDesc => '一度の作成で自動的に完了します：ワークスペース、あなた（Ownerのワークスペースメンバー）、AnnouncementsチャンネルとGeneralグループ。全て成功、または全てロールバックされます。';
	@override String get createNameLabel => 'ワークスペース名';
	@override String get createNameHint => '例：サイトリニューアルプロジェクト';
	@override String get createNameRequired => 'ワークスペース名は空にできません';
	@override String get createSubmit => '作成';
	@override String get createEntry => 'ワークスペースを作成';
	@override String get createSuccess => 'ワークスペースを作成しました';
	@override String get createIdempotentHit => '同名のワークスペースが既に存在するため、そのまま開きます';
	@override String get createTemplateTitle => '自動的に初期化されます';
	@override String get createTemplateChannel => 'Announcementsチャンネル（あなたはチャンネルの配信者と購読者になります）';
	@override String get createTemplateGroup => 'Generalグループ（あなたはグループメンバーになります）';
	@override String get createTemplateOwner => 'あなたはワークスペースのOwner（ワークスペースメンバー）になります';
	@override String get overviewTitle => '概要';
	@override String get overviewResources => 'リソース概要';
	@override String get overviewPinnedContent => 'チャンネルのピン留めコンテンツ';
	@override String get overviewPinnedEmpty => 'チャンネルにピン留めコンテンツはまだありません。グループのお知らせはここに集約されません（お知らせは各グループに属します）';
	@override String get overviewRecentFiles => '最近のファイル';
	@override String get overviewRecentFilesEmpty => '最近アップロードしたファイルがここに表示されます。添付ファイルは各チャンネル内でも確認できます';
	@override String get membersTitle => 'ワークスペースメンバー';
	@override String membersCountLabel({required Object count}) => '${count}人のメンバー';
	@override String get membersEmpty => 'ワークスペースメンバーはまだいません';
	@override String get membersEmptySubtitle => '登録済みユーザーをワークスペースメンバーとして招待します（Owner / Member / Guest）';
	@override String get membersViewAll => 'すべて表示';
	@override String get projectsEmptyTitle => 'プロジェクトはまだありません';
	@override String get projectsEmptySubtitle => 'プロジェクトは明確な成果目標の追跡に使います。チャンネルとグループだけのコミュニティ型ワークスペースでも同様に利用できます';
	@override String get channelsEmptyTitle => 'ワークスペースのチャンネルはまだありません';
	@override String get channelsEmptySubtitle => 'チャンネルはコンテンツの継続配信（お知らせ/資料）に使い、ディスカッションはグループへ';
	@override String channelTileSubtitle({required Object count}) => '購読者${count}人';
	@override String get channelDetailTitle => 'チャンネル';
	@override String get groupsEmptyTitle => 'ワークスペースのグループにはまだ参加していません';
	@override String get groupsEmptySubtitle => 'グループはワークスペース内のリアルタイムディスカッションの場です（チャットはここからのみ）';
	@override String groupTileSubtitle({required Object count}) => 'グループメンバー${count}人';
	@override String get inviteTitle => 'ワークスペースメンバーを招待';
	@override String get inviteDesc => '招待できるのは登録済みユーザーのみです。ワークスペースへの参加だけでは、グループへの参加やチャンネルの購読は自動的に行われません。同時にGeneralグループへ参加させ、Announcementsチャンネルへの招待を送ることができます';
	@override String get inviteSearchHint => 'ユーザー名 / ユーザーIDで検索';
	@override String get inviteEntry => 'ワークスペースメンバーを招待';
	@override String get inviteJoinGroupOption => '同時にGeneralグループに参加（グループメンバーになります）';
	@override String get inviteSubscribeChannelOption => '同時にAnnouncementsチャンネルへ招待を送る';
	@override String get inviteOptionUnavailable => '対応するリソースが見つからず、このオプションは利用できません';
	@override String get inviteSubmit => '招待を送信';
	@override String get inviteResultsTitle => '結果（3件それぞれ独立）';
	@override String get inviteResultWorkspace => 'ワークスペースに参加（ワークスペースメンバーになります）';
	@override String get inviteResultGroup => 'Generalグループに参加（グループメンバーになります）';
	@override String get inviteResultChannel => 'Announcementsチャンネルへ招待を送信（相手が承認すると購読者になります）';
	@override String get resultIdle => '未実行';
	@override String get resultRunning => '実行中';
	@override String get resultSuccess => '成功しました';
	@override String get resultFailed => '失敗しました';
	@override String get joinEntry => 'ワークスペースに参加';
	@override String get joinByTeamCode => 'チームコードでワークスペースに参加';
	@override String get joinTitle => 'ワークスペースに参加';
	@override String get joinDesc => 'チームコードを入力するとワークスペースに参加できます';
	@override String get joinCodeLabel => 'チームコード';
	@override String get joinCodeHint => '8桁の大文字英字または数字';
	@override String get joinSubmit => '参加';
	@override String joinSuccess({required Object name}) => '「${name}」に参加しました';
	@override String get joinAlreadyMember => 'すでにこのワークスペースに参加しています';
	@override String get joinInvalidCode => 'チームコードが無効または期限切れです';
	@override String get joinExpiredCode => 'チームコードの有効期限が切れています';
	@override String get inviteCodeSectionTitle => 'チームコードで招待';
	@override String get inviteCodeGenerate => 'チームコードを生成';
	@override String get inviteCodeCopy => 'コピー';
	@override String get inviteCodeRevoke => '取り消す';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => '有効期限：${expiresAt} まで';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => 'ワークスペースメンバー ${name} を削除';
	@override String get removeMemberDesc => '削除すると、このメンバーのワークスペースへのアクセスは即時に無効になります。未完了のタスクや担当プロジェクトがある場合、サーバーが競合リストを返し、今回の削除は取り消されます';
	@override String get removeMemberConfirm => '削除を確認';
	@override String changeRoleTitle({required Object name}) => '${name} のワークスペースロールを変更';
	@override String transferTitle({required Object name}) => 'メインOwnerを ${name} に移譲';
	@override String get transferDesc => '移譲後、あなたは通常のワークスペースメンバー（Member）になり、相手が全ての管理権を取得します';
	@override String get transferConfirm => '移譲を確認';
	@override String get governanceTitle => 'ワークスペース管理';
	@override String get brandingEntry => 'ブランド設定（名前 / Logo / メインカラー）';
	@override String get archiveEntry => 'ワークスペースをアーカイブ';
	@override String get restoreEntry => 'ワークスペースを復元';
	@override String get archiveTitle => 'ワークスペースをアーカイブ';
	@override String get archiveDesc => 'アーカイブ後は全員が閲覧のみ可能（書き込み操作はサーバーで拒否されます）。いつでも復元できます';
	@override String get archiveConfirm => 'アーカイブを確認';
	@override String get restoreTitle => 'ワークスペースを復元';
	@override String get restoreDesc => '復元すると、ワークスペースは読み書き可能に戻ります';
	@override String get restoreConfirm => '復元を確認';
	@override String get archivedBanner => 'ワークスペースはアーカイブ済みです：コンテンツは閲覧でき、書き込み操作は無効になっています。Ownerはメンバーページから復元できます';
	@override String get brandingTitle => 'ワークスペースブランド';
	@override String get brandingNameLabel => 'ブランド名';
	@override String get brandingLogoLabel => 'LogoのURL';
	@override String get brandingLogoHint => 'https://…（ワークスペースLogo画像のURL）';
	@override String get brandingColorLabel => 'メインカラー primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => '#RRGGBB / #AARRGGBB のみ対応。無効な値はデフォルトのテーマカラーに戻ります';
	@override String get brandingColorInvalid => 'メインカラーの形式が正しくありません。#RRGGBB / #AARRGGBB のみ対応しています';
	@override String get brandingSaved => 'ブランド設定を保存しました';
	@override String get brandingPreview => 'メインカラープレビュー';
	@override String get brandingPreviewApplied => '現在のメインカラーはワークスペース内で反映されます';
	@override String get brandingPreviewFallback => '未設定または無効な値の場合、デフォルトのテーマカラーを使用します';
	@override String get projectCreateEntry => '新規プロジェクト';
	@override String get projectCreateTitle => '新規プロジェクト';
	@override String get projectNameLabel => 'プロジェクト名';
	@override String get projectNameHint => '例：サイトリニューアル';
	@override String get projectNameRequired => 'プロジェクト名は空にできません';
	@override String get projectDescLabel => 'プロジェクトの説明（任意）';
	@override String get projectDescHint => 'このプロジェクトは何を成果として届けますか？';
	@override String get projectSubmit => '作成';
	@override String get projectCreateSuccess => 'プロジェクトを作成しました';
	@override String get projectDetailTitle => 'プロジェクト詳細';
	@override String get projectOwnerLabel => '担当者';
	@override String get projectStatusLabel => 'ステータス';
	@override String get projectStatusActive => '進行中';
	@override String get projectStatusDone => '完了';
	@override String get projectMarkDone => '完了としてマーク';
	@override String get projectReopen => 'プロジェクトを再オープン';
	@override String get projectStatusChanged => 'プロジェクトのステータスを更新しました';
	@override String get projectTasksSection => 'タスク';
	@override String get taskNewEntry => '新規タスク';
	@override String get taskFormCreateTitle => '新規タスク';
	@override String get taskFormEditTitle => 'タスクを編集';
	@override String get taskTitleLabel => 'タスクのタイトル';
	@override String get taskTitleRequired => 'タスクのタイトルは空にできません';
	@override String get taskAssigneeLabel => '担当者（ワークスペースメンバー）';
	@override String get taskAssigneeNone => '担当者を未指定';
	@override String get taskAssigneeRefresh => '担当者候補を更新';
	@override String get taskSubmitCreate => 'タスクを作成';
	@override String get taskSubmitSave => '保存する';
	@override String get taskCreatedToast => 'タスクを作成しました';
	@override String get taskExistingToast => '同じタイトルのタスクが既に存在するため、既存のタスクを使用します';
	@override String get taskUpdatedToast => 'タスクを保存しました';
	@override String get taskFilterAll => 'すべて';
	@override String get taskStatusTodo => '未着手';
	@override String get taskStatusDoing => '進行中';
	@override String get taskStatusReview => 'レビュー中';
	@override String get taskStatusDone => '完了';
	@override String taskAdvanceTo({required Object status}) => '「${status}」へ進める';
	@override String taskFallbackMenuTitle({required Object title}) => '${title} を差し戻す…';
	@override String taskStatusMovedToast({required Object status}) => '「${status}」に移動しました';
	@override String get taskEmptyTitle => 'タスクはまだありません';
	@override String get taskEmptySubtitle => '4つのステータスで実行を追跡します：TODO → 進行中 → レビュー中 → 完了';
	@override String get projectsLoadMore => 'さらに読み込む';
	@override String get projectW2SectionTitle => 'プロジェクトコラボレーション';
	@override String get projectMembersEntry => 'メンバー';
	@override String get projectMilestonesEntry => 'マイルストーン';
	@override String get projectChannelsEntry => 'プロジェクトチャンネル';
	@override String get projectInsightsEntry => 'コンテンツ集約';
	@override String get projectNoPermission => '権限がありません：プロジェクトメンバー、プロジェクト担当者、またはワークスペースのOwnerのみ閲覧できます';
	@override String get projectGuestReadonly => 'ゲスト（Guest）はプロジェクトを閲覧のみ可能です';
	@override String get projectLoadMore => 'さらに読み込む';
	@override String get projectMembersTitle => 'プロジェクトメンバー';
	@override String get projectMemberEmptyTitle => 'プロジェクトメンバーはまだいません';
	@override String get projectMemberEmptySubtitle => 'プロジェクト担当者は登録済みユーザーをこのプロジェクトに招待できます';
	@override String get projectMemberInviteTitle => 'プロジェクトメンバーを招待';
	@override String get projectMemberInviteFieldHint => '招待する登録済みユーザーのID';
	@override String get projectMemberInviteInvalidUid => '有効なユーザーIDを入力してください';
	@override String get projectMemberInviteSubmit => '招待';
	@override String get projectMemberInviteSuccess => 'プロジェクトメンバーに追加しました';
	@override String get projectMemberInviteExisting => 'このユーザーは既にプロジェクトメンバーです';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => 'プロジェクトメンバー ${name} を削除';
	@override String get projectMemberRemoveConfirmDesc => '削除すると、このユーザーはこのプロジェクトのコンテンツにアクセスできなくなります（再招待可能）';
	@override String get projectMemberRemoveSubmit => '削除';
	@override String get projectMemberRemovedToast => '削除しました';
	@override String get projectMemberAlreadyRemovedToast => 'このユーザーは既にプロジェクトメンバーではありません';
	@override String projectMemberTransferTitle({required Object name}) => 'プロジェクト担当者を ${name} に移譲';
	@override String get projectMemberTransferDesc => '移譲後、相手がこのプロジェクトの完全な管理権を取得します';
	@override String get projectMemberTransferConfirm => '移譲を確認';
	@override String get projectMemberTransferDoneToast => 'プロジェクト担当者を移譲しました';
	@override String get projectMilestonesTitle => 'マイルストーン';
	@override String get projectMilestoneEmptyTitle => 'マイルストーンはまだありません';
	@override String get projectMilestoneEmptySubtitle => 'マイルストーンでプロジェクトの重要な節目を記録します（計画中 → 達成、一方通行）';
	@override String get projectMilestoneCreateTitle => '新規マイルストーン';
	@override String get projectMilestoneNameLabel => '名前';
	@override String get projectMilestoneNameRequired => 'マイルストーン名は空にできません';
	@override String get projectMilestoneDueDateLabel => '期日（YYYY-MM-DD、任意）';
	@override String get projectMilestoneDueDateInvalid => '日付の形式はYYYY-MM-DDにしてください';
	@override String get projectMilestoneCreateSubmit => '作成';
	@override String get projectMilestoneCreatedToast => 'マイルストーンを作成しました';
	@override String get projectMilestoneFilterAll => 'すべて';
	@override String get projectMilestoneFilterPlanned => '計画中';
	@override String get projectMilestoneFilterReached => '達成済み';
	@override String get projectMilestoneReach => '達成としてマーク';
	@override String get projectMilestoneReachedToast => 'マイルストーンを達成しました';
	@override String get projectMilestoneAlreadyReachedToast => 'このマイルストーンは既に達成済みです';
	@override String get projectMilestoneReachedHint => '達成済み（取り消せません）';
	@override String get projectMilestoneDueLabel => '期日';
	@override String get projectChannelsTitle => 'プロジェクトチャンネル';
	@override String get projectChannelEmptyTitle => '関連チャンネルはまだありません';
	@override String get projectChannelEmptySubtitle => 'ワークスペースのチャンネルを関連付けると、そのピン留めコンテンツと最近の投稿がこのプロジェクトに集約されます';
	@override String get projectChannelLinkTitle => '関連付けるチャンネルを選択';
	@override String get projectChannelNoCandidate => '関連付けられる候補チャンネルがありません';
	@override String get projectChannelLinkedToast => 'チャンネルを関連付けました';
	@override String get projectChannelLinkExistingToast => 'このチャンネルは既に関連付けられています';
	@override String projectChannelUnlinkTitle({required Object name}) => '${name} の関連付けを解除';
	@override String get projectChannelUnlinkDesc => '解除すると、このチャンネルのコンテンツはこのプロジェクトに集約されなくなります';
	@override String get projectChannelUnlinkSubmit => '関連付けを解除';
	@override String get projectChannelUnlinkedToast => '関連付けを解除しました';
	@override String get projectInsightsTabPinned => 'ピン留めメッセージ';
	@override String get projectInsightsTabResources => 'リソースリンク';
	@override String get projectInsightsTabActivity => 'アクティビティ';
	@override String get projectInsightsTabPosts => '関連投稿';
	@override String get projectInsightsPinnedEmpty => '関連チャンネルにピン留めコンテンツはまだありません';
	@override String get projectInsightsResourcesEmpty => 'プロジェクトにリソースリンクはまだありません';
	@override String get projectInsightsActivityEmpty => 'プロジェクトのアクティビティはまだありません';
	@override String get projectInsightsPostsEmpty => '関連チャンネルに投稿はまだありません';
	@override String projectInsightsPostAuthor({required Object name}) => '${name} が投稿';
	@override String get advancedFeatures => '高度な機能';
	@override String get assistantEntry => 'スマートアシスタント';
	@override String get comingSoon => '近日公開';
	@override String get createOrJoinEnterprise => '企業の作成 / 参加';
	@override String get featureComingSoon => '機能は開発中です';
	@override String get filterDm => 'ダイレクトメッセージ';
	@override String get filterEdit => '編集';
	@override String get filterEmptyTitle => '該当する会話はありません';
	@override String get filterExternalChat => '外部チャット';
	@override String get filterFlagged => 'フラグ付き';
	@override String get filterInternalChat => '内部チャット';
	@override String get filterMentions => 'メンション';
	@override String get filterUnread => '未読';
	@override String get filterUnreadEmptyTitle => '未読の会話はありません';
	@override String get myCard => 'マイカード';
	@override String get orgUnverified => '未認証';
	@override String get recordFaceChat => '対面チャットを記録';
	@override String get smartSummary => 'スマート要約';
	@override String get tabSchedule => 'スケジュール';
	@override String get tabTodo => 'やること';
	@override String get takeABreak => 'ひと休み';
	@override String get todoEmptyTitle => 'やることはありません';
	@override String get contentProtectedPending => 'コンテンツを一時的に非表示にしています。再認証を待っています';
	@override String get contentProtectedRetry => '再認証';
	@override String get contentRevoked => 'このワークスペースのコンテンツへのアクセス権がありません';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$ja_JP extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get alipaySuccess => '支払いが完了しました';
	@override String get balanceSource => 'アカウント残高';
	@override String get confirmPay => '支払いを確認';
	@override String get energy => '支払いが成功するとグリーンエネルギー5gを獲得できます';
	@override String get enterPassword => '支払いパスワードを入力してください';
	@override String get huabei => 'フーベイ分割払い';
	@override String get paymentAmount => '金額：';
	@override String get selectMethod => '支払い方法を選択';
	@override String get storeName => '情報テクノロジー旗艦店';
}

// Path: chat.inbox
class _Translations$chat$inbox$ja_JP extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => '個別';
	@override String get searchHint => '名前や最新のメッセージを検索';
	@override String get searchHistory => 'メッセージ履歴を検索';
	@override String get unreadEmpty => '未読・対応待ちのメッセージはありません';
	@override String get emptyFilter => 'このカテゴリに会話はありません';
	@override String get clearFilters => 'すべてのメッセージを表示';
	@override String get channelLoadFailed => 'チャンネルのメッセージを読み込めませんでした';
	@override String get notificationSettings => '通知設定';
	@override String get channelOnly => 'チャンネル画面のみに表示';
	@override String get channelOnlyDescription => '登録と通知はそのままです。チャンネル画面からメッセージ一覧に戻せます。';
	@override String get restoreToInbox => 'メッセージ一覧に表示';
	@override String get actionFailed => '操作に失敗しました。再試行してください。';
	@override String get undo => '元に戻す';
	@override String get openChannels => 'チャンネルを開く';
	@override String get channelEmptyDescription => 'チャンネル画面で登録一覧の更新や非表示チャンネルの復元ができます。';
}

// Path: customerService.governance
class _Translations$customerService$governance$ja_JP extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get actionDone => '操作が反映されました';
	@override String get actionFailed => '操作に失敗しました。しばらくしてからもう一度お試しください';
	@override String get errorForbidden => 'ガバナンス権限がありません: サポートガバナンスは企業のowner/adminのみ利用できます';
	@override String get errorLoadFailed => '読み込みに失敗しました';
	@override String get errorNoDefaultWorkspace => '企業にデフォルトワークスペースが設定されておらず、ガバナンスの範囲を確定できません';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg}（${code}）';
	@override String get limitAdjustAction => '枠を調整';
	@override String get limitAdjustTitle => 'エージェント枠を調整';
	@override String get limitAtCapacity => '上限に達しました';
	@override String get limitCardTitle => 'エージェント枠';
	@override String get limitClearAction => '上限を解除（無制限）';
	@override String get limitInputLabel => 'エージェント上限（正の整数。空欄=無制限）';
	@override String get limitInvalidInput => '正の整数を入力してください';
	@override String get limitSaved => '枠を更新しました';
	@override String get limitUnlimited => '無制限';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} 枠';
	@override String get resumeAction => 'エージェントを有効化';
	@override String get retry => '再試行';
	@override String get scopeNote => 'このページは企業ガバナンス面（owner/admin）です。サーバーの403が権限の最終判定です。';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} 会話';
	@override String get seatEnabledBadge => '有効';
	@override String seatIdentityLabel({required Object identity}) => 'エージェント ${identity}';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => 'エージェント枠が上限です: ${used}/${limit} 使用中。エージェントを追加できません（seat_limit_exceeded）';
	@override String get seatLoadMore => 'さらに読み込む';
	@override String get seatSuspendedBadge => '停止中';
	@override String get seatsEmpty => 'エージェント枠はまだありません';
	@override String get seatsSectionTitle => 'エージェント枠';
	@override String get suspendAction => 'エージェントを停止';
	@override String get suspendConfirmBody => '停止中は新しい会話を開始できません。進行中の会話には影響せず、いつでも有効化できます。';
	@override String get suspendConfirmTitle => 'このエージェントを停止しますか？';
	@override String get title => 'サポートガバナンス';
}

// Path: organization.common
class _Translations$organization$common$ja_JP extends Translations$organization$common$zh_CN {
	_Translations$organization$common$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get moreActions => 'その他の操作';
	@override String get rename => '名前を変更';
	@override String get close => '閉じる';
	@override String get reload => '再読み込み';
	@override String get createFailed => '作成に失敗しました';
	@override String get addFailed => '追加に失敗しました';
	@override String get confirmArchive => 'アーカイブを確認';
	@override String get forbidden403 => 'この操作を実行する権限がありません（403）';
	@override String get noMembers => 'メンバーがいません';
	@override String get targetUidHint => '相手ユーザーの UID（数値）';
	@override String get uidMustBePositive => 'ユーザー UID は正の整数である必要があります';
	@override String get loading => '読み込み中…';
	@override String get loadMore => 'さらに読み込む';
	@override String get orgStatusPending => '審査中';
	@override String get orgStatusRejected => '審査不合格';
}

// Path: organization.home
class _Translations$organization$home$ja_JP extends Translations$organization$home$zh_CN {
	_Translations$organization$home$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get createOrg => '企業を作成';
	@override String get orgNameLabel => '企業名（1-200 文字）';
	@override String createFailedWith({required Object msg, required Object code}) => '作成に失敗しました：${msg} (${code})';
	@override String get createSubmittedPendingReview => '送信しました。運営の審査を待っています。審査に合格すると企業を利用できます';
	@override String get tabOrg => '企業';
	@override String get myInvitations => '自分の招待';
	@override String get emptyHint => 'まだどの企業にも参加していません\n下に引っ張って更新するか、右上から作成してください';
}

// Path: organization.detail
class _Translations$organization$detail$ja_JP extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => '企業から退出';
	@override String get leaveOrgBody => '退出すると企業の連絡先、グループ、チャンネル、ファイルへのアクセス権を失います。企業のファイルは保持されます。再参加には招待が必要です。';
	@override String get leaveFailed => '退出できませんでした';
	@override String get leaveOwnerHint => '退出する前に企業の所有権を移譲してください';
	@override String get leaveCleanupFailed => '退出済みですが端末の設定を削除できませんでした。再起動して選択中のスペースを確認してください';
	@override String get title => '企業の詳細';
	@override String get notFound => '企業が見つかりません';
	@override String get archiveOrg => '企業をアーカイブ';
	@override String get archiveConfirmBody => 'アーカイブ後、企業は読み取り専用になり、すべての書き込み操作は fail-closed となります。復元（restore）のみが解除できます。メンバーとデータは削除されません。';
	@override String get restoreOrg => '企業を復元';
	@override String get restoreConfirmBody => '復元後、企業は active 状態に戻り、書き込みが再度可能になります。';
	@override String get confirmRestore => '復元を確認';
	@override String get restoreFailed => '復元に失敗しました';
	@override String get archiveFailed => 'アーカイブに失敗しました';
	@override String get renameOrgTitle => '企業名を変更';
	@override String get renameOrgLabel => '企業名（1-200 文字）';
	@override String get renameAction => '名前を変更';
	@override String get renameFailed => '名前の変更に失敗しました';
	@override String get deletionPreflight => 'アカウント削除の事前チェック';
	@override String get deletionPreflightDesc => 'このアカウントの削除をブロックしている依存ドメインを確認';
	@override String observedAt({required Object ts}) => '観察時刻：${ts}';
	@override String factDomains({required Object domains}) => '対象の依存ドメイン：${domains}';
	@override String get noBlockers => 'ブロック項目なし';
	@override String get blockers => 'ブロック項目：';
	@override String get factUnavailable => '依存ドメインの事実を取得できないため、削除の事前チェックは拒否されました（fail-closed）';
	@override String preflightFailed({required Object msg, required Object code}) => '事前チェック失敗：${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => '自分のロール：${role} · 状態：${status}';
	@override String get archivedBadge => '企業はアーカイブ済み（読み取り専用）';
	@override String get archivedHint => 'アーカイブ中はすべての書き込み操作が拒否され、復元のみ可能です';
	@override String defaultWsSet({required Object id}) => 'デフォルト Workspace：${id}';
	@override String get defaultWsUnset => 'デフォルト Workspace：未設定';
	@override String get defaultWsNote => '事実を示すだけで、いかなる workspace メンバーシップも表しません';
	@override String get memberList => 'メンバー一覧';
	@override String get memberListRestricted => 'メンバー一覧（owner/admin のみ閲覧可）';
	@override String get invitationManage => '招待の管理';
	@override String get invitationManageRestricted => '招待の管理（owner/admin のみ操作可）';
	@override String get deptEntry => '部門ディレクトリ';
	@override String get deptEntryRestricted => '部門ディレクトリ（管理操作は権限者のみ）';
	@override String get more => 'もっと見る';
	@override String get archiveEntrySubtitle => '読み取り専用になります。いつでも復元できます';
	@override String get restoreEntrySubtitle => 'active 状態に戻す';
}

// Path: organization.members
class _Translations$organization$members$ja_JP extends Translations$organization$members$zh_CN {
	_Translations$organization$members$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => 'メンバー';
	@override String loadMoreFailed({required Object err}) => '追加読み込みに失敗：${err}';
	@override String get changeRole => 'ロールを変更';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => '「${name}」のロールを ${from} から ${to} に変更します。';
	@override String get confirmChange => '変更を確認';
	@override String get changeRoleFailed => 'ロールの変更に失敗しました';
	@override String get removeMember => 'メンバーを削除';
	@override String removeMemberBody({required Object name}) => '「${name}」をこの企業から削除します。アカウント自体は削除されません。';
	@override String get confirmRemove => '削除を確認';
	@override String get removeFailed => '削除に失敗しました';
	@override String get transferOwner => 'オーナーを譲渡';
	@override String transferOwnerBody({required Object name}) => '企業には owner が必ず 1 人です（C04）：「${name}」をオーナーに設定します。\nあなたは通常の管理者/メンバーに降格します。この操作は企業の管理権に直接影響します。';
	@override String get confirmTransfer => '譲渡を確認';
	@override String get transferFailed => '譲渡に失敗しました';
	@override String get demoteToMember => 'メンバーに降格';
	@override String get promoteToAdmin => '管理者に昇格';
	@override String transferOwnerTo({required Object name}) => '「${name}」にオーナーを譲渡';
	@override String get ownerCannotChangeHere => 'Owner はここでは変更できません。「オーナーを譲渡」をご利用ください';
	@override String get viewDetail => '詳細を表示';
	@override String get suspendMember => 'メンバーの一時停止';
	@override String suspendBody({required Object name}) => '${name} のこの企業へのアクセスを一時停止します（即時反映。個人アカウントや他の企業には影響しません）。いつでも復元できます。';
	@override String get confirmSuspend => '一時停止する';
	@override String get suspendFailed => '一時停止に失敗しました';
	@override String get restoreMember => 'メンバーの復元';
	@override String restoreBody({required Object name}) => '${name} のこの企業へのアクセスを復元します。';
	@override String get confirmRestoreMember => '復元する';
	@override String get restoreFailed => '復元に失敗しました';
	@override String get offboardMember => '離脱（最終）';
	@override String offboardBody({required Object name}) => '${name} をこの企業から離脱させます：removed は最終状態で元に戻せません。再参加には再度の招待が必要です。';
	@override String get confirmOffboard => '離脱する';
	@override String get offboardFailed => '離脱に失敗しました';
	@override String get empty => 'メンバーがいません';
}

// Path: organization.invitations
class _Translations$organization$invitations$ja_JP extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => 'メンバーを招待';
	@override String get invitationCreated => '招待を作成しました';
	@override String get tokenOnceNotice => '受領トークン（token）は今回のみ表示されます。今すぐコピーして、相手に安全な手段で渡してください：';
	@override String get tokenCopied => 'トークンをコピーしました';
	@override String get copyToken => 'トークンをコピー';
	@override String inviteFailed({required Object msg, required Object code}) => '招待に失敗しました：${msg} (${code})';
	@override String get acceptTitle => '招待を受諾';
	@override String acceptBody({required Object orgId}) => '受諾すると企業 ${orgId} に参加します。\n招待は一度きり有効で、メンバーシップはサーバーが正となります。';
	@override String get confirmAccept => '受諾する';
	@override String get acceptFailed => '受諾に失敗しました';
	@override String get rejectTitle => '招待を拒否';
	@override String get rejectBody => '拒否すると招待は終了状態になり、再度受諾できません。';
	@override String get confirmReject => '拒否を確認';
	@override String get rejectFailed => '拒否に失敗しました';
	@override String get revokeTitle => '招待を取り消し';
	@override String get revokeBody => '取り消すと招待は終了状態になり、対象ユーザーはトークンで受諾できなくなります。';
	@override String get confirmRevoke => '取り消しを確認';
	@override String get revokeFailed => '取り消しに失敗しました';
	@override String get myInvitations => '自分の招待';
	@override String get manageInvitations => '招待の管理';
	@override String get createInvitation => '招待を作成';
	@override String get empty => '招待がありません';
	@override String get emptyRecord => '招待の記録がありません';
	@override String orgLine({required Object orgId}) => '企業 ${orgId}';
	@override String invitationLine({required Object invitationId}) => '招待 ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => '対象 ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => '招待をタップするとそのまま受諾できます（トークン不要）；\n受諾後のメンバーシップはサーバーが正となります。';
	@override String get revokeAction => '取り消し';
	@override String get acceptAction => '招待を受諾';
	@override String get rejectAction => '拒否';
}

// Path: organization.departments
class _Translations$organization$departments$ja_JP extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '部署管理';
	@override String statusLine({required Object status}) => '状態：${status}';
	@override String memberUidLine({required Object userId}) => 'メンバー ${userId}';
	@override String get viewForbiddenDetail => 'この部門を閲覧する権限がありません（本企業の在籍メンバーのみ）';
	@override String get viewForbidden => '閲覧権限がありません（本企業の在籍メンバーのみ）';
	@override String loadFailedWith({required Object msg, required Object code}) => '部門の読み込みに失敗：${msg} (${code})';
	@override String loadFailed({required Object err}) => '部門の読み込みに失敗：${err}';
	@override String get createSubHere => 'この下に子部門を作成';
	@override String get movePickParent => '移動（新しい親部門を選択）';
	@override String get addMemberByUid => 'メンバーを追加（UID 指定）';
	@override String get archiveDept => '部門をアーカイブ';
	@override String get createRootDept => 'ルート部門を作成';
	@override String get deptNameLabel => '部門名';
	@override String createUnder({required Object parent}) => '「${parent}」の下に作成';
	@override String get renameDept => '部門名を変更';
	@override String get newNameLabel => '新しい名前';
	@override String get renameFailed => '名前の変更に失敗しました';
	@override String get moveDept => '部門を移動';
	@override String get rootLevel => '企業のルート';
	@override String get moveFailed => '移動に失敗しました';
	@override String get addDeptMember => '部門メンバーを追加';
	@override String archiveConfirmBody({required Object name}) => '「${name}」をアーカイブすると、この部門は読み取り専用になります（メンバーシップは保持）。';
	@override String get archiveFailed => 'アーカイブに失敗しました';
	@override String get emptyWithHint => '部門がありません。右上から作成してください';
	@override String get empty => '部門がありません';
	@override String get emptySubtitle => '兼任モデル：同一メンバーは複数の部門に所属できます。部門メンバーはまず本企業のメンバーである必要があります。';
	@override String get casConflictHint => '部門が他の操作により変更されたため、最新の部門ツリーを再読み込みしました。もう一度お試しください。';
	@override String expandNode({required Object name}) => '「${name}」を展開';
	@override String collapseNode({required Object name}) => '「${name}」を折りたたむ';
	@override String removeMemberUid({required Object userId}) => 'メンバー ${userId} を削除';
	@override String removeMemberConfirm({required Object userId, required Object name}) => 'メンバー ${userId} を「${name}」から外します。企業メンバーシップおよび他部門での身份には影響しません（兼任モデル）。';
	@override String get removeMemberFailed => '部門メンバーの削除に失敗しました';
	@override String get confirmRemoveMember => '削除を確認';
	@override String setDeptAdmin({required Object userId}) => '${userId} を部門管理者に設定';
	@override String unsetDeptAdmin({required Object userId}) => '${userId} の部門管理者を解除';
	@override String get setAdminFailed => '部門管理者の設定に失敗しました';
	@override String get memberGovernActions => 'メンバー治理操作';
}

// Path: organization.picker
class _Translations$organization$picker$ja_JP extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '企業を切り替え';
	@override String get switchEnterprise => '企業を切り替え';
	@override String get switchFailed => '切り替えに失敗しました';
	@override String get switchFailedRecovered => '切り替えに失敗しました。以前の選択に戻しました';
	@override String get noneSelected => '企業が選択されていません';
	@override String get emptyHint => 'まだどの企業にも参加していません。\n下の「企業に参加」をタップして招待コードを入力してください';
	@override String get joinEnterprise => '企業に参加';
	@override String get joinOrgIdLabel => '企業 ID';
	@override String get joinOrgIdHint => '企業管理者から入手してください（数値 ID）';
	@override String get joinOrgIdInvalid => '有効な企業 ID を入力してください（数値）';
	@override String get joinCodeLabel => '企業招待コード';
	@override String get joinSubmit => '参加';
	@override String get joinInvalidCode => '企業招待コードが無効または失効しています';
	@override String get joinExpiredCode => '企業招待コードの有効期限が切れています';
	@override String joinFailed({required Object msg}) => '参加に失敗しました：${msg}';
	@override String get joinScanQr => 'QRコードで参加';
	@override String get joinCodeOnlyHint => '8桁の企業招待コードを入力';
	@override String get joinConfirmTitle => '参加の確認';
	@override String joinConfirmWith({required Object name}) => '「${name}」に参加します';
	@override String joinConfirmWithRole({required Object role, required Object name}) => '${role} として「${name}」に参加しますか？';
	@override String get joinRoleMember => '一般メンバー';
	@override String get joinRoleAdmin => '管理者';
	@override String get joinConfirmSubmit => '参加を確認';
	@override String get joinBack => '戻る';
	@override String get joinQrHint => '企業招待 QR コードにかざしてください';
	@override String get joinQrInvalid => '有効な企業招待 QR コードではありません';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$ja_JP extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '同僚を招待';
	@override String get tabInvite => '招待';
	@override String get tabPossible => '可能な同僚';
	@override String get wechatInvite => 'WeChat で同僚を招待';
	@override String get wechatInviteHint => '招待コードを WeChat の友達に送信し、imboy で参加';
	@override String get faceToFace => '対面で同僚を招待';
	@override String get faceToFaceHint => 'QR コードのスキャンまたは招待コードの入力で参加';
	@override String get fromWechatGroup => 'WeChat グループから追加';
	@override String get fromWechatGroupHint => '招待コードを WeChat グループに送信して同僚を招待';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '【${orgName}】から imboy への招待\n招待コード：${code}（7 日間有効）\nこちらから参加：${inviteUrl}\nimboy アプリを開き、「連絡先 → 企業に参加」でコードを入力してください';
	@override String get shareToWechat => 'WeChat に招待を共有';
	@override String get copyInviteCode => '招待コードをコピー';
	@override String get codeValidityHint => '招待コードは 7 日間有効。再生成すると旧コードは直ちに無効になります';
	@override String get possibleLoadFailed => '可能な同僚の読み込みに失敗しました。再試行してください';
	@override String get revokeFailed => '取り消しに失敗しました。しばらくしてから再試行してください';
	@override String get guideCodeMissing => '有効な招待コードがまだありません。先に企業管理者に生成を依頼してください';
	@override String get possibleEmptyCta => '同僚を招待';
	@override String get codeLoadFailed => '招待コードの読み込みに失敗しました。再試行してください';
	@override String get codeMissingHint => '有効な招待コードがまだありません。生成して共有してください';
	@override String get generateCode => '招待コードを生成';
	@override String get generateForbidden => '招待コードを生成できるのは企業管理者のみです';
	@override String get possibleEmpty => '参加待ちの同僚はいません';
	@override String get possibleEmptyHint => '同僚を招待しましょう';
	@override String invitedBy({required Object name}) => '${name} が招待';
	@override String invitedAt({required Object time}) => '${time} に招待';
	@override String get revoke => '取り消す';
	@override String get revokeTitle => '招待を取り消す';
	@override String revokeBody({required Object name}) => '「${name}」への招待を取り消しますか？';
	@override String get revoked => '招待を取り消しました';
	@override String get groupStep1 => '招待コードを WeChat グループに共有';
	@override String get groupStep2 => '同僚がコードをコピーして imboy アプリを開く';
	@override String get groupStep3 => '「連絡先 → 企業に参加」でコードを入力して参加';
	@override String codeLabelWith({required Object code}) => '招待コード：${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$ja_JP extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => '企業QRコード';
	@override String get title => 'メンバーを招待';
	@override String get entryHint => 'QR コードまたは招待コードを見せるだけで、相手は読み取り / 入力で参加できます';
	@override String get scanHint => '相手が imboy のスキャナーでこのコードを読み取ると企業に参加します';
	@override String get codeLabel => '企業招待コード';
	@override String expiresWith({required Object date}) => '有効期限：${date}';
	@override String get generate => '招待コードを生成';
	@override String get generateFirst => '有効な招待コードがありません。生成後 7 日間有効で、相手は読み取りまたは入力で参加できます。';
	@override String get regenerate => '再生成';
	@override String get regenerateTitle => '招待コードを再生成しますか？';
	@override String get regenerateBody => '現在のコードは直ちに無効になり、共有済みの QR コードとコードは使えなくなります。';
	@override String get generateFailed => '招待コードの生成に失敗しました。後でもう一度お試しください';
	@override String get loadFailed => '招待コードの読み込みに失敗しました';
	@override String get notAdmin => '招待コードを管理できるのは企業の Owner/Admin のみです';
	@override String get copyCode => 'コードをコピー';
	@override String get copied => '招待コードをコピーしました';
	@override String get inviteDisabledPending => '企業は審査待ちです。審査に合格するとメンバーを招待できます';
}

// Path: organization.directory
class _Translations$organization$directory$ja_JP extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => '直属メンバー';
	@override String get structureSection => '組織構成';
	@override String get title => 'ディレクトリ';
	@override String get deptSection => '部門';
	@override String get allMembersSection => 'すべてのメンバー';
	@override String get membersRestricted => 'メンバー一覧の全文は企業管理者のみ閲覧できます。部門を展開するとそのメンバーを確認できます。';
	@override String get imProfileEntry => 'IM プロフィールを表示';
	@override String get myDepartmentsSection => '自分の部門';
	@override String get membersSection => 'メンバー';
	@override String memberCountWith({required Object count}) => '${count} 人';
	@override String get searchHint => '部門またはメンバーを検索';
	@override String get emptyDepartments => 'サブ部門はありません';
	@override String get emptyMembers => 'メンバーがいません';
	@override String get emptySearch => '該当なし';
	@override String get switchVerifyFailed => '対象の企業は利用できないか、すでにメンバーではありません';
	@override String get switchShellFailed => '新しい企業のワークスペース読み込みに失敗しました';
	@override String get inviteColleaguesRow => '同僚を招待...';
	@override String memberTotal({required Object count}) => '合計${count}人';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$ja_JP extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => '企業での役割';
	@override String get roleRestricted => '企業管理者のみ閲覧できます';
	@override String get accountLabel => 'ログインアカウント';
	@override String get joinedLabel => '参加日時';
	@override String get workspacesTitle => '権限のあるワークスペース';
	@override String get workspacesEmpty => 'このメンバーはこの企業内にワークスペースがありません';
	@override String get workspacesFailed => '権限のあるワークスペースの読み込みに失敗しました';
}

// Path: organization.manage
class _Translations$organization$manage$ja_JP extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => 'ワークスペースの名前変更';
	@override String renameWorkspaceTitle({required Object name}) => '「${name}」の名前を変更';
	@override String get wsMembersEntry => 'メンバー管理';
	@override String get renameGroup => '名前を変更';
	@override String renameGroupTitle({required Object name}) => '「${name}」の名前を変更';
	@override String get groupGovernance => 'メンバーと役割';
	@override String get renameChannel => '名前を変更';
	@override String get channelAdmins => '管理者';
	@override String get channelSubscribersEntry => '購読者';
	@override String get entry => '企業管理';
	@override String get entryRestricted => '企業管理（管理者のみ）';
	@override String get title => '企業管理';
	@override String get orgNotFound => '企業が存在しないか、表示権限がありません';
	@override String roleLine({required Object role}) => '自分の役割：${role}';
	@override String get readOnlyHint => '企業情報は閲覧のみ。管理操作はオーナー／管理者のみ可能です';
	@override String get workspaceOwnerHint => 'ここにはあなたが所有するワークスペースのみ表示されます。企業レベルの操作（ワークスペース作成・既定設定）は企業のオーナーまたは管理者が必要です。';
	@override String get forbiddenTitle => '管理権限がありません';
	@override String get forbiddenBody => '企業管理はオーナーと管理者のみが利用できます。必要なら管理者に役割の変更を依頼してください。';
	@override String get workspaceSection => 'ワークスペース';
	@override String get createWorkspace => 'ワークスペースを作成';
	@override String get workspaceNameHint => 'ワークスペース名';
	@override String get workspaceEmpty => 'ワークスペースがありません';
	@override String get workspaceEmptyHint => 'この企業であなたが参加しているワークスペースはまだありません。右上から作成できます。';
	@override String get workspaceScopeNote => 'ここにはあなたが参加済みのワークスペースのみ表示されます。同じ企業内でも未参加のものは表示されません。';
	@override String get defaultBadge => '既定のワークスペース';
	@override String get notDefaultBadge => '既定ではない';
	@override String get archivedBadge => 'アーカイブ済み';
	@override String get ownerBadge => '自分がオーナー';
	@override String get memberBadge => '自分はメンバー';
	@override String get setDefault => '既定のワークスペースに設定';
	@override String get archiveWorkspace => 'ワークスペースをアーカイブ';
	@override String archiveWorkspaceTitle({required Object name}) => '「${name}」をアーカイブしますか？';
	@override String get archiveWorkspaceBody => 'アーカイブするとワークスペースは閲覧のみとなり、配下のグループとチャンネルも書き込みを停止します。企業の既定ワークスペースの場合は、先に代替を指定してください。アーカイブは元に戻せます。';
	@override String get restoreWorkspace => 'ワークスペースを復元';
	@override String get resourceSection => 'グループとチャンネル';
	@override String get resourceNeedsWorkspace => 'グループとチャンネルを管理するには、先にワークスペースが必要です。';
	@override String resourceLoadFailed({required Object err}) => '読み込みに失敗しました：${err}';
	@override String get retry => '再試行';
	@override String get groupSection => '企業グループ';
	@override String get createGroup => 'グループを作成';
	@override String get creationRecoveryUnavailable => '作成結果が不明です。後でもう一度お試しください';
	@override String groupCreatedRenamePending({required Object gid}) => 'グループを作成しました（ID：${gid}）。名前は保存されていません';
	@override String get groupNameHint => 'グループ名';
	@override String get groupEmpty => '企業グループがありません';
	@override String groupMembers({required Object count}) => 'メンバー ${count}';
	@override String get dissolveGroup => 'グループを解散';
	@override String dissolveGroupTitle({required Object name}) => '「${name}」を解散しますか？';
	@override String get dissolveGroupBody => '解散は元に戻せません。メンバー関係は終了しますが、履歴メッセージと監査記録は保持されます。';
	@override String get channelSection => '企業チャンネル';
	@override String get createChannel => 'チャンネルを作成';
	@override String get channelNameHint => 'チャンネル名';
	@override String get channelPolicyNote => '企業チャンネルは常に「無料＋非公開」です。公開検索には出ず、メンバーはワークスペース経由で購読します。';
	@override String get channelEmpty => '企業チャンネルがありません';
	@override String channelSubscribers({required Object count}) => '購読 ${count}';
	@override String get createChannelFailed => 'チャンネルの作成に失敗しました';
	@override String get archiveChannel => 'チャンネルをアーカイブ';
	@override String archiveChannelTitle({required Object name}) => '「${name}」をアーカイブしますか？';
	@override String get archiveChannelBody => 'アーカイブするとチャンネルは公開面から外れ、メンバーにも表示されません。アーカイブは元に戻せます。';
	@override String get restoreChannel => '復元';
	@override String get archivedChannelSection => 'アーカイブ済みチャンネル';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$ja_JP extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => 'アドレス帳を開く';
	@override String get loadFailed => '企業情報の取得に失敗しました';
}

// Path: organization.hub
class _Translations$organization$hub$ja_JP extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get sectionResources => '企業リソース';
	@override String get sectionAdmin => '管理者エリア';
	@override String get zoneMembers => 'メンバー';
	@override String get zoneMembersDesc => '企業アドレス帳 · 部門別に閲覧';
	@override String get zoneDepartments => '部門';
	@override String get zoneDepartmentsDesc => '部門ディレクトリと階層';
	@override String get zoneGroups => 'グループ';
	@override String get zoneGroupsDesc => '企業グループ · 企業管理から閲覧';
	@override String get zoneChannels => 'チャンネル';
	@override String get zoneChannelsDesc => '企業チャンネル · 企業管理から閲覧';
	@override String get zoneTools => 'ツール';
	@override String get zoneToolsDesc => 'ワークスペース · プロジェクトとコラボレーション';
	@override String get zoneOrgTools => '企業コラボツール';
	@override String get zoneOrgToolsDesc => 'この企業で承認されたワークスペースのプロジェクトとタスク';
	@override String get adminMembers => 'メンバー管理';
	@override String get adminMembersDesc => 'ロール調整 · メンバー削除';
	@override String get adminInvitations => '招待管理';
	@override String get adminInvitationsDesc => '招待作成と取り消し';
	@override String get adminManage => '企業管理';
	@override String get adminManageDesc => 'ワークスペース · グループ · チャンネル管理';
	@override String get adminCsGovernance => 'サポートガバナンス';
	@override String get adminCsGovernanceDesc => 'エージェント枠 · エージェントの停止/有効化';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$ja_JP extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => 'ワークスペースメンバー · ${ws}';
	@override String get invite => 'メンバーを招待';
	@override String get inviteHint => '既存ウィザードで連絡先を選んで招待（ワークスペース所有者のみ）';
	@override String get readOnlyHint => '読み取り専用。書き込み操作はワークスペース所有者のみ可能です。';
	@override String memberCount({required Object count}) => 'メンバー ${count} 名';
	@override String get notFound => 'ワークスペースが存在しないか閲覧権限がありません';
	@override String get roleOwner => '所有者';
	@override String get roleMember => 'メンバー';
	@override String get roleGuest => 'ゲスト';
	@override String get changeRole => '役割を変更';
	@override String get setRoleMember => 'メンバーに設定';
	@override String get setRoleGuest => 'ゲストに設定';
	@override String get transferOwner => '所有者を譲渡';
	@override String transferOwnerTitle({required Object name}) => '「${name}」の所有者を譲渡しますか？';
	@override String get transferOwnerBody => '譲渡後あなたは所有者でなくなり、管理権限は相手に移ります。新しい所有者は再び譲り戻せます。';
	@override String get removeMember => 'メンバーを削除';
	@override String removeTitle({required Object name}) => '「${name}」を削除しますか？';
	@override String get removeBody => 'メンバーはこのワークスペースから外れます。プロジェクト所有者や未完了タスクが残る場合、サーバーが拒否し競合を一覧表示します。';
	@override String get archivedReadOnly => 'ワークスペースはアーカイブ済み。管理操作はサーバーにより無効化されています。';
}

// Path: organization.tools
class _Translations$organization$tools$ja_JP extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get title => '企業ツール';
	@override String titleWithOrg({required Object name}) => '${name} · 企業ツール';
	@override String get scopeNote => 'この企業で参加済みのワークスペースとそのプロジェクトのみ表示。タスクやマイルストーンはプロジェクト詳細にあります。';
	@override String get archivedNote => '企業はアーカイブ済み。ツール領域は読み取り専用です。';
	@override String get workspaceEmpty => '参加済みワークスペースなし';
	@override String get workspaceEmptyHint => '同一企業内で未参加のワークスペースはここに表示されません。';
	@override String projectCount({required Object count}) => 'プロジェクト ${count} 件';
	@override String get projectsEmpty => 'プロジェクトはまだありません';
	@override String projectsError({required Object err}) => 'プロジェクトの読み込みに失敗：${err}';
	@override String get moreInWorkspaceShell => 'すべてのワークスペースを表示';
	@override String get moreInWorkspaceShellHint => 'グローバルなワークスペース切替を開く（企業横断）。';
}

// Path: organization.chart
class _Translations$organization$chart$ja_JP extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => '拡大';
	@override String get zoomOut => '縮小';
	@override String get fit => 'ウィンドウに合わせる';
	@override String get expand => '下位部門を展開';
	@override String get collapse => '下位部門を折りたたむ';
	@override String get gestureHint => 'ドラッグで移動 · ピンチで拡大縮小';
	@override String directMembers({required Object count}) => '直属 ${count} 人';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$ja_JP extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$ja_JP._(TranslationsJaJp root) : this._root = root, super.internal(root);

	final TranslationsJaJp _root; // ignore: unused_field

	// Translations
	@override String get switchSpace => 'スペースを切り替え';
	@override String get personalSpace => '個人スペース';
	@override String get enterpriseSpaces => '企業スペース';
	@override String get currentSpace => '現在のスペース';
	@override String get enterpriseInfo => '企業情報';
	@override String get collaborationSpace => 'コラボレーションスペース';
	@override String get groupContent => 'グループコンテンツ';
	@override String get groupCollaboration => 'グループコラボレーション';
	@override String get defaultWorkspace => 'デフォルトのワークスペース';
	@override String get defaultAvailable => '設定済み';
	@override String get defaultUnknown => '一時的に取得できません';
	@override String get defaultHint => '該当するワークスペースに参加すると入れます。デフォルト設定ではアクセス権は自動付与されません。';
	@override String get accountCheck => 'アカウント削除前の確認';
	@override String workspaceContext({required Object name}) => 'ワークスペース：${name}';
	@override String get noIntro => '紹介文はまだありません';
	@override String get cleanupRecordLabel => '記録';
	@override String get cleanupResourcesTruncated => '最初の20件のみ表示しています。対応後に更新して残りを確認してください。';
	@override String get openPersonalTalkRecords => '個人の対面チャット記録を表示';
	@override String get talkRecordCleanupPendingBody => '記録は削除済みですが、ファイルのクリーンアップは未完了です。実際の進行状況を確認できます。保持ルールや処理の保護を手動でスキップすることはできません。';
	@override String get talkRecordCleanupPendingTitle => '録音ファイルをクリーンアップ中';
	@override String get talkRecordOrganizationOwnerPendingBody => '先に企業の対面チャット記録の管理責任を移管してください。移管しても過去の身元参照は自動的には解除されません。';
	@override String get talkRecordOrganizationOwnerPendingTitle => '企業の対面チャット記録は未移管です';
	@override String get talkRecordPersonalPendingBody => '先に個人の対面チャット記録を処理してから、アカウント削除条件を再確認してください。';
	@override String get talkRecordPersonalPendingTitle => '個人の対面チャット記録の対応が必要';
	@override String get talkRecordRetainedIdentityPendingBody => '過去の記録がこの身元を参照しているため、現時点ではアカウント削除を完了できません。記録を移管してもこれらの参照が解除されるとは限りません。';
	@override String get talkRecordRetainedIdentityPendingTitle => '過去の身元参照の確認が必要';
	@override String get unknownBlockerTitle => '他に対応が必要な項目があります';
	@override String get viewTalkRecordCleanup => 'クリーンアップの進行状況を表示';
}

/// The flat map containing all translations for locale <ja-JP>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJaJp {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => 'アカウント',
			'account.accountSecurity' => 'アカウントのセキュリティ',
			'account.avatar' => 'プロフィール写真',
			'account.accountSecurityEnhance' => 'アカウントのセキュリティを強化',
			'account.bindMobile' => '携帯電話番号を登録',
			'account.bindMobileFor' => 'ログイン、パスワード回復、重要通知の受信に使用します',
			'account.linkEmail' => 'メールアドレスを関連付け',
			'account.linkEmailFor' => 'ログイン、本人確認、請求書の受信に使用します',
			'account.codeSentToEmail' => '認証コードをメールに送信しました',
			'account.codeSentToMobile' => '認証コードを携帯電話に送信しました',
			'account.currentDevice' => '現在のデバイス',
			'account.deviceAvailableSpace' => 'デバイスの空き容量',
			'account.deviceList' => 'デバイスリスト',
			'account.deviceName' => 'デバイス名',
			'account.deviceType' => 'デバイスタイプ',
			'account.deviceUsedSpace' => 'デバイスの使用容量',
			'account.email' => 'メールアドレス',
			'account.forgotPassword' => 'パスワードをお忘れですか？',
			'account.gender' => '性別',
			'account.groupQrcode' => 'グループQRコード',
			'account.hintLoginAccount' => 'アカウント/メールアドレス',
			'account.logOut' => 'ログアウト',
			'account.areYouSureLogOut' => 'ログアウトしてもよろしいですか？',
			'account.login' => 'ログイン',
			'account.loginDeviceManagement' => 'ログインデバイス管理',
			'account.loginEmail' => 'ログインメールアドレス',
			'account.logoutAccount' => 'アカウントを削除',
			'account.mobile' => '携帯電話',
			'account.mobileQuickLogin' => 'ワンタップログイン',
			'account.myAccount' => 'マイアカウント',
			'account.myQrcode' => 'マイQRコード',
			'account.newPassword' => '新しいパスワード',
			'account.newlyRegisteredPeople' => '新規登録ユーザー',
			'account.nickname' => 'ニックネーム',
			'account.nicknameHint' => 'ニックネームを入力してください',
			'account.password' => 'パスワード',
			'account.recoverPassword' => 'パスワードを再設定',
			'account.birthday' => '誕生日',
			'account.region' => '地域',
			'account.retypePassword' => 'パスワードを再入力',
			'account.scanQrCode' => 'QRコードをスキャン',
			'account.setNickname' => 'ニックネームを設定',
			'account.signature' => 'ステータスメッセージ',
			'account.signup' => '登録',
			'account.sourceQrcode' => 'スキャンして追加',
			'account.changeEmail' => 'メールアドレスを変更',
			'account.bindEmail' => 'メールアドレスを登録',
			'account.currentEmail' => '現在のメールアドレス',
			'account.setPassword' => 'パスワードを設定',
			'account.setLoginPassword' => 'ログインパスワードを設定',
			'account.enhanceAccountSecurity' => 'アカウントのセキュリティを強化',
			'account.passwordLengthRequirement' => 'パスワードの長さは4〜32文字',
			'account.passwordMinLength' => ({required Object min}) => 'パスワードは最低${min}文字である必要があります',
			'account.pleaseEnterPassword' => 'パスワードを入力してください',
			'account.changeMobile' => '携帯電話番号を変更',
			'account.currentMobile' => '現在の携帯電話番号',
			'account.newMobile' => '新しい携帯電話番号',
			'account.enterMobileHint' => '携帯電話番号を入力してください',
			'account.privacyLogoutAccount' => 'アカウントを削除',
			'account.wallet' => 'ウォレット',
			'account.changeLoginPassword' => 'ログインパスワードを変更',
			'account.otherDevice' => '他のデバイス',
			'account.loginPassword' => 'ログインパスワード',
			'account.loginPasswordDesc' => 'IMBoyアカウントのログインに使用されます',
			'account.oldPassword' => '古いパスワード',
			'account.enterOldPassword' => '古いパスワードを入力してください',
			'account.enterNewPassword' => '新しいパスワードを入力してください',
			'account.enterNewPasswordAgain' => '新しいパスワードを再度入力してください',
			'account.myQRCode' => 'マイQRコード',
			'account.profile' => 'プロフィール',
			'account.setGender' => '性別を設定',
			'account.setBirthday' => '誕生日を設定',
			'account.nicknameRules' => '• ニックネームの長さ：2〜24文字 • 空白または絵文字のみにすることはできません • 敏感な単語を含めることはできません • 変更はすべてのチャットに反映されます',
			'account.refreshDeviceKey' => 'デバイスキーを更新',
			'account.refreshDeviceKeyHint' => 'メッセージを復号できない場合は、このボタンでキーを更新してください',
			'account.refreshingDeviceKey' => 'デバイスキーを更新中...',
			'account.deviceKeyRefreshed' => 'デバイスキーを更新しました',
			'account.rechargeTitle' => 'チャージ',
			'account.rechargeAmountHint' => 'チャージ金額を入力（元）。0.01元〜10000元',
			'account.rechargeAmountExample' => '例：100',
			'account.e2eeDeviceIdLabel' => 'デバイス ID',
			'account.webQRLoginTitle' => 'QRコードでログイン',
			'account.webQRLoginHint' => 'ImBoyスマートフォン版でQRコードをスキャン',
			'account.webSwitchToPassword' => 'アカウントとパスワードでログイン',
			'account.webPasswordLoginTitle' => 'アカウントログイン',
			'account.webAccountHint' => 'アカウント/電話番号/メールアドレスを入力',
			'account.webPasswordHint' => 'パスワードを入力',
			'account.pleaseRelogin' => '再度ログインしてください',
			'account.otherLoginMethods' => 'その他のログイン方法',
			'account.alipaySim.alipaySuccess' => '支払いが完了しました',
			'account.alipaySim.balanceSource' => 'アカウント残高',
			'account.alipaySim.confirmPay' => '支払いを確認',
			'account.alipaySim.energy' => '支払いが成功するとグリーンエネルギー5gを獲得できます',
			'account.alipaySim.enterPassword' => '支払いパスワードを入力してください',
			'account.alipaySim.huabei' => 'フーベイ分割払い',
			'account.alipaySim.paymentAmount' => '金額：',
			'account.alipaySim.selectMethod' => '支払い方法を選択',
			'account.alipaySim.storeName' => '情報テクノロジー旗艦店',
			'account.payCancelled' => '支払いをキャンセルしました',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodComingSoon' => 'この支払い方法は近日対応予定です。お楽しみに',
			'account.payMethodMock' => 'テスト支払い（開発環境）',
			'account.payMethodTitle' => '支払い方法を選択',
			'account.payMethodWallet' => 'ウォレット残高',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.logoutCancelRequest' => 'アカウント削除申請を取り消す',
			'account.logoutCancelledNote' => 'アカウント削除申請を取り消しました',
			'account.logoutPendingBanner' => ({required Object date}) => 'アカウント削除の申請を受け付けました。完了予定：${date}',
			'account.logoutPendingHeader' => 'アカウント削除申請の状態',
			'account.logoutRetainedHeader' => 'データ保持について',
			'account.logoutRetainedNote' => '削除完了後：監査ログと財務記録は法令に基づき保持され、匿名化されます。あなたが所有するグループ/ワークスペース/チャンネルは、後継メンバーへ優先的に移管されます',
			'account.bindAlipay' => 'Alipayを連携',
			'account.unbindAlipay' => '連携解除',
			'account.confirmUnbindAlipay' => '連携解除の確認',
			'account.loginHistoryTitle' => 'ログイン履歴',
			'account.loginHistorySelected' => ({required Object account}) => '選択中のアカウント：${account}',
			'account.loginHistoryChooseToClear' => 'データを消去するアカウントを選択してください',
			'account.loginHistoryClear' => '選択したアカウントの端末データを消去',
			'account.loginHistoryClearTitle' => 'このアカウントの端末データを消去しますか？',
			'account.loginHistoryClearConfirm' => '消去を確認',
			'account.loginHistoryClearBody' => ({required Object account}) => 'この端末に保存されたアカウント「${account}」のすべてのローカルデータを消去しますか？消去後は再度ログインする必要があります。サーバー上のアカウントとデータは削除されません。',
			'account.loginHistoryClearFailed' => '消去が完了していません',
			'account.loginHistoryIdentityUnavailable' => 'このアカウントに一度ログインし、ログアウトしてから再試行してください。古い履歴ではアカウントを確実に識別できないため、データは消去していません。',
			'account.loginHistoryCleanupBusy' => '現在のアカウントからログアウトし、ログインや消去処理の完了を待ってから再試行してください。',
			'account.loginHistorySharedData' => 'このアカウントは別のログイン環境と端末データを共有しているため、個別に消去できません。',
			'account.loginHistoryOwnershipUnavailable' => 'この端末には、どのアカウントに属するか確認できない旧バージョンの共有データがあります。データは消去されていません。他のアカウントに影響しないよう、古いデータを処理してから再試行してください。',
			'account.switchAccount' => 'アカウントを切り替える',
			'agent.plazaTitle' => 'AI アシスタント広場',
			'agent.transparencyBanner' => 'ここにいるのはすべて AI アシスタントで、身元は明確に表示されます。暗号化チャットには本物の人間しかいません。',
			'agent.searchHint' => 'アシスタントを検索',
			'agent.emptyTitle' => 'AI アシスタントはまだありません。後でまた確認してください。',
			'agent.searchEmpty' => '一致するアシスタントがありません',
			'agent.sendMessage' => 'メッセージ',
			'agent.badgeAi' => 'AI',
			'agent.badgeOfficial' => '公式',
			'agent.badgeAiA11y' => 'AI アシスタント',
			'agent.badgeOfficialA11y' => '公式アカウント',
			'agent.legacyBotGoPlaza' => 'AI アシスタント広場へ',
			'agent.legacyBotMigrated' => 'このボットの入口はアップグレードされました。AI アシスタント広場でアシスタントと会話してください',
			'agentTask.title' => 'AIタスク',
			'agentTask.working' => '実行中',
			'agentTask.submitted' => '提出済み',
			'agentTask.progress' => '進行中',
			'agentTask.completed' => '完了',
			'agentTask.failed' => '実行に失敗しました',
			'agentTask.cancelled' => 'キャンセル済み',
			'agentTask.awaitingApproval' => '承認待ち',
			'agentTask.approve' => '承認',
			'agentTask.reject' => '拒否',
			'appeal.title' => '処分と異議申立て',
			'appeal.actionsSection' => '自分への処分',
			'appeal.actionsEmpty' => '処分記録はありません',
			'appeal.appealsSection' => '自分の申立て',
			'appeal.appealsEmpty' => '申立てはありません',
			'appeal.dialogTitle' => '異議を申し立てる',
			'appeal.reasonPlaceholder' => '理由を記入してください（必須）',
			'appeal.submit' => '申立てを送信',
			'appeal.submitFailed' => '送信に失敗しました',
			'appeal.appealedTag' => '申立て済み',
			'appeal.appealableTag' => '申立て可能',
			'appeal.actionWarning' => '警告',
			'appeal.actionGroupMute' => 'グループミュート',
			'appeal.actionGroupKick' => 'グループから削除',
			'appeal.actionReject' => 'コンテンツ却下',
			'appeal.actionAccountRestrict' => 'アカウント制限',
			'appeal.actionContentRemoval' => 'コンテンツ削除',
			'appeal.statusPending' => '審査中',
			'appeal.statusAccepted' => '取り消し',
			'appeal.statusRejected' => '維持',
			'appeal.allClearTitle' => '問題なし',
			'appeal.allClearSubtitle' => 'あなたに対する処分はなく、申し立ての必要もありません。',
			'attachmentManager.allChannels' => 'すべてのチャンネル',
			'attachmentManager.allGroups' => 'すべてのグループ',
			'attachmentManager.allPeople' => 'すべてのアップロード者',
			'attachmentManager.cacheAction' => '一時キャッシュをクリア',
			'attachmentManager.cacheConfirmBody' => '一時ダウンロードとプレビューのキャッシュをクリアします。チャット履歴、暗号鍵、企業クラウドの添付ファイルは削除されません。一部のコンテンツは再表示時に再ダウンロードが必要です。',
			'attachmentManager.cacheConfirmTitle' => '一時キャッシュをクリアしますか？',
			'attachmentManager.cacheFailed' => 'キャッシュのクリアに失敗しました。しばらくしてからもう一度お試しください',
			'attachmentManager.centerHint' => 'このワークスペース内で閲覧権限のあるグループ・チャンネル・対面チャットの添付ファイルを検索します。',
			'attachmentManager.clearFilters' => 'フィルターをクリア',
			'attachmentManager.clearFiltersAction' => 'フィルターをクリア',
			'attachmentManager.dateRange' => '期間',
			'attachmentManager.emptyHint' => 'キーワードやフィルター条件を変えてみてください',
			'attachmentManager.emptyLocal' => 'この端末で閲覧できる添付ファイルはありません',
			'attachmentManager.emptySearch' => '一致する添付ファイルが見つかりません',
			'attachmentManager.enterpriseBoundary' => '「企業保持」のマークが付いた添付ファイルは企業クラウドに保持され、端末キャッシュやチャット履歴のクリアでは削除されません。閲覧権限は元のグループ・チャンネル・対面チャット記録の権限に従います。',
			'attachmentManager.enterpriseHint' => '現在のワークスペース内のグループを選択してクラウドファイルを表示します。',
			'attachmentManager.enterpriseRetained' => '企業保持',
			'attachmentManager.enterpriseTitle' => '企業の添付ファイル',
			'attachmentManager.enterpriseUnmanaged' => '保持対象外',
			'attachmentManager.governanceAction' => '添付ファイルガバナンス',
			'attachmentManager.governanceExtendAction' => '保持期間を延長',
			'attachmentManager.governanceExtendUntil' => '保持期間を延長する期限',
			'attachmentManager.governanceHoldAction' => 'リーガルホールドを設定',
			'attachmentManager.governanceHoldReason' => 'ホールド理由（最大200文字）',
			'attachmentManager.governancePhysicalPending' => 'クリーンアップを承認してもファイルが削除済みとは限りません。実際の進行状況はクリーンアップ状態で確認してください。',
			'attachmentManager.governancePurgeAction' => 'クリーンアップを承認',
			'attachmentManager.governancePurgeApproved' => 'クリーンアップを承認しました',
			'attachmentManager.governancePurgeConfirm' => 'この添付ファイルのクリーンアップを承認しますか？承認後はガバナンス状態を元に戻せません。クリーンアップには、すべての参照・アップロード・処理の保護条件を満たす必要があります。',
			'attachmentManager.governanceRefreshConflict' => '記録のバージョンが変化しました。更新して確認してから再送信してください。',
			'attachmentManager.governanceReleaseHoldAction' => 'リーガルホールドを解除',
			'attachmentManager.groupSource' => 'グループの添付ファイル',
			'attachmentManager.loadFailed' => '添付ファイルの読み込みに失敗しました。再試行してください',
			'attachmentManager.loadMore' => 'さらに読み込む',
			'attachmentManager.localOnly' => '端末内メッセージインデックス',
			'attachmentManager.moreFailed' => 'さらに読み込めませんでした。しばらくしてからもう一度お試しください。',
			'attachmentManager.openSource' => '元のメッセージを表示',
			'attachmentManager.organizationCenterHint' => 'この企業内で閲覧権限のある添付ファイルを検索します。ワークスペース未分類の対面チャット記録も含まれます。',
			'attachmentManager.personSearch' => 'アップロード者の氏名・アカウント・番号',
			'attachmentManager.personalBoundary' => '端末で見える=クラウドバックアップではありません。キャッシュクリアではメッセージインデックスを保持。チャット履歴を削除すると自動復元されません。暗号化コンテンツには利用可能な鍵が必要です。',
			'attachmentManager.personalHint' => '端末内のチャット履歴から添付ファイルを検索します。ファイルをタップすると元のメッセージに戻ります。',
			'attachmentManager.personalTitle' => '端末内の添付ファイル',
			'attachmentManager.resultCount' => ({required Object count}) => '合計 ${count} 件の添付ファイル',
			'attachmentManager.retryAction' => '再試行',
			'attachmentManager.searchGroupsHint' => 'グループを検索',
			'attachmentManager.searchHint' => '添付ファイル名を検索',
			'attachmentManager.selectChannelTitle' => 'チャンネルを選択',
			'attachmentManager.selectGroupTitle' => 'グループを選択',
			'attachmentManager.sourceAll' => 'すべてのソース',
			'attachmentManager.sourceChannels' => 'チャンネル',
			'attachmentManager.sourceGroups' => 'グループ',
			'attachmentManager.sourceTalkRecords' => '対面チャット記録',
			'attachmentManager.storageHint' => 'ここでは端末の使用容量を管理します。添付ファイルの検索と表示は「端末内の添付ファイル」をご利用ください。',
			'attachmentManager.talkRecordSourceHint' => '対面チャット記録を表示。再生と書き出しは記録の権限に従います。',
			'attachmentManager.title' => '添付ファイル',
			'attachmentManager.unavailableSource' => '元の会話が存在しないため、添付ファイルを安全に開けません',
			'billing.title' => 'プラン登録',
			'billing.planPeriodMonthly' => '月額',
			'billing.planPeriodYearly' => '年額',
			'billing.subscribe' => '今すぐ登録',
			'billing.currentPlan' => '現在のプラン',
			'billing.noPlans' => '販売中のプランはまだありません。お楽しみに',
			'billing.loadFailed' => '読み込みに失敗しました。下に引いて再試行してください',
			'billing.retry' => '再試行',
			'billing.paySuccess' => '登録しました',
			'billing.payFailed' => '支払いに失敗しました',
			'billing.payCancelled' => '支払いをキャンセルしました',
			'billing.payMethodTitle' => '支払い方法を選択',
			'billing.payMethodMock' => 'テスト決済（開発環境）',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => 'この支払い方法は近日対応予定です',
			'billing.quotaUnlimited' => '無制限',
			'channel.composeLeaveImagesLost' => '選択した画像は保存されません。移動しますか？',
			'channel.title' => 'チャンネル',
			'channel.loading' => '読み込み中...',
			'channel.subscribed' => '購読済み',
			'channel.managed' => '運営中',
			'channel.writeArticle' => '投稿を書く',
			'channel.discover' => 'チャンネルを探す',
			'channel.create' => 'チャンネル作成',
			'channel.creationRecoveryUnavailable' => '作成結果は不明です。後でもう一度お試しください',
			'channel.searchHint' => 'チャンネル名またはIDを検索',
			'channel.noResults' => 'チャンネルが見つかりません',
			'channel.noRecommendedChannels' => 'おすすめチャンネルはありません また後でチェックしてください',
			'channel.noSubscribedChannels' => '購読中のチャンネルはありません もっとチャンネルを見つけましょう',
			'channel.noManagedChannels' => '管理中のチャンネルはありません チャンネルを作成して始めましょう',
			'channel.subscribers' => '購読者',
			'channel.subscribe' => '購読',
			'channel.subscribeSuccess' => '購読しました',
			'channel.subscribeFailed' => '購読に失敗しました',
			'channel.unsubscribe' => '購読解除',
			'channel.unsubscribeConfirm' => '購読解除',
			'channel.unsubscribeConfirmDesc' => 'このチャンネルの購読を解除しますか？解除するとメッセージを受け取れなくなります。',
			'channel.share' => '共有',
			'channel.shareNotImplemented' => '共有機能は近日公開',
			'channel.nameLabel' => 'チャンネル名',
			'channel.nameHint' => 'チャンネル名を入力',
			'channel.nameRequired' => 'チャンネル名は必須です',
			'channel.nameTooLong' => 'チャンネル名は50文字以内で入力してください',
			'channel.descriptionLabel' => '説明',
			'channel.descriptionHint' => 'チャンネルの説明（任意）',
			'channel.customIdLabel' => 'カスタムID（任意）',
			'channel.customIdHint' => '例：my_channel',
			'channel.customIdHelper' => 'IDでチャンネルを検索できるようになります',
			'channel.customIdInvalid' => '英数字とアンダースコアのみ使用可能',
			'channel.customIdLength' => '4〜30文字で入力してください',
			'channel.typePublic' => '公開',
			'channel.typePrivate' => '非公開',
			'channel.typePublicDesc' => '誰でもチャンネルを見つけて購読できます',
			'channel.typePrivateDesc' => '招待リンク経由でのみアクセス可能',
			'channel.createTips' => '作成後、すべての購読者にメッセージを配信できます。チャンネルメッセージは管理者のみが配信可能です。',
			'channel.today' => '今日',
			'channel.yesterday' => '昨日',
			'channel.daysAgo' => '日前',
			'channel.messages' => 'メッセージ',
			'channel.views' => '閲覧',
			'channel.editChannel' => 'チャンネルを編集',
			'channel.editChannelNotImplemented' => 'チャンネル編集機能は近日公開',
			'channel.manageAdmins' => '管理者を管理',
			'channel.manageAdminsNotImplemented' => '管理者管理機能は近日公開',
			'channel.manageSubscribers' => '購読者を管理',
			'channel.manageSubscribersNotImplemented' => '購読者管理機能は近日公開',
			'channel.deleteChannel' => 'チャンネルを削除',
			'channel.deleteChannelConfirm' => 'このチャンネルを削除してもよろしいですか？この操作は取り消せません。',
			'channel.deleteChannelNotImplemented' => 'チャンネル削除機能は近日公開',
			'channel.channelDeleted' => 'チャンネルを削除しました',
			'channel.deleteChannelFailed' => 'チャンネルの削除に失敗しました',
			'channel.writeMessage' => 'メッセージを書く...',
			'channel.publishFailed' => '公開に失敗しました',
			'channel.pinMessage' => 'メッセージをピン留め',
			'channel.unpinMessage' => 'ピン留めを解除',
			'channel.pinMessageNotImplemented' => 'ピン留め機能は近日公開',
			'channel.unpinMessageNotImplemented' => 'ピン留め解除機能は近日公開',
			'channel.messagePinned' => 'メッセージをピン留めしました',
			'channel.messageUnpinned' => 'ピン留めを解除しました',
			'channel.deleteMessage' => 'メッセージを削除',
			'channel.deleteMessageConfirm' => 'このメッセージを削除してもよろしいですか？',
			'channel.messageDeleted' => 'メッセージを削除しました',
			'channel.addAdmin' => '管理者を追加',
			'channel.addAdminSuccess' => '管理者を追加しました',
			'channel.addAdminFailed' => '管理者の追加に失敗しました',
			'channel.removeAdmin' => '管理者を削除',
			'channel.removeAdminConfirm' => 'この管理者を削除してもよろしいですか？',
			'channel.removeAdminSuccess' => '管理者を削除しました',
			'channel.removeAdminFailed' => '管理者の削除に失敗しました',
			'channel.changeRole' => '役割を変更',
			'channel.updateRoleSuccess' => '役割を更新しました',
			'channel.updateRoleFailed' => '役割の更新に失敗しました',
			'channel.selectFromContacts' => '連絡先から選択',
			'channel.searchContactsHint' => 'ニックネームまたはアカウントを検索',
			'channel.noContactsToAdd' => 'すべての友達がすでに管理者です',
			'channel.selectRole' => 'ロールを選択',
			'channel.noAdmins' => '管理者がいません',
			'channel.roleCreator' => '作成者',
			'channel.roleAdmin' => '管理者',
			'channel.roleAdminDesc' => 'チャンネルを管理可能',
			'channel.roleEditor' => '編集者',
			'channel.roleEditorDesc' => 'メッセージを投稿可能',
			'channel.searchSubscribers' => '購読者を検索',
			'channel.subscriberSearchHint' => 'ニックネームまたはIDで検索',
			'channel.noSearchResults' => '一致する購読者が見つかりません',
			'channel.noSubscribers' => '購読者がいません',
			'channel.removeSubscriber' => '購読者を削除',
			'channel.removeSubscriberConfirm' => 'この購読者を削除してもよろしいですか？',
			'channel.removeSubscriberSuccess' => '購読者を削除しました',
			'channel.removeSubscriberFailed' => '購読者の削除に失敗しました',
			'channel.subscribedAt' => '購読日',
			'channel.viewProfile' => 'プロフィールを見る',
			'channel.inviteFromContacts' => '友達を招待',
			'channel.inviteSearchHint' => 'ニックネームまたはアカウントを検索',
			'channel.noContactsToInvite' => 'すべての友達は招待済みまたは購読済みです',
			'channel.inviteSuccess' => '招待を送信しました',
			'channel.inviteFailed' => '招待の送信に失敗しました',
			'channel.updateSuccess' => 'チャンネルを更新しました',
			'channel.updateFailed' => 'チャンネルの更新に失敗しました',
			'channel.typeCannotChange' => '作成後は変更できません',
			'channel.stats' => '統計',
			'channel.shareToChat' => '友達に送信',
			'channel.qrcode' => 'チャンネルQRコード',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'QRコードは${days}日間（${date}まで）有効です',
			'channel.defaultName' => '名前のないチャンネル',
			'channel.noMessagesManaged' => 'チャンネルにはまだコンテンツがありません',
			'channel.noMessagesManagedDesc' => 'チャンネルの所有者は、下のボタンから最初のコンテンツを公開できます',
			'channel.noMessagesVisitor' => '購読してチャンネルのコンテンツを見る',
			'channel.noMessagesVisitorDesc' => '購読するとこのチャンネルのコンテンツが表示されます',
			'channel.noMessagesSubscribed' => 'チャンネルにはまだコンテンツがありません',
			'channel.noMessagesSubscribedDesc' => '購読しました！投稿者の新しいコンテンツをお待ちください',
			'channel.continueEditing' => '編集を続ける',
			'channel.publishFirstContent' => '最初のコンテンツを公開',
			'channel.noSubscribersDesc' => 'まだ購読者はいません。友達にチャンネルを共有しましょう',
			'channel.emoji' => '絵文字',
			'channel.justNow' => 'たった今',
			'channel.minutesAgo' => '分前',
			'channel.hoursAgo' => '時間前',
			'channel.weeksAgo' => '週間前',
			'channel.visibilityLabel' => '公開範囲',
			'channel.accessTypeLabel' => '有料設定',
			'channel.accessTypeFree' => '無料',
			'channel.accessTypePaid' => '有料',
			'channel.typePublicPaidDesc' => '誰でもチャンネルを見つけられ、購入後に購読できます',
			'channel.typePrivatePaidDesc' => '招待されたユーザーのみ購入フローに進み、支払い後に購読できます',
			'channel.addImage' => '画像を追加',
			'channel.allCategories' => 'すべて',
			'channel.articleBodyHint' => '何か書いてみましょう…太字、斜体、見出し、リストなどの書式に対応',
			'channel.formatBold' => '太字',
			'channel.formatHeading' => '見出し',
			'channel.formatItalic' => 'イタリック',
			'channel.formatLink' => 'リンク',
			'channel.formatList' => 'リスト',
			'channel.formatQuote' => '引用文',
			'channel.formatStrikethrough' => '取り消し線',
			'channel.linkTextPlaceholder' => 'リンク文字',
			'channel.preview' => 'プレビュー',
			'channel.publish' => '公開',
			'channel.titleOptional' => 'タイトル（任意）',
			'channel.readFull' => '全文を読む',
			'channel.comment' => 'コメント',
			'channel.writeComment' => 'コメントを書く...',
			'channel.noComments' => 'コメントはまだありません',
			'channel.commentFailed' => 'コメントの送信に失敗しました',
			'channel.commentDeleteNoPermission' => 'このコメントを削除する権限がありません',
			'channel.deleteComment' => 'コメントを削除',
			'channel.deleteCommentConfirm' => 'このコメントを削除しますか？',
			'channel.reply' => '返信',
			'channel.replyTo' => '返信先',
			'channel.like' => 'いいね',
			'channel.myOrders' => '注文履歴',
			'channel.noOrders' => '注文記録はありません',
			'channel.cancelOrder' => '注文をキャンセル',
			'channel.cancelOrderConfirmTitle' => '注文キャンセルの確認',
			'channel.cancelOrderConfirmMessage' => 'この未払いの注文をキャンセルしますか？キャンセル後は支払いを続けられません。',
			'channel.cancelOrderSuccess' => '注文をキャンセルしました',
			'channel.orderAmount' => '金額',
			'channel.orderChannel' => 'チャンネル',
			'channel.orderContinuePay' => '支払いを続ける',
			'channel.orderCreatedAt' => '注文日時',
			'channel.orderDetail' => '注文詳細',
			'channel.orderNo' => '注文番号',
			'channel.orderPaidAt' => '支払い日時',
			'channel.orderPaymentMethod' => '支払い方法',
			'channel.orderStatusCancelled' => 'キャンセル済み',
			'channel.orderStatusExpired' => '期限切れ',
			'channel.paywallUnavailable' => '有料機能は利用できません',
			'channel.paywallUnavailableHint' => 'このチャンネルの有料コンテンツはまだ利用できません。後ほどご確認ください',
			'channel.orderStatusLabel' => 'ステータス',
			'channel.orderStatusPaid' => '支払い済み',
			'channel.orderStatusPending' => '未払い',
			'channel.orderStatusRefunded' => '返金済み',
			'channel.orderStatusRefunding' => '返金処理中',
			'channel.orderSubscriptionPeriod' => '購読期間',
			'channel.orderValidUntil' => '有効期限',
			'channel.payAlipay' => 'Alipay',
			'channel.payWallet' => 'ウォレット残高',
			'channel.payWechat' => 'WeChat Pay',
			'channel.refundApply' => '返金を申請',
			'channel.refundConfirmTitle' => '返金の確認',
			'channel.refundConfirmMessage' => 'この注文に返金を申請しますか？返金後は購読が解除されます。',
			'channel.refundSuccess' => '返金申請を送信しました',
			'channel.channelNotFound' => 'チャンネルが存在しません',
			'channel.coverLabel' => '表紙',
			'channel.coverSet' => '表紙に設定しました',
			'channel.sortNewest' => '新着',
			'channel.sortPopular' => '人気',
			'channel.info' => 'チャンネル情報',
			'channel.settings' => 'チャンネル設定',
			'channel.inviteAdmins' => '管理者を招待',
			'channel.shareToMyStatus' => 'マイステータスに共有',
			'channel.creator' => '作成者',
			'channel.admin' => '管理者',
			'channel.editor' => '編集者',
			'channel.privacyTitle' => '公開チャンネルとプライバシー',
			'channel.privacyDesc' => '誰でもこのチャンネルを検索してフォローできます。電話番号は他のフォロワーやチャンネル管理者には一切表示されません。',
			'channel.aboutThisChannel' => 'このチャンネルについて',
			'channel.changePhoto' => '写真を変更',
			'channel.addPhoto' => '写真を追加',
			'channel.addDescription' => '説明を追加',
			'channel.channelCreated' => ({required Object name}) => 'チャンネル「${name}」を作成しました',
			'channel.startGrowing' => ({required Object name}) => '「${name}」を育てよう',
			'channel.shareInviteText' => ({required Object name, required Object url}) => '私のチャンネル「${name}」をフォローしてください！${url}',
			'channel.discussion' => 'ディスカッション',
			'channel.joinDiscussion' => '議論に参加',
			'channel.discussionIneligible' => 'このチャンネルを購読するとディスカッショングループに参加できます',
			'channel.essence' => '注目の投稿',
			'channel.allPosts' => 'すべての投稿',
			'channel.editPostTags' => 'タグを編集',
			'channel.linkTitle' => 'チャンネルリンク',
			'channel.copyLink' => 'リンクをコピー',
			'channel.shareLink' => 'リンクを共有',
			'channel.linkAccessHint' => 'リンクを開いても、チャンネルの閲覧と購読にはアクセス権限が必要です。企業チャンネルは権限を持つメンバーのみ閲覧できます。',
			'channel.personalChannelLabel' => '個人チャンネル',
			'channel.enterpriseChannelLabel' => '企業内チャンネル',
			'channel.subscribePending' => '購読済み、更新中',
			'channel.subscribeRefresh' => '購読状態を更新',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '新着更新 ${count} 件',
			'channel.editLeaveUnsaved' => '変更は保存されていません。破棄して戻りますか？',
			'channel.avatarNotUploaded' => 'プロフィール画像は未アップロードです。再試行するか元に戻してから保存してください。',
			'channel.restoreAvatar' => '画像を元に戻す',
			'chat.bankCard' => '銀行カード',
			'chat.receivePayment' => '送金・支払い',
			'chat.alreadyMember' => '既にメンバーです',
			'chat.awaitingReply' => '返信待ち',
			'chat.businessCard' => '連絡先カード',
			'chat.busyTryAgainLater' => '相手が忙しいです。後でもう一度お試しください。',
			'chat.later' => '後で',
			'chat.peerIsTyping' => ({required Object name}) => '${name}が入力中...',
			'chat.chatHoldDownTalk' => '押して話す',
			'chat.chatMessage' => 'チャットメッセージ',
			'chat.chatSettingMute' => '通知をミュート',
			'chat.chatSettingMuted' => 'ミュートをオンにしました',
			'chat.chatSettingUnmuted' => 'ミュートをオフにしました',
			'chat.chatStatusSending' => '送信中',
			'chat.chatStatusSent' => '送信済み',
			'chat.chatStatusDelivered' => '配信済み',
			'chat.chatStatusSeen' => '既読',
			'chat.createGroupF2f' => '対面でグループ作成',
			'chat.displayProfile' => 'プロフィールを表示',
			'chat.file' => 'ファイル',
			'chat.unknownFile' => '不明なファイル',
			'chat.fileSize' => 'ファイルサイズ',
			'chat.forward' => '転送',
			'chat.forwardTo' => '転送先',
			'chat.forwardToFriend' => '友達に転送',
			'chat.forwardedToChats' => ({required Object count}) => '${count} 件のチャットに転送しました',
			'chat.batchForwardTargetLimit' => ({required Object max}) => '最大 ${max} 件のトークを選択できます',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => '転送中 ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => '転送完了：成功 ${success}、失敗 ${failed}',
			'chat.batchForwardRetryFailed' => '失敗分のみ再試行',
			'chat.batchForwardLimitMessages' => ({required Object max}) => '最大 ${max} 件のメッセージを転送できます',
			'chat.bundleTitle' => 'チャット履歴',
			'chat.bundlePreview' => ({required Object count}) => '[チャット履歴] ${count}件',
			'chat.great' => '素晴らしい',
			'chat.groupFile' => 'グループファイル',
			'chat.groupFileImagePreview' => '画像プレビュー',
			'chat.groupFileVideoPreview' => '動画プレビュー',
			'chat.groupFileAudioPreview' => '音声プレビュー',
			'chat.groupFileMediaPause' => '一時停止',
			'chat.groupFileMediaPlay' => '再生',
			'chat.groupFileUrlMissing' => 'ファイルのアドレスが見つかりません。開けません',
			'chat.groupFileUrlInvalid' => 'ファイルのアドレスが無効です',
			'chat.groupFilePreview' => 'ファイルプレビュー',
			'chat.groupFileUnnamed' => '無題のファイル',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => '${category}にファイルはありません',
			'chat.groupFileEmpty' => 'グループファイルはありません',
			'chat.groupFileCategoryDoc' => 'ドキュメント',
			'chat.groupFileCategoryImage' => '画像',
			'chat.groupFileCategoryVideo' => '動画',
			'chat.groupFileCategoryAudio' => '音声',
			'chat.groupFileCategoryOther' => 'その他',
			'chat.groupChat' => 'グループチャット',
			'chat.image' => '画像',
			'chat.imageMessage' => '[画像]',
			'chat.initiateChat' => 'グループチャットを開始',
			'chat.exportMyData' => 'マイデータを書き出す',
			'chat.exportDataDesc' => '個人情報、連絡先、チャット履歴を書き出します',
			'chat.customMessage' => 'カスタムメッセージ',
			'chat.card' => '名刺',
			'chat.messageWasWithdrawn' => 'メッセージを取り消しました',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param}がメッセージを取り消しました',
			'chat.offline' => 'オフライン',
			'chat.online' => 'オンライン',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param}は既に存在します',
			'chat.pin' => 'ピン留め',
			'chat.pinned' => 'ピン留め済み',
			'chat.rating' => '評価',
			'chat.readAgreeParam' => ({required Object param}) => '${param}を読んで同意しました',
			'chat.remindMeLater' => '後で知らせる',
			'chat.quickReplyManage' => 'クイック返信を管理',
			'chat.quickReplyEmpty' => 'クイック返信がありません。右下をタップして追加',
			'chat.quickReplyDuplicate' => '内容がすでに存在します',
			'chat.quickReplyMaxReached' => ({required Object max}) => '最大 ${max} 件',
			'chat.quickReplyHint' => '内容を入力...',
			'chat.muteMember' => 'メンバーをミュート',
			'chat.unmuteMember' => 'ミュート解除',
			'chat.muted' => 'ミュート中',
			'chat.mutedFor' => ({required Object label}) => 'ミュート ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count} 分',
			'chat.muteUnitHours' => ({required Object count}) => '${count} 時間',
			'chat.muteUnitDays' => ({required Object count}) => '${count} 日',
			'chat.youAreMuted' => 'ミュートされました',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => 'ミュートされています。残り ${minutes} 分',
			'chat.repliedAt' => '返信日時',
			'chat.reply' => '返信',
			'chat.resendCode' => '認証コードを再送',
			'chat.revoke' => '送信取消',
			'chat.scanQrCodeBusinessCard' => 'QRコード名刺をスキャン',
			'chat.scanQrEntry' => 'QRコードをスキャン',
			'chat.privateChat' => '個人チャット',
			'chat.sendFriendRequest' => '友達追加リクエストを送信',
			'chat.sendMsgRejected' => 'メッセージは送信されましたが、相手に拒否されました。',
			'chat.sendMessage' => 'メッセージ',
			'chat.sendTo' => '送信先',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => '送信中...',
			'chat.socialProfile' => 'ソーシャルプロフィール',
			'chat.sureOpenTheFile' => 'ファイルを開いてもよろしいですか？',
			'chat.titleMessage' => 'メッセージ',
			'chat.unpin' => 'ピン留めを解除',
			'chat.userData' => 'ユーザーデータ',
			'chat.video' => '動画',
			'chat.videoMessage' => '[動画]',
			'chat.viewAttachments' => '添付ファイルを表示',
			'chat.viewLargeImage' => '拡大表示',
			'chat.voice' => '音声',
			'chat.voiceMessage' => '音声メッセージ',
			'chat.youWithdrewAMessage' => 'あなたがメッセージを取り消しました',
			'chat.formatCheck' => '形式チェック',
			'chat.featureRequest' => '機能リクエスト',
			'chat.chatResend' => '再送信',
			'chat.profileExportProfile' => 'プロフィールをエクスポート',
			'chat.momentsSend' => '送信',
			'chat.loginExpiredMessage' => 'ログインの有効期限が切れました。再度ログインしてください',
			'chat.customImage' => 'カスタム画像',
			'chat.burnAfterReading' => '閲覧後自動削除',
			'chat.goodReadability' => '読みやすい',
			'chat.profileCompleteness' => 'プロフィールの完成度',
			'chat.tagStatistics' => 'タグ統計',
			'chat.unsupportedMessageType' => 'サポートされていないメッセージタイプ',
			'chat.passwordMismatch' => 'パスワードが一致しません',
			'chat.pleaseTryAgainLater' => '後でもう一度お試しください',
			'chat.historyUnavailable' => '履歴メッセージは一時的に利用できません',
			'chat.historyUnavailableHint' => 'サーバー側の履歴アーカイブが無効または利用できません。再試行をタップして再同期してください',
			'chat.momentsRecordVideo' => '動画を撮影',
			'chat.momentsVisibilityPrivate' => '非公開',
			'chat.momentsMediaTooManyImages' => '画像は最大9枚まで選択できます',
			'chat.momentsMediaTooManyVideos' => '動画は最大1つまで選択できます',
			'chat.momentsMediaMixedImageAndVideo' => '画像と動画を同時に公開することはできません',
			'chat.momentsReplyPrefix' => '返信 @',
			'chat.momentsReplySeparator' => '：',
			'chat.momentsReplyingTo' => '@{name}に返信中',
			'chat.sendNewMessage' => '新しいメッセージを送信',
			'chat.markRead' => '既読にする',
			'chat.markUnread' => '未読にする',
			'chat.manualPendingBadge' => '要対応',
			'chat.cancelManualPending' => '要対応を解除',
			'chat.manualPendingOff' => '要対応ではない',
			'chat.manualPendingConflict' => ({required Object param}) => 'サーバー側の現在状態：${param}',
			'chat.pleaseEnterSignature' => 'ひとことを入力してください',
			'chat.exportProfile' => 'プロフィールをエクスポート',
			'chat.setSignature' => '署名を設定',
			'chat.setAvatar' => 'アバターを設定',
			'chat.fastForward' => ({required Object seconds}) => '早送り ${seconds}秒',
			'chat.messageId' => 'メッセージID',
			'chat.chatType' => 'チャットタイプ',
			'chat.deletingMessage' => '削除中...',
			'chat.deletingLocalMessage' => 'ローカルメッセージ削除中...',
			'chat.quickReplyReceived' => '受信しました',
			'chat.quickReplyThanks' => 'ありがとう',
			'chat.quickReplyWait' => '少し待ってください',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '${count} グループ',
			'chat.groupAlbumCreateTitle' => 'グループアルバムを作成',
			'chat.groupAlbumCreated' => 'アルバムを作成しました',
			'chat.profileCompleted' => 'プロフィールが完了しました！',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% 完了',
			'chat.createdAtLabel' => ({required Object time}) => '作成日時: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => '有効期限: ${time}',
			'chat.myReceivedTab' => '受信',
			'chat.orderStatusLabel' => ({required Object status}) => 'ステータス: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => '作成日時: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => '支払日時: ${time}',
			'chat.orderStatusPending' => '未払い',
			'chat.orderStatusPaid' => '支払済み',
			'chat.orderStatusRefunded' => '返金済み',
			'chat.orderStatusExpired' => '期限切れ',
			'chat.defaultFileName' => 'ファイル',
			'chat.fileUrlInvalid' => 'ファイルリンクが無効です',
			'chat.e2eeStatusAvailable' => '利用可能',
			'chat.e2eeGenerateNewKey' => '新しいキーを生成',
			'chat.e2eeGenerateNewKeyDesc' => '新しいE2EEキーペアを生成します（古いメッセージは復号できなくなります）',
			'chat.e2eeActivated' => '有効',
			'chat.e2eeCreatedAtLabel' => '作成日時',
			'chat.e2eeGeneratingKey' => 'キーを生成中です。お待ちください...',
			'chat.e2eeNewKeyGenerated' => '新しいE2EEキーペアを生成しました！',
			'chat.webFeatureMultiDevice' => 'マルチデバイス同期',
			'chat.webFeatureMultiDeviceDesc' => 'スマートフォンとPCをシームレスに切り替え、メッセージをリアルタイム同期',
			'chat.webFeatureE2EE' => 'エンドツーエンド暗号化',
			'chat.webFeatureE2EEDesc' => 'すべてのメッセージをエンドツーエンドで暗号化し、プライバシーを保護',
			'chat.webFeatureFileTransfer' => 'ファイル転送',
			'chat.webFeatureFileTransferDesc' => 'ドラッグ&ドロップでファイルを送信、あらゆる形式に対応',
			'chat.webQRStatusWaiting' => 'ImBoyスマートフォン版を開く ＞ メッセージ ＞ 右上のスキャン',
			'chat.webQRStatusScanned' => 'スマートフォンで「ログインを確認」をタップしてください',
			'chat.webQRStatusVerifying' => '確認中...',
			'chat.webQRStatusExpired' => '更新ボタンを押して再度スキャンしてください',
			'chat.e2eeErrInvalidFormat' => 'メッセージの形式が正しくありません。暗号化に失敗しました',
			'chat.e2eeRecreatingKey' => 'キーを再作成中...',
			'chat.e2eeKeyRecreated' => 'キーを再作成しました',
			'chat.e2eeRecoveryNewDeviceTitle' => '新しいデバイスのログインを検出しました',
			'chat.e2eeRecoveryNewDeviceBody' => 'メッセージを保護するため、このデバイスで新しいエンドツーエンド暗号化キーを生成しました。\n過去のメッセージは旧デバイスのキーで暗号化されているため、キーを復元しないと表示できません。「ローカルバックアップのインポート」から復元できます。',
			'chat.e2eeRecoveryDecryptFailedTitle' => 'このメッセージを復号できません',
			'chat.e2eeRecoveryDecryptFailedBody' => 'このメッセージは別のデバイスのキーで暗号化されています。\n\nデバイスを変更したりアプリを再インストールした場合は、暗号キーを復元してから過去のメッセージを閲覧してください。',
			'chat.e2eeRecoveryLater' => '後で',
			'chat.e2eeRecoveryGoRecover' => '復元へ',
			'chat.e2eeRecoveryBannerText' => '暗号化された過去のメッセージを検出しました。閲覧にはキーの復元が必要です。タップして復元へ',
			'chat.liveRoomCreateTitle' => '配信ルームを作成',
			'chat.liveRoomCreating' => '作成中...',
			'chat.liveRoomWatch' => '配信を見る',
			'chat.switchToVoiceInput' => '音声入力に切り替え',
			'chat.switchToKeyboardInput' => 'キーボード入力に切り替え',
			'chat.extraItems' => '追加項目',
			'chat.messageInputHint' => 'メッセージを入力...',
			'chat.invalidMessageType' => '[未対応のメッセージ]',
			'chat.alipayLoginInterrupted' => 'Alipayログイン処理がシステムによって中断されました。もう一度お試しください',
			'chat.burnReadBadge' => '閲後',
			'chat.convertToText' => '文字起こし',
			'chat.releaseConvertToText' => '離すと文字起こし',
			'chat.voiceReleaseCancel' => '離すとキャンセル',
			'chat.voiceReleaseCancelSend' => '離すと送信をキャンセル',
			'chat.voiceSlideHint' => '上にスワイプでキャンセル / 文字起こし',
			'chat.encryptedMessagePlaceholder' => '[暗号化メッセージ]',
			'chat.e2eeDecryptStoreUnavailable' => '暗号化ストレージに一時的にアクセスできないため、このメッセージを復号できませんでした。アプリを再起動してもう一度お試しください',
			'chat.invalidMessagePlaceholder' => '[無効なメッセージ]',
			'chat.videoCallPlaceholder' => '[ビデオ通話]',
			'chat.voiceCallPlaceholder' => '[音声通話]',
			'chat.notFriendCannotSend' => '友達ではないため送信できません',
			'chat.inbox.filterDirect' => '個別',
			'chat.inbox.searchHint' => '名前や最新のメッセージを検索',
			'chat.inbox.searchHistory' => 'メッセージ履歴を検索',
			'chat.inbox.unreadEmpty' => '未読・対応待ちのメッセージはありません',
			'chat.inbox.emptyFilter' => 'このカテゴリに会話はありません',
			'chat.inbox.clearFilters' => 'すべてのメッセージを表示',
			'chat.inbox.channelLoadFailed' => 'チャンネルのメッセージを読み込めませんでした',
			'chat.inbox.notificationSettings' => '通知設定',
			'chat.inbox.channelOnly' => 'チャンネル画面のみに表示',
			'chat.inbox.channelOnlyDescription' => '登録と通知はそのままです。チャンネル画面からメッセージ一覧に戻せます。',
			'chat.inbox.restoreToInbox' => 'メッセージ一覧に表示',
			'chat.inbox.actionFailed' => '操作に失敗しました。再試行してください。',
			'chat.inbox.undo' => '元に戻す',
			'chat.inbox.openChannels' => 'チャンネルを開く',
			'chat.inbox.channelEmptyDescription' => 'チャンネル画面で登録一覧の更新や非表示チャンネルの復元ができます。',
			'chat.multiSelect' => '選択',
			'chat.multiSelectCount' => ({required Object count}) => '${count}件選択中',
			'chat.multiSelectLimit' => ({required Object count}) => '選択できるのは${count}件までです',
			'chat.multiSelectUnavailable' => 'このメッセージは選択できません',
			'chat.multiSelectCancel' => 'キャンセル',
			'chat.multiSelectDeselectAll' => '全選択解除',
			'chat.multiSelectForwardEach' => '個別に転送',
			'chat.multiSelectForwardBundle' => 'まとめて転送',
			'chat.multiSelectExport' => '書き出し',
			'chat.exportE2eeConfirmTitle' => '暗号化された会話を書き出す',
			'chat.exportE2eeConfirmBody' => '書き出した内容は暗号化環境の外に出ます。ファイルを入手した人は誰でも読み取れます。',
			'chat.exportConfirmOk' => 'それでも書き出す',
			'chat.exportConfirmCancel' => 'キャンセル',
			'chat.exportShared' => '共有しました',
			'chat.exportFailed' => '書き出しに失敗しました',
			'chat.exportNothingToExport' => '書き出せるメッセージがありません',
			'chat.exportPlaceholderImage' => '[画像]',
			'chat.exportPlaceholderVoice' => '[音声]',
			'chat.exportPlaceholderVideo' => '[動画]',
			'chat.exportPlaceholderFile' => '[ファイル]',
			'chat.exportPlaceholderLocation' => '[位置]',
			'chat.exportPlaceholderExpression' => '[スタンプ]',
			'chat.exportPlaceholderMessage' => '[メッセージ]',
			'chat.exportLabelConversation' => '会話',
			'chat.exportLabelExportedAt' => '書き出し日時',
			'chat.exportLabelCount' => '件数',
			'chat.exportHtmlTitle' => 'IMBoy チャット履歴',
			'chat.exportHtmlLang' => 'ja-JP',
			'chat.unknownSender' => '不明な送信者',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name}（${size}）',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds}秒',
			'chat.bundleInvalidOrEmpty' => '無効または空のチャット履歴',
			'chat.bundleForwardedBy' => ({required Object name}) => '${name} が転送',
			'chat.retrySubmitted' => '再送信をリクエストしました。確認を待っています。',
			'chat.retryAwaitingConfirmation' => '送信結果を確認できていません。再送信しないでください。',
			'chat.chatStatusOutcomeUnknown' => '今回の送信は拒否されました。送信結果は未確認です',
			'chat.e2eeMsgBeforeDevice' => 'このメッセージはこのデバイスの参加前に送信されたため、このデバイスでは表示できません',
			'chat.e2eeMsgBeforeDeviceTapHint' => 'このメッセージはこのデバイスを含めずに暗号化されています（例: 機種変更前の履歴）。ここでは復号できません。このデバイスで送受信する新しいメッセージには影響しません',
			'common.about' => '概要',
			'common.aboutApp' => 'このアプリについて',
			'common.accept' => '承認',
			'common.acceptFriendRequest' => '友達リクエストを承認',
			'common.addFriend' => '友達を追加',
			'common.dataNotFound' => 'ページのデータが存在しないか、期限切れです',
			'common.smallChange' => '残高',
			'common.addTag' => 'タグを追加',
			'common.addToContacts' => '連絡先に追加',
			'common.addToDenylist' => 'ブロックリストに追加',
			'common.added' => '追加済み',
			'common.addedToDenylistTips' => 'ブロックリストに追加しました。相手からのメッセージは届きません。',
			'common.all' => 'すべて',
			'common.allTime' => 'すべての期間',
			'common.allTypes' => 'すべてのタイプ',
			'common.allowSearchMe' => '検索を許可する',
			'common.allowedBeSearched' => '最近新規登録し、検索を許可している友達',
			'common.appSizeTips' => 'アプリ実行に必要なファイルが含まれます。APKファイル、最適化されたコンパイラ出力、解凍されたネイティブライブラリなど。',
			'common.applyAddFriend' => '友達追加リクエスト',
			'common.awaitingVerification' => '検証待ち',
			'common.buttonAccomplish' => '完了',
			'common.buttonAdd' => '追加',
			'common.buttonBack' => '戻る',
			'common.bindMobileAndEmailTips' => '携帯電話番号とメールアドレスを登録して、アカウントのセキュリティを向上させましょう',
			'common.bindNow' => '今すぐ登録',
			'common.buttonCancel' => 'キャンセル',
			'common.buttonCreate' => '作成',
			'common.phoneInputHint' => '電話番号を入力',
			'common.buttonMore' => 'その他',
			'common.buttonRefresh' => '更新',
			'common.buttonClose' => '閉じる',
			'common.buttonConfirm' => '確認',
			'common.buttonContinue' => '続行',
			'common.buttonGotIt' => 'わかりました',
			'common.buttonCopy' => 'コピー',
			'common.buttonDelete' => '削除',
			'common.buttonLogout' => 'ログアウト',
			'common.buttonOk' => 'OK',
			'common.buttonRetry' => 'リトライ',
			'common.buttonSave' => '保存する',
			'common.buttonSelectFromAlbum' => 'アルバムから選択',
			'common.buttonSend' => '送信',
			'common.buttonTakingPictures' => '写真を撮る',
			'common.cacheTips' => 'キャッシュはアプリ使用中に生成される一時データです。キャッシュを削除しても正常な使用には影響しません。',
			'common.callDuration' => '通話時間',
			'common.callEnded' => '通話終了',
			'common.calling' => '通話中',
			'common.returnToCall' => '現在の通話に戻る',
			'common.callInProgressHint' => '通話中のため新しい通話を開始できません',
			'common.networkUnstable' => 'ネットワークが不安定です',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => '操作が完了しました',
			'common.save' => _root.common.buttonSave,
			'common.reset' => 'リセット',
			'common.clear' => '消去',
			'common.saveTag' => ({required Object count}) => 'タグを保存 (${count})',
			'common.cancelLogoutBody' => 'このアカウントはログアウト猶予期間中です。ログインに成功すると、ログアウト処理が中止されます。ログアウトを続ける場合は、ログアウト申請を送信後15日間はIMBoyにログインしないでください。',
			'common.cancelLogoutTitle' => 'ログアウト処理を中止しますか？',
			'common.cancelled' => 'キャンセルしました',
			'common.chatSettingBackground' => 'チャット背景',
			'common.chatSettingPinnedSuccess' => 'ピン留めしました',
			'common.chatSettingUnpinnedSuccess' => 'ピン留めを解除しました',
			'common.chatSettings' => 'チャット設定',
			'common.chatStatusFailed' => '失敗',
			'common.chatErrorInDenylist' => '相手にブロックされています',
			'common.checkForUpdates' => '更新を確認',
			'common.clearAll' => 'すべて削除',
			'common.clearChatRecord' => 'チャット履歴を消去',
			'common.complaintSuccess' => '通報を送信しました',
			'common.complaintFailed' => '通報の送信に失敗しました。後でもう一度お試しください',
			'common.confirmDeleteChatRecord' => 'チャット履歴を削除してもよろしいですか？',
			'common.confirmRecoverSuccess' => 'パスワードを変更しました。',
			'common.contactSetting' => '連絡先設定',
			'common.contactTags' => '連絡先タグ',
			'common.contactInfoNotSynced' => '連絡先情報が未同期です',
			'common.continueDownloading' => 'ダウンロードを続行',
			'common.copy' => 'コピー',
			'common.createGroupF2fConfirmTips' => 'これらの友達もグループチャットに参加します',
			'common.createGroupF2fTips' => '近くの友達と同じ4桁の数字を入力して、同じグループチャットに入ります',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => '削除すると復元できません。このコレクションを削除してもよろしいですか？',
			'common.deleteContact' => '連絡先を削除',
			'common.deleteForEveryone' => 'すべてのユーザーのメッセージを削除',
			'common.deleteForMe' => '自分のメッセージを削除',
			'common.deleteTagTips' => 'タグを削除しても、タグ内の連絡先は削除されません',
			'common.deleteThisDevice' => 'このデバイスを削除',
			'common.deleteThisDeviceTips' => '削除後、次回このデバイスでログインする際にセキュリティ認証が必要です。',
			'common.denylistNoteDesc' => 'ブロックされたユーザーはあなたにメッセージを送信できず、あなたのモーメンツも表示できません。ユーザーをクリックして詳細を確認できます。',
			'common.denylistNoteTitle' => 'ブロックリストについて',
			'common.details' => '詳細',
			'common.deviceDetails' => 'デバイス詳細',
			'common.downloaded' => 'ダウンロード済み',
			'common.edit' => '編集',
			'common.editTag' => 'タグを編集',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param}は空です',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param}は無効です',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => '${param}の長さは${min}から${max}の間である必要があります',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => 'パスワードが間違っています',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param}は必須です',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => 'フィードバック',
			'common.feedbackContentRequired' => 'フィードバック内容を空にすることはできません',
			'common.feedbackDetails' => 'フィードバック詳細',
			'common.feedbackSuccessMsg' => 'フィードバックをいただきありがとうございます。できるだけ早く対応いたします！',
			'common.followSystemTips' => 'オンにすると、システムのダークモードのオン/オフに従います',
			'common.themeBrowserLocalOnly' => 'テーマ設定はこのブラウザーにのみ保存され、他のデバイスには同期されません。',
			'common.genderUpdateFailed' => '性別設定に失敗しました。もう一度お試しください',
			'common.groupAnnouncement' => 'グループのお知らせ',
			'common.groupFileUploadSuccess' => 'ファイルをアップロードしました',
			'common.groupFileUploadFailed' => 'ファイルのアップロードに失敗しました。後でもう一度お試しください',
			'common.groupFileUploadRetry' => ({required Object name}) => '「${name}」のアップロードを再試行',
			'common.groupFileDeleteSuccess' => 'ファイルを削除しました',
			'common.groupFileDeleteFailed' => '削除に失敗しました。後でもう一度お試しください',
			'common.groupFileUploadTooltip' => 'ファイルをアップロード',
			'common.groupFileSearch' => 'グループファイルを検索',
			'common.groupFileReadFailed' => 'ファイルの読み込みに失敗しました。もう一度お試しください',
			'common.groupFileDeleteTitle' => 'グループファイルを削除',
			'common.groupFileDeleteConfirm' => ({required Object name}) => 'ファイル「${name}」を削除しますか？',
			'common.groupFileImageLoadFailed' => '画像の読み込みに失敗しました',
			'common.groupFileOpenFailed' => 'ファイルリンクを開けません',
			'common.groupFileCategoryAll' => 'すべて',
			'common.groupFileSearchEmpty' => '一致するファイルが見つかりません',
			'common.groupFileAudioLoadFailed' => '音声の読み込みに失敗しました',
			'common.groupFileAudioLoading' => '音声を読み込み中...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => 'このQRコードは${days}日内（${date}まで）有効です。再度入ると更新されます',
			'common.helpDocument' => 'ヘルプドキュメント',
			'common.incomingCall' => ({required Object param}) => '${param}からの着信',
			'common.installNow' => '今すぐインストール',
			'common.iosAppIdUnknown' => ({required Object param}) => 'AppStoreに未上架またはAppID[${param}]が存在しません',
			'common.koKr' => '韓国語（韓国）',
			'common.languageSetting' => '言語設定',
			'common.lastActiveTips' => 'デバイスが安全な状態のとき、友達メッセージの適時な送受信を維持するためにログイン時間が自動的に延長され、このとき最終アクティブ時間が更新されます。',
			'common.lastSeenJustNow' => 'たった今オンライン',
			'common.lastSeenLongTimeAgo' => 'ずっと前にオンライン',
			'common.lastSeenMonthsAgo' => ({required Object param}) => '${param}ヶ月前',
			'common.loadError' => '読み込みに失敗しました。もう一度お試しください',
			'common.loadMore' => 'もっと読み込む',
			'common.loading' => '読み込み中',
			'common.locationMessage' => '位置メッセージ',
			'common.loginDeviceManagementTips' => 'あなたのアカウントは以下のデバイスでログインしたことがあります。デバイスを削除できます。削除後、次回そのデバイスでログインする際にセキュリティ認証が必要です。',
			'common.logoutFailed' => 'ログアウトに失敗しました',
			'common.messageCall' => 'メッセージを送る',
			'common.messageContent' => 'メッセージ内容',
			'common.messageRevoked' => 'メッセージが取り消されました',
			'common.quoteMessageNotAvailable' => '引用されているメッセージは利用できません',
			'common.quoteMessageUnavailable' => '引用されたメッセージは期限切れか、アクセス可能な履歴の範囲外の可能性があります。再試行するか送信者に確認してください。',
			'common.quoteMessageAuthorizationUnavailable' => 'この過去のメッセージへのアクセス権を確認できません。後でもう一度試すか、会話の管理者に確認してください。',
			'common.quoteMessageExpired' => '引用されたメッセージは期限切れで復元できません。送信者に内容を確認してください。',
			'common.quoteMessageForbidden' => 'この引用メッセージを表示する権限がありません。会話の管理者に権限を確認してください。',
			'common.quoteMessageLoadFailed' => '引用メッセージを読み込めませんでした。接続を確認して、もう一度タップしてください。',
			'common.quoteMessageUndecryptable' => 'この端末では引用メッセージを復号できません。再試行するか、送信者に再送を依頼してください。',
			'common.microphone' => 'マイク',
			'common.microphonePermissionNotObtained' => 'マイク権限が取得できませんでした',
			'common.moreInfo' => '詳細情報',
			'common.nearbyPeopleTips' => '近くの人と連絡先を交換して、新しい友達を作りましょう',
			'common.needContinueWorkHard' => '引き続き頑張る必要があります',
			'common.networkErrorWithAction' => ({required Object param}) => '${param}が失敗しました。ネットワーク接続を確認してください',
			'common.networkException' => 'ネットワーク接続異常',
			'common.errorNetwork' => 'ネットワークエラー',
			'common.networkExceptionPlaseNeedNetworkToViewData' => 'ネットワーク状態が異常です。データを表示するにはネットワークを開く必要があります',
			'common.newVersionDetected' => '新しいバージョンを検出しました',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => '新しいバージョン ${param} を検出しました',
			'common.nextStep' => '次へ',
			'common.nicknameEmojiOnlyError' => 'ニックネームは絵文字のみにすることはできません',
			'common.nicknameEmptyError' => 'ニックネームを空にすることはできません',
			'common.nicknameLengthError' => 'ニックネームの長さは2〜24文字である必要があります',
			'common.nicknameSensitiveWordError' => 'ニックネームに敏感な単語が含まれています。再度入力してください',
			'common.nicknameUpdateFailed' => 'ニックネームの変更に失敗しました。もう一度お試しください',
			'common.nicknameWhitespaceError' => 'ニックネームは空白のみにすることはできません',
			'common.noAvatar' => 'アバターなし',
			'common.noBarcodeFound' => 'バーコードが見つかりません！',
			'common.noContacts' => '連絡先なし',
			'common.noConversationMessages' => 'チャットメッセージなし',
			'common.noData' => 'データなし',
			'common.noMembersInCurrentTag' => '現在のタグにメンバーがいません',
			'common.noNewFriends' => '新しい友達はいません',
			'common.noPermission' => '権限がありません',
			'common.noReply' => '返信なし',
			'common.noUpdateDescription' => '更新説明なし',
			'common.notAuthorizedLatLong' => 'まだ経度緯度の取得を許可していません',
			'common.notLoggedIn' => 'ログインしていません',
			'common.notBad' => '悪くない',
			'common.notBound' => '未登録',
			'common.notFilled' => '未入力',
			'common.notInstallAnyMapApp' => '地図アプリがインストールされていません',
			'common.notReceiveCoeQ' => '認証コードが届きませんか？',
			'common.notSet' => '未設定',
			'common.notTurnedLocationService' => 'まだ位置情報サービスを開いていません',
			'common.nowNewVersion' => '新しいバージョンは検出されませんでした',
			'common.offlineNotification' => 'オフライン通知',
			'common.operationFailedAgainLater' => '操作に失敗しました。後でもう一度お試しください',
			'common.pauseDownloading' => 'ダウンロードを一時停止',
			'common.peerNoResponse' => '相手が応答していません...',
			'common.permissionAcquisitionFailed' => '権限の取得に失敗しました',
			'common.personalCard' => '個人名刺',
			'common.personalInformation' => '個人情報',
			'common.pinCodeFillTips' => 'すべてのマス目を埋めてください',
			'common.profileSettings' => 'プロフィール設定',
			'common.reEdit' => '再編集',
			'common.regionSearchHint' => '地域名で検索',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => '選択中: ${region}（第 ${level} 階層）。このまま完了できます。さらに下の階層を選ぶこともできます。',
			'common.releaseFingerCancelSending' => '指を離して送信をキャンセル',
			'common.removeContactFromTag' => 'タグから連絡先を削除',
			'common.removeMember' => 'メンバーを削除',
			'common.atMentionYouTag' => '[@あなた] ',
			'common.atMentionLeftMember' => '@退会済みメンバー',
			'common.muteNotifications' => '通知をオフ',
			'common.muteNotificationsHint' => 'オンにすると新着通知は届きませんが、会話リストで未読は確認できます',
			'common.revokeExpired' => '2分を超過しているため、取り消せません',
			'common.quickReplyAddTitle' => 'クイック返信を追加',
			'common.quickReplyEditTitle' => 'クイック返信を編集',
			'common.removeAdmin' => '管理者を解除',
			'common.setAdminConfirm' => 'このメンバーを管理者に設定しますか？',
			'common.removeAdminConfirm' => 'このメンバーの管理者権限を解除しますか？',
			'common.unmuteMemberConfirm' => 'このメンバーのミュートを解除しますか？',
			'common.kickMemberConfirm' => 'このメンバーをグループから削除しますか？',
			'common.setAdminSuccess' => '管理者に設定しました',
			'common.setAdminFailed' => '管理者の設定に失敗しました',
			'common.removeAdminSuccess' => '管理者を解除しました',
			'common.removeAdminFailed' => '管理者の解除に失敗しました',
			'common.muteMemberSuccess' => 'ミュートしました',
			'common.muteMemberFailed' => 'ミュートに失敗しました',
			'common.unmuteMemberSuccess' => 'ミュートを解除しました',
			'common.unmuteMemberFailed' => 'ミュート解除に失敗しました',
			'common.kickMemberSuccess' => 'メンバーを削除しました',
			'common.kickMemberFailed' => 'メンバーの削除に失敗しました',
			'common.notMuted' => 'ミュートされていません',
			'common.muteDuration' => 'ミュート期間',
			'common.muteDuration1hour' => '1時間',
			'common.muteDuration1day' => '1日',
			'common.muteDuration7days' => '7日',
			'common.muteDuration5min' => '5分',
			'common.muteDuration10min' => '10分',
			'common.muteDuration30min' => '30分',
			'common.muteDuration30days' => '30日',
			'common.muteUnitSeconds' => ({required Object count}) => '${count}秒',
			'common.throttleWarning' => '操作が頻繁すぎます。後でもう一度お試しください',
			'common.throttleRetryAfter' => ({required Object seconds}) => '操作が頻繁すぎます。${seconds} 秒後にもう一度お試しください',
			'common.mutedCannotSend' => 'ミュート中はメッセージを送信できません',
			'common.resetFilters' => 'フィルターをリセット',
			'common.saveQrCode' => 'QRコードを保存',
			'common.saveSuccess' => '保存しました',
			'common.scanQrcodeAddFriend' => '上のQRコードをスキャンして友達に追加してください',
			'common.search' => '検索',
			'common.searchScope' => '検索範囲',
			'common.searchAll' => 'すべてのメッセージ',
			'common.searchChatContent' => 'チャット内容を検索',
			'common.searchChatRecord' => 'チャット履歴を検索',
			'common.searchError' => '検索エラー',
			'common.searchHint' => 'キーワードを入力してメッセージを検索',
			'common.searchHistory' => '検索履歴',
			'common.searchLocation' => '場所を検索',
			'common.searchMessagesHint' => 'チャット内容を検索',
			'common.searchNoFound' => '検索結果が空です :(',
			'common.searchNoResults' => '検索結果なし',
			'common.noSearchHistory' => '検索履歴なし',
			'common.searchResults' => '検索結果',
			'common.selectAll' => 'すべて選択',
			'common.selectContacts' => '連絡先を選択',
			'common.selectedRegion' => '選択した地域',
			'common.sendMsgNotFriendTips' => '相手が友達認証をオンにしています。まだ友達ではありません。先に友達認証リクエストを送信してください。相手が承認するとチャットできます。',
			'common.share' => '共有',
			'common.slideUpCancelSending' => '指を上にスワイプして送信をキャンセル',
			'common.storagePermissionNotObtained' => 'ストレージ権限が取得できませんでした',
			'common.submittedAt' => '提出日時',
			'common.sureDeleteData' => '削除してもよろしいですか？削除後は復元できません。',
			'common.sureDeleteGroupChatRecord' => 'グループのチャット履歴を削除してもよろしいですか？',
			'common.switchEnvironment' => '環境を切り替え',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, other: '${n}日前', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, other: '${n}時間前', ), 
			'common.timeJustNow' => 'たった今',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(n, other: '${n}分前', ), 
			'common.tipConnectDesc' => 'ネットワークなし',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => '連絡先「${param}」を削除し、同時にその連絡先とのチャット履歴を削除します',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => 'デバイスの${param1}%ストレージ容量を占めています(${param2})',
			'common.tipDraft' => '下書き',
			'common.tipFailed' => '操作に失敗しました！',
			'common.tipSuccess' => '操作が成功しました！',
			'common.tipTips' => 'ヒント',
			'common.titleContact' => '連絡先',
			'common.today' => '今日',
			'common.unknown' => '不明',
			'common.unknownMessage' => '不明なメッセージ',
			'common.updateLog' => '更新ログ',
			'common.updateNow' => '今すぐ更新',
			'common.uploading' => 'アップロード中',
			'common.uploadSuccess' => 'アップロードしました',
			'common.uploadFailed' => 'アップロードに失敗しました',
			'common.userDataTips' => 'アプリ実行に必要なファイル、チャットメッセージ、友達関係などすべての記録データが含まれます。',
			'common.userDisabledOrDeleted' => 'ユーザーは無効化または削除されました',
			'common.userNotExist' => 'ユーザーが存在しません',
			'common.version' => 'バージョン',
			'common.videoCall' => 'ビデオ通話',
			'common.viewAllGroupMember' => 'すべてのグループメンバーを表示',
			'common.voiceCall' => '音声通話',
			'common.groupCall' => 'グループ通話',
			'common.callDisconnected' => '通話が切断されました',
			'common.connecting' => '接続中…',
			'common.voiceInputNotImplemented' => '音声入力機能は未実装です',
			'common.waitingDownload' => 'ダウンロード待ち',
			'common.waitingPeerAccept' => '相手の承認を待っています...',
			'common.warning' => '注意',
			'common.webpageLoading' => 'ウェブページ読み込み中...',
			'common.yesterday' => '昨日',
			'common.confirmRemoveFromDenylist' => 'このユーザーをブロックリストから削除してもよろしいですか？',
			'common.buttonRemove' => '削除',
			'common.removedFromDenylist' => 'ブロックリストから削除しました',
			'common.newEmailAddress' => '新しいメールアドレス',
			'common.emailAddress' => 'メールアドレス',
			'common.enterEmailAddress' => 'メールアドレスを入力してください',
			'common.getVerificationCode' => '認証コードを取得',
			'common.confirmChange' => '変更を確認',
			'common.verificationCodeSentToEmail' => '認証コードをこのメールアドレスに送信します。有効期限内に確認を完了してください',
			'common.verificationCodeSentToMobile' => '認証コードをこの携帯電話に送信します。有効期限内に確認を完了してください',
			'common.sendFailed' => '送信に失敗しました',
			'common.forceOffline' => 'オフラインにする',
			'common.forceDeviceOffline' => 'このデバイスをオフラインにする',
			'common.forceDeviceOfflineConfirm' => 'このデバイスにオフラインコマンドを送信します。続行しますか？',
			'common.confirmForceOffline' => 'オフラインにする',
			'common.forceOfflineCommandSent' => 'オフラインコマンドを送信しました',
			'common.feedbackSlogan' => 'ご提案は改善の原動力です',
			'common.newFeedback' => '新しいフィードバック',
			'common.feedbackHistory' => 'フィードバック履歴',
			'common.confirmDelete' => '削除確認',
			'common.verificationCode' => '認証コード',
			'common.feedbackContent' => 'フィードバック内容',
			'common.officialReply' => '公式返信',
			'common.setPasswordSecurityTips' => 'アカウントのセキュリティを強化し、認証コードを取得できないためにログインできないのを防ぐために、ログインパスワードを設定してください。',
			'common.locationHidden' => '位置情報を非表示にしました',
			'common.locationVisible' => '位置情報を表示しました',
			'common.noNearbyPeople' => '近くに人はいません',
			'common.clickSearchButtonToFind' => '上の検索ボタンをクリックして近くの人を探してください',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => '機能は開発中です...',
			'common.addedToDenylist' => 'ブロックリストに追加しました',
			'common.groupAnnouncementPublish' => '公告を公開',
			'common.pleaseEnterAnnouncementContent' => '公告内容を入力してください',
			'common.selectExpirationDateOptional' => '有効期限を選択（オプション）',
			'common.groupAnnouncementDeleteConfirm' => 'この公告を削除してもよろしいですか？',
			'common.groupAnnouncementDelete' => '削除',
			'common.groupAnnouncementLoadFailed' => 'お知らせの読み込みに失敗しました。後でもう一度お試しください',
			'common.groupAnnouncementPublishFailed' => 'お知らせの公開に失敗しました',
			'common.groupAnnouncementPublishSuccess' => 'お知らせを公開しました',
			'common.groupAnnouncementDeleteFailed' => 'お知らせの削除に失敗しました',
			'common.groupAnnouncementDeleteSuccess' => 'お知らせを削除しました',
			'common.privacyClearChatHistory' => 'チャット履歴を消去',
			'common.privacyClearChatHistoryConfirm' => 'すべてのチャット履歴を消去してもよろしいですか？この操作は取り消せません。',
			'common.privacyLogoutAccountConfirm' => 'アカウントを削除してもよろしいですか？この操作によりアカウントとすべてのデータが永久に削除され、復元することはできません。',
			'common.privacySettings' => 'プライバシー設定',
			'common.searchSettings' => '検索設定',
			'common.allowSearchByAccount' => 'アカウントで検索を許可',
			'common.allowSearchByAccountDesc' => '他のユーザーがあなたのアカウントであなたを見つけることができます',
			'common.allowAddByPhone' => '電話番号で追加を許可',
			'common.allowAddByPhoneDesc' => '他のユーザーがあなたの電話番号で友達として追加できます',
			'common.allowAddByQR' => 'QRコードで追加を許可',
			'common.allowAddByQRDesc' => '他のユーザーがあなたのQRコードをスキャンして友達として追加できます',
			'common.statusSettings' => 'ステータス設定',
			'common.showOnlineStatus' => 'オンラインステータスを表示',
			'common.showOnlineStatusDesc' => 'オフにすると、友達はあなたのオンライン状態と最終ログイン時間を見ることができません。メッセージの配信には影響しません',
			'common.allowNearbyVisible' => '近くの人に表示',
			'common.dataSettings' => 'データ設定',
			'common.clearChatRecords' => 'チャット履歴を消去',
			'common.clearChatRecordsDesc' => 'すべてのチャット履歴を消去します。この操作は取り消せません',
			'common.deleteAccountAction' => 'アカウントを削除',
			'common.deleteAccountActionDesc' => 'アカウントとすべてのデータを完全に削除します。この操作は取り消せません',
			'common.chatHistoryCleared' => 'チャット履歴を消去しました',
			'common.chatDeleteMessage' => 'メッセージを削除',
			'common.chatCopy' => 'コピー',
			'common.chatSaveImage' => '画像を保存',
			'common.chatDeleteLocalOnly' => 'ローカルのみ削除',
			'common.chatDeleteFailed' => '削除に失敗しました',
			'common.chatNetworkErrorDeleteLocal' => 'ネットワーク接続に失敗しました。ローカルメッセージのみ削除しますか？',
			'common.chatDeleteConfirm' => 'このメッセージを削除してもよろしいですか？この操作は取り消せません。',
			'common.chatDeleteOnlyLocal' => '自分のみ削除、相手には表示されます',
			'common.chatDeleteAll' => 'すべてのユーザーのチャットから削除、取り消せません',
			'common.chatInitFailed' => 'チャットの初期化に失敗しました',
			'common.cameraShootFailed' => '撮影に失敗しました',
			'common.cameraCapture' => '撮影',
			'common.cameraModePhoto' => '写真',
			'common.cameraModeVideo' => '動画',
			'common.cameraRetake' => '撮り直す',
			'common.cameraUse' => '使用する',
			'common.cameraNoDevice' => '利用可能なカメラがありません',
			'common.avatarEditAvatar' => 'アバターを編集',
			'common.backgroundUseCustomColor' => 'カスタム色を使用',
			'common.backgroundOnlySolidColor' => '単色背景にのみ適用されます',
			'common.backgroundSelectColor' => '色を選択',
			'common.profileShareProfile' => 'プロフィールを共有',
			'common.tagClearAllConfirm' => 'すべてのタグを消去してもよろしいですか？',
			'common.tagClearAll' => 'すべて消去',
			'common.audioPlayFailed' => '再生に失敗しました',
			'common.forcedOfflineByDevice' => ({required Object device}) => 'デバイス【${device}】により強制ログアウトされました',
			'common.loadingTagDataFailed' => 'タグデータの読み込みに失敗しました',
			'common.pleaseEnterContent' => '内容を入力してください',
			'common.comingSoon' => '近日公開',
			'common.backgroundTransparency' => '背景の透明度',
			'common.defaultBackground' => 'デフォルト背景',
			'common.solidColorBackground' => '単色背景',
			'common.selectImageFailed' => '画像の選択に失敗しました',
			'common.locationSelectNotImplemented' => '位置選択機能は実装されていません',
			'common.selectLocationFailed' => '位置の選択に失敗しました',
			'common.sendCardNotImplemented' => '名刺送信機能は実装されていません',
			'common.voiceSendFailed' => '音声の送信に失敗しました',
			'common.featureNotImplemented' => 'この機能はまだ実装されていません',
			'common.sendCollectionNotImplemented' => 'コレクション送信機能は実装されていません',
			'common.fileOpenNotImplemented' => 'ファイルを開く機能は実装されていません',
			'common.fileShareNotImplemented' => 'ファイル共有機能は実装されていません',
			'common.retrySuccess' => 'リトライしました',
			'common.deleteSuccess' => '削除しました',
			'common.localDeleteSuccess' => 'ローカル削除に成功しました',
			'common.localDeleteFailed' => 'ローカル削除に失敗しました',
			'common.revokeSuccess' => '取り消しました',
			'common.editContentCannotBeEmpty' => '編集内容を空にすることはできません',
			'common.editSuccess' => '編集しました',
			'common.enabled' => '有効',
			'common.disabled' => '無効',
			'common.fontSizeSettingUpdated' => 'フォントサイズ設定を更新しました',
			'common.fontSizeSetting' => 'フォントサイズ設定',
			'common.fontTooSmallMayAffect' => 'フォントが小さすぎて読みやすさに影響する可能性があります',
			'common.dragSliderAdjustFontSize' => 'スライダーをドラッグしてフォントサイズを調整',
			'common.personalInfo' => '個人情報',
			'common.nicknameNotSet' => 'ニックネームが設定されていません',
			'common.basicInfo' => '基本情報',
			'common.contactInfo' => '連絡先情報',
			'common.editTags' => 'タグを編集',
			'common.quickActions' => 'クイックアクション',
			'common.noNewFriendRequests' => '現在新しい友達リクエストはありません',
			'common.pleaseEnterVerificationMessage' => '認証メッセージを入力してください',
			'common.unknownRegion' => '未知の地域',
			'common.noCommonGroups' => '共通のグループはありません',
			'common.noMoreInfo' => 'これ以上の情報はありません',
			'common.verificationMessage' => '認証メッセージ',
			'common.burnEnabledMessage' => ({required Object duration}) => 'オンにした後：メッセージは閲覧後 ${duration} で自動削除されます',
			'common.burnDisabledMessage' => 'オフにした後：メッセージは自動削除されません',
			'common.noGroupAnnouncement' => 'グループ公告はありません',
			'common.featureComingSoon' => '近日公開',
			'common.understood' => '了解しました',
			'common.noProblem' => '問題ありません',
			'common.onMyWay' => 'すぐに向かいます',
			'common.operationOptions' => '操作オプション',
			'common.copyTextContent' => 'テキストをコピー',
			'common.shareWithOtherFriends' => '他の友達と共有',
			'common.addTagsToFavorites' => 'コレクションにタグを追加',
			'common.addRemarkToFavorites' => 'コレクションに備考を追加',
			'common.deleteThisCollection' => 'このコレクションを削除',
			'common.changeSuccess' => '変更しました',
			'common.lengthOk' => '長さはOKです',
			'common.confirmNewPassword' => '新しいパスワードを確認',
			'common.validationPassed' => '検証に合格しました',
			'common.momentsContentHint' => '何か書く...',
			'common.momentsAddMedia' => 'メディアを追加',
			'common.momentsAllowUidsLabel' => '公開対象 UID リスト（カンマ区切り）',
			'common.momentsNoData' => 'モーメントはありません',
			'common.momentsDeleteConfirm' => 'このモーメントを削除しますか？',
			'common.momentsDeleteCommentConfirm' => 'このコメントを削除しますか？',
			'common.momentsNotFound' => 'モーメントが存在しないか、表示する権限がありません',
			'common.momentsContentOrMediaRequired' => '内容またはメディアを少なくとも1つ入力してください',
			'common.momentsPublishFailed' => '公開に失敗しました',
			'common.momentsAllowComment' => 'コメントを許可',
			'common.momentsNoComments' => 'コメントはありません',
			'common.momentsCommentFailed' => 'コメントの送信に失敗しました。後でもう一度お試しください',
			'common.momentsDeleteFailed' => '削除に失敗しました。後でもう一度お試しください',
			'common.momentsReportSubmitted' => '通報を送信しました',
			'common.momentsReportFailed' => '通報に失敗しました。後でもう一度お試しください',
			'common.momentReportReasonSpam' => 'スパム・広告',
			'common.momentReportReasonHarassment' => '嫌がらせ',
			'common.momentReportReasonPorn' => 'わいせつ',
			'common.momentReportReasonFraud' => '詐欺',
			'common.momentReportReasonInfringement' => '著作権侵害',
			'common.momentReportReasonOther' => 'その他',
			'common.momentReportReasonPrompt' => '理由を選択',
			'common.momentsLoadMoreComments' => 'コメントをさらに読み込む',
			'common.momentsUploadFailed' => 'メディアのアップロードに失敗しました。後でもう一度お試しください',
			'common.saveFailed' => '保存に失敗しました',
			'common.confirm' => '確認',
			'common.success' => '成功しました',
			'common.personalDisplay' => '個人表示',
			'common.personalSignature' => '署名',
			'common.personalBackground' => '個人背景',
			'common.expression' => 'スタンプ',
			'common.extendedInfo' => '拡張情報',
			'common.profession' => '職業',
			'common.shareFailed' => '共有に失敗しました',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => '${param} 形式のプロフィールをエクスポートし、クリップボードにコピーしました',
			'common.setRegion' => '地域を設定',
			'common.deleteOperationAbnormal' => '削除操作が異常です。もう一度お試しください',
			'common.revoking' => '取り消し中...',
			'common.editing' => '編集中...',
			'common.messageIdCannotBeEmpty' => 'メッセージIDが空です。操作を実行できません',
			'common.startRevokeMessageFlow' => 'メッセージ取り消しフローを開始',
			'common.revokeMessageTracking' => 'メッセージ取り消し追跡',
			'common.useNewActionMechanism' => '新しいアクションメカニズムを使用',
			'common.revokeMessageSendResult' => 'メッセージ取り消し送信結果',
			'common.revokeRequestSendComplete' => '取り消しリクエスト送信完了',
			'common.revokeFailed' => '取り消しに失敗しました',
			'common.revokeMessageException' => 'メッセージ取り消し例外',
			'common.revokeOperationAbnormal' => '取り消し操作が異常です',
			'common.startEditMessageFlow' => 'メッセージ編集フローを開始',
			'common.editMessageTracking' => 'メッセージ編集追跡',
			'common.newContent' => '新しいコンテンツ',
			'common.editMessageSendResult' => 'メッセージ編集送信結果',
			'common.editRequestSendComplete' => '編集リクエスト送信完了',
			'common.editFailed' => '編集に失敗しました',
			'common.editMessageException' => 'メッセージ編集例外',
			'common.editOperationAbnormal' => '編集操作が異常です',
			'common.error' => 'エラー',
			'common.cannotOpenWebpage' => 'ウェブページを開けません',
			'common.selectImageFailedWithError' => '画像の選択に失敗しました',
			'common.reactionAdded' => 'リアクションを追加しました',
			'common.reactionCancelled' => 'リアクションをキャンセルしました',
			'common.retryFailedPleaseCheckNetwork' => 'リトライに失敗しました。ネットワーク接続を確認してください',
			'common.retryAbnormal' => 'リトライが異常です',
			'common.deleteFailedPleaseTryAgain' => '削除に失敗しました。もう一度お試しください',
			'common.deleteFailedPleaseCheckNetwork' => '削除に失敗しました。ネットワーク接続を確認してください',
			'common.seconds' => 's',
			'common.settingFailedPleaseTryAgain' => '設定に失敗しました。もう一度お試しください',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => '部分的な削除成功：${success}成功、${fail}失敗',
			'common.recordingCancelled' => '録音がキャンセルされました',
			'common.pullOfflineMessagesFailed' => 'オフラインメッセージのプルに失敗しました',
			'common.pullOfflineMessagesAbnormal' => 'オフラインメッセージのプルが異常です',
			'common.logoutRequestFailedPleaseCheckNetwork' => 'ログアウトリクエストに失敗しました。ネットワーク接続を確認してください',
			'common.permissionOnlySupportAndroidAndIos' => '権限はAndroidとiOSのみサポートしています',
			'common.retryingSend' => '再送信中...',
			'common.quickReplyOk' => 'OK',
			'common.quickReplyOkThanks' => 'OK、ありがとう',
			'common.noDetailedInfo' => '自己紹介などの詳細情報が未設定です',
			'common.noNewRegisteredUsers' => '現在、新規登録ユーザーはいません 後でもう一度確認してください',
			'common.newRegisteredUsersTip' => 'ここには最近登録したユーザーが表示されます。友達として追加できます',
			'common.notificationFriendRequest' => '友達リクエスト',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName} さんが友達追加をリクエストしました',
			'common.notificationGroupInvite' => 'グループへの招待',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName} さんがグループ ${groupName} へ招待しました',
			'common.youRevokedMessage' => 'あなたがメッセージを取り消しました',
			'common.otherRevokedMessage' => '相手がメッセージを取り消しました',
			'common.networkFailureTryAgain' => 'ネットワークエラーです。もう一度お試しください！',
			'common.networkNotAvailable' => '現在ネットワークが利用できません。',
			'common.pleaseCheckNetworkConnection' => 'ネットワーク接続を確認してください。',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => 'お気に入りはまだありません。面白いメッセージを追加しましょう',
			'common.fontPreviewText' => 'これは本文です。ここで異なるフォントサイズの表示効果を確認できます。',
			'common.smaller' => 'より小さい',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => '現在：${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => '有効期限: ${time}',
			'common.groupAlbumCreateFailed' => '作成に失敗しました。後でもう一度お試しください',
			'common.groupAlbumDeleteTitle' => 'グループアルバムを削除',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => 'アルバム「${name}」を削除しますか？',
			'common.groupAlbumDeleted' => 'アルバムを削除しました',
			'common.groupAlbumDeleteFailed' => '削除に失敗しました。後でもう一度お試しください',
			'common.groupAlbumRenameFailed' => '変更に失敗しました。後でもう一度お試しください',
			'common.groupAlbumUploadTooltip' => '画像をアップロード',
			'common.groupAlbumDeleteTooltip' => 'アルバムを削除',
			'common.groupAlbumNoAlbum' => 'グループアルバムはありません',
			'common.groupAlbumPhotoReadFailed' => '画像の読み込みに失敗しました。もう一度お試しください',
			'common.groupAlbumPhotoUploaded' => '画像をアップロードしました',
			'common.groupAlbumPhotoUploadFailed' => '画像のアップロードに失敗しました。後でもう一度お試しください',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => '失敗した${count}枚を再アップロード',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '${success}枚アップロード、${fail}枚失敗',
			'common.groupAlbumCreateTooltip' => 'アルバムを作成',
			'common.groupAlbumPhotoBatchDeleteTitle' => '画像を一括削除',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => '選択した ${count} 枚の画像を削除しますか？',
			'common.groupAlbumPhotoDeleteFailed' => '削除に失敗しました。後でもう一度お試しください',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => '${count} 枚の画像を削除しました',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => '${success} 枚削除、${fail} 枚失敗',
			'common.groupAlbumPhotoDeleteTitle' => '画像を削除',
			'common.groupAlbumPhotoDeleteConfirm' => 'この画像を削除しますか？',
			'common.groupAlbumPhotoDeleted' => '画像を削除しました',
			'common.groupAlbumPhotoBatchDeleteTooltip' => '一括削除',
			'common.groupAlbumPhotoExitSelection' => '選択を終了',
			'common.groupAlbumPhotoOpenFailed' => '画像リンクを開けません',
			'common.groupAlbumPhotoNotFound' => '画像が存在しないか、削除されています',
			'common.groupAlbumPhotoOpenExternal' => 'アプリ内で開く',
			'common.groupAlbumPhotoCoverUpdated' => 'アルバムの表紙に設定しました',
			'common.groupAlbumPhotoCoverFailed' => '表紙の設定に失敗しました。後でもう一度お試しください',
			'common.groupAlbumPhotoNext' => '次へ',
			'common.groupAlbumPhotoResolution' => '解像度',
			'common.groupAlbumPhotoUploader' => '投稿者',
			'common.sectionDisplay' => '表示',
			'common.sectionTheme' => 'テーマ',
			'common.selectLanguage' => '言語を選択',
			'common.completionSuggestions' => '充実のヒント：',
			'common.sectionGeneral' => '一般',
			'common.sectionPrivacySecurity' => 'プライバシーとセキュリティ',
			'common.sectionHelpAbout' => 'ヘルプとアプリ情報',
			'common.msgOnlyVisibleToParties' => 'メッセージは送受信者のみ閲覧できます',
			'common.msgNotEncrypted' => 'メッセージは暗号化されていません',
			'common.unreadCount' => ({required Object count}) => '未読 ${count} 件',
			'common.durationMinutes' => ({required Object count}) => '${count}分',
			'common.durationSeconds' => ({required Object count}) => '${count} 秒',
			'common.rechargeAmountError' => '0.01元〜10000元の金額を入力してください',
			'common.rechargeSuccess' => 'チャージしました',
			'common.rechargeConfirm' => 'チャージを確認',
			'common.transactionHistory2' => '取引履歴',
			'common.noTransactionHistory' => '取引履歴はありません',
			'common.transactionTypeIncome' => 'チャージ',
			'common.transactionTypeExpense' => '利用',
			'common.sectionLoginCredentials' => 'ログイン情報',
			'common.channelInvitations' => 'チャンネルの招待',
			'common.acceptInvitationFailed' => '招待の承認に失敗しました',
			'common.rejectInvitationFailed' => '招待の辞退に失敗しました',
			'common.invitationAccepted' => '招待を承認しました',
			'common.invitationRejected' => '招待を辞退しました',
			'common.invitationStatusPending' => '承認待ち',
			'common.invitationStatusAccepted' => '承認済み',
			'common.invitationStatusRejected' => '辞退済み',
			'common.invitationStatusExpired' => '期限切れ',
			'common.invitationStatusCancelled' => 'キャンセル済み',
			'common.invitationStatusUnknown' => '不明',
			'common.noReceivedInvitations' => '受信した招待はありません',
			'common.noSentInvitations' => '送信した招待はありません',
			'common.processingDots' => '処理中...',
			'common.purchaseFailed' => '購入に失敗しました。後でもう一度お試しください',
			'common.purchaseSuccess' => '購入しました',
			'common.insufficientBalanceTitle' => '残高不足',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => '現在の残高は ${currency} ${balance}、支払い額は ${currency} ${price} です。チャージ後に購入してください。',
			'common.goRecharge' => 'チャージへ',
			'common.noOrders' => '注文はありません',
			'common.orderDetailLoadFailed' => '注文詳細の読み込みに失敗しました',
			'common.orderNoLabel' => ({required Object no}) => '注文番号: ${no}',
			'common.orderStatusCancelled' => 'キャンセル済み',
			'common.orderStatusUnknown' => '不明',
			'common.fileOpenFailed' => 'このファイルを開けません',
			'common.e2eeLocalBackup' => 'ローカルバックアップ',
			'common.e2eeLocalBackupDesc' => '暗号化バックアップをローカルまたはクラウドに書き出します',
			'common.e2eeDeleteKey' => 'キーを削除',
			'common.e2eeDeleteKeyDesc' => 'ローカルのキーを削除します（復元できません）',
			'common.e2eeCurrentKeyInfo' => '現在のキー情報',
			'common.e2eeE2EEEnabled' => 'エンドツーエンド暗号化が有効です',
			'common.e2eeNoKeyDetected' => 'E2EEキーが検出されませんでした',
			'common.e2eeNoKeyDesc' => 'まずキーペアを生成するか、バックアップから復元してください',
			'common.e2eeAboutTitle' => 'エンドツーエンド暗号化について',
			'common.e2eeInfoPoint1' => '• メッセージは送信前に暗号化され、サーバーは内容を閲覧できません',
			'common.e2eeInfoPoint2' => '• デバイスの変更やキーの削除後、古いメッセージは復号できない場合があります',
			'common.e2eeInfoPoint3' => '• データ損失を防ぐため、定期的にキーをバックアップしてください',
			'common.e2eeExportBackup' => 'バックアップを書き出す',
			'common.e2eeExportBackupDesc' => '暗号化バックアップを生成します',
			'common.e2eeImportBackup' => 'バックアップを読み込む',
			'common.e2eeImportBackupDesc' => 'バックアップファイルからキーを復元します',
			'common.e2eeGenerateKeyConfirm' => '新しいE2EEキーペアを生成しますか？',
			'common.e2eeWarnOldMessagesLost' => '• 古いメッセージは復号できなくなります',
			'common.e2eeWarnNeedNewBackup' => '• バックアップファイルを再作成する必要があります',
			'common.e2eeConfirmGenerate' => '生成',
			'common.aiPlaintextConfirmTitle' => 'AIアシスタントとの平文チャット',
			'common.aiPlaintextConfirmBody' => 'このチャットのメッセージと添付ファイルはエンドツーエンドで暗号化されず、サーバーが内容を参照できます。',
			'common.aiPlaintextConfirmNote' => '確認後もこの端末は確認を記憶し、相手の身元や鍵が変わると再度確認します。',
			'common.aiPlaintextConfirmOk' => '了解して送信',
			'common.aiPlaintextConfirmCancel' => 'キャンセル',
			'common.e2eeDeleteKeyConfirm' => '現在のキーを削除しますか？',
			'common.e2eeWarnCannotRestore' => '• 削除後に復元できません',
			'common.e2eeWarnAllMsgsLost' => '• すべてのE2EEメッセージが復号できなくなります',
			'common.e2eeConfirmDelete' => '削除',
			'common.e2eeKeyGeneratedSuccess' => 'キーを生成しました',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => 'デバイス ID: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => 'キー ID: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => '作成日時: ${time}',
			'common.e2eeImportantNote' => '重要なお知らせ',
			'common.e2eeWarnOldMayNotDecrypt' => '• 古いメッセージは復元できない場合があります',
			'common.e2eeSuggestBackupNow' => '• すぐにバックアップを書き出すことをお勧めします',
			'common.e2eeGoBackup' => 'バックアップへ',
			'common.e2eeKeyGenerateFailed' => 'キーの生成に失敗しました。もう一度お試しください',
			'common.e2eeKeyDeleted' => 'キーを削除しました',
			'common.e2eeDeleteFailed' => '削除に失敗しました。もう一度お試しください',
			'common.webFeatureNotification' => 'デスクトップ通知',
			'common.webFeatureNotificationDesc' => 'アプリを開いていなくても新着メッセージをお知らせ',
			'common.webQRConfirmOnPhone' => 'スマートフォンでログインを確認してください',
			'common.webQRLoginFailed' => 'ログインに失敗しました',
			'common.webQRLoginSuccess' => 'ログインしました',
			'common.webQRExpiresIn' => ({required Object seconds}) => 'あと ${seconds} 秒で期限切れ',
			'common.webQRStatusFailed' => 'ログインに失敗しました。もう一度お試しください',
			'common.webQRStatusSuccess' => '移動しています...',
			'common.webLoginEmptyError' => 'アカウントとパスワードを入力してください',
			'common.webQRGenerateFailed' => 'QRコードの生成に失敗しました',
			'common.webQRTokenInvalid' => 'ログイントークンが無効です',
			'common.e2eeErrNoRecipientKey' => '相手のデバイスキーを取得できません。メッセージは送信されませんでした',
			'common.e2eeDecryptFailed' => 'メッセージを復号できません',
			'common.e2eeDecryptFailedReasons' => 'このメッセージは復号できません。考えられる原因：',
			'common.e2eeDecryptReasonOtherDevice' => '• 別のデバイスでログインしている',
			'common.e2eeDecryptReasonKeyExpired' => '• デバイスキーの有効期限が切れている',
			'common.e2eeDecryptReasonDataCorrupt' => '• アプリのデータが破損している',
			'common.e2eeDecryptChooseSolution' => '解決方法を選択してください：',
			'common.e2eeDecryptRecreateHint' => 'ヒント：再作成後、相手はあなたの新しい鍵を取得し直す必要があります。変更中にまだ配信されていない暗号化メッセージは自動的に再送されない場合があります。メッセージ履歴には影響しません。',
			'common.e2eePeerKeyChanged' => '相手の安全番号が変更されました（アプリの再インストールや端末の変更による可能性があります）。セキュリティを重視する場合は、別の手段で相手の本人確認を行ってください。',
			'common.e2eeDecryptActionRecreateKey' => 'キーを再作成（推奨）',
			'common.e2eeDecryptActionRelogin' => '再度ログイン',
			'common.e2eeDecryptActionRemindLater' => '後で通知',
			'common.e2eeBackupExportTitle' => 'E2EEバックアップを書き出す',
			'common.e2eeBackupPwdCantRecover' => '• バックアップパスワードは復元できません。必ず保管してください！',
			'common.e2eeBackupStoreMultipleNote' => '• バックアップファイルは複数の安全な場所（メール、クラウド、USBメモリ）に保管することをお勧めします',
			'common.e2eeBackupPwdLabel' => 'バックアップパスワード *',
			'common.e2eeBackupPwdHint' => '12文字以上で、大文字・小文字・数字・記号を含めてください',
			'common.e2eeBackupConfirmPwdLabel' => 'パスワード（確認） *',
			'common.e2eeBackupConfirmPwdHint' => 'もう一度パスワードを入力',
			'common.e2eeBackupNoteLabel' => 'メモ（任意）',
			'common.e2eeBackupNoteHint' => '例：メイン端末のバックアップ - 2026年1月',
			'common.e2eeBackupPwdStrengthLabel' => 'パスワードの強度',
			'common.e2eeBackupPwdWeak' => '弱い - 複雑さを上げてください',
			'common.e2eeBackupPwdMedium' => '普通 - 長さか複雑さを上げてください',
			'common.e2eeBackupPwdStrong' => '強い - 使用可能',
			'common.e2eeBackupPwdVeryStrong' => '非常に強い - 安全',
			'common.e2eeBackupGenerateBtn' => 'バックアップファイルを生成',
			'common.e2eeBackupFileGenerated' => 'バックアップファイルを生成しました！',
			'common.e2eeBackupShareBtn' => 'メール/クラウドで共有',
			'common.e2eeBackupShareContent' => 'これは私のImboy E2EEキーのバックアップファイルです。大切に保管し、他人に共有しないでください。',
			'common.e2eeBackupErrPwdMismatch' => '入力したパスワードが一致しません',
			'common.e2eeBackupErrNoKeyData' => 'キーデータを取得できません',
			'common.e2eeBackupErrExportFailed' => '書き出しに失敗しました。もう一度お試しください',
			'common.e2eeBackupErrShareFailed' => '共有に失敗しました。もう一度お試しください',
			'common.e2eeBackupExportSuccessTitle' => 'バックアップの書き出し完了',
			'common.e2eeBackupExportSuccessBody' => 'E2EEキーのバックアップを生成しました。',
			'common.e2eeBackupImportantNoteColon' => '重要なお知らせ：',
			'common.e2eeBackupKeepSafe' => '• バックアップファイルとパスワードは大切に保管してください',
			'common.e2eeBackupStoreMultipleLoc' => '• 複数の安全な場所に保管することをお勧めします',
			'common.e2eeBackupPwdCantRecoverNote' => '• パスワードは復元できません。必ず保管してください',
			'common.e2eeBackupImportTitle' => 'E2EEバックアップを読み込む',
			'common.e2eeBackupImportGuide' => '読み込みの手順',
			'common.e2eeBackupImportReplaceKey' => '• 読み込み後、現在のE2EEキーは置き換えられます',
			'common.e2eeBackupImportTrustedSource' => '• バックアップファイルが信頼できる出典であることを確認してください',
			'common.e2eeBackupSelectFile' => 'バックアップファイルを選択',
			'common.e2eeBackupSelectFileHint' => 'タップしてバックアップファイルを選択 (.enc)',
			'common.e2eeBackupInfoTitle' => 'バックアップ情報',
			'common.e2eeBackupVersionLabel' => 'バージョン',
			'common.e2eeBackupAlgorithmLabel' => 'アルゴリズム',
			'common.e2eeBackupFileSizeLabel' => 'ファイルサイズ',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} バイト',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => 'ファイル：${name}',
			'common.e2eeBackupFileValid' => '✓ ファイル形式は有効です',
			'common.e2eeBackupImportPwdHint' => 'バックアップ作成時のパスワードを入力',
			'common.e2eeBackupImportBtn' => 'キーを読み込む',
			'common.e2eeBackupErrSelectFile' => 'ファイルの選択に失敗しました。もう一度お試しください',
			'common.e2eeBackupErrValidateFailed' => 'ファイルの検証に失敗しました。ファイル形式を確認してください',
			'common.e2eeBackupErrImportFailed' => '読み込みに失敗しました。パスワードが正しいか確認してください',
			'common.e2eeBackupImportSuccessTitle' => '読み込み完了',
			'common.e2eeBackupImportSuccessBody' => 'E2EEキーを復元しました！',
			'common.e2eeBackupImportSuccessNote' => '注意：このバックアップに含まれ、正常に保存されたグループセッションのみ、対応する履歴を読み取れます。1対1の鍵は端末間でバックアップされないため、個別チャットの履歴は復元できません。',
			'common.e2eeBackupHistoryGrantTitle' => '過去のグループ鍵を復元',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => 'この端末に ${count} 個のグループ鍵の復元を個別に許可し、それぞれの参加世代とメッセージ連番の範囲内だけで履歴を復号します。ID 鍵はすでに復元済みです。キャンセルするとこれらのグループ鍵は復元しません。',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => '過去のグループ鍵：${restored} 個を許可して復元、${omitted} 個を省略',
			'common.e2eeBackupErrAccountMismatch' => 'このバックアップは別のアカウントのものであるため、復元を拒否しました',
			'common.e2eeBackupErrStaleBackup' => 'このバックアップはこの端末で最後に復元したものより古いため（リプレイの疑い）、拒否しました',
			'common.e2eeBackupRestorePartialTitle' => '部分的に完了',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'E2EE 鍵は復元済み。グループ鍵の書き込みが中断されました（${written}/${total} 件完了）。同じバックアップを再インポートすると残りを安全に再開できます',
			'common.e2eeBackupSafetyNumberChangedNote' => '端末の識別鍵が変わったため、連絡先との安全番号が変化します。再確認してください',
			'common.e2eeBackupCreatedAtRow' => '作成日時',
			'common.e2eeBackupCloudUploadBtn' => 'クラウドにバックアップ',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => 'クラウドにバックアップしました（バージョン ${version}）',
			'common.e2eeBackupErrCloudUploadFailed' => 'クラウドバックアップに失敗しました。再試行してください',
			'common.e2eeBackupCloudRestoreTitle' => 'クラウドバックアップから復元',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => 'クラウドバックアップを検出しました（バージョン ${version}）',
			'common.e2eeBackupCloudRestoreBtn' => 'クラウドから復元',
			'common.e2eeBackupCloudRestoreConfirmNote' => '復元すると、この端末の現在の E2EE 鍵が上書きされます',
			'common.e2eeBackupCloudPwdHint' => 'バックアップのパスフレーズを入力してください',
			'common.e2eeBackupErrNoCloudBackup' => 'クラウドバックアップがありません',
			'common.e2eeBackupErrCloudPwd' => 'パスフレーズが間違っているか、バックアップが破損しています',
			'common.e2eeBackupErrCloudRestoreFailed' => 'クラウドからの復元に失敗しました。再試行してください',
			'common.e2eeBackupUrlImportTitle' => 'またはリンクからインポート',
			'common.e2eeBackupUrlImportHint' => 'バックアップファイルの URL を貼り付けてください（HTTPSのみ）。ダウンロード後に自動検証します',
			'common.e2eeBackupUrlFieldLabel' => 'バックアップファイルの URL',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => 'ダウンロードして検証',
			'common.e2eeBackupUrlDownloading' => 'ダウンロード中…',
			'common.e2eeBackupErrUrlInvalid' => 'URLが無効です、HTTPSのみ対応',
			'common.e2eeBackupErrUrlDownload' => 'ダウンロード失敗、URLとネットワークを確認してください',
			'common.e2eeBackupErrUrlTimeout' => 'ダウンロードがタイムアウトしました、再試行してください',
			'common.e2eeBackupErrUrlTls' => '安全な接続に失敗しました、サーバー証明書を検証できません',
			'common.e2eeBackupErrUrlHttp' => 'サーバーがエラーを返しました',
			'common.e2eeBackupErrUrlEmpty' => 'サーバーが空のコンテンツを返しました',
			'common.e2eeBackupErrUrlTooLarge' => 'ファイルが大きすぎます（10MB制限を超過）',
			'common.passwordEncryptFailed' => 'パスワードの暗号化に失敗しました',
			'common.initConfigTimeout' => '設定の取得がタイムアウトしました：ネットワーク接続またはサーバーの状態を確認してください',
			'common.initConfigNetworkError' => ({required Object code}) => 'ネットワークまたはサーバーの障害です (HTTP ${code})',
			'common.initConfigProtocolError' => 'サーバープロトコルに誤りがあります',
			'common.initConfigFetchFailed' => '設定の取得に失敗しました。ネットワーク接続を確認してください',
			'common.saveFailedRetry' => '保存に失敗しました。もう一度お試しください',
			'common.downloadFileNotFound' => 'ダウンロードファイルが存在しません。もう一度お試しください',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => 'ファイルの検証に失敗しました。再ダウンロード中 (${retry}/${max})',
			'common.downloadHashFailed' => 'ファイルの検証が複数回失敗しました。ネットワークを確認して再度お試しください',
			'common.buttonBackHome' => 'ホームへ',
			'common.featureNotEnabled' => 'この機能は現在利用できません',
			'common.featureDisabledName' => ({required Object name}) => '${name} 機能が無効のため、一時的に利用できません',
			'common.imageLoadFailed' => '読み込みに失敗しました',
			'common.loadFailedWithError' => ({required Object error}) => '読み込みに失敗しました: ${error}',
			'common.webAudioNotSupported' => 'Web版では音声メッセージの再生に対応していません',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => 'キーの作成に失敗しました: ${error}',
			'common.redPacket' => 'お年玉',
			'common.transfer' => '送金',
			'common.withdraw' => '出金',
			'common.redPacketSend' => 'お年玉を送る',
			'common.redPacketDetail' => 'お年玉の詳細',
			'common.transferSend' => '送金を開始',
			'common.greetingDefault' => '謹賀新年',
			'common.transferAmountYuan' => ({required Object amount}) => '送金金額：${amount} 元',
			'common.insufficientBalance' => '残高不足',
			'common.withdrawSuccess' => '出金しました',
			'common.withdrawConfirm' => '出金を確認',
			'common.withdrawFeeNotice' => '手数料と着金時間は実際の決済に準じます',
			'common.withdrawAmountError' => '0.01元以上の金額を入力してください',
			'common.withdrawAccountEmpty' => '出金先のアカウントを入力してください',
			'common.withdrawMethod' => '出金方法',
			'common.withdrawAmountLabel' => '出金金額',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => 'ウォレット残高 ￥${balance}',
			'common.withdrawAccountHintAlipay' => '出金先アカウント（メールアドレスまたは電話番号）',
			'common.withdrawAccountHintWechat' => '出金先アカウント（WeChat ID）',
			'common.withdrawAlipayFormatError' => '正しいAlipayのメールアドレスまたは電話番号を入力してください',
			'common.withdrawWechatFormatError' => '正しいWeChat ID（6〜20文字、英字始まり）を入力してください',
			'common.withdrawConfirmAmount' => ({required Object amount}) => '出金金額：￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => '出金方法：${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => '出金先アカウント：${account}',
			'common.showPassword' => 'パスワードを表示',
			'common.hidePassword' => 'パスワードを隠す',
			'common.turnOnFlashlight' => 'ライトを点ける',
			'common.turnOffFlashlight' => 'ライトを消す',
			'common.pauseScan' => 'スキャンを一時停止',
			'common.resumeScan' => 'スキャンを再開',
			'common.enterFullscreen' => '全画面表示にする',
			'common.exitFullscreen' => '全画面表示を終了',
			'common.developer' => '開発者',
			'common.fontSizeOptionSmall' => '小さめ',
			'common.fontSizeOptionNormal' => '標準',
			'common.fontSizeOptionMedium' => '中くらい',
			'common.fontSizeOptionLarge' => '大きめ',
			'common.fontSizeOptionExtraLarge' => 'かなり大きめ',
			'common.fontSizeOptionHuge' => '極大',
			'common.searchFailedRetry' => '検索に失敗しました。再試行してください',
			'common.searchDisabledTitle' => 'メッセージ検索は利用できません',
			'common.searchDisabledByEncryption' => 'エンドツーエンド暗号化が有効なため、サーバーはメッセージを読み取れず、全文検索は利用できません',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => 'サポートされていない動画形式のため、対応する動画URLが見つかりません',
			'common.amountMustPositive' => '金額は0より大きい値を入力してください',
			'common.answer' => '応答',
			'common.collapse' => '折りたたむ',
			'common.declineCall' => '拒否',
			'common.expandFull' => 'すべて表示',
			'common.justNow' => 'たった今',
			'common.me' => '自分',
			'common.minimize' => '最小化する',
			'common.noHistory' => '履歴はありません',
			'common.noNewRegisteredUsersTitle' => '新規登録ユーザーはいません',
			'common.reconnecting' => '接続が不安定です。再接続中…',
			'common.switchCamera' => 'カメラを切り替え',
			'common.timeDaysShort' => ({required Object count}) => '${count}日',
			'common.timeHoursShort' => ({required Object count}) => '${count}時間',
			'common.timeMinutesShort' => ({required Object count}) => '${count}分',
			'common.timeNowShort' => '今',
			'common.hoursAgo' => '時間前',
			'common.minutesAgo' => '分前',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count}人がグループチャットに参加しました',
			'common.f2fSecretCode' => '合言葉',
			'common.momentsHasFailedUploads' => 'アップロードに失敗したメディアがあります。再試行するか削除してから公開してください',
			'common.transferAccepted' => '受け取りました',
			'common.transferAmountLabel' => '送金金額',
			'common.transferConfirm' => '送金を確認',
			'common.transferDefaultRemark' => '友達へ送金',
			'common.transferMinAmountError' => '送金の最低金額は0.01元です',
			'common.transferPending' => '相手の確認待ち',
			'common.transferReceiving' => '受取処理中...',
			'common.transferRefunded' => '返金されました',
			'common.transferRemarkLabel' => '送金メモ',
			'common.transferTapToReceive' => 'タップして受け取る',
			'common.payReceiveSuccess' => '受取が完了しました！',
			'common.purchaseConfirming' => '支払いの確認中です。注文の状態は後ほどご確認ください',
			'common.enterAmount' => '金額を入力してください',
			'common.uploadPartialFailed' => ({required Object count}) => '${count}件のアップロードに失敗しました',
			'common.redPacketAmountTooSmall' => '合計金額は個数 × 0.01元以上にしてください',
			'common.redPacketBrand' => 'IMBoy お年玉',
			'common.redPacketCount' => 'お年玉の個数',
			'common.redPacketCountEmpty' => 'お年玉の個数を入力してください',
			'common.redPacketCountMin' => 'お年玉の個数は1以上にしてください',
			'common.redPacketCountUnit' => '個',
			'common.redPacketCurrentLucky' => '現在：ランダムお年玉',
			'common.redPacketCurrentNormal' => '現在：均等お年玉',
			'common.redPacketDialogSubtitle' => 'いいことありますように',
			'common.redPacketDialogTitle' => 'お年玉を贈ります',
			'common.redPacketFetchError' => 'お年玉の詳細取得でエラーが発生しました',
			'common.redPacketFetchFailed' => 'お年玉の詳細を取得できませんでした',
			'common.redPacketGreetingLabel' => 'メッセージ / 祝いの言葉',
			'common.redPacketNotFound' => 'お年玉が存在しないか、削除されました',
			'common.redPacketReceiverLabel' => ({required Object uid}) => 'ユーザー：${uid}',
			'common.redPacketSingleAmount' => '1個あたりの金額',
			'common.redPacketStuffLucky' => 'お年玉に金額を設定',
			'common.redPacketStuffNormal' => 'ウォレットから送る',
			'common.redPacketSwitchToLucky' => 'ランダムお年玉に変更',
			'common.redPacketSwitchToNormal' => '均等お年玉に変更',
			'common.redPacketTotalAmount' => '合計金額',
			'common.redPacketView' => 'お年玉を見る',
			'common.voiceSttConverting' => '認識中...',
			'common.voiceSttNotConfigured' => '文字起こし機能は未設定です',
			'common.voiceSttPreviewTitle' => '音声文字起こしプレビュー',
			'common.e2eeRecoveryKeyTitle' => 'リカバリーキー',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => 'リカバリーキーをコピーしました。${seconds}秒後にクリップボードから自動的に消去されます。すぐに保存してください',
			'common.e2eeErrAttachmentSeal' => '暗号化添付ファイルの封印に失敗したため、ファイルはアップロードされていません。後でもう一度お試しください',
			'common.e2eeErrForwardPlaintextTarget' => '転送先の会話はエンドツーエンド暗号化されていないため、暗号化添付ファイルを転送できません',
			'common.e2eeErrForwardUndecryptable' => '元の暗号化添付ファイルをこの端末で復号できませんでした。転送に失敗しました',
			'common.e2eeRetryFailedMessages' => '復号に失敗したメッセージを再試行',
			'common.e2eeRetryFailedDone' => ({required Object count}) => '復号に失敗したメッセージ ${count} 件を再試行しました',
			'common.e2eeRetryFailedNone' => '再試行が必要なメッセージはありません',
			'common.e2eeModeStandard' => '標準モード',
			'common.e2eeModeCompliance' => 'コンプライアンス暗号化',
			'common.e2eeModeStrict' => 'エンドツーエンド暗号化',
			'common.e2eeRecoveryKeySaveNote' => 'このリカバリーキーを今すぐ保存してください（スクリーンショットまたはパスワード管理ツールへ）。パスフレーズを忘れた場合、バックアップを復号する唯一の手段です。紛失するとバックアップは永久に復元できません。',
			'common.e2eeUseRecoveryKey' => 'リカバリーキーを生成（パスフレーズ忘れ時のバックアップ手段）',
			'common.e2eeErrPeerNotOnboarded' => '相手はまだどのデバイスでもログインしたことがないため、暗号化して送信できません。相手のログイン後にもう一度お試しください',
			'common.complianceKeyChangedTitle' => 'コンプライアンス監査キーが変更されました',
			'common.complianceKeyChangedActionConfirm' => 'ローテーションを承認',
			'common.complianceKeyChangedActionKeep' => '今は承認しない',
			'common.complianceKeyChangedBody' => 'サーバーから配信されたコンプライアンス監査の公開鍵が、ローカルの固定値と一致しません。これが管理者による意図的なキーローテーションであれば「ローテーションを承認」をタップしてください。そうでない場合は、暗号化メッセージの送信をやめ、管理者に確認してください。',
			'common.initConfigDecryptFailed' => '設定の復号に失敗しました：アプリとサーバーのセキュリティキーが一致しません。アプリを最新版に更新するか、管理者に連絡してください',
			'common.retry' => '再試行',
			'common.retrying' => '再試行中…',
			'common.denylistResultUnknown' => '操作結果が不明です。再試行する前にブロックリストを確認してください。',
			'common.denylistLocalNotSynced' => 'サーバーでは処理されましたが、ローカルの状態は同期されていません。',
			'common.friendConfirmResultUnknown' => '友達承認の結果は不明です。先に友達関係を確認してください。',
			'common.legacyUploadRecoveryTitle' => '添付ファイルの復元',
			'common.legacyUploadRecoveryBody' => '元のアップロード記録は保持されます。履歴を確認し、元のメッセージが未送信の場合に新しいメッセージとしてファイルを送信してください。',
			'common.legacyUploadSelectOriginal' => 'ファイルを選んで新しいメッセージを送信',
			'common.legacyUploadOutboxCheck' => 'メッセージは送信待ちの可能性があります。再送する前に履歴を確認してください。',
			'common.legacyUploadRecoveryMismatch' => '選択したファイルが一致しないか、復元できません。',
			'common.legacyUploadRecoveryContinues' => '添付ファイルを復元しました。元のメッセージの処理を続けます。',
			'common.legacyUploadReturnToOriginalPage' => 'アップロードが未完了です。元の画面でファイルを選び直して送信してください。',
			'common.f2fLocationRequired' => '位置情報の権限とサービスを有効にして、近くの友達と再試行してください。',
			'common.f2fMemberHint' => '友達のアイコンをタップしてプロフィールを表示し、友達を追加します。',
			'common.pleaseSelectLocation' => '場所を選択してください',
			'common.myLocation' => '現在地',
			'common.searchConversations' => '会話',
			'common.webpageLoadProblem' => 'ページの読み込み中に問題が発生しました。再試行してください。',
			'common.webReadOnlySettingsHint' => 'Webでは閲覧のみです。変更はアプリで行ってください。',
			'common.legacyUploadCheckLocal' => 'ローカルの送信状態を確認',
			'common.textTooLarge' => 'テキストが64 KiBを超えています。編集して再試行してください。',
			'common.e2eeBackupDeviceKeySyncPending' => 'ヒント: デバイス身元の同期がまだ完了していないため、このデバイスでは新しいメッセージを一時的に復号できない場合があります。再ログイン後に自動的に同期が完了します',
			'common.e2eeBackupSetupBlockedToast' => '先に鍵バックアップの設定を完了してください',
			'common.e2eeBackupSetupBody' => '復元パスフレーズを設定してクラウドバックアップをアップロードすると、機種変更や再インストール時に暗号化されたチャット履歴を復元できます。バックアップがない場合、過去のメッセージは新しいデバイスで復号できません。',
			'common.e2eeBackupSetupBusyHint' => 'この端末で暗号化しクラウドへアップロード中です。お待ちください。回線が不安定な場合は下の「後で」で先にスキップできます',
			'common.e2eeBackupSetupLater' => '後で行う（次回起動時にも再度案内します）',
			'common.e2eeBackupSetupLaterConfirmBody' => '設定をスキップすると、機種変更や再インストール後にこれらの暗号化チャット記録を復号・復元できません。次回起動時にも再度案内します。',
			'common.e2eeBackupSetupLaterConfirmLeave' => '設定しない',
			'common.e2eeBackupSetupLaterConfirmStay' => '設定を続ける',
			'common.e2eeBackupSetupLaterConfirmTitle' => 'バックアップ設定をスキップしますか？',
			'common.e2eeBackupSetupPostponedToast' => '後で行いました。次回起動時に再度案内します',
			'common.e2eeBackupSetupPwdHint' => '復元パスフレーズを自分で設定するか、下をタップしてランダムな復元キーを生成',
			'common.e2eeBackupSetupPwdTooShort' => 'パスフレーズは8文字以上にしてください',
			'common.e2eeBackupSetupSavedNote' => '復元パスフレーズはこの端末のセキュアストレージに保存されました。今後の鍵変更時には自動的に再利用されてバックアップが再アップロードされるため、再入力は不要です。',
			'common.e2eeBackupSetupSubmit' => '完了してクラウドバックアップをアップロード',
			'common.e2eeBackupSetupTimeoutToast' => 'アップロードがタイムアウトしました。ネットワークを確認して再試行するか、後で設定してください',
			'common.e2eeBackupSetupTitle' => '暗号化履歴を保護',
			'common.e2eeBackupSetupUploading' => 'アップロード中…',
			'common.e2eeBackupSetupWeakHint' => 'パスフレーズが短いです。12文字以上を推奨します。または下の「復元キーを生成」でランダムキーをご利用ください',
			'common.attachmentRecoveryUnavailable' => '元の添付ファイルを復元できませんでした。タスクは保持されます。',
			'common.attachmentRecoveryContinue' => '選択した添付ファイルを復元',
			'common.attachmentRecoveryCheckSubmission' => '元の画面で送信結果を確認してください。',
			'common.attachmentRecoveryReselect' => '元の画面でファイルを選び直してください。',
			'complaint.complaint' => '通報',
			'complaint.e2eeConsentTitle' => '暗号化メッセージの証拠を提出',
			'complaint.e2eeConsentBody' => 'このメッセージはエンドツーエンド暗号化されており、サーバーは内容を確認できません。抜粋を提出すると、選択した平文が審査員に開示されます。同意しますか？',
			'complaint.e2eeConsentSubmit' => '同意して証拠を提出',
			'complaint.e2eeConsentDecline' => '内容なしで通報のみ',
			'complaintReason.spam' => 'スパム',
			'complaintReason.harassment' => 'ハラスメント',
			'complaintReason.inappropriate' => '不適切な内容',
			'complaintReason.other' => 'その他',
			'contact.blocked' => 'ブロック済み',
			'contact.applyChanges' => '変更を適用するにはアプリを再起動してください',
			'contact.inputNewTag' => '新しいタグを入力...',
			'contact.denylist' => 'ブロックリスト',
			'contact.denylistEmpty' => 'ブロックリストは空です',
			'contact.favoriteGroupTagsEtc' => 'コレクション：人名、グループ名、タグなど',
			'contact.newFriend' => '新しい友達',
			'contact.recommendToFriend' => '友達に推薦する',
			'contact.remark' => '備考',
			'contact.remarksTags' => '備考とタグ',
			'contact.selectAGroup' => 'グループを選択',
			'contact.selectFriends' => '友達を選択',
			'contact.tags' => 'タグ',
			'contact.suggestedTags' => 'おすすめタグ',
			'contact.pleaseEnterRemark' => '備考名を入力してください',
			'contact.enterRemark' => '備考名を入力してください',
			'contact.pleaseEnterTags' => 'タグを入力してください',
			'contact.momentsVisibilityFriends' => '友達のみ',
			'contact.tagLengthExceeded' => ({required Object param}) => 'タグの長さは${param}文字を超えることはできません',
			'contact.maxTagsExceeded' => ({required Object param}) => '最大${param}個のタグを追加できます',
			'contact.selectedTags' => ({required Object param, required Object max}) => '選択したタグ (${param}/${max})',
			'contact.friendRequestSent' => '送信済み',
			'contact.channelMaxTagsCount' => 'タグは最大8個まで追加できます',
			'contact.tagInputHint' => 'タグを入力...',
			'customerService.actionDraftWarning' => '未送信のドラフトがあります。この操作を確認してもドラフトは送信されません。',
			'customerService.actionSendingWarning' => 'メッセージを送信中です。完了を待って確認してから操作してください。',
			'customerService.actionUnconfirmedWarning' => '未確認のメッセージがあります。先に結果を確認してください。現時点では会話の操作を送信できません。',
			'customerService.actionUploadingWarning' => '添付ファイルをアップロード中です。完了を待って確認してから操作してください。',
			'customerService.activeEmptyHint' => '受付待ちリストから対応を開始すると、会話がここに表示されます',
			'customerService.activeEmptyTitle' => '対応中の会話はありません',
			'customerService.attachAction' => '添付',
			'customerService.attachBinaryNoPreview' => 'バイナリコンテンツのため、プレビューは対応していません',
			'customerService.attachCancel' => '以降のアップロード手順を停止',
			'customerService.attachCancelled' => '添付ファイルはアップロード開始前にキャンセルされました',
			'customerService.attachConfirming' => 'アップロード済みファイルを確認中',
			'customerService.attachPreparing' => '添付ファイルを準備中',
			'customerService.attachPresigning' => 'アップロード権限を申請中',
			'customerService.attachPreviewTitle' => '添付ファイルプレビュー（企業セキュアチャネル）',
			'customerService.attachPreviewTruncated' => 'テキストの一部のみ表示しています。保存したファイルには完全な内容が含まれます。',
			'customerService.attachRetry' => '添付ファイルのアップロードを再試行',
			'customerService.attachSave' => 'ファイルを保存',
			'customerService.attachSaveFailed' => '保存に失敗しました。再試行できます。',
			'customerService.attachSaved' => 'ファイルを保存しました',
			'customerService.attachStatusUnavailable' => ({required Object size}) => '現在利用不可 · ${size}',
			'customerService.attachTooLarge' => '添付ファイルは空でなく、25 MiB以下である必要があります。',
			'customerService.attachUnknown' => 'アップロード結果は完全に確認されていません。自動再試行やメッセージ送信は行っていません。',
			'customerService.attachUnnamedFile' => '添付ファイル',
			'customerService.attachUnsupportedType' => 'このファイル形式は対応していません。別のファイルを選んでください',
			'customerService.attachUploadFailed' => '添付ファイルのアップロードに失敗しました。再試行してください',
			'customerService.attachUploadStopped' => 'アップロードが完了せず、以降の操作を停止しました。権限と会話状態を確認してから再度ファイルを選択してください。',
			'customerService.attachUploaded' => '添付ファイルをアップロードしました',
			'customerService.attachUploadedNotSent' => '添付ファイルはアップロード済みですが、メッセージの送信結果は未確認です。送信結果を確認してください。再アップロードはしないでください。',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => 'バイトをアップロード中: ${sent} / ${total}',
			'customerService.channelUnavailable' => 'メッセージチャネルは現在利用できません。サーバーによる会話バインドを待っています',
			'customerService.claimAction' => '対応開始',
			'customerService.claimConflict' => 'この会話は他のエージェントが対応を開始したか、状態が変化しました。最新のキューに更新しました',
			'customerService.claimFailed' => '対応開始に失敗しました。しばらくしてからもう一度お試しください',
			'customerService.claimForbidden' => 'エージェントは停止中のため、対応を開始できません',
			'customerService.claimOffboardingRequired' => '離職引き継ぎ中のため、現時点では対応を開始できません',
			'customerService.claimSuccess' => '対応を開始しました',
			'customerService.closeAction' => '会話をクローズ',
			'customerService.closeBody' => 'クローズ後、お客様に評価が案内され、会話は読み取り専用になります。',
			'customerService.closeConflict' => '会話の状態が変化しました。更新して確認してから再度実行してください。',
			'customerService.closeFailed' => 'クローズに失敗しました。しばらくしてからもう一度お試しください',
			'customerService.closeReasonLabel' => '理由（任意）',
			'customerService.closeReasonTooLong' => ({required Object max}) => '理由は${max}文字以内で入力してください',
			'customerService.closeSuccess' => '会話をクローズしました',
			'customerService.closeTitle' => 'クローズの確認',
			'customerService.closedEmptyHint' => 'クローズ済みの会話はここにアーカイブ表示されます',
			'customerService.closedEmptyTitle' => 'クローズ済みの会話はありません',
			'customerService.closedReadonly' => '会話はクローズ済み。内容は閲覧のみ可能',
			'customerService.countUnavailable' => '--',
			'customerService.entrySubtitle' => '受付待ちのカスタマー会話を取得して対応します',
			'customerService.entryTitle' => 'サポートワークスペース',
			'customerService.inputHint' => '返信内容を入力…',
			'customerService.loadFailedTitle' => '読み込みに失敗しました',
			'customerService.loadMoreFailed' => 'さらに読み込めませんでした。上にスワイプして再試行',
			'customerService.loadingMore' => 'さらに読み込み中…',
			'customerService.newMessagesJump' => '新着メッセージ · 最新を表示',
			'customerService.noMore' => 'これ以上ありません',
			'customerService.noSeatHint' => '有効なサポートエージェント枠がまだありません。企業管理者に有効化を依頼してください',
			'customerService.noSeatTitle' => '利用可能なエージェント枠がありません',
			'customerService.offboardingRequired' => '離職引き継ぎ中のため、会話の担当権は移管され、この会話は読み取り専用です',
			'customerService.offlineHint' => 'ネットワークを利用できません。確認してもう一度お試しください',
			'customerService.orgSelectorLabel' => '企業',
			'customerService.presenceAwayAction' => '離席にする',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 会話',
			'customerService.presenceMenuLabel' => 'エージェント状態',
			'customerService.presenceResumeAction' => '自動に戻す',
			'customerService.presenceStatusAway' => '離席',
			'customerService.presenceStatusBusy' => '取込中',
			'customerService.presenceStatusOffline' => 'オフライン',
			'customerService.presenceStatusOnline' => 'オンライン',
			'customerService.presenceUnavailable' => '状態を利用できません',
			'customerService.queuedEmptyHint' => '引き下げて更新すると、新しい会話がここに表示されます',
			'customerService.queuedEmptyTitle' => '受付待ちの会話はありません',
			'customerService.ratedReadonly' => '会話は評価されて終了しました。内容は閲覧のみ可能',
			'customerService.ratedTitle' => 'お客様が評価を完了しました',
			'customerService.ratingScoreLabel' => ({required Object score}) => 'お客様の評価: ${score} つ星',
			'customerService.ratingTimeLabel' => ({required Object time}) => '評価日時: ${time}',
			'customerService.ratingUnknownTitle' => '評価状態は不明',
			'customerService.readOnlySuspended' => 'エージェントが停止（suspend）されたため、メッセージチャネルは読み取り専用に切り替わり、バックグラウンド送受信は停止しました',
			'customerService.seatAtCapacity' => 'エージェント枠の同時上限に達しました（対応中会話が上限）。対応中の会話をクローズするか、管理者に容量調整を依頼してください',
			'customerService.seatDisabledNotice' => 'エージェント枠は無効です',
			'customerService.seatLabel' => 'エージェント',
			'customerService.seatSuspendedNotice' => 'エージェントが停止中のため、キューは閲覧のみ可能',
			'customerService.sendConflict' => '会話の状態が変化しました。最新の状態に更新しました',
			'customerService.sendFailed' => '送信に失敗しました。しばらくしてからもう一度お試しください',
			'customerService.sessionTitle' => 'サポート会話',
			'customerService.sourceLabel' => 'ソース',
			'customerService.sourceWidget' => 'ウェブ',
			'customerService.tabActive' => '対応中',
			'customerService.tabClosed' => 'クローズ済み',
			'customerService.tabQueued' => '受付待ち',
			'customerService.targetAvailable' => '転送可能',
			'customerService.targetBusy' => '取込中',
			'customerService.title' => 'サポートワークスペース',
			'customerService.transferAction' => '転送',
			'customerService.transferConfirmBody' => ({required Object name}) => '現在の会話を ${name} に引き継ぎますか？転送後、この会話の担当から外れます。',
			'customerService.transferConfirmTitle' => '転送の確認',
			'customerService.transferConflict' => '会話の状態が変化しました。更新して確認してから再度実行してください。',
			'customerService.transferEmpty' => '転送できる同じ企業のサポートエージェントがいません',
			'customerService.transferFailed' => '転送に失敗しました。しばらくしてからもう一度お試しください',
			'customerService.transferSuccess' => '転送しました',
			'customerService.transferTitle' => '同じ企業のエージェントへ転送',
			'customerService.transferredAway' => '会話は他のエージェントに引き継がれました。この会話はあなたには読み取り専用です',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '未読 ${n} 件',
			'customerService.visitorLabel' => 'お客様',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d}日 ${h}時間',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h}時間 ${m}分',
			'customerService.waitingJustNow' => 'たった今',
			'customerService.waitingMinutes' => ({required Object n}) => '${n}分',
			'customerService.waitingRatingTitle' => '会話はクローズ済み。お客様の評価を待っています',
			'customerService.governance.actionDone' => '操作が反映されました',
			'customerService.governance.actionFailed' => '操作に失敗しました。しばらくしてからもう一度お試しください',
			'customerService.governance.errorForbidden' => 'ガバナンス権限がありません: サポートガバナンスは企業のowner/adminのみ利用できます',
			'customerService.governance.errorLoadFailed' => '読み込みに失敗しました',
			'customerService.governance.errorNoDefaultWorkspace' => '企業にデフォルトワークスペースが設定されておらず、ガバナンスの範囲を確定できません',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg}（${code}）',
			'customerService.governance.limitAdjustAction' => '枠を調整',
			'customerService.governance.limitAdjustTitle' => 'エージェント枠を調整',
			'customerService.governance.limitAtCapacity' => '上限に達しました',
			'customerService.governance.limitCardTitle' => 'エージェント枠',
			'customerService.governance.limitClearAction' => '上限を解除（無制限）',
			'customerService.governance.limitInputLabel' => 'エージェント上限（正の整数。空欄=無制限）',
			'customerService.governance.limitInvalidInput' => '正の整数を入力してください',
			'customerService.governance.limitSaved' => '枠を更新しました',
			'customerService.governance.limitUnlimited' => '無制限',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} 枠',
			'customerService.governance.resumeAction' => 'エージェントを有効化',
			'customerService.governance.retry' => '再試行',
			'customerService.governance.scopeNote' => 'このページは企業ガバナンス面（owner/admin）です。サーバーの403が権限の最終判定です。',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 会話',
			'customerService.governance.seatEnabledBadge' => '有効',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => 'エージェント ${identity}',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => 'エージェント枠が上限です: ${used}/${limit} 使用中。エージェントを追加できません（seat_limit_exceeded）',
			'customerService.governance.seatLoadMore' => 'さらに読み込む',
			'customerService.governance.seatSuspendedBadge' => '停止中',
			'customerService.governance.seatsEmpty' => 'エージェント枠はまだありません',
			'customerService.governance.seatsSectionTitle' => 'エージェント枠',
			'customerService.governance.suspendAction' => 'エージェントを停止',
			'customerService.governance.suspendConfirmBody' => '停止中は新しい会話を開始できません。進行中の会話には影響せず、いつでも有効化できます。',
			'customerService.governance.suspendConfirmTitle' => 'このエージェントを停止しますか？',
			'customerService.governance.title' => 'サポートガバナンス',
			'discovery.findNearbyPeople' => '近くの人を探す',
			'discovery.moment' => 'モーメンツ',
			'discovery.nearbyPeopleExplain' => '近くのユーザーがあなたのプロフィールを表示してメッセージを送ることができます。これは新しい友達を見つけるのに役立つかもしれませんが、過度な注意を引く可能性もあります。いつでもプロフィールの共有を停止できます。\n電話番号は非表示になります。',
			'discovery.peopleNearby' => '近くの人',
			'discovery.scanResult' => 'スキャン結果',
			'discovery.myChannels' => 'マイチャンネル',
			'discovery.otherUsersCanFindMe' => '他のユーザーが検索で私を見つけることができます',
			'discovery.momentsDenyUidsLabel' => '除外対象 UID リスト（カンマ区切り）',
			'discovery.moments' => 'モーメンツ',
			'discovery.momentsWriteComment' => 'コメントを書く...',
			'discovery.momentsVisibility' => '公開範囲',
			'discovery.momentsVisibilityPublic' => '全員に公開',
			'discovery.momentsVisibilityPartial' => '一部の友達',
			'discovery.momentsVisibilityExclude' => '一部の友達を除外',
			'discovery.momentsDraftRestored' => '前回の未送信下書きを復元しました',
			'discovery.momentsFeedStale' => '通信エラーのため、キャッシュの内容を表示しています',
			'discovery.momentActionLike' => 'いいね',
			'discovery.momentActionCancelLike' => 'いいねを取り消す',
			'discovery.momentActionComment' => 'コメント',
			'discovery.momentActionDelete' => '削除',
			'discovery.momentActionReport' => '通報',
			'discovery.momentActionCancel' => 'キャンセル',
			'discovery.momentLikedBy' => ({required Object names}) => '${names}がいいねしました',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} 他${count}人がいいねしました',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count}人がいいねしました',
			'discovery.momentContentPlaceholder' => '今の思い...',
			'discovery.momentShowFull' => 'すべて表示',
			'discovery.momentCollapse' => '折りたたむ',
			'discovery.momentsDraftKeepTitle' => '下書きを保存しますか？',
			'discovery.momentsDraftKeepMessage' => '保存すれば次回編集を再開できます',
			'discovery.momentsDraftDiscard' => '破棄',
			'discovery.momentsDraftKeep' => '保存',
			'discovery.openChannel' => 'チャンネルを開く',
			'discovery.paidChannelLocked' => '有料チャンネルの内容はロックされています',
			'discovery.webQRScanned' => 'スキャン済み',
			'discovery.momentActionMore' => 'その他の操作',
			'discovery.momentAtCount' => ({required Object count}) => '${count}名',
			'discovery.momentAtReminded' => ({required Object name}) => '${name} さんに通知しました',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => '${name} 他${count}名に通知しました',
			'discovery.momentAtWho' => '誰に通知しますか？',
			'discovery.momentLocation' => '位置情報',
			'discovery.momentLocationNone' => '位置情報を表示しない',
			'enterpriseAnnouncements.title' => '企業のお知らせ',
			'enterpriseAnnouncements.nextPage' => '次のページ',
			'enterpriseApp.title' => '企業アプリ',
			'enterpriseApp.badgeAppDelegated' => 'アプリ代送',
			'enterpriseApp.badgeHumanDelegated' => '人がアプリ経由',
			'enterpriseApp.badgeSystemSent' => 'システム通知',
			'enterpriseApp.originTitle' => 'メッセージの出所',
			'enterpriseApp.originSenderApplication' => 'アプリによる代送（Application）',
			'enterpriseApp.originSenderHuman' => '人による代送（Human sender）',
			'enterpriseApp.originSenderSystem' => 'システム送信（System）',
			'enterpriseApp.originApplicationId' => ({required Object id}) => '送信元アプリ ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => '送信元システム ${id}',
			'enterpriseApp.originHosted' => '企業ホスト（個人チャットではありません）',
			'enterpriseApp.originLabelSender' => '送信元',
			'enterpriseApp.originLabelEncryption' => '暗号化',
			'enterpriseApp.originNonE2ee' => 'エンドツーエンド暗号化なし',
			'enterpriseApp.originE2ee' => 'エンドツーエンド暗号化（人による直接送信）',
			'enterpriseApp.originMismatchTitle' => '出所情報の不一致',
			'enterpriseApp.originMismatchHint' => 'このメッセージには企業アプリの出所とエンドツーエンド暗号化ペイロードが同時に存在します。暗号化されていない企業ホストのメッセージとして表示し、人の直接送信による暗号化メッセージとしては扱いません。',
			'enterpriseApp.originUnrecognized' => '出所マーカーを認識できません。暗号化なしとして表示します',
			'enterpriseApp.actionDetails' => '詳細',
			'enterpriseApp.cardLinkBadge' => 'リンクカード',
			'enterpriseApp.cardLinkOpen' => 'リンクを開く',
			'enterpriseApp.cardActionBadge' => '業務操作カード',
			'enterpriseApp.cardActionOpen' => '操作を実行',
			'enterpriseApp.cardActionUnavailable' => '実行できる操作はまだありません',
			'enterpriseApp.cardPayloadInvalid' => 'カードの内容を表示できません',
			'enterpriseApp.groupTitle' => '企業グループ',
			'enterpriseApp.groupArchivedBadge' => 'アーカイブ済み',
			'enterpriseApp.groupActionArchive' => 'アーカイブ',
			'enterpriseApp.groupArchiveTitle' => '企業グループをアーカイブ',
			'enterpriseApp.groupArchiveHint' => 'アーカイブは一方通行です。アーカイブ後はすべての企業 API から見えなくなり、元に戻せません。',
			'enterpriseApp.groupActionRename' => 'グループ名を変更',
			'enterpriseApp.groupRenameHint' => '新しいグループ名',
			'enterpriseApp.groupMembersTitle' => 'メンバーとロール',
			'enterpriseApp.groupRoleMember' => 'メンバー',
			'enterpriseApp.groupRoleGuest' => 'ゲスト',
			'enterpriseApp.groupRoleAdmin' => '管理者',
			'enterpriseApp.groupRoleOwner' => 'オーナー',
			'enterpriseApp.groupRoleViceOwner' => '副オーナー',
			'enterpriseApp.groupRoleOwnerLocked' => 'オーナーのロールは変更できず、アプリからも割り当てできません',
			'enterpriseApp.groupOverLimit' => 'メンバー数が1ページの上限を超えたため、読み込みを停止しました',
			'enterpriseApp.groupEmpty' => '企業グループはありません',
			'enterpriseApp.directoryTitle' => 'メンバー検索',
			'enterpriseApp.directoryHint' => '氏名または社員番号で検索',
			'enterpriseApp.directoryEmpty' => '該当するメンバーはいません',
			'enterpriseApp.directoryBounded' => '制限付きディレクトリ：ページ単位のみ、一括エクスポートはありません',
			'enterpriseApp.directoryLoadMore' => 'さらに読み込む',
			'enterpriseApp.directoryEnd' => '末尾です',
			'enterpriseApp.retentionTitle' => '添付ファイルの保持',
			'enterpriseApp.retentionUntil' => ({required Object time}) => '${time} まで保持',
			'enterpriseApp.holdNone' => '保留なし',
			'enterpriseApp.holdHeld' => '保留中',
			'enterpriseApp.holdReason' => ({required Object reason}) => '保留理由：${reason}',
			'enterpriseApp.purgeLive' => '未削除',
			'enterpriseApp.purgePurged' => '削除済み',
			'enterpriseApp.retentionNoDelete' => 'ガバナンス記録は削除できません',
			'enterpriseApp.retentionExtendOnly' => '保持期間は延長のみ可能で、短縮はできません',
			'enterpriseApp.purgeBlockedHold' => '保留が有効なため削除できません',
			'enterpriseApp.purgeBlockedRetention' => '保持期間が経過していないため削除できません',
			'enterpriseApp.purgeBlockedPurged' => '削除済みのため元に戻せません',
			'enterpriseApp.actionRetry' => '再試行',
			'enterpriseApp.actionSignIn' => '再ログイン',
			'enterpriseApp.error400Title' => 'リクエストが受け入れられません',
			'enterpriseApp.error400Hint' => '送信内容が要件を満たしていません。確認して再試行してください。',
			'enterpriseApp.error401Title' => 'ログインの有効期限切れ',
			'enterpriseApp.error401Hint' => '再度ログインしてからお試しください。',
			'enterpriseApp.error403Title' => '企業アプリが無効です',
			'enterpriseApp.error403Hint' => 'このアプリまたは所属企業が無効です。企業管理者にお問い合わせください。',
			'enterpriseApp.error403ScopeTitle' => '権限スコープが不足',
			'enterpriseApp.error403ScopeHint' => '現在の資格情報に、この操作に必要なスコープが付与されていません。',
			'enterpriseApp.error403BoundaryTitle' => '企業境界の外です',
			'enterpriseApp.error403BoundaryHint' => 'このリソースは現在のアプリの企業またはワークスペースに属していません。',
			'enterpriseApp.error404Title' => 'リソースが存在しません',
			'enterpriseApp.error404Hint' => 'リソースが存在しないか、アクセス可能な企業範囲の外にあります。',
			'enterpriseApp.error409Title' => '操作の競合',
			'enterpriseApp.error409Hint' => '重複送信か状態が変化しています。再読み込みして再試行してください。',
			'enterpriseApp.error422IdentityTitle' => 'ID が未マッピング',
			'enterpriseApp.error422IdentityHint' => 'このメンバーは企業の外部 ID をまだ紐付けていません。先に紐付けしてください。',
			'enterpriseApp.error429Title' => 'リクエストが多すぎます',
			'enterpriseApp.error429Hint' => '企業 API のレート制限に達しました。しばらくしてからお試しください。',
			'enterpriseApp.error500Title' => 'サービス内部エラー',
			'enterpriseApp.error500Hint' => 'サービスが一時的に異常です。後でもう一度お試しください。',
			'enterpriseApp.error503Title' => 'サービス利用不可',
			'enterpriseApp.error503Hint' => '企業サービスのセキュリティゲートが閉じています。後でもう一度お試しください。',
			'enterpriseApp.errorUnboundTitle' => 'このビルドには企業チャネルが未接続です',
			'enterpriseApp.errorUnboundHint' => '企業ガバナンス API にはシステムレベルの Root 認証情報が必要で、クライアントには組み込まれません。デプロイ担当者がチャネルを接続してください。',
			'enterpriseApp.errorNetworkTitle' => 'ネットワーク利用不可',
			'enterpriseApp.errorNetworkHint' => '接続を確認して再試行してください。',
			'enterpriseApp.errorUnknownTitle' => '不明な結果',
			'enterpriseApp.errorUnknownHint' => 'サービスが不明な結果を返しました。後でもう一度お試しください。',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => '企業ワークスペースに接続中…',
			'enterpriseOa.statusErrorTitle' => 'OA を読み込めません',
			'enterpriseOa.statusErrorHint' => 'ネットワークエラーまたはサービスが一時的に利用できません。後でもう一度お試しください。',
			'enterpriseOa.statusExpiredTitle' => 'ログインの有効期限切れ',
			'enterpriseOa.statusExpiredHint' => 'OA シングルサインオンのコードが期限切れか、すでに使用されました。再度ログインしてください。',
			'enterpriseOa.statusLoggedOutTitle' => 'OA からログアウトしました',
			'enterpriseOa.statusLoggedOutHint' => 'OA セッションが終了しました。再度シングルサインオンが必要です。',
			'enterpriseOa.statusMismatchTitle' => '企業 OA 外への遷移をブロックしました',
			'enterpriseOa.statusMismatchHint' => '許可されていないアドレスへの遷移を検出したため、アカウント保護のため読み込みを停止しました。',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => 'ブロック：${host}',
			'enterpriseOa.statusOa401Title' => 'OA セッションが無効です',
			'enterpriseOa.statusOa401Hint' => 'OA サービスが未承認を返しました。再度ログインしてください。',
			'enterpriseOa.actionRetry' => '再試行',
			'enterpriseOa.actionRestartSso' => '再ログイン',
			'enterpriseOa.webviewSlotHint' => 'OA ページコンテナ（W3 で統合）',
			'enterpriseOa.badgeDelegated' => 'OA 代送',
			'enterpriseOa.markerNoE2ee' => '企業管理 · エンドツーエンド暗号化なし',
			'enterpriseOa.senderVia' => ({required Object origin}) => '${origin} 経由で送信',
			'enterpriseOa.ssoIssuing' => 'シングルサインオンコードを取得中…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => 'コードの有効期限は残り ${seconds} 秒です。早めにログインしてください。',
			'enterpriseOa.workbenchTitle' => 'ワークベンチ',
			'enterpriseOa.inboundTitle' => 'OA ID でログイン',
			'enterpriseOa.startInbound' => 'OA で本人確認',
			'enterpriseOa.accountChoice' => '既存の IMBoy アカウントを連携するか、新規作成を明示的に選択してください。',
			'enterpriseOa.confirmLink' => '現在のアカウントとの連携を確認',
			'enterpriseOa.useExistingAccount' => '既存の IMBoy アカウントにログイン',
			'enterpriseOa.confirmCreate' => '新しい IMBoy アカウントの作成を確認',
			'enterpriseOa.apps' => 'アプリ',
			'enterpriseOa.ssoInboundTitle' => '外部アカウントでログイン',
			'enterpriseOa.ssoStartInbound' => '企業アカウントでログイン',
			'error.restartRequired' => 'アプリの再起動が必要です',
			'error.pleaseCheckNetwork' => 'ネットワーク設定を確認してください。',
			'error.networkTroubleshootingStep1' => '1. スマートフォンの設定を開き、Wi-Fiスイッチをオンにします。',
			'error.networkTroubleshootingStep2' => '2. スマートフォンの設定 - 一般 - モバイルデータ通信を開き、モバイルデータ通信スイッチをオンにします。',
			'error.networkTroubleshootingStep3' => '3. まだネットワークに接続できない場合、スマートフォンが接続しているWi-Fiがインターネットにアクセスできるかどうかを確認するか、ネットワーク事業者にお問い合わせください。',
			'error.suggestCheckNetwork' => 'ネットワーク設定を確認することをお勧めします。',
			'error.e2eeErrTimeout' => '暗号化がタイムアウトしました。ネットワーク接続を確認して再度お試しください',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => 'ネットワークエラーのため暗号化に失敗しました。メッセージは送信されませんでした',
			'error.e2eeErrPolicyNotReady' => 'エンドツーエンド暗号化のポリシーがまだ準備できていません。後でもう一度お試しください',
			'error.liveRoomTitleRequired' => 'タイトルを入力してください',
			'group.enterSameGroup' => '近くの友達と同じグループチャットに入る',
			'group.enterTheGroup' => 'このグループに入る',
			'group.groupAlias' => 'グループ内のニックネーム',
			'group.groupAlbum' => 'グループアルバム',
			'group.groupDissolve' => 'グループを解散',
			'group.groupLeave' => 'グループを退出',
			'group.groupMembers' => 'グループメンバー',
			'group.groupName' => 'グループ名',
			'group.mutualGroupsWithHer' => '相手との共通グループチャット',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => 'ゲスト',
			'group.setAdmin' => '管理者に設定',
			'group.selectGroup' => 'グループチャットを選択',
			'group.sureToDissolveGroup' => 'このグループを解散してもよろしいですか？',
			'group.sureToLeaveGroup' => 'このグループを退出してもよろしいですか？',
			'group.groupAlbumNameHint' => 'アルバム名を入力',
			'group.groupAlbumRenameTitle' => 'アルバムの名前を変更',
			'group.groupAlbumRenamed' => 'アルバム名を変更しました',
			'group.groupAlbumUnnamed' => '無題のアルバム',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '${count} 枚の画像',
			'group.groupAlbumPhotoIdMissing' => '画像IDがありません。詳細を表示できません',
			'group.groupAlbumPhotoListTitle' => 'アルバムの画像',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '${count} 件選択中',
			'group.groupAlbumPhotoEmpty' => '画像はありません',
			'group.groupAlbumPhotoUrlMissing' => '画像のアドレスが見つかりません。開けません',
			'group.groupAlbumPhotoUrlInvalid' => '画像のアドレスが無効です',
			'group.groupAlbumPhotoDetailTitle' => '画像の詳細',
			'group.groupAlbumPhotoSetCover' => '表紙に設定',
			'group.groupAlbumPhotoPrev' => '前へ',
			'group.groupAlbumPhotoLikeCount' => 'いいね数',
			'group.groupAlbumPhotoCommentCount' => 'コメント数',
			'group.groupAlbumPhotoMyLike' => '自分のいいね',
			'group.groupAlbumPhotoIdLabel' => '画像ID',
			'group.e2eeKeyManagement' => 'E2EEキー管理',
			'group.e2eeKeyManagementSubtitle' => 'エンドツーエンド暗号キーのバックアップ、復元、管理',
			'group.e2eeTitle' => 'エンドツーエンド暗号化',
			'group.e2eeEnableConfirm' => '有効にすると、グループのメッセージはエンドツーエンドで暗号化され、メンバーの端末でのみ復号できます。この操作は取り消せません。有効にしますか？',
			'group.enterGroupChat' => 'グループチャットに入る',
			'group.groupCreated' => 'グループチャットを作成しました',
			'group.groupCreatedSuccess' => 'グループチャットを作成しました。グループ情報を設定するか、そのまま入ることができます',
			'group.groupInfo' => 'グループ情報',
			'group.groupMemberRoleLabel' => 'メンバー',
			'group.moreActions' => 'その他の操作',
			'group.noMemberWithRole' => ({required Object roleName}) => '${roleName}はいません',
			'group.perfectionGroupInfo' => 'グループ情報を設定',
			'group.touchContactAddMember' => '連絡先をタップしてグループメンバーに追加',
			'group.transferAndLeave' => '譲渡して退出的',
			'group.sureToTransferAndLeave' => '譲渡するとグループを退出し、オーナー権限を失います。続行しますか？',
			'group.transferredButLeaveFailed' => 'オーナーは譲渡されましたが、退出に失敗しました。もう一度お試しください',
			'group.noEligibleSuccessor' => '譲渡できるメンバーがいません',
			'group.searchLoadedMembers' => '読み込み済みのメンバーのみ検索',
			'groupCategory.title' => 'グループカテゴリ',
			'groupCategory.createCategory' => 'カテゴリを作成',
			'groupCategory.categoryName' => 'カテゴリ名',
			'groupCategory.noCategory' => 'カテゴリはありません',
			'groupCategory.deleteCategory' => 'カテゴリを削除',
			'groupCategory.deleteCategoryConfirm' => 'このカテゴリを削除しますか？グループは削除されません。',
			'groupCategory.categoryDeleted' => 'カテゴリを削除しました',
			'groupCategory.renameCategory' => 'カテゴリの名前を変更',
			'groupCategory.categoryRenamed' => 'カテゴリの名前を変更しました',
			'groupCategory.renameFailed' => '名前の変更に失敗しました。もう一度お試しください',
			'groupCategory.deleteFailed' => '削除に失敗しました。もう一度お試しください',
			'groupCategory.categoryDetailTip' => 'このカテゴリのグループは、グループリストの「カテゴリに移動」から管理できます',
			'groupDiscovery.title' => 'グループを見つける',
			'groupDiscovery.searchHint' => '公開グループを検索',
			'groupDiscovery.allCategories' => 'すべて',
			'groupDiscovery.sortPopular' => '人気',
			'groupDiscovery.sortNewest' => '新着',
			'groupDiscovery.emptyTitle' => '公開グループはまだありません。後でもう一度ご覧ください',
			'groupDiscovery.searchEmpty' => '一致する公開グループがありません',
			'groupList.attrAll' => 'すべて',
			'groupList.attrOwner' => '作成済み',
			'groupList.attrManager' => '管理中',
			'groupList.attrJoin' => '参加中',
			'groupList.refresh' => '更新',
			'groupSchedule.title' => 'グループスケジュール',
			'groupSchedule.createSchedule' => 'スケジュールを作成',
			'groupSchedule.scheduleTitle' => 'スケジュール名',
			'groupSchedule.selectDate' => '日付を選択',
			'groupSchedule.selectTime' => '時刻を選択',
			'groupSchedule.location' => '場所',
			'groupSchedule.noSchedule' => 'スケジュールはありません',
			'groupSchedule.startTime' => '開始時刻',
			'groupSchedule.endTime' => '終了時刻',
			'groupSchedule.participants' => '参加者数',
			'groupSchedule.statusCancelled' => 'キャンセル済み',
			'groupSchedule.statusInProgress' => '進行中',
			'groupSchedule.statusNotStarted' => '未開始',
			'groupSchedule.statusEnded' => '終了',
			'groupSchedule.cancelSuccess' => 'スケジュールをキャンセルしました',
			'groupSchedule.cancelFailed' => 'キャンセルに失敗しました。後でもう一度お試しください',
			'groupSchedule.confirmAttend' => '参加する',
			'groupSchedule.declineAttend' => '参加しない',
			'groupSchedule.cancelSchedule' => 'スケジュールをキャンセル',
			'groupSchedule.scheduleIdMissing' => 'スケジュールIDがありません。詳細を表示できません',
			'groupSchedule.untitledSchedule' => '無題の予定',
			'groupSchedule.cardViewAndAttend' => '詳細を見て参加を確認',
			'groupSchedule.allParticipants' => ({required Object count}) => '全参加者（${count}）',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total} 人が参加',
			'groupSchedule.cardViewDetail' => '詳細を表示',
			'groupSchedule.collapseParticipants' => '折りたたむ',
			'groupSchedule.duration' => ({required Object minutes}) => '約${minutes}分',
			'groupSchedule.hintToday' => '今日',
			'groupSchedule.hintTomorrow' => '明日',
			'groupSchedule.organizer' => '主催者',
			'groupSchedule.participantAttending' => '参加済み',
			'groupSchedule.participantDeclined' => '辞退',
			'groupSchedule.participantPending' => '未回答',
			'groupSchedule.remindBefore' => ({required Object minutes}) => '開始${minutes}分前に通知',
			'groupSchedule.sectionLater' => 'それ以降',
			'groupSchedule.sectionThisWeek' => '今週',
			'groupSchedule.sectionToday' => '今日',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => '${hint} ${time} 開始',
			'groupTag.title' => 'グループタグ',
			'groupTag.addTag' => 'タグを追加',
			'groupTag.tagName' => 'タグ名',
			'groupTag.noTag' => 'タグはありません',
			'groupTag.removeTitle' => 'タグを削除',
			'groupTag.removeConfirm' => 'このタグを削除しますか？',
			'groupTask.title' => 'ToDo',
			'groupTask.createTask' => 'ToDoを作成',
			'groupTask.editTask' => 'ToDoを編集',
			'groupTask.taskTitle' => 'ToDo名',
			'groupTask.taskDescription' => 'ToDoの説明',
			'groupTask.deadline' => '期限',
			'groupTask.noDeadline' => '期限なし',
			'groupTask.noTask' => 'ToDoはありません',
			'groupTask.all' => 'すべて',
			'groupTask.pending' => '未完了',
			'groupTask.completed' => '完了',
			'groupTask.taskSubmitted' => 'ToDoを提出しました',
			'groupTask.submitTask' => 'ToDoを提出',
			'groupTask.overdue' => '期限切れ',
			'groupTask.daysLeft' => ({required Object days}) => 'あと ${days} 日',
			'groupTask.hoursLeft' => ({required Object hours}) => 'あと ${hours} 時間',
			'groupTask.dueSoon' => '期限が迫っています',
			'groupTask.submitFailed' => '提出に失敗しました。後でもう一度お試しください',
			'groupTask.pendingReview' => '審査待ち',
			'groupTask.taskIdMissing' => 'ToDoIDがありません。詳細を表示できません',
			'groupTask.taskIdMissingSubmit' => 'ToDoIDがありません。提出できません',
			'groupTask.publishedAt' => ({required Object time}) => '${time} に公開',
			'groupTask.completedAt' => ({required Object time}) => '${time} に完了',
			'groupVote.title' => 'グループ投票',
			'groupVote.createVote' => '投票を作成',
			'groupVote.voteTitle' => '投票タイトル',
			'groupVote.noVote' => '投票はありません',
			'groupVote.voteEnded' => '投票は終了しました',
			'groupVote.totalVotes' => ({required Object count}) => '計 ${count} 票',
			'groupVote.voteSuccess' => '投票しました',
			'groupVote.cancelVoteSuccess' => '投票を取り消しました',
			'groupVote.eachOptionPerLine' => '1行に1つの選択肢',
			'groupVote.statusInProgress' => '進行中',
			'groupVote.updateVote' => '投票を更新',
			'groupVote.cancelMyVote' => '自分の投票を取り消す',
			'groupVote.voteIdMissing' => '投票IDがありません。詳細を表示できません',
			'groupVote.participantCount' => ({required Object count}) => '参加者数: ${count}',
			'groupVote.singleChoice' => '単一選択',
			'groupVote.multipleChoice' => '複数選択',
			'groupVote.endVote' => '投票を終了',
			'groupVote.alreadyVoted' => '投票済み',
			'groupVote.selectedCount' => ({required Object count}) => '${count} 件を選択中',
			'groupVote.voteCount' => ({required Object count}) => '${count} 票',
			'main.totalAssets' => '総資産',
			'main.album' => 'フォト',
			'main.appSize' => 'アプリサイズ',
			'main.arSa' => 'アラビア語（サウジアラビア）',
			'main.audio' => 'オーディオ',
			'main.barcodeFound' => 'バーコードが見つかりました！',
			'main.botQianFan' => '千帆ボット',
			'main.liveRoomWhipLabel' => 'WHIP 配信アドレス',
			'main.liveRoomWhepLabel' => 'WHEP 受信アドレス',
			'main.cache' => 'キャッシュ',
			'main.camera' => 'カメラ',
			'main.changeParam' => ({required Object param}) => '${param}を変更',
			'main.chooseFromAlbum' => 'アルバムから選択',
			'main.clean' => 'クリーンアップ',
			'main.codeSentToParam' => ({required Object param}) => '認証コードを${param}に送信しました',
			'main.collected' => 'お気に入りに追加済み',
			'main.completed' => '完了',
			'main.copied' => 'コピーしました',
			'main.darkModel' => 'ダークモード',
			'main.deDd' => 'ドイツ語（ドイツ）',
			'main.disable' => '無効',
			'main.enUs' => 'アメリカ英語',
			'main.enable' => '有効',
			'main.expired' => '期限切れ',
			'main.e2eeCollectRotating' => '鍵のローテーション中です。しばらくしてからもう一度お試しください',
			'main.e2eeCollectUnsupported' => 'サーバーがエンドツーエンド暗号化のお気に入りに未対応です。サーバーをアップグレードしてください',
			'main.favorites' => 'コレクション',
			'main.female' => '女性',
			'main.followSystem' => 'システムに従う',
			'main.frFr' => 'フランス語（フランス）',
			'main.from' => '送信元',
			'main.good' => 'とても良い',
			'main.hangup' => '切断',
			'main.iAm' => '私は',
			'main.itIt' => 'イタリア語（イタリア）',
			'main.jaJp' => '日本語（日本）',
			'main.keepSecret' => '非公開',
			'main.lastActiveTime' => '最終アクティブ時間',
			'main.lastSeenHide' => 'オンラインステータスを非表示',
			'main.lastSeenNever' => '一度もオンラインではない',
			'main.lastSeenWeeksAgo' => ({required Object param}) => '${param}週間前',
			'main.lastSeenExactTime' => ({required Object param}) => '最終オンライン ${param}',
			'main.licenseAgreement' => '《ソフトウェアライセンスおよびサービス契約》',
			'main.loudspeaker' => 'スピーカー',
			'main.makeYourselfInvisible' => '自分を見えなくする',
			'main.makeYourselfVisible' => '自分を見えるようにする',
			'main.male' => '男性',
			'main.manage' => '運営',
			'main.markStar' => 'コレクションに追加',
			'main.multiSelect' => '複数選択',
			'main.myFavorites' => 'マイコレクション',
			'main.myLive' => 'マイライブ',
			'main.name' => '名前',
			'main.numUnit' => ({required Object param}) => '${param}個',
			'main.openInBrowser' => 'ブラウザで開く',
			'main.or' => 'または',
			'main.otherParty' => '相手',
			'main.packageSize' => 'パッケージサイズ',
			'main.peerHasHungUp' => '相手が切断しました',
			'main.play' => '再生',
			'main.pleaseInputParam' => ({required Object param}) => '${param}を入力してください',
			'main.pleaseSelect' => '選択してください',
			'main.quote' => '引用する',
			'main.recentlyUsed' => '最近',
			'main.releaseEnd' => '指を離して終了',
			'main.memberDetail' => 'メンバー詳細',
			'main.replied' => '返信しました',
			'main.ringing' => '呼び出し中...',
			'main.ruRu' => 'ロシア語（ロシア）',
			'main.selectedCount' => ({required Object count}) => '選択済み (${count})',
			'main.selected' => '選択済み',
			'main.sent' => '送信済み',
			'main.sentByMe' => '自分',
			'main.setParam' => ({required Object param}) => '${param}を設定',
			'main.setting' => '設定',
			'main.siginQ' => '既にアカウントをお持ちですか？',
			'main.source' => 'ソース',
			'main.speakingTooShort' => '録音時間が短すぎます',
			'main.speed' => '速度:',
			'main.stillNeeded' => 'あと',
			'main.storageSpace' => 'ストレージ容量',
			'main.text' => 'テキスト',
			'main.thisWeek' => '今週',
			'main.titleMine' => 'マイページ',
			'main.tooBad' => '最悪',
			'main.tryAgainQ' => 'もう一度試しますか？',
			'main.type' => 'タイプ',
			'main.unanswered' => '未応答',
			'main.unnamed' => '名前なし',
			'main.usedSpace' => '使用済み容量',
			'main.you' => 'あなた',
			'main.zhCn' => '簡体字中国語',
			'main.zhHant' => '繁体字中国語',
			'main.bound' => '登録済み',
			'main.correct' => '正しい',
			'main.pendingInput' => '入力待ち',
			'main.lengthCheck' => '長さチェック',
			'main.bugReport' => 'バグ報告',
			'main.deleting' => '削除中...',
			'main.publish' => '公開',
			'main.privacyPolicy' => 'プライバシーポリシー',
			'main.termsOfService' => '利用規約',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => 'システムデフォルト',
			'main.gradientBlue' => 'グラデーションブルー',
			'main.gradientPurple' => 'グラデーションパープル',
			'main.copiedToClipboard' => 'クリップボードにコピーしました',
			'main.destroyTime' => '削除時間',
			'main.previewEffect' => 'プレビュー効果',
			'main.thisIsTitleText' => 'これはタイトルテキストです',
			'main.thisIsAuxiliaryText' => 'これは補助テキストです',
			'main.toBeCompleted' => '未完了',
			'main.availableCount' => '選択可能',
			'main.mostUsed' => '最も使用',
			'main.school' => '出身学校',
			'main.hobbiesAndInterests' => '趣味と興味',
			'main.interests' => '興味・関心',
			'main.selectFromAlbum' => 'アルバムから選択',
			'main.volumeUp' => '音量を上げる',
			'main.volumeDown' => '音量を下げる',
			'main.fastRewind' => ({required Object seconds}) => '巻き戻し ${seconds}秒',
			'main.pleaseTryAgain' => 'もう一度お試しください',
			'main.secret' => '秘密',
			'main.takePhoto' => '写真を撮る',
			'main.deletingInProgressPleaseWait' => '削除中です。お待ちください...',
			'main.collecting' => 'コレクション中...',
			'main.user' => 'ユーザー',
			'main.recommended' => '推奨',
			'main.larger' => 'より大きい',
			'main.fillIn' => '入力',
			'main.msgProtectedByComplianceKey' => 'メッセージはコンプライアンスキーで保護されています',
			'main.inviterLabel' => ({required Object uid}) => '招待者: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => '招待先: ${uid}',
			'main.mySentTab' => '送信',
			'main.reject' => '辞退',
			'main.myOrders' => '注文履歴',
			'main.purchaseUnlockHint' => '購入すると、チャンネルの過去のメッセージと今後の更新を閲覧できます。',
			'main.payingDots' => '決済中...',
			'main.purchaseAndUnlock' => '今すぐ購入してロック解除',
			'main.orderDetail' => '注文詳細',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => '金額: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => '価格：${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => 'エンドツーエンド暗号キー管理',
			'main.e2eeRecoveryMethods' => 'キーの復元方法',
			'main.e2eeDangerousOps' => '危険な操作',
			'main.e2eeKeyIdLabel' => 'キー ID',
			'main.e2eeWarnIrreversible' => '• この操作は取り消せません',
			'main.e2eeWarnNeedRestoreOrNew' => '• バックアップから復元するか、新しいキーを生成する必要があります',
			'main.gotIt' => '了解',
			'main.webQRLoggingIn' => 'ログイン中...',
			'main.webQRExpired' => 'QRコードの有効期限が切れました',
			'main.webQRRefresh' => 'QRコードを更新',
			'main.webSwitchToQR' => 'QRコードでログイン',
			'main.e2eeErrDefault' => 'エンドツーエンド暗号化に失敗しました。メッセージは送信されませんでした',
			'main.e2eeErrPeerDeviceNotReady' => 'メンバーのデバイスでセキュリティ設定が未完了のため、メッセージは送信されませんでした。しばらくしてから再試行してください',
			'main.liveRoomTitleLabel' => '配信ルーム名',
			'main.liveRoomTitleHint' => '配信ルーム名を入力',
			'main.lightModel' => 'ライトモード',
			'main.safetyNumberTitle' => '安全番号の検証',
			'main.safetyNumberCopy' => 'コピー',
			'main.safetyNumberCopied' => 'コピーしました',
			'main.safetyNumberHint' => '対面または電話で、相手と安全番号を照合してください。一致していれば、通信が中間者によって盗聴されていないことを意味します。一致しない場合は、直ちに会話を中止し、別の手段で相手の身元を確認してください。検証状態はこの端末にのみ保存されます。',
			'main.safetyNumberMarkVerified' => '検証済みとしてマーク',
			'main.safetyNumberMarkedVerified' => '検証済みとしてマークしました',
			'main.safetyNumberNoDevices' => '相手はまだエンドツーエンド暗号化を有効にしていません',
			'main.safetyNumberPeerDevice' => '相手のデバイス',
			'main.safetyNumberReportRejected' => 'サーバーがこの検証イベントを拒否しました（署名/有効期限の不一致）。マークされていません',
			'main.safetyNumberReportUnavailable' => 'デバイス情報を取得できないため、未報告です',
			'main.safetyNumberVerified' => '✓ 確認済み',
			'main.safetyNumberNotVerified' => '未確認',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '${count} 台のデバイス',
			'main.safetyNumberReporting' => '検証結果を報告中...',
			'main.safetyNumberVerifyFailed' => '安全番号の取得に失敗しました。後でもう一度お試しください',
			'main.complianceKeyInfoTitle' => 'コンプライアンス監査キー',
			'main.complianceKeyInfoAlgorithm' => 'アルゴリズム',
			'main.complianceKeyInfoChangedWarning' => '⚠️ サーバーから配信されたコンプライアンス公開鍵がローカルの固定値と一致しません！これが管理者による意図的なローテーションでない場合は、直ちに管理者に連絡し、暗号化メッセージの送信を中止してください。',
			'main.complianceKeyInfoFetchedAt' => '取得日時',
			'main.complianceKeyInfoFingerprint' => '公開鍵のフィンガープリント',
			'main.complianceKeyInfoHint' => 'コンプライアンス監査キーは compliance_e2ee モードの二重暗号化に使われます。上のフィンガープリントが管理者が公表したものと一致しない場合、サーバーが改ざんされている可能性があります。',
			'main.complianceKeyInfoKeyId' => 'キーID',
			'main.complianceKeyInfoLocalPin' => 'ローカル固定（TOFU）',
			'main.complianceKeyInfoPinnedAt' => '固定日時',
			'main.complianceKeyInfoPinnedNone' => '未固定（次回の取得時に自動的に固定されます）',
			'main.complianceKeyInfoRefreshFailed' => '取得に失敗しました。ネットワークを確認してからもう一度お試しください',
			'main.complianceKeyInfoServerKey' => 'サーバーから配信された公開鍵',
			'main.e2eeErrComplianceChanged' => 'コンプライアンス監査キーが変更されたため、メッセージは送信されませんでした。ローテーションを確認してからもう一度お試しください',
			'main.e2eeErrComplianceUnavailable' => 'コンプライアンスキーが一時的に利用できないため、メッセージは送信されませんでした。後でもう一度お試しください',
			'main.e2eeErrComplianceExpired' => 'コンプライアンスキーの有効期限が切れました。管理者に連絡してください',
			'main.complianceKeyRotationConfirmed' => 'コンプライアンスキーのローテーションを確認しました。メッセージを再送信できます',
			'main.complianceKeyRotationNoPending' => '確認待ちのキー変更はありません',
			'main.e2eeErrDeviceNotReady' => 'このデバイスはセキュリティの初期化が完了していません。ログアウトして再度ログインしてからお試しください',
			'main.e2eeErrProtocolMismatch' => '暗号化プロトコルの設定に異常があります。アプリを更新してからもう一度お試しください',
			'main.e2eeErrPeerSuiteUnsupported' => '相手のデバイスが要求された暗号スイートに対応していないため、メッセージは送信されませんでした。相手にアプリの更新を依頼してから再試行してください',
			'main.e2eeErrSessionExportFailed' => 'グループセッションキーの生成に失敗しました。後でもう一度お試しください',
			'main.complianceKeyNotConfigured' => 'このデプロイにはコンプライアンス監査キーが設定されていません',
			'main.mineContent' => 'マイコンテンツ',
			'main.mineCommonEntries' => 'よく使う機能',
			'main.mineManagementSupport' => '管理とサポート',
			'main.mineSettingsSupport' => '設定とサポート',
			'main.mineStorageUsage' => '使用量の管理',
			'mention.mentionAll' => '全員',
			'mention.mentionAllHint' => 'グループ全員に通知',
			'mention.noMatchedMember' => '一致するメンバーがいません',
			'mention.title' => '@メンション',
			'mention.noMention' => '@メンションはありません',
			'mention.allRead' => 'すべて既読にする',
			'mention.mentionAllDenied' => '管理者のみ @全員 できます',
			'mention.navInfoMissing' => 'メッセージの位置情報がありません。移動できません',
			'mention.pickButtonTooltip' => '@メンバーを指定',
			'momentFriendPicker.confirm' => '完了',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => '完了(${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '${count} 人選択中',
			'momentFriendPicker.emptyFriends' => '友達がいません',
			'momentFriendPicker.tagLoadFailed' => 'タグの読み込みに失敗しました',
			'momentFriendPicker.searchHint' => '友達を検索',
			'momentNotify.title' => 'アクティビティ',
			'momentNotify.emptyTitle' => '新しい通知はありません',
			'momentNotify.emptyHint' => '友達からの「いいね」やコメントはここに表示されます',
			'momentNotify.actionLike' => 'があなたのモーメントに「いいね」しました',
			'momentNotify.actionComment' => 'がコメントしました',
			'momentNotify.markAllRead' => 'すべて既読にする',
			'momentNotify.clearAll' => 'すべて削除',
			'momentNotify.clearConfirmTitle' => 'すべての通知を削除しますか？',
			'momentNotify.clearConfirmMessage' => '削除後は復元できません',
			'momentNotify.confirm' => 'OK',
			'momentNotify.cancel' => 'キャンセル',
			'momentNotify.delete' => '削除',
			'momentNotify.loadFailed' => '読み込みに失敗しました。後でもう一度お試しください',
			'organization.common.moreActions' => 'その他の操作',
			'organization.common.rename' => '名前を変更',
			'organization.common.close' => '閉じる',
			'organization.common.reload' => '再読み込み',
			'organization.common.createFailed' => '作成に失敗しました',
			'organization.common.addFailed' => '追加に失敗しました',
			'organization.common.confirmArchive' => 'アーカイブを確認',
			'organization.common.forbidden403' => 'この操作を実行する権限がありません（403）',
			'organization.common.noMembers' => 'メンバーがいません',
			'organization.common.targetUidHint' => '相手ユーザーの UID（数値）',
			'organization.common.uidMustBePositive' => 'ユーザー UID は正の整数である必要があります',
			'organization.common.loading' => '読み込み中…',
			'organization.common.loadMore' => 'さらに読み込む',
			'organization.common.orgStatusPending' => '審査中',
			'organization.common.orgStatusRejected' => '審査不合格',
			'organization.home.createOrg' => '企業を作成',
			'organization.home.orgNameLabel' => '企業名（1-200 文字）',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => '作成に失敗しました：${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => '送信しました。運営の審査を待っています。審査に合格すると企業を利用できます',
			'organization.home.tabOrg' => '企業',
			'organization.home.myInvitations' => '自分の招待',
			'organization.home.emptyHint' => 'まだどの企業にも参加していません\n下に引っ張って更新するか、右上から作成してください',
			'organization.detail.leaveOrg' => '企業から退出',
			'organization.detail.leaveOrgBody' => '退出すると企業の連絡先、グループ、チャンネル、ファイルへのアクセス権を失います。企業のファイルは保持されます。再参加には招待が必要です。',
			'organization.detail.leaveFailed' => '退出できませんでした',
			'organization.detail.leaveOwnerHint' => '退出する前に企業の所有権を移譲してください',
			'organization.detail.leaveCleanupFailed' => '退出済みですが端末の設定を削除できませんでした。再起動して選択中のスペースを確認してください',
			'organization.detail.title' => '企業の詳細',
			'organization.detail.notFound' => '企業が見つかりません',
			'organization.detail.archiveOrg' => '企業をアーカイブ',
			'organization.detail.archiveConfirmBody' => 'アーカイブ後、企業は読み取り専用になり、すべての書き込み操作は fail-closed となります。復元（restore）のみが解除できます。メンバーとデータは削除されません。',
			'organization.detail.restoreOrg' => '企業を復元',
			'organization.detail.restoreConfirmBody' => '復元後、企業は active 状態に戻り、書き込みが再度可能になります。',
			'organization.detail.confirmRestore' => '復元を確認',
			'organization.detail.restoreFailed' => '復元に失敗しました',
			'organization.detail.archiveFailed' => 'アーカイブに失敗しました',
			'organization.detail.renameOrgTitle' => '企業名を変更',
			'organization.detail.renameOrgLabel' => '企業名（1-200 文字）',
			'organization.detail.renameAction' => '名前を変更',
			'organization.detail.renameFailed' => '名前の変更に失敗しました',
			'organization.detail.deletionPreflight' => 'アカウント削除の事前チェック',
			'organization.detail.deletionPreflightDesc' => 'このアカウントの削除をブロックしている依存ドメインを確認',
			'organization.detail.observedAt' => ({required Object ts}) => '観察時刻：${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => '対象の依存ドメイン：${domains}',
			'organization.detail.noBlockers' => 'ブロック項目なし',
			'organization.detail.blockers' => 'ブロック項目：',
			'organization.detail.factUnavailable' => '依存ドメインの事実を取得できないため、削除の事前チェックは拒否されました（fail-closed）',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => '事前チェック失敗：${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => '自分のロール：${role} · 状態：${status}',
			'organization.detail.archivedBadge' => '企業はアーカイブ済み（読み取り専用）',
			'organization.detail.archivedHint' => 'アーカイブ中はすべての書き込み操作が拒否され、復元のみ可能です',
			'organization.detail.defaultWsSet' => ({required Object id}) => 'デフォルト Workspace：${id}',
			'organization.detail.defaultWsUnset' => 'デフォルト Workspace：未設定',
			'organization.detail.defaultWsNote' => '事実を示すだけで、いかなる workspace メンバーシップも表しません',
			'organization.detail.memberList' => 'メンバー一覧',
			'organization.detail.memberListRestricted' => 'メンバー一覧（owner/admin のみ閲覧可）',
			'organization.detail.invitationManage' => '招待の管理',
			'organization.detail.invitationManageRestricted' => '招待の管理（owner/admin のみ操作可）',
			'organization.detail.deptEntry' => '部門ディレクトリ',
			'organization.detail.deptEntryRestricted' => '部門ディレクトリ（管理操作は権限者のみ）',
			'organization.detail.more' => 'もっと見る',
			'organization.detail.archiveEntrySubtitle' => '読み取り専用になります。いつでも復元できます',
			'organization.detail.restoreEntrySubtitle' => 'active 状態に戻す',
			'organization.members.title' => 'メンバー',
			'organization.members.loadMoreFailed' => ({required Object err}) => '追加読み込みに失敗：${err}',
			'organization.members.changeRole' => 'ロールを変更',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => '「${name}」のロールを ${from} から ${to} に変更します。',
			'organization.members.confirmChange' => '変更を確認',
			'organization.members.changeRoleFailed' => 'ロールの変更に失敗しました',
			'organization.members.removeMember' => 'メンバーを削除',
			'organization.members.removeMemberBody' => ({required Object name}) => '「${name}」をこの企業から削除します。アカウント自体は削除されません。',
			'organization.members.confirmRemove' => '削除を確認',
			'organization.members.removeFailed' => '削除に失敗しました',
			'organization.members.transferOwner' => 'オーナーを譲渡',
			'organization.members.transferOwnerBody' => ({required Object name}) => '企業には owner が必ず 1 人です（C04）：「${name}」をオーナーに設定します。\nあなたは通常の管理者/メンバーに降格します。この操作は企業の管理権に直接影響します。',
			'organization.members.confirmTransfer' => '譲渡を確認',
			'organization.members.transferFailed' => '譲渡に失敗しました',
			'organization.members.demoteToMember' => 'メンバーに降格',
			'organization.members.promoteToAdmin' => '管理者に昇格',
			'organization.members.transferOwnerTo' => ({required Object name}) => '「${name}」にオーナーを譲渡',
			'organization.members.ownerCannotChangeHere' => 'Owner はここでは変更できません。「オーナーを譲渡」をご利用ください',
			'organization.members.viewDetail' => '詳細を表示',
			'organization.members.suspendMember' => 'メンバーの一時停止',
			'organization.members.suspendBody' => ({required Object name}) => '${name} のこの企業へのアクセスを一時停止します（即時反映。個人アカウントや他の企業には影響しません）。いつでも復元できます。',
			'organization.members.confirmSuspend' => '一時停止する',
			'organization.members.suspendFailed' => '一時停止に失敗しました',
			'organization.members.restoreMember' => 'メンバーの復元',
			'organization.members.restoreBody' => ({required Object name}) => '${name} のこの企業へのアクセスを復元します。',
			'organization.members.confirmRestoreMember' => '復元する',
			'organization.members.restoreFailed' => '復元に失敗しました',
			'organization.members.offboardMember' => '離脱（最終）',
			'organization.members.offboardBody' => ({required Object name}) => '${name} をこの企業から離脱させます：removed は最終状態で元に戻せません。再参加には再度の招待が必要です。',
			'organization.members.confirmOffboard' => '離脱する',
			'organization.members.offboardFailed' => '離脱に失敗しました',
			'organization.members.empty' => 'メンバーがいません',
			'organization.invitations.inviteMember' => 'メンバーを招待',
			'organization.invitations.invitationCreated' => '招待を作成しました',
			'organization.invitations.tokenOnceNotice' => '受領トークン（token）は今回のみ表示されます。今すぐコピーして、相手に安全な手段で渡してください：',
			'organization.invitations.tokenCopied' => 'トークンをコピーしました',
			'organization.invitations.copyToken' => 'トークンをコピー',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => '招待に失敗しました：${msg} (${code})',
			'organization.invitations.acceptTitle' => '招待を受諾',
			'organization.invitations.acceptBody' => ({required Object orgId}) => '受諾すると企業 ${orgId} に参加します。\n招待は一度きり有効で、メンバーシップはサーバーが正となります。',
			'organization.invitations.confirmAccept' => '受諾する',
			'organization.invitations.acceptFailed' => '受諾に失敗しました',
			'organization.invitations.rejectTitle' => '招待を拒否',
			'organization.invitations.rejectBody' => '拒否すると招待は終了状態になり、再度受諾できません。',
			'organization.invitations.confirmReject' => '拒否を確認',
			'organization.invitations.rejectFailed' => '拒否に失敗しました',
			'organization.invitations.revokeTitle' => '招待を取り消し',
			'organization.invitations.revokeBody' => '取り消すと招待は終了状態になり、対象ユーザーはトークンで受諾できなくなります。',
			'organization.invitations.confirmRevoke' => '取り消しを確認',
			'organization.invitations.revokeFailed' => '取り消しに失敗しました',
			'organization.invitations.myInvitations' => '自分の招待',
			'organization.invitations.manageInvitations' => '招待の管理',
			'organization.invitations.createInvitation' => '招待を作成',
			'organization.invitations.empty' => '招待がありません',
			'organization.invitations.emptyRecord' => '招待の記録がありません',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => '企業 ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => '招待 ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => '対象 ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => '招待をタップするとそのまま受諾できます（トークン不要）；\n受諾後のメンバーシップはサーバーが正となります。',
			'organization.invitations.revokeAction' => '取り消し',
			'organization.invitations.acceptAction' => '招待を受諾',
			'organization.invitations.rejectAction' => '拒否',
			'organization.departments.title' => '部署管理',
			'organization.departments.statusLine' => ({required Object status}) => '状態：${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => 'メンバー ${userId}',
			'organization.departments.viewForbiddenDetail' => 'この部門を閲覧する権限がありません（本企業の在籍メンバーのみ）',
			'organization.departments.viewForbidden' => '閲覧権限がありません（本企業の在籍メンバーのみ）',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => '部門の読み込みに失敗：${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => '部門の読み込みに失敗：${err}',
			'organization.departments.createSubHere' => 'この下に子部門を作成',
			'organization.departments.movePickParent' => '移動（新しい親部門を選択）',
			'organization.departments.addMemberByUid' => 'メンバーを追加（UID 指定）',
			'organization.departments.archiveDept' => '部門をアーカイブ',
			'organization.departments.createRootDept' => 'ルート部門を作成',
			'organization.departments.deptNameLabel' => '部門名',
			'organization.departments.createUnder' => ({required Object parent}) => '「${parent}」の下に作成',
			'organization.departments.renameDept' => '部門名を変更',
			'organization.departments.newNameLabel' => '新しい名前',
			'organization.departments.renameFailed' => '名前の変更に失敗しました',
			'organization.departments.moveDept' => '部門を移動',
			'organization.departments.rootLevel' => '企業のルート',
			'organization.departments.moveFailed' => '移動に失敗しました',
			'organization.departments.addDeptMember' => '部門メンバーを追加',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => '「${name}」をアーカイブすると、この部門は読み取り専用になります（メンバーシップは保持）。',
			'organization.departments.archiveFailed' => 'アーカイブに失敗しました',
			'organization.departments.emptyWithHint' => '部門がありません。右上から作成してください',
			'organization.departments.empty' => '部門がありません',
			'organization.departments.emptySubtitle' => '兼任モデル：同一メンバーは複数の部門に所属できます。部門メンバーはまず本企業のメンバーである必要があります。',
			'organization.departments.casConflictHint' => '部門が他の操作により変更されたため、最新の部門ツリーを再読み込みしました。もう一度お試しください。',
			'organization.departments.expandNode' => ({required Object name}) => '「${name}」を展開',
			'organization.departments.collapseNode' => ({required Object name}) => '「${name}」を折りたたむ',
			'organization.departments.removeMemberUid' => ({required Object userId}) => 'メンバー ${userId} を削除',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => 'メンバー ${userId} を「${name}」から外します。企業メンバーシップおよび他部門での身份には影響しません（兼任モデル）。',
			'organization.departments.removeMemberFailed' => '部門メンバーの削除に失敗しました',
			'organization.departments.confirmRemoveMember' => '削除を確認',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => '${userId} を部門管理者に設定',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => '${userId} の部門管理者を解除',
			'organization.departments.setAdminFailed' => '部門管理者の設定に失敗しました',
			'organization.departments.memberGovernActions' => 'メンバー治理操作',
			'organization.picker.title' => '企業を切り替え',
			'organization.picker.switchEnterprise' => '企業を切り替え',
			'organization.picker.switchFailed' => '切り替えに失敗しました',
			'organization.picker.switchFailedRecovered' => '切り替えに失敗しました。以前の選択に戻しました',
			'organization.picker.noneSelected' => '企業が選択されていません',
			'organization.picker.emptyHint' => 'まだどの企業にも参加していません。\n下の「企業に参加」をタップして招待コードを入力してください',
			'organization.picker.joinEnterprise' => '企業に参加',
			'organization.picker.joinOrgIdLabel' => '企業 ID',
			'organization.picker.joinOrgIdHint' => '企業管理者から入手してください（数値 ID）',
			'organization.picker.joinOrgIdInvalid' => '有効な企業 ID を入力してください（数値）',
			'organization.picker.joinCodeLabel' => '企業招待コード',
			'organization.picker.joinSubmit' => '参加',
			'organization.picker.joinInvalidCode' => '企業招待コードが無効または失効しています',
			'organization.picker.joinExpiredCode' => '企業招待コードの有効期限が切れています',
			'organization.picker.joinFailed' => ({required Object msg}) => '参加に失敗しました：${msg}',
			'organization.picker.joinScanQr' => 'QRコードで参加',
			'organization.picker.joinCodeOnlyHint' => '8桁の企業招待コードを入力',
			'organization.picker.joinConfirmTitle' => '参加の確認',
			'organization.picker.joinConfirmWith' => ({required Object name}) => '「${name}」に参加します',
			'organization.picker.joinConfirmWithRole' => ({required Object role, required Object name}) => '${role} として「${name}」に参加しますか？',
			'organization.picker.joinRoleMember' => '一般メンバー',
			'organization.picker.joinRoleAdmin' => '管理者',
			'organization.picker.joinConfirmSubmit' => '参加を確認',
			'organization.picker.joinBack' => '戻る',
			'organization.picker.joinQrHint' => '企業招待 QR コードにかざしてください',
			'organization.picker.joinQrInvalid' => '有効な企業招待 QR コードではありません',
			'organization.inviteColleagues.title' => '同僚を招待',
			'organization.inviteColleagues.tabInvite' => '招待',
			'organization.inviteColleagues.tabPossible' => '可能な同僚',
			'organization.inviteColleagues.wechatInvite' => 'WeChat で同僚を招待',
			'organization.inviteColleagues.wechatInviteHint' => '招待コードを WeChat の友達に送信し、imboy で参加',
			'organization.inviteColleagues.faceToFace' => '対面で同僚を招待',
			'organization.inviteColleagues.faceToFaceHint' => 'QR コードのスキャンまたは招待コードの入力で参加',
			'organization.inviteColleagues.fromWechatGroup' => 'WeChat グループから追加',
			'organization.inviteColleagues.fromWechatGroupHint' => '招待コードを WeChat グループに送信して同僚を招待',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '【${orgName}】から imboy への招待\n招待コード：${code}（7 日間有効）\nこちらから参加：${inviteUrl}\nimboy アプリを開き、「連絡先 → 企業に参加」でコードを入力してください',
			'organization.inviteColleagues.shareToWechat' => 'WeChat に招待を共有',
			'organization.inviteColleagues.copyInviteCode' => '招待コードをコピー',
			'organization.inviteColleagues.codeValidityHint' => '招待コードは 7 日間有効。再生成すると旧コードは直ちに無効になります',
			'organization.inviteColleagues.possibleLoadFailed' => '可能な同僚の読み込みに失敗しました。再試行してください',
			'organization.inviteColleagues.revokeFailed' => '取り消しに失敗しました。しばらくしてから再試行してください',
			'organization.inviteColleagues.guideCodeMissing' => '有効な招待コードがまだありません。先に企業管理者に生成を依頼してください',
			'organization.inviteColleagues.possibleEmptyCta' => '同僚を招待',
			'organization.inviteColleagues.codeLoadFailed' => '招待コードの読み込みに失敗しました。再試行してください',
			'organization.inviteColleagues.codeMissingHint' => '有効な招待コードがまだありません。生成して共有してください',
			'organization.inviteColleagues.generateCode' => '招待コードを生成',
			'organization.inviteColleagues.generateForbidden' => '招待コードを生成できるのは企業管理者のみです',
			'organization.inviteColleagues.possibleEmpty' => '参加待ちの同僚はいません',
			'organization.inviteColleagues.possibleEmptyHint' => '同僚を招待しましょう',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => '${name} が招待',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => '${time} に招待',
			'organization.inviteColleagues.revoke' => '取り消す',
			'organization.inviteColleagues.revokeTitle' => '招待を取り消す',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => '「${name}」への招待を取り消しますか？',
			'organization.inviteColleagues.revoked' => '招待を取り消しました',
			'organization.inviteColleagues.groupStep1' => '招待コードを WeChat グループに共有',
			'organization.inviteColleagues.groupStep2' => '同僚がコードをコピーして imboy アプリを開く',
			'organization.inviteColleagues.groupStep3' => '「連絡先 → 企業に参加」でコードを入力して参加',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => '招待コード：${code}',
			'organization.inviteQr.orgQrcode' => '企業QRコード',
			'organization.inviteQr.title' => 'メンバーを招待',
			'organization.inviteQr.entryHint' => 'QR コードまたは招待コードを見せるだけで、相手は読み取り / 入力で参加できます',
			'organization.inviteQr.scanHint' => '相手が imboy のスキャナーでこのコードを読み取ると企業に参加します',
			'organization.inviteQr.codeLabel' => '企業招待コード',
			'organization.inviteQr.expiresWith' => ({required Object date}) => '有効期限：${date}',
			'organization.inviteQr.generate' => '招待コードを生成',
			'organization.inviteQr.generateFirst' => '有効な招待コードがありません。生成後 7 日間有効で、相手は読み取りまたは入力で参加できます。',
			'organization.inviteQr.regenerate' => '再生成',
			'organization.inviteQr.regenerateTitle' => '招待コードを再生成しますか？',
			'organization.inviteQr.regenerateBody' => '現在のコードは直ちに無効になり、共有済みの QR コードとコードは使えなくなります。',
			'organization.inviteQr.generateFailed' => '招待コードの生成に失敗しました。後でもう一度お試しください',
			'organization.inviteQr.loadFailed' => '招待コードの読み込みに失敗しました',
			'organization.inviteQr.notAdmin' => '招待コードを管理できるのは企業の Owner/Admin のみです',
			'organization.inviteQr.copyCode' => 'コードをコピー',
			'organization.inviteQr.copied' => '招待コードをコピーしました',
			'organization.inviteQr.inviteDisabledPending' => '企業は審査待ちです。審査に合格するとメンバーを招待できます',
			'organization.directory.currentMembersSection' => '直属メンバー',
			'organization.directory.structureSection' => '組織構成',
			'organization.directory.title' => 'ディレクトリ',
			'organization.directory.deptSection' => '部門',
			'organization.directory.allMembersSection' => 'すべてのメンバー',
			'organization.directory.membersRestricted' => 'メンバー一覧の全文は企業管理者のみ閲覧できます。部門を展開するとそのメンバーを確認できます。',
			'organization.directory.imProfileEntry' => 'IM プロフィールを表示',
			'organization.directory.myDepartmentsSection' => '自分の部門',
			'organization.directory.membersSection' => 'メンバー',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count} 人',
			'organization.directory.searchHint' => '部門またはメンバーを検索',
			'organization.directory.emptyDepartments' => 'サブ部門はありません',
			'organization.directory.emptyMembers' => 'メンバーがいません',
			'organization.directory.emptySearch' => '該当なし',
			'organization.directory.switchVerifyFailed' => '対象の企業は利用できないか、すでにメンバーではありません',
			'organization.directory.switchShellFailed' => '新しい企業のワークスペース読み込みに失敗しました',
			'organization.directory.inviteColleaguesRow' => '同僚を招待...',
			'organization.directory.memberTotal' => ({required Object count}) => '合計${count}人',
			'organization.memberDetail.roleLabel' => '企業での役割',
			'organization.memberDetail.roleRestricted' => '企業管理者のみ閲覧できます',
			'organization.memberDetail.accountLabel' => 'ログインアカウント',
			'organization.memberDetail.joinedLabel' => '参加日時',
			'organization.memberDetail.workspacesTitle' => '権限のあるワークスペース',
			'organization.memberDetail.workspacesEmpty' => 'このメンバーはこの企業内にワークスペースがありません',
			'organization.memberDetail.workspacesFailed' => '権限のあるワークスペースの読み込みに失敗しました',
			'organization.manage.renameWorkspace' => 'ワークスペースの名前変更',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => '「${name}」の名前を変更',
			'organization.manage.wsMembersEntry' => 'メンバー管理',
			'organization.manage.renameGroup' => '名前を変更',
			'organization.manage.renameGroupTitle' => ({required Object name}) => '「${name}」の名前を変更',
			'organization.manage.groupGovernance' => 'メンバーと役割',
			'organization.manage.renameChannel' => '名前を変更',
			'organization.manage.channelAdmins' => '管理者',
			'organization.manage.channelSubscribersEntry' => '購読者',
			'organization.manage.entry' => '企業管理',
			'organization.manage.entryRestricted' => '企業管理（管理者のみ）',
			'organization.manage.title' => '企業管理',
			'organization.manage.orgNotFound' => '企業が存在しないか、表示権限がありません',
			'organization.manage.roleLine' => ({required Object role}) => '自分の役割：${role}',
			'organization.manage.readOnlyHint' => '企業情報は閲覧のみ。管理操作はオーナー／管理者のみ可能です',
			'organization.manage.workspaceOwnerHint' => 'ここにはあなたが所有するワークスペースのみ表示されます。企業レベルの操作（ワークスペース作成・既定設定）は企業のオーナーまたは管理者が必要です。',
			'organization.manage.forbiddenTitle' => '管理権限がありません',
			'organization.manage.forbiddenBody' => '企業管理はオーナーと管理者のみが利用できます。必要なら管理者に役割の変更を依頼してください。',
			'organization.manage.workspaceSection' => 'ワークスペース',
			'organization.manage.createWorkspace' => 'ワークスペースを作成',
			'organization.manage.workspaceNameHint' => 'ワークスペース名',
			'organization.manage.workspaceEmpty' => 'ワークスペースがありません',
			'organization.manage.workspaceEmptyHint' => 'この企業であなたが参加しているワークスペースはまだありません。右上から作成できます。',
			'organization.manage.workspaceScopeNote' => 'ここにはあなたが参加済みのワークスペースのみ表示されます。同じ企業内でも未参加のものは表示されません。',
			'organization.manage.defaultBadge' => '既定のワークスペース',
			'organization.manage.notDefaultBadge' => '既定ではない',
			'organization.manage.archivedBadge' => 'アーカイブ済み',
			'organization.manage.ownerBadge' => '自分がオーナー',
			'organization.manage.memberBadge' => '自分はメンバー',
			'organization.manage.setDefault' => '既定のワークスペースに設定',
			'organization.manage.archiveWorkspace' => 'ワークスペースをアーカイブ',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => '「${name}」をアーカイブしますか？',
			'organization.manage.archiveWorkspaceBody' => 'アーカイブするとワークスペースは閲覧のみとなり、配下のグループとチャンネルも書き込みを停止します。企業の既定ワークスペースの場合は、先に代替を指定してください。アーカイブは元に戻せます。',
			'organization.manage.restoreWorkspace' => 'ワークスペースを復元',
			'organization.manage.resourceSection' => 'グループとチャンネル',
			'organization.manage.resourceNeedsWorkspace' => 'グループとチャンネルを管理するには、先にワークスペースが必要です。',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => '読み込みに失敗しました：${err}',
			'organization.manage.retry' => '再試行',
			'organization.manage.groupSection' => '企業グループ',
			'organization.manage.createGroup' => 'グループを作成',
			'organization.manage.creationRecoveryUnavailable' => '作成結果が不明です。後でもう一度お試しください',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => 'グループを作成しました（ID：${gid}）。名前は保存されていません',
			'organization.manage.groupNameHint' => 'グループ名',
			'organization.manage.groupEmpty' => '企業グループがありません',
			'organization.manage.groupMembers' => ({required Object count}) => 'メンバー ${count}',
			'organization.manage.dissolveGroup' => 'グループを解散',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => '「${name}」を解散しますか？',
			'organization.manage.dissolveGroupBody' => '解散は元に戻せません。メンバー関係は終了しますが、履歴メッセージと監査記録は保持されます。',
			'organization.manage.channelSection' => '企業チャンネル',
			'organization.manage.createChannel' => 'チャンネルを作成',
			'organization.manage.channelNameHint' => 'チャンネル名',
			'organization.manage.channelPolicyNote' => '企業チャンネルは常に「無料＋非公開」です。公開検索には出ず、メンバーはワークスペース経由で購読します。',
			'organization.manage.channelEmpty' => '企業チャンネルがありません',
			'organization.manage.channelSubscribers' => ({required Object count}) => '購読 ${count}',
			'organization.manage.createChannelFailed' => 'チャンネルの作成に失敗しました',
			'organization.manage.archiveChannel' => 'チャンネルをアーカイブ',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => '「${name}」をアーカイブしますか？',
			'organization.manage.archiveChannelBody' => 'アーカイブするとチャンネルは公開面から外れ、メンバーにも表示されません。アーカイブは元に戻せます。',
			'organization.manage.restoreChannel' => '復元',
			'organization.manage.archivedChannelSection' => 'アーカイブ済みチャンネル',
			'organization.contactEntry.browserEntry' => 'アドレス帳を開く',
			'organization.contactEntry.loadFailed' => '企業情報の取得に失敗しました',
			'organization.hub.sectionResources' => '企業リソース',
			'organization.hub.sectionAdmin' => '管理者エリア',
			'organization.hub.zoneMembers' => 'メンバー',
			'organization.hub.zoneMembersDesc' => '企業アドレス帳 · 部門別に閲覧',
			'organization.hub.zoneDepartments' => '部門',
			'organization.hub.zoneDepartmentsDesc' => '部門ディレクトリと階層',
			'organization.hub.zoneGroups' => 'グループ',
			'organization.hub.zoneGroupsDesc' => '企業グループ · 企業管理から閲覧',
			'organization.hub.zoneChannels' => 'チャンネル',
			'organization.hub.zoneChannelsDesc' => '企業チャンネル · 企業管理から閲覧',
			'organization.hub.zoneTools' => 'ツール',
			'organization.hub.zoneToolsDesc' => 'ワークスペース · プロジェクトとコラボレーション',
			'organization.hub.zoneOrgTools' => '企業コラボツール',
			'organization.hub.zoneOrgToolsDesc' => 'この企業で承認されたワークスペースのプロジェクトとタスク',
			'organization.hub.adminMembers' => 'メンバー管理',
			'organization.hub.adminMembersDesc' => 'ロール調整 · メンバー削除',
			'organization.hub.adminInvitations' => '招待管理',
			'organization.hub.adminInvitationsDesc' => '招待作成と取り消し',
			'organization.hub.adminManage' => '企業管理',
			'organization.hub.adminManageDesc' => 'ワークスペース · グループ · チャンネル管理',
			'organization.hub.adminCsGovernance' => 'サポートガバナンス',
			'organization.hub.adminCsGovernanceDesc' => 'エージェント枠 · エージェントの停止/有効化',
			'organization.wsMembers.title' => ({required Object ws}) => 'ワークスペースメンバー · ${ws}',
			'organization.wsMembers.invite' => 'メンバーを招待',
			'organization.wsMembers.inviteHint' => '既存ウィザードで連絡先を選んで招待（ワークスペース所有者のみ）',
			'organization.wsMembers.readOnlyHint' => '読み取り専用。書き込み操作はワークスペース所有者のみ可能です。',
			'organization.wsMembers.memberCount' => ({required Object count}) => 'メンバー ${count} 名',
			'organization.wsMembers.notFound' => 'ワークスペースが存在しないか閲覧権限がありません',
			'organization.wsMembers.roleOwner' => '所有者',
			'organization.wsMembers.roleMember' => 'メンバー',
			'organization.wsMembers.roleGuest' => 'ゲスト',
			'organization.wsMembers.changeRole' => '役割を変更',
			'organization.wsMembers.setRoleMember' => 'メンバーに設定',
			'organization.wsMembers.setRoleGuest' => 'ゲストに設定',
			'organization.wsMembers.transferOwner' => '所有者を譲渡',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => '「${name}」の所有者を譲渡しますか？',
			'organization.wsMembers.transferOwnerBody' => '譲渡後あなたは所有者でなくなり、管理権限は相手に移ります。新しい所有者は再び譲り戻せます。',
			'organization.wsMembers.removeMember' => 'メンバーを削除',
			'organization.wsMembers.removeTitle' => ({required Object name}) => '「${name}」を削除しますか？',
			'organization.wsMembers.removeBody' => 'メンバーはこのワークスペースから外れます。プロジェクト所有者や未完了タスクが残る場合、サーバーが拒否し競合を一覧表示します。',
			'organization.wsMembers.archivedReadOnly' => 'ワークスペースはアーカイブ済み。管理操作はサーバーにより無効化されています。',
			'organization.tools.title' => '企業ツール',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · 企業ツール',
			'organization.tools.scopeNote' => 'この企業で参加済みのワークスペースとそのプロジェクトのみ表示。タスクやマイルストーンはプロジェクト詳細にあります。',
			'organization.tools.archivedNote' => '企業はアーカイブ済み。ツール領域は読み取り専用です。',
			'organization.tools.workspaceEmpty' => '参加済みワークスペースなし',
			'organization.tools.workspaceEmptyHint' => '同一企業内で未参加のワークスペースはここに表示されません。',
			'organization.tools.projectCount' => ({required Object count}) => 'プロジェクト ${count} 件',
			'organization.tools.projectsEmpty' => 'プロジェクトはまだありません',
			'organization.tools.projectsError' => ({required Object err}) => 'プロジェクトの読み込みに失敗：${err}',
			'organization.tools.moreInWorkspaceShell' => 'すべてのワークスペースを表示',
			'organization.tools.moreInWorkspaceShellHint' => 'グローバルなワークスペース切替を開く（企業横断）。',
			'organization.chart.zoomIn' => '拡大',
			'organization.chart.zoomOut' => '縮小',
			'organization.chart.fit' => 'ウィンドウに合わせる',
			'organization.chart.expand' => '下位部門を展開',
			'organization.chart.collapse' => '下位部門を折りたたむ',
			'organization.chart.gestureHint' => 'ドラッグで移動 · ピンチで拡大縮小',
			'organization.chart.directMembers' => ({required Object count}) => '直属 ${count} 人',
			'organization.experienceUi.switchSpace' => 'スペースを切り替え',
			'organization.experienceUi.personalSpace' => '個人スペース',
			'organization.experienceUi.enterpriseSpaces' => '企業スペース',
			'organization.experienceUi.currentSpace' => '現在のスペース',
			'organization.experienceUi.enterpriseInfo' => '企業情報',
			'organization.experienceUi.collaborationSpace' => 'コラボレーションスペース',
			'organization.experienceUi.groupContent' => 'グループコンテンツ',
			'organization.experienceUi.groupCollaboration' => 'グループコラボレーション',
			'organization.experienceUi.defaultWorkspace' => 'デフォルトのワークスペース',
			'organization.experienceUi.defaultAvailable' => '設定済み',
			'organization.experienceUi.defaultUnknown' => '一時的に取得できません',
			'organization.experienceUi.defaultHint' => '該当するワークスペースに参加すると入れます。デフォルト設定ではアクセス権は自動付与されません。',
			'organization.experienceUi.accountCheck' => 'アカウント削除前の確認',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => 'ワークスペース：${name}',
			'organization.experienceUi.noIntro' => '紹介文はまだありません',
			'organization.experienceUi.cleanupRecordLabel' => '記録',
			'organization.experienceUi.cleanupResourcesTruncated' => '最初の20件のみ表示しています。対応後に更新して残りを確認してください。',
			'organization.experienceUi.openPersonalTalkRecords' => '個人の対面チャット記録を表示',
			'organization.experienceUi.talkRecordCleanupPendingBody' => '記録は削除済みですが、ファイルのクリーンアップは未完了です。実際の進行状況を確認できます。保持ルールや処理の保護を手動でスキップすることはできません。',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => '録音ファイルをクリーンアップ中',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => '先に企業の対面チャット記録の管理責任を移管してください。移管しても過去の身元参照は自動的には解除されません。',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => '企業の対面チャット記録は未移管です',
			'organization.experienceUi.talkRecordPersonalPendingBody' => '先に個人の対面チャット記録を処理してから、アカウント削除条件を再確認してください。',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => '個人の対面チャット記録の対応が必要',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => '過去の記録がこの身元を参照しているため、現時点ではアカウント削除を完了できません。記録を移管してもこれらの参照が解除されるとは限りません。',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => '過去の身元参照の確認が必要',
			'organization.experienceUi.unknownBlockerTitle' => '他に対応が必要な項目があります',
			'organization.experienceUi.viewTalkRecordCleanup' => 'クリーンアップの進行状況を表示',
			'passport.loginHistoryToggle' => 'ログイン履歴を表示',
			'passport.hintEmail' => 'メールアドレスを入力してください',
			'passport.hintMobile' => '携帯電話番号を入力してください',
			'passport.hintPassword' => 'パスワードを入力してください',
			'passport.hintVerifyCode' => '認証コードを入力してください',
			'passport.getVerifyCode' => '認証コードを取得',
			'passport.oneKeyLogin' => 'ワンタップログイン',
			'passport.qrCodeExpired' => 'QRコードの有効期限が切れました。もう一度スキャンしてください',
			'passport.qrCodeUsed' => 'このQRコードは使用済みです',
			'passport.qrConnecting' => '接続中...',
			'passport.qrLoginAction' => 'ログインを承認',
			'passport.qrLoginCancelled' => 'ログインがキャンセルされました',
			'passport.qrLoginCancelledByMe' => 'ログインをキャンセルしました',
			'passport.qrLoginConfirming' => 'ログイン中...',
			'passport.qrLoginLoggedIn' => 'ログイン済み',
			'passport.qrLoginSuccess' => 'ログインしました',
			'passport.qrWebLoginDesc' => 'このアカウントでのWeb版ログインを確認してください',
			'passport.qrWebLoginTitle' => 'Web版ログインの確認',
			'passport.alipayNotSupportedWeb' => 'WebではAlipayログインに対応していません',
			'passport.oneKeyNotSupportedWeb' => 'Webではワンタップログインに対応していません',
			'passport.oneKeyInitFailed' => 'ワンタップログインの初期化に失敗しました。後でもう一度お試しください',
			'passport.oneKeyNoSimCard' => '現在のネットワークは未対応か、SIMカードが挿入されていません',
			'passport.cannotGetScreenSize' => '画面サイズを取得できません',
			'passport.oneKeyFailedRetry' => 'ワンタップログインに失敗しました。ネットワークを確認して再試行してください',
			'splash.slogan' => '自由に話し、自然に繋がる',
			'talkRecord.uploadProgressRegister' => 'アップロードを準備中',
			'talkRecord.uploadProgressUpload' => '音声をアップロード中',
			'talkRecord.uploadProgressConfirm' => '音声を確認中',
			'talkRecord.uploadProgressSubmitting' => '保存を送信中',
			'talkRecord.uploadProgressCompleted' => '送信済み・音声処理待ち',
			'talkRecord.uploadProgressFailed' => 'アップロード未完了・再試行できます',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => '確認済み ${confirmed}/${total} セグメント',
			'talkRecord.aiServicesTitle' => 'AI サービス',
			'talkRecord.aiServicesSubtitle' => 'ご自身の API アカウントを使用します。料金は提供元が請求します。',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Zhipu GLM-5.3-Flash モデル',
			'talkRecord.aiMinimaxPurpose' => '音声の文字起こしと一時的な話者ラベル',
			'talkRecord.aiZhipuPurpose' => '要約、決定事項、アクションの下書き',
			'talkRecord.aiConfigured' => 'この端末に設定済み',
			'talkRecord.aiNotConfigured' => '未設定',
			'talkRecord.aiLoading' => '端末の設定を読み込み中…',
			'talkRecord.aiDeviceOnlyNotice' => 'キーは現在のアカウントのこの端末にのみ暗号化保存されます。IMBoy への送信、クラウドバックアップ、端末移行の対象外です。別の端末では再入力してください。',
			'talkRecord.aiEnterprisePolicyNotice' => 'キーの保存だけでは外部処理は許可されません。企業の録音には企業ポリシーの許可と各処理への同意が必要です。',
			'talkRecord.aiMaxNotice' => '別料金の Zhipu 汎用 API を使用します。年間 Coding Plan Max の対象とは限りません。文字起こし結果は Zhipu に送信されます。',
			'talkRecord.aiAudioExternalNotice' => '文字起こしでは音声を MiniMax に送信し、料金が発生する場合があります。1 回の上限は 500 秒かつ 50 MB で、処理時に確認・分割します。',
			'talkRecord.aiValidationNotice' => '保存ではキーの検証や音声・テキストの送信は行いません。実際の検証には料金が発生する場合があり、別途確認が必要です。',
			'talkRecord.aiAccountChanged' => 'アカウントまたは接続先が変わりました。戻って開き直してください。入力は消去しました。',
			'talkRecord.aiCredentialChanged' => '端末の設定が変更されたか未完了です。キーを再入力して保存するか、戻って再試行してください。',
			'talkRecord.aiInvalidKey' => '空白、改行、制御文字を含まない ASCII 文字を 16～4096 文字入力してください。',
			'talkRecord.aiStorageFailed' => '端末の安全な保存領域を読み書きできず、設定を確認できません。再試行してください。平文では保存しません。',
			'talkRecord.aiUnsupportedPlatform' => 'このプラットフォームの安全な保存機能は未検証のため、キーを保存できません。',
			'talkRecord.aiKeyPlaceholder' => 'API キーを入力',
			'talkRecord.aiReplacePlaceholder' => '新しい API キーを入力（保存済みキーは表示しません）',
			'talkRecord.aiSaveAction' => 'この端末に保存',
			'talkRecord.aiReplaceAction' => '端末のキーを置き換える',
			'talkRecord.aiDeleteAction' => '端末のキーを削除',
			'talkRecord.aiSaving' => '保存中…',
			'talkRecord.aiSaved' => 'この端末に保存しました。キーは未検証です。',
			'talkRecord.aiDeleted' => '端末の設定を削除しました。録音と既存の結果は保持されます。',
			'talkRecord.aiReplaceTitle' => '端末のキーを置き換えますか？',
			'talkRecord.aiReplaceNotice' => 'この端末の現在のアカウントにある、このサービスの設定のみを置き換えます。他のアカウントや録音には影響しません。',
			'talkRecord.aiDeleteTitle' => '端末のキーを削除しますか？',
			'talkRecord.aiDeleteNotice' => 'このサービスへの新しいリクエストを停止します。既存の録音と結果は保持されます。送信済みのリクエストは取り消せません。',
			'talkRecord.aiCancel' => 'キャンセル',
			'talkRecord.aiDoubaoTitle' => 'Doubao 音声 2.0',
			'talkRecord.aiDoubaoPurpose' => '音声文字起こしと一時的な話者ラベル',
			'talkRecord.aiDoubaoExternalNotice' => '音声は文字起こしのため Volcengine Doubao Speech に送信され、料金が発生する場合があります。この端末の API Key を設定してください。MiniMax のキーは引き継ぎません。',
			'talkRecord.aiDoubaoPendingNotice' => 'Doubao の文字起こし処理は未接続です。現在は端末の設定のみ保存できます。保存しても接続確認や文字起こしの開始は行いません。',
			'talkRecord.aiProviderPending' => '処理は継続中です。進捗は保存済みです。後で結果を確認でき、音声は再送信しません。',
			'talkRecord.aiProviderCancel' => '文字起こしを停止',
			'talkRecord.aiProviderCancelNotice' => 'IMBoy の音声アクセスと操作権限を取り消します。提供元の処理停止や返金は保証できません。',
			'talkRecord.aiProviderResubmit' => '音声を再送信',
			'talkRecord.aiProviderResubmitNotice' => '新しい文字起こしを作成するため、重複課金される場合があります。元の依頼は残ります。再送信と今回の処理に同意しますか？',
			'talkRecord.aiProviderCancelled' => '停止しました。既存の録音は保持されます。',
			'talkRecord.aiProviderResumePreparation' => '文字起こしの準備を続行',
			'talkRecord.aiProviderResumeNotice' => '元のタスクは提供元に未送信です。音声ソースを再準備し、現在の権限と同意で続行します。',
			'talkRecord.actionDelete' => '記録を削除',
			'talkRecord.actionExport' => 'テキストを書き出す',
			'talkRecord.actionPendingIntegration' => 'この操作は今後のバージョンで提供されます（共有/書き出し/削除は各モジュールとの連携後に開放）。現在のビルドでは入口のみ表示されます。',
			'talkRecord.actionShare' => '共有の管理',
			'talkRecord.aiAsrOptionalNotice' => 'AI文字起こしはオプション機能です。現在は設定済みのMiniMaxが利用できます。録音のみならAI Keyは不要です。',
			'talkRecord.aiAsrProvider' => '文字起こしサービス',
			'talkRecord.aiProcessSummarize' => 'このデバイスで要約 / 続行',
			'talkRecord.aiProcessTranscribe' => 'このデバイスで文字起こし / 続行',
			'talkRecord.aiProcessingBalance' => '提供元の残高不足です。進行状況を保持して停止しました。自動再送は行いません。',
			'talkRecord.aiProcessingComplete' => '処理結果を送信しました。原文と要約ドラフトを確認してください。',
			'talkRecord.aiProcessingConsent' => 'Appはフォアグラウンドでのみ送信・照会を続けます。提供元の受理後はAppを離れても処理と課金が続く場合があります。各ステップで権限と今回の同意を再検証します。提供元のタスクIDがある場合は照会のみ。IDがなく結果不明の場合は停止し、自動再送信しません。本体の表示がアカウント課金の上限を保証するものではありません。',
			'talkRecord.aiProcessingKeyInvalid' => '提供元がKeyを拒否しました。設定 → AIサービスでこのデバイスの設定を確認してください。停止済みで、自動再送はしません。',
			'talkRecord.aiProcessingRunning' => 'このデバイスで処理中です。このページを開いたままにしてください。',
			'talkRecord.aiProcessingStopped' => '処理を停止しました。録音は保持されます。このデバイスのKey・権限・設定と入力を確認してください。すでに送信済みで結果未確認の場合、自動再呼び出しは行いません。',
			'talkRecord.aiProcessingUnknown' => '提供元の結果が不明です。課金済みの可能性があります。送信を停止しました。費用と元の実行は手動で確認が必要で、そのまま再送はできません。',
			'talkRecord.aiUnknownRecoveryConfirm' => '確認済み。二重課金の可能性を受け入れる',
			'talkRecord.aiUnknownRecoveryIntents' => 'ブロック番号 / 不明なリクエスト番号',
			'talkRecord.aiUnknownRecoveryNotice' => '以下の旧リクエストは結果と費用を検証できず、すでに課金されている可能性があります。確認すると同じタスクで新しい実行を作成し、未確認ブロックのみ再リクエストします。二重課金の可能性があります。旧リクエストの事実と結果は保持されます。キャンセルしても復元リクエストは送信されません。',
			'talkRecord.aiUnknownRecoveryRun' => '元の実行',
			'talkRecord.aiUnknownRecoveryTitle' => '不明な実行を確認して再リクエスト',
			'talkRecord.barControlsUnavailable' => '録音コントロールは録音モジュールが提供します。現在のビルドではプレースホルダー表示です',
			'talkRecord.barExpandHint' => '録音状態を表示',
			'talkRecord.barInterrupted' => '録音が中断されました · 再開は手動です',
			'talkRecord.barOriginOrgFallback' => '企業スペース',
			'talkRecord.barOriginPersonal' => '個人スペース',
			'talkRecord.barOriginPrefix' => '送信元',
			'talkRecord.barPaused' => '一時停止中。録音時間には含まれません',
			'talkRecord.barRecording' => '録音中 · 端末内で分割保存',
			'talkRecord.changeConfirmAction' => '変更を確認',
			'talkRecord.changeConfirmClearParticipants' => '新しい場所に適用されない参加者の選択はクリアされます',
			'talkRecord.changeConfirmKeepTitle' => '入力済みのタイトルとメモは保持されます',
			'talkRecord.changeConfirmRecheck' => '処理方法は新しい場所の能力で再検証されます',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => '保存先: ${name}',
			'talkRecord.changeConfirmTitle' => '保存先を変更',
			'talkRecord.cleanupBlockedHoldBody' => '記録は削除済みです。添付ファイルはリーガルホールド（Hold）で保護されています。Hold解除後にクリーンアップが続行されます。',
			'talkRecord.cleanupBlockedHoldTitle' => 'Holdで保護中',
			'talkRecord.cleanupBlockedRetentionBody' => '記録は削除済みです。添付ファイルは保持ルールで保護されています。保持期間終了後にクリーンアップが続行されます。',
			'talkRecord.cleanupBlockedRetentionTitle' => '保持期間未了',
			'talkRecord.cleanupCompleteBody' => '記録と添付ファイルのクリーンアップが完了しました。',
			'talkRecord.cleanupCompleteTitle' => 'クリーンアップ完了',
			'talkRecord.cleanupFailedBody' => '添付ファイルのクリーンアップが完了していません。更新して状態を確認してください。条件を満たせば再試行できます。',
			'talkRecord.cleanupFailedTitle' => 'クリーンアップ失敗',
			'talkRecord.cleanupNoneBody' => '記録はまだクリーンアップ対象になっていません。',
			'talkRecord.cleanupNoneTitle' => 'クリーンアップ未実行',
			'talkRecord.cleanupPendingBody' => 'クリーンアップキューに送信されました。キュー投入=添付ファイルのバイト削除ではありません。',
			'talkRecord.cleanupPendingTitle' => 'クリーンアップ進行中',
			'talkRecord.cleanupProcessorUnconfirmed' => '処理タスクは停止または検証中で、一時音声コピーのクリーンアップ完了は未確認です。更新して進行状況を確認してください。',
			'talkRecord.cleanupRetainedBody' => '一部の添付ファイルは他の正当な業務から参照されているため、物理削除は見送られます。',
			'talkRecord.cleanupRetainedTitle' => '添付ファイルは他の業務から参照中',
			'talkRecord.cleanupRetryAccepted' => '再試行を送信しました。最新のクリーンアップ状態を取得中です。キュー投入=削除ではありません。',
			'talkRecord.cleanupRetryAction' => 'クリーンアップを再試行',
			'talkRecord.cleanupRetryFailedBody' => 'クリーンアップの再試行に失敗しました。しばらくしてからもう一度お試しください。',
			'talkRecord.cleanupRetryPartial' => '再試行は、試行回数を使い果たしクリーンアップ可能な添付ファイルのみ対象です。保護中の添付ファイルは保持されます。',
			'talkRecord.cleanupRetryProtected' => '添付ファイルはホールド・保持・他の有効な参照で保護されているため、強制クリーンアップはできません。',
			'talkRecord.cleanupRetryReconcile' => '同じ再試行リクエストを照合',
			'talkRecord.cleanupRetryRefreshFailed' => '最新状態を取得できませんでした。更新して確認してください。',
			'talkRecord.cleanupRetryUnavailable' => 'クリーンアップ再試行の権限を確認できません。状態を更新してください。',
			'talkRecord.cleanupRetryUnknown' => '送信結果は未確認です。先に更新して確認してください。再送信は同じリクエストを再利用します。',
			'talkRecord.cleanupRetryWaiting' => '再試行可能な条件に未達です。アップロード能力や他の参照が失効した後に状態を更新してください。',
			'talkRecord.cleanupRetrying' => '再試行中…',
			'talkRecord.cleanupUnknownBody' => 'クリーンアップ状態を取得できませんでした。更新して再試行できます。',
			'talkRecord.cleanupUnknownTitle' => 'クリーンアップ状態不明',
			'talkRecord.cleanupWriteOutcomeUnknown' => '添付ファイルの書き込み結果が未確認のため、クリーンアップは未完了です。保護状態は保持され、運用担当者が確認します。更新して進行状況を確認できます。',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '${count}人を選択中',
			'talkRecord.collabParticipantsEmpty' => '参加者が未選択',
			'talkRecord.collabParticipantsLabel' => '参加者',
			'talkRecord.collabParticipantsUnavailable' => '参加者ディレクトリは未接続です。記録を作成後に共有を許可できます。',
			'talkRecord.collabSectionSubtitle' => '任意。企業の記録のみ有効',
			'talkRecord.collabSectionTitle' => 'コラボレーション情報',
			'talkRecord.confirmProcessingUpload' => '処理に同意してアップロード',
			'talkRecord.contextOrgFallback' => '現在の企業',
			'talkRecord.contextPersonal' => '個人スペース',
			'talkRecord.contextSectionTitle' => '現在のスペース',
			'talkRecord.createRecord' => '記録を作成',
			'talkRecord.deleteBackToList' => 'リストに戻る',
			'talkRecord.deleteCleanupSectionTitle' => '添付ファイルのクリーンアップ状態',
			'talkRecord.deleteConfirmAction' => '削除',
			'talkRecord.deleteConfirmBodyPoint1' => '削除後、記録の本文と要約は表示されなくなります。',
			'talkRecord.deleteConfirmBodyPoint2' => '削除すると全員のアクセスを先に取り消します。書き出し済み・保存済みのコピーは回収できません。',
			'talkRecord.deleteConfirmBodyPoint3' => '添付ファイルは保持ルールと参照状況に応じてクリーンアップされます。送信=バイト即時削除ではありません。',
			'talkRecord.deleteConfirmDialogContent' => '削除後、本文は表示されません。書き出し済み・保存済みのコピーは回収できません。',
			'talkRecord.deleteConfirmTitle' => 'この記録を削除しますか？',
			'talkRecord.deleteConflictHint' => '記録が他の人によって更新されました。更新してから再試行してください。',
			'talkRecord.deleteDeleting' => '削除中…',
			'talkRecord.deleteFailedBody' => '削除に失敗しました。しばらくしてからもう一度お試しください。',
			'talkRecord.deleteOnlyOwner' => '作成者のみが記録を削除できます。',
			'talkRecord.deleteRefreshStatus' => 'クリーンアップ状態を更新',
			'talkRecord.deleteStatusFixtureHint' => 'コンポーネント段階: クリーンアップ状態はfixtureのサンプルです。実際の進行状況は連携後に提供されます。',
			'talkRecord.deleteStatusNoContentHint' => '記録の内容は表示されなくなりました。',
			'talkRecord.deleteStatusTitle' => '記録は削除済み',
			'talkRecord.deleteTitle' => '記録を削除',
			'talkRecord.detailNoSpeechBody' => '録音は保持されています。今回の録音に文字起こし可能な音声はありませんでした。',
			'talkRecord.detailNoSpeechTitle' => '文字起こし可能な音声を検出できず',
			'talkRecord.detailRecordOnlyBody' => '文字起こしを要求していないため、原文と要約はまだありません。録音の再生は可能で、会後に文字起こしへアップグレードできます。',
			'talkRecord.detailRecordOnlyTitle' => 'この記録は録音のみ保存',
			'talkRecord.detailTranscribeFailedBodyEditor' => '文字起こしに失敗しました。録音は再生できます。文字起こしを再試行できます。',
			'talkRecord.detailTranscribeFailedBodyViewer' => '文字起こしに失敗しました。録音は再生できます。作成者に再試行を依頼してください。',
			'talkRecord.detailTranscribeFailedTitle' => '文字起こし失敗',
			'talkRecord.detailTranscribeRetry' => '文字起こしを再試行',
			'talkRecord.detailTranscribingBody' => '原文の生成後にここに表示されます。処理中は完了予定時刻を表示しません。',
			'talkRecord.detailTranscribingTitle' => '文字起こし処理中',
			'talkRecord.durationLabel' => '長さ',
			'talkRecord.emptyNeverCreatedSubtitle' => '対面での会話の後、ここに録音と文字起こしを保存します',
			'talkRecord.emptyNeverCreatedTitle' => '対面チャット記録はまだありません',
			'talkRecord.emptyNoMatchSubtitle' => '現在のフィルター・検索語では結果がありません。条件を変えて再試行できます',
			'talkRecord.emptyNoMatchTitle' => '一致する記録がありません',
			'talkRecord.entrySubtitleOrg' => '会議・面談のチームコラボレーション記録',
			'talkRecord.entrySubtitlePersonal' => '対面での会話の録音・文字起こし記録',
			'talkRecord.entryTitle' => '対面チャット記録',
			'talkRecord.exportBlockedInstancePolicy' => '現在のインスタンスは書き出し機能が無効のため、書き出しできません。',
			'talkRecord.exportBlockedNoGrant' => '現在の役割には書き出し権限が付与されていません。作成者の許可またはポリシーでの許可が必要です。',
			'talkRecord.exportBlockedOrgPolicy' => '書き出しは企業ポリシーで無効化されているため、書き出しできません。',
			'talkRecord.exportBlockedUnknown' => '現在の書き出しポリシーを確認できないため、書き出しできません。',
			'talkRecord.exportCapabilitySectionTitle' => '書き出し機能',
			'talkRecord.exportConflictHint' => '記録が他の人によって更新されました。更新してから再試行してください。',
			'talkRecord.exportDownload' => '書き出しファイルを保存',
			'talkRecord.exportDownloadCancelled' => '保存をキャンセルしました。再度保存できます。',
			'talkRecord.exportDownloadFailed' => 'ダウンロードまたは保存に失敗しました。再試行できます',
			'talkRecord.exportDownloadReady' => 'ファイルを保存しました。これは独立したコピーで、権限を取り消してもこのコピーは削除されません。',
			'talkRecord.exportDownloading' => 'ダウンロードして保存を準備中…',
			'talkRecord.exportExpiredBody' => 'ダウンロードリンクの有効期限が切れました。書き出しを再生成してください。',
			'talkRecord.exportExpiredTitle' => '書き出しの期限切れ',
			'talkRecord.exportExpiresAt' => ({required Object date}) => '有効期限: ${date}',
			'talkRecord.exportFailedBody' => '書き出しの生成に失敗しました。再試行できます。',
			'talkRecord.exportFixtureHint' => 'コンポーネント段階: ダウンロードリンクはfixtureのサンプルで、実際のファイルは生成されません。',
			'talkRecord.exportFormatHint' => '書き出しにはテキストのみ含まれ、音声と未許可の参加者情報は含まれません。',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => '書き出し形式',
			'talkRecord.exportFormatTxt' => 'プレーンテキスト .txt',
			'talkRecord.exportGenerate' => '書き出しを生成',
			'talkRecord.exportGenerating' => '生成中…',
			'talkRecord.exportIndependentCopyAck' => '書き出しの独立コピーは回収できないことを了解しました',
			'talkRecord.exportIndependentCopyBody' => '書き出しで生成されるのは独立したコピーです。生成後に記録の削除や権限取り消しでは回収できません。',
			'talkRecord.exportIndependentCopyTitle' => '独立コピーについて',
			'talkRecord.exportQueuedBody' => '生成リクエストを送信しました。キュー投入=生成完了ではないため、後で状態を更新してください。',
			'talkRecord.exportQueuedTitle' => '書き出しキュー待ち',
			'talkRecord.exportReadyBody' => '書き出しファイルをダウンロードできます。ダウンロードリンクの有効期間は短く、期限後は再生成が必要です。',
			'talkRecord.exportReadyTitle' => '書き出し準備完了',
			'talkRecord.exportRefreshState' => '状態を更新',
			'talkRecord.exportRegenerate' => '再生成',
			'talkRecord.exportRemaining' => ({required Object minutes}) => '残り約${minutes}分',
			'talkRecord.exportTitle' => 'テキストを書き出す',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => 'タイトル',
			'talkRecord.fieldTitlePlaceholder' => '任意。後で探しやすくなります',
			'talkRecord.filterAll' => 'すべて',
			'talkRecord.filterOwned' => '自分が作成',
			'talkRecord.filterShared' => '共有されています',
			'talkRecord.grantEditCandidateEmpty' => '許可できる候補がいません',
			'talkRecord.grantEditCandidateSearchHint' => '名前またはアカウントを検索',
			'talkRecord.grantEditCandidateSection' => '許可する人を選択',
			'talkRecord.grantEditCandidatesUnavailable' => '候補ディレクトリは現在利用できません。しばらくしてからもう一度お試しください。',
			'talkRecord.grantEditConflict' => '許可が他の人によって更新されました。戻って名簿を更新してから再試行してください。設定は保持されています。',
			'talkRecord.grantEditExpiresHint' => '任意。設定すると相手は期限後に自動的にアクセスを失います。',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => '${date} に期限切れ',
			'talkRecord.grantEditExpiresSectionTitle' => '有効期限',
			'talkRecord.grantEditExportBlockedOrg' => '書き出しは企業ポリシーで無効化されているため、許可で有効にできません。',
			'talkRecord.grantEditExportBlockedUnknown' => '現在の書き出しポリシーを確認できないため、書き出しを有効にできません。',
			'talkRecord.grantEditExportSectionTitle' => '書き出しを許可',
			'talkRecord.grantEditGranteeLabel' => '被許可者',
			'talkRecord.grantEditRoleEditorHint' => '原文と発言者の校正、共有メモの編集が可能。共有管理や削除はできません。',
			'talkRecord.grantEditRoleSectionTitle' => '役割',
			'talkRecord.grantEditRoleViewerHint' => '記録の閲覧と音声の再生は可能。内容の変更はできません。',
			'talkRecord.grantEditSave' => '権限を保存',
			'talkRecord.grantEditSaveFailed' => '保存に失敗しました。しばらくしてからもう一度お試しください。設定は保持されています。',
			'talkRecord.grantEditSaving' => '処理中…',
			'talkRecord.grantEditTitle' => '権限を編集',
			'talkRecord.grantEditTitleNew' => '許可を追加',
			'talkRecord.invalidBack' => '戻る',
			'talkRecord.invalidBody' => 'この内容は現在表示できません。存在しないか、閲覧権限がありません。',
			'talkRecord.invalidTitle' => '現在表示できません',
			'talkRecord.keepRecordingLocal' => '後で処理。この端末に保持',
			'talkRecord.listTitle' => '対面チャット記録',
			'talkRecord.loadFailedAction' => '再試行',
			'talkRecord.loadFailedTitle' => '記録の読み込みに失敗しました',
			'talkRecord.localDraftBadge' => '端末内ドラフト',
			'talkRecord.markDefaultText' => '手動ハイライト',
			'talkRecord.markPillPrefix' => 'ハイライト',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => '1回の録音は最長${minutes}分',
			'talkRecord.micDeniedMessage' => '対面チャット記録には現場の音声を録音するためマイクの使用が必要です。現在権限が拒否されています。再試行するか、システム設定で有効にしてください。',
			'talkRecord.micDeniedTitle' => 'マイクの権限が必要です',
			'talkRecord.micOpenSettings' => '設定に移動',
			'talkRecord.micRetry' => '再試行',
			'talkRecord.microphoneStopUnconfirmed' => '録音の停止が未確認です。停止を再試行してください。それでも失敗する場合は、アプリを終了してシステムのマイク表示を確認してください。',
			'talkRecord.moreActionsCancel' => 'キャンセル',
			'talkRecord.moreActionsTitle' => 'その他の操作',
			'talkRecord.notesCancel' => 'キャンセル',
			'talkRecord.notesConflictHint' => 'メモが他の人によって更新されました。更新してから再試行してください。現在の入力は保持されています。',
			'talkRecord.notesEditAction' => '編集',
			'talkRecord.notesEmpty' => '追加メモはまだありません',
			'talkRecord.notesFailedHint' => '保存に失敗しました。しばらくしてからもう一度お試しください。現在の入力は保持されています。',
			'talkRecord.notesPlaceholder' => '会議の結論や背景情報などを補足',
			'talkRecord.notesReadonlyHint' => '記録と共有されます。現在は読み取り専用です。',
			'talkRecord.notesSave' => 'メモを保存',
			'talkRecord.notesSavedHint' => 'メモを保存しました',
			'talkRecord.notesSharedHint' => '記録と共有され、この記録を閲覧できる全員に表示されます。',
			'talkRecord.notesTitle' => '共有の追加メモ',
			'talkRecord.noticeCheckbox' => '今回の録音とその扱いについて現場の参加者に通知しました',
			'talkRecord.noticeHint' => '録音開始前に通知済みであることを確認する必要があります',
			'talkRecord.notificationRequiredMessage' => 'バックグラウンド録音の可視性を保つため、アプリ通知を許可し、システム設定で録音通知チャンネルを有効にしてください。有効化後にこのページへ戻って再試行してください。今回の録音はまだ開始されていません。',
			'talkRecord.notificationRequiredTitle' => '録音通知を有効にする',
			'talkRecord.openNotificationSettings' => '通知設定に移動',
			'talkRecord.participantsAddGuest' => 'ゲストを追加',
			'talkRecord.participantsConflict' => '名簿が更新され、最新の内容に反映されました。確認して編集し直してください。',
			'talkRecord.participantsGuestLabel' => 'ゲストの名前またはラベル',
			'talkRecord.participantsInfoHint' => '参加者は実際の出席者の記録にのみ使用され、記録の自動共有や発言者の確認を意味するものではありません。',
			'talkRecord.participantsInvalid' => '最大100人まで選択してください。ゲストラベルは1〜120文字で重複不可です。メンバーの資格は変更されている可能性があるため、名簿を確認してください。',
			'talkRecord.participantsNoResults' => '一致する連絡先や同僚がいません。検索をお試しください。',
			'talkRecord.participantsRemove' => '参加者を削除',
			'talkRecord.participantsSaveFailed' => '保存結果を確認できませんでした。現在の選択は保持されています。再試行するか更新してください。',
			'talkRecord.playbackPauseLabel' => '一時停止',
			'talkRecord.playbackPlayLabel' => '再生',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => '再生位置 ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => '再生セッションを利用できません。再試行できます',
			'talkRecord.playbackUnavailable' => '現在再生の権限がありません',
			'talkRecord.prepareTitle' => '対面チャット記録を作成',
			'talkRecord.processingReasonLoadFailed' => '処理能力を取得できなかったため、今回は録音のみとして扱います。',
			'talkRecord.processingReasonQuota' => '文字起こしのクォータが現在利用できないため、今回は録音のみ保存します。録音には影響しません。',
			'talkRecord.processingReasonUnavailable' => '現在のインスタンスには文字起こしサービスが未設定のため、今回は録音のみ保存します。',
			'talkRecord.processingRecordOnly' => '録音のみ',
			'talkRecord.processingRecordOnlyHint' => '録音のみ保存し、いつでも再生できます。会後に詳細ページで文字起こしへアップグレードできます。',
			'talkRecord.processingRecoveryHint' => '処理の告知または処理器の設定が更新されました。確認後、下の現在のバージョンでアップロードし、当初選択した処理方法を実行します。録音時の告知履歴は変更されません。',
			'talkRecord.processingRecoveryTitle' => '録音の処理を確認',
			'talkRecord.processingRecoveryUnavailable' => '現在処理器を利用できません。録音は端末内に保持され、復旧後に再度アップロードできます。',
			'talkRecord.processingSectionTitle' => '処理方法',
			'talkRecord.processingSummarize' => '文字起こし＋要約',
			'talkRecord.processingTranscribe' => 'テキスト化（文字起こし）',
			'talkRecord.recordingUnavailableMessage' => '未終了の録音、マイクの権限、端末のストレージ容量を確認してください。ドラフトと既存の分割データは保持されています。',
			'talkRecord.recordingUnavailableTitle' => '現在録音を開始できません',
			'talkRecord.resultBack' => '戻る',
			'talkRecord.retentionPolicyLabel' => '保存期間',
			'talkRecord.retryRecordingUpload' => 'アップロードを再試行',
			'talkRecord.returnToPlayback' => '再生位置に戻る',
			'talkRecord.roleEditor' => '編集者',
			'talkRecord.roleEditorHint' => '原文と発言者の校正、共有メモの編集が可能。共有と削除は作成者が管理します。',
			'talkRecord.roleOwner' => '作成者',
			'talkRecord.roleViewer' => '閲覧者',
			'talkRecord.saveLocationEmpty' => '選択できる保存先がありません',
			'talkRecord.saveLocationOrgSection' => '権限のある企業',
			'talkRecord.saveLocationPersonalSection' => '個人',
			'talkRecord.saveLocationTitle' => '保存先',
			'talkRecord.saveLocationWorkspaceOptional' => 'ワークスペースを指定しない',
			'talkRecord.saveToChangeAction' => '変更',
			'talkRecord.saveToSectionTitle' => '保存先',
			'talkRecord.searchHint' => '対面チャット記録を検索',
			'talkRecord.segmentAdoptServer' => 'サーバー稿を採用',
			'talkRecord.segmentConflictBody' => '入力は保持されています。サーバーの最新稿と比較してから再送信できます。保存時はあなたの入力が優先されます。',
			'talkRecord.segmentConflictTitle' => 'バージョン競合: 原文が他の人によって変更されました',
			'talkRecord.segmentEditLabel' => 'テキストを校正',
			'talkRecord.segmentEditPlaceholder' => '文字起こしテキストを修正',
			'talkRecord.segmentEditTitle' => '断片の校正',
			'talkRecord.segmentHumanEditedPill' => '手動修正',
			'talkRecord.segmentListenLabel' => ({required Object time}) => '${time} を再生',
			'talkRecord.segmentOriginalLabel' => '原稿',
			'talkRecord.segmentResubmit' => '再送信',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => '${speaker} による ${time} の発言',
			'talkRecord.segmentSave' => '校正を保存',
			'talkRecord.segmentSaveFailed' => '保存に失敗しました。しばらくしてからもう一度お試しください。入力は保持されています。',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => '時点 ${time}',
			'talkRecord.shareAddEntryOrg' => '同僚を追加',
			'talkRecord.shareAddEntryPersonal' => '連絡先を追加',
			'talkRecord.shareAddHintOrg' => '現在の企業内でワークスペース権限を満たす同僚を許可できます',
			'talkRecord.shareAddHintPersonal' => '既存の連絡先を許可できます',
			'talkRecord.shareAllowExportPill' => '書き出し可',
			'talkRecord.shareCardSendCancelled' => '送信をキャンセルしました。新しいカードは送信されていません。',
			'talkRecord.shareCardSendFailed' => '送信に失敗しました。再試行できます',
			'talkRecord.shareCardSendPending' => '送信キューに追加されました。サーバー確認はまだです。会話で確認してください。再試行してもメッセージが重複作成されることはありません。',
			'talkRecord.shareCardSenderUnavailable' => '現在、会話選択を開けません。戻ってから再試行してください。',
			'talkRecord.shareCardSending' => '処理中…',
			'talkRecord.shareCardSent' => 'カードを送信しました（サンプル）',
			'talkRecord.shareConflictHint' => '許可が他の人によって更新されました。更新してから再試行してください。',
			'talkRecord.shareEditorCannotManageAcl' => '編集者は共有権限の管理や記録の削除はできません。調整が必要な場合は作成者に連絡してください。',
			'talkRecord.shareEmptyBody' => 'この記録は既定では自分のみ表示されます。明示的に許可すると、相手が閲覧と再生を行えます。',
			'talkRecord.shareEmptyTitle' => 'まだ誰も許可していません',
			'talkRecord.shareExpiresPill' => ({required Object date}) => '有効期限: ${date}',
			'talkRecord.shareGrantEditAction' => '編集',
			'talkRecord.shareGrantRevokeAction' => '取り消す',
			'talkRecord.shareGrantRoleEditor' => '校正と編集が可能',
			'talkRecord.shareGrantRoleViewer' => '閲覧と再生が可能',
			'talkRecord.shareManageTitle' => '共有の管理',
			'talkRecord.shareMyPermissionNone' => '現在、この記録の許可情報がありません。共有は作成者が管理します。',
			'talkRecord.shareMyPermissionReadonly' => 'この記録の閲覧と再生が可能です。共有権限は作成者が管理します。',
			'talkRecord.shareMyPermissionTitle' => '自分の権限',
			'talkRecord.shareOwnerRowHint' => '作成者は常に閲覧と共有の管理が可能です',
			'talkRecord.shareOwnerRowLabel' => '自分 · 作成者',
			'talkRecord.shareRevokeConfirmAction' => '取り消す',
			'talkRecord.shareRevokeConfirmBody' => '元の記録にアクセスできなくなります。書き出し済み・保存済みのコピーは回収できません。',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => '${name} のアクセス権を取り消しますか？',
			'talkRecord.shareRevokeFailedBody' => '取り消しに失敗しました。しばらくしてからもう一度お試しください。',
			'talkRecord.shareRevokeFailedTitle' => '取り消せませんでした',
			'talkRecord.shareRosterSectionTitle' => '閲覧できる人',
			'talkRecord.shareSaveFeedback' => '権限を保存しました',
			'talkRecord.shareSendCard' => 'カードを送信',
			'talkRecord.shareSendCardHint' => '対面チャット記録カードを生成して同僚に送信します。相手は自分の権限で閲覧します。',
			'talkRecord.shareSendNeedsGrant' => '先に許可を追加すると共有カードを送信できます。',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => '現在の公開範囲: ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => '自分のみ表示',
			'talkRecord.shareVisibilitySectionTitle' => '現在の公開範囲',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => '${count}人に共有済み',
			'talkRecord.speakerAnonymousPill' => '匿名',
			'talkRecord.speakerAudition' => '断片を試聴',
			'talkRecord.speakerClaimConflict' => 'この話者は他の人によってクレーム済みです。作成者が手動で修正してください。',
			'talkRecord.speakerClaimSelf' => '自分だとクレーム',
			'talkRecord.speakerDirectoryUnavailable' => '参加者ディレクトリが未接続のため、現在同僚を選択できません。表示名を先に設定できます。',
			'talkRecord.speakerManualPill' => '手動マーク',
			'talkRecord.speakerMarkColleague' => '同僚としてマーク',
			'talkRecord.speakerSelfClaimPill' => '本人クレーム済み',
			'talkRecord.speakerSetName' => '表示名を設定',
			'talkRecord.speakerSetNameConfirm' => '保存',
			'talkRecord.speakerSetNameTitle' => '表示名を設定',
			'talkRecord.speakerSourceHint' => 'この署名は手動マークまたは本人クレームであり、身分認証ではありません。',
			'talkRecord.speakerUnknown' => '不明な話者',
			'talkRecord.speakersEntry' => '発言者の校正',
			'talkRecord.speakersScopeHint' => '話者の設定はこの記録のみに適用されます。手動マーク=本人認証ではなく、声紋プロファイルも作成しません。',
			'talkRecord.speakersTitle' => '発言者の校正',
			'talkRecord.startRecording' => '録音を開始',
			'talkRecord.statusAssembling' => '音声を結合中',
			'talkRecord.statusNoSpeech' => '文字起こし可能な音声なし',
			'talkRecord.statusRecordOnly' => '録音のみ',
			'talkRecord.statusRecording' => '録音中',
			'talkRecord.statusTranscribeFailed' => '文字起こし失敗。録音は再生可能',
			'talkRecord.statusTranscribeQueued' => '文字起こし待ち',
			'talkRecord.statusTranscribeReady' => '文字起こし済み',
			'talkRecord.statusTranscribeRunning' => '文字起こし中',
			'talkRecord.statusUploadFailed' => 'アップロード失敗。再試行できます',
			'talkRecord.statusUploading' => 'アップロード中',
			'talkRecord.statusVerifying' => 'アップロード検証中',
			'talkRecord.summaryActionsTitle' => 'TODOドラフト',
			'talkRecord.summaryAssigneeUnset' => '担当者未定',
			'talkRecord.summaryDecisionsTitle' => '議論のポイント',
			'talkRecord.summaryDraftBadge' => 'AI整理ドラフト · 使用前に確認してください',
			'talkRecord.summaryFailed' => '要約の生成に失敗しました。後でもう一度お試しください。',
			'talkRecord.summaryJumpToSource' => '原文の出所を表示',
			'talkRecord.summaryNoSource' => '原文がまだなく、要約を生成できません。',
			'talkRecord.summaryNotGenerated' => '原文は生成済みですが、要約は未要求です。',
			'talkRecord.summaryQueued' => '要約はキュー待ちです。生成後に表示されます。',
			'talkRecord.summaryRunning' => '要約を整理中。生成後に表示されます。',
			'talkRecord.summarySectionTitle' => '要約',
			'talkRecord.summaryStaleBanner' => '原文または署名が更新されたため、要約が古い可能性があります',
			'talkRecord.summaryUnavailable' => '現在のインスタンスには要約サービスが未設定です。',
			'talkRecord.tabSummary' => '要約',
			'talkRecord.tabTranscript' => '原文',
			'talkRecord.transcriptEmpty' => '原文の断片はまだありません',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '${count}件が一致。時点をタップして再生位置へ',
			'talkRecord.transcriptNoHit' => '一致する断片がありません',
			'talkRecord.transcriptSearchHint' => '原文のキーワードを検索',
			'talkRecord.transferBackToDetail' => '詳細に戻る',
			'talkRecord.transferCandidateEmpty' => '条件を満たす候補の同僚がいません',
			'talkRecord.transferCandidateHint' => '候補は現在の企業内でワークスペース権限を満たす同僚です。最終的な資格はサーバーが判定します。',
			'talkRecord.transferCandidateSectionTitle' => '新しい責任者を選択',
			'talkRecord.transferConfirmAction' => '移管を確認',
			'talkRecord.transferConfirmKeepOff' => '移管後、閲覧権限は保持されず、この記録を管理することもできません。',
			'talkRecord.transferConfirmKeepOn' => '移管後も閲覧権限は保持されますが、管理権限は新しい責任者に移ります。',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => '管理責任を移管します: ${name}',
			'talkRecord.transferConfirmTitle' => '管理責任を移管しますか？',
			'talkRecord.transferConflictHint' => '記録が他の人によって更新されました。更新してから再試行してください。',
			'talkRecord.transferCreatedByHint' => '作成者の記録は変更されません。この操作と共有権限は相互に独立です。',
			'talkRecord.transferFailedBody' => '移管に失敗しました。しばらくしてからもう一度お試しください。',
			'talkRecord.transferKeepDefaultHint' => '既定では保持しません: 移管後、この記録にアクセスできなくなります。',
			'talkRecord.transferKeepOnHint' => '保持すると閲覧と再生は引き続き可能ですが、共有と削除は新しい責任者が管理します。',
			'talkRecord.transferKeepSectionTitle' => '元の責任者のアクセス',
			'talkRecord.transferKeepViewer' => '移管後も閲覧権限を保持',
			'talkRecord.transferOnlyOwner' => '現在の管理責任者のみが管理責任を移管できます。',
			'talkRecord.transferPersonalUnsupported' => '個人の記録は現在、管理責任の移管に対応していません。',
			'talkRecord.transferScopeHint' => '移管は管理責任者のみ変更します。記録の帰属（企業とワークスペース）は変更されません。',
			'talkRecord.transferSubmit' => '管理責任を移管',
			'talkRecord.transferSubmitting' => '移管中…',
			'talkRecord.transferSuccessKeptAccess' => '閲覧権限は引き続き保持されています。共有の管理は新しい責任者が行います。',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => '新しい責任者: ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => '記録の帰属は変更されていません（企業とワークスペースは不変）。',
			'talkRecord.transferSuccessTitle' => '管理責任を移管しました',
			'talkRecord.transferTitle' => '管理責任の移管',
			'talkRecord.untitledRecord' => '無題の記録',
			'talkRecord.uploadNoticeHint' => '現在の録音の告知を確認してください。今回の確認は今のアップロードに使用されます。録音開始時の告知履歴は書き換えられず、保存スペースも変更されません。',
			'talkRecord.uploadNoticeTitle' => 'アップロード前の確認',
			'talkRecord.uploadRecording' => '録音をアップロード',
			'talkRecord.visibilityOwnerOnly' => '自分のみ表示',
			'talkRecord.visibilityShared' => '共有済み',
			'welcome.step1Title' => 'シンプルな接続',
			'welcome.step1Desc' => 'シームレスなコミュニケーションの喜びを体験してください。 いつでも、どこでも。',
			'welcome.step2Title' => '安全でプライベート',
			'welcome.step2Desc' => 'エンドツーエンド暗号化 あなたの個人的な瞬間を厳格に保護します。',
			'welcome.step3Title' => '探索準備はできましたか？',
			'welcome.step3Desc' => '活気あるコミュニティに参加してください。 会話を始めましょう！',
			'welcome.next' => '次へ',
			'welcome.getStarted' => '始める',
			'welcome.skip' => 'スキップ',
			'workspace.navOverview' => '概要',
			'workspace.navProjects' => 'プロジェクト',
			'workspace.navChannels' => 'チャンネル',
			'workspace.navGroups' => 'グループ',
			'workspace.pickerTitle' => 'マイワークスペース',
			'workspace.switchWorkspace' => 'ワークスペースを切り替え',
			'workspace.pickerEmptyTitle' => 'ワークスペースはまだありません',
			'workspace.pickerEmptySubtitle' => 'ワークスペースを作成して、3分でチームコラボレーションを始めましょう（AnnouncementsチャンネルとGeneralグループを自動作成）',
			'workspace.archivedBadge' => 'アーカイブ済み',
			'workspace.emptyNoWorkspace' => 'まずワークスペースを選択または作成してください',
			'workspace.experienceModePersonal' => '個人',
			'workspace.switchToPersonal' => '個人に切り替え',
			'workspace.createTitle' => 'ワークスペースを作成',
			'workspace.createDesc' => '一度の作成で自動的に完了します：ワークスペース、あなた（Ownerのワークスペースメンバー）、AnnouncementsチャンネルとGeneralグループ。全て成功、または全てロールバックされます。',
			'workspace.createNameLabel' => 'ワークスペース名',
			'workspace.createNameHint' => '例：サイトリニューアルプロジェクト',
			'workspace.createNameRequired' => 'ワークスペース名は空にできません',
			'workspace.createSubmit' => '作成',
			'workspace.createEntry' => 'ワークスペースを作成',
			'workspace.createSuccess' => 'ワークスペースを作成しました',
			'workspace.createIdempotentHit' => '同名のワークスペースが既に存在するため、そのまま開きます',
			'workspace.createTemplateTitle' => '自動的に初期化されます',
			'workspace.createTemplateChannel' => 'Announcementsチャンネル（あなたはチャンネルの配信者と購読者になります）',
			'workspace.createTemplateGroup' => 'Generalグループ（あなたはグループメンバーになります）',
			'workspace.createTemplateOwner' => 'あなたはワークスペースのOwner（ワークスペースメンバー）になります',
			'workspace.overviewTitle' => '概要',
			'workspace.overviewResources' => 'リソース概要',
			'workspace.overviewPinnedContent' => 'チャンネルのピン留めコンテンツ',
			'workspace.overviewPinnedEmpty' => 'チャンネルにピン留めコンテンツはまだありません。グループのお知らせはここに集約されません（お知らせは各グループに属します）',
			'workspace.overviewRecentFiles' => '最近のファイル',
			'workspace.overviewRecentFilesEmpty' => '最近アップロードしたファイルがここに表示されます。添付ファイルは各チャンネル内でも確認できます',
			'workspace.membersTitle' => 'ワークスペースメンバー',
			'workspace.membersCountLabel' => ({required Object count}) => '${count}人のメンバー',
			'workspace.membersEmpty' => 'ワークスペースメンバーはまだいません',
			'workspace.membersEmptySubtitle' => '登録済みユーザーをワークスペースメンバーとして招待します（Owner / Member / Guest）',
			'workspace.membersViewAll' => 'すべて表示',
			'workspace.projectsEmptyTitle' => 'プロジェクトはまだありません',
			'workspace.projectsEmptySubtitle' => 'プロジェクトは明確な成果目標の追跡に使います。チャンネルとグループだけのコミュニティ型ワークスペースでも同様に利用できます',
			'workspace.channelsEmptyTitle' => 'ワークスペースのチャンネルはまだありません',
			'workspace.channelsEmptySubtitle' => 'チャンネルはコンテンツの継続配信（お知らせ/資料）に使い、ディスカッションはグループへ',
			'workspace.channelTileSubtitle' => ({required Object count}) => '購読者${count}人',
			'workspace.channelDetailTitle' => 'チャンネル',
			'workspace.groupsEmptyTitle' => 'ワークスペースのグループにはまだ参加していません',
			'workspace.groupsEmptySubtitle' => 'グループはワークスペース内のリアルタイムディスカッションの場です（チャットはここからのみ）',
			'workspace.groupTileSubtitle' => ({required Object count}) => 'グループメンバー${count}人',
			'workspace.inviteTitle' => 'ワークスペースメンバーを招待',
			'workspace.inviteDesc' => '招待できるのは登録済みユーザーのみです。ワークスペースへの参加だけでは、グループへの参加やチャンネルの購読は自動的に行われません。同時にGeneralグループへ参加させ、Announcementsチャンネルへの招待を送ることができます',
			'workspace.inviteSearchHint' => 'ユーザー名 / ユーザーIDで検索',
			'workspace.inviteEntry' => 'ワークスペースメンバーを招待',
			'workspace.inviteJoinGroupOption' => '同時にGeneralグループに参加（グループメンバーになります）',
			'workspace.inviteSubscribeChannelOption' => '同時にAnnouncementsチャンネルへ招待を送る',
			'workspace.inviteOptionUnavailable' => '対応するリソースが見つからず、このオプションは利用できません',
			'workspace.inviteSubmit' => '招待を送信',
			'workspace.inviteResultsTitle' => '結果（3件それぞれ独立）',
			'workspace.inviteResultWorkspace' => 'ワークスペースに参加（ワークスペースメンバーになります）',
			'workspace.inviteResultGroup' => 'Generalグループに参加（グループメンバーになります）',
			'workspace.inviteResultChannel' => 'Announcementsチャンネルへ招待を送信（相手が承認すると購読者になります）',
			'workspace.resultIdle' => '未実行',
			'workspace.resultRunning' => '実行中',
			'workspace.resultSuccess' => '成功しました',
			'workspace.resultFailed' => '失敗しました',
			'workspace.joinEntry' => 'ワークスペースに参加',
			'workspace.joinByTeamCode' => 'チームコードでワークスペースに参加',
			'workspace.joinTitle' => 'ワークスペースに参加',
			'workspace.joinDesc' => 'チームコードを入力するとワークスペースに参加できます',
			'workspace.joinCodeLabel' => 'チームコード',
			'workspace.joinCodeHint' => '8桁の大文字英字または数字',
			'workspace.joinSubmit' => '参加',
			'workspace.joinSuccess' => ({required Object name}) => '「${name}」に参加しました',
			'workspace.joinAlreadyMember' => 'すでにこのワークスペースに参加しています',
			'workspace.joinInvalidCode' => 'チームコードが無効または期限切れです',
			'workspace.joinExpiredCode' => 'チームコードの有効期限が切れています',
			'workspace.inviteCodeSectionTitle' => 'チームコードで招待',
			'workspace.inviteCodeGenerate' => 'チームコードを生成',
			'workspace.inviteCodeCopy' => 'コピー',
			'workspace.inviteCodeRevoke' => '取り消す',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => '有効期限：${expiresAt} まで',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => 'ワークスペースメンバー ${name} を削除',
			'workspace.removeMemberDesc' => '削除すると、このメンバーのワークスペースへのアクセスは即時に無効になります。未完了のタスクや担当プロジェクトがある場合、サーバーが競合リストを返し、今回の削除は取り消されます',
			'workspace.removeMemberConfirm' => '削除を確認',
			'workspace.changeRoleTitle' => ({required Object name}) => '${name} のワークスペースロールを変更',
			'workspace.transferTitle' => ({required Object name}) => 'メインOwnerを ${name} に移譲',
			'workspace.transferDesc' => '移譲後、あなたは通常のワークスペースメンバー（Member）になり、相手が全ての管理権を取得します',
			'workspace.transferConfirm' => '移譲を確認',
			'workspace.governanceTitle' => 'ワークスペース管理',
			'workspace.brandingEntry' => 'ブランド設定（名前 / Logo / メインカラー）',
			'workspace.archiveEntry' => 'ワークスペースをアーカイブ',
			'workspace.restoreEntry' => 'ワークスペースを復元',
			'workspace.archiveTitle' => 'ワークスペースをアーカイブ',
			'workspace.archiveDesc' => 'アーカイブ後は全員が閲覧のみ可能（書き込み操作はサーバーで拒否されます）。いつでも復元できます',
			'workspace.archiveConfirm' => 'アーカイブを確認',
			'workspace.restoreTitle' => 'ワークスペースを復元',
			'workspace.restoreDesc' => '復元すると、ワークスペースは読み書き可能に戻ります',
			'workspace.restoreConfirm' => '復元を確認',
			'workspace.archivedBanner' => 'ワークスペースはアーカイブ済みです：コンテンツは閲覧でき、書き込み操作は無効になっています。Ownerはメンバーページから復元できます',
			'workspace.brandingTitle' => 'ワークスペースブランド',
			'workspace.brandingNameLabel' => 'ブランド名',
			'workspace.brandingLogoLabel' => 'LogoのURL',
			'workspace.brandingLogoHint' => 'https://…（ワークスペースLogo画像のURL）',
			'workspace.brandingColorLabel' => 'メインカラー primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => '#RRGGBB / #AARRGGBB のみ対応。無効な値はデフォルトのテーマカラーに戻ります',
			'workspace.brandingColorInvalid' => 'メインカラーの形式が正しくありません。#RRGGBB / #AARRGGBB のみ対応しています',
			'workspace.brandingSaved' => 'ブランド設定を保存しました',
			'workspace.brandingPreview' => 'メインカラープレビュー',
			'workspace.brandingPreviewApplied' => '現在のメインカラーはワークスペース内で反映されます',
			'workspace.brandingPreviewFallback' => '未設定または無効な値の場合、デフォルトのテーマカラーを使用します',
			'workspace.projectCreateEntry' => '新規プロジェクト',
			'workspace.projectCreateTitle' => '新規プロジェクト',
			'workspace.projectNameLabel' => 'プロジェクト名',
			'workspace.projectNameHint' => '例：サイトリニューアル',
			'workspace.projectNameRequired' => 'プロジェクト名は空にできません',
			'workspace.projectDescLabel' => 'プロジェクトの説明（任意）',
			'workspace.projectDescHint' => 'このプロジェクトは何を成果として届けますか？',
			'workspace.projectSubmit' => '作成',
			'workspace.projectCreateSuccess' => 'プロジェクトを作成しました',
			'workspace.projectDetailTitle' => 'プロジェクト詳細',
			'workspace.projectOwnerLabel' => '担当者',
			'workspace.projectStatusLabel' => 'ステータス',
			'workspace.projectStatusActive' => '進行中',
			'workspace.projectStatusDone' => '完了',
			'workspace.projectMarkDone' => '完了としてマーク',
			'workspace.projectReopen' => 'プロジェクトを再オープン',
			'workspace.projectStatusChanged' => 'プロジェクトのステータスを更新しました',
			'workspace.projectTasksSection' => 'タスク',
			'workspace.taskNewEntry' => '新規タスク',
			'workspace.taskFormCreateTitle' => '新規タスク',
			'workspace.taskFormEditTitle' => 'タスクを編集',
			'workspace.taskTitleLabel' => 'タスクのタイトル',
			'workspace.taskTitleRequired' => 'タスクのタイトルは空にできません',
			'workspace.taskAssigneeLabel' => '担当者（ワークスペースメンバー）',
			'workspace.taskAssigneeNone' => '担当者を未指定',
			'workspace.taskAssigneeRefresh' => '担当者候補を更新',
			'workspace.taskSubmitCreate' => 'タスクを作成',
			'workspace.taskSubmitSave' => '保存する',
			'workspace.taskCreatedToast' => 'タスクを作成しました',
			'workspace.taskExistingToast' => '同じタイトルのタスクが既に存在するため、既存のタスクを使用します',
			'workspace.taskUpdatedToast' => 'タスクを保存しました',
			'workspace.taskFilterAll' => 'すべて',
			'workspace.taskStatusTodo' => '未着手',
			'workspace.taskStatusDoing' => '進行中',
			'workspace.taskStatusReview' => 'レビュー中',
			'workspace.taskStatusDone' => '完了',
			'workspace.taskAdvanceTo' => ({required Object status}) => '「${status}」へ進める',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => '${title} を差し戻す…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => '「${status}」に移動しました',
			'workspace.taskEmptyTitle' => 'タスクはまだありません',
			'workspace.taskEmptySubtitle' => '4つのステータスで実行を追跡します：TODO → 進行中 → レビュー中 → 完了',
			'workspace.projectsLoadMore' => 'さらに読み込む',
			'workspace.projectW2SectionTitle' => 'プロジェクトコラボレーション',
			'workspace.projectMembersEntry' => 'メンバー',
			'workspace.projectMilestonesEntry' => 'マイルストーン',
			'workspace.projectChannelsEntry' => 'プロジェクトチャンネル',
			'workspace.projectInsightsEntry' => 'コンテンツ集約',
			'workspace.projectNoPermission' => '権限がありません：プロジェクトメンバー、プロジェクト担当者、またはワークスペースのOwnerのみ閲覧できます',
			'workspace.projectGuestReadonly' => 'ゲスト（Guest）はプロジェクトを閲覧のみ可能です',
			'workspace.projectLoadMore' => 'さらに読み込む',
			'workspace.projectMembersTitle' => 'プロジェクトメンバー',
			'workspace.projectMemberEmptyTitle' => 'プロジェクトメンバーはまだいません',
			'workspace.projectMemberEmptySubtitle' => 'プロジェクト担当者は登録済みユーザーをこのプロジェクトに招待できます',
			'workspace.projectMemberInviteTitle' => 'プロジェクトメンバーを招待',
			'workspace.projectMemberInviteFieldHint' => '招待する登録済みユーザーのID',
			'workspace.projectMemberInviteInvalidUid' => '有効なユーザーIDを入力してください',
			'workspace.projectMemberInviteSubmit' => '招待',
			'workspace.projectMemberInviteSuccess' => 'プロジェクトメンバーに追加しました',
			'workspace.projectMemberInviteExisting' => 'このユーザーは既にプロジェクトメンバーです',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => 'プロジェクトメンバー ${name} を削除',
			'workspace.projectMemberRemoveConfirmDesc' => '削除すると、このユーザーはこのプロジェクトのコンテンツにアクセスできなくなります（再招待可能）',
			'workspace.projectMemberRemoveSubmit' => '削除',
			'workspace.projectMemberRemovedToast' => '削除しました',
			'workspace.projectMemberAlreadyRemovedToast' => 'このユーザーは既にプロジェクトメンバーではありません',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => 'プロジェクト担当者を ${name} に移譲',
			'workspace.projectMemberTransferDesc' => '移譲後、相手がこのプロジェクトの完全な管理権を取得します',
			'workspace.projectMemberTransferConfirm' => '移譲を確認',
			'workspace.projectMemberTransferDoneToast' => 'プロジェクト担当者を移譲しました',
			'workspace.projectMilestonesTitle' => 'マイルストーン',
			'workspace.projectMilestoneEmptyTitle' => 'マイルストーンはまだありません',
			'workspace.projectMilestoneEmptySubtitle' => 'マイルストーンでプロジェクトの重要な節目を記録します（計画中 → 達成、一方通行）',
			'workspace.projectMilestoneCreateTitle' => '新規マイルストーン',
			'workspace.projectMilestoneNameLabel' => '名前',
			'workspace.projectMilestoneNameRequired' => 'マイルストーン名は空にできません',
			'workspace.projectMilestoneDueDateLabel' => '期日（YYYY-MM-DD、任意）',
			'workspace.projectMilestoneDueDateInvalid' => '日付の形式はYYYY-MM-DDにしてください',
			'workspace.projectMilestoneCreateSubmit' => '作成',
			'workspace.projectMilestoneCreatedToast' => 'マイルストーンを作成しました',
			'workspace.projectMilestoneFilterAll' => 'すべて',
			'workspace.projectMilestoneFilterPlanned' => '計画中',
			'workspace.projectMilestoneFilterReached' => '達成済み',
			'workspace.projectMilestoneReach' => '達成としてマーク',
			'workspace.projectMilestoneReachedToast' => 'マイルストーンを達成しました',
			'workspace.projectMilestoneAlreadyReachedToast' => 'このマイルストーンは既に達成済みです',
			'workspace.projectMilestoneReachedHint' => '達成済み（取り消せません）',
			'workspace.projectMilestoneDueLabel' => '期日',
			'workspace.projectChannelsTitle' => 'プロジェクトチャンネル',
			'workspace.projectChannelEmptyTitle' => '関連チャンネルはまだありません',
			'workspace.projectChannelEmptySubtitle' => 'ワークスペースのチャンネルを関連付けると、そのピン留めコンテンツと最近の投稿がこのプロジェクトに集約されます',
			'workspace.projectChannelLinkTitle' => '関連付けるチャンネルを選択',
			'workspace.projectChannelNoCandidate' => '関連付けられる候補チャンネルがありません',
			'workspace.projectChannelLinkedToast' => 'チャンネルを関連付けました',
			'workspace.projectChannelLinkExistingToast' => 'このチャンネルは既に関連付けられています',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => '${name} の関連付けを解除',
			'workspace.projectChannelUnlinkDesc' => '解除すると、このチャンネルのコンテンツはこのプロジェクトに集約されなくなります',
			'workspace.projectChannelUnlinkSubmit' => '関連付けを解除',
			'workspace.projectChannelUnlinkedToast' => '関連付けを解除しました',
			'workspace.projectInsightsTabPinned' => 'ピン留めメッセージ',
			'workspace.projectInsightsTabResources' => 'リソースリンク',
			'workspace.projectInsightsTabActivity' => 'アクティビティ',
			'workspace.projectInsightsTabPosts' => '関連投稿',
			'workspace.projectInsightsPinnedEmpty' => '関連チャンネルにピン留めコンテンツはまだありません',
			'workspace.projectInsightsResourcesEmpty' => 'プロジェクトにリソースリンクはまだありません',
			'workspace.projectInsightsActivityEmpty' => 'プロジェクトのアクティビティはまだありません',
			'workspace.projectInsightsPostsEmpty' => '関連チャンネルに投稿はまだありません',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => '${name} が投稿',
			'workspace.advancedFeatures' => '高度な機能',
			'workspace.assistantEntry' => 'スマートアシスタント',
			'workspace.comingSoon' => '近日公開',
			'workspace.createOrJoinEnterprise' => '企業の作成 / 参加',
			'workspace.featureComingSoon' => '機能は開発中です',
			'workspace.filterDm' => 'ダイレクトメッセージ',
			'workspace.filterEdit' => '編集',
			'workspace.filterEmptyTitle' => '該当する会話はありません',
			'workspace.filterExternalChat' => '外部チャット',
			'workspace.filterFlagged' => 'フラグ付き',
			'workspace.filterInternalChat' => '内部チャット',
			'workspace.filterMentions' => 'メンション',
			'workspace.filterUnread' => '未読',
			'workspace.filterUnreadEmptyTitle' => '未読の会話はありません',
			'workspace.myCard' => 'マイカード',
			'workspace.orgUnverified' => '未認証',
			'workspace.recordFaceChat' => '対面チャットを記録',
			'workspace.smartSummary' => 'スマート要約',
			'workspace.tabSchedule' => 'スケジュール',
			'workspace.tabTodo' => 'やること',
			'workspace.takeABreak' => 'ひと休み',
			'workspace.todoEmptyTitle' => 'やることはありません',
			'workspace.contentProtectedPending' => 'コンテンツを一時的に非表示にしています。再認証を待っています',
			'workspace.contentProtectedRetry' => '再認証',
			'workspace.contentRevoked' => 'このワークスペースのコンテンツへのアクセス権がありません',
			_ => null,
		};
	}
}
