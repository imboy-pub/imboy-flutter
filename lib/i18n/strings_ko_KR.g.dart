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
class TranslationsKoKr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsKoKr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.koKr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ko-KR>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsKoKr _root = this; // ignore: unused_field

	@override 
	TranslationsKoKr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsKoKr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$account$ko_KR account = _Translations$account$ko_KR._(_root);
	@override late final _Translations$agent$ko_KR agent = _Translations$agent$ko_KR._(_root);
	@override late final _Translations$agentTask$ko_KR agentTask = _Translations$agentTask$ko_KR._(_root);
	@override late final _Translations$appeal$ko_KR appeal = _Translations$appeal$ko_KR._(_root);
	@override late final _Translations$attachmentManager$ko_KR attachmentManager = _Translations$attachmentManager$ko_KR._(_root);
	@override late final _Translations$billing$ko_KR billing = _Translations$billing$ko_KR._(_root);
	@override late final _Translations$channel$ko_KR channel = _Translations$channel$ko_KR._(_root);
	@override late final _Translations$chat$ko_KR chat = _Translations$chat$ko_KR._(_root);
	@override late final _Translations$common$ko_KR common = _Translations$common$ko_KR._(_root);
	@override late final _Translations$complaint$ko_KR complaint = _Translations$complaint$ko_KR._(_root);
	@override late final _Translations$complaintReason$ko_KR complaintReason = _Translations$complaintReason$ko_KR._(_root);
	@override late final _Translations$contact$ko_KR contact = _Translations$contact$ko_KR._(_root);
	@override late final _Translations$customerService$ko_KR customerService = _Translations$customerService$ko_KR._(_root);
	@override late final _Translations$discovery$ko_KR discovery = _Translations$discovery$ko_KR._(_root);
	@override late final _Translations$enterpriseAnnouncements$ko_KR enterpriseAnnouncements = _Translations$enterpriseAnnouncements$ko_KR._(_root);
	@override late final _Translations$enterpriseApp$ko_KR enterpriseApp = _Translations$enterpriseApp$ko_KR._(_root);
	@override late final _Translations$enterpriseOa$ko_KR enterpriseOa = _Translations$enterpriseOa$ko_KR._(_root);
	@override late final _Translations$error$ko_KR error = _Translations$error$ko_KR._(_root);
	@override late final _Translations$group$ko_KR group = _Translations$group$ko_KR._(_root);
	@override late final _Translations$groupCategory$ko_KR groupCategory = _Translations$groupCategory$ko_KR._(_root);
	@override late final _Translations$groupDiscovery$ko_KR groupDiscovery = _Translations$groupDiscovery$ko_KR._(_root);
	@override late final _Translations$groupList$ko_KR groupList = _Translations$groupList$ko_KR._(_root);
	@override late final _Translations$groupSchedule$ko_KR groupSchedule = _Translations$groupSchedule$ko_KR._(_root);
	@override late final _Translations$groupTag$ko_KR groupTag = _Translations$groupTag$ko_KR._(_root);
	@override late final _Translations$groupTask$ko_KR groupTask = _Translations$groupTask$ko_KR._(_root);
	@override late final _Translations$groupVote$ko_KR groupVote = _Translations$groupVote$ko_KR._(_root);
	@override late final _Translations$main$ko_KR main = _Translations$main$ko_KR._(_root);
	@override late final _Translations$mention$ko_KR mention = _Translations$mention$ko_KR._(_root);
	@override late final _Translations$momentFriendPicker$ko_KR momentFriendPicker = _Translations$momentFriendPicker$ko_KR._(_root);
	@override late final _Translations$momentNotify$ko_KR momentNotify = _Translations$momentNotify$ko_KR._(_root);
	@override late final _Translations$organization$ko_KR organization = _Translations$organization$ko_KR._(_root);
	@override late final _Translations$passport$ko_KR passport = _Translations$passport$ko_KR._(_root);
	@override late final _Translations$splash$ko_KR splash = _Translations$splash$ko_KR._(_root);
	@override late final _Translations$talkRecord$ko_KR talkRecord = _Translations$talkRecord$ko_KR._(_root);
	@override late final _Translations$welcome$ko_KR welcome = _Translations$welcome$ko_KR._(_root);
	@override late final _Translations$workspace$ko_KR workspace = _Translations$workspace$ko_KR._(_root);
}

// Path: account
class _Translations$account$ko_KR extends Translations$account$zh_CN {
	_Translations$account$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get account => '계정';
	@override String get accountSecurity => '계정 보안';
	@override String get avatar => '프로필 사진';
	@override String get accountSecurityEnhance => '계정 보안 강화';
	@override String get bindMobile => '휴대폰 번호 연결';
	@override String get bindMobileFor => '로그인, 비밀번호 찾기 및 중요 알림 수신에 사용';
	@override String get linkEmail => '이메일 연결';
	@override String get linkEmailFor => '로그인, 신원 확인 및 청구서 수신에 사용';
	@override String get codeSentToEmail => '인증 코드가 이메일로 전송되었습니다';
	@override String get codeSentToMobile => '인증 코드가 휴대폰으로 전송되었습니다';
	@override String get currentDevice => '현재 기기';
	@override String get deviceAvailableSpace => '기기 사용 가능 공간';
	@override String get deviceList => '기기 목록';
	@override String get deviceName => '기기 이름';
	@override String get deviceType => '기기 유형';
	@override String get deviceUsedSpace => '기기 사용 공간';
	@override String get email => '이메일';
	@override String get forgotPassword => '비밀번호를 잊으셨나요?';
	@override String get gender => '성별';
	@override String get groupQrcode => '그룹 QR코드';
	@override String get hintLoginAccount => '계정/이메일';
	@override String get logOut => '로그아웃';
	@override String get areYouSureLogOut => '로그아웃 하시겠습니까?';
	@override String get login => '로그인';
	@override String get loginDeviceManagement => '로그인 기기 관리';
	@override String get loginEmail => '로그인 이메일';
	@override String get logoutAccount => '계정 탈퇴';
	@override String get mobile => '휴대폰';
	@override String get mobileQuickLogin => '원클릭 로그인';
	@override String get myAccount => '내 계정';
	@override String get myQrcode => '내 QR코드';
	@override String get newPassword => '새 비밀번호';
	@override String get newlyRegisteredPeople => '새로 등록한 사람';
	@override String get nickname => '닉네임';
	@override String get nicknameHint => '닉네임을 입력해 주세요';
	@override String get password => '비밀번호';
	@override String get recoverPassword => '비밀번호 찾기';
	@override String get birthday => '생일';
	@override String get region => '지역';
	@override String get retypePassword => '비밀번호 재입력';
	@override String get scanQrCode => 'QR코드 스캔';
	@override String get setNickname => '닉네임 설정';
	@override String get signature => '개인 서명';
	@override String get signup => '회원가입';
	@override String get sourceQrcode => '스캔하여 추가';
	@override String get changeEmail => '이메일 변경';
	@override String get bindEmail => '이메일 연결';
	@override String get currentEmail => '현재 이메일';
	@override String get setPassword => '비밀번호 설정';
	@override String get setLoginPassword => '로그인 비밀번호 설정';
	@override String get enhanceAccountSecurity => '계정 보안 향상';
	@override String get passwordLengthRequirement => '비밀번호 길이는 4-32자입니다';
	@override String passwordMinLength({required Object min}) => '비밀번호는 최소 ${min}자 이상이어야 합니다';
	@override String get pleaseEnterPassword => '비밀번호를 입력해 주세요';
	@override String get changeMobile => '휴대폰 번호 변경';
	@override String get currentMobile => '현재 휴대폰 번호';
	@override String get newMobile => '새 휴대폰 번호';
	@override String get enterMobileHint => '휴대폰 번호를 입력해 주세요';
	@override String get privacyLogoutAccount => '계정 탈퇴';
	@override String get wallet => '지갑';
	@override String get changeLoginPassword => '로그인 비밀번호 변경';
	@override String get otherDevice => '다른 기기';
	@override String get loginPassword => '로그인 비밀번호';
	@override String get loginPasswordDesc => 'IMBoy 계정 로그인에 사용';
	@override String get oldPassword => '기존 비밀번호';
	@override String get enterOldPassword => '기존 비밀번호를 입력해 주세요';
	@override String get enterNewPassword => '새 비밀번호를 입력해 주세요';
	@override String get enterNewPasswordAgain => '새 비밀번호를 다시 입력해 주세요';
	@override String get myQRCode => '내 QR코드';
	@override String get profile => '프로필';
	@override String get setGender => '성별 설정';
	@override String get setBirthday => '생일 설정';
	@override String get nicknameRules => '• 닉네임 길이: 2-24자 • 공백이나 이모지만 포함할 수 없습니다 • 민감 단어를 포함할 수 없습니다 • 변경 사항은 모든 채팅에 반영됩니다';
	@override String get refreshDeviceKey => '기기 키 새로고침';
	@override String get refreshDeviceKeyHint => '메시지를 복호화할 수 없을 때 이 버튼으로 키를 새로고침하세요';
	@override String get refreshingDeviceKey => '기기 키를 새로고침하는 중...';
	@override String get deviceKeyRefreshed => '기기 키가 새로고침되었습니다';
	@override String get rechargeTitle => '충전';
	@override String get rechargeAmountHint => '충전 금액을 입력하세요 (0.01위안~10000위안)';
	@override String get rechargeAmountExample => '예: 100';
	@override String get e2eeDeviceIdLabel => '기기 ID';
	@override String get webQRLoginTitle => 'QR 로그인';
	@override String get webQRLoginHint => 'ImBoy 모바일 앱으로 QR 코드를 스캔하세요';
	@override String get webSwitchToPassword => '계정 비밀번호로 로그인';
	@override String get webPasswordLoginTitle => '계정 로그인';
	@override String get webAccountHint => '계정/휴대폰번호/이메일을 입력하세요';
	@override String get webPasswordHint => '비밀번호를 입력하세요';
	@override String get pleaseRelogin => '다시 로그인해주세요';
	@override String get otherLoginMethods => '다른 로그인 방법';
	@override String get logoutCancelRequest => '탈퇴 신청 철회';
	@override String get logoutCancelledNote => '탈퇴 신청이 철회되었습니다';
	@override String logoutPendingBanner({required Object date}) => '탈퇴 신청이 접수되었습니다. ${date}에 완료 예정';
	@override String get logoutPendingHeader => '탈퇴 신청 상태';
	@override String get logoutRetainedHeader => '데이터 보관 안내';
	@override String get logoutRetainedNote => '삭제 완료 후: 감사 로그와 재무 기록은 법에 따라 보관 및 익명화됩니다. 본인이 소유한 그룹/워크스페이스/채널은 후임 구성원에게 우선 이전됩니다';
	@override String get payCancelled => '결제가 취소되었습니다';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodComingSoon => '해당 결제 수단은 곧 지원될 예정입니다';
	@override String get payMethodMock => '모의 결제(개발 환경)';
	@override String get payMethodTitle => '결제 수단 선택';
	@override String get payMethodWallet => '지갑 잔액';
	@override String get payMethodWechat => 'WeChat Pay';
	@override late final _Translations$account$alipaySim$ko_KR alipaySim = _Translations$account$alipaySim$ko_KR._(_root);
	@override String get bindAlipay => 'Alipay 연동';
	@override String get unbindAlipay => '연동 해제';
	@override String get confirmUnbindAlipay => '연동 해제 확인';
	@override String get loginHistoryTitle => '로그인 기록';
	@override String loginHistorySelected({required Object account}) => '선택한 계정: ${account}';
	@override String get loginHistoryChooseToClear => '데이터를 삭제할 저장된 계정을 선택하세요';
	@override String get loginHistoryClear => '선택한 계정의 기기 데이터 삭제';
	@override String get loginHistoryClearTitle => '이 계정의 기기 데이터를 삭제할까요?';
	@override String get loginHistoryClearConfirm => '삭제 확인';
	@override String loginHistoryClearBody({required Object account}) => '이 기기에 저장된 “${account}” 계정의 모든 로컬 데이터를 삭제할까요? 삭제 후 다시 로그인해야 합니다. 서버의 계정과 데이터는 삭제되지 않습니다.';
	@override String get loginHistoryClearFailed => '삭제가 완료되지 않았습니다';
	@override String get loginHistoryIdentityUnavailable => '이 계정에 한 번 로그인한 후 로그아웃하고 다시 시도하세요. 이전 기록으로는 계정을 정확히 식별할 수 없어 데이터를 삭제하지 않았습니다.';
	@override String get loginHistoryCleanupBusy => '현재 계정에서 로그아웃하고 로그인 또는 삭제 작업이 끝난 후 다시 시도하세요.';
	@override String get loginHistorySharedData => '이 계정은 다른 로그인 환경과 로컬 데이터를 공유하므로 현재 별도로 삭제할 수 없습니다.';
	@override String get loginHistoryOwnershipUnavailable => '이 기기에 어느 계정의 것인지 확인할 수 없는 이전 버전의 공유 데이터가 있어 데이터를 삭제하지 않았습니다. 다른 계정에 영향을 주지 않도록 이전 데이터를 처리한 후 다시 시도하세요.';
	@override String get switchAccount => '계정 전환';
}

// Path: agent
class _Translations$agent$ko_KR extends Translations$agent$zh_CN {
	_Translations$agent$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get plazaTitle => 'AI 어시스턴트 광장';
	@override String get transparencyBanner => '여기 있는 구성원은 모두 AI 어시스턴트이며 신원이 명확히 표시됩니다. 암호화 채팅에는 실제 사람만 있습니다.';
	@override String get searchHint => '어시스턴트 검색';
	@override String get emptyTitle => '아직 AI 어시스턴트가 없습니다. 나중에 다시 확인해 주세요.';
	@override String get searchEmpty => '일치하는 어시스턴트가 없습니다';
	@override String get sendMessage => '메시지 보내기';
	@override String get badgeAi => 'AI';
	@override String get badgeOfficial => '공식';
	@override String get badgeAiA11y => 'AI 어시스턴트';
	@override String get badgeOfficialA11y => '공식 계정';
	@override String get legacyBotGoPlaza => '어시스턴트 광장으로 가기';
	@override String get legacyBotMigrated => '이 봇 입구는 업그레이드되었습니다. AI 어시스턴트 광장에서 어시스턴트와 대화해 주세요';
}

// Path: agentTask
class _Translations$agentTask$ko_KR extends Translations$agentTask$zh_CN {
	_Translations$agentTask$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI 작업';
	@override String get working => '실행 중';
	@override String get submitted => '제출됨';
	@override String get progress => '진행 중';
	@override String get completed => '완료됨';
	@override String get failed => '실행 실패';
	@override String get cancelled => '취소됨';
	@override String get awaitingApproval => '승인 대기 중';
	@override String get approve => '승인';
	@override String get reject => '거절';
}

// Path: appeal
class _Translations$appeal$ko_KR extends Translations$appeal$zh_CN {
	_Translations$appeal$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '조치 및 이의신청';
	@override String get actionsSection => '나에 대한 조치';
	@override String get actionsEmpty => '조치 기록이 없습니다';
	@override String get appealsSection => '내 이의신청';
	@override String get appealsEmpty => '이의신청 기록이 없습니다';
	@override String get dialogTitle => '이의신청 제출';
	@override String get reasonPlaceholder => '사유를 입력하세요 (필수)';
	@override String get submit => '제출';
	@override String get submitFailed => '제출 실패';
	@override String get appealedTag => '신청됨';
	@override String get appealableTag => '신청 가능';
	@override String get actionWarning => '경고';
	@override String get actionGroupMute => '그룹 음소거';
	@override String get actionGroupKick => '그룹 제외';
	@override String get actionReject => '콘텐츠 거부';
	@override String get actionAccountRestrict => '계정 제한';
	@override String get actionContentRemoval => '콘텐츠 삭제';
	@override String get statusPending => '검토 중';
	@override String get statusAccepted => '뒤집힘';
	@override String get statusRejected => '유지';
	@override String get allClearTitle => '정상';
	@override String get allClearSubtitle => '회원님에 대한 조치가 없으며 항소할 필요도 없습니다.';
}

// Path: attachmentManager
class _Translations$attachmentManager$ko_KR extends Translations$attachmentManager$zh_CN {
	_Translations$attachmentManager$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get allChannels => '모든 채널';
	@override String get allGroups => '모든 그룹';
	@override String get allPeople => '모든 업로더';
	@override String get cacheAction => '임시 캐시 정리';
	@override String get cacheConfirmBody => '임시 다운로드와 미리보기 캐시를 정리합니다. 채팅 기록, 암호화 키, 기업 클라우드 첨부 파일은 삭제되지 않습니다. 일부 콘텐츠는 다시 볼 때 다시 다운로드해야 합니다.';
	@override String get cacheConfirmTitle => '임시 캐시를 정리할까요?';
	@override String get cacheFailed => '캐시 정리에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get centerHint => '이 워크스페이스에서 볼 권한이 있는 그룹·채널·대면 채팅 첨부 파일을 검색합니다.';
	@override String get clearFilters => '필터 지우기';
	@override String get clearFiltersAction => '필터 지우기';
	@override String get dateRange => '기간';
	@override String get emptyHint => '키워드나 필터 조건을 바꿔 보세요';
	@override String get emptyLocal => '이 기기에서 볼 수 있는 첨부 파일 없음';
	@override String get emptySearch => '일치하는 첨부 파일을 찾지 못했습니다';
	@override String get enterpriseBoundary => '「기업 보존」으로 표시된 첨부 파일은 기업 클라우드에 보존되며 기기 캐시나 채팅 기록 정리로 삭제되지 않습니다. 보기 권한은 원본 그룹·채널·대면 채팅 기록의 권한을 따릅니다.';
	@override String get enterpriseHint => '현재 워크스페이스의 그룹을 선택해 클라우드 파일을 보세요.';
	@override String get enterpriseRetained => '기업 보존';
	@override String get enterpriseTitle => '기업 첨부 파일';
	@override String get enterpriseUnmanaged => '보존 미등록';
	@override String get governanceAction => '첨부 파일 거버넌스';
	@override String get governanceExtendAction => '보존 연장';
	@override String get governanceExtendUntil => '보존 연장 기한';
	@override String get governanceHoldAction => '리걸 홀드 설정';
	@override String get governanceHoldReason => '홀드 사유(최대 200자)';
	@override String get governancePhysicalPending => '정리를 승인해도 파일이 삭제된 것은 아닙니다. 실제 진행 상황은 정리 상태에서 확인하세요.';
	@override String get governancePurgeAction => '정리 승인';
	@override String get governancePurgeApproved => '정리 승인됨';
	@override String get governancePurgeConfirm => '이 첨부 파일 정리를 승인할까요? 승인 후에는 거버넌스 상태를 되돌릴 수 없습니다. 정리는 모든 참조·업로드·처리 보호 조건을 만족해야 진행됩니다.';
	@override String get governanceRefreshConflict => '기록 버전이 변경되었습니다. 새로고침하여 확인한 후 다시 제출해 주세요.';
	@override String get governanceReleaseHoldAction => '리걸 홀드 해제';
	@override String get groupSource => '그룹 첨부 파일';
	@override String get loadFailed => '첨부 파일을 불러오지 못했습니다. 재시도해 주세요';
	@override String get loadMore => '더 불러오기';
	@override String get localOnly => '기기 메시지 인덱스';
	@override String get moreFailed => '더 불러오지 못했습니다. 잠시 후 재시도해 주세요.';
	@override String get openSource => '원본 메시지 보기';
	@override String get organizationCenterHint => '이 기업에서 볼 권한이 있는 첨부 파일을 검색합니다. 워크스페이스에 속하지 않은 대면 채팅 기록도 포함됩니다.';
	@override String get personSearch => '업로더 이름·계정·번호';
	@override String get personalBoundary => '기기에서 보인다고 클라우드 백업은 아닙니다. 캐시 정리는 메시지 인덱스를 유지합니다. 채팅 기록 삭제 후 자동 복원되지 않습니다. 암호화 콘텐츠에는 사용 가능한 키가 필요합니다.';
	@override String get personalHint => '기기 채팅 기록에서 첨부 파일을 찾습니다. 파일을 누르면 원본 메시지로 돌아갑니다.';
	@override String get personalTitle => '기기 첨부 파일';
	@override String resultCount({required Object count}) => '총 ${count}개의 첨부 파일';
	@override String get retryAction => '재시도';
	@override String get searchGroupsHint => '그룹 검색';
	@override String get searchHint => '첨부 파일 이름 검색';
	@override String get selectChannelTitle => '채널 선택';
	@override String get selectGroupTitle => '그룹 선택';
	@override String get sourceAll => '모든 출처';
	@override String get sourceChannels => '채널';
	@override String get sourceGroups => '그룹';
	@override String get sourceTalkRecords => '대면 채팅 기록';
	@override String get storageHint => '여기서는 기기 사용량을 관리합니다. 첨부 파일 찾기와 보기는 기기 첨부 파일을 사용하세요.';
	@override String get talkRecordSourceHint => '대면 채팅 기록을 봅니다. 재생과 내보내기는 기록 권한에 따라 제어됩니다.';
	@override String get title => '첨부 파일';
	@override String get unavailableSource => '원본 대화가 더 이상 존재하지 않아 첨부 파일을 안전하게 열 수 없습니다';
}

// Path: billing
class _Translations$billing$ko_KR extends Translations$billing$zh_CN {
	_Translations$billing$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '구독 플랜';
	@override String get planPeriodMonthly => '월간';
	@override String get planPeriodYearly => '연간';
	@override String get subscribe => '구독하기';
	@override String get currentPlan => '현재 플랜';
	@override String get noPlans => '판매 중인 플랜이 아직 없습니다. 조금만 기다려 주세요';
	@override String get loadFailed => '로드에 실패했습니다. 당겨서 다시 시도하세요';
	@override String get retry => '다시 시도';
	@override String get paySuccess => '구독이 완료되었습니다';
	@override String get payFailed => '결제에 실패했습니다';
	@override String get payCancelled => '결제가 취소되었습니다';
	@override String get payMethodTitle => '결제 수단 선택';
	@override String get payMethodMock => '테스트 결제(개발 환경)';
	@override String get payMethodAlipay => 'Alipay';
	@override String get payMethodWechat => 'WeChat Pay';
	@override String get payMethodComingSoon => '이 결제 수단은 곧 지원될 예정입니다';
	@override String get quotaUnlimited => '무제한';
}

// Path: channel
class _Translations$channel$ko_KR extends Translations$channel$zh_CN {
	_Translations$channel$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get composeLeaveImagesLost => '선택한 이미지는 저장되지 않습니다. 나가시겠습니까?';
	@override String get title => '채널';
	@override String get loading => '로딩 중...';
	@override String get subscribed => '구독 중';
	@override String get managed => '관리 중';
	@override String get writeArticle => '게시물 작성';
	@override String get discover => '채널 찾기';
	@override String get create => '채널 만들기';
	@override String get creationRecoveryUnavailable => '생성 결과를 알 수 없습니다. 나중에 다시 시도해 주세요';
	@override String get searchHint => '채널 이름 또는 ID 검색';
	@override String get noResults => '채널을 찾을 수 없습니다';
	@override String get noRecommendedChannels => '추천 채널이 없습니다 나중에 다시 확인하세요';
	@override String get noSubscribedChannels => '구독 중인 채널이 없습니다 더 많은 채널을 찾아보세요';
	@override String get noManagedChannels => '관리 중인 채널이 없습니다 채널을 만들어 시작하세요';
	@override String get subscribers => '구독자';
	@override String get subscribe => '구독';
	@override String get subscribeSuccess => '구독했습니다';
	@override String get subscribeFailed => '구독 실패';
	@override String get unsubscribe => '구독 취소';
	@override String get unsubscribeConfirm => '구독 취소';
	@override String get unsubscribeConfirmDesc => '이 채널의 구독을 취소하시겠습니까? 취소하면 메시지를 받을 수 없습니다.';
	@override String get share => '공유';
	@override String get shareNotImplemented => '공유 기능 곧 출시 예정';
	@override String get nameLabel => '채널 이름';
	@override String get nameHint => '채널 이름 입력';
	@override String get nameRequired => '채널 이름은 필수입니다';
	@override String get nameTooLong => '채널 이름은 50자 이내로 입력하세요';
	@override String get descriptionLabel => '설명';
	@override String get descriptionHint => '채널 설명 (선택사항)';
	@override String get customIdLabel => '사용자 지정 ID (선택사항)';
	@override String get customIdHint => '예: my_channel';
	@override String get customIdHelper => 'ID로 채널을 검색할 수 있습니다';
	@override String get customIdInvalid => '영문, 숫자, 밑줄만 사용 가능';
	@override String get customIdLength => '4-30자로 입력하세요';
	@override String get typePublic => '공개';
	@override String get typePrivate => '비공개';
	@override String get typePublicDesc => '누구나 채널을 찾아 구독할 수 있습니다';
	@override String get typePrivateDesc => '초대 링크로만 접근 가능';
	@override String get createTips => '생성 후 모든 구독자에게 메시지를 보낼 수 있습니다. 채널 메시지는 관리자만 보낼 수 있습니다.';
	@override String get today => '오늘';
	@override String get yesterday => '어제';
	@override String get daysAgo => '일 전';
	@override String get messages => '메시지';
	@override String get views => '조회';
	@override String get editChannel => '채널 편집';
	@override String get editChannelNotImplemented => '채널 편집 기능 곧 출시';
	@override String get manageAdmins => '관리자 관리';
	@override String get manageAdminsNotImplemented => '관리자 관리 기능 곧 출시';
	@override String get manageSubscribers => '구독자 관리';
	@override String get manageSubscribersNotImplemented => '구독자 관리 기능 곧 출시';
	@override String get deleteChannel => '채널 삭제';
	@override String get deleteChannelConfirm => '이 채널을 삭제하시겠습니까? 이 작업은 취소할 수 없습니다.';
	@override String get deleteChannelNotImplemented => '채널 삭제 기능 곧 출시';
	@override String get channelDeleted => '채널 삭제됨';
	@override String get deleteChannelFailed => '채널 삭제 실패';
	@override String get writeMessage => '메시지 작성...';
	@override String get publishFailed => '게시 실패';
	@override String get pinMessage => '메시지 고정';
	@override String get unpinMessage => '고정 해제';
	@override String get pinMessageNotImplemented => '고정 기능 곧 출시';
	@override String get unpinMessageNotImplemented => '고정 해제 기능 곧 출시';
	@override String get messagePinned => '메시지 고정됨';
	@override String get messageUnpinned => '고정 해제됨';
	@override String get deleteMessage => '메시지 삭제';
	@override String get deleteMessageConfirm => '이 메시지를 삭제하시겠습니까?';
	@override String get messageDeleted => '메시지 삭제됨';
	@override String get addAdmin => '관리자 추가';
	@override String get addAdminSuccess => '관리자가 추가되었습니다';
	@override String get addAdminFailed => '관리자 추가 실패';
	@override String get removeAdmin => '관리자 제거';
	@override String get removeAdminConfirm => '이 관리자를 제거하시겠습니까?';
	@override String get removeAdminSuccess => '관리자가 제거되었습니다';
	@override String get removeAdminFailed => '관리자 제거 실패';
	@override String get changeRole => '역할 변경';
	@override String get updateRoleSuccess => '역할이 업데이트되었습니다';
	@override String get updateRoleFailed => '역할 업데이트 실패';
	@override String get selectFromContacts => '연락처에서 선택';
	@override String get searchContactsHint => '닉네임 또는 계정 검색';
	@override String get noContactsToAdd => '모든 친구가 이미 관리자입니다';
	@override String get selectRole => '역할 선택';
	@override String get noAdmins => '관리자가 없습니다';
	@override String get roleCreator => '생성자';
	@override String get roleAdmin => '관리자';
	@override String get roleAdminDesc => '채널을 관리할 수 있습니다';
	@override String get roleEditor => '편집자';
	@override String get roleEditorDesc => '메시지를 게시할 수 있습니다';
	@override String get searchSubscribers => '구독자 검색';
	@override String get subscriberSearchHint => '닉네임 또는 ID로 검색';
	@override String get noSearchResults => '일치하는 구독자가 없습니다';
	@override String get noSubscribers => '구독자가 없습니다';
	@override String get removeSubscriber => '구독자 제거';
	@override String get removeSubscriberConfirm => '이 구독자를 제거하시겠습니까?';
	@override String get removeSubscriberSuccess => '구독자가 제거되었습니다';
	@override String get removeSubscriberFailed => '구독자 제거 실패';
	@override String get subscribedAt => '구독일';
	@override String get viewProfile => '프로필 보기';
	@override String get inviteFromContacts => '친구 초대';
	@override String get inviteSearchHint => '닉네임 또는 계정 검색';
	@override String get noContactsToInvite => '모든 친구가 이미 초대되었거나 구독 중입니다';
	@override String get inviteSuccess => '초대를 보냈습니다';
	@override String get inviteFailed => '초대 전송 실패';
	@override String get updateSuccess => '채널이 업데이트되었습니다';
	@override String get updateFailed => '채널 업데이트 실패';
	@override String get typeCannotChange => '생성 후 변경할 수 없습니다';
	@override String get stats => '통계';
	@override String get shareToChat => '친구에게 보내기';
	@override String get qrcode => '채널 QR 코드';
	@override String qrcodeTips({required Object days, required Object date}) => 'QR 코드는 ${days}일 동안(${date}까지) 유효합니다';
	@override String get defaultName => '이름 없는 채널';
	@override String get noMessagesManaged => '채널에 아직 게시된 콘텐츠가 없습니다';
	@override String get noMessagesManagedDesc => '채널 소유자는 아래 버튼을 눌러 첫 콘텐츠를 게시할 수 있습니다';
	@override String get noMessagesVisitor => '구독하고 채널 콘텐츠 보기';
	@override String get noMessagesVisitorDesc => '구독하면 이 채널의 콘텐츠를 볼 수 있습니다';
	@override String get noMessagesSubscribed => '채널에 아직 게시된 콘텐츠가 없습니다';
	@override String get noMessagesSubscribedDesc => '구독이 완료되었습니다! 작성자의 새 게시물을 기다려 주세요';
	@override String get continueEditing => '편집 계속하기';
	@override String get publishFirstContent => '첫 콘텐츠 게시';
	@override String get noSubscribersDesc => '아직 구독자가 없습니다. 친구에게 채널을 공유해 보세요';
	@override String get emoji => '이모지';
	@override String get justNow => '방금';
	@override String get minutesAgo => '분 전';
	@override String get hoursAgo => '시간 전';
	@override String get weeksAgo => '주 전';
	@override String get visibilityLabel => '공개 범위';
	@override String get accessTypeLabel => '유료 설정';
	@override String get accessTypeFree => '무료';
	@override String get accessTypePaid => '유료';
	@override String get typePublicPaidDesc => '누구나 채널을 찾을 수 있으며 구매 후 구독할 수 있습니다';
	@override String get typePrivatePaidDesc => '초대된 사용자만 구매 절차를 진행할 수 있으며 결제 후 구독됩니다';
	@override String get addImage => '이미지 추가';
	@override String get allCategories => '전체';
	@override String get articleBodyHint => '내용을 입력하세요… 굵게, 기울임, 제목, 목록 등 서식을 지원합니다';
	@override String get cancelOrder => '주문 취소';
	@override String get cancelOrderConfirmMessage => '결제 대기 중인 이 주문을 취소하시겠습니까? 취소 후에는 결제를 계속할 수 없습니다.';
	@override String get cancelOrderConfirmTitle => '주문 취소 확인';
	@override String get cancelOrderSuccess => '주문이 취소되었습니다';
	@override String get channelNotFound => '채널이 없습니다';
	@override String get comment => '댓글';
	@override String get commentDeleteNoPermission => '이 댓글을 삭제할 권한이 없습니다';
	@override String get commentFailed => '댓글 작성 실패';
	@override String get coverLabel => '표지';
	@override String get coverSet => '표지로 설정되었습니다';
	@override String get deleteComment => '댓글 삭제';
	@override String get deleteCommentConfirm => '이 댓글을 삭제하시겠습니까?';
	@override String get formatBold => '굵게';
	@override String get formatHeading => '제목';
	@override String get formatItalic => '기울임';
	@override String get formatLink => '링크';
	@override String get formatList => '목록';
	@override String get formatQuote => '인용';
	@override String get formatStrikethrough => '취소선';
	@override String get like => '좋아요';
	@override String get linkTextPlaceholder => '링크 텍스트';
	@override String get myOrders => '내 주문';
	@override String get noComments => '댓글이 없습니다';
	@override String get noOrders => '주문 기록이 없습니다';
	@override String get orderAmount => '금액';
	@override String get orderChannel => '채널';
	@override String get orderContinuePay => '결제 계속';
	@override String get orderCreatedAt => '주문 시간';
	@override String get orderDetail => '주문 상세';
	@override String get orderNo => '주문 번호';
	@override String get orderPaidAt => '결제 시간';
	@override String get orderPaymentMethod => '결제 수단';
	@override String get orderStatusCancelled => '취소됨';
	@override String get orderStatusExpired => '만료됨';
	@override String get paywallUnavailable => '유료 기능을 사용할 수 없습니다';
	@override String get paywallUnavailableHint => '이 채널의 유료 콘텐츠는 아직 이용할 수 없습니다. 나중에 다시 확인해 주세요';
	@override String get orderStatusLabel => '상태';
	@override String get orderStatusPaid => '결제 완료';
	@override String get orderStatusPending => '결제 대기';
	@override String get orderStatusRefunded => '환불됨';
	@override String get orderStatusRefunding => '환불 처리 중';
	@override String get orderSubscriptionPeriod => '구독 기간';
	@override String get orderValidUntil => '유효 기간';
	@override String get payAlipay => 'Alipay';
	@override String get payWallet => '지갑 잔액';
	@override String get payWechat => 'WeChat Pay';
	@override String get preview => '미리보기';
	@override String get publish => '게시';
	@override String get readFull => '전체 읽기';
	@override String get refundApply => '환불 신청';
	@override String get refundConfirmMessage => '이 주문에 환불을 신청하시겠습니까? 환불 시 구독이 취소됩니다.';
	@override String get refundConfirmTitle => '환불 확인';
	@override String get refundSuccess => '환불 신청이 접수되었습니다';
	@override String get reply => '답글';
	@override String get replyTo => '답글';
	@override String get sortNewest => '최신순';
	@override String get sortPopular => '인기순';
	@override String get titleOptional => '제목(선택)';
	@override String get writeComment => '댓글 달기...';
	@override String get info => '채널 정보';
	@override String get settings => '채널 설정';
	@override String get inviteAdmins => '관리자 초대';
	@override String get shareToMyStatus => '내 상태에 공유';
	@override String get creator => '생성자';
	@override String get admin => '관리자';
	@override String get editor => '편집자';
	@override String get privacyTitle => '공개 채널과 개인정보 보호';
	@override String get privacyDesc => '누구나 이 채널을 찾아 팔로우할 수 있습니다. 전화번호는 다른 구독자와 채널 관리자에게 완전히 숨겨집니다.';
	@override String get aboutThisChannel => '이 채널 정보';
	@override String get changePhoto => '사진 변경';
	@override String get addPhoto => '사진 추가';
	@override String get addDescription => '설명 추가';
	@override String channelCreated({required Object name}) => '채널 "${name}"이(가) 생성되었습니다';
	@override String startGrowing({required Object name}) => '"${name}" 성장시키기';
	@override String shareInviteText({required Object name, required Object url}) => '제 채널 "${name}"에 팔로우해 주세요! ${url}';
	@override String get discussion => '토론';
	@override String get joinDiscussion => '토론 참여';
	@override String get discussionIneligible => '이 채널을 구독해야 토론 그룹에 참여할 수 있습니다';
	@override String get essence => '추천 게시물';
	@override String get allPosts => '모든 게시물';
	@override String get editPostTags => '태그 편집';
	@override String get linkTitle => '채널 링크';
	@override String get copyLink => '링크 복사';
	@override String get shareLink => '링크 공유';
	@override String get linkAccessHint => '링크로 채널을 열어도 접근 및 구독 권한이 필요합니다. 기업 채널은 권한이 있는 구성원만 접근할 수 있습니다.';
	@override String get personalChannelLabel => '개인 채널';
	@override String get enterpriseChannelLabel => '기업 내부 채널';
	@override String get subscribePending => '구독 완료, 새로고침 중';
	@override String get subscribeRefresh => '구독 상태 새로고침';
	@override String unseenUpdatesBanner({required Object count}) => '새 업데이트 ${count}개';
	@override String get editLeaveUnsaved => '변경 사항이 저장되지 않았습니다. 버리고 나가시겠습니까?';
	@override String get avatarNotUploaded => '프로필 사진이 업로드되지 않았습니다. 다시 시도하거나 복원한 후 저장하세요.';
	@override String get restoreAvatar => '프로필 사진 복원';
}

// Path: chat
class _Translations$chat$ko_KR extends Translations$chat$zh_CN {
	_Translations$chat$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get bankCard => '은행 카드';
	@override String get receivePayment => '송금·결제';
	@override String get alreadyMember => '이미 구성원';
	@override String get awaitingReply => '답변 대기 중';
	@override String get businessCard => '명함';
	@override String get busyTryAgainLater => '상대방이 바쁩니다. 나중에 다시 시도해 주세요';
	@override String get later => '나중에';
	@override String peerIsTyping({required Object name}) => '${name}님이 입력 중...';
	@override String get chatHoldDownTalk => '눌러서 말하기';
	@override String get chatMessage => '채팅 메시지';
	@override String get chatSettingMute => '메시지 알림 끄기';
	@override String get chatSettingMuted => '알림 차단됨';
	@override String get chatSettingUnmuted => '알림 허용됨';
	@override String get chatStatusSending => '전송 중';
	@override String get chatStatusSent => '전송됨';
	@override String get chatStatusDelivered => '전달됨';
	@override String get chatStatusSeen => '읽음';
	@override String get createGroupF2f => '대면 그룹 만들기';
	@override String get displayProfile => '프로필 표시';
	@override String get file => '파일';
	@override String get unknownFile => '알 수 없는 파일';
	@override String get fileSize => '파일 크기';
	@override String get forward => '전달';
	@override String get forwardTo => '전달 대상';
	@override String get forwardToFriend => '친구에게 전달';
	@override String forwardedToChats({required Object count}) => '${count}개의 대화에 전달했습니다';
	@override String batchForwardTargetLimit({required Object max}) => '최대 ${max}개의 대화를 선택할 수 있습니다';
	@override String batchForwardProgress({required Object completed, required Object total}) => '전달 중 ${completed}/${total}';
	@override String batchForwardDone({required Object success, required Object failed}) => '전달 완료: 성공 ${success}, 실패 ${failed}';
	@override String get batchForwardRetryFailed => '실패 항목만 재시도';
	@override String batchForwardLimitMessages({required Object max}) => '최대 ${max}개의 메시지를 전달할 수 있습니다';
	@override String get bundleTitle => '채팅 기록';
	@override String bundlePreview({required Object count}) => '[채팅 기록] ${count}개';
	@override String get great => '매우 좋음';
	@override String get groupFile => '그룹 파일';
	@override String get groupFileImagePreview => '이미지 미리보기';
	@override String get groupFileVideoPreview => '동영상 미리보기';
	@override String get groupFileAudioPreview => '오디오 미리보기';
	@override String get groupFileMediaPause => '일시정지';
	@override String get groupFileMediaPlay => '재생';
	@override String get groupFileUrlMissing => '파일 주소가 없어 열 수 없습니다';
	@override String get groupFileUrlInvalid => '파일 주소가 잘못되었습니다';
	@override String get groupFilePreview => '파일 미리보기';
	@override String get groupFileUnnamed => '이름 없는 파일';
	@override String groupFileCategoryEmpty({required Object category}) => '${category}에 파일이 없습니다';
	@override String get groupFileEmpty => '그룹 파일이 없습니다';
	@override String get groupFileCategoryDoc => '문서';
	@override String get groupFileCategoryImage => '이미지';
	@override String get groupFileCategoryVideo => '동영상';
	@override String get groupFileCategoryAudio => '오디오';
	@override String get groupFileCategoryOther => '기타';
	@override String get groupChat => '그룹 채팅';
	@override String get image => '이미지';
	@override String get imageMessage => '[이미지]';
	@override String get initiateChat => '그룹 채팅 시작';
	@override String get exportMyData => '내 데이터 내보내기';
	@override String get exportDataDesc => '개인정보, 연락처 및 채팅 기록을 내보냅니다';
	@override String get customMessage => '사용자 지정 메시지';
	@override String get card => '명함';
	@override String get messageWasWithdrawn => '메시지를 회수했습니다';
	@override String messageWasWithdrawnWithTitle({required Object param}) => '${param}님이 메시지를 회수했습니다';
	@override String get offline => '오프라인';
	@override String get online => '온라인';
	@override String paramAlreadyExist({required Object param}) => '${param}이(가) 이미 존재합니다';
	@override String get pin => '고정';
	@override String get pinned => '고정됨';
	@override String get rating => '평가';
	@override String readAgreeParam({required Object param}) => '${param}을(를) 읽고 동의합니다';
	@override String get remindMeLater => '나중에 알림';
	@override String get quickReplyManage => '빠른 답장 관리';
	@override String get quickReplyEmpty => '빠른 답장이 없습니다. 우측 하단을 눌러 추가하세요';
	@override String get quickReplyDuplicate => '내용이 이미 존재합니다';
	@override String quickReplyMaxReached({required Object max}) => '최대 ${max}개';
	@override String get quickReplyHint => '내용 입력...';
	@override String get muteMember => '구성원 채팅 금지';
	@override String get unmuteMember => '채팅 금지 해제';
	@override String get muted => '채팅 금지됨';
	@override String mutedFor({required Object label}) => '채팅 금지 ${label}';
	@override String muteUnitMinutes({required Object count}) => '${count}분';
	@override String muteUnitHours({required Object count}) => '${count}시간';
	@override String muteUnitDays({required Object count}) => '${count}일';
	@override String get youAreMuted => '채팅이 금지되었습니다';
	@override String youAreMutedWithTime({required Object minutes}) => '채팅이 금지되었습니다. 남은 시간 ${minutes}분';
	@override String get repliedAt => '답장 시간';
	@override String get reply => '답장';
	@override String get resendCode => '인증 코드 재전송';
	@override String get revoke => '회수';
	@override String get scanQrCodeBusinessCard => 'QR코드 명함 스캔';
	@override String get scanQrEntry => 'QR코드 스캔';
	@override String get privateChat => '1:1 채팅';
	@override String get sendFriendRequest => '친구 추가 요청 보내기';
	@override String get sendMsgRejected => '메시지가 전송되었으나 상대방이 거부했습니다.';
	@override String get sendMessage => '메시지 보내기';
	@override String get sendTo => '전송 대상';
	@override String get send => _root.common.buttonSend;
	@override String get sending => '전송 중...';
	@override String get socialProfile => '소셜 프로필';
	@override String get sureOpenTheFile => '파일을 여시겠습니까?';
	@override String get titleMessage => '메시지';
	@override String get unpin => '고정 취소';
	@override String get userData => '사용자 데이터';
	@override String get video => '비디오';
	@override String get videoMessage => '[비디오]';
	@override String get viewAttachments => '첨부 파일 보기';
	@override String get viewLargeImage => '크게 보기';
	@override String get voice => '음성';
	@override String get voiceMessage => '음성 메시지';
	@override String get youWithdrewAMessage => '메시지를 회수했습니다';
	@override String get formatCheck => '형식 검사';
	@override String get featureRequest => '기능 요청';
	@override String get chatResend => '재전송';
	@override String get profileExportProfile => '프로필 내보내기';
	@override String get momentsSend => '전송';
	@override String get loginExpiredMessage => '로그인이 만료되었습니다. 다시 로그인하세요';
	@override String get customImage => '사용자 지정 이미지';
	@override String get burnAfterReading => '읽은 후 자동 삭제';
	@override String get goodReadability => '좋은 가독성';
	@override String get profileCompleteness => '프로필 완성도';
	@override String get tagStatistics => '태그 통계';
	@override String get unsupportedMessageType => '지원되지 않는 메시지 유형';
	@override String get passwordMismatch => '비밀번호가 일치하지 않습니다';
	@override String get pleaseTryAgainLater => '나중에 다시 시도해 주세요';
	@override String get historyUnavailable => '히스토리 메시지를 일시적으로 사용할 수 없습니다';
	@override String get historyUnavailableHint => '서버측 히스토리 보관이 비활성화되었거나 사용할 수 없습니다. 다시 시도를 탭하여 재동기화하세요';
	@override String get momentsRecordVideo => '동영상 촬영';
	@override String get momentsVisibilityPrivate => '나만 보기';
	@override String get momentsMediaTooManyImages => '이미지는 최대 9장까지 선택할 수 있습니다';
	@override String get momentsMediaTooManyVideos => '동영상은 최대 1개까지만 선택할 수 있습니다';
	@override String get momentsMediaMixedImageAndVideo => '이미지와 동영상은 함께 게시할 수 없습니다';
	@override String get momentsReplyPrefix => '답글 @';
	@override String get momentsReplySeparator => ': ';
	@override String get momentsReplyingTo => '@{name}님에게 답글 작성 중';
	@override String get sendNewMessage => '새 메시지 전송';
	@override String get markRead => '읽음으로 표시';
	@override String get markUnread => '읽지 않음으로 표시';
	@override String get manualPendingBadge => '처리 대기';
	@override String get cancelManualPending => '처리 대기 취소';
	@override String get manualPendingOff => '처리 대기 아님';
	@override String manualPendingConflict({required Object param}) => '서버 현재 상태: ${param}';
	@override String get pleaseEnterSignature => '한 줄 소개를 입력하세요';
	@override String get exportProfile => '프로필 내보내기';
	@override String get setSignature => '서명 설정';
	@override String get setAvatar => '프로필 사진 설정';
	@override String fastForward({required Object seconds}) => '${seconds}초 빨리감기';
	@override String get messageId => '메시지 ID';
	@override String get chatType => '채팅 유형';
	@override String get deletingMessage => '삭제 중...';
	@override String get deletingLocalMessage => '로컬 메시지 삭제 중...';
	@override String get quickReplyReceived => '받았습니다';
	@override String get quickReplyThanks => '감사합니다';
	@override String get quickReplyWait => '잠시만요';
	@override String groupCategoryGroupCount({required Object count}) => '그룹 ${count}개';
	@override String get groupAlbumCreateTitle => '그룹 앨범 만들기';
	@override String get groupAlbumCreated => '앨범이 생성되었습니다';
	@override String get profileCompleted => '프로필이 완성되었습니다!';
	@override String profileProgress({required Object percent}) => '${percent}% 완료';
	@override String createdAtLabel({required Object time}) => '생성 시간: ${time}';
	@override String expiredAtLabel({required Object time}) => '만료 시간: ${time}';
	@override String get myReceivedTab => '받은 초대';
	@override String orderStatusLabel({required Object status}) => '상태: ${status}';
	@override String orderCreatedAtLabel({required Object time}) => '생성 시간: ${time}';
	@override String orderPaymentAtLabel({required Object time}) => '결제 시간: ${time}';
	@override String get orderStatusPending => '결제 대기';
	@override String get orderStatusPaid => '결제 완료';
	@override String get orderStatusRefunded => '환불됨';
	@override String get orderStatusExpired => '만료됨';
	@override String get defaultFileName => '파일';
	@override String get fileUrlInvalid => '파일 링크가 잘못되었습니다';
	@override String get e2eeStatusAvailable => '사용 가능';
	@override String get e2eeGenerateNewKey => '새 키 생성';
	@override String get e2eeGenerateNewKeyDesc => '새 E2EE 키 쌍을 생성합니다 (이전 메시지는 복호화할 수 없음)';
	@override String get e2eeActivated => '활성화됨';
	@override String get e2eeCreatedAtLabel => '생성 시간';
	@override String get e2eeGeneratingKey => '키를 생성하는 중입니다. 잠시만 기다려 주세요...';
	@override String get e2eeNewKeyGenerated => '새 E2EE 키 쌍이 생성되었습니다!';
	@override String get webFeatureMultiDevice => '다중 기기 동기화';
	@override String get webFeatureMultiDeviceDesc => '휴대폰과 PC 간에 자유롭게 전환하며 메시지가 실시간으로 동기화됩니다';
	@override String get webFeatureE2EE => '종단간 암호화';
	@override String get webFeatureE2EEDesc => '모든 메시지는 종단간 암호화되어 개인정보를 안전하게 보호합니다';
	@override String get webFeatureFileTransfer => '파일 전송';
	@override String get webFeatureFileTransferDesc => '드래그 앤 드롭으로 파일을 보낼 수 있으며 다양한 형식을 지원합니다';
	@override String get webQRStatusWaiting => 'ImBoy 모바일 앱 열기 > 메시지 > 오른쪽 위 스캔';
	@override String get webQRStatusScanned => '휴대폰에서 "로그인 확인"을 눌러주세요';
	@override String get webQRStatusVerifying => '확인 중...';
	@override String get webQRStatusExpired => '새로고침을 눌러 다시 스캔해주세요';
	@override String get e2eeErrInvalidFormat => '메시지 형식 오류, 암호화 실패';
	@override String get e2eeRecreatingKey => '키를 다시 만드는 중...';
	@override String get e2eeKeyRecreated => '키가 다시 만들어졌습니다';
	@override String get e2eeRecoveryNewDeviceTitle => '새 기기 로그인 감지';
	@override String get e2eeRecoveryNewDeviceBody => '메시지를 보호하기 위해 이 기기에서 새로운 종단간 암호화 키를 생성했습니다.\n이전 메시지는 이전 기기의 키로 암호화되어 있어 키를 복원해야 볼 수 있습니다. "로컬 백업 가져오기"를 통해 복원할 수 있습니다.';
	@override String get e2eeRecoveryDecryptFailedTitle => '이 메시지를 복호화할 수 없습니다';
	@override String get e2eeRecoveryDecryptFailedBody => '이 메시지는 다른 기기의 키로 암호화되었습니다.\n\n기기를 교체했거나 앱을 다시 설치했다면, 암호화 키를 복구한 후 이전 메시지를 확인하세요.';
	@override String get e2eeRecoveryLater => '나중에';
	@override String get e2eeRecoveryGoRecover => '복구하러 가기';
	@override String get e2eeRecoveryBannerText => '암호화된 이전 메시지가 감지되었습니다. 키를 복구해야 볼 수 있습니다. 탭하여 복구로 이동';
	@override String get liveRoomCreateTitle => '라이브 룸 만들기';
	@override String get liveRoomCreating => '생성 중...';
	@override String get liveRoomWatch => '라이브 시청';
	@override String get switchToVoiceInput => '음성 입력으로 전환';
	@override String get switchToKeyboardInput => '키보드 입력으로 전환';
	@override String get extraItems => '추가 항목';
	@override String get messageInputHint => '메시지를 입력하세요...';
	@override String get invalidMessageType => '[지원하지 않는 메시지]';
	@override String get alipayLoginInterrupted => 'Alipay 로그인 과정이 시스템에 의해 중단되었습니다. 다시 시도해 주세요';
	@override String get burnReadBadge => '열람 후';
	@override String get convertToText => '텍스트 변환';
	@override String get releaseConvertToText => '놓으면 텍스트 변환';
	@override String get voiceReleaseCancel => '놓으면 취소';
	@override String get voiceReleaseCancelSend => '놓으면 전송 취소';
	@override String get voiceSlideHint => '위로 스와이프: 취소 / 텍스트 변환';
	@override String get encryptedMessagePlaceholder => '[암호화된 메시지]';
	@override String get e2eeDecryptStoreUnavailable => '암호화 저장소에 일시적으로 접근할 수 없어 이 메시지를 복호화하지 못했습니다. 앱을 재시작한 후 다시 시도해 주세요';
	@override String get invalidMessagePlaceholder => '[잘못된 메시지]';
	@override String get videoCallPlaceholder => '[영상 통화]';
	@override String get voiceCallPlaceholder => '[음성 통화]';
	@override String get notFriendCannotSend => '친구가 아니어서 메시지를 보낼 수 없습니다';
	@override late final _Translations$chat$inbox$ko_KR inbox = _Translations$chat$inbox$ko_KR._(_root);
	@override String get multiSelect => '선택';
	@override String multiSelectCount({required Object count}) => '${count}개 선택됨';
	@override String multiSelectLimit({required Object count}) => '최대 ${count}개까지 선택할 수 있습니다';
	@override String get multiSelectUnavailable => '이 메시지는 선택할 수 없습니다';
	@override String get multiSelectCancel => '취소';
	@override String get multiSelectDeselectAll => '모두 선택 해제';
	@override String get multiSelectForwardEach => '개별 전달';
	@override String get multiSelectForwardBundle => '묶어서 전달';
	@override String get multiSelectExport => '내보내기';
	@override String get exportE2eeConfirmTitle => '암호화된 대화 내보내기';
	@override String get exportE2eeConfirmBody => '내보낸 내용은 암호화 환경을 벗어납니다. 파일을 받은 사람은 누구나 내용을 읽을 수 있습니다.';
	@override String get exportConfirmOk => '그래도 내보내기';
	@override String get exportConfirmCancel => '취소';
	@override String get exportShared => '공유됨';
	@override String get exportFailed => '내보내기 실패';
	@override String get exportNothingToExport => '내보낼 메시지가 없습니다';
	@override String get exportPlaceholderImage => '[사진]';
	@override String get exportPlaceholderVoice => '[음성]';
	@override String get exportPlaceholderVideo => '[동영상]';
	@override String get exportPlaceholderFile => '[파일]';
	@override String get exportPlaceholderLocation => '[위치]';
	@override String get exportPlaceholderExpression => '[스티커]';
	@override String get exportPlaceholderMessage => '[메시지]';
	@override String get exportLabelConversation => '대화';
	@override String get exportLabelExportedAt => '내보낸 시간';
	@override String get exportLabelCount => '건수';
	@override String get exportHtmlTitle => 'IMBoy 채팅 기록';
	@override String get exportHtmlLang => 'ko-KR';
	@override String get unknownSender => '알 수 없는 발신자';
	@override String fileWithNameSize({required Object name, required Object size}) => '${name} (${size})';
	@override String voiceDurationSeconds({required Object seconds}) => '${seconds}초';
	@override String get bundleInvalidOrEmpty => '잘못되었거나 비어 있는 채팅 기록';
	@override String bundleForwardedBy({required Object name}) => '${name}님이 전달함';
	@override String get retrySubmitted => '재전송을 요청했습니다. 확인을 기다리는 중입니다.';
	@override String get retryAwaitingConfirmation => '전송 결과가 아직 확인되지 않았습니다. 다시 보내지 마세요.';
	@override String get chatStatusOutcomeUnknown => '이번 전송이 거부되었습니다. 전송 결과를 확인할 수 없습니다';
	@override String get e2eeMsgBeforeDevice => '이 메시지는 이 기기가 참여하기 전에 전송되어 이 기기에서 표시할 수 없습니다';
	@override String get e2eeMsgBeforeDeviceTapHint => '이 메시지는 이 기기를 포함하지 않고 암호화되었습니다(예: 기기 변경 전 과거 메시지). 여기서 복호화할 수 없습니다. 이 기기에서 주고받는 새 메시지에는 영향이 없습니다';
}

// Path: common
class _Translations$common$ko_KR extends Translations$common$zh_CN {
	_Translations$common$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get about => '정보';
	@override String get aboutApp => '앱 정보';
	@override String get accept => '수락';
	@override String get acceptFriendRequest => '친구 요청 수락';
	@override String get addFriend => '친구 추가';
	@override String get dataNotFound => '페이지 데이터가 없거나 만료되었습니다';
	@override String get smallChange => '잔액';
	@override String get addTag => '태그 추가';
	@override String get addToContacts => '연락처에 추가';
	@override String get addToDenylist => '차단 목록에 추가';
	@override String get added => '추가됨';
	@override String get addedToDenylistTips => '차단 목록에 추가되었습니다. 더 이상 상대방의 메시지를 받지 않습니다.';
	@override String get all => '전체';
	@override String get allTime => '모든 시간';
	@override String get allTypes => '모든 유형';
	@override String get allowSearchMe => '검색 허용';
	@override String get allowedBeSearched => '최근 가입하고 검색 허용으로 설정된 친구';
	@override String get appSizeTips => '앱 실행에 필요한 파일을 포함합니다. APK 파일, 최적화된 컴파일러 출력 및 압축 해제된 네이티브 라이브러리가 포함됩니다.';
	@override String get applyAddFriend => '친구 추가 신청';
	@override String get awaitingVerification => '검증 대기 중';
	@override String get buttonAccomplish => '완료';
	@override String get buttonAdd => '추가';
	@override String get buttonBack => '뒤로';
	@override String get bindMobileAndEmailTips => '휴대폰 번호와 이메일을 연결하여 계정 보안을 강화하세요';
	@override String get bindNow => '지금 연결';
	@override String get buttonCancel => '취소';
	@override String get buttonCreate => '만들기';
	@override String get phoneInputHint => '휴대폰 번호를 입력하세요';
	@override String get buttonMore => '더 보기';
	@override String get buttonRefresh => '새로 고침';
	@override String get buttonClose => '닫기';
	@override String get buttonConfirm => '확인';
	@override String get buttonContinue => '계속';
	@override String get buttonGotIt => '확인';
	@override String get buttonCopy => '복사';
	@override String get buttonDelete => '삭제';
	@override String get buttonLogout => '로그아웃';
	@override String get buttonOk => '확인';
	@override String get buttonRetry => '재시도';
	@override String get buttonSave => '저장';
	@override String get buttonSelectFromAlbum => '앨범에서 선택';
	@override String get buttonSend => '전송';
	@override String get buttonTakingPictures => '사진 촬영';
	@override String get cacheTips => '캐시는 앱 사용 중 생성되는 임시 데이터입니다. 캐시를 정리해도 정상적인 사용에 영향을 주지 않습니다.';
	@override String get callDuration => '통화 시간';
	@override String get callEnded => '통화 종료';
	@override String get calling => '통화 중';
	@override String get returnToCall => '현재 통화로 돌아가기';
	@override String get callInProgressHint => '통화 중이므로 새 통화를 시작할 수 없어요';
	@override String get networkUnstable => '네트워크 불안정';
	@override String get cancel => _root.common.buttonCancel;
	@override String get ok => _root.common.buttonOk;
	@override String get operationSuccessful => '작업이 완료되었습니다';
	@override String get save => _root.common.buttonSave;
	@override String get reset => '재설정';
	@override String get clear => '지우기';
	@override String saveTag({required Object count}) => '태그 저장 (${count})';
	@override String get cancelLogoutBody => '이 계정은 탈퇴 철회 기간 중입니다. 로그인하면 탈퇴 절차가 중단된 것으로 간주됩니다. 탈퇴를 계속하려면 탈퇴 신청 후 15일 이내에 IMBoy에 로그인하지 마세요.';
	@override String get cancelLogoutTitle => '계정 탈퇴를 취소할까요?';
	@override String get cancelled => '취소됨';
	@override String get chatSettingBackground => '채팅 배경';
	@override String get chatSettingPinnedSuccess => '고정 성공';
	@override String get chatSettingUnpinnedSuccess => '고정 취소';
	@override String get chatSettings => '채팅 설정';
	@override String get chatStatusFailed => '전송 실패';
	@override String get chatErrorInDenylist => '상대방이 차단함';
	@override String get checkForUpdates => '업데이트 확인';
	@override String get clearAll => '모두 지우기';
	@override String get clearChatRecord => '채팅 기록 비우기';
	@override String get complaintSuccess => '신고가 접수되었습니다';
	@override String get complaintFailed => '신고 실패, 나중에 다시 시도해주세요';
	@override String get confirmDeleteChatRecord => '채팅 기록을 삭제하시겠습니까?';
	@override String get confirmRecoverSuccess => '비밀번호가 성공적으로 변경되었습니다.';
	@override String get contactSetting => '연락처 설정';
	@override String get contactTags => '연락처 태그';
	@override String get contactInfoNotSynced => '연락처 정보가 동기화되지 않았습니다';
	@override String get continueDownloading => '다운로드 계속';
	@override String get copy => '복사';
	@override String get createGroupF2fConfirmTips => '이 친구들도 그룹 채팅에 들어갑니다';
	@override String get createGroupF2fTips => '주변 친구와 같은 4자리 숫자를 입력하여 같은 그룹 채팅에 들어가세요';
	@override String get delete => _root.common.buttonDelete;
	@override String get deleteCollectConfirmDesc => '삭제 후 복구할 수 없습니다. 이 수집 항목을 삭제하시겠습니까?';
	@override String get deleteContact => '연락처 삭제';
	@override String get deleteForEveryone => '모든 사용자의 메시지 삭제';
	@override String get deleteForMe => '내 메시지 삭제';
	@override String get deleteTagTips => '태그를 삭제해도 태그의 연락처는 삭제되지 않습니다';
	@override String get deleteThisDevice => '이 기기 삭제';
	@override String get deleteThisDeviceTips => '삭제 후 다음에 이 기기에서 로그인할 때 보안 검증이 필요합니다.';
	@override String get denylistNoteDesc => '차단된 사용자는 메시지를 보낼 수 없으며 활동을 볼 수 없습니다. 사용자를 클릭하여 세부 정보를 볼 수 있습니다.';
	@override String get denylistNoteTitle => '차단 목록 설명';
	@override String get details => '세부 정보';
	@override String get deviceDetails => '기기 세부 정보';
	@override String get downloaded => '다운로드됨';
	@override String get edit => '편집';
	@override String get editTag => '태그 편집';
	@override String errorEmptyDirectory({required Object param}) => '${param}이(가) 비어있습니다';
	@override String get errorFailedConnectServer => _root.common.error;
	@override String get errorHttpNotSupported => _root.common.error;
	@override String get errorInternalServer => _root.common.error;
	@override String errorInvalid({required Object param}) => '${param}이(가) 유효하지 않습니다';
	@override String get errorInvalidRequest => _root.common.error;
	@override String errorLengthBetween({required Object param, required Object min, required Object max}) => '${param}의 길이는 ${min}과(와) ${max} 사이여야 합니다';
	@override String get errorManyRequest => _root.common.error;
	@override String get errorPassword => '비밀번호 오류';
	@override String get errorRequestForbidden => _root.common.error;
	@override String get errorRequestSyntax => _root.common.error;
	@override String errorRequired({required Object param}) => '${param}은(는) 필수입니다';
	@override String get errorRetypePassword => _root.common.error;
	@override String get errorServerDown => _root.common.error;
	@override String get errorServerRefused => _root.common.error;
	@override String get errorUnexpected => _root.common.error;
	@override String get failedGetLatLong => _root.common.errorNetwork;
	@override String get failedGetMapTryAgain => _root.common.errorNetwork;
	@override String get failedRequestPleaseCheckNetwork => _root.common.errorNetwork;
	@override String get feedback => '피드백 제안';
	@override String get feedbackContentRequired => '피드백 내용은 비워둘 수 없습니다';
	@override String get feedbackDetails => '피드백 제안 세부 정보';
	@override String get feedbackSuccessMsg => '피드백을 받았습니다. 빠르게 처리하겠습니다!';
	@override String get followSystemTips => '켜면 시스템 따라 다크 모드가 켜지거나 꺼집니다';
	@override String get themeBrowserLocalOnly => '테마 설정은 현재 브라우저에만 저장되며 다른 기기와 동기화되지 않습니다.';
	@override String get genderUpdateFailed => '성별 설정 실패, 다시 시도해 주세요';
	@override String get groupAnnouncement => '그룹 공지';
	@override String get groupFileUploadSuccess => '파일 업로드 완료';
	@override String get groupFileUploadFailed => '파일 업로드 실패, 나중에 다시 시도해주세요';
	@override String groupFileUploadRetry({required Object name}) => '${name} 업로드 재시도';
	@override String get groupFileDeleteSuccess => '파일이 삭제되었습니다';
	@override String get groupFileDeleteFailed => '삭제 실패, 나중에 다시 시도해주세요';
	@override String get groupFileUploadTooltip => '파일 업로드';
	@override String get groupFileSearch => '그룹 파일 검색';
	@override String get groupFileReadFailed => '파일 읽기 실패, 다시 시도해주세요';
	@override String get groupFileDeleteTitle => '그룹 파일 삭제';
	@override String groupFileDeleteConfirm({required Object name}) => '파일 "${name}"을(를) 삭제하시겠습니까?';
	@override String get groupFileImageLoadFailed => '이미지 로드 실패';
	@override String get groupFileOpenFailed => '파일 링크를 열 수 없습니다';
	@override String get groupFileCategoryAll => '전체';
	@override String get groupFileSearchEmpty => '일치하는 파일이 없습니다';
	@override String get groupFileAudioLoadFailed => '오디오 로드 실패';
	@override String get groupFileAudioLoading => '오디오 로드 중...';
	@override String groupQrcodeTips({required Object days, required Object date}) => '이 QR코드는 ${days}일 내 (${date} 전) 유효하며, 다시 들어가면 업데이트됩니다';
	@override String get helpDocument => '도움말 문서';
	@override String incomingCall({required Object param}) => '${param}에서 수신 전화';
	@override String get installNow => '지금 설치';
	@override String iosAppIdUnknown({required Object param}) => 'AppStore에 등록되지 않았거나 AppID[${param}]이(가) 존재하지 않습니다';
	@override String get koKr => '한국어 (한국)';
	@override String get languageSetting => '언어 설정';
	@override String get lastActiveTips => '기기가 안전 상태일 때 친구 메시지의 적시 송수신을 위해 로그인 시간이 자동으로 연장되며 이때 최근 활성 시간이 업데이트됩니다.';
	@override String get lastSeenJustNow => '방금 온라인';
	@override String get lastSeenLongTimeAgo => '오래전 온라인';
	@override String lastSeenMonthsAgo({required Object param}) => '${param}개월 전';
	@override String get loadError => '로딩 실패, 다시 시도해 주세요';
	@override String get loadMore => '더 로드';
	@override String get loading => '로딩 중';
	@override String get locationMessage => '위치 메시지';
	@override String get loginDeviceManagementTips => '귀하의 계정은 다음 기기에서 로그인했습니다. 기기를 삭제할 수 있으며 삭제 후 해당 기기에서 로그인할 때 보안 검증이 필요합니다.';
	@override String get logoutFailed => '로그아웃 실패';
	@override String get messageCall => '메시지 보내기';
	@override String get messageContent => '메시지 내용';
	@override String get messageRevoked => '메시지가 회수되었습니다';
	@override String get quoteMessageNotAvailable => '인용된 메시지를 사용할 수 없습니다';
	@override String get quoteMessageUnavailable => '인용된 메시지가 만료되었거나 접근 가능한 기록 밖에 있을 수 있습니다. 다시 시도하거나 보낸 사람에게 확인해 주세요.';
	@override String get quoteMessageAuthorizationUnavailable => '이 과거 메시지의 접근 권한을 확인할 수 없습니다. 나중에 다시 시도하거나 대화 관리자에게 문의하세요.';
	@override String get quoteMessageExpired => '인용된 메시지가 만료되어 복원할 수 없습니다. 보낸 사람에게 내용을 확인하세요.';
	@override String get quoteMessageForbidden => '이 인용 메시지에 접근할 권한이 없습니다. 대화 관리자에게 권한을 확인하세요.';
	@override String get quoteMessageLoadFailed => '인용 메시지를 불러오지 못했습니다. 연결을 확인한 후 다시 눌러 주세요.';
	@override String get quoteMessageUndecryptable => '이 기기에서 인용된 메시지를 복호화할 수 없습니다. 다시 시도하거나 보낸 사람에게 재전송을 요청해 주세요.';
	@override String get microphone => '마이크';
	@override String get microphonePermissionNotObtained => '마이크 권한을 얻지 못했습니다';
	@override String get moreInfo => '더 많은 정보';
	@override String get nearbyPeopleTips => '주변 사람들과 연락처를 교환하고 새 친구를 사귀세요';
	@override String get needContinueWorkHard => '계속 노력이 필요합니다';
	@override String networkErrorWithAction({required Object param}) => '${param} 실패, 네트워크 연결을 확인하세요';
	@override String get networkException => '네트워크 연결 오류';
	@override String get errorNetwork => '네트워크 오류';
	@override String get networkExceptionPlaseNeedNetworkToViewData => '네트워크 상태 오류, 데이터를 보려면 네트워크를 켜야 합니다';
	@override String get newVersionDetected => '새 버전 감지';
	@override String newVersionDetectedWithVersion({required Object param}) => '새 버전 ${param} 감지';
	@override String get nextStep => '다음 단계';
	@override String get nicknameEmojiOnlyError => '닉네임은 이모지만 포함할 수 없습니다';
	@override String get nicknameEmptyError => '닉네임은 비워둘 수 없습니다';
	@override String get nicknameLengthError => '닉네임 길이는 2-24자 사이여야 합니다';
	@override String get nicknameSensitiveWordError => '닉네임에 민감 단어가 포함되어 있습니다. 다시 입력해 주세요';
	@override String get nicknameUpdateFailed => '닉네임 수정 실패, 다시 시도해 주세요';
	@override String get nicknameWhitespaceError => '닉네임은 공백만 포함할 수 없습니다';
	@override String get noAvatar => '프로필 사진 없음';
	@override String get noBarcodeFound => '바코드를 찾지 못했습니다!';
	@override String get noContacts => '연락처 없음';
	@override String get noConversationMessages => '대화 메시지 없음';
	@override String get noData => '데이터 없음';
	@override String get noMembersInCurrentTag => '현재 태그에 구성원 없음';
	@override String get noNewFriends => '새 친구 없음';
	@override String get noPermission => '권한 없음';
	@override String get noReply => '답변 없음';
	@override String get noUpdateDescription => '업데이트 설명 없음';
	@override String get notAuthorizedLatLong => '위도 경도를 얻도록 승인하지 않았습니다';
	@override String get notLoggedIn => '로그인되어 있지 않습니다';
	@override String get notBad => '나쁘지 않음';
	@override String get notBound => '연결되지 않음';
	@override String get notFilled => '작성되지 않음';
	@override String get notInstallAnyMapApp => '지도 앱이 설치되어 있지 않습니다';
	@override String get notReceiveCoeQ => '인증 코드를 받지 못하셨나요?';
	@override String get notSet => '설정되지 않음';
	@override String get notTurnedLocationService => '위치 서비스를 켜지 않았습니다';
	@override String get nowNewVersion => '새 버전을 감지하지 못했습니다';
	@override String get offlineNotification => '오프라인 알림';
	@override String get operationFailedAgainLater => '작업 실패, 나중에 다시 시도해 주세요';
	@override String get pauseDownloading => '다운로드 일시 중지';
	@override String get peerNoResponse => '상대방이 응답하지 않습니다...';
	@override String get permissionAcquisitionFailed => '권한 획득 실패';
	@override String get personalCard => '개인 명함';
	@override String get personalInformation => '개인 정보';
	@override String get pinCodeFillTips => '격자를 채우세요';
	@override String get profileSettings => '프로필 설정';
	@override String get reEdit => '다시 편집';
	@override String get regionSearchHint => '지역 이름으로 검색';
	@override String regionSelectedLevelHint({required Object region, required Object level}) => '선택됨: ${region}(레벨 ${level}). 지금 완료하거나 하위 단계를 계속 선택할 수 있습니다.';
	@override String get releaseFingerCancelSending => '손가락을 놓으면 전송 취소';
	@override String get removeContactFromTag => '태그에서 연락처 제거';
	@override String get removeMember => '구성원 제거';
	@override String get atMentionYouTag => '[@회원님] ';
	@override String get atMentionLeftMember => '@탈퇴한 멤버';
	@override String get muteNotifications => '메시지 방해 금지';
	@override String get muteNotificationsHint => '켜면 새 메시지 알림을 받지 않지만, 대화 목록에서 읽지 않음은 볼 수 있습니다';
	@override String get revokeExpired => '2분이 경과하여 회수할 수 없습니다';
	@override String get quickReplyAddTitle => '빠른 답장 추가';
	@override String get quickReplyEditTitle => '빠른 답장 편집';
	@override String get removeAdmin => '관리자 해제';
	@override String get setAdminConfirm => '이 구성원을 관리자로 설정하시겠습니까?';
	@override String get removeAdminConfirm => '이 구성원의 관리자 권한을 해제하시겠습니까?';
	@override String get unmuteMemberConfirm => '이 구성원의 채팅 금지를 해제하시겠습니까?';
	@override String get kickMemberConfirm => '이 구성원을 그룹에서 제거하시겠습니까?';
	@override String get setAdminSuccess => '관리자로 설정했습니다';
	@override String get setAdminFailed => '관리자 설정에 실패했습니다';
	@override String get removeAdminSuccess => '관리자를 해제했습니다';
	@override String get removeAdminFailed => '관리자 해제에 실패했습니다';
	@override String get muteMemberSuccess => '채팅을 금지했습니다';
	@override String get muteMemberFailed => '채팅 금지에 실패했습니다';
	@override String get unmuteMemberSuccess => '채팅 금지를 해제했습니다';
	@override String get unmuteMemberFailed => '채팅 금지 해제에 실패했습니다';
	@override String get kickMemberSuccess => '구성원을 제거했습니다';
	@override String get kickMemberFailed => '구성원 제거에 실패했습니다';
	@override String get notMuted => '채팅 금지 아님';
	@override String get muteDuration => '채팅 금지 기간';
	@override String get muteDuration1hour => '1시간';
	@override String get muteDuration1day => '1일';
	@override String get muteDuration7days => '7일';
	@override String get muteDuration5min => '5분';
	@override String get muteDuration10min => '10분';
	@override String get muteDuration30min => '30분';
	@override String get muteDuration30days => '30일';
	@override String muteUnitSeconds({required Object count}) => '${count}초';
	@override String get throttleWarning => '요청이 너무 잦습니다. 나중에 다시 시도해주세요';
	@override String throttleRetryAfter({required Object seconds}) => '요청이 너무 잦습니다. ${seconds}초 후에 다시 시도해주세요';
	@override String get mutedCannotSend => '채팅 금지 중에는 메시지를 보낼 수 없습니다';
	@override String get resetFilters => '필터 재설정';
	@override String get saveQrCode => 'QR코드 저장';
	@override String get saveSuccess => '저장 성공';
	@override String get scanQrcodeAddFriend => '위 QR코드 패턴을 스캔하여 친구로 추가하세요';
	@override String get search => '검색';
	@override String get searchScope => '검색 범위';
	@override String get searchAll => '모든 메시지';
	@override String get searchChatContent => '채팅 내용 검색';
	@override String get searchChatRecord => '채팅 기록 검색';
	@override String get searchError => '검색 오류';
	@override String get searchHint => '키워드를 입력하여 메시지를 검색하세요';
	@override String get searchHistory => '검색 기록';
	@override String get searchLocation => '위치 검색';
	@override String get searchMessagesHint => '채팅 내용 검색';
	@override String get searchNoFound => '검색 결과가 없습니다 :(';
	@override String get searchNoResults => '검색 결과 없음';
	@override String get noSearchHistory => '검색 기록 없음';
	@override String get searchResults => '검색 결과';
	@override String get selectAll => '모두 선택';
	@override String get selectContacts => '연락처 선택';
	@override String get selectedRegion => '선택된 지역';
	@override String get sendMsgNotFriendTips => '상대방이 친구 확인을 켰습니다. 아직 친구가 아닙니다. 먼저 친구 확인 요청을 보내주세요.';
	@override String get share => '공유';
	@override String get slideUpCancelSending => '손가락을 위로 올리면 전송 취소';
	@override String get storagePermissionNotObtained => '저장소 권한을 얻지 못했습니다';
	@override String get submittedAt => '제출 시간';
	@override String get sureDeleteData => '삭제하시겠습니까? 삭제 후 복구할 수 없습니다.';
	@override String get sureDeleteGroupChatRecord => '그룹 채팅 기록을 삭제하시겠습니까?';
	@override String get switchEnvironment => '환경 전환';
	@override String timeDaysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n,
		other: '${n}일 전',
	);
	@override String timeHoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n,
		other: '${n}시간 전',
	);
	@override String get timeJustNow => '방금';
	@override String timeMinutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n,
		other: '${n}분 전',
	);
	@override String get tipConnectDesc => '네트워크 없음';
	@override String tipConnectDescWithParen({required Object param}) => '(${param})';
	@override String tipDeleteContact({required Object param}) => '연락처 "${param}"을(를) 삭제하고 해당 연락처의 채팅 기록도 삭제합니다';
	@override String tipDeviceSpace({required Object param1, required Object param2}) => '기기 공간 ${param1}% 사용(${param2})';
	@override String get tipDraft => '임시 저장';
	@override String get tipFailed => '작업 실패!';
	@override String get tipSuccess => '작업 성공!';
	@override String get tipTips => '팁';
	@override String get titleContact => '연락처';
	@override String get today => '오늘';
	@override String get unknown => '알 수 없음';
	@override String get unknownMessage => '알 수 없는 메시지';
	@override String get updateLog => '업데이트 로그';
	@override String get updateNow => '지금 업데이트';
	@override String get uploading => '업로드 중';
	@override String get uploadSuccess => '업로드했습니다';
	@override String get uploadFailed => '업로드에 실패했습니다';
	@override String get userDataTips => '앱 실행에 필요한 파일과 채팅 메시지, 친구 관계 등 모든 기록 데이터를 포함합니다.';
	@override String get userDisabledOrDeleted => '사용자가 비활성화되거나 삭제됨';
	@override String get userNotExist => '사용자가 존재하지 않습니다';
	@override String get version => '버전';
	@override String get videoCall => '비디오 통화';
	@override String get viewAllGroupMember => '모든 그룹 구성원 보기';
	@override String get voiceCall => '음성 통화';
	@override String get groupCall => '그룹 통화';
	@override String get callDisconnected => '통화가 끊어졌습니다';
	@override String get connecting => '연결 중…';
	@override String get voiceInputNotImplemented => '음성 입력 기능이 아직 구현되지 않음';
	@override String get waitingDownload => '다운로드 대기 중';
	@override String get waitingPeerAccept => '상대방의 수락을 기다리는 중...';
	@override String get warning => '경고:';
	@override String get webpageLoading => '웹페이지 로딩 중...';
	@override String get yesterday => '어제';
	@override String get confirmRemoveFromDenylist => '이 사용자를 차단 목록에서 제거하시겠습니까?';
	@override String get buttonRemove => '제거';
	@override String get removedFromDenylist => '차단 목록에서 제거됨';
	@override String get newEmailAddress => '새 이메일 주소';
	@override String get emailAddress => '이메일 주소';
	@override String get enterEmailAddress => '이메일 주소를 입력해 주세요';
	@override String get getVerificationCode => '인증 코드 받기';
	@override String get confirmChange => '변경 확인';
	@override String get verificationCodeSentToEmail => '인증 코드가 이 이메일로 전송됩니다. 유효 기간 내에 확인을 완료해 주세요.';
	@override String get verificationCodeSentToMobile => '인증 코드가 이 휴대폰으로 전송됩니다. 유효 기간 내에 확인을 완료해 주세요.';
	@override String get sendFailed => '전송 실패';
	@override String get forceOffline => '강제 오프라인';
	@override String get forceDeviceOffline => '이 기기 강제 오프라인';
	@override String get forceDeviceOfflineConfirm => '해당 기기에 강제 오프라인 명령을 보냅니다. 계속할까요?';
	@override String get confirmForceOffline => '강제 오프라인 확인';
	@override String get forceOfflineCommandSent => '강제 오프라인 명령을 전송했습니다';
	@override String get feedbackSlogan => '귀하의 제안은 우리 개선의 동력입니다';
	@override String get newFeedback => '새 피드백';
	@override String get feedbackHistory => '피드백 기록';
	@override String get confirmDelete => '삭제 확인';
	@override String get verificationCode => '인증 코드';
	@override String get feedbackContent => '피드백 내용';
	@override String get officialReply => '공식 답변';
	@override String get setPasswordSecurityTips => '계정 보안을 높이고 인증 코드를 받지 못해 로그인할 수 없는 상황을 방지하기 위해 로그인 비밀번호를 설정하세요.';
	@override String get locationHidden => '위치가 숨겨졌습니다';
	@override String get locationVisible => '위치가 표시됩니다';
	@override String get noNearbyPeople => '주변에 사람이 없습니다';
	@override String get clickSearchButtonToFind => '위쪽 검색 버튼을 클릭하여 주변 사람을 찾아주세요';
	@override String get operationFailed => _root.common.error;
	@override String get featureInDevelopment => '기능 개발 중...';
	@override String get addedToDenylist => '차단 목록에 추가됨';
	@override String get groupAnnouncementPublish => '공지 게시';
	@override String get pleaseEnterAnnouncementContent => '공지 내용을 입력해 주세요';
	@override String get selectExpirationDateOptional => '만료 날짜 선택 (선택 사항)';
	@override String get groupAnnouncementDeleteConfirm => '이 공지를 삭제하시겠습니까?';
	@override String get groupAnnouncementDelete => '삭제';
	@override String get groupAnnouncementLoadFailed => '공지를 불러오지 못했습니다. 나중에 다시 시도해주세요';
	@override String get groupAnnouncementPublishFailed => '공지 게시 실패';
	@override String get groupAnnouncementPublishSuccess => '공지가 게시되었습니다';
	@override String get groupAnnouncementDeleteFailed => '공지 삭제 실패';
	@override String get groupAnnouncementDeleteSuccess => '공지가 삭제되었습니다';
	@override String get privacyClearChatHistory => '채팅 기록 삭제';
	@override String get privacyClearChatHistoryConfirm => '모든 채팅 기록을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';
	@override String get privacyLogoutAccountConfirm => '계정을 탈퇴할까요? 계정과 모든 데이터가 영구 삭제되며 되돌릴 수 없습니다.';
	@override String get privacySettings => '개인정보 설정';
	@override String get searchSettings => '검색 설정';
	@override String get allowSearchByAccount => '계정으로 검색 허용';
	@override String get allowSearchByAccountDesc => '다른 사용자가 계정으로 귀하를 찾을 수 있습니다';
	@override String get allowAddByPhone => '휴대폰 번호로 추가 허용';
	@override String get allowAddByPhoneDesc => '다른 사용자가 휴대폰 번호로 친구 추가할 수 있습니다';
	@override String get allowAddByQR => 'QR코드로 추가 허용';
	@override String get allowAddByQRDesc => '다른 사용자가 QR코드를 스캔하여 친구 추가할 수 있습니다';
	@override String get statusSettings => '상태 설정';
	@override String get showOnlineStatus => '온라인 상태 표시';
	@override String get showOnlineStatusDesc => '끄면 친구가 온라인 상태와 마지막 접속 시간을 볼 수 없습니다. 메시지 전달에는 영향이 없습니다';
	@override String get allowNearbyVisible => '주변 사용자에게 표시';
	@override String get dataSettings => '데이터 설정';
	@override String get clearChatRecords => '채팅 기록 삭제';
	@override String get clearChatRecordsDesc => '모든 채팅 기록을 삭제합니다. 이 작업은 되돌릴 수 없습니다';
	@override String get deleteAccountAction => '계정 탈퇴';
	@override String get deleteAccountActionDesc => '계정과 모든 데이터를 영구 삭제합니다. 되돌릴 수 없습니다.';
	@override String get chatHistoryCleared => '채팅 기록이 삭제되었습니다';
	@override String get chatDeleteMessage => '메시지 삭제';
	@override String get chatCopy => '복사';
	@override String get chatSaveImage => '이미지 저장';
	@override String get chatDeleteLocalOnly => '로컬만 삭제';
	@override String get chatDeleteFailed => '삭제 실패';
	@override String get chatNetworkErrorDeleteLocal => '네트워크 연결 실패, 로컬 메시지만 삭제하시겠습니까?';
	@override String get chatDeleteConfirm => '이 메시지를 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';
	@override String get chatDeleteOnlyLocal => '나만 삭제, 상대방에게는 여전히 표시';
	@override String get chatDeleteAll => '모든 사용자의 채팅에서 삭제, 되돌릴 수 없음';
	@override String get chatInitFailed => '채팅 초기화 실패';
	@override String get cameraShootFailed => '촬영 실패';
	@override String get cameraCapture => '촬영';
	@override String get cameraModePhoto => '사진';
	@override String get cameraModeVideo => '동영상';
	@override String get cameraRetake => '다시 촬영';
	@override String get cameraUse => '사용';
	@override String get cameraNoDevice => '사용 가능한 카메라가 없습니다';
	@override String get avatarEditAvatar => '프로필 사진 편집';
	@override String get backgroundUseCustomColor => '사용자 지정 색상 사용';
	@override String get backgroundOnlySolidColor => '단색 배경에만 적용';
	@override String get backgroundSelectColor => '색상 선택';
	@override String get profileShareProfile => '프로필 공유';
	@override String get tagClearAllConfirm => '모든 태그를 비우시겠습니까?';
	@override String get tagClearAll => '모두 비우기 확인';
	@override String get audioPlayFailed => '재생 실패';
	@override String forcedOfflineByDevice({required Object device}) => '기기 [${device}]에서 강제 로그아웃되었습니다';
	@override String get loadingTagDataFailed => '태그 데이터 로드 실패';
	@override String get pleaseEnterContent => '내용을 입력하세요';
	@override String get comingSoon => '출시 예정';
	@override String get backgroundTransparency => '배경 투명도';
	@override String get defaultBackground => '기본 배경';
	@override String get solidColorBackground => '단색 배경';
	@override String get selectImageFailed => '이미지 선택 실패';
	@override String get locationSelectNotImplemented => '위치 선택 기능이 아직 구현되지 않음';
	@override String get selectLocationFailed => '위치 선택 실패';
	@override String get sendCardNotImplemented => '명함 전송 기능이 아직 구현되지 않음';
	@override String get voiceSendFailed => '음성 전송 실패';
	@override String get featureNotImplemented => '기능이 아직 구현되지 않음';
	@override String get sendCollectionNotImplemented => '즐겨찾기 전송 기능이 아직 구현되지 않음';
	@override String get fileOpenNotImplemented => '파일 열기 기능이 아직 구현되지 않음';
	@override String get fileShareNotImplemented => '파일 공유 기능이 아직 구현되지 않음';
	@override String get retrySuccess => '재시도 성공';
	@override String get deleteSuccess => '삭제 성공';
	@override String get localDeleteSuccess => '로컬 삭제 성공';
	@override String get localDeleteFailed => '로컬 삭제 실패';
	@override String get revokeSuccess => '회수 성공';
	@override String get editContentCannotBeEmpty => '편집 내용은 비워둘 수 없습니다';
	@override String get editSuccess => '편집 성공';
	@override String get enabled => '활성화됨';
	@override String get disabled => '비활성화됨';
	@override String get fontSizeSettingUpdated => '글꼴 크기 설정이 업데이트되었습니다';
	@override String get fontSizeSetting => '글꼴 크기 설정';
	@override String get fontTooSmallMayAffect => '글꼴이 너무 작아 읽기에 영향을 줄 수 있습니다';
	@override String get dragSliderAdjustFontSize => '슬라이더를 드래그하여 글꼴 크기 조정';
	@override String get personalInfo => '개인 정보';
	@override String get nicknameNotSet => '닉네임이 설정되지 않음';
	@override String get basicInfo => '기본 정보';
	@override String get contactInfo => '연락처 정보';
	@override String get editTags => '태그 편집';
	@override String get quickActions => '빠른 작업';
	@override String get noNewFriendRequests => '현재 새 친구 요청이 없습니다';
	@override String get pleaseEnterVerificationMessage => '확인 메시지를 입력해 주세요';
	@override String get unknownRegion => '알 수 없는 지역';
	@override String get noCommonGroups => '공통 그룹 없음';
	@override String get noMoreInfo => '더 이상 정보 없음';
	@override String get verificationMessage => '확인 메시지';
	@override String burnEnabledMessage({required Object duration}) => '활성화 후: 메시지가 읽힌 후 ${duration} 후 자동으로 삭제됩니다';
	@override String get burnDisabledMessage => '비활성화 후: 메시지가 자동으로 삭제되지 않습니다';
	@override String get noGroupAnnouncement => '그룹 공지 없음';
	@override String get featureComingSoon => '기능 출시 예정';
	@override String get understood => '이해함';
	@override String get noProblem => '문제 없음';
	@override String get onMyWay => '곧 도착합니다';
	@override String get operationOptions => '작업 옵션';
	@override String get copyTextContent => '텍스트 내용 복사';
	@override String get shareWithOtherFriends => '다른 친구와 공유';
	@override String get addTagsToFavorites => '즐겨찾기에 태그 추가';
	@override String get addRemarkToFavorites => '즐겨찾기에 메모 추가';
	@override String get deleteThisCollection => '이 수집 항목 삭제';
	@override String get changeSuccess => '수정 성공';
	@override String get lengthOk => '길이 적합';
	@override String get confirmNewPassword => '새 비밀번호 확인';
	@override String get validationPassed => '검증 통과';
	@override String get momentsContentHint => '무엇을 공유하시겠어요?...';
	@override String get momentsAddMedia => '미디어 추가';
	@override String get momentsAllowUidsLabel => '공개할 UID 목록 (쉼표로 구분)';
	@override String get momentsNoData => '모멘트가 없습니다';
	@override String get momentsDeleteConfirm => '이 모멘트를 삭제하시겠습니까?';
	@override String get momentsDeleteCommentConfirm => '이 댓글을 삭제하시겠습니까?';
	@override String get momentsNotFound => '모멘트가 없거나 볼 권한이 없습니다';
	@override String get momentsContentOrMediaRequired => '내용 또는 미디어 중 하나는 필수입니다';
	@override String get momentsPublishFailed => '게시 실패';
	@override String get momentsAllowComment => '댓글 허용';
	@override String get momentsNoComments => '댓글이 없습니다';
	@override String get momentsCommentFailed => '댓글 작성 실패, 나중에 다시 시도해주세요';
	@override String get momentsDeleteFailed => '삭제 실패, 나중에 다시 시도해주세요';
	@override String get momentsReportSubmitted => '신고가 접수되었습니다';
	@override String get momentsReportFailed => '신고 실패, 나중에 다시 시도해주세요';
	@override String get momentReportReasonSpam => '스팸·광고';
	@override String get momentReportReasonHarassment => '괴롭힘';
	@override String get momentReportReasonPorn => '음란물';
	@override String get momentReportReasonFraud => '사기';
	@override String get momentReportReasonInfringement => '저작권 침해';
	@override String get momentReportReasonOther => '기타';
	@override String get momentReportReasonPrompt => '사유 선택';
	@override String get momentsLoadMoreComments => '댓글 더 보기';
	@override String get momentsUploadFailed => '미디어 업로드 실패, 나중에 다시 시도해주세요';
	@override String get saveFailed => '저장 실패';
	@override String get confirm => '확인';
	@override String get success => '성공';
	@override String get personalDisplay => '개인 표시';
	@override String get personalSignature => '개인 서명';
	@override String get personalBackground => '개인 배경';
	@override String get expression => '이모티콘';
	@override String get extendedInfo => '추가 정보';
	@override String get profession => '직업';
	@override String get shareFailed => '공유에 실패했습니다';
	@override String exportSuccessThenCopiedToClipboard({required Object param}) => '${param} 형식의 프로필을 내보내고 클립보드에 복사했습니다';
	@override String get setRegion => '지역 설정';
	@override String get deleteOperationAbnormal => '삭제 작업 비정상, 다시 시도하세요';
	@override String get revoking => '회수 중...';
	@override String get editing => '편집 중...';
	@override String get messageIdCannotBeEmpty => '메시지 ID가 비어있어 작업을 수행할 수 없습니다';
	@override String get startRevokeMessageFlow => '메시지 회수 흐름 시작';
	@override String get revokeMessageTracking => '메시지 회수 추적';
	@override String get useNewActionMechanism => '새 작업 메커니즘 사용';
	@override String get revokeMessageSendResult => '메시지 회수 전송 결과';
	@override String get revokeRequestSendComplete => '회수 요청 전송 완료';
	@override String get revokeFailed => '회수 실패';
	@override String get revokeMessageException => '메시지 회수 예외';
	@override String get revokeOperationAbnormal => '회수 작업 비정상';
	@override String get startEditMessageFlow => '메시지 편집 흐름 시작';
	@override String get editMessageTracking => '메시지 편집 추적';
	@override String get newContent => '새 내용';
	@override String get editMessageSendResult => '메시지 편집 전송 결과';
	@override String get editRequestSendComplete => '편집 요청 전송 완료';
	@override String get editFailed => '편집 실패';
	@override String get editMessageException => '메시지 편집 예외';
	@override String get editOperationAbnormal => '편집 작업 비정상';
	@override String get error => '오류';
	@override String get cannotOpenWebpage => '웹페이지를 열 수 없습니다';
	@override String get selectImageFailedWithError => '이미지 선택 실패';
	@override String get reactionAdded => '리액션이 추가되었습니다';
	@override String get reactionCancelled => '리액션이 취소되었습니다';
	@override String get retryFailedPleaseCheckNetwork => '재시도 실패, 네트워크 연결을 확인해 주세요';
	@override String get retryAbnormal => '재시도 비정상';
	@override String get deleteFailedPleaseTryAgain => '삭제 실패, 다시 시도해 주세요';
	@override String get deleteFailedPleaseCheckNetwork => '삭제 실패, 네트워크 연결을 확인해 주세요';
	@override String get seconds => '초';
	@override String get settingFailedPleaseTryAgain => '설정 실패, 다시 시도해 주세요';
	@override String partialDeleteSuccess({required Object success, required Object fail}) => '부분 삭제 성공: ${success} 성공, ${fail} 실패';
	@override String get recordingCancelled => '녹음이 취소됨';
	@override String get pullOfflineMessagesFailed => '오프라인 메시지 가져오기 실패';
	@override String get pullOfflineMessagesAbnormal => '오프라인 메시지 가져오기 비정상';
	@override String get logoutRequestFailedPleaseCheckNetwork => '로그아웃 요청 실패, 네트워크 연결을 확인해 주세요';
	@override String get permissionOnlySupportAndroidAndIos => '권한은 Android와 iOS만 지원합니다';
	@override String get retryingSend => '재전송 중...';
	@override String get quickReplyOk => '좋아요';
	@override String get quickReplyOkThanks => '좋아요, 감사합니다';
	@override String get noDetailedInfo => '이 사용자는 개인 서명 등 세부 정보를 설정하지 않았습니다';
	@override String get noNewRegisteredUsers => '현재 새로 등록한 사용자가 없습니다 나중에 다시 확인하세요';
	@override String get newRegisteredUsersTip => '최근 등록한 사용자가 여기에 표시됩니다. 친구로 추가할 수 있습니다';
	@override String get notificationFriendRequest => '친구 요청';
	@override String notificationFriendRequestBody({required Object requesterName}) => '${requesterName}님이 친구로 추가 요청했습니다';
	@override String get notificationGroupInvite => '그룹 초대';
	@override String notificationGroupInviteBody({required Object inviterName, required Object groupName}) => '${inviterName}님이 ${groupName} 그룹에 초대했습니다';
	@override String get youRevokedMessage => '메시지를 회수했습니다';
	@override String get otherRevokedMessage => '상대방이 메시지를 회수했습니다';
	@override String get networkFailureTryAgain => '네트워크 오류, 다시 시도해 주세요!';
	@override String get networkNotAvailable => '현재 네트워크를 사용할 수 없습니다.';
	@override String get pleaseCheckNetworkConnection => '네트워크 연결을 확인해 주세요.';
	@override String lastSeenMinutesAgo({required num n}) => _root.common.timeMinutesAgo(n: n);
	@override String lastSeenHoursAgo({required num n}) => _root.common.timeHoursAgo(n: n);
	@override String lastSeenDaysAgo({required num n}) => _root.common.timeDaysAgo(n: n);
	@override String get fontSettings => _root.common.fontSizeSetting;
	@override String get noFavoritesYet => '즐겨찾기가 없습니다. 흥미로운 메시지를 수집해 보세요!';
	@override String get fontPreviewText => '이것은 본문 텍스트입니다. 여기서 다른 글꼴 크기의 표시 효과를 볼 수 있습니다.';
	@override String get smaller => '더 작게';
	@override String currentFontScale({required Object param1, required Object param2}) => '현재: ${param1} ${param2}%';
	@override String groupAnnouncementExpiry({required Object time}) => '유효 기간: ${time}';
	@override String get groupAlbumCreateFailed => '생성 실패, 나중에 다시 시도해주세요';
	@override String get groupAlbumDeleteTitle => '그룹 앨범 삭제';
	@override String groupAlbumDeleteConfirm({required Object name}) => '앨범 "${name}"을(를) 삭제하시겠습니까?';
	@override String get groupAlbumDeleted => '앨범이 삭제되었습니다';
	@override String get groupAlbumDeleteFailed => '삭제 실패, 나중에 다시 시도해주세요';
	@override String get groupAlbumRenameFailed => '변경 실패, 나중에 다시 시도해주세요';
	@override String get groupAlbumUploadTooltip => '이미지 업로드';
	@override String get groupAlbumDeleteTooltip => '앨범 삭제';
	@override String get groupAlbumNoAlbum => '그룹 앨범이 없습니다';
	@override String get groupAlbumPhotoReadFailed => '이미지 읽기 실패, 다시 시도해주세요';
	@override String get groupAlbumPhotoUploaded => '이미지 업로드 완료';
	@override String get groupAlbumPhotoUploadFailed => '이미지 업로드 실패, 나중에 다시 시도해주세요';
	@override String groupAlbumUploadRetryFailed({required Object count}) => '실패한 ${count}장 다시 업로드';
	@override String groupAlbumPhotoUploadedPartial({required Object success, required Object fail}) => '${success}장 업로드, ${fail}장 실패';
	@override String get groupAlbumCreateTooltip => '앨범 만들기';
	@override String get groupAlbumPhotoBatchDeleteTitle => '이미지 일괄 삭제';
	@override String groupAlbumPhotoBatchDeleteConfirm({required Object count}) => '선택한 이미지 ${count}장을 삭제하시겠습니까?';
	@override String get groupAlbumPhotoDeleteFailed => '삭제 실패, 나중에 다시 시도해주세요';
	@override String groupAlbumPhotoDeletedAll({required Object count}) => '이미지 ${count}장 삭제됨';
	@override String groupAlbumPhotoDeletedPartial({required Object success, required Object fail}) => '${success}장 삭제, ${fail}장 실패';
	@override String get groupAlbumPhotoDeleteTitle => '이미지 삭제';
	@override String get groupAlbumPhotoDeleteConfirm => '이 이미지를 삭제하시겠습니까?';
	@override String get groupAlbumPhotoDeleted => '이미지가 삭제되었습니다';
	@override String get groupAlbumPhotoBatchDeleteTooltip => '일괄 삭제';
	@override String get groupAlbumPhotoExitSelection => '선택 취소';
	@override String get groupAlbumPhotoOpenFailed => '이미지 링크를 열 수 없습니다';
	@override String get groupAlbumPhotoNotFound => '이미지가 없거나 삭제되었습니다';
	@override String get groupAlbumPhotoOpenExternal => '앱 내에서 열기';
	@override String get groupAlbumPhotoCoverUpdated => '앨범 표지로 설정되었습니다';
	@override String get groupAlbumPhotoCoverFailed => '표지 설정 실패, 나중에 다시 시도해주세요';
	@override String get groupAlbumPhotoNext => '다음';
	@override String get groupAlbumPhotoResolution => '해상도';
	@override String get groupAlbumPhotoUploader => '업로더';
	@override String get sectionDisplay => '표시';
	@override String get sectionTheme => '테마';
	@override String get selectLanguage => '언어 선택';
	@override String get completionSuggestions => '보완 추천';
	@override String get sectionGeneral => '일반';
	@override String get sectionPrivacySecurity => '개인정보 및 보안';
	@override String get sectionHelpAbout => '도움말 및 정보';
	@override String get msgOnlyVisibleToParties => '메시지는 발신자와 수신자만 볼 수 있습니다';
	@override String get msgNotEncrypted => '메시지가 암호화되지 않았습니다';
	@override String unreadCount({required Object count}) => '읽지 않음 ${count}개';
	@override String durationMinutes({required Object count}) => '${count}분';
	@override String durationSeconds({required Object count}) => '${count}초';
	@override String get rechargeAmountError => '0.01위안에서 10000위안 사이의 금액을 입력하세요';
	@override String get rechargeSuccess => '충전 완료';
	@override String get rechargeConfirm => '충전 확인';
	@override String get transactionHistory2 => '거래 내역';
	@override String get noTransactionHistory => '거래 내역이 없습니다';
	@override String get transactionTypeIncome => '충전';
	@override String get transactionTypeExpense => '사용';
	@override String get sectionLoginCredentials => '로그인 정보';
	@override String get channelInvitations => '채널 초대';
	@override String get acceptInvitationFailed => '초대 수락 실패';
	@override String get rejectInvitationFailed => '초대 거절 실패';
	@override String get invitationAccepted => '초대를 수락했습니다';
	@override String get invitationRejected => '초대를 거절했습니다';
	@override String get invitationStatusPending => '대기 중';
	@override String get invitationStatusAccepted => '수락됨';
	@override String get invitationStatusRejected => '거절됨';
	@override String get invitationStatusExpired => '만료됨';
	@override String get invitationStatusCancelled => '취소됨';
	@override String get invitationStatusUnknown => '알 수 없음';
	@override String get noReceivedInvitations => '받은 초대가 없습니다';
	@override String get noSentInvitations => '보낸 초대가 없습니다';
	@override String get processingDots => '처리 중...';
	@override String get purchaseFailed => '구매 실패, 나중에 다시 시도해주세요';
	@override String get purchaseSuccess => '구매 완료';
	@override String get insufficientBalanceTitle => '잔액 부족';
	@override String insufficientBalanceContent({required Object currency, required Object balance, required Object price}) => '현재 잔액 ${currency} ${balance}, 결제 필요 금액 ${currency} ${price}. 먼저 충전 후 구매하세요.';
	@override String get goRecharge => '충전하러 가기';
	@override String get noOrders => '주문이 없습니다';
	@override String get orderDetailLoadFailed => '주문 상세를 불러오지 못했습니다';
	@override String orderNoLabel({required Object no}) => '주문 번호: ${no}';
	@override String get orderStatusCancelled => '취소됨';
	@override String get orderStatusUnknown => '알 수 없음';
	@override String get fileOpenFailed => '이 파일을 열 수 없습니다';
	@override String get e2eeLocalBackup => '로컬 백업';
	@override String get e2eeLocalBackupDesc => '암호화된 백업 파일을 로컬 또는 클라우드에 내보냅니다';
	@override String get e2eeDeleteKey => '키 삭제';
	@override String get e2eeDeleteKeyDesc => '로컬에 저장된 키를 삭제합니다 (복구 불가)';
	@override String get e2eeCurrentKeyInfo => '현재 키 정보';
	@override String get e2eeE2EEEnabled => '종단간 암호화가 활성화되었습니다';
	@override String get e2eeNoKeyDetected => 'E2EE 키가 감지되지 않았습니다';
	@override String get e2eeNoKeyDesc => '먼저 키 쌍을 생성하거나 백업에서 복구해야 합니다';
	@override String get e2eeAboutTitle => '종단간 암호화 정보';
	@override String get e2eeInfoPoint1 => '• 메시지는 전송 전에 암호화되며 서버는 내용을 볼 수 없습니다';
	@override String get e2eeInfoPoint2 => '• 기기를 변경하거나 키를 삭제하면 이전 메시지를 복호화할 수 없을 수 있습니다';
	@override String get e2eeInfoPoint3 => '• 데이터 손실을 방지하려면 정기적으로 키를 백업하세요';
	@override String get e2eeExportBackup => '백업 내보내기';
	@override String get e2eeExportBackupDesc => '암호화된 백업 파일 생성';
	@override String get e2eeImportBackup => '백업 가져오기';
	@override String get e2eeImportBackupDesc => '백업 파일에서 키 복구';
	@override String get e2eeGenerateKeyConfirm => '새 E2EE 키 쌍을 생성하시겠습니까?';
	@override String get e2eeWarnOldMessagesLost => '• 이전 메시지를 복호화할 수 없습니다';
	@override String get e2eeWarnNeedNewBackup => '• 백업 파일을 다시 생성해야 합니다';
	@override String get e2eeConfirmGenerate => '생성 확인';
	@override String get aiPlaintextConfirmTitle => 'AI 어시스턴트와의 평문 채팅';
	@override String get aiPlaintextConfirmBody => '이 채팅의 메시지와 첨부파일은 종단간 암호화되지 않으며 서버가 내용을 볼 수 있습니다.';
	@override String get aiPlaintextConfirmNote => '확인 후 이 기기는 확인을 기억하며, 상대의 신원 또는 키가 변경되면 다시 묻습니다.';
	@override String get aiPlaintextConfirmOk => '확인했으며 전송';
	@override String get aiPlaintextConfirmCancel => '취소';
	@override String get e2eeDeleteKeyConfirm => '현재 키를 삭제하시겠습니까?';
	@override String get e2eeWarnCannotRestore => '• 삭제 후 복구할 수 없습니다';
	@override String get e2eeWarnAllMsgsLost => '• 모든 E2EE 메시지를 복호화할 수 없습니다';
	@override String get e2eeConfirmDelete => '삭제 확인';
	@override String get e2eeKeyGeneratedSuccess => '키가 생성되었습니다';
	@override String e2eeDeviceIdInfo({required Object id}) => '기기 ID: ${id}';
	@override String e2eeKeyIdInfo({required Object id}) => '키 ID: ${id}';
	@override String e2eeCreatedAtInfo({required Object time}) => '생성 시간: ${time}';
	@override String get e2eeImportantNote => '중요 안내';
	@override String get e2eeWarnOldMayNotDecrypt => '• 이전 메시지를 복호화할 수 없을 수 있습니다';
	@override String get e2eeSuggestBackupNow => '• 지금 백업을 내보내는 것을 권장합니다';
	@override String get e2eeGoBackup => '백업하러 가기';
	@override String get e2eeKeyGenerateFailed => '키 생성 실패, 다시 시도해주세요';
	@override String get e2eeKeyDeleted => '키가 삭제되었습니다';
	@override String get e2eeDeleteFailed => '삭제 실패, 다시 시도해주세요';
	@override String get webFeatureNotification => '데스크톱 알림';
	@override String get webFeatureNotificationDesc => '페이지를 보지 않을 때도 새 메시지 알림을 받습니다';
	@override String get webQRConfirmOnPhone => '휴대폰에서 로그인을 확인해주세요';
	@override String get webQRLoginFailed => '로그인 실패';
	@override String get webQRLoginSuccess => '로그인 완료';
	@override String webQRExpiresIn({required Object seconds}) => '${seconds}초 후 만료';
	@override String get webQRStatusFailed => '로그인 실패, 다시 시도해주세요';
	@override String get webQRStatusSuccess => '이동 중...';
	@override String get webLoginEmptyError => '계정과 비밀번호를 입력하세요';
	@override String get webQRGenerateFailed => 'QR 코드 생성 실패';
	@override String get webQRTokenInvalid => '로그인 토큰이 잘못되었습니다';
	@override String get e2eeErrNoRecipientKey => '상대의 기기 키를 가져올 수 없어 메시지가 전송되지 않았습니다';
	@override String get e2eeDecryptFailed => '메시지를 복호화할 수 없습니다';
	@override String get e2eeDecryptFailedReasons => '이 메시지를 복호화할 수 없습니다. 가능한 원인';
	@override String get e2eeDecryptReasonOtherDevice => '• 다른 기기에서 로그인함';
	@override String get e2eeDecryptReasonKeyExpired => '• 기기 키가 만료됨';
	@override String get e2eeDecryptReasonDataCorrupt => '• 앱 데이터 손상';
	@override String get e2eeDecryptChooseSolution => '해결 방법을 선택하세요';
	@override String get e2eeDecryptRecreateHint => '안내: 재생성 후 상대방이 새 키를 다시 받아야 합니다. 변경 중 아직 전달되지 않은 암호화 메시지는 자동으로 재전송되지 않을 수 있습니다. 기존 메시지 기록에는 영향이 없습니다.';
	@override String get e2eePeerKeyChanged => '상대방의 보안 번호가 변경되었습니다(앱 재설치 또는 기기 변경 때문일 수 있습니다). 보안을 중요하게 생각한다면 다른 경로로 상대방의 신원을 확인하세요.';
	@override String get e2eeDecryptActionRecreateKey => '키 다시 만들기 (권장)';
	@override String get e2eeDecryptActionRelogin => '다시 로그인';
	@override String get e2eeDecryptActionRemindLater => '나중에 알림';
	@override String get e2eeBackupExportTitle => 'E2EE 백업 내보내기';
	@override String get e2eeBackupPwdCantRecover => '• 백업 비밀번호는 복구할 수 없으니 반드시 기억해주세요!';
	@override String get e2eeBackupStoreMultipleNote => '• 백업 파일을 여러 안전한 위치(이메일, 클라우드, USB)에 보관하는 것을 권장합니다';
	@override String get e2eeBackupPwdLabel => '백업 비밀번호 *';
	@override String get e2eeBackupPwdHint => '최소 12자, 대소문자/숫자/특수문자 포함';
	@override String get e2eeBackupConfirmPwdLabel => '비밀번호 확인 *';
	@override String get e2eeBackupConfirmPwdHint => '비밀번호 다시 입력';
	@override String get e2eeBackupNoteLabel => '메모 (선택)';
	@override String get e2eeBackupNoteHint => '예: 메인 휴대폰 백업 - 2026년 1월';
	@override String get e2eeBackupPwdStrengthLabel => '비밀번호 강도';
	@override String get e2eeBackupPwdWeak => '약함 - 복잡도를 높이세요';
	@override String get e2eeBackupPwdMedium => '보통 - 길이나 복잡도를 높이세요';
	@override String get e2eeBackupPwdStrong => '강함 - 사용 가능';
	@override String get e2eeBackupPwdVeryStrong => '매우 강함 - 안전';
	@override String get e2eeBackupGenerateBtn => '백업 파일 생성';
	@override String get e2eeBackupFileGenerated => '백업 파일이 생성되었습니다!';
	@override String get e2eeBackupShareBtn => '이메일/클라우드로 공유';
	@override String get e2eeBackupShareContent => '제 Imboy E2EE 키 백업 파일입니다. 안전하게 보관하고 타인에게 노출하지 마세요.';
	@override String get e2eeBackupErrPwdMismatch => '비밀번호가 일치하지 않습니다';
	@override String get e2eeBackupErrNoKeyData => '키 데이터를 가져올 수 없습니다';
	@override String get e2eeBackupErrExportFailed => '내보내기 실패, 다시 시도해주세요';
	@override String get e2eeBackupErrShareFailed => '공유 실패, 다시 시도해주세요';
	@override String get e2eeBackupExportSuccessTitle => '백업 내보내기 완료';
	@override String get e2eeBackupExportSuccessBody => 'E2EE 키 백업이 생성되었습니다.';
	@override String get e2eeBackupImportantNoteColon => '중요 안내';
	@override String get e2eeBackupKeepSafe => '• 백업 파일과 비밀번호를 안전하게 보관하세요';
	@override String get e2eeBackupStoreMultipleLoc => '• 파일을 여러 안전한 위치에 보관하세요';
	@override String get e2eeBackupPwdCantRecoverNote => '• 비밀번호는 복구할 수 없으니 반드시 기억해주세요';
	@override String get e2eeBackupImportTitle => 'E2EE 백업 가져오기';
	@override String get e2eeBackupImportGuide => '가져오기 안내';
	@override String get e2eeBackupImportReplaceKey => '• 가져오면 현재 E2EE 키가 교체됩니다';
	@override String get e2eeBackupImportTrustedSource => '• 백업 파일이 신뢰할 수 있는 출처인지 확인하세요';
	@override String get e2eeBackupSelectFile => '백업 파일 선택';
	@override String get e2eeBackupSelectFileHint => '백업 파일(.enc)을 선택하세요';
	@override String get e2eeBackupInfoTitle => '백업 정보';
	@override String get e2eeBackupVersionLabel => '버전';
	@override String get e2eeBackupAlgorithmLabel => '알고리즘';
	@override String get e2eeBackupFileSizeLabel => '파일 크기';
	@override String e2eeBackupFileBytes({required Object bytes}) => '${bytes} 바이트';
	@override String e2eeBackupGeneratedFile({required Object name}) => '파일: ${name}';
	@override String get e2eeBackupFileValid => '✓ 파일 형식이 유효합니다';
	@override String get e2eeBackupImportPwdHint => '백업 시 설정한 비밀번호를 입력하세요';
	@override String get e2eeBackupImportBtn => '키 가져오기';
	@override String get e2eeBackupErrSelectFile => '파일 선택 실패, 다시 시도해주세요';
	@override String get e2eeBackupErrValidateFailed => '파일 검증 실패, 파일 형식을 확인해주세요';
	@override String get e2eeBackupErrImportFailed => '가져오기 실패, 비밀번호를 확인해주세요';
	@override String get e2eeBackupImportSuccessTitle => '가져오기 완료';
	@override String get e2eeBackupImportSuccessBody => 'E2EE 키가 복구되었습니다!';
	@override String get e2eeBackupImportSuccessNote => '참고: 이 백업에 포함되고 정상적으로 저장된 그룹 세션만 해당 기록을 읽는 데 사용할 수 있습니다. 1:1 키는 기기 간에 백업되지 않으므로 개인 대화 기록은 복원할 수 없습니다.';
	@override String get e2eeBackupHistoryGrantTitle => '이전 그룹 키 복원';
	@override String e2eeBackupHistoryGrantBody({required Object count}) => '이 기기에 ${count}개의 그룹 키 복원을 별도로 승인하며, 각 가입 세대와 메시지 순번 범위 안에서만 기록을 복호화합니다. 신원 키는 이미 복원되었습니다. 취소하면 이 그룹 키들은 복원하지 않습니다.';
	@override String e2eeBackupHistoryRestoreResult({required Object restored, required Object omitted}) => '이전 그룹 키: ${restored}개 승인 및 복원, ${omitted}개 제외';
	@override String get e2eeBackupErrAccountMismatch => '이 백업은 다른 계정의 것이므로 복원이 거부되었습니다';
	@override String get e2eeBackupErrStaleBackup => '이 백업은 이 기기에서 가장 최근에 복원된 것보다 오래되어(재사용 의심) 거부되었습니다';
	@override String get e2eeBackupRestorePartialTitle => '부분 완료';
	@override String e2eeBackupRestorePartialBody({required Object written, required Object total}) => 'E2EE 키가 복원되었습니다. 그룹 키 쓰기가 중단되었습니다(${written}/${total} 항목 완료). 동일한 백업을 다시 가져오면 나머지를 안전하게 이어서 완료할 수 있습니다';
	@override String get e2eeBackupSafetyNumberChangedNote => '기기 신원 키가 변경되어 연락처와의 안전번호가 변경됩니다. 다시 확인해 주세요';
	@override String get e2eeBackupCreatedAtRow => '생성 시간';
	@override String get e2eeBackupCloudUploadBtn => '클라우드에 백업';
	@override String e2eeBackupCloudUploadSuccess({required Object version}) => '클라우드에 백업했습니다 (버전 ${version})';
	@override String get e2eeBackupErrCloudUploadFailed => '클라우드 백업 실패, 다시 시도하세요';
	@override String get e2eeBackupCloudRestoreTitle => '클라우드 백업에서 복원';
	@override String e2eeBackupCloudRestoreHint({required Object version}) => '클라우드 백업 감지됨 (버전 ${version})';
	@override String get e2eeBackupCloudRestoreBtn => '클라우드에서 복원';
	@override String get e2eeBackupCloudRestoreConfirmNote => '복원하면 이 기기의 현재 E2EE 키를 덮어씁니다';
	@override String get e2eeBackupCloudPwdHint => '백업 암호를 입력하세요';
	@override String get e2eeBackupErrNoCloudBackup => '클라우드 백업이 없습니다';
	@override String get e2eeBackupErrCloudPwd => '암호가 틀렸거나 백업이 손상되었습니다';
	@override String get e2eeBackupErrCloudRestoreFailed => '클라우드 복원 실패, 다시 시도하세요';
	@override String get e2eeBackupUrlImportTitle => '또는 링크에서 가져오기';
	@override String get e2eeBackupUrlImportHint => '백업 파일 URL을 붙여넣으세요 (HTTPS만 지원); 다운로드 후 자동으로 검증합니다';
	@override String get e2eeBackupUrlFieldLabel => '백업 파일 URL';
	@override String get e2eeBackupUrlFieldHint => 'https://...';
	@override String get e2eeBackupUrlImportBtn => '다운로드 및 검증';
	@override String get e2eeBackupUrlDownloading => '다운로드 중…';
	@override String get e2eeBackupErrUrlInvalid => '잘못된 URL, HTTPS만 지원';
	@override String get e2eeBackupErrUrlDownload => '다운로드 실패, URL과 네트워크를 확인하세요';
	@override String get e2eeBackupErrUrlTimeout => '다운로드 시간 초과, 다시 시도하세요';
	@override String get e2eeBackupErrUrlTls => '보안 연결 실패, 서버 인증서를 검증할 수 없습니다';
	@override String get e2eeBackupErrUrlHttp => '서버에서 오류를 반환했습니다';
	@override String get e2eeBackupErrUrlEmpty => '서버에서 빈 콘텐츠를 반환했습니다';
	@override String get e2eeBackupErrUrlTooLarge => '파일이 너무 큽니다 (10MB 제한 초과)';
	@override String get passwordEncryptFailed => '비밀번호 암호화 실패';
	@override String get initConfigTimeout => '설정 불러오기 시간 초과: 네트워크 연결 또는 서버 상태를 확인해주세요';
	@override String initConfigNetworkError({required Object code}) => '네트워크 또는 서버 오류 (HTTP ${code})';
	@override String get initConfigProtocolError => '서버 응답 프로토콜 오류';
	@override String get initConfigFetchFailed => '설정 불러오기 실패, 네트워크 연결을 확인해주세요';
	@override String get saveFailedRetry => '저장 실패, 다시 시도해주세요';
	@override String get downloadFileNotFound => '다운로드 파일이 없습니다. 다시 시도해주세요';
	@override String downloadHashRetrying({required Object retry, required Object max}) => '파일 검증 실패, 다시 다운로드하는 중 (${retry}/${max})';
	@override String get downloadHashFailed => '파일 검증이 여러 번 실패했습니다. 네트워크를 확인하고 다시 시도해주세요';
	@override String get buttonBackHome => '홈으로';
	@override String get featureNotEnabled => '이 기능은 활성화되어 있지 않습니다';
	@override String featureDisabledName({required Object name}) => '${name} 기능이 활성화되어 있지 않아 일시적으로 접근할 수 없습니다';
	@override String get imageLoadFailed => '불러오기 실패';
	@override String loadFailedWithError({required Object error}) => '불러오기 실패: ${error}';
	@override String get webAudioNotSupported => 'Web에서는 음성 메시지 재생을 지원하지 않습니다';
	@override String e2eeKeyRecreationFailed({required Object error}) => '키 생성 실패: ${error}';
	@override String get redPacket => '복주머니';
	@override String get transfer => '송금';
	@override String get withdraw => '출금';
	@override String get redPacketSend => '복주머니 보내기';
	@override String get redPacketDetail => '복주머니 상세';
	@override String get transferSend => '송금하기';
	@override String get greetingDefault => '새해 복 많이 받으세요';
	@override String transferAmountYuan({required Object amount}) => '송금액: ${amount}위안';
	@override String get insufficientBalance => '잔액 부족';
	@override String get withdrawSuccess => '출금 완료';
	@override String get withdrawConfirm => '출금 확인';
	@override String get withdrawFeeNotice => '수수료와 입금 시간은 실제 정산에 따릅니다';
	@override String get withdrawAmountError => '0.01위안 이상의 금액을 입력해주세요';
	@override String get withdrawAccountEmpty => '출금 계좌를 입력해주세요';
	@override String get withdrawMethod => '출금 방식';
	@override String get withdrawAmountLabel => '출금 금액';
	@override String get withdrawAlipay => 'Alipay';
	@override String get withdrawWechat => 'WeChat';
	@override String walletBalanceLabel({required Object balance}) => '지갑 잔액 ￥${balance}';
	@override String get withdrawAccountHintAlipay => '출금 계좌(이메일 또는 휴대폰 번호)';
	@override String get withdrawAccountHintWechat => '출금 계좌(WeChat ID)';
	@override String get withdrawAlipayFormatError => '올바른 Alipay 이메일 또는 휴대폰 번호를 입력하세요';
	@override String get withdrawWechatFormatError => '올바른 WeChat ID(6-20자, 영문자로 시작)를 입력하세요';
	@override String withdrawConfirmAmount({required Object amount}) => '출금 금액: ￥${amount}';
	@override String withdrawConfirmMethod({required Object method}) => '출금 방법: ${method}';
	@override String withdrawConfirmAccount({required Object account}) => '출금 계좌: ${account}';
	@override String get showPassword => '비밀번호 표시';
	@override String get hidePassword => '비밀번호 숨기기';
	@override String get turnOnFlashlight => '손전등 켜기';
	@override String get turnOffFlashlight => '손전등 끄기';
	@override String get pauseScan => '스캔 일시 중지';
	@override String get resumeScan => '스캔 재개';
	@override String get enterFullscreen => '전체 화면으로 전환';
	@override String get exitFullscreen => '전체 화면 종료';
	@override String get developer => '개발자';
	@override String get fontSizeOptionSmall => '작게';
	@override String get fontSizeOptionNormal => '표준';
	@override String get fontSizeOptionMedium => '보통';
	@override String get fontSizeOptionLarge => '크게';
	@override String get fontSizeOptionExtraLarge => '아주 크게';
	@override String get fontSizeOptionHuge => '최대';
	@override String get searchFailedRetry => '검색에 실패했습니다. 다시 시도해 주세요';
	@override String get searchDisabledTitle => '메시지 검색을 사용할 수 없음';
	@override String get searchDisabledByEncryption => '종단간 암호화가 켜져 있어 서버가 메시지를 읽을 수 없으므로 전체 검색을 제공하지 않습니다';
	@override String get collectedVideoFormatIncorrectCannotFindVideoUri => '지원하지 않는 동영상 형식이라 동영상 주소를 찾을 수 없습니다';
	@override String get amountMustPositive => '금액은 0보다 커야 합니다';
	@override String get answer => '받기';
	@override String get collapse => '접기';
	@override String get complianceKeyChangedActionConfirm => '교체 확인';
	@override String get complianceKeyChangedActionKeep => '나중에 확인';
	@override String get complianceKeyChangedBody => '서버가 내려준 컴플라이언스 감사 공개 키가 로컬 고정값과 일치하지 않습니다. 관리자가 의도한 키 교체라면 "교체 확인"을 누르고, 그렇지 않다면 암호화 메시지 전송을 중단한 후 관리자에게 확인해 주세요.';
	@override String get complianceKeyChangedTitle => '컴플라이언스 감사 키가 변경되었습니다';
	@override String get declineCall => '거절';
	@override String get e2eeErrPeerNotOnboarded => '상대방이 어떤 기기에서도 로그인한 적이 없어 암호화 전송이 일시적으로 불가합니다. 상대방이 로그인한 후 다시 시도해 주세요';
	@override String e2eeRecoveryKeyCopiedAutoClear({required Object seconds}) => '복구 키가 복사되었습니다. ${seconds}초 후 클립보드에서 자동으로 지워지니 빨리 저장해 주세요';
	@override String get e2eeErrAttachmentSeal => '암호화 첨부 파일 봉인에 실패하여 파일이 업로드되지 않았습니다. 잠시 후 다시 시도해 주세요';
	@override String get e2eeErrForwardPlaintextTarget => '대화 상대가 종단 간 암호화되어 있지 않아 암호화 첨부 파일을 전달할 수 없습니다';
	@override String get e2eeErrForwardUndecryptable => '원본 암호화 첨부 파일을 이 기기에서 복호화할 수 없어 전달에 실패했습니다';
	@override String get e2eeRetryFailedMessages => '복호화에 실패한 메시지 다시 시도';
	@override String e2eeRetryFailedDone({required Object count}) => '복호화에 실패한 메시지 ${count}건을 다시 시도했습니다';
	@override String get e2eeRetryFailedNone => '재시도할 메시지가 없습니다';
	@override String get e2eeModeStandard => '표준 모드';
	@override String get e2eeModeCompliance => '컴플라이언스 암호화';
	@override String get e2eeModeStrict => '종단 간 암호화';
	@override String get e2eeRecoveryKeySaveNote => '이 복구 키를 즉시 저장하세요(스크린샷 또는 비밀번호 관리자에 보관). 암호를 잊었을 때 백업을 복호화할 수 있는 유일한 수단이며, 잃어버리면 백업을 영구히 복구할 수 없습니다.';
	@override String get e2eeRecoveryKeyTitle => '복구 키';
	@override String get e2eeUseRecoveryKey => '복구 키 생성(암호 분실 시 대비용)';
	@override String get enterAmount => '금액을 입력해 주세요';
	@override String get expandFull => '펼치기';
	@override String f2fEnteringGroup({required Object count}) => '${count}명이 그룹 채팅에 참여했습니다';
	@override String get f2fSecretCode => '암호';
	@override String get hoursAgo => '시간 전';
	@override String get initConfigDecryptFailed => '설정 복호화 실패: 앱과 서버의 보안 키가 일치하지 않습니다. 앱을 업데이트하거나 관리자에게 문의해 주세요';
	@override String get justNow => '방금';
	@override String get me => '나';
	@override String get minimize => '최소화';
	@override String get minutesAgo => '분 전';
	@override String get momentsHasFailedUploads => '업로드에 실패한 미디어가 있습니다. 다시 시도하거나 제거한 후 게시해 주세요';
	@override String get noHistory => '기록이 없습니다';
	@override String get noNewRegisteredUsersTitle => '새로 가입한 사용자가 없습니다';
	@override String get payReceiveSuccess => '받기 완료!';
	@override String get purchaseConfirming => '결제 확인 중입니다. 주문 상태는 잠시 후 확인해 주세요';
	@override String get reconnecting => '네트워크 상태가 좋지 않아 다시 연결 중…';
	@override String get redPacketAmountTooSmall => '총 금액은 개수 × 0.01위안 이상이어야 합니다';
	@override String get redPacketBrand => 'IMBoy 복주머니';
	@override String get redPacketCount => '복주머니 개수';
	@override String get redPacketCountEmpty => '복주머니 개수를 입력해 주세요';
	@override String get redPacketCountMin => '복주머니 개수는 1개 이상이어야 합니다';
	@override String get redPacketCountUnit => '개';
	@override String get redPacketCurrentLucky => '현재: 랜덤 복주머니';
	@override String get redPacketCurrentNormal => '현재: 일반 복주머니';
	@override String get redPacketDialogSubtitle => '좋은 일이 가득하길, 복 많이 받으세요';
	@override String get redPacketDialogTitle => '복주머니가 도착했습니다';
	@override String get redPacketFetchError => '복주머니 상세 조회 오류';
	@override String get redPacketFetchFailed => '복주머니 상세를 불러오지 못했습니다';
	@override String get redPacketGreetingLabel => '메시지 / 축하 문구';
	@override String get redPacketNotFound => '복주머니가 없거나 삭제되었습니다';
	@override String redPacketReceiverLabel({required Object uid}) => '사용자: ${uid}';
	@override String get redPacketSingleAmount => '개별 금액';
	@override String get redPacketStuffLucky => '금액을 넣어 복주머니 보내기';
	@override String get redPacketStuffNormal => '지갑에 넣어 보내기';
	@override String get redPacketSwitchToLucky => '랜덤 복주머니로 변경';
	@override String get redPacketSwitchToNormal => '일반 복주머니로 변경';
	@override String get redPacketTotalAmount => '총 금액';
	@override String get redPacketView => '복주머니 보기';
	@override String get switchCamera => '카메라 전환';
	@override String timeDaysShort({required Object count}) => '${count}일';
	@override String timeHoursShort({required Object count}) => '${count}시간';
	@override String timeMinutesShort({required Object count}) => '${count}분';
	@override String get timeNowShort => '지금';
	@override String get transferAccepted => '받기 완료';
	@override String get transferAmountLabel => '송금 금액';
	@override String get transferConfirm => '송금 확인';
	@override String get transferDefaultRemark => '친구에게 송금';
	@override String get transferMinAmountError => '송금 최소 금액은 0.01위안입니다';
	@override String get transferPending => '상대방 확인 대기 중';
	@override String get transferReceiving => '받는 중...';
	@override String get transferRefunded => '반환됨';
	@override String get transferRemarkLabel => '송금 메모';
	@override String get transferTapToReceive => '탭하여 받기';
	@override String uploadPartialFailed({required Object count}) => '${count}개 항목 업로드 실패';
	@override String get voiceSttConverting => '인식 중...';
	@override String get voiceSttNotConfigured => '텍스트 변환 기능이 아직 설정되지 않았습니다';
	@override String get voiceSttPreviewTitle => '음성 텍스트 변환 미리보기';
	@override String get retry => '다시 시도';
	@override String get retrying => '다시 시도 중…';
	@override String get denylistResultUnknown => '작업 결과를 알 수 없습니다. 다시 시도하기 전에 차단 목록을 확인하세요.';
	@override String get denylistLocalNotSynced => '서버에서 처리했지만 로컬 상태가 동기화되지 않았습니다.';
	@override String get friendConfirmResultUnknown => '친구 승인 결과를 알 수 없습니다. 먼저 친구 관계를 확인하세요.';
	@override String get legacyUploadRecoveryTitle => '첨부파일 복구';
	@override String get legacyUploadRecoveryBody => '기존 업로드 기록은 유지됩니다. 대화 기록을 확인하고 원래 메시지가 전송되지 않았다면 파일을 선택해 새 메시지로 보내세요.';
	@override String get legacyUploadSelectOriginal => '파일을 선택해 새 메시지 보내기';
	@override String get legacyUploadOutboxCheck => '메시지가 이미 전송 대기 중일 수 있습니다. 다시 보내기 전에 대화 기록을 확인하세요.';
	@override String get legacyUploadRecoveryMismatch => '선택한 파일이 일치하지 않거나 복구할 수 없습니다.';
	@override String get legacyUploadRecoveryContinues => '첨부파일을 복구했습니다. 원래 메시지 처리를 계속합니다.';
	@override String get legacyUploadReturnToOriginalPage => '업로드가 완료되지 않았습니다. 원래 화면에서 파일을 다시 선택하고 제출하세요。';
	@override String get f2fLocationRequired => '위치 권한과 서비스를 켠 후 주변 친구와 다시 시도하세요.';
	@override String get f2fMemberHint => '친구의 프로필 사진을 눌러 프로필을 보고 친구로 추가하세요.';
	@override String get pleaseSelectLocation => '위치를 선택하세요';
	@override String get myLocation => '내 위치';
	@override String get searchConversations => '대화';
	@override String get webpageLoadProblem => '페이지 콘텐츠를 불러오는 중 문제가 발생했습니다. 다시 시도하세요.';
	@override String get webReadOnlySettingsHint => '웹에서는 읽기 전용입니다. 앱에서 변경하세요.';
	@override String get legacyUploadCheckLocal => '로컬 전송 상태 확인';
	@override String get textTooLarge => '텍스트가 64 KiB를 초과합니다. 수정한 후 다시 시도하세요.';
	@override String get e2eeBackupDeviceKeySyncPending => '알림: 기기 신원 동기화가 아직 완료되지 않아 이 기기에서 새 메시지를 일시적으로 복호화하지 못할 수 있습니다. 다시 로그인하면 자동으로 동기화가 완료됩니다';
	@override String get e2eeBackupSetupBlockedToast => '먼저 키 백업 설정을 완료해 주세요';
	@override String get e2eeBackupSetupBody => '복구 암호를 설정하고 클라우드 백업을 업로드해야 기기 변경이나 재설치 후 암호화된 채팅 기록을 복원할 수 있습니다. 백업이 없으면 과거 메시지를 새 기기에서 복호화할 수 없습니다.';
	@override String get e2eeBackupSetupBusyHint => '이 기기에서 암호화해 클라우드로 업로드하는 중입니다. 잠시만 기다려 주세요. 네트워크가 불안정하면 아래 「나중에」를 눌러 건너뛸 수 있습니다';
	@override String get e2eeBackupSetupLater => '나중에 하기(다음 실행 때 다시 알림)';
	@override String get e2eeBackupSetupLaterConfirmBody => '지금 설정하지 않으면 기기 변경이나 재설치 후 이 암호화 채팅 기록을 복호화하거나 찾을 수 없습니다. 다음 실행 때 다시 알림을 드립니다.';
	@override String get e2eeBackupSetupLaterConfirmLeave => '나중에 설정';
	@override String get e2eeBackupSetupLaterConfirmStay => '계속 설정';
	@override String get e2eeBackupSetupLaterConfirmTitle => '백업 설정을 건너뛸까요?';
	@override String get e2eeBackupSetupPostponedToast => '나중으로 미뤘습니다. 다음 실행 때 다시 알립니다';
	@override String get e2eeBackupSetupPwdHint => '복구 암호를 직접 정하거나 아래를 눌러 무작위 복구 키를 생성하세요';
	@override String get e2eeBackupSetupPwdTooShort => '암호는 최소 8자 이상이어야 합니다';
	@override String get e2eeBackupSetupSavedNote => '복구 암호가 이 기기의 보안 저장소에 저장되었습니다. 이후 키가 변경되면 자동으로 재사용되어 백업을 다시 업로드하므로 다시 입력할 필요가 없습니다.';
	@override String get e2eeBackupSetupSubmit => '완료하고 클라우드 백업 업로드';
	@override String get e2eeBackupSetupTimeoutToast => '업로드 시간이 초과되었습니다. 네트워크를 확인하고 재시도하거나 나중에 설정해 주세요';
	@override String get e2eeBackupSetupTitle => '암호화 기록 보호';
	@override String get e2eeBackupSetupUploading => '업로드 중…';
	@override String get e2eeBackupSetupWeakHint => '암호가 짧습니다. 12자 이상을 권장합니다. 또는 아래 「복구 키 생성」으로 무작위 키를 사용하세요';
	@override String get attachmentRecoveryUnavailable => '원본 첨부 파일을 복구할 수 없습니다. 작업은 유지됩니다.';
	@override String get attachmentRecoveryContinue => '선택한 첨부 파일 복구';
	@override String get attachmentRecoveryCheckSubmission => '원래 화면에서 전송 결과를 확인하세요.';
	@override String get attachmentRecoveryReselect => '원래 화면에서 파일을 다시 선택하세요.';
}

// Path: complaint
class _Translations$complaint$ko_KR extends Translations$complaint$zh_CN {
	_Translations$complaint$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get complaint => '신고';
	@override String get e2eeConsentTitle => '암호화 메시지 증거 제출';
	@override String get e2eeConsentBody => '이 메시지는 종단 간 암호화되어 있어 서버가 내용을 볼 수 없습니다. 발췌를 제출하면 선택한 평문이 검토자에게 공개됩니다. 동의하시겠습니까?';
	@override String get e2eeConsentSubmit => '동의하고 증거 제출';
	@override String get e2eeConsentDecline => '콘텐츠 없이 신고만';
}

// Path: complaintReason
class _Translations$complaintReason$ko_KR extends Translations$complaintReason$zh_CN {
	_Translations$complaintReason$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get spam => '스팸';
	@override String get harassment => '괴롭힘';
	@override String get inappropriate => '부적절한 내용';
	@override String get other => '기타';
}

// Path: contact
class _Translations$contact$ko_KR extends Translations$contact$zh_CN {
	_Translations$contact$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get blocked => '차단됨';
	@override String get applyChanges => '변경사항을 적용하려면 앱을 재시작하세요';
	@override String get inputNewTag => '새 태그 입력...';
	@override String get denylist => '차단 목록';
	@override String get denylistEmpty => '차단 목록이 비어있습니다';
	@override String get favoriteGroupTagsEtc => '즐겨찾기 이름, 그룹 이름, 태그 등';
	@override String get newFriend => '새 친구';
	@override String get recommendToFriend => '친구에게 추천';
	@override String get remark => '메모';
	@override String get remarksTags => '메모 및 태그';
	@override String get selectAGroup => '그룹 선택';
	@override String get selectFriends => '친구 선택';
	@override String get tags => '태그';
	@override String get suggestedTags => '제안된 태그';
	@override String get pleaseEnterRemark => '메모를 입력해 주세요';
	@override String get enterRemark => '메모 이름을 입력해 주세요';
	@override String get pleaseEnterTags => '태그를 입력하세요';
	@override String get momentsVisibilityFriends => '친구만';
	@override String tagLengthExceeded({required Object param}) => '태그 길이는 ${param}자를 초과할 수 없습니다';
	@override String maxTagsExceeded({required Object param}) => '최대 ${param}개의 태그를 추가할 수 있습니다';
	@override String selectedTags({required Object param, required Object max}) => '선택된 태그 (${param}/${max})';
	@override String get friendRequestSent => '전송됨';
	@override String get channelMaxTagsCount => '태그는 최대 8개까지 추가할 수 있습니다';
	@override String get tagInputHint => '태그 입력...';
}

// Path: customerService
class _Translations$customerService$ko_KR extends Translations$customerService$zh_CN {
	_Translations$customerService$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get actionDraftWarning => '미전송 초안이 있습니다. 이 작업을 확인해도 초안이 전송되지 않습니다.';
	@override String get actionSendingWarning => '메시지 전송 중입니다. 완료를 기다리고 확인한 후 진행해 주세요.';
	@override String get actionUnconfirmedWarning => '미확인 메시지가 남아 있습니다. 먼저 결과를 확인해 주세요. 현재는 세션 작업을 제출할 수 없습니다.';
	@override String get actionUploadingWarning => '첨부 파일 업로드 중입니다. 완료를 기다리고 확인한 후 진행해 주세요.';
	@override String get activeEmptyHint => '대기 목록에서 배정받으면 세션이 여기에 표시됩니다';
	@override String get activeEmptyTitle => '처리 중인 세션 없음';
	@override String get attachAction => '첨부';
	@override String get attachBinaryNoPreview => '바이너리 콘텐츠는 미리보기를 지원하지 않습니다';
	@override String get attachCancel => '이후 업로드 단계 중지';
	@override String get attachCancelled => '첨부 파일이 업로드 시작 전에 취소되었습니다';
	@override String get attachConfirming => '업로드된 파일 확인 중';
	@override String get attachPreparing => '첨부 파일 준비 중';
	@override String get attachPresigning => '업로드 권한 요청 중';
	@override String get attachPreviewTitle => '첨부 파일 미리보기(기업 보안 채널)';
	@override String get attachPreviewTruncated => '일부 텍스트만 표시됩니다. 저장한 파일에는 전체 내용이 포함됩니다.';
	@override String get attachRetry => '첨부 파일 업로드 재시도';
	@override String get attachSave => '파일 저장';
	@override String get attachSaveFailed => '저장에 실패했습니다. 재시도할 수 있습니다.';
	@override String get attachSaved => '파일이 저장되었습니다';
	@override String attachStatusUnavailable({required Object size}) => '일시적으로 사용 불가 · ${size}';
	@override String get attachTooLarge => '첨부 파일은 비어 있지 않아야 하며 25 MiB 이하여야 합니다.';
	@override String get attachUnknown => '업로드 결과가 완전히 확인되지 않았습니다. 자동 재시도나 메시지 전송을 하지 않았습니다.';
	@override String get attachUnnamedFile => '첨부 파일';
	@override String get attachUnsupportedType => '지원하지 않는 파일 형식입니다. 다른 파일을 선택해 주세요';
	@override String get attachUploadFailed => '첨부 파일 업로드에 실패했습니다. 재시도해 주세요';
	@override String get attachUploadStopped => '업로드가 완료되지 않아 이후 단계를 중지했습니다. 권한과 세션 상태를 확인한 후 파일을 다시 선택해 주세요.';
	@override String get attachUploaded => '첨부 파일이 업로드되었습니다';
	@override String get attachUploadedNotSent => '첨부 파일은 업로드되었으나 메시지 전송 결과가 미확인입니다. 전송 결과를 확인해 주세요. 다시 업로드하지 마세요.';
	@override String attachUploading({required Object sent, required Object total}) => '바이트 업로드 중: ${sent} / ${total}';
	@override String get channelUnavailable => '메시지 채널을 일시적으로 사용할 수 없습니다. 서버의 세션 바인딩을 기다리는 중';
	@override String get claimAction => '배정받기';
	@override String get claimConflict => '이 세션은 다른 상담원이 배정받았거나 상태가 변경되었습니다. 최신 대기열로 갱신했습니다';
	@override String get claimFailed => '배정에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get claimForbidden => '상담원이 중지되어 배정받을 수 없습니다';
	@override String get claimOffboardingRequired => '퇴사 인수인계 중이라 일시적으로 배정받을 수 없습니다';
	@override String get claimSuccess => '배정받았습니다';
	@override String get closeAction => '세션 종료';
	@override String get closeBody => '종료 후 고객에게 평가가 안내되고 세션은 읽기 전용이 됩니다.';
	@override String get closeConflict => '세션 상태가 변경되었습니다. 새로고침하여 확인한 후 다시 진행해 주세요.';
	@override String get closeFailed => '종료에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get closeReasonLabel => '종료 사유(선택)';
	@override String closeReasonTooLong({required Object max}) => '종료 사유는 ${max}자를 초과할 수 없습니다';
	@override String get closeSuccess => '세션이 종료되었습니다';
	@override String get closeTitle => '세션 종료 확인';
	@override String get closedEmptyHint => '종료된 세션은 여기에 보관 표시됩니다';
	@override String get closedEmptyTitle => '종료된 세션 없음';
	@override String get closedReadonly => '세션이 종료되었습니다. 내용은 보기만 가능합니다';
	@override String get countUnavailable => '--';
	@override String get entrySubtitle => '대기 중인 고객 세션을 배정받아 처리합니다';
	@override String get entryTitle => '고객지원 워크스페이스';
	@override String get inputHint => '답장 내용 입력…';
	@override String get loadFailedTitle => '불러오기 실패';
	@override String get loadMoreFailed => '더 불러오지 못했습니다. 위로 밀어 재시도하세요';
	@override String get loadingMore => '더 불러오는 중…';
	@override String get newMessagesJump => '새 메시지 있음 · 최신 보기';
	@override String get noMore => '더 이상 없습니다';
	@override String get noSeatHint => '활성화된 고객지원 상담원 석이 없습니다. 기업 관리자에게 개설을 요청해 주세요';
	@override String get noSeatTitle => '사용 가능한 상담원 석 없음';
	@override String get offboardingRequired => '퇴사 인수인계 중이라 세션 처리 권한이 이관되었으며 이 세션은 읽기 전용입니다';
	@override String get offlineHint => '네트워크를 사용할 수 없습니다. 네트워크를 확인하고 재시도해 주세요';
	@override String get orgSelectorLabel => '기업';
	@override String get presenceAwayAction => '자리비움으로 설정';
	@override String presenceCapacityLabel({required Object active, required Object max}) => '${active}/${max} 세션';
	@override String get presenceMenuLabel => '상담원 상태';
	@override String get presenceResumeAction => '자동으로 복귀';
	@override String get presenceStatusAway => '자리비움';
	@override String get presenceStatusBusy => '바쁨';
	@override String get presenceStatusOffline => '오프라인';
	@override String get presenceStatusOnline => '온라인';
	@override String get presenceUnavailable => '상태를 사용할 수 없음';
	@override String get queuedEmptyHint => '당겨서 새로고침하면 새 세션이 여기에 나타납니다';
	@override String get queuedEmptyTitle => '대기 중인 세션 없음';
	@override String get ratedReadonly => '세션이 평가되어 종료되었습니다. 내용은 보기만 가능합니다';
	@override String get ratedTitle => '고객이 평가를 완료했습니다';
	@override String ratingScoreLabel({required Object score}) => '고객 평가: 별 ${score}개';
	@override String ratingTimeLabel({required Object time}) => '평가 시각: ${time}';
	@override String get ratingUnknownTitle => '평가 상태 알 수 없음';
	@override String get readOnlySuspended => '상담원이 중지(suspend)되어 메시지 채널이 읽기 전용으로 전환되었고 백그라운드 수신/발신이 중지되었습니다';
	@override String get seatAtCapacity => '석 동시 한도가 찼습니다(처리 중 세션이 한도). 처리 중인 세션을 종료하거나 관리자에게 용량 조정을 요청해 주세요';
	@override String get seatDisabledNotice => '석이 비활성화되었습니다';
	@override String get seatLabel => '상담원';
	@override String get seatSuspendedNotice => '상담원이 중지되어 대기열은 보기만 가능합니다';
	@override String get sendConflict => '세션 상태가 변경되었습니다. 최신 상태로 갱신했습니다';
	@override String get sendFailed => '전송에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get sessionTitle => '고객지원 세션';
	@override String get sourceLabel => '출처';
	@override String get sourceWidget => '웹';
	@override String get tabActive => '처리 중';
	@override String get tabClosed => '종료됨';
	@override String get tabQueued => '대기';
	@override String get targetAvailable => '전환 가능';
	@override String get targetBusy => '바쁨';
	@override String get title => '고객지원 워크스페이스';
	@override String get transferAction => '전환';
	@override String transferConfirmBody({required Object name}) => '현재 세션을 ${name}에게 넘길까요? 전환 후 이 세션을 더 이상 담당하지 않습니다.';
	@override String get transferConfirmTitle => '전환 확인';
	@override String get transferConflict => '세션 상태가 변경되었습니다. 새로고침하여 확인한 후 다시 진행해 주세요.';
	@override String get transferEmpty => '전환할 수 있는 같은 기업 상담원이 없습니다';
	@override String get transferFailed => '전환에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get transferSuccess => '전환되었습니다';
	@override String get transferTitle => '같은 기업 상담원에게 전환';
	@override String get transferredAway => '세션이 다른 상담원에게 넘겨졌습니다. 이 세션은 읽기 전용입니다';
	@override String unreadBadgeLabel({required Object n}) => '읽지 않음 ${n}건';
	@override String get visitorLabel => '고객';
	@override String waitingDaysHours({required Object d, required Object h}) => '${d}일 ${h}시간';
	@override String waitingHoursMinutes({required Object h, required Object m}) => '${h}시간 ${m}분';
	@override String get waitingJustNow => '방금';
	@override String waitingMinutes({required Object n}) => '${n}분';
	@override String get waitingRatingTitle => '세션이 종료되었습니다. 고객 평가를 기다리는 중';
	@override late final _Translations$customerService$governance$ko_KR governance = _Translations$customerService$governance$ko_KR._(_root);
}

// Path: discovery
class _Translations$discovery$ko_KR extends Translations$discovery$zh_CN {
	_Translations$discovery$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get findNearbyPeople => '주변 사람 찾기';
	@override String get moment => '모멘트';
	@override String get nearbyPeopleExplain => '주변 사용자가 귀하의 프로필을 보고 메시지를 보낼 수 있습니다. 이는 새 친구를 찾는 데 도움이 될 수 있지만 과도한 주의를 끌 수도 있습니다. 언제든지 프로필 공유를 중단할 수 있습니다.\n전화번호는 숨겨집니다.';
	@override String get peopleNearby => '주변 사람';
	@override String get scanResult => '스캔 결과';
	@override String get myChannels => '내 채널';
	@override String get otherUsersCanFindMe => '다른 사용자가 검색을 통해 찾을 수 있습니다';
	@override String get momentsDenyUidsLabel => '제외할 UID 목록 (쉼표로 구분)';
	@override String get moments => '모멘트';
	@override String get momentsWriteComment => '댓글을 입력하세요...';
	@override String get momentsVisibility => '공개 범위';
	@override String get momentsVisibilityPublic => '공개';
	@override String get momentsVisibilityPartial => '일부만';
	@override String get momentsVisibilityExclude => '특정 친구 제외';
	@override String get momentsDraftRestored => '마지막 저장된 임시글이 복원되었습니다';
	@override String get momentsFeedStale => '네트워크 오류로 캐시된 내용을 표시합니다';
	@override String get momentActionLike => '좋아요';
	@override String get momentActionCancelLike => '좋아요 취소';
	@override String get momentActionComment => '댓글';
	@override String get momentActionDelete => '삭제';
	@override String get momentActionReport => '신고';
	@override String get momentActionCancel => '취소';
	@override String momentLikedBy({required Object names}) => '${names}님이 좋아합니다';
	@override String momentAndOthersLiked({required Object names, required Object count}) => '${names} 외 ${count}명이 좋아합니다';
	@override String get momentContentPlaceholder => '지금 이 순간의 생각...';
	@override String get momentShowFull => '전체 보기';
	@override String get momentCollapse => '접기';
	@override String get momentsDraftKeepTitle => '초안을 보관하시겠습니까?';
	@override String get momentsDraftKeepMessage => '보관하면 다음에 이어서 편집할 수 있습니다';
	@override String get momentsDraftDiscard => '버리기';
	@override String get momentsDraftKeep => '보관';
	@override String get openChannel => '채널 열기';
	@override String get paidChannelLocked => '유료 채널 콘텐츠가 잠겨 있습니다';
	@override String get webQRScanned => '스캔 완료';
	@override String get momentActionMore => '더 보기';
	@override String momentAtCount({required Object count}) => '${count}명';
	@override String momentAtReminded({required Object name}) => '${name}님에게 알림을 보냈습니다';
	@override String momentAtRemindedMore({required Object name, required Object count}) => '${name}님 외 ${count}명에게 알림을 보냈습니다';
	@override String get momentAtWho => '알림 받을 사람';
	@override String momentLikesCountOnly({required Object count}) => '${count}명이 좋아합니다';
	@override String get momentLocation => '위치';
	@override String get momentLocationNone => '위치 표시 안 함';
}

// Path: enterpriseAnnouncements
class _Translations$enterpriseAnnouncements$ko_KR extends Translations$enterpriseAnnouncements$zh_CN {
	_Translations$enterpriseAnnouncements$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '기업 공지';
	@override String get nextPage => '다음 페이지';
}

// Path: enterpriseApp
class _Translations$enterpriseApp$ko_KR extends Translations$enterpriseApp$zh_CN {
	_Translations$enterpriseApp$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '엔터프라이즈 앱';
	@override String get badgeAppDelegated => '앱 대행 발송';
	@override String get badgeHumanDelegated => '사람이 앱 경유';
	@override String get badgeSystemSent => '시스템 알림';
	@override String get originTitle => '메시지 출처';
	@override String get originSenderApplication => '앱 대행 발송(Application)';
	@override String get originSenderHuman => '사람 대행 발송(Human sender)';
	@override String get originSenderSystem => '시스템 발송(System)';
	@override String originApplicationId({required Object id}) => '출처 앱 ${id}';
	@override String originSystemId({required Object id}) => '발신 시스템 ${id}';
	@override String get originHosted => '기업 호스팅(개인 대화 아님)';
	@override String get originLabelSender => '발신 출처';
	@override String get originLabelEncryption => '암호화';
	@override String get originNonE2ee => '종단간 암호화 아님';
	@override String get originE2ee => '종단간 암호화(사람 직접 발송)';
	@override String get originMismatchTitle => '출처 정보 불일치';
	@override String get originMismatchHint => '이 메시지에는 기업 앱 출처와 종단간 암호화 페이로드가 함께 있습니다. 암호화되지 않은 기업 호스팅 메시지로 표시하며, 사람이 직접 보낸 암호화 메시지로 취급하지 않습니다.';
	@override String get originUnrecognized => '출처 표식을 인식할 수 없어 암호화 없음으로 표시합니다';
	@override String get actionDetails => '상세';
	@override String get cardLinkBadge => '링크 카드';
	@override String get cardLinkOpen => '링크 열기';
	@override String get cardActionBadge => '업무 작업 카드';
	@override String get cardActionOpen => '작업 실행';
	@override String get cardActionUnavailable => '실행 가능한 작업이 아직 없습니다';
	@override String get cardPayloadInvalid => '카드 내용을 표시할 수 없습니다';
	@override String get groupTitle => '기업 그룹';
	@override String get groupArchivedBadge => '보관됨';
	@override String get groupActionArchive => '보관';
	@override String get groupArchiveTitle => '기업 그룹 보관';
	@override String get groupArchiveHint => '보관은 단방향입니다. 보관 후에는 모든 기업 API에서 보이지 않으며 되돌릴 수 없습니다.';
	@override String get groupActionRename => '그룹 이름 변경';
	@override String get groupRenameHint => '새 그룹 이름';
	@override String get groupMembersTitle => '멤버와 역할';
	@override String get groupRoleMember => '멤버';
	@override String get groupRoleGuest => '게스트';
	@override String get groupRoleAdmin => '관리자';
	@override String get groupRoleOwner => '소유자';
	@override String get groupRoleViceOwner => '부소유자';
	@override String get groupRoleOwnerLocked => '소유자 역할은 변경할 수 없으며 앱으로도 지정할 수 없습니다';
	@override String get groupOverLimit => '멤버 수가 페이지 상한을 초과하여 로딩을 중단했습니다';
	@override String get groupEmpty => '기업 그룹이 없습니다';
	@override String get directoryTitle => '멤버 검색';
	@override String get directoryHint => '이름 또는 사번으로 검색';
	@override String get directoryEmpty => '일치하는 멤버가 없습니다';
	@override String get directoryBounded => '제한 디렉터리: 페이지 단위만 제공, 전체 내보내기 없음';
	@override String get directoryLoadMore => '더 불러오기';
	@override String get directoryEnd => '목록 끝';
	@override String get retentionTitle => '첨부 파일 보존';
	@override String retentionUntil({required Object time}) => '${time} 까지 보존';
	@override String get holdNone => '보류 없음';
	@override String get holdHeld => '보류 중';
	@override String holdReason({required Object reason}) => '보류 사유: ${reason}';
	@override String get purgeLive => '삭제되지 않음';
	@override String get purgePurged => '삭제됨';
	@override String get retentionNoDelete => '거버넌스 기록은 삭제할 수 없습니다';
	@override String get retentionExtendOnly => '보존 기간은 연장만 가능하며 단축할 수 없습니다';
	@override String get purgeBlockedHold => '보류가 유효하여 삭제할 수 없습니다';
	@override String get purgeBlockedRetention => '보존 기간이 지나지 않아 삭제할 수 없습니다';
	@override String get purgeBlockedPurged => '이미 삭제되어 되돌릴 수 없습니다';
	@override String get actionRetry => '다시 시도';
	@override String get actionSignIn => '다시 로그인';
	@override String get error400Title => '요청이 거부되었습니다';
	@override String get error400Hint => '제출한 내용이 요구 사항에 맞지 않습니다. 확인 후 다시 시도하세요.';
	@override String get error401Title => '로그인이 만료되었습니다';
	@override String get error401Hint => '다시 로그인한 후 시도하세요.';
	@override String get error403Title => '기업 앱이 비활성화되었습니다';
	@override String get error403Hint => '이 앱 또는 소속 기업이 비활성화되었습니다. 기업 관리자에게 문의하세요.';
	@override String get error403ScopeTitle => '권한 범위 부족';
	@override String get error403ScopeHint => '현재 자격 증명에 이 작업에 필요한 범위가 부여되지 않았습니다.';
	@override String get error403BoundaryTitle => '기업 경계를 벗어났습니다';
	@override String get error403BoundaryHint => '이 리소스는 현재 앱의 기업 또는 워크스페이스에 속하지 않습니다.';
	@override String get error404Title => '리소스를 찾을 수 없습니다';
	@override String get error404Hint => '리소스가 없거나 접근 가능한 기업 범위를 벗어났습니다.';
	@override String get error409Title => '작업 충돌';
	@override String get error409Hint => '중복 제출이거나 상태가 변경되었습니다. 새로 고친 후 다시 시도하세요.';
	@override String get error422IdentityTitle => 'ID가 매핑되지 않음';
	@override String get error422IdentityHint => '이 멤버는 기업 외부 ID가 아직 연결되지 않았습니다. 먼저 연결하세요.';
	@override String get error429Title => '요청이 너무 많습니다';
	@override String get error429Hint => '기업 API 속도 제한에 도달했습니다. 잠시 후 다시 시도하세요.';
	@override String get error500Title => '서비스 내부 오류';
	@override String get error500Hint => '서비스가 일시적으로 이상합니다. 잠시 후 다시 시도하세요.';
	@override String get error503Title => '서비스 이용 불가';
	@override String get error503Hint => '기업 서비스 보안 게이트가 닫혀 있습니다. 잠시 후 다시 시도하세요.';
	@override String get errorUnboundTitle => '이 빌드에는 기업 채널이 연결되지 않았습니다';
	@override String get errorUnboundHint => '기업 거버넌스 API에는 시스템 수준 Root 자격 증명이 필요하며 클라이언트에 내장되지 않습니다. 배포 담당자가 채널을 연결해야 합니다.';
	@override String get errorNetworkTitle => '네트워크 사용 불가';
	@override String get errorNetworkHint => '연결을 확인한 후 다시 시도하세요.';
	@override String get errorUnknownTitle => '알 수 없는 결과';
	@override String get errorUnknownHint => '서비스가 알 수 없는 결과를 반환했습니다. 잠시 후 다시 시도하세요.';
}

// Path: enterpriseOa
class _Translations$enterpriseOa$ko_KR extends Translations$enterpriseOa$zh_CN {
	_Translations$enterpriseOa$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => 'OA';
	@override String get statusLoading => '기업 워크스페이스 연결 중…';
	@override String get statusErrorTitle => 'OA를 불러올 수 없습니다';
	@override String get statusErrorHint => '네트워크 오류 또는 서비스를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.';
	@override String get statusExpiredTitle => '로그인 만료';
	@override String get statusExpiredHint => 'OA single sign-on 코드가 만료되었거나 이미 사용되었습니다. 다시 로그인해 주세요.';
	@override String get statusLoggedOutTitle => 'OA에서 로그아웃됨';
	@override String get statusLoggedOutHint => 'OA 세션이 종료되었습니다. 다시 single sign-on이 필요합니다.';
	@override String get statusMismatchTitle => '기업 OA 외부 이동이 차단됨';
	@override String get statusMismatchHint => '승인되지 않은 주소로의 이동이 감지되어 계정 보호를 위해 로딩을 중지했습니다.';
	@override String statusMismatchBlockedHost({required Object host}) => '차단됨: ${host}';
	@override String get statusOa401Title => 'OA 로그인 상태 만료';
	@override String get statusOa401Hint => 'OA 서비스가 승인되지 않음을 반환했습니다. 다시 로그인해 주세요.';
	@override String get actionRetry => '다시 시도';
	@override String get actionRestartSso => '다시 로그인';
	@override String get webviewSlotHint => 'OA 페이지 컨테이너(W3 통합 예정)';
	@override String get badgeDelegated => 'OA 대리 전송';
	@override String get markerNoE2ee => '기업 호스팅 · 종단간 암호화 아님';
	@override String senderVia({required Object origin}) => '${origin} 경유 전송';
	@override String get ssoIssuing => '단일 로그인 코드 요청 중…';
	@override String ssoCountdown({required Object seconds}) => '코드가 ${seconds}초 후 만료됩니다. 빠르게 로그인해 주세요.';
	@override String get workbenchTitle => '워크벤치';
	@override String get inboundTitle => 'OA 계정으로 로그인';
	@override String get startInbound => 'OA에서 본인 확인';
	@override String get accountChoice => '기존 IMBoy 계정을 연결하거나 새 계정 생성을 명시적으로 선택하세요.';
	@override String get confirmLink => '현재 계정 연결 확인';
	@override String get useExistingAccount => '기존 IMBoy 계정에 로그인';
	@override String get confirmCreate => '새 IMBoy 계정 생성 확인';
	@override String get apps => '앱';
	@override String get ssoInboundTitle => '외부 계정 로그인';
	@override String get ssoStartInbound => '기업 계정으로 로그인';
}

// Path: error
class _Translations$error$ko_KR extends Translations$error$zh_CN {
	_Translations$error$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get restartRequired => '앱 재시작 필요';
	@override String get pleaseCheckNetwork => '네트워크 설정을 확인해 주세요.';
	@override String get networkTroubleshootingStep1 => '1. 휴대전화 설정을 열고 Wi-Fi 스위치를 켜 주세요.';
	@override String get networkTroubleshootingStep2 => '2. 휴대전화 설정 - 일반 - 셀룰러 데이터를 열고 셀룰러 데이터 스위치를 켜 주세요.';
	@override String get networkTroubleshootingStep3 => '3. 여전히 네트워크에 연결할 수 없는 경우, 휴대전화가 연결된 Wi-Fi가 인터넷에 액세스할 수 있는지 확인하거나 네트워크 운영자에게 문의해 주세요.';
	@override String get suggestCheckNetwork => '네트워크 설정을 확인하는 것이 좋습니다.';
	@override String get e2eeErrTimeout => '암호화 시간 초과, 네트워크 연결을 확인하고 다시 시도해주세요';
	@override String get e2eeErrNetwork => '네트워크 오류로 암호화 실패, 메시지가 전송되지 않았습니다';
	@override String get e2eeErrPolicyNotReady => '종단 간 암호화 정책이 아직 준비되지 않았습니다. 잠시 후 다시 시도해 주세요';
	@override String get liveRoomTitleRequired => '제목을 입력해주세요';
}

// Path: group
class _Translations$group$ko_KR extends Translations$group$zh_CN {
	_Translations$group$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get enterSameGroup => '주변 친구와 같은 그룹 채팅에 들어가세요';
	@override String get enterTheGroup => '그룹 입장';
	@override String get groupAlias => '그룹 내 내 닉네임';
	@override String get groupAlbum => '그룹 앨범';
	@override String get groupDissolve => '그룹 해체';
	@override String get groupLeave => '그룹 나가기';
	@override String get groupMembers => '그룹 구성원';
	@override String get groupName => '그룹 채팅 이름';
	@override String get mutualGroupsWithHer => '해당 사용자와의 공통 그룹 채팅';
	@override String get groupOwner => 'Owner';
	@override String get groupAdmin => 'Admin';
	@override String get groupGuest => '게스트';
	@override String get setAdmin => '관리자로 설정';
	@override String get selectGroup => '그룹 채팅 선택';
	@override String get sureToDissolveGroup => '이 그룹을 해체하시겠습니까?';
	@override String get sureToLeaveGroup => '이 그룹을 나가시겠습니까?';
	@override String get groupAlbumNameHint => '앨범 이름을 입력하세요';
	@override String get groupAlbumRenameTitle => '앨범 이름 변경';
	@override String get groupAlbumRenamed => '앨범 이름이 변경되었습니다';
	@override String get groupAlbumUnnamed => '이름 없는 앨범';
	@override String groupAlbumPhotoCount({required Object count}) => '이미지 ${count}장';
	@override String get groupAlbumPhotoIdMissing => '이미지 ID가 없어 상세정보를 볼 수 없습니다';
	@override String get groupAlbumPhotoListTitle => '앨범 이미지';
	@override String groupAlbumPhotoSelectedCount({required Object count}) => '${count}개 선택됨';
	@override String get groupAlbumPhotoEmpty => '이미지가 없습니다';
	@override String get groupAlbumPhotoUrlMissing => '이미지 주소가 없어 열 수 없습니다';
	@override String get groupAlbumPhotoUrlInvalid => '이미지 주소가 잘못되었습니다';
	@override String get groupAlbumPhotoDetailTitle => '이미지 상세';
	@override String get groupAlbumPhotoSetCover => '표지로 설정';
	@override String get groupAlbumPhotoPrev => '이전';
	@override String get groupAlbumPhotoLikeCount => '좋아요 수';
	@override String get groupAlbumPhotoCommentCount => '댓글 수';
	@override String get groupAlbumPhotoMyLike => '내 좋아요';
	@override String get groupAlbumPhotoIdLabel => '이미지 ID';
	@override String get e2eeKeyManagement => 'E2EE 키 관리';
	@override String get e2eeKeyManagementSubtitle => '종단간 암호화 키를 백업, 복구 및 관리합니다';
	@override String get e2eeTitle => '종단간 암호화';
	@override String get e2eeEnableConfirm => '활성화하면 그룹 메시지가 종단간 암호화되어 구성원의 기기에서만 복호화할 수 있습니다. 이 작업은 되돌릴 수 없습니다. 활성화하시겠습니까?';
	@override String get enterGroupChat => '그룹 채팅 입장';
	@override String get groupCreated => '그룹 채팅이 생성되었습니다';
	@override String get groupCreatedSuccess => '그룹 채팅이 생성되었습니다. 그룹 정보를 완성하거나 바로 입장하세요';
	@override String get groupInfo => '그룹 채팅 정보';
	@override String get groupMemberRoleLabel => '구성원';
	@override String get moreActions => '더 보기';
	@override String noMemberWithRole({required Object roleName}) => '${roleName} 없음';
	@override String get perfectionGroupInfo => '그룹 정보 완성';
	@override String get touchContactAddMember => '연락처를 탭하여 그룹 구성원으로 추가';
	@override String get transferAndLeave => '양도 후 나가기';
	@override String get sureToTransferAndLeave => '양도 후 이 그룹에서 나가며 소유자 권한을 잃습니다. 계속할까요?';
	@override String get transferredButLeaveFailed => '소유자는 양도되었지만 나가기에 실패했습니다. 다시 시도하세요';
	@override String get noEligibleSuccessor => '양도할 수 있는 멤버가 없습니다';
	@override String get searchLoadedMembers => '불러온 멤버만 검색';
}

// Path: groupCategory
class _Translations$groupCategory$ko_KR extends Translations$groupCategory$zh_CN {
	_Translations$groupCategory$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '그룹 폴더';
	@override String get createCategory => '폴더 만들기';
	@override String get categoryName => '폴더 이름';
	@override String get noCategory => '폴더가 없습니다';
	@override String get deleteCategory => '폴더 삭제';
	@override String get deleteCategoryConfirm => '이 폴더를 삭제하시겠습니까? 그룹은 삭제되지 않습니다.';
	@override String get categoryDeleted => '폴더가 삭제되었습니다';
	@override String get renameCategory => '폴더 이름 변경';
	@override String get categoryRenamed => '폴더 이름이 변경되었습니다';
	@override String get renameFailed => '이름 변경 실패, 다시 시도해주세요';
	@override String get deleteFailed => '삭제 실패, 다시 시도해주세요';
	@override String get categoryDetailTip => '이 폴더의 그룹은 그룹 목록에서 "폴더로 이동"으로 관리할 수 있습니다';
}

// Path: groupDiscovery
class _Translations$groupDiscovery$ko_KR extends Translations$groupDiscovery$zh_CN {
	_Translations$groupDiscovery$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '그룹 탐색';
	@override String get searchHint => '공개 그룹 검색';
	@override String get allCategories => '전체';
	@override String get sortPopular => '인기순';
	@override String get sortNewest => '최신순';
	@override String get emptyTitle => '공개 그룹이 없습니다. 나중에 다시 확인해 주세요';
	@override String get searchEmpty => '일치하는 공개 그룹이 없습니다';
}

// Path: groupList
class _Translations$groupList$ko_KR extends Translations$groupList$zh_CN {
	_Translations$groupList$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get attrAll => '전체';
	@override String get attrOwner => '내가 만듦';
	@override String get attrManager => '내가 관리';
	@override String get attrJoin => '내가 참여';
	@override String get refresh => '새로고침';
}

// Path: groupSchedule
class _Translations$groupSchedule$ko_KR extends Translations$groupSchedule$zh_CN {
	_Translations$groupSchedule$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '그룹 일정';
	@override String get createSchedule => '일정 만들기';
	@override String get scheduleTitle => '일정 제목';
	@override String get selectDate => '날짜 선택';
	@override String get selectTime => '시간 선택';
	@override String get location => '장소';
	@override String get noSchedule => '일정이 없습니다';
	@override String get startTime => '시작 시간';
	@override String get endTime => '종료 시간';
	@override String get participants => '참여 인원';
	@override String get statusCancelled => '취소됨';
	@override String get statusInProgress => '진행 중';
	@override String get statusNotStarted => '시작 전';
	@override String get statusEnded => '종료됨';
	@override String get cancelSuccess => '일정이 취소되었습니다';
	@override String get cancelFailed => '취소 실패, 나중에 다시 시도해주세요';
	@override String get confirmAttend => '참석 확인';
	@override String get declineAttend => '불참';
	@override String get cancelSchedule => '일정 취소';
	@override String get scheduleIdMissing => '일정 ID가 없어 상세정보를 볼 수 없습니다';
	@override String get untitledSchedule => '제목 없는 일정';
	@override String get cardViewAndAttend => '상세 보기 및 참석 확인';
	@override String allParticipants({required Object count}) => '전체 참여자(${count})';
	@override String attendSummary({required Object attending, required Object total}) => '${attending}/${total}명 참가';
	@override String get cardViewDetail => '상세 보기';
	@override String get collapseParticipants => '접기';
	@override String duration({required Object minutes}) => '약 ${minutes}분';
	@override String get hintToday => '오늘';
	@override String get hintTomorrow => '내일';
	@override String get organizer => '주최자';
	@override String get participantAttending => '참가함';
	@override String get participantDeclined => '거절함';
	@override String get participantPending => '응답 대기';
	@override String remindBefore({required Object minutes}) => '시작 ${minutes}분 전 알림';
	@override String get sectionLater => '이후';
	@override String get sectionThisWeek => '이번 주';
	@override String get sectionToday => '오늘';
	@override String startsHint({required Object hint, required Object time}) => '${hint} ${time} 시작';
}

// Path: groupTag
class _Translations$groupTag$ko_KR extends Translations$groupTag$zh_CN {
	_Translations$groupTag$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '그룹 태그';
	@override String get addTag => '태그 추가';
	@override String get tagName => '태그 이름';
	@override String get noTag => '태그가 없습니다';
	@override String get removeTitle => '태그 제거';
	@override String get removeConfirm => '이 태그를 제거하시겠습니까?';
}

// Path: groupTask
class _Translations$groupTask$ko_KR extends Translations$groupTask$zh_CN {
	_Translations$groupTask$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '할 일';
	@override String get createTask => '할 일 만들기';
	@override String get editTask => '할 일 편집';
	@override String get taskTitle => '할 일 제목';
	@override String get taskDescription => '할 일 설명';
	@override String get deadline => '마감 시간';
	@override String get noDeadline => '마감 시간 없음';
	@override String get noTask => '할 일가 없습니다';
	@override String get all => '전체';
	@override String get pending => '미완료';
	@override String get completed => '완료';
	@override String get taskSubmitted => '할 일가 제출되었습니다';
	@override String get submitTask => '할 일 제출';
	@override String get overdue => '마감';
	@override String daysLeft({required Object days}) => '${days}일 후 마감';
	@override String hoursLeft({required Object hours}) => '${hours}시간 후 마감';
	@override String get dueSoon => '마감 임박';
	@override String get submitFailed => '제출 실패, 나중에 다시 시도해주세요';
	@override String get pendingReview => '검토 대기';
	@override String get taskIdMissing => '할 일 ID가 없어 상세정보를 볼 수 없습니다';
	@override String get taskIdMissingSubmit => '할 일 ID가 없어 제출할 수 없습니다';
	@override String publishedAt({required Object time}) => '${time} 게시';
	@override String completedAt({required Object time}) => '${time} 완료';
}

// Path: groupVote
class _Translations$groupVote$ko_KR extends Translations$groupVote$zh_CN {
	_Translations$groupVote$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '그룹 투표';
	@override String get createVote => '투표 만들기';
	@override String get voteTitle => '투표 제목';
	@override String get noVote => '투표가 없습니다';
	@override String get voteEnded => '투표가 종료되었습니다';
	@override String totalVotes({required Object count}) => '총 ${count}표';
	@override String get voteSuccess => '투표 완료';
	@override String get cancelVoteSuccess => '투표를 취소했습니다';
	@override String get eachOptionPerLine => '한 줄에 하나씩 입력';
	@override String get statusInProgress => '진행 중';
	@override String get updateVote => '투표 수정';
	@override String get cancelMyVote => '내 투표 취소';
	@override String get voteIdMissing => '투표 ID가 없어 상세정보를 볼 수 없습니다';
	@override String participantCount({required Object count}) => '참여 인원: ${count}';
	@override String get singleChoice => '단일 선택';
	@override String get multipleChoice => '복수 선택';
	@override String get endVote => '투표 종료';
	@override String get alreadyVoted => '투표 완료';
	@override String selectedCount({required Object count}) => '${count}개 선택됨';
	@override String voteCount({required Object count}) => '${count}표';
}

// Path: main
class _Translations$main$ko_KR extends Translations$main$zh_CN {
	_Translations$main$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get totalAssets => '총 자산';
	@override String get album => '사진';
	@override String get appSize => '앱 크기';
	@override String get arSa => '아랍어 (사우디아라비아)';
	@override String get audio => '오디오';
	@override String get barcodeFound => '바코드를 찾았습니다!';
	@override String get botQianFan => '천판 로봇';
	@override String get liveRoomWhipLabel => 'WHIP 스트리밍 주소';
	@override String get liveRoomWhepLabel => 'WHEP 수신 주소';
	@override String get cache => '캐시';
	@override String get camera => '촬영';
	@override String changeParam({required Object param}) => '${param} 수정';
	@override String get chooseFromAlbum => '앨범에서 선택';
	@override String get clean => '정리';
	@override String codeSentToParam({required Object param}) => '인증 코드가 ${param}으로 전송되었습니다';
	@override String get collected => '수집됨';
	@override String get completed => '완료됨';
	@override String get copied => '복사됨';
	@override String get darkModel => '다크 모드';
	@override String get deDd => '독일어 (독일)';
	@override String get disable => '비활성화';
	@override String get enUs => '미국 영어';
	@override String get enable => '활성화';
	@override String get expired => '만료됨';
	@override String get e2eeCollectRotating => '키 교체 진행 중입니다. 잠시 후 다시 시도해 주세요';
	@override String get e2eeCollectUnsupported => '서버가 종단간 암호화 즐겨찾기를 아직 지원하지 않습니다. 서버를 업그레이드해 주세요';
	@override String get favorites => '즐겨찾기';
	@override String get female => '여성';
	@override String get followSystem => '시스템 따르기';
	@override String get frFr => '프랑스어 (프랑스)';
	@override String get from => '에서';
	@override String get good => '좋음';
	@override String get hangup => '전화 끊기';
	@override String get iAm => '나는';
	@override String get itIt => '이탈리아어 (이탈리아)';
	@override String get jaJp => '일본어 (일본)';
	@override String get keepSecret => '비공개';
	@override String get lastActiveTime => '최근 활성 시간';
	@override String get lastSeenHide => '온라인 상태 숨기기';
	@override String get lastSeenNever => '온라인 한 적 없음';
	@override String lastSeenWeeksAgo({required Object param}) => '${param}주 전';
	@override String lastSeenExactTime({required Object param}) => '마지막 온라인 ${param}';
	@override String get licenseAgreement => '《소프트웨어 라이선스 및 서비스 약관》';
	@override String get loudspeaker => '스피커';
	@override String get makeYourselfInvisible => '자신을 보이지 않게';
	@override String get makeYourselfVisible => '자신을 보이게';
	@override String get male => '남성';
	@override String get manage => '관리';
	@override String get markStar => '즐겨찾기';
	@override String get multiSelect => '다중 선택';
	@override String get myFavorites => '내 즐겨찾기';
	@override String get myLive => '내 라이브';
	@override String get name => '이름';
	@override String numUnit({required Object param}) => '${param}개';
	@override String get openInBrowser => '브라우저에서 열기';
	@override String get or => '또는';
	@override String get otherParty => '상대방';
	@override String get packageSize => '패키지 크기';
	@override String get peerHasHungUp => '상대방이 전화를 끊었습니다';
	@override String get play => '재생';
	@override String pleaseInputParam({required Object param}) => '${param}을(를) 입력해 주세요';
	@override String get pleaseSelect => '선택해 주세요';
	@override String get quote => '인용';
	@override String get recentlyUsed => '최근 사용';
	@override String get releaseEnd => '놓으면 종료';
	@override String get memberDetail => '구성원 상세';
	@override String get replied => '답장됨';
	@override String get ringing => '벨 울림...';
	@override String get ruRu => '러시아어';
	@override String selectedCount({required Object count}) => '선택됨 (${count})';
	@override String get selected => '선택됨';
	@override String get sent => '전송됨';
	@override String get sentByMe => '내가 보낸';
	@override String setParam({required Object param}) => '${param} 설정';
	@override String get setting => '설정';
	@override String get siginQ => '이미 계정이 있으신가요?';
	@override String get source => '출처';
	@override String get speakingTooShort => '말하기 시간이 너무 짧습니다';
	@override String get speed => '속도';
	@override String get stillNeeded => '필요';
	@override String get storageSpace => '저장 공간';
	@override String get text => '텍스트';
	@override String get thisWeek => '이번 주';
	@override String get titleMine => '내 정보';
	@override String get tooBad => '너무 나쁨';
	@override String get tryAgainQ => '다시 시도하시겠습니까?';
	@override String get type => '유형';
	@override String get unanswered => '응답 없음';
	@override String get unnamed => '이름 없음';
	@override String get usedSpace => '사용된 공간';
	@override String get you => '당신';
	@override String get zhCn => '중국어 간체';
	@override String get zhHant => '중국어 번체';
	@override String get bound => '연결됨';
	@override String get correct => '올바름';
	@override String get pendingInput => '입력 대기 중';
	@override String get lengthCheck => '길이 검사';
	@override String get bugReport => '오류 보고';
	@override String get deleting => '삭제 중...';
	@override String get publish => '게시';
	@override String get privacyPolicy => '개인정보 처리방침';
	@override String get termsOfService => '서비스 이용약관';
	@override String get saving => _root.common.loading;
	@override String get systemDefault => '시스템 기본값';
	@override String get gradientBlue => '그라데이션 블루';
	@override String get gradientPurple => '그라데이션 퍼플';
	@override String get copiedToClipboard => '클립보드에 복사됨';
	@override String get destroyTime => '삭제 시간';
	@override String get previewEffect => '미리보기 효과';
	@override String get thisIsTitleText => '이것은 제목 텍스트입니다';
	@override String get thisIsAuxiliaryText => '이것은 보조 텍스트입니다';
	@override String get toBeCompleted => '미완성';
	@override String get availableCount => '선택 가능';
	@override String get mostUsed => '가장 많이 사용';
	@override String get school => '학교';
	@override String get hobbiesAndInterests => '취미 및 관심사';
	@override String get interests => '관심사';
	@override String get selectFromAlbum => '앨범에서 선택';
	@override String get volumeUp => '볼륨 높이기';
	@override String get volumeDown => '볼륨 낮추기';
	@override String fastRewind({required Object seconds}) => '${seconds}초 되감기';
	@override String get pleaseTryAgain => '다시 시도해 주세요';
	@override String get secret => '비공개';
	@override String get takePhoto => '사진 촬영';
	@override String get deletingInProgressPleaseWait => '삭제 중입니다. 잠시 기다려 주세요...';
	@override String get collecting => '수집 중...';
	@override String get user => '사용자';
	@override String get recommended => '추천';
	@override String get larger => '더 크게';
	@override String get fillIn => '입력';
	@override String get msgProtectedByComplianceKey => '메시지는 규정 준수 키로 보호됩니다';
	@override String inviterLabel({required Object uid}) => '초대자: ${uid}';
	@override String inviteeLabel({required Object uid}) => '초대받은 사람: ${uid}';
	@override String get mySentTab => '보낸 초대';
	@override String get reject => '거절';
	@override String get myOrders => '내 주문';
	@override String get purchaseUnlockHint => '구매 시 채널의 과거 메시지와 향후 업데이트를 볼 수 있습니다.';
	@override String get payingDots => '결제 중...';
	@override String get purchaseAndUnlock => '구매하고 잠금 해제';
	@override String get orderDetail => '주문 상세';
	@override String orderAmountLabel({required Object currency, required Object amount}) => '금액: ${currency} ${amount}';
	@override String channelPriceLabel({required Object currency, required Object amount}) => '가격: ${currency} ${amount}';
	@override String get e2eeKeyRecoveryTitle => '종단간 암호화 키 관리';
	@override String get e2eeRecoveryMethods => '키 복구 방법';
	@override String get e2eeDangerousOps => '위험 작업';
	@override String get e2eeKeyIdLabel => '키 ID';
	@override String get e2eeWarnIrreversible => '• 이 작업은 되돌릴 수 없습니다';
	@override String get e2eeWarnNeedRestoreOrNew => '• 백업에서 복구하거나 새 키를 생성해야 합니다';
	@override String get gotIt => '확인';
	@override String get webQRLoggingIn => '로그인 중...';
	@override String get webQRExpired => 'QR 코드가 만료되었습니다';
	@override String get webQRRefresh => 'QR 코드 새로고침';
	@override String get webSwitchToQR => 'QR 코드로 로그인';
	@override String get e2eeErrDefault => '종단간 암호화 실패, 메시지가 전송되지 않았습니다';
	@override String get e2eeErrPeerDeviceNotReady => '일부 멤버의 기기에서 보안 설정이 완료되지 않아 메시지가 전송되지 않았습니다. 잠시 후 다시 시도해 주세요';
	@override String get liveRoomTitleLabel => '라이브 룸 제목';
	@override String get liveRoomTitleHint => '라이브 룸 제목을 입력하세요';
	@override String get lightModel => '라이트 모드';
	@override String get complianceKeyInfoAlgorithm => '알고리즘';
	@override String get complianceKeyInfoChangedWarning => '⚠️ 서버가 내려준 컴플라이언스 공개 키가 로컬 고정값과 일치하지 않습니다! 관리자가 의도한 교체가 아니라면 즉시 관리자에게 연락하고 암호화 메시지 전송을 중단하세요.';
	@override String get complianceKeyInfoFetchedAt => '가져온 시간';
	@override String get complianceKeyInfoFingerprint => '공개 키 지문';
	@override String get complianceKeyInfoHint => '컴플라이언스 감사 키는 compliance_e2ee 모드의 이중 암호화에 사용됩니다. 위 지문이 관리자가 공표한 지문과 일치하지 않으면 서버가 변조되었을 수 있습니다.';
	@override String get complianceKeyInfoKeyId => '키 ID';
	@override String get complianceKeyInfoLocalPin => '로컬 고정(TOFU)';
	@override String get complianceKeyInfoPinnedAt => '고정 시간';
	@override String get complianceKeyInfoPinnedNone => '아직 고정되지 않음(다음 가져오기 시 자동 고정)';
	@override String get complianceKeyInfoRefreshFailed => '가져오기 실패. 네트워크 확인 후 다시 시도해 주세요';
	@override String get complianceKeyInfoServerKey => '서버가 내려준 공개 키';
	@override String get complianceKeyInfoTitle => '컴플라이언스 감사 키';
	@override String get e2eeErrComplianceChanged => '컴플라이언스 감사 키가 변경되어 메시지를 보내지 않았습니다. 교체를 확인한 후 다시 시도해 주세요';
	@override String get e2eeErrComplianceUnavailable => '컴플라이언스 키를 일시적으로 사용할 수 없어 메시지를 보내지 않았습니다. 잠시 후 다시 시도해 주세요';
	@override String get e2eeErrComplianceExpired => '컴플라이언스 키가 만료되었습니다. 관리자에게 문의해 주세요';
	@override String get complianceKeyRotationConfirmed => '컴플라이언스 키 교체가 확인되었습니다. 메시지를 다시 보낼 수 있습니다';
	@override String get complianceKeyRotationNoPending => '확인 대기 중인 키 변경이 없습니다';
	@override String get e2eeErrDeviceNotReady => '현재 기기의 보안 초기화가 완료되지 않았습니다. 로그아웃 후 다시 로그인하고 시도해 주세요';
	@override String get e2eeErrProtocolMismatch => '암호화 프로토콜 설정에 이상이 있습니다. 앱을 업데이트한 후 다시 시도해 주세요';
	@override String get e2eeErrPeerSuiteUnsupported => '상대방 기기가 필요한 암호화 스위트를 지원하지 않아 메시지가 전송되지 않았습니다. 상대방에게 앱 업데이트를 요청한 후 다시 시도해 주세요';
	@override String get e2eeErrSessionExportFailed => '그룹 세션 키 생성에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get safetyNumberCopied => '복사되었습니다';
	@override String get safetyNumberCopy => '복사';
	@override String get safetyNumberHint => '대면 또는 전화로 상대방과 보안 번호를 비교해 주세요. 일치하면 두 사람의 통신에 중간자가 없는 것이고, 일치하지 않으면 즉시 대화를 중단하고 다른 경로로 상대방의 신원을 확인하세요. 검증 상태는 이 기기에만 저장됩니다.';
	@override String get safetyNumberMarkVerified => '검증됨으로 표시';
	@override String get safetyNumberMarkedVerified => '검증됨으로 표시했습니다';
	@override String get safetyNumberNoDevices => '상대방이 아직 종단간 암호화를 사용하지 않습니다';
	@override String get safetyNumberPeerDevice => '상대방 기기';
	@override String get safetyNumberReportRejected => '서버가 이 검증 이벤트를 거부했습니다(서명/시효 불일치). 표시하지 않았습니다';
	@override String get safetyNumberReportUnavailable => '기기 정보를 가져올 수 없어 보고하지 않았습니다';
	@override String get safetyNumberVerified => '✓ 확인됨';
	@override String get safetyNumberNotVerified => '확인 안 됨';
	@override String safetyNumberDeviceCount({required Object count}) => '기기 ${count}대';
	@override String get safetyNumberReporting => '검증 결과 보고 중...';
	@override String get safetyNumberTitle => '보안 번호 검증';
	@override String get safetyNumberVerifyFailed => '보안 번호를 가져오지 못했습니다. 잠시 후 다시 시도해 주세요';
	@override String get complianceKeyNotConfigured => '이 배포에는 컴플라이언스 감사 키가 구성되어 있지 않습니다';
	@override String get mineContent => '내 콘텐츠';
	@override String get mineCommonEntries => '빠른 접근';
	@override String get mineManagementSupport => '관리 및 지원';
	@override String get mineSettingsSupport => '설정 및 지원';
	@override String get mineStorageUsage => '사용량 관리';
}

// Path: mention
class _Translations$mention$ko_KR extends Translations$mention$zh_CN {
	_Translations$mention$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get mentionAll => '전체';
	@override String get mentionAllHint => '모든 그룹 구성원에게 알림';
	@override String get noMatchedMember => '일치하는 멤버가 없습니다';
	@override String get title => '@멘션';
	@override String get noMention => '멘션이 없습니다';
	@override String get allRead => '모두 읽음';
	@override String get mentionAllDenied => '관리자만 @모두를 사용할 수 있습니다';
	@override String get navInfoMissing => '메시지 위치 정보가 없어 이동할 수 없습니다';
	@override String get pickButtonTooltip => '멤버 @멘션';
}

// Path: momentFriendPicker
class _Translations$momentFriendPicker$ko_KR extends Translations$momentFriendPicker$zh_CN {
	_Translations$momentFriendPicker$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get confirm => '확인';
	@override String confirmWithCount({required Object count}) => '확인(${count})';
	@override String selectedCount({required Object count}) => '${count}명 선택';
	@override String get emptyFriends => '친구가 없습니다';
	@override String get tagLoadFailed => '태그를 불러오지 못했습니다';
	@override String get searchHint => '친구 검색';
}

// Path: momentNotify
class _Translations$momentNotify$ko_KR extends Translations$momentNotify$zh_CN {
	_Translations$momentNotify$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '활동';
	@override String get emptyTitle => '새 알림이 없습니다';
	@override String get emptyHint => '친구가 내 모멘트에 좋아요나 댓글을 남기면 여기에 표시됩니다';
	@override String get actionLike => '님이 회원님의 모멘트를 좋아합니다';
	@override String get actionComment => '님이 댓글을 남겼습니다';
	@override String get markAllRead => '모두 읽음';
	@override String get clearAll => '전체 삭제';
	@override String get clearConfirmTitle => '모든 알림을 삭제하시겠습니까?';
	@override String get clearConfirmMessage => '삭제 후에는 복구할 수 없습니다';
	@override String get confirm => '확인';
	@override String get cancel => '취소';
	@override String get delete => '삭제';
	@override String get loadFailed => '불러오기 실패, 나중에 다시 시도해주세요';
}

// Path: organization
class _Translations$organization$ko_KR extends Translations$organization$zh_CN {
	_Translations$organization$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$organization$common$ko_KR common = _Translations$organization$common$ko_KR._(_root);
	@override late final _Translations$organization$home$ko_KR home = _Translations$organization$home$ko_KR._(_root);
	@override late final _Translations$organization$detail$ko_KR detail = _Translations$organization$detail$ko_KR._(_root);
	@override late final _Translations$organization$members$ko_KR members = _Translations$organization$members$ko_KR._(_root);
	@override late final _Translations$organization$invitations$ko_KR invitations = _Translations$organization$invitations$ko_KR._(_root);
	@override late final _Translations$organization$departments$ko_KR departments = _Translations$organization$departments$ko_KR._(_root);
	@override late final _Translations$organization$picker$ko_KR picker = _Translations$organization$picker$ko_KR._(_root);
	@override late final _Translations$organization$inviteColleagues$ko_KR inviteColleagues = _Translations$organization$inviteColleagues$ko_KR._(_root);
	@override late final _Translations$organization$inviteQr$ko_KR inviteQr = _Translations$organization$inviteQr$ko_KR._(_root);
	@override late final _Translations$organization$directory$ko_KR directory = _Translations$organization$directory$ko_KR._(_root);
	@override late final _Translations$organization$memberDetail$ko_KR memberDetail = _Translations$organization$memberDetail$ko_KR._(_root);
	@override late final _Translations$organization$manage$ko_KR manage = _Translations$organization$manage$ko_KR._(_root);
	@override late final _Translations$organization$contactEntry$ko_KR contactEntry = _Translations$organization$contactEntry$ko_KR._(_root);
	@override late final _Translations$organization$hub$ko_KR hub = _Translations$organization$hub$ko_KR._(_root);
	@override late final _Translations$organization$wsMembers$ko_KR wsMembers = _Translations$organization$wsMembers$ko_KR._(_root);
	@override late final _Translations$organization$tools$ko_KR tools = _Translations$organization$tools$ko_KR._(_root);
	@override late final _Translations$organization$chart$ko_KR chart = _Translations$organization$chart$ko_KR._(_root);
	@override late final _Translations$organization$experienceUi$ko_KR experienceUi = _Translations$organization$experienceUi$ko_KR._(_root);
}

// Path: passport
class _Translations$passport$ko_KR extends Translations$passport$zh_CN {
	_Translations$passport$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get loginHistoryToggle => '로그인 기록 펼치기';
	@override String get hintEmail => '이메일을 입력해 주세요';
	@override String get hintMobile => '휴대폰 번호를 입력해 주세요';
	@override String get hintPassword => '비밀번호를 입력해 주세요';
	@override String get hintVerifyCode => '인증 코드를 입력해 주세요';
	@override String get getVerifyCode => '인증 코드 받기';
	@override String get oneKeyLogin => '원클릭 로그인';
	@override String get qrCodeExpired => 'QR코드가 만료되었습니다. 다시 스캔해 주세요';
	@override String get qrCodeUsed => '이 QR코드는 이미 사용되었습니다';
	@override String get qrConnecting => '연결 중...';
	@override String get qrLoginAction => '로그인 확인';
	@override String get qrLoginCancelled => '로그인이 취소되었습니다';
	@override String get qrLoginCancelledByMe => '로그인을 취소했습니다';
	@override String get qrLoginConfirming => '로그인 중...';
	@override String get qrLoginLoggedIn => '로그인됨';
	@override String get qrLoginSuccess => '로그인 성공';
	@override String get qrWebLoginDesc => '웹에서 이 계정으로 로그인하려 합니다. 확인해 주세요';
	@override String get qrWebLoginTitle => '웹 로그인 확인';
	@override String get alipayNotSupportedWeb => '웹에서는 Alipay 로그인을 지원하지 않습니다';
	@override String get oneKeyNotSupportedWeb => '웹에서는 원탭 로그인을 지원하지 않습니다';
	@override String get oneKeyInitFailed => '원탭 로그인 초기화에 실패했습니다. 나중에 다시 시도해 주세요';
	@override String get oneKeyNoSimCard => '현재 네트워크가 지원되지 않거나 SIM카드가 없습니다';
	@override String get cannotGetScreenSize => '화면 크기를 가져올 수 없습니다';
	@override String get oneKeyFailedRetry => '원탭 로그인에 실패했습니다. 네트워크를 확인 후 다시 시도해 주세요';
}

// Path: splash
class _Translations$splash$ko_KR extends Translations$splash$zh_CN {
	_Translations$splash$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get slogan => '자유롭게 대화하세요';
}

// Path: talkRecord
class _Translations$talkRecord$ko_KR extends Translations$talkRecord$zh_CN {
	_Translations$talkRecord$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get uploadProgressRegister => '업로드 준비 중';
	@override String get uploadProgressUpload => '오디오 업로드 중';
	@override String get uploadProgressConfirm => '오디오 확인 중';
	@override String get uploadProgressSubmitting => '저장 제출 중';
	@override String get uploadProgressCompleted => '제출됨 · 오디오 처리 대기 중';
	@override String get uploadProgressFailed => '업로드 미완료 · 다시 시도 가능';
	@override String uploadProgressParts({required Object confirmed, required Object total}) => '확인된 구간 ${confirmed}/${total}';
	@override String get aiServicesTitle => 'AI 서비스';
	@override String get aiServicesSubtitle => '본인의 API 계정을 사용하며 비용은 제공업체가 청구합니다.';
	@override String get aiMinimaxTitle => 'MiniMax';
	@override String get aiZhipuTitle => 'Zhipu GLM-5.3-Flash 모델';
	@override String get aiMinimaxPurpose => '음성 전사 및 임시 화자 레이블';
	@override String get aiZhipuPurpose => '요약, 결정 사항 및 작업 초안';
	@override String get aiConfigured => '이 기기에 설정됨';
	@override String get aiNotConfigured => '설정 안 됨';
	@override String get aiLoading => '기기 설정을 읽는 중…';
	@override String get aiDeviceOnlyNotice => '키는 현재 계정의 이 기기에만 암호화하여 저장됩니다. IMBoy 업로드, 클라우드 백업 및 기기 이전에 포함되지 않습니다. 새 기기에서는 다시 입력하세요.';
	@override String get aiEnterprisePolicyNotice => '키 저장만으로 외부 처리가 허용되지는 않습니다. 기업 녹음은 기업 정책 허용과 매 처리 요청에 대한 동의가 필요합니다.';
	@override String get aiMaxNotice => '별도 과금되는 Zhipu 일반 API를 사용합니다. 연간 Coding Plan Max가 이 비용을 자동으로 포함하지는 않습니다. 전사문은 Zhipu로 전송됩니다.';
	@override String get aiAudioExternalNotice => '전사 시 오디오를 MiniMax로 전송하며 비용이 발생할 수 있습니다. 요청당 최대 500초 및 50 MB이며 처리 과정에서 검사하고 분할합니다.';
	@override String get aiValidationNotice => '저장은 키를 검증하거나 오디오 및 텍스트를 전송하지 않습니다. 실제 검증은 과금될 수 있어 별도 확인이 필요합니다.';
	@override String get aiAccountChanged => '계정 또는 배포 환경이 변경되었습니다. 뒤로 돌아가 다시 여세요. 입력은 지웠습니다.';
	@override String get aiCredentialChanged => '기기 설정이 변경되었거나 미완료 상태입니다. 키를 다시 입력해 저장하거나 돌아가서 재시도하세요.';
	@override String get aiInvalidKey => '공백, 줄 바꿈 및 제어 문자가 없는 ASCII 문자 16~4096자를 입력하세요.';
	@override String get aiStorageFailed => '기기 보안 저장소를 읽거나 쓸 수 없어 설정을 확인하지 못했습니다. 다시 시도하세요. 평문으로 저장하지 않습니다.';
	@override String get aiUnsupportedPlatform => '이 플랫폼의 기기 보안 저장소가 검증되지 않아 키를 저장할 수 없습니다.';
	@override String get aiKeyPlaceholder => 'API 키 입력';
	@override String get aiReplacePlaceholder => '새 API 키 입력(기존 키는 미리 표시하지 않음)';
	@override String get aiSaveAction => '이 기기에 저장';
	@override String get aiReplaceAction => '기기 키 교체';
	@override String get aiDeleteAction => '기기 키 삭제';
	@override String get aiSaving => '저장 중…';
	@override String get aiSaved => '이 기기에 저장했습니다. 키는 아직 검증되지 않았습니다.';
	@override String get aiDeleted => '기기 설정을 삭제했습니다. 녹음과 기존 결과는 유지됩니다.';
	@override String get aiReplaceTitle => '기기 키를 교체할까요?';
	@override String get aiReplaceNotice => '이 기기의 현재 계정에 있는 이 서비스 설정만 교체합니다. 다른 계정과 저장된 녹음에는 영향을 주지 않습니다.';
	@override String get aiDeleteTitle => '기기 키를 삭제할까요?';
	@override String get aiDeleteNotice => '이 서비스의 새 요청을 중지합니다. 기존 녹음과 결과는 유지됩니다. 제공업체에 이미 보낸 요청은 취소할 수 없습니다.';
	@override String get aiCancel => '취소';
	@override String get aiDoubaoTitle => 'Doubao 음성 2.0';
	@override String get aiDoubaoPurpose => '음성 전사 및 임시 화자 라벨';
	@override String get aiDoubaoExternalNotice => '전사 시 음성이 Volcengine Doubao Speech로 전송되며 공급자 요금이 발생할 수 있습니다. 이 기기의 API Key를 설정하세요. MiniMax 키는 재사용하지 않습니다.';
	@override String get aiDoubaoPendingNotice => 'Doubao 전사 기능은 아직 연결되지 않았습니다. 현재는 기기 설정만 저장할 수 있습니다. 저장은 연결 검증이나 전사 활성화를 의미하지 않습니다.';
	@override String get aiProviderPending => '공급자가 처리 중입니다. 진행 상황은 저장됩니다. 나중에 계속하면 결과만 조회하며 음성을 다시 제출하지 않습니다.';
	@override String get aiProviderCancel => '전사 중지';
	@override String get aiProviderCancelNotice => 'IMBoy의 음성 접근 및 작업 권한을 취소합니다. 공급자의 처리 중단이나 환불은 보장할 수 없습니다.';
	@override String get aiProviderResubmit => '음성 다시 제출';
	@override String get aiProviderResubmitNotice => '새 전사를 생성하며 중복 요금이 발생할 수 있습니다. 기존 요청은 유지됩니다. 다시 제출하고 이번 처리에 동의하시겠습니까?';
	@override String get aiProviderCancelled => '전사가 중지되었습니다. 기존 녹음은 유지됩니다.';
	@override String get aiProviderResumePreparation => '전사 준비 계속';
	@override String get aiProviderResumeNotice => '기존 작업은 공급자에게 제출되지 않았습니다. 음성 소스를 다시 준비하고 현재 권한과 동의로 계속합니다.';
	@override String get actionDelete => '기록 삭제';
	@override String get actionExport => '텍스트 내보내기';
	@override String get actionPendingIntegration => '이 기능은 이후 버전에 제공됩니다(공유/내보내기/삭제는 해당 모듈 연동 후 공개). 현재 빌드에서는 진입점만 제공합니다.';
	@override String get actionShare => '공유 관리';
	@override String get aiAsrOptionalNotice => 'AI 전사는 선택 기능입니다. 현재 설정된 MiniMax를 사용할 수 있습니다. 녹음만 사용할 때는 AI Key가 필요하지 않습니다.';
	@override String get aiAsrProvider => '전사 서비스';
	@override String get aiProcessSummarize => '이 기기에서 요약 정리 / 계속';
	@override String get aiProcessTranscribe => '이 기기에서 전사 / 계속';
	@override String get aiProcessingBalance => '제공업체 잔액이 부족합니다. 진행 상태를 보존하고 중지했습니다. 자동 재전송하지 않습니다.';
	@override String get aiProcessingComplete => '처리 결과가 제출되었습니다. 원문과 요약 초안을 확인해 주세요.';
	@override String get aiProcessingConsent => 'App은 포그라운드에서만 제출과 조회를 계속합니다. 제공업체 접수 후에는 App을 벗어나도 처리와 과금이 계속될 수 있습니다. 매 단계에서 권한과 이번 동의를 재검증합니다. 제공업체 작업 ID가 있으면 조회만 하고, ID가 없고 결과를 알 수 없으면 중지하며 자동 재제출하지 않습니다. 기기의 안내가 계정 과금 상한을 보장하지는 않습니다.';
	@override String get aiProcessingKeyInvalid => '제공업체가 Key를 거부했습니다. 설정 → AI 서비스에서 이 기기의 설정을 확인해 주세요. 중지되었으며 자동 재전송하지 않습니다.';
	@override String get aiProcessingRunning => '이 기기에서 처리 중입니다. 이 페이지를 열어 두세요.';
	@override String get aiProcessingStopped => '처리가 중지되었습니다. 녹음은 유지됩니다. 이 기기의 Key, 권한, 설정과 입력을 확인해 주세요. 이미 전송되었으나 결과 미확인인 경우 자동으로 다시 호출하지 않습니다.';
	@override String get aiProcessingUnknown => '제공업체 결과를 알 수 없습니다. 이미 과금되었을 수 있습니다. 전송을 중지했습니다. 비용과 원 실행은 수동 확인이 필요하며 바로 재전송할 수 없습니다.';
	@override String get aiUnknownRecoveryConfirm => '확인했습니다. 중복 과금 가능성을 수락합니다';
	@override String get aiUnknownRecoveryIntents => '블록 번호 / 알 수 없는 요청 번호';
	@override String get aiUnknownRecoveryNotice => '아래 이전 요청의 결과와 비용을 확인할 수 없으며 이미 과금되었을 수 있습니다. 확인하면 같은 작업으로 새 실행을 만들고 미확인 블록만 다시 요청합니다. 중복 과금이 발생할 수 있습니다. 이전 알 수 없는 사실과 결과는 유지됩니다. 취소해도 복구 요청을 보내지 않습니다.';
	@override String get aiUnknownRecoveryRun => '원 실행';
	@override String get aiUnknownRecoveryTitle => '알 수 없는 실행 확인 후 재요청';
	@override String get barControlsUnavailable => '녹음 컨트롤은 녹음 모듈이 제공하며, 현재 빌드에서는 자리표시자로 표시됩니다';
	@override String get barExpandHint => '녹음 상태 보기';
	@override String get barInterrupted => '녹음이 중단됨 · 재개는 수동으로';
	@override String get barOriginOrgFallback => '기업 공간';
	@override String get barOriginPersonal => '개인 공간';
	@override String get barOriginPrefix => '출처';
	@override String get barPaused => '일시정지 중. 녹음 시간에 포함되지 않습니다';
	@override String get barRecording => '녹음 중 · 기기에 분할 저장';
	@override String get changeConfirmAction => '변경 확인';
	@override String get changeConfirmClearParticipants => '새 위치에 적용되지 않는 참여자 선택은 초기화됩니다';
	@override String get changeConfirmKeepTitle => '입력한 제목과 메모는 유지됩니다';
	@override String get changeConfirmRecheck => '처리 방식은 새 위치의 기능에 따라 재검증됩니다';
	@override String changeConfirmTarget({required Object name}) => '저장 위치: ${name}';
	@override String get changeConfirmTitle => '저장 위치 변경';
	@override String get cleanupBlockedHoldBody => '기록이 삭제되었고 첨부 파일은 리걸 홀드(Hold)로 보호되고 있습니다. Hold 해제 후 정리가 계속됩니다.';
	@override String get cleanupBlockedHoldTitle => 'Hold로 보호 중';
	@override String get cleanupBlockedRetentionBody => '기록이 삭제되었고 첨부 파일은 보존 규칙으로 보호되고 있습니다. 보존 기간 종료 후 정리가 계속됩니다.';
	@override String get cleanupBlockedRetentionTitle => '보존 기간 미경과';
	@override String get cleanupCompleteBody => '기록과 첨부 파일 정리가 모두 완료되었습니다.';
	@override String get cleanupCompleteTitle => '정리 완료';
	@override String get cleanupFailedBody => '첨부 파일 정리가 완료되지 않았습니다. 새로고침하여 상태를 확인해 주세요. 조건을 만족하면 정리를 재시도할 수 있습니다.';
	@override String get cleanupFailedTitle => '정리 실패';
	@override String get cleanupNoneBody => '기록이 아직 정리 절차에 들어가지 않았습니다.';
	@override String get cleanupNoneTitle => '정리 미제출';
	@override String get cleanupPendingBody => '정리 대기열에 제출되었습니다. 대기 등록은 첨부 파일 바이트가 삭제되었음을 의미하지 않습니다.';
	@override String get cleanupPendingTitle => '정리 진행 중';
	@override String get cleanupProcessorUnconfirmed => '처리 작업이 중지 또는 검토 중이며 임시 오디오 사본 정리 완료가 확인되지 않았습니다. 새로고침하여 진행 상황을 확인해 주세요.';
	@override String get cleanupRetainedBody => '일부 첨부 파일은 다른 합법적 업무 참조로 인해 물리 삭제가 보류됩니다.';
	@override String get cleanupRetainedTitle => '첨부 파일이 다른 업무에서 참조 중';
	@override String get cleanupRetryAccepted => '재시도가 제출되었고 최신 정리 상태를 읽는 중입니다. 대기 등록은 삭제를 의미하지 않습니다.';
	@override String get cleanupRetryAction => '정리 재시도';
	@override String get cleanupRetryFailedBody => '정리 재시도에 실패했습니다. 잠시 후 다시 시도해 주세요.';
	@override String get cleanupRetryPartial => '재시도는 시도 횟수가 소진되고 정리 가능한 첨부 파일에만 적용됩니다. 보호 중인 첨부 파일은 계속 유지됩니다.';
	@override String get cleanupRetryProtected => '첨부 파일이 홀드, 보존 또는 다른 유효한 참조로 보호되어 강제 정리할 수 없습니다.';
	@override String get cleanupRetryReconcile => '동일한 재시도 요청 대조';
	@override String get cleanupRetryRefreshFailed => '최신 상태를 읽지 못했습니다. 새로고침하여 확인해 주세요.';
	@override String get cleanupRetryUnavailable => '정리 재시도 권한을 확인할 수 없습니다. 상태를 새로고침해 주세요.';
	@override String get cleanupRetryUnknown => '제출 결과가 확인되지 않았습니다. 먼저 새로고침하여 확인해 주세요. 다시 제출하면 같은 요청을 재사용합니다.';
	@override String get cleanupRetryWaiting => '아직 재시도 가능 조건이 아닙니다. 업로드 기능이나 다른 참조가 만료된 후 상태를 새로고침해 주세요.';
	@override String get cleanupRetrying => '재시도 중…';
	@override String get cleanupUnknownBody => '정리 상태를 가져올 수 없습니다. 새로고침하여 재시도할 수 있습니다.';
	@override String get cleanupUnknownTitle => '정리 상태 알 수 없음';
	@override String get cleanupWriteOutcomeUnknown => '첨부 파일 쓰기 결과가 확인되지 않아 정리가 아직 완료되지 않았습니다. 보호 상태는 유지되며 운영 담당자가 확인합니다. 새로고침하여 진행 상황을 볼 수 있습니다.';
	@override String collabParticipantsCount({required Object count}) => '${count}명 선택됨';
	@override String get collabParticipantsEmpty => '참여자 미선택';
	@override String get collabParticipantsLabel => '참여자';
	@override String get collabParticipantsUnavailable => '참여자 디렉터리 미연동. 기록 생성 후 공유를 승인할 수 있습니다.';
	@override String get collabSectionSubtitle => '선택 사항, 기업 기록에만 적용';
	@override String get collabSectionTitle => '협업 정보';
	@override String get confirmProcessingUpload => '처리에 동의하고 업로드';
	@override String get contextOrgFallback => '현재 기업';
	@override String get contextPersonal => '개인 공간';
	@override String get contextSectionTitle => '현재 공간';
	@override String get createRecord => '기록 만들기';
	@override String get deleteBackToList => '목록으로';
	@override String get deleteCleanupSectionTitle => '첨부 파일 정리 상태';
	@override String get deleteConfirmAction => '삭제';
	@override String get deleteConfirmBodyPoint1 => '삭제 후 기록 본문과 요약이 더 이상 표시되지 않습니다.';
	@override String get deleteConfirmBodyPoint2 => '삭제 시 모든 사람의 접근이 먼저 취소됩니다. 내보내거나 저장한 사본은 회수할 수 없습니다.';
	@override String get deleteConfirmBodyPoint3 => '첨부 파일은 보존 규칙과 참조 상황에 따라 정리됩니다. 제출은 바이트가 즉시 삭제되었음을 의미하지 않습니다.';
	@override String get deleteConfirmDialogContent => '삭제 후 본문이 더 이상 표시되지 않습니다. 내보내거나 저장한 사본은 회수할 수 없습니다.';
	@override String get deleteConfirmTitle => '이 기록을 삭제할까요?';
	@override String get deleteConflictHint => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요.';
	@override String get deleteDeleting => '삭제 중…';
	@override String get deleteFailedBody => '삭제에 실패했습니다. 잠시 후 다시 시도해 주세요.';
	@override String get deleteOnlyOwner => '작성자만 기록을 삭제할 수 있습니다.';
	@override String get deleteRefreshStatus => '정리 상태 새로고침';
	@override String get deleteStatusFixtureHint => '컴포넌트 단계: 정리 상태는 fixture 예시이며 실제 진행 상황은 연동 후 제공됩니다.';
	@override String get deleteStatusNoContentHint => '기록 내용이 더 이상 표시되지 않습니다.';
	@override String get deleteStatusTitle => '기록 삭제됨';
	@override String get deleteTitle => '기록 삭제';
	@override String get detailNoSpeechBody => '녹음은 유지되었습니다. 이번 녹음에는 전사 가능한 음성이 없었습니다.';
	@override String get detailNoSpeechTitle => '전사 가능한 음성 없음';
	@override String get detailRecordOnlyBody => '전사를 요청하지 않아 원문과 요약이 아직 없습니다. 녹음은 다시 들을 수 있으며 회의 후 전사로 업그레이드할 수 있습니다.';
	@override String get detailRecordOnlyTitle => '이 기록은 녹음만 저장';
	@override String get detailTranscribeFailedBodyEditor => '전사에 실패했습니다. 녹음은 계속 들을 수 있습니다. 전사를 재시도할 수 있습니다.';
	@override String get detailTranscribeFailedBodyViewer => '전사에 실패했습니다. 녹음은 계속 들을 수 있습니다. 작성자에게 재시도를 요청해 주세요.';
	@override String get detailTranscribeFailedTitle => '전사 실패';
	@override String get detailTranscribeRetry => '전사 재시도';
	@override String get detailTranscribingBody => '원문이 생성되면 여기에 표시됩니다. 처리 중에는 완료 예상 시간을 표시하지 않습니다.';
	@override String get detailTranscribingTitle => '전사 처리 중';
	@override String get durationLabel => '길이';
	@override String get emptyNeverCreatedSubtitle => '대면 대화 후 여기에 녹음과 전사를 저장하세요';
	@override String get emptyNeverCreatedTitle => '대면 채팅 기록이 아직 없습니다';
	@override String get emptyNoMatchSubtitle => '현재 필터나 검색어에는 결과가 없습니다. 조건을 바꿔 다시 시도해 보세요';
	@override String get emptyNoMatchTitle => '일치하는 기록 없음';
	@override String get entrySubtitleOrg => '회의와 면담의 팀 협업 기록';
	@override String get entrySubtitlePersonal => '대면 대화의 녹음·전사 기록';
	@override String get entryTitle => '대면 채팅 기록';
	@override String get exportBlockedInstancePolicy => '현재 인스턴스는 내보내기 기능이 꺼져 있어 내보낼 수 없습니다.';
	@override String get exportBlockedNoGrant => '현재 역할에는 내보내기 권한이 부여되지 않았습니다. 작성자 승인 또는 정책 허용이 필요합니다.';
	@override String get exportBlockedOrgPolicy => '내보내기가 기업 정책으로 비활성화되어 내보낼 수 없습니다.';
	@override String get exportBlockedUnknown => '현재 내보내기 정책을 확인할 수 없어 내보낼 수 없습니다.';
	@override String get exportCapabilitySectionTitle => '내보내기 기능';
	@override String get exportConflictHint => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요.';
	@override String get exportDownload => '내보낸 파일 저장';
	@override String get exportDownloadCancelled => '저장이 취소되었습니다. 다시 저장할 수 있습니다.';
	@override String get exportDownloadFailed => '다운로드 또는 저장에 실패했습니다. 재시도할 수 있습니다';
	@override String get exportDownloadReady => '파일이 저장되었습니다. 이것은 독립 사본이며 권한을 취소해도 삭제되지 않습니다.';
	@override String get exportDownloading => '다운로드 후 저장 준비 중…';
	@override String get exportExpiredBody => '다운로드 링크가 만료되었습니다. 내보내기를 다시 생성해 주세요.';
	@override String get exportExpiredTitle => '내보내기 만료';
	@override String exportExpiresAt({required Object date}) => '유효 기간: ${date}';
	@override String get exportFailedBody => '내보내기 생성에 실패했습니다. 재시도할 수 있습니다.';
	@override String get exportFixtureHint => '컴포넌트 단계: 다운로드 링크는 fixture 예시이며 실제 파일은 생성되지 않습니다.';
	@override String get exportFormatHint => '내보내기에는 텍스트만 포함되며 오디오와 미승인 참여자 정보는 포함되지 않습니다.';
	@override String get exportFormatMd => 'Markdown .md';
	@override String get exportFormatSectionTitle => '내보내기 형식';
	@override String get exportFormatTxt => '텍스트 .txt';
	@override String get exportGenerate => '내보내기 생성';
	@override String get exportGenerating => '생성 중…';
	@override String get exportIndependentCopyAck => '내보낸 독립 사본은 회수할 수 없음을 이해했습니다';
	@override String get exportIndependentCopyBody => '내보내기로 생성되는 것은 독립 사본입니다. 생성 후 기록 삭제나 권한 취소로 회수할 수 없습니다.';
	@override String get exportIndependentCopyTitle => '독립 사본 안내';
	@override String get exportQueuedBody => '생성 요청이 제출되었습니다. 대기 등록은 생성 완료를 의미하지 않으니 잠시 후 상태를 새로고침해 주세요.';
	@override String get exportQueuedTitle => '내보내기 대기 중';
	@override String get exportReadyBody => '내보낸 파일을 다운로드할 수 있습니다. 다운로드 링크는 짧은 기간만 유효하며 만료 후 다시 생성해야 합니다.';
	@override String get exportReadyTitle => '내보내기 준비 완료';
	@override String get exportRefreshState => '상태 새로고침';
	@override String get exportRegenerate => '다시 생성';
	@override String exportRemaining({required Object minutes}) => '약 ${minutes}분 남음';
	@override String get exportTitle => '텍스트 내보내기';
	@override String get fieldTitleLabel => '제목';
	@override String get fieldTitlePlaceholder => '선택 사항. 나중에 찾기 쉽습니다';
	@override String get filterAll => '전체';
	@override String get filterOwned => '내가 생성';
	@override String get filterShared => '나에게 공유됨';
	@override String get grantEditCandidateEmpty => '승인할 수 있는 후보가 없습니다';
	@override String get grantEditCandidateSearchHint => '이름 또는 계정 검색';
	@override String get grantEditCandidateSection => '승인할 사람 선택';
	@override String get grantEditCandidatesUnavailable => '후보 디렉터리를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.';
	@override String get grantEditConflict => '승인이 다른 사람에 의해 업데이트되었습니다. 돌아가서 명단을 새로고침한 후 재시도해 주세요. 설정은 유지됩니다.';
	@override String get grantEditExpiresHint => '선택 사항. 설정하면 상대가 만료 시 자동으로 접근 권한을 잃습니다.';
	@override String grantEditExpiresOn({required Object date}) => '${date} 만료';
	@override String get grantEditExpiresSectionTitle => '만료 시간';
	@override String get grantEditExportBlockedOrg => '내보내기가 기업 정책으로 비활성화되어 승인에서 켤 수 없습니다.';
	@override String get grantEditExportBlockedUnknown => '현재 내보내기 정책을 확인할 수 없어 내보내기를 켤 수 없습니다.';
	@override String get grantEditExportSectionTitle => '내보내기 허용';
	@override String get grantEditGranteeLabel => '피승인자';
	@override String get grantEditRoleEditorHint => '원문과 발언자 교정, 공유 메모 편집 가능. 공유 관리나 삭제는 불가합니다.';
	@override String get grantEditRoleSectionTitle => '역할';
	@override String get grantEditRoleViewerHint => '기록 보기와 오디오 재청취 가능. 내용 수정은 불가합니다.';
	@override String get grantEditSave => '권한 저장';
	@override String get grantEditSaveFailed => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 설정은 유지됩니다.';
	@override String get grantEditSaving => '처리 중…';
	@override String get grantEditTitle => '권한 편집';
	@override String get grantEditTitleNew => '승인 추가';
	@override String get invalidBack => '뒤로';
	@override String get invalidBody => '이 내용은 현재 볼 수 없습니다. 존재하지 않거나 조회 권한이 없을 수 있습니다.';
	@override String get invalidTitle => '일시적으로 볼 수 없음';
	@override String get keepRecordingLocal => '나중에 처리, 기기에 보관';
	@override String get listTitle => '대면 채팅 기록';
	@override String get loadFailedAction => '재시도';
	@override String get loadFailedTitle => '기록을 불러오지 못했습니다';
	@override String get localDraftBadge => '기기 초안';
	@override String get markDefaultText => '수동 하이라이트';
	@override String get markPillPrefix => '하이라이트';
	@override String maxDurationHint({required Object minutes}) => '녹음 1회 최대 ${minutes}분';
	@override String get micDeniedMessage => '대면 채팅 기록은 현장 소리를 녹음하기 위해 마이크 사용이 필요합니다. 현재 권한이 거부되어 있습니다. 재시도하거나 시스템 설정에서 켜주세요.';
	@override String get micDeniedTitle => '마이크 권한 필요';
	@override String get micOpenSettings => '설정으로 이동';
	@override String get micRetry => '재시도';
	@override String get microphoneStopUnconfirmed => '녹음 중지가 아직 확인되지 않았습니다. 중지를 재시도해 주세요. 계속 실패하면 앱을 종료하고 시스템 마이크 표시를 확인해 주세요.';
	@override String get moreActionsCancel => '취소';
	@override String get moreActionsTitle => '더보기';
	@override String get notesCancel => '취소';
	@override String get notesConflictHint => '메모가 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요. 현재 입력은 유지됩니다.';
	@override String get notesEditAction => '편집';
	@override String get notesEmpty => '추가 메모 없음';
	@override String get notesFailedHint => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 현재 입력은 유지됩니다.';
	@override String get notesPlaceholder => '회의 결론, 배경 정보 등을 보충하세요';
	@override String get notesReadonlyHint => '기록과 함께 공유되며 현재 읽기 전용입니다.';
	@override String get notesSave => '메모 저장';
	@override String get notesSavedHint => '메모가 저장되었습니다';
	@override String get notesSharedHint => '기록과 함께 공유되며 이 기록을 볼 수 있는 모든 사람이 볼 수 있습니다.';
	@override String get notesTitle => '공유 추가 메모';
	@override String get noticeCheckbox => '이번 녹음과 그 처리 방식을 현장 참여자에게 고지했습니다';
	@override String get noticeHint => '녹음 시작 전 고지 완료를 먼저 확인해야 합니다';
	@override String get notificationRequiredMessage => '백그라운드 녹음 가시성을 유지하려면 앱 알림을 허용하고 시스템 설정에서 녹음 알림 채널을 켜주세요. 켠 후 이 페이지로 돌아와 재시도해 주세요. 이번 녹음은 아직 시작되지 않았습니다.';
	@override String get notificationRequiredTitle => '녹음 알림 켜기';
	@override String get openNotificationSettings => '알림 설정으로 이동';
	@override String get participantsAddGuest => '게스트 추가';
	@override String get participantsConflict => '명단이 업데이트되어 최신 내용으로 갱신되었습니다. 확인 후 다시 편집해 주세요.';
	@override String get participantsGuestLabel => '게스트 이름 또는 태그';
	@override String get participantsInfoHint => '참여자는 실제 참석자 기록에만 사용되며 기록을 자동 공유하지 않고 발언자 확인을 의미하지도 않습니다.';
	@override String get participantsInvalid => '최대 100명까지 선택하세요. 게스트 태그는 1–120자이며 중복되지 않아야 합니다. 구성원 자격은 변경되었을 수 있으니 명단을 확인해 주세요.';
	@override String get participantsNoResults => '일치하는 연락처나 동료가 없습니다. 검색해 보세요.';
	@override String get participantsRemove => '참여자 제거';
	@override String get participantsSaveFailed => '저장 결과를 확인하지 못했습니다. 현재 선택은 유지됩니다. 재시도하거나 새로고침해 주세요.';
	@override String get playbackPauseLabel => '일시정지';
	@override String get playbackPlayLabel => '재생';
	@override String playbackProgressLabel({required Object position, required Object duration}) => '재생 진행 ${position} / ${duration}';
	@override String get playbackTicketFailed => '재생 세션을 사용할 수 없습니다. 재시도할 수 있습니다';
	@override String get playbackUnavailable => '현재 재생 권한이 없습니다';
	@override String get prepareTitle => '대면 채팅 기록 만들기';
	@override String get processingReasonLoadFailed => '처리 능력을 가져오지 못해 이번에는 녹음만으로 처리합니다.';
	@override String get processingReasonQuota => '전사 할당량을 일시적으로 사용할 수 없어 이번에는 녹음만 저장합니다. 녹음에는 영향이 없습니다.';
	@override String get processingReasonUnavailable => '현재 인스턴스에는 전사 서비스가 설정되지 않아 이번에는 녹음만 저장합니다.';
	@override String get processingRecordOnly => '녹음만';
	@override String get processingRecordOnlyHint => '녹음만 저장하며 언제든 다시 들을 수 있습니다. 회의 후 상세 페이지에서 전사로 업그레이드할 수 있습니다.';
	@override String get processingRecoveryHint => '처리 고지 또는 프로세서 설정이 업데이트되었습니다. 확인 후 아래 현재 버전으로 업로드하고 처음 선택한 처리 방식을 실행합니다. 녹음 시점의 과거 고지는 변경되지 않습니다.';
	@override String get processingRecoveryTitle => '녹음 처리 확인';
	@override String get processingRecoveryUnavailable => '현재 프로세서를 사용할 수 없습니다. 녹음은 기기에 보관되며 복구 후 다시 업로드할 수 있습니다.';
	@override String get processingSectionTitle => '처리 방식';
	@override String get processingSummarize => '전사 + 요약';
	@override String get processingTranscribe => '텍스트 전사';
	@override String get recordingUnavailableMessage => '종료되지 않은 녹음, 마이크 권한, 기기 저장 공간을 확인해 주세요. 초안과 기존 분할 데이터는 유지됩니다.';
	@override String get recordingUnavailableTitle => '일시적으로 녹음을 시작할 수 없음';
	@override String get resultBack => '뒤로';
	@override String get retentionPolicyLabel => '보존 기간';
	@override String get retryRecordingUpload => '업로드 재시도';
	@override String get returnToPlayback => '재생 위치로 돌아가기';
	@override String get roleEditor => '편집자';
	@override String get roleEditorHint => '원문과 발언자 교정, 공유 메모 편집이 가능합니다. 공유와 삭제는 작성자가 관리합니다.';
	@override String get roleOwner => '작성자';
	@override String get roleViewer => '독자';
	@override String get saveLocationEmpty => '선택 가능한 저장 위치가 없습니다';
	@override String get saveLocationOrgSection => '권한 있는 기업';
	@override String get saveLocationPersonalSection => '개인';
	@override String get saveLocationTitle => '저장 위치';
	@override String get saveLocationWorkspaceOptional => '워크스페이스 지정 안 함';
	@override String get saveToChangeAction => '변경';
	@override String get saveToSectionTitle => '저장 위치';
	@override String get searchHint => '대면 채팅 기록 검색';
	@override String get segmentAdoptServer => '서버 원고 채택';
	@override String get segmentConflictBody => '입력은 유지됩니다. 서버 최신 원고와 비교한 뒤 다시 제출할 수 있습니다. 저장 시에는 입력이 우선합니다.';
	@override String get segmentConflictTitle => '버전 충돌: 원문이 다른 사람에 의해 수정됨';
	@override String get segmentEditLabel => '텍스트 교정';
	@override String get segmentEditPlaceholder => '전사 텍스트 수정';
	@override String get segmentEditTitle => '구간 교정';
	@override String get segmentHumanEditedPill => '수동 수정';
	@override String segmentListenLabel({required Object time}) => '${time} 다시 듣기';
	@override String get segmentOriginalLabel => '원고';
	@override String get segmentResubmit => '다시 제출';
	@override String segmentRowSemanticLabel({required Object speaker, required Object time}) => '${speaker}의 ${time} 발언';
	@override String get segmentSave => '교정 저장';
	@override String get segmentSaveFailed => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 입력은 유지됩니다.';
	@override String segmentTimeLabel({required Object time}) => '시점 ${time}';
	@override String get shareAddEntryOrg => '동료 추가';
	@override String get shareAddEntryPersonal => '연락처 추가';
	@override String get shareAddHintOrg => '현재 기업에서 워크스페이스 권한을 만족하는 동료를 승인할 수 있습니다';
	@override String get shareAddHintPersonal => '기존 연락처를 승인할 수 있습니다';
	@override String get shareAllowExportPill => '내보내기 가능';
	@override String get shareCardSendCancelled => '전송이 취소되었습니다. 새 카드는 전송되지 않았습니다.';
	@override String get shareCardSendFailed => '전송에 실패했습니다. 재시도할 수 있습니다';
	@override String get shareCardSendPending => '전송 대기열에 추가되었고 서버 확인을 기다리고 있습니다. 대화에서 확인해 주세요. 재시도해도 메시지가 중복 생성되지 않습니다.';
	@override String get shareCardSenderUnavailable => '일시적으로 대화 선택기를 열 수 없습니다. 돌아간 후 재시도해 주세요.';
	@override String get shareCardSending => '처리 중…';
	@override String get shareCardSent => '카드가 전송되었습니다(예시)';
	@override String get shareConflictHint => '승인이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 재시도해 주세요.';
	@override String get shareEditorCannotManageAcl => '편집자는 공유 권한 관리나 기록 삭제를 할 수 없습니다. 조정이 필요하면 작성자에게 문의해 주세요.';
	@override String get shareEmptyBody => '이 기록은 기본적으로 나만 볼 수 있습니다. 명시적으로 승인해야 상대가 보고 다시 들을 수 있습니다.';
	@override String get shareEmptyTitle => '아직 아무도 승인하지 않음';
	@override String shareExpiresPill({required Object date}) => '유효 기간: ${date}';
	@override String get shareGrantEditAction => '편집';
	@override String get shareGrantRevokeAction => '취소';
	@override String get shareGrantRoleEditor => '교정·편집 가능';
	@override String get shareGrantRoleViewer => '보기·재청취 가능';
	@override String get shareManageTitle => '공유 관리';
	@override String get shareMyPermissionNone => '현재 이 기록의 승인 정보가 없습니다. 공유는 작성자가 관리합니다.';
	@override String get shareMyPermissionReadonly => '이 기록을 보고 다시 들을 수 있습니다. 공유 권한은 작성자가 관리합니다.';
	@override String get shareMyPermissionTitle => '내 권한';
	@override String get shareOwnerRowHint => '작성자는 항상 보기와 공유 관리가 가능합니다';
	@override String get shareOwnerRowLabel => '나 · 작성자';
	@override String get shareRevokeConfirmAction => '취소';
	@override String get shareRevokeConfirmBody => '원래 기록에 더 이상 접근할 수 없게 됩니다. 내보내거나 저장한 사본은 회수할 수 없습니다.';
	@override String shareRevokeConfirmTitle({required Object name}) => '${name}의 접근 권한을 취소할까요?';
	@override String get shareRevokeFailedBody => '취소에 실패했습니다. 잠시 후 다시 시도해 주세요.';
	@override String get shareRevokeFailedTitle => '취소하지 못했습니다';
	@override String get shareRosterSectionTitle => '볼 수 있는 사람';
	@override String get shareSaveFeedback => '권한이 저장되었습니다';
	@override String get shareSendCard => '카드 보내기';
	@override String get shareSendCardHint => '대면 채팅 기록 카드를 생성해 동료에게 보냅니다. 상대는 자신의 권한으로 봅니다.';
	@override String get shareSendNeedsGrant => '먼저 승인을 추가해야 공유 카드를 보낼 수 있습니다.';
	@override String shareVisibilityOfRecord({required Object visibility}) => '현재 기록 공개 범위: ${visibility}';
	@override String get shareVisibilityOwnerOnly => '나만 보기';
	@override String get shareVisibilitySectionTitle => '현재 공개 범위';
	@override String shareVisibilityShared({required Object count}) => '${count}명에게 공유됨';
	@override String get speakerAnonymousPill => '익명';
	@override String get speakerAudition => '구간 미리듣기';
	@override String get speakerClaimConflict => '이 화자는 다른 사람이 이미 인증 주장했습니다. 작성자가 수동으로 수정해 주세요.';
	@override String get speakerClaimSelf => '내가 이 화자임';
	@override String get speakerDirectoryUnavailable => '참여자 디렉터리 미연동으로 현재 동료를 선택할 수 없습니다. 표시 이름을 먼저 설정할 수 있습니다.';
	@override String get speakerManualPill => '수동 표시';
	@override String get speakerMarkColleague => '동료로 표시';
	@override String get speakerSelfClaimPill => '본인 인증됨';
	@override String get speakerSetName => '표시 이름 설정';
	@override String get speakerSetNameConfirm => '저장';
	@override String get speakerSetNameTitle => '표시 이름 설정';
	@override String get speakerSourceHint => '이 서명은 수동 표시 또는 본인 주장이며 신원 인증이 아닙니다.';
	@override String get speakerUnknown => '알 수 없는 화자';
	@override String get speakersEntry => '발언자 교정';
	@override String get speakersScopeHint => '화자 설정은 이 기록에만 적용됩니다. 수동 표시는 본인 인증이 아니며 성문 프로필도 만들지 않습니다.';
	@override String get speakersTitle => '발언자 교정';
	@override String get startRecording => '녹음 시작';
	@override String get statusAssembling => '오디오 결합 중';
	@override String get statusNoSpeech => '전사 가능한 음성 없음';
	@override String get statusRecordOnly => '녹음만';
	@override String get statusRecording => '녹음 중';
	@override String get statusTranscribeFailed => '전사 실패, 녹음은 계속 들을 수 있음';
	@override String get statusTranscribeQueued => '전사 대기 중';
	@override String get statusTranscribeReady => '전사 완료';
	@override String get statusTranscribeRunning => '전사 중';
	@override String get statusUploadFailed => '업로드 실패, 재시도 가능';
	@override String get statusUploading => '업로드 중';
	@override String get statusVerifying => '업로드 검증 중';
	@override String get summaryActionsTitle => '할 일 초안';
	@override String get summaryAssigneeUnset => '담당자 미정';
	@override String get summaryDecisionsTitle => '논의 사항';
	@override String get summaryDraftBadge => 'AI 정리 초안 · 사용 전 확인하세요';
	@override String get summaryFailed => '요약 생성에 실패했습니다. 잠시 후 다시 시도해 주세요.';
	@override String get summaryJumpToSource => '원문 출처 보기';
	@override String get summaryNoSource => '원문이 아직 없어 요약을 생성할 수 없습니다.';
	@override String get summaryNotGenerated => '원문은 생성되었으나 요약이 요청되지 않았습니다.';
	@override String get summaryQueued => '요약이 대기 중입니다. 생성 후 표시됩니다.';
	@override String get summaryRunning => '요약 정리 중. 생성 후 표시됩니다.';
	@override String get summarySectionTitle => '요약';
	@override String get summaryStaleBanner => '원문 또는 서명이 업데이트되어 요약이 오래되었을 수 있습니다';
	@override String get summaryUnavailable => '현재 인스턴스에는 요약 서비스가 설정되지 않았습니다.';
	@override String get tabSummary => '요약';
	@override String get tabTranscript => '원문';
	@override String get transcriptEmpty => '원문 구간이 없습니다';
	@override String transcriptHitCount({required Object count}) => '${count}곳 일치. 시점을 눌러 재생 위치로 이동';
	@override String get transcriptNoHit => '일치하는 구간 없음';
	@override String get transcriptSearchHint => '원문 키워드 검색';
	@override String get transferBackToDetail => '상세로 돌아가기';
	@override String get transferCandidateEmpty => '조건을 만족하는 후보 동료가 없습니다';
	@override String get transferCandidateHint => '후보는 현재 기업에서 워크스페이스 권한을 만족하는 동료입니다. 최종 자격은 서버가 판정합니다.';
	@override String get transferCandidateSectionTitle => '새 책임자 선택';
	@override String get transferConfirmAction => '이관 확인';
	@override String get transferConfirmKeepOff => '이관 후 조회 권한이 유지되지 않으며 이 기록을 관리할 수도 없습니다.';
	@override String get transferConfirmKeepOn => '이관 후에도 조회 권한은 유지되지만 관리 권한은 새 책임자에게 이전됩니다.';
	@override String transferConfirmTarget({required Object name}) => '관리 책임을 이관합니다: ${name}';
	@override String get transferConfirmTitle => '관리 책임을 이관할까요?';
	@override String get transferConflictHint => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 재시도해 주세요.';
	@override String get transferCreatedByHint => '작성자 기록은 변경되지 않습니다. 이 동작은 공유 권한과 독립적입니다.';
	@override String get transferFailedBody => '이관에 실패했습니다. 잠시 후 다시 시도해 주세요.';
	@override String get transferKeepDefaultHint => '기본값은 미유지입니다: 이관 후 이 기록에 더 이상 접근할 수 없습니다.';
	@override String get transferKeepOnHint => '유지하면 계속 보고 다시 들을 수 있지만 공유와 삭제는 새 책임자가 관리합니다.';
	@override String get transferKeepSectionTitle => '이전 책임자 접근';
	@override String get transferKeepViewer => '이관 후 내 조회 권한 유지';
	@override String get transferOnlyOwner => '현재 관리 책임자만 관리 책임을 이관할 수 있습니다.';
	@override String get transferPersonalUnsupported => '개인 기록은 현재 관리 책임 이관을 지원하지 않습니다.';
	@override String get transferScopeHint => '이관은 관리 책임자만 변경합니다. 기록 귀속(기업과 워크스페이스)은 변경되지 않습니다.';
	@override String get transferSubmit => '관리 책임 이관';
	@override String get transferSubmitting => '이관 중…';
	@override String get transferSuccessKeptAccess => '조회 권한은 계속 유지됩니다. 공유 관리는 새 책임자가 담당합니다.';
	@override String transferSuccessOwner({required Object name}) => '새 책임자: ${name}';
	@override String get transferSuccessScopeUnchanged => '기록 귀속은 변경되지 않았습니다(기업과 워크스페이스 불변).';
	@override String get transferSuccessTitle => '관리 책임이 이관되었습니다';
	@override String get transferTitle => '관리 책임 이관';
	@override String get untitledRecord => '제목 없는 기록';
	@override String get uploadNoticeHint => '현재 녹음 고지를 확인해 주세요. 이번 확인은 지금 업로드에 사용됩니다. 녹음 시작 시점의 과거 확인을 다시 쓰지 않으며 저장 공간도 변경하지 않습니다.';
	@override String get uploadNoticeTitle => '업로드 전 확인';
	@override String get uploadRecording => '녹음 업로드';
	@override String get visibilityOwnerOnly => '나만 보기';
	@override String get visibilityShared => '공유됨';
}

// Path: welcome
class _Translations$welcome$ko_KR extends Translations$welcome$zh_CN {
	_Translations$welcome$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get step1Title => '간단한 연결';
	@override String get step1Desc => '원활한 소통의 즐거움을 경험해 보세요. 언제 어디서든.';
	@override String get step2Title => '안전하고 개인적인';
	@override String get step2Desc => '엔드투엔드 암호화 당신의 개인 순간을 완벽하게 보호합니다.';
	@override String get step3Title => '탐색할 준비가 되셨나요?';
	@override String get step3Desc => '활기찬 커뮤니티에 참여하세요. 대화를 시작해 보세요!';
	@override String get next => '다음';
	@override String get getStarted => '시작하기';
	@override String get skip => '건너뛰기';
}

// Path: workspace
class _Translations$workspace$ko_KR extends Translations$workspace$zh_CN {
	_Translations$workspace$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get navOverview => '개요';
	@override String get navProjects => '프로젝트';
	@override String get navChannels => '채널';
	@override String get navGroups => '그룹';
	@override String get pickerTitle => '내 워크스페이스';
	@override String get switchWorkspace => '워크스페이스 전환';
	@override String get pickerEmptyTitle => '아직 워크스페이스가 없습니다';
	@override String get pickerEmptySubtitle => '워크스페이스를 만들어 3분 만에 팀 협업을 시작하세요(Announcements 채널과 General 그룹이 자동 생성됩니다)';
	@override String get archivedBadge => '보관됨';
	@override String get emptyNoWorkspace => '먼저 워크스페이스를 선택하거나 만들어 주세요';
	@override String get experienceModePersonal => '개인';
	@override String get switchToPersonal => '개인으로 전환';
	@override String get createTitle => '워크스페이스 만들기';
	@override String get createDesc => '한 번에 자동 생성: 워크스페이스, 본인(Owner 워크스페이스 구성원 신분), Announcements 채널, General 그룹. 전부 성공하거나 전부 롤백됩니다.';
	@override String get createNameLabel => '워크스페이스 이름';
	@override String get createNameHint => '예: 공식 홈페이지 리뉴얼 팀';
	@override String get createNameRequired => '워크스페이스 이름은 필수입니다';
	@override String get createSubmit => '만들기';
	@override String get createEntry => '워크스페이스 만들기';
	@override String get createSuccess => '워크스페이스가 생성되었습니다';
	@override String get createIdempotentHit => '같은 이름의 워크스페이스가 이미 있습니다. 해당 워크스페이스로 이동합니다';
	@override String get createTemplateTitle => '자동 초기화 항목';
	@override String get createTemplateChannel => 'Announcements 채널(채널 게시자이자 구독자가 됩니다)';
	@override String get createTemplateGroup => 'General 그룹(그룹 구성원이 됩니다)';
	@override String get createTemplateOwner => '워크스페이스 Owner가 됩니다(워크스페이스 구성원)';
	@override String get overviewTitle => '개요';
	@override String get overviewResources => '리소스 요약';
	@override String get overviewPinnedContent => '채널 고정 콘텐츠';
	@override String get overviewPinnedEmpty => '채널에 고정된 콘텐츠가 없습니다. 그룹 공지는 여기에 집계되지 않습니다(그룹 공지는 각 그룹에 속함)';
	@override String get overviewRecentFiles => '최근 파일';
	@override String get overviewRecentFilesEmpty => '최근 업로드한 파일이 여기에 표시됩니다. 각 채널에서도 첨부파일을 볼 수 있습니다';
	@override String get membersTitle => '워크스페이스 구성원';
	@override String membersCountLabel({required Object count}) => '구성원 ${count}명';
	@override String get membersEmpty => '워크스페이스 구성원이 없습니다';
	@override String get membersEmptySubtitle => '가입한 사용자를 워크스페이스 구성원으로 초대하세요(Owner / Member / Guest)';
	@override String get membersViewAll => '전체 보기';
	@override String get projectsEmptyTitle => '아직 프로젝트가 없습니다';
	@override String get projectsEmptySubtitle => '프로젝트는 명확한 전달 목표를 추적합니다. 채널과 그룹만 있는 커뮤니티형 워크스페이스에서도 똑같이 적용됩니다';
	@override String get channelsEmptyTitle => '아직 워크스페이스 채널이 없습니다';
	@override String get channelsEmptySubtitle => '채널은 콘텐츠(공지/자료)를 지속적으로 게시하는 공간입니다. 토론은 그룹을 이용해 주세요';
	@override String channelTileSubtitle({required Object count}) => '구독자 ${count}명';
	@override String get channelDetailTitle => '채널';
	@override String get groupsEmptyTitle => '아직 참여한 워크스페이스 그룹이 없습니다';
	@override String get groupsEmptySubtitle => '그룹은 워크스페이스 안의 실시간 토론 공간입니다(유일한 채팅 창구)';
	@override String groupTileSubtitle({required Object count}) => '그룹 구성원 ${count}명';
	@override String get inviteTitle => '워크스페이스 구성원 초대';
	@override String get inviteDesc => '가입한 사용자만 초대할 수 있습니다. 워크스페이스 가입이 자동으로 그룹 가입이나 채널 구독으로 이어지지 않습니다. General 그룹에 동시 가입시키고 Announcements 채널 초대를 보낼 수 있습니다';
	@override String get inviteSearchHint => '사용자 이름 / 사용자 ID로 검색';
	@override String get inviteEntry => '워크스페이스 구성원 초대';
	@override String get inviteJoinGroupOption => 'General 그룹에 동시 가입(그룹 구성원이 됨)';
	@override String get inviteSubscribeChannelOption => 'Announcements 채널 초대 동시 발송';
	@override String get inviteOptionUnavailable => '해당 리소스를 찾을 수 없어 이 옵션을 사용할 수 없습니다';
	@override String get inviteSubmit => '초대 보내기';
	@override String get inviteResultsTitle => '결과(3개 독립)';
	@override String get inviteResultWorkspace => '워크스페이스 가입(워크스페이스 구성원이 됨)';
	@override String get inviteResultGroup => 'General 그룹 가입(그룹 구성원이 됨)';
	@override String get inviteResultChannel => 'Announcements 채널 초대 발송(수락 시 구독자가 됨)';
	@override String get resultIdle => '실행 안 함';
	@override String get resultRunning => '진행 중';
	@override String get resultSuccess => '성공';
	@override String get resultFailed => '실패';
	@override String get joinEntry => '워크스페이스 가입';
	@override String get joinByTeamCode => '팀 코드로 워크스페이스 참여';
	@override String get joinTitle => '워크스페이스 가입';
	@override String get joinDesc => '팀 코드를 입력하면 워크스페이스에 가입할 수 있습니다';
	@override String get joinCodeLabel => '팀 코드';
	@override String get joinCodeHint => '영문 대문자 또는 숫자 8자';
	@override String get joinSubmit => '가입';
	@override String joinSuccess({required Object name}) => '「${name}」에 가입했습니다';
	@override String get joinAlreadyMember => '이미 이 워크스페이스에 속해 있습니다';
	@override String get joinInvalidCode => '팀 코드가 잘못되었거나 만료되었습니다';
	@override String get joinExpiredCode => '팀 코드가 만료되었습니다';
	@override String get inviteCodeSectionTitle => '팀 코드 초대';
	@override String get inviteCodeGenerate => '팀 코드 생성';
	@override String get inviteCodeCopy => '복사';
	@override String get inviteCodeRevoke => '무효화';
	@override String inviteCodeExpiresAt({required Object expiresAt}) => '${expiresAt}까지 유효';
	@override String get roleOwner => 'Owner';
	@override String get roleMember => 'Member';
	@override String get roleGuest => 'Guest';
	@override String removeMemberTitle({required Object name}) => '워크스페이스 구성원 ${name} 제거';
	@override String get removeMemberDesc => '제거하면 해당 구성원의 워크스페이스 접근이 즉시 해제됩니다. 미완료 작업이나 담당 프로젝트가 남아 있으면 서버가 충돌 목록을 반환하며 이번 제거를 취소합니다';
	@override String get removeMemberConfirm => '제거 확인';
	@override String changeRoleTitle({required Object name}) => '${name}의 워크스페이스 역할 변경';
	@override String transferTitle({required Object name}) => '메인 Owner를 ${name}에게 이전';
	@override String get transferDesc => '이전 후 본인은 일반 워크스페이스 구성원(Member)이 되고 상대방이 전체 거버넌스 권한을 갖습니다';
	@override String get transferConfirm => '이전 확인';
	@override String get governanceTitle => '워크스페이스 거버넌스';
	@override String get brandingEntry => '브랜드 설정(이름 / Logo / 기본 색상)';
	@override String get archiveEntry => '워크스페이스 보관';
	@override String get restoreEntry => '워크스페이스 복원';
	@override String get archiveTitle => '워크스페이스 보관';
	@override String get archiveDesc => '보관 후 전원 읽기 전용이 됩니다(쓰기 작업은 서버에서 거부). 언제든지 복원할 수 있습니다';
	@override String get archiveConfirm => '보관 확인';
	@override String get restoreTitle => '워크스페이스 복원';
	@override String get restoreDesc => '복원 후 워크스페이스는 읽기/쓰기가 다시 활성화됩니다';
	@override String get restoreConfirm => '복원 확인';
	@override String get archivedBanner => '워크스페이스가 보관되었습니다: 콘텐츠는 볼 수 있지만 쓰기 작업은 비활성화됩니다. Owner는 구성원 페이지에서 복원할 수 있습니다';
	@override String get brandingTitle => '워크스페이스 브랜드';
	@override String get brandingNameLabel => '브랜드 이름';
	@override String get brandingLogoLabel => 'Logo 주소';
	@override String get brandingLogoHint => 'https://…(워크스페이스 Logo 이미지 주소)';
	@override String get brandingColorLabel => '기본 색상 primaryColor';
	@override String get brandingColorHint => '#2474E5';
	@override String get brandingColorHelper => '#RRGGBB / #AARRGGBB만 지원합니다. 잘못된 값은 기본 테마 색상으로 대체됩니다';
	@override String get brandingColorInvalid => '기본 색상 형식이 잘못되었습니다. #RRGGBB / #AARRGGBB만 지원합니다';
	@override String get brandingSaved => '브랜드 설정이 저장되었습니다';
	@override String get brandingPreview => '기본 색상 미리보기';
	@override String get brandingPreviewApplied => '현재 기본 색상은 워크스페이스 안에서 적용됩니다';
	@override String get brandingPreviewFallback => '설정되지 않았거나 잘못된 값이면 기본 테마 색상을 사용합니다';
	@override String get projectCreateEntry => '새 프로젝트';
	@override String get projectCreateTitle => '새 프로젝트';
	@override String get projectNameLabel => '프로젝트 이름';
	@override String get projectNameHint => '예: 공식 홈페이지 리뉴얼';
	@override String get projectNameRequired => '프로젝트 이름은 필수입니다';
	@override String get projectDescLabel => '프로젝트 설명(선택)';
	@override String get projectDescHint => '이 프로젝트로 무엇을 전달하나요?';
	@override String get projectSubmit => '만들기';
	@override String get projectCreateSuccess => '프로젝트가 생성되었습니다';
	@override String get projectDetailTitle => '프로젝트 상세';
	@override String get projectOwnerLabel => '담당자';
	@override String get projectStatusLabel => '상태';
	@override String get projectStatusActive => '진행 중';
	@override String get projectStatusDone => '완료됨';
	@override String get projectMarkDone => '완료로 표시';
	@override String get projectReopen => '프로젝트 다시 열기';
	@override String get projectStatusChanged => '프로젝트 상태가 업데이트되었습니다';
	@override String get projectTasksSection => '작업';
	@override String get taskNewEntry => '새 작업';
	@override String get taskFormCreateTitle => '새 작업';
	@override String get taskFormEditTitle => '작업 편집';
	@override String get taskTitleLabel => '작업 제목';
	@override String get taskTitleRequired => '작업 제목은 필수입니다';
	@override String get taskAssigneeLabel => '담당자(워크스페이스 구성원)';
	@override String get taskAssigneeNone => '지정 안 함';
	@override String get taskAssigneeRefresh => '담당자 후보 새로 고침';
	@override String get taskSubmitCreate => '작업 만들기';
	@override String get taskSubmitSave => '저장';
	@override String get taskCreatedToast => '작업이 생성되었습니다';
	@override String get taskExistingToast => '같은 제목의 작업이 이미 있습니다. 기존 작업을 그대로 사용합니다';
	@override String get taskUpdatedToast => '작업이 저장되었습니다';
	@override String get taskFilterAll => '전체';
	@override String get taskStatusTodo => '할 일';
	@override String get taskStatusDoing => '진행 중';
	@override String get taskStatusReview => '검토 중';
	@override String get taskStatusDone => '완료됨';
	@override String taskAdvanceTo({required Object status}) => '「${status}」 상태로 진행';
	@override String taskFallbackMenuTitle({required Object title}) => '${title} 상태로 되돌리기…';
	@override String taskStatusMovedToast({required Object status}) => '「${status}」 상태로 변경되었습니다';
	@override String get taskEmptyTitle => '아직 작업이 없습니다';
	@override String get taskEmptySubtitle => '4단계 상태로 실행을 추적합니다: 할 일 → 진행 중 → 검토 중 → 완료';
	@override String get projectsLoadMore => '더 로드';
	@override String get projectW2SectionTitle => '프로젝트 협업';
	@override String get projectMembersEntry => '구성원';
	@override String get projectMilestonesEntry => '마일스톤';
	@override String get projectChannelsEntry => '프로젝트 채널';
	@override String get projectInsightsEntry => '콘텐츠 집계';
	@override String get projectNoPermission => '권한 없음: 프로젝트 구성원, 프로젝트 담당자 또는 워크스페이스 Owner만 볼 수 있습니다';
	@override String get projectGuestReadonly => '게스트(Guest) 신분은 프로젝트가 읽기 전용입니다';
	@override String get projectLoadMore => '더 로드';
	@override String get projectMembersTitle => '프로젝트 구성원';
	@override String get projectMemberEmptyTitle => '아직 프로젝트 구성원이 없습니다';
	@override String get projectMemberEmptySubtitle => '프로젝트 담당자가 가입한 사용자를 이 프로젝트에 초대할 수 있습니다';
	@override String get projectMemberInviteTitle => '프로젝트 구성원 초대';
	@override String get projectMemberInviteFieldHint => '초대할 가입 사용자 ID';
	@override String get projectMemberInviteInvalidUid => '올바른 사용자 ID를 입력해 주세요';
	@override String get projectMemberInviteSubmit => '초대';
	@override String get projectMemberInviteSuccess => '프로젝트 구성원으로 추가되었습니다';
	@override String get projectMemberInviteExisting => '이 사용자는 이미 프로젝트 구성원입니다';
	@override String projectMemberRemoveConfirmTitle({required Object name}) => '프로젝트 구성원 ${name} 제거';
	@override String get projectMemberRemoveConfirmDesc => '제거 후 해당 사용자는 이 프로젝트 콘텐츠에 접근할 수 없습니다(다시 초대 가능)';
	@override String get projectMemberRemoveSubmit => '제거';
	@override String get projectMemberRemovedToast => '제거되었습니다';
	@override String get projectMemberAlreadyRemovedToast => '해당 사용자는 이미 프로젝트 구성원이 아닙니다';
	@override String projectMemberTransferTitle({required Object name}) => '${name}에게 프로젝트 담당자 이전';
	@override String get projectMemberTransferDesc => '이전 후 상대방이 이 프로젝트의 전체 관리 권한을 갖습니다';
	@override String get projectMemberTransferConfirm => '이전 확인';
	@override String get projectMemberTransferDoneToast => '프로젝트 담당자가 이전되었습니다';
	@override String get projectMilestonesTitle => '마일스톤';
	@override String get projectMilestoneEmptyTitle => '아직 마일스톤이 없습니다';
	@override String get projectMilestoneEmptySubtitle => '마일스톤으로 프로젝트의 핵심 지점을 표시합니다(계획됨 → 달성됨, 단방향)';
	@override String get projectMilestoneCreateTitle => '새 마일스톤';
	@override String get projectMilestoneNameLabel => '이름';
	@override String get projectMilestoneNameRequired => '마일스톤 이름은 필수입니다';
	@override String get projectMilestoneDueDateLabel => '마감일(YYYY-MM-DD, 선택)';
	@override String get projectMilestoneDueDateInvalid => '날짜 형식은 YYYY-MM-DD이어야 합니다';
	@override String get projectMilestoneCreateSubmit => '만들기';
	@override String get projectMilestoneCreatedToast => '마일스톤이 생성되었습니다';
	@override String get projectMilestoneFilterAll => '전체';
	@override String get projectMilestoneFilterPlanned => '계획됨';
	@override String get projectMilestoneFilterReached => '달성됨';
	@override String get projectMilestoneReach => '달성으로 표시';
	@override String get projectMilestoneReachedToast => '마일스톤이 달성되었습니다';
	@override String get projectMilestoneAlreadyReachedToast => '이 마일스톤은 이미 달성되었습니다';
	@override String get projectMilestoneReachedHint => '달성됨(되돌릴 수 없음)';
	@override String get projectMilestoneDueLabel => '마감';
	@override String get projectChannelsTitle => '프로젝트 채널';
	@override String get projectChannelEmptyTitle => '아직 연결된 채널이 없습니다';
	@override String get projectChannelEmptySubtitle => '워크스페이스 채널을 연결하면 고정 콘텐츠와 최근 게시물이 이 프로젝트에 집계됩니다';
	@override String get projectChannelLinkTitle => '연결할 채널 선택';
	@override String get projectChannelNoCandidate => '연결 가능한 후보 채널이 없습니다';
	@override String get projectChannelLinkedToast => '채널이 연결되었습니다';
	@override String get projectChannelLinkExistingToast => '이 채널은 이미 연결되어 있습니다';
	@override String projectChannelUnlinkTitle({required Object name}) => '${name} 연결 해제';
	@override String get projectChannelUnlinkDesc => '해제 후 해당 채널의 콘텐츠는 더 이상 이 프로젝트에 집계되지 않습니다';
	@override String get projectChannelUnlinkSubmit => '연결 해제';
	@override String get projectChannelUnlinkedToast => '연결이 해제되었습니다';
	@override String get projectInsightsTabPinned => '고정 메시지';
	@override String get projectInsightsTabResources => '리소스 링크';
	@override String get projectInsightsTabActivity => '프로젝트 활동';
	@override String get projectInsightsTabPosts => '관련 게시물';
	@override String get projectInsightsPinnedEmpty => '연결된 채널에 고정된 콘텐츠가 없습니다';
	@override String get projectInsightsResourcesEmpty => '프로젝트에 리소스 링크가 없습니다';
	@override String get projectInsightsActivityEmpty => '프로젝트에 활동이 없습니다';
	@override String get projectInsightsPostsEmpty => '연결된 채널에 게시물이 없습니다';
	@override String projectInsightsPostAuthor({required Object name}) => '${name} 게시';
	@override String get advancedFeatures => '고급 기능';
	@override String get assistantEntry => '스마트 어시스턴트';
	@override String get comingSoon => '곧 출시 예정';
	@override String get createOrJoinEnterprise => '기업 만들기 / 가입';
	@override String get featureComingSoon => '기능 개발 중';
	@override String get filterDm => '다이렉트 메시지';
	@override String get filterEdit => '편집';
	@override String get filterEmptyTitle => '일치하는 대화가 없습니다';
	@override String get filterExternalChat => '외부 채팅';
	@override String get filterFlagged => '표시됨';
	@override String get filterInternalChat => '내부 채팅';
	@override String get filterMentions => '멘션';
	@override String get filterUnread => '읽지 않음';
	@override String get filterUnreadEmptyTitle => '읽지 않은 대화가 없습니다';
	@override String get myCard => '내 명함';
	@override String get orgUnverified => '미인증';
	@override String get recordFaceChat => '대면 채팅 기록';
	@override String get smartSummary => '스마트 요약';
	@override String get tabSchedule => '일정';
	@override String get tabTodo => '할 일';
	@override String get takeABreak => '잠시 쉬어가세요';
	@override String get todoEmptyTitle => '할 일이 없습니다';
	@override String get contentProtectedPending => '콘텐츠가 일시적으로 숨겨져 있습니다. 재인증을 기다리는 중';
	@override String get contentProtectedRetry => '다시 인증';
	@override String get contentRevoked => '이 워크스페이스 콘텐츠에 대한 접근 권한이 없습니다';
}

// Path: account.alipaySim
class _Translations$account$alipaySim$ko_KR extends Translations$account$alipaySim$zh_CN {
	_Translations$account$alipaySim$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get selectMethod => '결제 수단 선택';
	@override String get confirmPay => '결제 확인';
	@override String get enterPassword => '결제 비밀번호를 입력해 주세요';
	@override String get alipaySuccess => '결제 성공';
	@override String get huabei => '후이베이 할부';
	@override String get energy => '결제 시 그린 에너지 5g 획득';
	@override String get storeName => '정보기술 플래그십 스토어';
	@override String get paymentAmount => '금액:';
	@override String get balanceSource => '계정 잔액';
}

// Path: chat.inbox
class _Translations$chat$inbox$ko_KR extends Translations$chat$inbox$zh_CN {
	_Translations$chat$inbox$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get filterDirect => '개인';
	@override String get searchHint => '이름 또는 최근 메시지 검색';
	@override String get searchHistory => '메시지 기록 검색';
	@override String get unreadEmpty => '읽지 않거나 처리 대기 중인 메시지가 없습니다';
	@override String get emptyFilter => '이 분류에 대화가 없습니다';
	@override String get clearFilters => '모든 메시지 보기';
	@override String get channelLoadFailed => '채널 메시지를 불러오지 못했습니다';
	@override String get notificationSettings => '알림 설정';
	@override String get channelOnly => '채널 화면에만 표시';
	@override String get channelOnlyDescription => '구독과 알림은 유지됩니다. 채널 화면에서 메시지 목록으로 복원할 수 있습니다.';
	@override String get restoreToInbox => '메시지 목록에 표시';
	@override String get actionFailed => '작업에 실패했습니다. 다시 시도해 주세요.';
	@override String get undo => '실행 취소';
	@override String get openChannels => '채널 열기';
	@override String get channelEmptyDescription => '채널 화면에서 구독 목록을 업데이트하거나 숨긴 채널을 복원하세요.';
}

// Path: customerService.governance
class _Translations$customerService$governance$ko_KR extends Translations$customerService$governance$zh_CN {
	_Translations$customerService$governance$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get actionDone => '작업이 적용되었습니다';
	@override String get actionFailed => '작업에 실패했습니다. 잠시 후 다시 시도해 주세요';
	@override String get errorForbidden => '거버넌스 권한 없음: 고객지원 거버넌스는 기업 owner/admin만 사용할 수 있습니다';
	@override String get errorLoadFailed => '불러오기 실패';
	@override String get errorNoDefaultWorkspace => '기업에 기본 워크스페이스가 설정되지 않아 거버넌스 범위를 정할 수 없습니다';
	@override String errorWithCode({required Object msg, required Object code}) => '${msg}(${code})';
	@override String get limitAdjustAction => '한도 조정';
	@override String get limitAdjustTitle => '상담원 석 한도 조정';
	@override String get limitAtCapacity => '한도 도달';
	@override String get limitCardTitle => '상담원 석 한도';
	@override String get limitClearAction => '한도 해제(무제한)';
	@override String get limitInputLabel => '석 상한(양의 정수, 비워 두면 무제한)';
	@override String get limitInvalidInput => '양의 정수를 입력해 주세요';
	@override String get limitSaved => '한도가 업데이트되었습니다';
	@override String get limitUnlimited => '무제한';
	@override String limitValueLabel({required Object used, required Object limit}) => '${used}/${limit} 석';
	@override String get resumeAction => '상담원 활성화';
	@override String get retry => '재시도';
	@override String get scopeNote => '이 페이지는 기업 거버넌스 화면(owner/admin)입니다. 서버의 403이 최종 권한 판정입니다.';
	@override String seatCapacityLabel({required Object active, required Object max}) => '${active}/${max} 세션';
	@override String get seatEnabledBadge => '활성';
	@override String seatIdentityLabel({required Object identity}) => '상담원 ${identity}';
	@override String seatLimitExceededHint({required Object used, required Object limit}) => '석 한도가 찼습니다: ${used}/${limit} 사용 중, 상담원을 추가할 수 없습니다(seat_limit_exceeded)';
	@override String get seatLoadMore => '더 불러오기';
	@override String get seatSuspendedBadge => '중지됨';
	@override String get seatsEmpty => '상담원 석이 없습니다';
	@override String get seatsSectionTitle => '상담원 석';
	@override String get suspendAction => '상담원 중지';
	@override String get suspendConfirmBody => '중지된 상담원은 새 세션을 받을 수 없습니다. 진행 중인 세션은 영향을 받지 않으며 언제든 다시 활성화할 수 있습니다.';
	@override String get suspendConfirmTitle => '이 상담원을 중지할까요?';
	@override String get title => '고객지원 거버넌스';
}

// Path: organization.common
class _Translations$organization$common$ko_KR extends Translations$organization$common$zh_CN {
	_Translations$organization$common$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get moreActions => '더보기';
	@override String get rename => '이름 바꾸기';
	@override String get close => '닫기';
	@override String get reload => '새로고침';
	@override String get createFailed => '생성 실패';
	@override String get addFailed => '추가 실패';
	@override String get confirmArchive => '보관 확인';
	@override String get forbidden403 => '이 작업을 수행할 권한이 없습니다(403)';
	@override String get noMembers => '멤버가 없습니다';
	@override String get targetUidHint => '상대 사용자 UID(숫자)';
	@override String get uidMustBePositive => '사용자 UID는 양의 정수여야 합니다';
	@override String get loading => '불러오는 중…';
	@override String get loadMore => '더 불러오기';
	@override String get orgStatusPending => '심사 중';
	@override String get orgStatusRejected => '심사 미통과';
}

// Path: organization.home
class _Translations$organization$home$ko_KR extends Translations$organization$home$zh_CN {
	_Translations$organization$home$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get createOrg => '기업 만들기';
	@override String get orgNameLabel => '기업 이름(1-200자)';
	@override String createFailedWith({required Object msg, required Object code}) => '생성 실패: ${msg} (${code})';
	@override String get createSubmittedPendingReview => '제출되었습니다. 운영 심사 대기 중이며, 심사가 통과되면 기업을 정상적으로 사용할 수 있습니다';
	@override String get tabOrg => '기업';
	@override String get myInvitations => '내 초대';
	@override String get emptyHint => '아직 가입한 기업이 없습니다\n아래로 당겨 새로고침하거나 오른쪽 위에서 만들어 보세요';
}

// Path: organization.detail
class _Translations$organization$detail$ko_KR extends Translations$organization$detail$zh_CN {
	_Translations$organization$detail$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get leaveOrg => '기업 나가기';
	@override String get leaveOrgBody => '나가면 기업의 연락처, 그룹, 채널 및 파일에 접근할 수 없습니다. 기업 파일은 유지됩니다. 다시 가입하려면 초대가 필요합니다.';
	@override String get leaveFailed => '나가기 실패';
	@override String get leaveOwnerHint => '나가기 전에 기업 소유권을 이전하세요';
	@override String get leaveCleanupFailed => '기업에서 나갔지만 기기 설정을 삭제하지 못했습니다. 다시 시작하고 선택한 공간을 확인하세요';
	@override String get title => '기업 상세';
	@override String get notFound => '기업을 찾을 수 없습니다';
	@override String get archiveOrg => '기업 보관';
	@override String get archiveConfirmBody => '보관하면 기업은 읽기 전용이 되며 모든 쓰기 작업은 fail-closed로 차단됩니다. 복원(restore)으로만 잠금 해제됩니다. 멤버와 데이터는 삭제되지 않습니다.';
	@override String get restoreOrg => '기업 복원';
	@override String get restoreConfirmBody => '복원하면 기업은 active 상태로 돌아가고 쓰기가 다시 열립니다.';
	@override String get confirmRestore => '복원 확인';
	@override String get restoreFailed => '복원 실패';
	@override String get archiveFailed => '보관 실패';
	@override String get renameOrgTitle => '기업 이름 변경';
	@override String get renameOrgLabel => '기업 이름(1-200자)';
	@override String get renameAction => '이름 변경';
	@override String get renameFailed => '이름 변경 실패';
	@override String get deletionPreflight => '계정 삭제 사전 점검';
	@override String get deletionPreflightDesc => '이 계정의 삭제를 막고 있는 의존 도메인을 확인합니다';
	@override String observedAt({required Object ts}) => '관찰 시각: ${ts}';
	@override String factDomains({required Object domains}) => '대상 의존 도메인: ${domains}';
	@override String get noBlockers => '차단 항목 없음';
	@override String get blockers => '차단 항목:';
	@override String get factUnavailable => '의존 도메인 사실을 사용할 수 없어 삭제 사전 점검이 거부되었습니다(fail-closed)';
	@override String preflightFailed({required Object msg, required Object code}) => '사전 점검 실패: ${msg} (${code})';
	@override String myRoleAndStatus({required Object role, required Object status}) => '내 역할: ${role} · 상태: ${status}';
	@override String get archivedBadge => '기업이 보관됨(읽기 전용)';
	@override String get archivedHint => '보관 중에는 모든 쓰기 작업이 거부되며 복원만 가능합니다';
	@override String defaultWsSet({required Object id}) => '기본 Workspace: ${id}';
	@override String get defaultWsUnset => '기본 Workspace: 미설정';
	@override String get defaultWsNote => '사실을 가리킬 뿐 어떠한 workspace 멤버십도 나타내지 않습니다';
	@override String get memberList => '멤버 목록';
	@override String get memberListRestricted => '멤버 목록(owner/admin만 볼 수 있음)';
	@override String get invitationManage => '초대 관리';
	@override String get invitationManageRestricted => '초대 관리(owner/admin만 가능)';
	@override String get deptEntry => '부서 목록';
	@override String get deptEntryRestricted => '부서 목록(관리 작업은 권한자만)';
	@override String get more => '더보기';
	@override String get archiveEntrySubtitle => '읽기 전용으로 전환, 언제든 복원 가능';
	@override String get restoreEntrySubtitle => 'active 상태로 복귀';
}

// Path: organization.members
class _Translations$organization$members$ko_KR extends Translations$organization$members$zh_CN {
	_Translations$organization$members$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '멤버';
	@override String loadMoreFailed({required Object err}) => '추가 불러오기 실패: ${err}';
	@override String get changeRole => '역할 변경';
	@override String changeRoleBody({required Object name, required Object from, required Object to}) => '‘${name}’의 역할을 ${from}에서 ${to}(으)로 변경합니다.';
	@override String get confirmChange => '변경 확인';
	@override String get changeRoleFailed => '역할 변경 실패';
	@override String get removeMember => '멤버 제거';
	@override String removeMemberBody({required Object name}) => '‘${name}’을(를) 이 기업에서 제거합니다. 계정 자체는 삭제되지 않습니다.';
	@override String get confirmRemove => '제거 확인';
	@override String get removeFailed => '제거 실패';
	@override String get transferOwner => '소유자 이전';
	@override String transferOwnerBody({required Object name}) => '기업에는 owner가 정확히 한 명 있습니다(C04): ‘${name}’을(를) 소유자로 지정합니다.\n당신은 일반 관리자/멤버로 강등됩니다. 이 작업은 기업 통제권에 직접 영향을 줍니다.';
	@override String get confirmTransfer => '이전 확인';
	@override String get transferFailed => '이전 실패';
	@override String get demoteToMember => '멤버로 강등';
	@override String get promoteToAdmin => '관리자로 승격';
	@override String transferOwnerTo({required Object name}) => '‘${name}’에게 소유자 이전';
	@override String get ownerCannotChangeHere => 'Owner는 여기서 변경할 수 없습니다. ‘소유자 이전’을 사용하세요';
	@override String get viewDetail => '프로필 보기';
	@override String get suspendMember => '멤버 일시 중지';
	@override String suspendBody({required Object name}) => '${name}의 이 기업 접근 권한을 일시 중지합니다(즉시 적용, 개인 계정 및 다른 기업에는 영향 없음). 언제든 복원할 수 있습니다.';
	@override String get confirmSuspend => '일시 중지 확인';
	@override String get suspendFailed => '일시 중지 실패';
	@override String get restoreMember => '멤버 복원';
	@override String restoreBody({required Object name}) => '${name}의 이 기업 접근 권한을 복원합니다.';
	@override String get confirmRestoreMember => '복원 확인';
	@override String get restoreFailed => '복원 실패';
	@override String get offboardMember => '퇴장(최종)';
	@override String offboardBody({required Object name}) => '${name}이(가) 이 기업에서 퇴장합니다: removed는 최종 상태이며 되돌릴 수 없습니다. 재가입에는 새로운 초대가 필요합니다.';
	@override String get confirmOffboard => '퇴장 확인';
	@override String get offboardFailed => '퇴장 실패';
	@override String get empty => '멤버가 없습니다';
}

// Path: organization.invitations
class _Translations$organization$invitations$ko_KR extends Translations$organization$invitations$zh_CN {
	_Translations$organization$invitations$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get inviteMember => '멤버 초대';
	@override String get invitationCreated => '초대가 생성되었습니다';
	@override String get tokenOnceNotice => '수령 토큰(token)은 이번 한 번만 표시됩니다. 지금 바로 복사해 상대에게 전달하세요:';
	@override String get tokenCopied => '토큰이 복사되었습니다';
	@override String get copyToken => '토큰 복사';
	@override String inviteFailed({required Object msg, required Object code}) => '초대 실패: ${msg} (${code})';
	@override String get acceptTitle => '초대 수락';
	@override String acceptBody({required Object orgId}) => '수락하면 기업 ${orgId}에 가입합니다.\n초대는 일회성이며 멤버십은 서버 기준을 따릅니다.';
	@override String get confirmAccept => '수락';
	@override String get acceptFailed => '수락 실패';
	@override String get rejectTitle => '초대 거절';
	@override String get rejectBody => '거절하면 초대는 종결 상태가 되어 다시 수락할 수 없습니다.';
	@override String get confirmReject => '거절 확인';
	@override String get rejectFailed => '거절 실패';
	@override String get revokeTitle => '초대 철회';
	@override String get revokeBody => '철회하면 초대는 종결 상태가 되어 대상 사용자가 토큰으로 수락할 수 없게 됩니다.';
	@override String get confirmRevoke => '철회 확인';
	@override String get revokeFailed => '철회 실패';
	@override String get myInvitations => '내 초대';
	@override String get manageInvitations => '초대 관리';
	@override String get createInvitation => '초대 만들기';
	@override String get empty => '초대가 없습니다';
	@override String get emptyRecord => '초대 기록이 없습니다';
	@override String orgLine({required Object orgId}) => '기업 ${orgId}';
	@override String invitationLine({required Object invitationId}) => '초대 ${invitationId}';
	@override String targetLine({required Object targetUserId, required Object subtitle}) => '대상 ${targetUserId} · ${subtitle}';
	@override String get acceptNotice => '초대를 탭하면 바로 수락할 수 있습니다(토큰 불필요).\n수락 후 멤버십은 서버 기준을 따릅니다.';
	@override String get revokeAction => '철회';
	@override String get acceptAction => '초대 수락';
	@override String get rejectAction => '거절';
}

// Path: organization.departments
class _Translations$organization$departments$ko_KR extends Translations$organization$departments$zh_CN {
	_Translations$organization$departments$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '부서 관리';
	@override String statusLine({required Object status}) => '상태: ${status}';
	@override String memberUidLine({required Object userId}) => '멤버 ${userId}';
	@override String get viewForbiddenDetail => '이 부서를 볼 권한이 없습니다(이 기업의 재직 멤버만 가능)';
	@override String get viewForbidden => '볼 권한이 없습니다(이 기업의 재직 멤버만 가능)';
	@override String loadFailedWith({required Object msg, required Object code}) => '부서 불러오기 실패: ${msg} (${code})';
	@override String loadFailed({required Object err}) => '부서 불러오기 실패: ${err}';
	@override String get createSubHere => '이 아래에 하위 부서 만들기';
	@override String get movePickParent => '이동(새 상위 부서 선택)';
	@override String get addMemberByUid => '멤버 추가(UID로)';
	@override String get archiveDept => '부서 보관';
	@override String get createRootDept => '루트 부서 만들기';
	@override String get deptNameLabel => '부서 이름';
	@override String createUnder({required Object parent}) => '‘${parent}’ 아래에 만들기';
	@override String get renameDept => '부서 이름 바꾸기';
	@override String get newNameLabel => '새 이름';
	@override String get renameFailed => '이름 바꾸기 실패';
	@override String get moveDept => '부서 이동';
	@override String get rootLevel => '기업 최상위';
	@override String get moveFailed => '이동 실패';
	@override String get addDeptMember => '부서 멤버 추가';
	@override String archiveConfirmBody({required Object name}) => '‘${name}’을(를) 보관하면 이 부서는 읽기 전용이 됩니다(멤버십은 유지).';
	@override String get archiveFailed => '보관 실패';
	@override String get emptyWithHint => '부서가 없습니다. 오른쪽 위에서 만들어 보세요';
	@override String get empty => '부서가 없습니다';
	@override String get emptySubtitle => '겸직 모델: 한 멤버가 여러 부서에 속할 수 있으며, 부서 멤버는 먼저 이 기업의 멤버여야 합니다.';
	@override String get casConflictHint => '부서가 동시에 수정되어 최신 부서 트리로 새로고침되었습니다. 다시 시도해 주세요.';
	@override String expandNode({required Object name}) => '"${name}" 펼치기';
	@override String collapseNode({required Object name}) => '"${name}" 접기';
	@override String removeMemberUid({required Object userId}) => '멤버 ${userId} 제거';
	@override String removeMemberConfirm({required Object userId, required Object name}) => '멤버 ${userId}를 "${name}"에서 제외합니다. 기업 멤버 자격과 다른 부서에서의 신분은 영향을 받지 않습니다(겸직 모델).';
	@override String get removeMemberFailed => '부서 멤버 제거 실패';
	@override String get confirmRemoveMember => '제거 확인';
	@override String setDeptAdmin({required Object userId}) => '${userId}을(를) 부서 관리자로 설정';
	@override String unsetDeptAdmin({required Object userId}) => '${userId}의 부서 관리자 해제';
	@override String get setAdminFailed => '부서 관리자 설정 실패';
	@override String get memberGovernActions => '멤버 거버넌스 작업';
}

// Path: organization.picker
class _Translations$organization$picker$ko_KR extends Translations$organization$picker$zh_CN {
	_Translations$organization$picker$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '기업 전환';
	@override String get switchEnterprise => '기업 전환';
	@override String get switchFailed => '전환 실패';
	@override String get switchFailedRecovered => '전환 실패, 이전 선택이 복원되었습니다';
	@override String get noneSelected => '선택된 기업 없음';
	@override String get emptyHint => '아직 가입한 기업이 없습니다.\n아래 "기업 가입"을 눌러 초대 코드를 입력하세요';
	@override String get joinEnterprise => '기업 가입';
	@override String get joinOrgIdLabel => '기업 ID';
	@override String get joinOrgIdHint => '기업 관리자에게 받으세요(숫자 ID)';
	@override String get joinOrgIdInvalid => '유효한 기업 ID를 입력하세요(숫자)';
	@override String get joinCodeLabel => '기업 초대 코드';
	@override String get joinSubmit => '가입';
	@override String get joinInvalidCode => '기업 초대 코드가 유효하지 않거나 취소되었습니다';
	@override String get joinExpiredCode => '기업 초대 코드가 만료되었습니다';
	@override String joinFailed({required Object msg}) => '가입 실패: ${msg}';
	@override String get joinScanQr => 'QR코드로 참여';
	@override String get joinCodeOnlyHint => '8자리 기업 초대 코드 입력';
	@override String get joinConfirmTitle => '참여 확인';
	@override String joinConfirmWith({required Object name}) => '"${name}"에 참여합니다';
	@override String joinConfirmWithRole({required Object role, required Object name}) => '${role} 자격으로 "${name}"에 참여하시겠습니까?';
	@override String get joinRoleMember => '일반 멤버';
	@override String get joinRoleAdmin => '관리자';
	@override String get joinConfirmSubmit => '참여 확인';
	@override String get joinBack => '뒤로';
	@override String get joinQrHint => '기업 초대 QR코드를 비춰주세요';
	@override String get joinQrInvalid => '유효한 기업 초대 QR코드가 아닙니다';
}

// Path: organization.inviteColleagues
class _Translations$organization$inviteColleagues$ko_KR extends Translations$organization$inviteColleagues$zh_CN {
	_Translations$organization$inviteColleagues$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '동료 초대';
	@override String get tabInvite => '초대';
	@override String get tabPossible => '가능한 동료';
	@override String get wechatInvite => '위챗으로 동료 초대';
	@override String get wechatInviteHint => '초대 코드를 위챗 친구에게 보내고 imboy에서 참여';
	@override String get faceToFace => '대면으로 동료 초대';
	@override String get faceToFaceHint => 'QR 코드 스캔 또는 초대 코드 입력으로 참여';
	@override String get fromWechatGroup => '위챗 그룹에서 추가';
	@override String get fromWechatGroupHint => '위챗 그룹에 초대 코드를 공유하여 동료 초대';
	@override String shareText({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}]에서 imboy로 초대합니다\n초대 코드: ${code} (7일간 유효)\n링크로 참여: ${inviteUrl}\nimboy 앱에서 \'주소록 → 기업 참여\'에 코드를 입력하세요';
	@override String get shareToWechat => '위챗에 초대 공유';
	@override String get copyInviteCode => '초대 코드 복사';
	@override String get codeValidityHint => '초대 코드는 7일간 유효하며, 재생성하면 기존 코드는 즉시 만료됩니다';
	@override String get possibleLoadFailed => '가능한 동료를 불러오지 못했습니다. 다시 시도하세요';
	@override String get revokeFailed => '철회에 실패했습니다. 잠시 후 다시 시도하세요';
	@override String get guideCodeMissing => '유효한 초대 코드가 없습니다. 먼저 기업 관리자에게 생성을 요청하세요';
	@override String get possibleEmptyCta => '동료 초대하러 가기';
	@override String get codeLoadFailed => '초대 코드를 불러오지 못했습니다. 다시 시도하세요';
	@override String get codeMissingHint => '유효한 초대 코드가 없습니다. 생성 후 공유하세요';
	@override String get generateCode => '초대 코드 생성';
	@override String get generateForbidden => '기업 관리자만 초대 코드를 생성할 수 있습니다';
	@override String get possibleEmpty => '참여 대기 중인 동료가 없습니다';
	@override String get possibleEmptyHint => '동료를 초대해 보세요';
	@override String invitedBy({required Object name}) => '${name} 초대';
	@override String invitedAt({required Object time}) => '${time}에 초대';
	@override String get revoke => '철회';
	@override String get revokeTitle => '초대 철회';
	@override String revokeBody({required Object name}) => '"${name}"님의 초대를 철회하시겠습니까?';
	@override String get revoked => '초대가 철회되었습니다';
	@override String get groupStep1 => '위챗 그룹에 초대 코드 공유';
	@override String get groupStep2 => '동료가 코드를 복사하고 imboy 앱을 엽니다';
	@override String get groupStep3 => '\'주소록 → 기업 참여\'에 코드를 입력하여 참여';
	@override String codeLabelWith({required Object code}) => '초대 코드: ${code}';
}

// Path: organization.inviteQr
class _Translations$organization$inviteQr$ko_KR extends Translations$organization$inviteQr$zh_CN {
	_Translations$organization$inviteQr$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get orgQrcode => '기업 QR 코드';
	@override String get title => '멤버 초대';
	@override String get entryHint => 'QR코드 또는 초대 코드를 보여주면 상대방이 스캔/입력으로 참여합니다';
	@override String get scanHint => '상대방이 imboy 스캐너로 이 코드를 스캔하면 기업에 참여합니다';
	@override String get codeLabel => '기업 초대 코드';
	@override String expiresWith({required Object date}) => '${date}까지 유효';
	@override String get generate => '초대 코드 생성';
	@override String get generateFirst => '활성 초대 코드가 없습니다. 생성 후 7일간 유효하며, 상대방은 스캔 또는 입력으로 참여할 수 있습니다.';
	@override String get regenerate => '재생성';
	@override String get regenerateTitle => '초대 코드를 재생성할까요?';
	@override String get regenerateBody => '기존 코드는 즉시 무효화되며, 공유된 QR코드와 코드를 더 이상 사용할 수 없습니다.';
	@override String get generateFailed => '초대 코드 생성에 실패했습니다. 잠시 후 다시 시도해주세요';
	@override String get loadFailed => '초대 코드를 불러오지 못했습니다';
	@override String get notAdmin => '기업 Owner/Admin만 초대 코드를 관리할 수 있습니다';
	@override String get copyCode => '코드 복사';
	@override String get copied => '초대 코드가 복사되었습니다';
	@override String get inviteDisabledPending => '기업이 심사 대기 중입니다. 심사가 통과된 후에만 멤버를 초대할 수 있습니다';
}

// Path: organization.directory
class _Translations$organization$directory$ko_KR extends Translations$organization$directory$zh_CN {
	_Translations$organization$directory$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get currentMembersSection => '직속 구성원';
	@override String get structureSection => '조직 구조';
	@override String get title => '디렉터리';
	@override String get deptSection => '부서';
	@override String get allMembersSection => '전체 멤버';
	@override String get membersRestricted => '전체 멤버 목록은 기업 관리자만 볼 수 있습니다. 부서를 펼쳐 해당 멤버를 확인하세요.';
	@override String get imProfileEntry => 'IM 프로필 보기';
	@override String get myDepartmentsSection => '내 부서';
	@override String get membersSection => '멤버';
	@override String memberCountWith({required Object count}) => '${count}명';
	@override String get searchHint => '부서 또는 멤버 검색';
	@override String get emptyDepartments => '하위 부서 없음';
	@override String get emptyMembers => '멤버 없음';
	@override String get emptySearch => '일치하는 결과 없음';
	@override String get switchVerifyFailed => '대상 기업을 사용할 수 없거나 이미 멤버가 아닙니다';
	@override String get switchShellFailed => '새 기업의 워크스페이스를 불러오지 못했습니다';
	@override String get inviteColleaguesRow => '동료 초대...';
	@override String memberTotal({required Object count}) => '총 ${count}명';
}

// Path: organization.memberDetail
class _Translations$organization$memberDetail$ko_KR extends Translations$organization$memberDetail$zh_CN {
	_Translations$organization$memberDetail$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get roleLabel => '기업 역할';
	@override String get roleRestricted => '기업 관리자만 볼 수 있습니다';
	@override String get accountLabel => '로그인 계정';
	@override String get joinedLabel => '가입 시간';
	@override String get workspacesTitle => '권한 있는 워크스페이스';
	@override String get workspacesEmpty => '이 멤버는 이 기업에 워크스페이스가 없습니다';
	@override String get workspacesFailed => '권한 있는 워크스페이스를 불러오지 못했습니다';
}

// Path: organization.manage
class _Translations$organization$manage$ko_KR extends Translations$organization$manage$zh_CN {
	_Translations$organization$manage$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get renameWorkspace => '워크스페이스 이름 변경';
	@override String renameWorkspaceTitle({required Object name}) => '"${name}" 이름 변경';
	@override String get wsMembersEntry => '멤버 관리';
	@override String get renameGroup => '이름 변경';
	@override String renameGroupTitle({required Object name}) => '"${name}" 이름 변경';
	@override String get groupGovernance => '멤버 및 역할';
	@override String get renameChannel => '이름 변경';
	@override String get channelAdmins => '관리자';
	@override String get channelSubscribersEntry => '구독자';
	@override String get entry => '기업 관리';
	@override String get entryRestricted => '기업 관리(관리자 전용)';
	@override String get title => '기업 관리';
	@override String get orgNotFound => '기업이 없거나 볼 권한이 없습니다';
	@override String roleLine({required Object role}) => '내 역할: ${role}';
	@override String get readOnlyHint => '기업 정보는 읽기 전용이며, 관리 작업은 소유자/관리자만 가능합니다';
	@override String get workspaceOwnerHint => '여기에는 본인이 소유한 워크스페이스만 표시됩니다. 기업 수준 작업(워크스페이스 생성, 기본 설정)은 기업 소유자 또는 관리자만 가능합니다.';
	@override String get forbiddenTitle => '관리 권한 없음';
	@override String get forbiddenBody => '기업 관리는 소유자와 관리자만 사용할 수 있습니다. 필요하면 관리자에게 역할 변경을 요청하세요.';
	@override String get workspaceSection => '워크스페이스';
	@override String get createWorkspace => '워크스페이스 만들기';
	@override String get workspaceNameHint => '워크스페이스 이름';
	@override String get workspaceEmpty => '워크스페이스가 없습니다';
	@override String get workspaceEmptyHint => '이 기업에서 아직 참여한 워크스페이스가 없습니다. 오른쪽 위에서 만들 수 있습니다.';
	@override String get workspaceScopeNote => '여기에는 이미 참여한 워크스페이스만 표시됩니다. 같은 기업이라도 참여하지 않은 워크스페이스는 나오지 않습니다.';
	@override String get defaultBadge => '기본 워크스페이스';
	@override String get notDefaultBadge => '기본 아님';
	@override String get archivedBadge => '보관됨';
	@override String get ownerBadge => '내가 소유자';
	@override String get memberBadge => '내가 멤버';
	@override String get setDefault => '기본 워크스페이스로 지정';
	@override String get archiveWorkspace => '워크스페이스 보관';
	@override String archiveWorkspaceTitle({required Object name}) => '「${name}」을(를) 보관할까요?';
	@override String get archiveWorkspaceBody => '보관하면 워크스페이스는 읽기 전용이 되고 하위 그룹과 채널도 쓰기가 중지됩니다. 기업 기본 워크스페이스라면 먼저 대체를 지정하세요. 보관은 되돌릴 수 있습니다.';
	@override String get restoreWorkspace => '워크스페이스 복원';
	@override String get resourceSection => '그룹과 채널';
	@override String get resourceNeedsWorkspace => '그룹과 채널을 관리하려면 먼저 워크스페이스가 필요합니다.';
	@override String resourceLoadFailed({required Object err}) => '불러오기 실패: ${err}';
	@override String get retry => '다시 시도';
	@override String get groupSection => '기업 그룹';
	@override String get createGroup => '그룹 만들기';
	@override String get creationRecoveryUnavailable => '생성 결과를 알 수 없습니다. 나중에 다시 시도하세요';
	@override String groupCreatedRenamePending({required Object gid}) => '그룹이 생성되었지만 (ID: ${gid}) 이름은 저장되지 않았습니다';
	@override String get groupNameHint => '그룹 이름';
	@override String get groupEmpty => '기업 그룹이 없습니다';
	@override String groupMembers({required Object count}) => '멤버 ${count}';
	@override String get dissolveGroup => '그룹 해산';
	@override String dissolveGroupTitle({required Object name}) => '「${name}」을(를) 해산할까요?';
	@override String get dissolveGroupBody => '해산은 되돌릴 수 없습니다. 멤버 관계는 종료되지만 과거 메시지와 감사 기록은 보존됩니다.';
	@override String get channelSection => '기업 채널';
	@override String get createChannel => '채널 만들기';
	@override String get channelNameHint => '채널 이름';
	@override String get channelPolicyNote => '기업 채널은 항상 무료·비공개입니다. 공개 탐색에 노출되지 않고 멤버는 워크스페이스를 통해 구독합니다.';
	@override String get channelEmpty => '기업 채널이 없습니다';
	@override String channelSubscribers({required Object count}) => '구독 ${count}';
	@override String get createChannelFailed => '채널 생성에 실패했습니다';
	@override String get archiveChannel => '채널 보관';
	@override String archiveChannelTitle({required Object name}) => '「${name}」을(를) 보관할까요?';
	@override String get archiveChannelBody => '보관하면 채널이 공개 영역에서 빠지고 멤버에게도 보이지 않습니다. 보관은 되돌릴 수 있습니다.';
	@override String get restoreChannel => '복원';
	@override String get archivedChannelSection => '보관된 채널';
}

// Path: organization.contactEntry
class _Translations$organization$contactEntry$ko_KR extends Translations$organization$contactEntry$zh_CN {
	_Translations$organization$contactEntry$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get browserEntry => '주소록 열기';
	@override String get loadFailed => '기업 정보를 불러오지 못했습니다';
}

// Path: organization.hub
class _Translations$organization$hub$ko_KR extends Translations$organization$hub$zh_CN {
	_Translations$organization$hub$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get sectionResources => '기업 리소스';
	@override String get sectionAdmin => '관리자 영역';
	@override String get zoneMembers => '멤버';
	@override String get zoneMembersDesc => '기업 주소록 · 부서별 탐색';
	@override String get zoneDepartments => '부서';
	@override String get zoneDepartmentsDesc => '부서 디렉터리와 계층';
	@override String get zoneGroups => '그룹';
	@override String get zoneGroupsDesc => '기업 그룹 · 기업 관리에서 보기';
	@override String get zoneChannels => '채널';
	@override String get zoneChannelsDesc => '기업 채널 · 기업 관리에서 보기';
	@override String get zoneTools => '도구';
	@override String get zoneToolsDesc => '워크스페이스 · 프로젝트 협업';
	@override String get zoneOrgTools => '엔터프라이즈 협업 도구';
	@override String get zoneOrgToolsDesc => '이 기업에서 승인된 워크스페이스 프로젝트와 작업';
	@override String get adminMembers => '멤버 관리';
	@override String get adminMembersDesc => '역할 조정 · 멤버 제거';
	@override String get adminInvitations => '초대 관리';
	@override String get adminInvitationsDesc => '초대 생성 및 철회';
	@override String get adminManage => '기업 관리';
	@override String get adminManageDesc => '워크스페이스 · 그룹 · 채널 관리';
	@override String get adminCsGovernance => '고객지원 거버넌스';
	@override String get adminCsGovernanceDesc => '석 한도 · 상담원 활성화/중지';
}

// Path: organization.wsMembers
class _Translations$organization$wsMembers$ko_KR extends Translations$organization$wsMembers$zh_CN {
	_Translations$organization$wsMembers$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String title({required Object ws}) => '워크스페이스 멤버 · ${ws}';
	@override String get invite => '멤버 초대';
	@override String get inviteHint => '기존 마법사에서 연락처를 선택해 초대(워크스페이스 소유자만)';
	@override String get readOnlyHint => '읽기 전용 보기입니다. 쓰기 작업은 워크스페이스 소유자만 가능합니다.';
	@override String memberCount({required Object count}) => '멤버 ${count}명';
	@override String get notFound => '워크스페이스가 없거나 조회 권한이 없습니다';
	@override String get roleOwner => '소유자';
	@override String get roleMember => '멤버';
	@override String get roleGuest => '게스트';
	@override String get changeRole => '역할 변경';
	@override String get setRoleMember => '멤버로 설정';
	@override String get setRoleGuest => '게스트로 설정';
	@override String get transferOwner => '소유자 이전';
	@override String transferOwnerTitle({required Object name}) => '"${name}"의 소유자를 이전할까요?';
	@override String get transferOwnerBody => '이전 후 더 이상 소유자가 아니며 관리 권한이 상대에게 이동합니다. 새 소유자는 다시 이전할 수 있습니다.';
	@override String get removeMember => '멤버 제거';
	@override String removeTitle({required Object name}) => '"${name}"을(를) 제거할까요?';
	@override String get removeBody => '멤버가 이 워크스페이스에서 나갑니다. 프로젝트 소유자이거나 미완료 작업이 있으면 서버가 거부하고 충돌 목록을 표시합니다.';
	@override String get archivedReadOnly => '워크스페이스가 보관 처리되었습니다. 관리 쓰기 작업이 서버에 의해 비활성화되었습니다.';
}

// Path: organization.tools
class _Translations$organization$tools$ko_KR extends Translations$organization$tools$zh_CN {
	_Translations$organization$tools$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get title => '엔터프라이즈 도구';
	@override String titleWithOrg({required Object name}) => '${name} · 엔터프라이즈 도구';
	@override String get scopeNote => '이 기업에서 가입한 워크스페이스와 해당 프로젝트만 표시됩니다. 작업과 마일스톤은 프로젝트 상세에 있습니다.';
	@override String get archivedNote => '기업이 보관 처리되었습니다. 도구 영역은 읽기 전용입니다.';
	@override String get workspaceEmpty => '가입한 워크스페이스 없음';
	@override String get workspaceEmptyHint => '같은 기업 내 가입하지 않은 워크스페이스는 여기에 나타나지 않습니다.';
	@override String projectCount({required Object count}) => '프로젝트 ${count}개';
	@override String get projectsEmpty => '프로젝트가 없습니다';
	@override String projectsError({required Object err}) => '프로젝트 로드 실패: ${err}';
	@override String get moreInWorkspaceShell => '모든 워크스페이스 탐색';
	@override String get moreInWorkspaceShellHint => '전역 워크스페이스 전환기 열기(기업 간).';
}

// Path: organization.chart
class _Translations$organization$chart$ko_KR extends Translations$organization$chart$zh_CN {
	_Translations$organization$chart$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get zoomIn => '확대';
	@override String get zoomOut => '축소';
	@override String get fit => '창에 맞추기';
	@override String get expand => '하위 부서 펼치기';
	@override String get collapse => '하위 부서 접기';
	@override String get gestureHint => '드래그하여 이동 · 핀치로 확대/축소';
	@override String directMembers({required Object count}) => '직속 ${count}명';
}

// Path: organization.experienceUi
class _Translations$organization$experienceUi$ko_KR extends Translations$organization$experienceUi$zh_CN {
	_Translations$organization$experienceUi$ko_KR._(TranslationsKoKr root) : this._root = root, super.internal(root);

	final TranslationsKoKr _root; // ignore: unused_field

	// Translations
	@override String get switchSpace => '스페이스 전환';
	@override String get personalSpace => '개인 스페이스';
	@override String get enterpriseSpaces => '기업 스페이스';
	@override String get currentSpace => '현재 스페이스';
	@override String get enterpriseInfo => '기업 정보';
	@override String get collaborationSpace => '협업 스페이스';
	@override String get groupContent => '그룹 콘텐츠';
	@override String get groupCollaboration => '그룹 협업';
	@override String get defaultWorkspace => '기본 워크스페이스';
	@override String get defaultAvailable => '설정됨';
	@override String get defaultUnknown => '일시적으로 가져올 수 없음';
	@override String get defaultHint => '해당 워크스페이스에 가입하면 이용할 수 있습니다. 기본 설정만으로는 접근 권한이 부여되지 않습니다.';
	@override String get accountCheck => '계정 삭제 전 확인';
	@override String workspaceContext({required Object name}) => '워크스페이스: ${name}';
	@override String get noIntro => '소개가 없습니다';
	@override String get cleanupRecordLabel => '기록';
	@override String get cleanupResourcesTruncated => '처음 20개만 표시됩니다. 처리 후 새로고침하여 나머지를 확인해 주세요.';
	@override String get openPersonalTalkRecords => '개인 대면 채팅 기록 보기';
	@override String get talkRecordCleanupPendingBody => '기록은 삭제되었으나 파일 정리가 완료되지 않았습니다. 실제 진행 상황을 볼 수 있습니다. 보존 규칙이나 처리 보호는 수동으로 건너뛸 수 없습니다.';
	@override String get talkRecordCleanupPendingTitle => '녹음 파일 정리 중';
	@override String get talkRecordOrganizationOwnerPendingBody => '먼저 기업 대면 채팅 기록의 관리 책임을 이관해 주세요. 이관해도 과거 신원 참조가 자동으로 해제되지는 않습니다.';
	@override String get talkRecordOrganizationOwnerPendingTitle => '기업 대면 채팅 기록 미이관';
	@override String get talkRecordPersonalPendingBody => '먼저 개인 대면 채팅 기록을 처리한 뒤 탈퇴 조건을 다시 확인해 주세요.';
	@override String get talkRecordPersonalPendingTitle => '개인 대면 채팅 기록 처리 필요';
	@override String get talkRecordRetainedIdentityPendingBody => '과거 기록이 이 신원을 참조하고 있어 현재 탈퇴를 완료할 수 없습니다. 기록 이관이 이 참조를 해제한다고 보장하지 않습니다.';
	@override String get talkRecordRetainedIdentityPendingTitle => '과거 신원 참조 확인 필요';
	@override String get unknownBlockerTitle => '처리할 항목이 더 있습니다';
	@override String get viewTalkRecordCleanup => '정리 진행 상황 보기';
}

/// The flat map containing all translations for locale <ko-KR>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsKoKr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'account.account' => '계정',
			'account.accountSecurity' => '계정 보안',
			'account.avatar' => '프로필 사진',
			'account.accountSecurityEnhance' => '계정 보안 강화',
			'account.bindMobile' => '휴대폰 번호 연결',
			'account.bindMobileFor' => '로그인, 비밀번호 찾기 및 중요 알림 수신에 사용',
			'account.linkEmail' => '이메일 연결',
			'account.linkEmailFor' => '로그인, 신원 확인 및 청구서 수신에 사용',
			'account.codeSentToEmail' => '인증 코드가 이메일로 전송되었습니다',
			'account.codeSentToMobile' => '인증 코드가 휴대폰으로 전송되었습니다',
			'account.currentDevice' => '현재 기기',
			'account.deviceAvailableSpace' => '기기 사용 가능 공간',
			'account.deviceList' => '기기 목록',
			'account.deviceName' => '기기 이름',
			'account.deviceType' => '기기 유형',
			'account.deviceUsedSpace' => '기기 사용 공간',
			'account.email' => '이메일',
			'account.forgotPassword' => '비밀번호를 잊으셨나요?',
			'account.gender' => '성별',
			'account.groupQrcode' => '그룹 QR코드',
			'account.hintLoginAccount' => '계정/이메일',
			'account.logOut' => '로그아웃',
			'account.areYouSureLogOut' => '로그아웃 하시겠습니까?',
			'account.login' => '로그인',
			'account.loginDeviceManagement' => '로그인 기기 관리',
			'account.loginEmail' => '로그인 이메일',
			'account.logoutAccount' => '계정 탈퇴',
			'account.mobile' => '휴대폰',
			'account.mobileQuickLogin' => '원클릭 로그인',
			'account.myAccount' => '내 계정',
			'account.myQrcode' => '내 QR코드',
			'account.newPassword' => '새 비밀번호',
			'account.newlyRegisteredPeople' => '새로 등록한 사람',
			'account.nickname' => '닉네임',
			'account.nicknameHint' => '닉네임을 입력해 주세요',
			'account.password' => '비밀번호',
			'account.recoverPassword' => '비밀번호 찾기',
			'account.birthday' => '생일',
			'account.region' => '지역',
			'account.retypePassword' => '비밀번호 재입력',
			'account.scanQrCode' => 'QR코드 스캔',
			'account.setNickname' => '닉네임 설정',
			'account.signature' => '개인 서명',
			'account.signup' => '회원가입',
			'account.sourceQrcode' => '스캔하여 추가',
			'account.changeEmail' => '이메일 변경',
			'account.bindEmail' => '이메일 연결',
			'account.currentEmail' => '현재 이메일',
			'account.setPassword' => '비밀번호 설정',
			'account.setLoginPassword' => '로그인 비밀번호 설정',
			'account.enhanceAccountSecurity' => '계정 보안 향상',
			'account.passwordLengthRequirement' => '비밀번호 길이는 4-32자입니다',
			'account.passwordMinLength' => ({required Object min}) => '비밀번호는 최소 ${min}자 이상이어야 합니다',
			'account.pleaseEnterPassword' => '비밀번호를 입력해 주세요',
			'account.changeMobile' => '휴대폰 번호 변경',
			'account.currentMobile' => '현재 휴대폰 번호',
			'account.newMobile' => '새 휴대폰 번호',
			'account.enterMobileHint' => '휴대폰 번호를 입력해 주세요',
			'account.privacyLogoutAccount' => '계정 탈퇴',
			'account.wallet' => '지갑',
			'account.changeLoginPassword' => '로그인 비밀번호 변경',
			'account.otherDevice' => '다른 기기',
			'account.loginPassword' => '로그인 비밀번호',
			'account.loginPasswordDesc' => 'IMBoy 계정 로그인에 사용',
			'account.oldPassword' => '기존 비밀번호',
			'account.enterOldPassword' => '기존 비밀번호를 입력해 주세요',
			'account.enterNewPassword' => '새 비밀번호를 입력해 주세요',
			'account.enterNewPasswordAgain' => '새 비밀번호를 다시 입력해 주세요',
			'account.myQRCode' => '내 QR코드',
			'account.profile' => '프로필',
			'account.setGender' => '성별 설정',
			'account.setBirthday' => '생일 설정',
			'account.nicknameRules' => '• 닉네임 길이: 2-24자 • 공백이나 이모지만 포함할 수 없습니다 • 민감 단어를 포함할 수 없습니다 • 변경 사항은 모든 채팅에 반영됩니다',
			'account.refreshDeviceKey' => '기기 키 새로고침',
			'account.refreshDeviceKeyHint' => '메시지를 복호화할 수 없을 때 이 버튼으로 키를 새로고침하세요',
			'account.refreshingDeviceKey' => '기기 키를 새로고침하는 중...',
			'account.deviceKeyRefreshed' => '기기 키가 새로고침되었습니다',
			'account.rechargeTitle' => '충전',
			'account.rechargeAmountHint' => '충전 금액을 입력하세요 (0.01위안~10000위안)',
			'account.rechargeAmountExample' => '예: 100',
			'account.e2eeDeviceIdLabel' => '기기 ID',
			'account.webQRLoginTitle' => 'QR 로그인',
			'account.webQRLoginHint' => 'ImBoy 모바일 앱으로 QR 코드를 스캔하세요',
			'account.webSwitchToPassword' => '계정 비밀번호로 로그인',
			'account.webPasswordLoginTitle' => '계정 로그인',
			'account.webAccountHint' => '계정/휴대폰번호/이메일을 입력하세요',
			'account.webPasswordHint' => '비밀번호를 입력하세요',
			'account.pleaseRelogin' => '다시 로그인해주세요',
			'account.otherLoginMethods' => '다른 로그인 방법',
			'account.logoutCancelRequest' => '탈퇴 신청 철회',
			'account.logoutCancelledNote' => '탈퇴 신청이 철회되었습니다',
			'account.logoutPendingBanner' => ({required Object date}) => '탈퇴 신청이 접수되었습니다. ${date}에 완료 예정',
			'account.logoutPendingHeader' => '탈퇴 신청 상태',
			'account.logoutRetainedHeader' => '데이터 보관 안내',
			'account.logoutRetainedNote' => '삭제 완료 후: 감사 로그와 재무 기록은 법에 따라 보관 및 익명화됩니다. 본인이 소유한 그룹/워크스페이스/채널은 후임 구성원에게 우선 이전됩니다',
			'account.payCancelled' => '결제가 취소되었습니다',
			'account.payMethodAlipay' => 'Alipay',
			'account.payMethodComingSoon' => '해당 결제 수단은 곧 지원될 예정입니다',
			'account.payMethodMock' => '모의 결제(개발 환경)',
			'account.payMethodTitle' => '결제 수단 선택',
			'account.payMethodWallet' => '지갑 잔액',
			'account.payMethodWechat' => 'WeChat Pay',
			'account.alipaySim.selectMethod' => '결제 수단 선택',
			'account.alipaySim.confirmPay' => '결제 확인',
			'account.alipaySim.enterPassword' => '결제 비밀번호를 입력해 주세요',
			'account.alipaySim.alipaySuccess' => '결제 성공',
			'account.alipaySim.huabei' => '후이베이 할부',
			'account.alipaySim.energy' => '결제 시 그린 에너지 5g 획득',
			'account.alipaySim.storeName' => '정보기술 플래그십 스토어',
			'account.alipaySim.paymentAmount' => '금액:',
			'account.alipaySim.balanceSource' => '계정 잔액',
			'account.bindAlipay' => 'Alipay 연동',
			'account.unbindAlipay' => '연동 해제',
			'account.confirmUnbindAlipay' => '연동 해제 확인',
			'account.loginHistoryTitle' => '로그인 기록',
			'account.loginHistorySelected' => ({required Object account}) => '선택한 계정: ${account}',
			'account.loginHistoryChooseToClear' => '데이터를 삭제할 저장된 계정을 선택하세요',
			'account.loginHistoryClear' => '선택한 계정의 기기 데이터 삭제',
			'account.loginHistoryClearTitle' => '이 계정의 기기 데이터를 삭제할까요?',
			'account.loginHistoryClearConfirm' => '삭제 확인',
			'account.loginHistoryClearBody' => ({required Object account}) => '이 기기에 저장된 “${account}” 계정의 모든 로컬 데이터를 삭제할까요? 삭제 후 다시 로그인해야 합니다. 서버의 계정과 데이터는 삭제되지 않습니다.',
			'account.loginHistoryClearFailed' => '삭제가 완료되지 않았습니다',
			'account.loginHistoryIdentityUnavailable' => '이 계정에 한 번 로그인한 후 로그아웃하고 다시 시도하세요. 이전 기록으로는 계정을 정확히 식별할 수 없어 데이터를 삭제하지 않았습니다.',
			'account.loginHistoryCleanupBusy' => '현재 계정에서 로그아웃하고 로그인 또는 삭제 작업이 끝난 후 다시 시도하세요.',
			'account.loginHistorySharedData' => '이 계정은 다른 로그인 환경과 로컬 데이터를 공유하므로 현재 별도로 삭제할 수 없습니다.',
			'account.loginHistoryOwnershipUnavailable' => '이 기기에 어느 계정의 것인지 확인할 수 없는 이전 버전의 공유 데이터가 있어 데이터를 삭제하지 않았습니다. 다른 계정에 영향을 주지 않도록 이전 데이터를 처리한 후 다시 시도하세요.',
			'account.switchAccount' => '계정 전환',
			'agent.plazaTitle' => 'AI 어시스턴트 광장',
			'agent.transparencyBanner' => '여기 있는 구성원은 모두 AI 어시스턴트이며 신원이 명확히 표시됩니다. 암호화 채팅에는 실제 사람만 있습니다.',
			'agent.searchHint' => '어시스턴트 검색',
			'agent.emptyTitle' => '아직 AI 어시스턴트가 없습니다. 나중에 다시 확인해 주세요.',
			'agent.searchEmpty' => '일치하는 어시스턴트가 없습니다',
			'agent.sendMessage' => '메시지 보내기',
			'agent.badgeAi' => 'AI',
			'agent.badgeOfficial' => '공식',
			'agent.badgeAiA11y' => 'AI 어시스턴트',
			'agent.badgeOfficialA11y' => '공식 계정',
			'agent.legacyBotGoPlaza' => '어시스턴트 광장으로 가기',
			'agent.legacyBotMigrated' => '이 봇 입구는 업그레이드되었습니다. AI 어시스턴트 광장에서 어시스턴트와 대화해 주세요',
			'agentTask.title' => 'AI 작업',
			'agentTask.working' => '실행 중',
			'agentTask.submitted' => '제출됨',
			'agentTask.progress' => '진행 중',
			'agentTask.completed' => '완료됨',
			'agentTask.failed' => '실행 실패',
			'agentTask.cancelled' => '취소됨',
			'agentTask.awaitingApproval' => '승인 대기 중',
			'agentTask.approve' => '승인',
			'agentTask.reject' => '거절',
			'appeal.title' => '조치 및 이의신청',
			'appeal.actionsSection' => '나에 대한 조치',
			'appeal.actionsEmpty' => '조치 기록이 없습니다',
			'appeal.appealsSection' => '내 이의신청',
			'appeal.appealsEmpty' => '이의신청 기록이 없습니다',
			'appeal.dialogTitle' => '이의신청 제출',
			'appeal.reasonPlaceholder' => '사유를 입력하세요 (필수)',
			'appeal.submit' => '제출',
			'appeal.submitFailed' => '제출 실패',
			'appeal.appealedTag' => '신청됨',
			'appeal.appealableTag' => '신청 가능',
			'appeal.actionWarning' => '경고',
			'appeal.actionGroupMute' => '그룹 음소거',
			'appeal.actionGroupKick' => '그룹 제외',
			'appeal.actionReject' => '콘텐츠 거부',
			'appeal.actionAccountRestrict' => '계정 제한',
			'appeal.actionContentRemoval' => '콘텐츠 삭제',
			'appeal.statusPending' => '검토 중',
			'appeal.statusAccepted' => '뒤집힘',
			'appeal.statusRejected' => '유지',
			'appeal.allClearTitle' => '정상',
			'appeal.allClearSubtitle' => '회원님에 대한 조치가 없으며 항소할 필요도 없습니다.',
			'attachmentManager.allChannels' => '모든 채널',
			'attachmentManager.allGroups' => '모든 그룹',
			'attachmentManager.allPeople' => '모든 업로더',
			'attachmentManager.cacheAction' => '임시 캐시 정리',
			'attachmentManager.cacheConfirmBody' => '임시 다운로드와 미리보기 캐시를 정리합니다. 채팅 기록, 암호화 키, 기업 클라우드 첨부 파일은 삭제되지 않습니다. 일부 콘텐츠는 다시 볼 때 다시 다운로드해야 합니다.',
			'attachmentManager.cacheConfirmTitle' => '임시 캐시를 정리할까요?',
			'attachmentManager.cacheFailed' => '캐시 정리에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'attachmentManager.centerHint' => '이 워크스페이스에서 볼 권한이 있는 그룹·채널·대면 채팅 첨부 파일을 검색합니다.',
			'attachmentManager.clearFilters' => '필터 지우기',
			'attachmentManager.clearFiltersAction' => '필터 지우기',
			'attachmentManager.dateRange' => '기간',
			'attachmentManager.emptyHint' => '키워드나 필터 조건을 바꿔 보세요',
			'attachmentManager.emptyLocal' => '이 기기에서 볼 수 있는 첨부 파일 없음',
			'attachmentManager.emptySearch' => '일치하는 첨부 파일을 찾지 못했습니다',
			'attachmentManager.enterpriseBoundary' => '「기업 보존」으로 표시된 첨부 파일은 기업 클라우드에 보존되며 기기 캐시나 채팅 기록 정리로 삭제되지 않습니다. 보기 권한은 원본 그룹·채널·대면 채팅 기록의 권한을 따릅니다.',
			'attachmentManager.enterpriseHint' => '현재 워크스페이스의 그룹을 선택해 클라우드 파일을 보세요.',
			'attachmentManager.enterpriseRetained' => '기업 보존',
			'attachmentManager.enterpriseTitle' => '기업 첨부 파일',
			'attachmentManager.enterpriseUnmanaged' => '보존 미등록',
			'attachmentManager.governanceAction' => '첨부 파일 거버넌스',
			'attachmentManager.governanceExtendAction' => '보존 연장',
			'attachmentManager.governanceExtendUntil' => '보존 연장 기한',
			'attachmentManager.governanceHoldAction' => '리걸 홀드 설정',
			'attachmentManager.governanceHoldReason' => '홀드 사유(최대 200자)',
			'attachmentManager.governancePhysicalPending' => '정리를 승인해도 파일이 삭제된 것은 아닙니다. 실제 진행 상황은 정리 상태에서 확인하세요.',
			'attachmentManager.governancePurgeAction' => '정리 승인',
			'attachmentManager.governancePurgeApproved' => '정리 승인됨',
			'attachmentManager.governancePurgeConfirm' => '이 첨부 파일 정리를 승인할까요? 승인 후에는 거버넌스 상태를 되돌릴 수 없습니다. 정리는 모든 참조·업로드·처리 보호 조건을 만족해야 진행됩니다.',
			'attachmentManager.governanceRefreshConflict' => '기록 버전이 변경되었습니다. 새로고침하여 확인한 후 다시 제출해 주세요.',
			'attachmentManager.governanceReleaseHoldAction' => '리걸 홀드 해제',
			'attachmentManager.groupSource' => '그룹 첨부 파일',
			'attachmentManager.loadFailed' => '첨부 파일을 불러오지 못했습니다. 재시도해 주세요',
			'attachmentManager.loadMore' => '더 불러오기',
			'attachmentManager.localOnly' => '기기 메시지 인덱스',
			'attachmentManager.moreFailed' => '더 불러오지 못했습니다. 잠시 후 재시도해 주세요.',
			'attachmentManager.openSource' => '원본 메시지 보기',
			'attachmentManager.organizationCenterHint' => '이 기업에서 볼 권한이 있는 첨부 파일을 검색합니다. 워크스페이스에 속하지 않은 대면 채팅 기록도 포함됩니다.',
			'attachmentManager.personSearch' => '업로더 이름·계정·번호',
			'attachmentManager.personalBoundary' => '기기에서 보인다고 클라우드 백업은 아닙니다. 캐시 정리는 메시지 인덱스를 유지합니다. 채팅 기록 삭제 후 자동 복원되지 않습니다. 암호화 콘텐츠에는 사용 가능한 키가 필요합니다.',
			'attachmentManager.personalHint' => '기기 채팅 기록에서 첨부 파일을 찾습니다. 파일을 누르면 원본 메시지로 돌아갑니다.',
			'attachmentManager.personalTitle' => '기기 첨부 파일',
			'attachmentManager.resultCount' => ({required Object count}) => '총 ${count}개의 첨부 파일',
			'attachmentManager.retryAction' => '재시도',
			'attachmentManager.searchGroupsHint' => '그룹 검색',
			'attachmentManager.searchHint' => '첨부 파일 이름 검색',
			'attachmentManager.selectChannelTitle' => '채널 선택',
			'attachmentManager.selectGroupTitle' => '그룹 선택',
			'attachmentManager.sourceAll' => '모든 출처',
			'attachmentManager.sourceChannels' => '채널',
			'attachmentManager.sourceGroups' => '그룹',
			'attachmentManager.sourceTalkRecords' => '대면 채팅 기록',
			'attachmentManager.storageHint' => '여기서는 기기 사용량을 관리합니다. 첨부 파일 찾기와 보기는 기기 첨부 파일을 사용하세요.',
			'attachmentManager.talkRecordSourceHint' => '대면 채팅 기록을 봅니다. 재생과 내보내기는 기록 권한에 따라 제어됩니다.',
			'attachmentManager.title' => '첨부 파일',
			'attachmentManager.unavailableSource' => '원본 대화가 더 이상 존재하지 않아 첨부 파일을 안전하게 열 수 없습니다',
			'billing.title' => '구독 플랜',
			'billing.planPeriodMonthly' => '월간',
			'billing.planPeriodYearly' => '연간',
			'billing.subscribe' => '구독하기',
			'billing.currentPlan' => '현재 플랜',
			'billing.noPlans' => '판매 중인 플랜이 아직 없습니다. 조금만 기다려 주세요',
			'billing.loadFailed' => '로드에 실패했습니다. 당겨서 다시 시도하세요',
			'billing.retry' => '다시 시도',
			'billing.paySuccess' => '구독이 완료되었습니다',
			'billing.payFailed' => '결제에 실패했습니다',
			'billing.payCancelled' => '결제가 취소되었습니다',
			'billing.payMethodTitle' => '결제 수단 선택',
			'billing.payMethodMock' => '테스트 결제(개발 환경)',
			'billing.payMethodAlipay' => 'Alipay',
			'billing.payMethodWechat' => 'WeChat Pay',
			'billing.payMethodComingSoon' => '이 결제 수단은 곧 지원될 예정입니다',
			'billing.quotaUnlimited' => '무제한',
			'channel.composeLeaveImagesLost' => '선택한 이미지는 저장되지 않습니다. 나가시겠습니까?',
			'channel.title' => '채널',
			'channel.loading' => '로딩 중...',
			'channel.subscribed' => '구독 중',
			'channel.managed' => '관리 중',
			'channel.writeArticle' => '게시물 작성',
			'channel.discover' => '채널 찾기',
			'channel.create' => '채널 만들기',
			'channel.creationRecoveryUnavailable' => '생성 결과를 알 수 없습니다. 나중에 다시 시도해 주세요',
			'channel.searchHint' => '채널 이름 또는 ID 검색',
			'channel.noResults' => '채널을 찾을 수 없습니다',
			'channel.noRecommendedChannels' => '추천 채널이 없습니다 나중에 다시 확인하세요',
			'channel.noSubscribedChannels' => '구독 중인 채널이 없습니다 더 많은 채널을 찾아보세요',
			'channel.noManagedChannels' => '관리 중인 채널이 없습니다 채널을 만들어 시작하세요',
			'channel.subscribers' => '구독자',
			'channel.subscribe' => '구독',
			'channel.subscribeSuccess' => '구독했습니다',
			'channel.subscribeFailed' => '구독 실패',
			'channel.unsubscribe' => '구독 취소',
			'channel.unsubscribeConfirm' => '구독 취소',
			'channel.unsubscribeConfirmDesc' => '이 채널의 구독을 취소하시겠습니까? 취소하면 메시지를 받을 수 없습니다.',
			'channel.share' => '공유',
			'channel.shareNotImplemented' => '공유 기능 곧 출시 예정',
			'channel.nameLabel' => '채널 이름',
			'channel.nameHint' => '채널 이름 입력',
			'channel.nameRequired' => '채널 이름은 필수입니다',
			'channel.nameTooLong' => '채널 이름은 50자 이내로 입력하세요',
			'channel.descriptionLabel' => '설명',
			'channel.descriptionHint' => '채널 설명 (선택사항)',
			'channel.customIdLabel' => '사용자 지정 ID (선택사항)',
			'channel.customIdHint' => '예: my_channel',
			'channel.customIdHelper' => 'ID로 채널을 검색할 수 있습니다',
			'channel.customIdInvalid' => '영문, 숫자, 밑줄만 사용 가능',
			'channel.customIdLength' => '4-30자로 입력하세요',
			'channel.typePublic' => '공개',
			'channel.typePrivate' => '비공개',
			'channel.typePublicDesc' => '누구나 채널을 찾아 구독할 수 있습니다',
			'channel.typePrivateDesc' => '초대 링크로만 접근 가능',
			'channel.createTips' => '생성 후 모든 구독자에게 메시지를 보낼 수 있습니다. 채널 메시지는 관리자만 보낼 수 있습니다.',
			'channel.today' => '오늘',
			'channel.yesterday' => '어제',
			'channel.daysAgo' => '일 전',
			'channel.messages' => '메시지',
			'channel.views' => '조회',
			'channel.editChannel' => '채널 편집',
			'channel.editChannelNotImplemented' => '채널 편집 기능 곧 출시',
			'channel.manageAdmins' => '관리자 관리',
			'channel.manageAdminsNotImplemented' => '관리자 관리 기능 곧 출시',
			'channel.manageSubscribers' => '구독자 관리',
			'channel.manageSubscribersNotImplemented' => '구독자 관리 기능 곧 출시',
			'channel.deleteChannel' => '채널 삭제',
			'channel.deleteChannelConfirm' => '이 채널을 삭제하시겠습니까? 이 작업은 취소할 수 없습니다.',
			'channel.deleteChannelNotImplemented' => '채널 삭제 기능 곧 출시',
			'channel.channelDeleted' => '채널 삭제됨',
			'channel.deleteChannelFailed' => '채널 삭제 실패',
			'channel.writeMessage' => '메시지 작성...',
			'channel.publishFailed' => '게시 실패',
			'channel.pinMessage' => '메시지 고정',
			'channel.unpinMessage' => '고정 해제',
			'channel.pinMessageNotImplemented' => '고정 기능 곧 출시',
			'channel.unpinMessageNotImplemented' => '고정 해제 기능 곧 출시',
			'channel.messagePinned' => '메시지 고정됨',
			'channel.messageUnpinned' => '고정 해제됨',
			'channel.deleteMessage' => '메시지 삭제',
			'channel.deleteMessageConfirm' => '이 메시지를 삭제하시겠습니까?',
			'channel.messageDeleted' => '메시지 삭제됨',
			'channel.addAdmin' => '관리자 추가',
			'channel.addAdminSuccess' => '관리자가 추가되었습니다',
			'channel.addAdminFailed' => '관리자 추가 실패',
			'channel.removeAdmin' => '관리자 제거',
			'channel.removeAdminConfirm' => '이 관리자를 제거하시겠습니까?',
			'channel.removeAdminSuccess' => '관리자가 제거되었습니다',
			'channel.removeAdminFailed' => '관리자 제거 실패',
			'channel.changeRole' => '역할 변경',
			'channel.updateRoleSuccess' => '역할이 업데이트되었습니다',
			'channel.updateRoleFailed' => '역할 업데이트 실패',
			'channel.selectFromContacts' => '연락처에서 선택',
			'channel.searchContactsHint' => '닉네임 또는 계정 검색',
			'channel.noContactsToAdd' => '모든 친구가 이미 관리자입니다',
			'channel.selectRole' => '역할 선택',
			'channel.noAdmins' => '관리자가 없습니다',
			'channel.roleCreator' => '생성자',
			'channel.roleAdmin' => '관리자',
			'channel.roleAdminDesc' => '채널을 관리할 수 있습니다',
			'channel.roleEditor' => '편집자',
			'channel.roleEditorDesc' => '메시지를 게시할 수 있습니다',
			'channel.searchSubscribers' => '구독자 검색',
			'channel.subscriberSearchHint' => '닉네임 또는 ID로 검색',
			'channel.noSearchResults' => '일치하는 구독자가 없습니다',
			'channel.noSubscribers' => '구독자가 없습니다',
			'channel.removeSubscriber' => '구독자 제거',
			'channel.removeSubscriberConfirm' => '이 구독자를 제거하시겠습니까?',
			'channel.removeSubscriberSuccess' => '구독자가 제거되었습니다',
			'channel.removeSubscriberFailed' => '구독자 제거 실패',
			'channel.subscribedAt' => '구독일',
			'channel.viewProfile' => '프로필 보기',
			'channel.inviteFromContacts' => '친구 초대',
			'channel.inviteSearchHint' => '닉네임 또는 계정 검색',
			'channel.noContactsToInvite' => '모든 친구가 이미 초대되었거나 구독 중입니다',
			'channel.inviteSuccess' => '초대를 보냈습니다',
			'channel.inviteFailed' => '초대 전송 실패',
			'channel.updateSuccess' => '채널이 업데이트되었습니다',
			'channel.updateFailed' => '채널 업데이트 실패',
			'channel.typeCannotChange' => '생성 후 변경할 수 없습니다',
			'channel.stats' => '통계',
			'channel.shareToChat' => '친구에게 보내기',
			'channel.qrcode' => '채널 QR 코드',
			'channel.qrcodeTips' => ({required Object days, required Object date}) => 'QR 코드는 ${days}일 동안(${date}까지) 유효합니다',
			'channel.defaultName' => '이름 없는 채널',
			'channel.noMessagesManaged' => '채널에 아직 게시된 콘텐츠가 없습니다',
			'channel.noMessagesManagedDesc' => '채널 소유자는 아래 버튼을 눌러 첫 콘텐츠를 게시할 수 있습니다',
			'channel.noMessagesVisitor' => '구독하고 채널 콘텐츠 보기',
			'channel.noMessagesVisitorDesc' => '구독하면 이 채널의 콘텐츠를 볼 수 있습니다',
			'channel.noMessagesSubscribed' => '채널에 아직 게시된 콘텐츠가 없습니다',
			'channel.noMessagesSubscribedDesc' => '구독이 완료되었습니다! 작성자의 새 게시물을 기다려 주세요',
			'channel.continueEditing' => '편집 계속하기',
			'channel.publishFirstContent' => '첫 콘텐츠 게시',
			'channel.noSubscribersDesc' => '아직 구독자가 없습니다. 친구에게 채널을 공유해 보세요',
			'channel.emoji' => '이모지',
			'channel.justNow' => '방금',
			'channel.minutesAgo' => '분 전',
			'channel.hoursAgo' => '시간 전',
			'channel.weeksAgo' => '주 전',
			'channel.visibilityLabel' => '공개 범위',
			'channel.accessTypeLabel' => '유료 설정',
			'channel.accessTypeFree' => '무료',
			'channel.accessTypePaid' => '유료',
			'channel.typePublicPaidDesc' => '누구나 채널을 찾을 수 있으며 구매 후 구독할 수 있습니다',
			'channel.typePrivatePaidDesc' => '초대된 사용자만 구매 절차를 진행할 수 있으며 결제 후 구독됩니다',
			'channel.addImage' => '이미지 추가',
			'channel.allCategories' => '전체',
			'channel.articleBodyHint' => '내용을 입력하세요… 굵게, 기울임, 제목, 목록 등 서식을 지원합니다',
			'channel.cancelOrder' => '주문 취소',
			'channel.cancelOrderConfirmMessage' => '결제 대기 중인 이 주문을 취소하시겠습니까? 취소 후에는 결제를 계속할 수 없습니다.',
			'channel.cancelOrderConfirmTitle' => '주문 취소 확인',
			'channel.cancelOrderSuccess' => '주문이 취소되었습니다',
			'channel.channelNotFound' => '채널이 없습니다',
			'channel.comment' => '댓글',
			'channel.commentDeleteNoPermission' => '이 댓글을 삭제할 권한이 없습니다',
			'channel.commentFailed' => '댓글 작성 실패',
			'channel.coverLabel' => '표지',
			'channel.coverSet' => '표지로 설정되었습니다',
			'channel.deleteComment' => '댓글 삭제',
			'channel.deleteCommentConfirm' => '이 댓글을 삭제하시겠습니까?',
			'channel.formatBold' => '굵게',
			'channel.formatHeading' => '제목',
			'channel.formatItalic' => '기울임',
			'channel.formatLink' => '링크',
			'channel.formatList' => '목록',
			'channel.formatQuote' => '인용',
			'channel.formatStrikethrough' => '취소선',
			'channel.like' => '좋아요',
			'channel.linkTextPlaceholder' => '링크 텍스트',
			'channel.myOrders' => '내 주문',
			'channel.noComments' => '댓글이 없습니다',
			'channel.noOrders' => '주문 기록이 없습니다',
			'channel.orderAmount' => '금액',
			'channel.orderChannel' => '채널',
			'channel.orderContinuePay' => '결제 계속',
			'channel.orderCreatedAt' => '주문 시간',
			'channel.orderDetail' => '주문 상세',
			'channel.orderNo' => '주문 번호',
			'channel.orderPaidAt' => '결제 시간',
			'channel.orderPaymentMethod' => '결제 수단',
			'channel.orderStatusCancelled' => '취소됨',
			'channel.orderStatusExpired' => '만료됨',
			'channel.paywallUnavailable' => '유료 기능을 사용할 수 없습니다',
			'channel.paywallUnavailableHint' => '이 채널의 유료 콘텐츠는 아직 이용할 수 없습니다. 나중에 다시 확인해 주세요',
			'channel.orderStatusLabel' => '상태',
			'channel.orderStatusPaid' => '결제 완료',
			'channel.orderStatusPending' => '결제 대기',
			'channel.orderStatusRefunded' => '환불됨',
			'channel.orderStatusRefunding' => '환불 처리 중',
			'channel.orderSubscriptionPeriod' => '구독 기간',
			'channel.orderValidUntil' => '유효 기간',
			'channel.payAlipay' => 'Alipay',
			'channel.payWallet' => '지갑 잔액',
			'channel.payWechat' => 'WeChat Pay',
			'channel.preview' => '미리보기',
			'channel.publish' => '게시',
			'channel.readFull' => '전체 읽기',
			'channel.refundApply' => '환불 신청',
			'channel.refundConfirmMessage' => '이 주문에 환불을 신청하시겠습니까? 환불 시 구독이 취소됩니다.',
			'channel.refundConfirmTitle' => '환불 확인',
			'channel.refundSuccess' => '환불 신청이 접수되었습니다',
			'channel.reply' => '답글',
			'channel.replyTo' => '답글',
			'channel.sortNewest' => '최신순',
			'channel.sortPopular' => '인기순',
			'channel.titleOptional' => '제목(선택)',
			'channel.writeComment' => '댓글 달기...',
			'channel.info' => '채널 정보',
			'channel.settings' => '채널 설정',
			'channel.inviteAdmins' => '관리자 초대',
			'channel.shareToMyStatus' => '내 상태에 공유',
			'channel.creator' => '생성자',
			'channel.admin' => '관리자',
			'channel.editor' => '편집자',
			'channel.privacyTitle' => '공개 채널과 개인정보 보호',
			'channel.privacyDesc' => '누구나 이 채널을 찾아 팔로우할 수 있습니다. 전화번호는 다른 구독자와 채널 관리자에게 완전히 숨겨집니다.',
			'channel.aboutThisChannel' => '이 채널 정보',
			'channel.changePhoto' => '사진 변경',
			'channel.addPhoto' => '사진 추가',
			'channel.addDescription' => '설명 추가',
			'channel.channelCreated' => ({required Object name}) => '채널 "${name}"이(가) 생성되었습니다',
			'channel.startGrowing' => ({required Object name}) => '"${name}" 성장시키기',
			'channel.shareInviteText' => ({required Object name, required Object url}) => '제 채널 "${name}"에 팔로우해 주세요! ${url}',
			'channel.discussion' => '토론',
			'channel.joinDiscussion' => '토론 참여',
			'channel.discussionIneligible' => '이 채널을 구독해야 토론 그룹에 참여할 수 있습니다',
			'channel.essence' => '추천 게시물',
			'channel.allPosts' => '모든 게시물',
			'channel.editPostTags' => '태그 편집',
			'channel.linkTitle' => '채널 링크',
			'channel.copyLink' => '링크 복사',
			'channel.shareLink' => '링크 공유',
			'channel.linkAccessHint' => '링크로 채널을 열어도 접근 및 구독 권한이 필요합니다. 기업 채널은 권한이 있는 구성원만 접근할 수 있습니다.',
			'channel.personalChannelLabel' => '개인 채널',
			'channel.enterpriseChannelLabel' => '기업 내부 채널',
			'channel.subscribePending' => '구독 완료, 새로고침 중',
			'channel.subscribeRefresh' => '구독 상태 새로고침',
			'channel.unseenUpdatesBanner' => ({required Object count}) => '새 업데이트 ${count}개',
			'channel.editLeaveUnsaved' => '변경 사항이 저장되지 않았습니다. 버리고 나가시겠습니까?',
			'channel.avatarNotUploaded' => '프로필 사진이 업로드되지 않았습니다. 다시 시도하거나 복원한 후 저장하세요.',
			'channel.restoreAvatar' => '프로필 사진 복원',
			'chat.bankCard' => '은행 카드',
			'chat.receivePayment' => '송금·결제',
			'chat.alreadyMember' => '이미 구성원',
			'chat.awaitingReply' => '답변 대기 중',
			'chat.businessCard' => '명함',
			'chat.busyTryAgainLater' => '상대방이 바쁩니다. 나중에 다시 시도해 주세요',
			'chat.later' => '나중에',
			'chat.peerIsTyping' => ({required Object name}) => '${name}님이 입력 중...',
			'chat.chatHoldDownTalk' => '눌러서 말하기',
			'chat.chatMessage' => '채팅 메시지',
			'chat.chatSettingMute' => '메시지 알림 끄기',
			'chat.chatSettingMuted' => '알림 차단됨',
			'chat.chatSettingUnmuted' => '알림 허용됨',
			'chat.chatStatusSending' => '전송 중',
			'chat.chatStatusSent' => '전송됨',
			'chat.chatStatusDelivered' => '전달됨',
			'chat.chatStatusSeen' => '읽음',
			'chat.createGroupF2f' => '대면 그룹 만들기',
			'chat.displayProfile' => '프로필 표시',
			'chat.file' => '파일',
			'chat.unknownFile' => '알 수 없는 파일',
			'chat.fileSize' => '파일 크기',
			'chat.forward' => '전달',
			'chat.forwardTo' => '전달 대상',
			'chat.forwardToFriend' => '친구에게 전달',
			'chat.forwardedToChats' => ({required Object count}) => '${count}개의 대화에 전달했습니다',
			'chat.batchForwardTargetLimit' => ({required Object max}) => '최대 ${max}개의 대화를 선택할 수 있습니다',
			'chat.batchForwardProgress' => ({required Object completed, required Object total}) => '전달 중 ${completed}/${total}',
			'chat.batchForwardDone' => ({required Object success, required Object failed}) => '전달 완료: 성공 ${success}, 실패 ${failed}',
			'chat.batchForwardRetryFailed' => '실패 항목만 재시도',
			'chat.batchForwardLimitMessages' => ({required Object max}) => '최대 ${max}개의 메시지를 전달할 수 있습니다',
			'chat.bundleTitle' => '채팅 기록',
			'chat.bundlePreview' => ({required Object count}) => '[채팅 기록] ${count}개',
			'chat.great' => '매우 좋음',
			'chat.groupFile' => '그룹 파일',
			'chat.groupFileImagePreview' => '이미지 미리보기',
			'chat.groupFileVideoPreview' => '동영상 미리보기',
			'chat.groupFileAudioPreview' => '오디오 미리보기',
			'chat.groupFileMediaPause' => '일시정지',
			'chat.groupFileMediaPlay' => '재생',
			'chat.groupFileUrlMissing' => '파일 주소가 없어 열 수 없습니다',
			'chat.groupFileUrlInvalid' => '파일 주소가 잘못되었습니다',
			'chat.groupFilePreview' => '파일 미리보기',
			'chat.groupFileUnnamed' => '이름 없는 파일',
			_ => null,
		} ?? switch (path) {
			'chat.groupFileCategoryEmpty' => ({required Object category}) => '${category}에 파일이 없습니다',
			'chat.groupFileEmpty' => '그룹 파일이 없습니다',
			'chat.groupFileCategoryDoc' => '문서',
			'chat.groupFileCategoryImage' => '이미지',
			'chat.groupFileCategoryVideo' => '동영상',
			'chat.groupFileCategoryAudio' => '오디오',
			'chat.groupFileCategoryOther' => '기타',
			'chat.groupChat' => '그룹 채팅',
			'chat.image' => '이미지',
			'chat.imageMessage' => '[이미지]',
			'chat.initiateChat' => '그룹 채팅 시작',
			'chat.exportMyData' => '내 데이터 내보내기',
			'chat.exportDataDesc' => '개인정보, 연락처 및 채팅 기록을 내보냅니다',
			'chat.customMessage' => '사용자 지정 메시지',
			'chat.card' => '명함',
			'chat.messageWasWithdrawn' => '메시지를 회수했습니다',
			'chat.messageWasWithdrawnWithTitle' => ({required Object param}) => '${param}님이 메시지를 회수했습니다',
			'chat.offline' => '오프라인',
			'chat.online' => '온라인',
			'chat.paramAlreadyExist' => ({required Object param}) => '${param}이(가) 이미 존재합니다',
			'chat.pin' => '고정',
			'chat.pinned' => '고정됨',
			'chat.rating' => '평가',
			'chat.readAgreeParam' => ({required Object param}) => '${param}을(를) 읽고 동의합니다',
			'chat.remindMeLater' => '나중에 알림',
			'chat.quickReplyManage' => '빠른 답장 관리',
			'chat.quickReplyEmpty' => '빠른 답장이 없습니다. 우측 하단을 눌러 추가하세요',
			'chat.quickReplyDuplicate' => '내용이 이미 존재합니다',
			'chat.quickReplyMaxReached' => ({required Object max}) => '최대 ${max}개',
			'chat.quickReplyHint' => '내용 입력...',
			'chat.muteMember' => '구성원 채팅 금지',
			'chat.unmuteMember' => '채팅 금지 해제',
			'chat.muted' => '채팅 금지됨',
			'chat.mutedFor' => ({required Object label}) => '채팅 금지 ${label}',
			'chat.muteUnitMinutes' => ({required Object count}) => '${count}분',
			'chat.muteUnitHours' => ({required Object count}) => '${count}시간',
			'chat.muteUnitDays' => ({required Object count}) => '${count}일',
			'chat.youAreMuted' => '채팅이 금지되었습니다',
			'chat.youAreMutedWithTime' => ({required Object minutes}) => '채팅이 금지되었습니다. 남은 시간 ${minutes}분',
			'chat.repliedAt' => '답장 시간',
			'chat.reply' => '답장',
			'chat.resendCode' => '인증 코드 재전송',
			'chat.revoke' => '회수',
			'chat.scanQrCodeBusinessCard' => 'QR코드 명함 스캔',
			'chat.scanQrEntry' => 'QR코드 스캔',
			'chat.privateChat' => '1:1 채팅',
			'chat.sendFriendRequest' => '친구 추가 요청 보내기',
			'chat.sendMsgRejected' => '메시지가 전송되었으나 상대방이 거부했습니다.',
			'chat.sendMessage' => '메시지 보내기',
			'chat.sendTo' => '전송 대상',
			'chat.send' => _root.common.buttonSend,
			'chat.sending' => '전송 중...',
			'chat.socialProfile' => '소셜 프로필',
			'chat.sureOpenTheFile' => '파일을 여시겠습니까?',
			'chat.titleMessage' => '메시지',
			'chat.unpin' => '고정 취소',
			'chat.userData' => '사용자 데이터',
			'chat.video' => '비디오',
			'chat.videoMessage' => '[비디오]',
			'chat.viewAttachments' => '첨부 파일 보기',
			'chat.viewLargeImage' => '크게 보기',
			'chat.voice' => '음성',
			'chat.voiceMessage' => '음성 메시지',
			'chat.youWithdrewAMessage' => '메시지를 회수했습니다',
			'chat.formatCheck' => '형식 검사',
			'chat.featureRequest' => '기능 요청',
			'chat.chatResend' => '재전송',
			'chat.profileExportProfile' => '프로필 내보내기',
			'chat.momentsSend' => '전송',
			'chat.loginExpiredMessage' => '로그인이 만료되었습니다. 다시 로그인하세요',
			'chat.customImage' => '사용자 지정 이미지',
			'chat.burnAfterReading' => '읽은 후 자동 삭제',
			'chat.goodReadability' => '좋은 가독성',
			'chat.profileCompleteness' => '프로필 완성도',
			'chat.tagStatistics' => '태그 통계',
			'chat.unsupportedMessageType' => '지원되지 않는 메시지 유형',
			'chat.passwordMismatch' => '비밀번호가 일치하지 않습니다',
			'chat.pleaseTryAgainLater' => '나중에 다시 시도해 주세요',
			'chat.historyUnavailable' => '히스토리 메시지를 일시적으로 사용할 수 없습니다',
			'chat.historyUnavailableHint' => '서버측 히스토리 보관이 비활성화되었거나 사용할 수 없습니다. 다시 시도를 탭하여 재동기화하세요',
			'chat.momentsRecordVideo' => '동영상 촬영',
			'chat.momentsVisibilityPrivate' => '나만 보기',
			'chat.momentsMediaTooManyImages' => '이미지는 최대 9장까지 선택할 수 있습니다',
			'chat.momentsMediaTooManyVideos' => '동영상은 최대 1개까지만 선택할 수 있습니다',
			'chat.momentsMediaMixedImageAndVideo' => '이미지와 동영상은 함께 게시할 수 없습니다',
			'chat.momentsReplyPrefix' => '답글 @',
			'chat.momentsReplySeparator' => ': ',
			'chat.momentsReplyingTo' => '@{name}님에게 답글 작성 중',
			'chat.sendNewMessage' => '새 메시지 전송',
			'chat.markRead' => '읽음으로 표시',
			'chat.markUnread' => '읽지 않음으로 표시',
			'chat.manualPendingBadge' => '처리 대기',
			'chat.cancelManualPending' => '처리 대기 취소',
			'chat.manualPendingOff' => '처리 대기 아님',
			'chat.manualPendingConflict' => ({required Object param}) => '서버 현재 상태: ${param}',
			'chat.pleaseEnterSignature' => '한 줄 소개를 입력하세요',
			'chat.exportProfile' => '프로필 내보내기',
			'chat.setSignature' => '서명 설정',
			'chat.setAvatar' => '프로필 사진 설정',
			'chat.fastForward' => ({required Object seconds}) => '${seconds}초 빨리감기',
			'chat.messageId' => '메시지 ID',
			'chat.chatType' => '채팅 유형',
			'chat.deletingMessage' => '삭제 중...',
			'chat.deletingLocalMessage' => '로컬 메시지 삭제 중...',
			'chat.quickReplyReceived' => '받았습니다',
			'chat.quickReplyThanks' => '감사합니다',
			'chat.quickReplyWait' => '잠시만요',
			'chat.groupCategoryGroupCount' => ({required Object count}) => '그룹 ${count}개',
			'chat.groupAlbumCreateTitle' => '그룹 앨범 만들기',
			'chat.groupAlbumCreated' => '앨범이 생성되었습니다',
			'chat.profileCompleted' => '프로필이 완성되었습니다!',
			'chat.profileProgress' => ({required Object percent}) => '${percent}% 완료',
			'chat.createdAtLabel' => ({required Object time}) => '생성 시간: ${time}',
			'chat.expiredAtLabel' => ({required Object time}) => '만료 시간: ${time}',
			'chat.myReceivedTab' => '받은 초대',
			'chat.orderStatusLabel' => ({required Object status}) => '상태: ${status}',
			'chat.orderCreatedAtLabel' => ({required Object time}) => '생성 시간: ${time}',
			'chat.orderPaymentAtLabel' => ({required Object time}) => '결제 시간: ${time}',
			'chat.orderStatusPending' => '결제 대기',
			'chat.orderStatusPaid' => '결제 완료',
			'chat.orderStatusRefunded' => '환불됨',
			'chat.orderStatusExpired' => '만료됨',
			'chat.defaultFileName' => '파일',
			'chat.fileUrlInvalid' => '파일 링크가 잘못되었습니다',
			'chat.e2eeStatusAvailable' => '사용 가능',
			'chat.e2eeGenerateNewKey' => '새 키 생성',
			'chat.e2eeGenerateNewKeyDesc' => '새 E2EE 키 쌍을 생성합니다 (이전 메시지는 복호화할 수 없음)',
			'chat.e2eeActivated' => '활성화됨',
			'chat.e2eeCreatedAtLabel' => '생성 시간',
			'chat.e2eeGeneratingKey' => '키를 생성하는 중입니다. 잠시만 기다려 주세요...',
			'chat.e2eeNewKeyGenerated' => '새 E2EE 키 쌍이 생성되었습니다!',
			'chat.webFeatureMultiDevice' => '다중 기기 동기화',
			'chat.webFeatureMultiDeviceDesc' => '휴대폰과 PC 간에 자유롭게 전환하며 메시지가 실시간으로 동기화됩니다',
			'chat.webFeatureE2EE' => '종단간 암호화',
			'chat.webFeatureE2EEDesc' => '모든 메시지는 종단간 암호화되어 개인정보를 안전하게 보호합니다',
			'chat.webFeatureFileTransfer' => '파일 전송',
			'chat.webFeatureFileTransferDesc' => '드래그 앤 드롭으로 파일을 보낼 수 있으며 다양한 형식을 지원합니다',
			'chat.webQRStatusWaiting' => 'ImBoy 모바일 앱 열기 > 메시지 > 오른쪽 위 스캔',
			'chat.webQRStatusScanned' => '휴대폰에서 "로그인 확인"을 눌러주세요',
			'chat.webQRStatusVerifying' => '확인 중...',
			'chat.webQRStatusExpired' => '새로고침을 눌러 다시 스캔해주세요',
			'chat.e2eeErrInvalidFormat' => '메시지 형식 오류, 암호화 실패',
			'chat.e2eeRecreatingKey' => '키를 다시 만드는 중...',
			'chat.e2eeKeyRecreated' => '키가 다시 만들어졌습니다',
			'chat.e2eeRecoveryNewDeviceTitle' => '새 기기 로그인 감지',
			'chat.e2eeRecoveryNewDeviceBody' => '메시지를 보호하기 위해 이 기기에서 새로운 종단간 암호화 키를 생성했습니다.\n이전 메시지는 이전 기기의 키로 암호화되어 있어 키를 복원해야 볼 수 있습니다. "로컬 백업 가져오기"를 통해 복원할 수 있습니다.',
			'chat.e2eeRecoveryDecryptFailedTitle' => '이 메시지를 복호화할 수 없습니다',
			'chat.e2eeRecoveryDecryptFailedBody' => '이 메시지는 다른 기기의 키로 암호화되었습니다.\n\n기기를 교체했거나 앱을 다시 설치했다면, 암호화 키를 복구한 후 이전 메시지를 확인하세요.',
			'chat.e2eeRecoveryLater' => '나중에',
			'chat.e2eeRecoveryGoRecover' => '복구하러 가기',
			'chat.e2eeRecoveryBannerText' => '암호화된 이전 메시지가 감지되었습니다. 키를 복구해야 볼 수 있습니다. 탭하여 복구로 이동',
			'chat.liveRoomCreateTitle' => '라이브 룸 만들기',
			'chat.liveRoomCreating' => '생성 중...',
			'chat.liveRoomWatch' => '라이브 시청',
			'chat.switchToVoiceInput' => '음성 입력으로 전환',
			'chat.switchToKeyboardInput' => '키보드 입력으로 전환',
			'chat.extraItems' => '추가 항목',
			'chat.messageInputHint' => '메시지를 입력하세요...',
			'chat.invalidMessageType' => '[지원하지 않는 메시지]',
			'chat.alipayLoginInterrupted' => 'Alipay 로그인 과정이 시스템에 의해 중단되었습니다. 다시 시도해 주세요',
			'chat.burnReadBadge' => '열람 후',
			'chat.convertToText' => '텍스트 변환',
			'chat.releaseConvertToText' => '놓으면 텍스트 변환',
			'chat.voiceReleaseCancel' => '놓으면 취소',
			'chat.voiceReleaseCancelSend' => '놓으면 전송 취소',
			'chat.voiceSlideHint' => '위로 스와이프: 취소 / 텍스트 변환',
			'chat.encryptedMessagePlaceholder' => '[암호화된 메시지]',
			'chat.e2eeDecryptStoreUnavailable' => '암호화 저장소에 일시적으로 접근할 수 없어 이 메시지를 복호화하지 못했습니다. 앱을 재시작한 후 다시 시도해 주세요',
			'chat.invalidMessagePlaceholder' => '[잘못된 메시지]',
			'chat.videoCallPlaceholder' => '[영상 통화]',
			'chat.voiceCallPlaceholder' => '[음성 통화]',
			'chat.notFriendCannotSend' => '친구가 아니어서 메시지를 보낼 수 없습니다',
			'chat.inbox.filterDirect' => '개인',
			'chat.inbox.searchHint' => '이름 또는 최근 메시지 검색',
			'chat.inbox.searchHistory' => '메시지 기록 검색',
			'chat.inbox.unreadEmpty' => '읽지 않거나 처리 대기 중인 메시지가 없습니다',
			'chat.inbox.emptyFilter' => '이 분류에 대화가 없습니다',
			'chat.inbox.clearFilters' => '모든 메시지 보기',
			'chat.inbox.channelLoadFailed' => '채널 메시지를 불러오지 못했습니다',
			'chat.inbox.notificationSettings' => '알림 설정',
			'chat.inbox.channelOnly' => '채널 화면에만 표시',
			'chat.inbox.channelOnlyDescription' => '구독과 알림은 유지됩니다. 채널 화면에서 메시지 목록으로 복원할 수 있습니다.',
			'chat.inbox.restoreToInbox' => '메시지 목록에 표시',
			'chat.inbox.actionFailed' => '작업에 실패했습니다. 다시 시도해 주세요.',
			'chat.inbox.undo' => '실행 취소',
			'chat.inbox.openChannels' => '채널 열기',
			'chat.inbox.channelEmptyDescription' => '채널 화면에서 구독 목록을 업데이트하거나 숨긴 채널을 복원하세요.',
			'chat.multiSelect' => '선택',
			'chat.multiSelectCount' => ({required Object count}) => '${count}개 선택됨',
			'chat.multiSelectLimit' => ({required Object count}) => '최대 ${count}개까지 선택할 수 있습니다',
			'chat.multiSelectUnavailable' => '이 메시지는 선택할 수 없습니다',
			'chat.multiSelectCancel' => '취소',
			'chat.multiSelectDeselectAll' => '모두 선택 해제',
			'chat.multiSelectForwardEach' => '개별 전달',
			'chat.multiSelectForwardBundle' => '묶어서 전달',
			'chat.multiSelectExport' => '내보내기',
			'chat.exportE2eeConfirmTitle' => '암호화된 대화 내보내기',
			'chat.exportE2eeConfirmBody' => '내보낸 내용은 암호화 환경을 벗어납니다. 파일을 받은 사람은 누구나 내용을 읽을 수 있습니다.',
			'chat.exportConfirmOk' => '그래도 내보내기',
			'chat.exportConfirmCancel' => '취소',
			'chat.exportShared' => '공유됨',
			'chat.exportFailed' => '내보내기 실패',
			'chat.exportNothingToExport' => '내보낼 메시지가 없습니다',
			'chat.exportPlaceholderImage' => '[사진]',
			'chat.exportPlaceholderVoice' => '[음성]',
			'chat.exportPlaceholderVideo' => '[동영상]',
			'chat.exportPlaceholderFile' => '[파일]',
			'chat.exportPlaceholderLocation' => '[위치]',
			'chat.exportPlaceholderExpression' => '[스티커]',
			'chat.exportPlaceholderMessage' => '[메시지]',
			'chat.exportLabelConversation' => '대화',
			'chat.exportLabelExportedAt' => '내보낸 시간',
			'chat.exportLabelCount' => '건수',
			'chat.exportHtmlTitle' => 'IMBoy 채팅 기록',
			'chat.exportHtmlLang' => 'ko-KR',
			'chat.unknownSender' => '알 수 없는 발신자',
			'chat.fileWithNameSize' => ({required Object name, required Object size}) => '${name} (${size})',
			'chat.voiceDurationSeconds' => ({required Object seconds}) => '${seconds}초',
			'chat.bundleInvalidOrEmpty' => '잘못되었거나 비어 있는 채팅 기록',
			'chat.bundleForwardedBy' => ({required Object name}) => '${name}님이 전달함',
			'chat.retrySubmitted' => '재전송을 요청했습니다. 확인을 기다리는 중입니다.',
			'chat.retryAwaitingConfirmation' => '전송 결과가 아직 확인되지 않았습니다. 다시 보내지 마세요.',
			'chat.chatStatusOutcomeUnknown' => '이번 전송이 거부되었습니다. 전송 결과를 확인할 수 없습니다',
			'chat.e2eeMsgBeforeDevice' => '이 메시지는 이 기기가 참여하기 전에 전송되어 이 기기에서 표시할 수 없습니다',
			'chat.e2eeMsgBeforeDeviceTapHint' => '이 메시지는 이 기기를 포함하지 않고 암호화되었습니다(예: 기기 변경 전 과거 메시지). 여기서 복호화할 수 없습니다. 이 기기에서 주고받는 새 메시지에는 영향이 없습니다',
			'common.about' => '정보',
			'common.aboutApp' => '앱 정보',
			'common.accept' => '수락',
			'common.acceptFriendRequest' => '친구 요청 수락',
			'common.addFriend' => '친구 추가',
			'common.dataNotFound' => '페이지 데이터가 없거나 만료되었습니다',
			'common.smallChange' => '잔액',
			'common.addTag' => '태그 추가',
			'common.addToContacts' => '연락처에 추가',
			'common.addToDenylist' => '차단 목록에 추가',
			'common.added' => '추가됨',
			'common.addedToDenylistTips' => '차단 목록에 추가되었습니다. 더 이상 상대방의 메시지를 받지 않습니다.',
			'common.all' => '전체',
			'common.allTime' => '모든 시간',
			'common.allTypes' => '모든 유형',
			'common.allowSearchMe' => '검색 허용',
			'common.allowedBeSearched' => '최근 가입하고 검색 허용으로 설정된 친구',
			'common.appSizeTips' => '앱 실행에 필요한 파일을 포함합니다. APK 파일, 최적화된 컴파일러 출력 및 압축 해제된 네이티브 라이브러리가 포함됩니다.',
			'common.applyAddFriend' => '친구 추가 신청',
			'common.awaitingVerification' => '검증 대기 중',
			'common.buttonAccomplish' => '완료',
			'common.buttonAdd' => '추가',
			'common.buttonBack' => '뒤로',
			'common.bindMobileAndEmailTips' => '휴대폰 번호와 이메일을 연결하여 계정 보안을 강화하세요',
			'common.bindNow' => '지금 연결',
			'common.buttonCancel' => '취소',
			'common.buttonCreate' => '만들기',
			'common.phoneInputHint' => '휴대폰 번호를 입력하세요',
			'common.buttonMore' => '더 보기',
			'common.buttonRefresh' => '새로 고침',
			'common.buttonClose' => '닫기',
			'common.buttonConfirm' => '확인',
			'common.buttonContinue' => '계속',
			'common.buttonGotIt' => '확인',
			'common.buttonCopy' => '복사',
			'common.buttonDelete' => '삭제',
			'common.buttonLogout' => '로그아웃',
			'common.buttonOk' => '확인',
			'common.buttonRetry' => '재시도',
			'common.buttonSave' => '저장',
			'common.buttonSelectFromAlbum' => '앨범에서 선택',
			'common.buttonSend' => '전송',
			'common.buttonTakingPictures' => '사진 촬영',
			'common.cacheTips' => '캐시는 앱 사용 중 생성되는 임시 데이터입니다. 캐시를 정리해도 정상적인 사용에 영향을 주지 않습니다.',
			'common.callDuration' => '통화 시간',
			'common.callEnded' => '통화 종료',
			'common.calling' => '통화 중',
			'common.returnToCall' => '현재 통화로 돌아가기',
			'common.callInProgressHint' => '통화 중이므로 새 통화를 시작할 수 없어요',
			'common.networkUnstable' => '네트워크 불안정',
			'common.cancel' => _root.common.buttonCancel,
			'common.ok' => _root.common.buttonOk,
			'common.operationSuccessful' => '작업이 완료되었습니다',
			'common.save' => _root.common.buttonSave,
			'common.reset' => '재설정',
			'common.clear' => '지우기',
			'common.saveTag' => ({required Object count}) => '태그 저장 (${count})',
			'common.cancelLogoutBody' => '이 계정은 탈퇴 철회 기간 중입니다. 로그인하면 탈퇴 절차가 중단된 것으로 간주됩니다. 탈퇴를 계속하려면 탈퇴 신청 후 15일 이내에 IMBoy에 로그인하지 마세요.',
			'common.cancelLogoutTitle' => '계정 탈퇴를 취소할까요?',
			'common.cancelled' => '취소됨',
			'common.chatSettingBackground' => '채팅 배경',
			'common.chatSettingPinnedSuccess' => '고정 성공',
			'common.chatSettingUnpinnedSuccess' => '고정 취소',
			'common.chatSettings' => '채팅 설정',
			'common.chatStatusFailed' => '전송 실패',
			'common.chatErrorInDenylist' => '상대방이 차단함',
			'common.checkForUpdates' => '업데이트 확인',
			'common.clearAll' => '모두 지우기',
			'common.clearChatRecord' => '채팅 기록 비우기',
			'common.complaintSuccess' => '신고가 접수되었습니다',
			'common.complaintFailed' => '신고 실패, 나중에 다시 시도해주세요',
			'common.confirmDeleteChatRecord' => '채팅 기록을 삭제하시겠습니까?',
			'common.confirmRecoverSuccess' => '비밀번호가 성공적으로 변경되었습니다.',
			'common.contactSetting' => '연락처 설정',
			'common.contactTags' => '연락처 태그',
			'common.contactInfoNotSynced' => '연락처 정보가 동기화되지 않았습니다',
			'common.continueDownloading' => '다운로드 계속',
			'common.copy' => '복사',
			'common.createGroupF2fConfirmTips' => '이 친구들도 그룹 채팅에 들어갑니다',
			'common.createGroupF2fTips' => '주변 친구와 같은 4자리 숫자를 입력하여 같은 그룹 채팅에 들어가세요',
			'common.delete' => _root.common.buttonDelete,
			'common.deleteCollectConfirmDesc' => '삭제 후 복구할 수 없습니다. 이 수집 항목을 삭제하시겠습니까?',
			'common.deleteContact' => '연락처 삭제',
			'common.deleteForEveryone' => '모든 사용자의 메시지 삭제',
			'common.deleteForMe' => '내 메시지 삭제',
			'common.deleteTagTips' => '태그를 삭제해도 태그의 연락처는 삭제되지 않습니다',
			'common.deleteThisDevice' => '이 기기 삭제',
			'common.deleteThisDeviceTips' => '삭제 후 다음에 이 기기에서 로그인할 때 보안 검증이 필요합니다.',
			'common.denylistNoteDesc' => '차단된 사용자는 메시지를 보낼 수 없으며 활동을 볼 수 없습니다. 사용자를 클릭하여 세부 정보를 볼 수 있습니다.',
			'common.denylistNoteTitle' => '차단 목록 설명',
			'common.details' => '세부 정보',
			'common.deviceDetails' => '기기 세부 정보',
			'common.downloaded' => '다운로드됨',
			'common.edit' => '편집',
			'common.editTag' => '태그 편집',
			'common.errorEmptyDirectory' => ({required Object param}) => '${param}이(가) 비어있습니다',
			'common.errorFailedConnectServer' => _root.common.error,
			'common.errorHttpNotSupported' => _root.common.error,
			'common.errorInternalServer' => _root.common.error,
			'common.errorInvalid' => ({required Object param}) => '${param}이(가) 유효하지 않습니다',
			'common.errorInvalidRequest' => _root.common.error,
			'common.errorLengthBetween' => ({required Object param, required Object min, required Object max}) => '${param}의 길이는 ${min}과(와) ${max} 사이여야 합니다',
			'common.errorManyRequest' => _root.common.error,
			'common.errorPassword' => '비밀번호 오류',
			'common.errorRequestForbidden' => _root.common.error,
			'common.errorRequestSyntax' => _root.common.error,
			'common.errorRequired' => ({required Object param}) => '${param}은(는) 필수입니다',
			'common.errorRetypePassword' => _root.common.error,
			'common.errorServerDown' => _root.common.error,
			'common.errorServerRefused' => _root.common.error,
			'common.errorUnexpected' => _root.common.error,
			'common.failedGetLatLong' => _root.common.errorNetwork,
			'common.failedGetMapTryAgain' => _root.common.errorNetwork,
			'common.failedRequestPleaseCheckNetwork' => _root.common.errorNetwork,
			'common.feedback' => '피드백 제안',
			'common.feedbackContentRequired' => '피드백 내용은 비워둘 수 없습니다',
			'common.feedbackDetails' => '피드백 제안 세부 정보',
			'common.feedbackSuccessMsg' => '피드백을 받았습니다. 빠르게 처리하겠습니다!',
			'common.followSystemTips' => '켜면 시스템 따라 다크 모드가 켜지거나 꺼집니다',
			'common.themeBrowserLocalOnly' => '테마 설정은 현재 브라우저에만 저장되며 다른 기기와 동기화되지 않습니다.',
			'common.genderUpdateFailed' => '성별 설정 실패, 다시 시도해 주세요',
			'common.groupAnnouncement' => '그룹 공지',
			'common.groupFileUploadSuccess' => '파일 업로드 완료',
			'common.groupFileUploadFailed' => '파일 업로드 실패, 나중에 다시 시도해주세요',
			'common.groupFileUploadRetry' => ({required Object name}) => '${name} 업로드 재시도',
			'common.groupFileDeleteSuccess' => '파일이 삭제되었습니다',
			'common.groupFileDeleteFailed' => '삭제 실패, 나중에 다시 시도해주세요',
			'common.groupFileUploadTooltip' => '파일 업로드',
			'common.groupFileSearch' => '그룹 파일 검색',
			'common.groupFileReadFailed' => '파일 읽기 실패, 다시 시도해주세요',
			'common.groupFileDeleteTitle' => '그룹 파일 삭제',
			'common.groupFileDeleteConfirm' => ({required Object name}) => '파일 "${name}"을(를) 삭제하시겠습니까?',
			'common.groupFileImageLoadFailed' => '이미지 로드 실패',
			'common.groupFileOpenFailed' => '파일 링크를 열 수 없습니다',
			'common.groupFileCategoryAll' => '전체',
			'common.groupFileSearchEmpty' => '일치하는 파일이 없습니다',
			'common.groupFileAudioLoadFailed' => '오디오 로드 실패',
			'common.groupFileAudioLoading' => '오디오 로드 중...',
			'common.groupQrcodeTips' => ({required Object days, required Object date}) => '이 QR코드는 ${days}일 내 (${date} 전) 유효하며, 다시 들어가면 업데이트됩니다',
			'common.helpDocument' => '도움말 문서',
			'common.incomingCall' => ({required Object param}) => '${param}에서 수신 전화',
			'common.installNow' => '지금 설치',
			'common.iosAppIdUnknown' => ({required Object param}) => 'AppStore에 등록되지 않았거나 AppID[${param}]이(가) 존재하지 않습니다',
			'common.koKr' => '한국어 (한국)',
			'common.languageSetting' => '언어 설정',
			'common.lastActiveTips' => '기기가 안전 상태일 때 친구 메시지의 적시 송수신을 위해 로그인 시간이 자동으로 연장되며 이때 최근 활성 시간이 업데이트됩니다.',
			'common.lastSeenJustNow' => '방금 온라인',
			'common.lastSeenLongTimeAgo' => '오래전 온라인',
			'common.lastSeenMonthsAgo' => ({required Object param}) => '${param}개월 전',
			'common.loadError' => '로딩 실패, 다시 시도해 주세요',
			'common.loadMore' => '더 로드',
			'common.loading' => '로딩 중',
			'common.locationMessage' => '위치 메시지',
			'common.loginDeviceManagementTips' => '귀하의 계정은 다음 기기에서 로그인했습니다. 기기를 삭제할 수 있으며 삭제 후 해당 기기에서 로그인할 때 보안 검증이 필요합니다.',
			'common.logoutFailed' => '로그아웃 실패',
			'common.messageCall' => '메시지 보내기',
			'common.messageContent' => '메시지 내용',
			'common.messageRevoked' => '메시지가 회수되었습니다',
			'common.quoteMessageNotAvailable' => '인용된 메시지를 사용할 수 없습니다',
			'common.quoteMessageUnavailable' => '인용된 메시지가 만료되었거나 접근 가능한 기록 밖에 있을 수 있습니다. 다시 시도하거나 보낸 사람에게 확인해 주세요.',
			'common.quoteMessageAuthorizationUnavailable' => '이 과거 메시지의 접근 권한을 확인할 수 없습니다. 나중에 다시 시도하거나 대화 관리자에게 문의하세요.',
			'common.quoteMessageExpired' => '인용된 메시지가 만료되어 복원할 수 없습니다. 보낸 사람에게 내용을 확인하세요.',
			'common.quoteMessageForbidden' => '이 인용 메시지에 접근할 권한이 없습니다. 대화 관리자에게 권한을 확인하세요.',
			'common.quoteMessageLoadFailed' => '인용 메시지를 불러오지 못했습니다. 연결을 확인한 후 다시 눌러 주세요.',
			'common.quoteMessageUndecryptable' => '이 기기에서 인용된 메시지를 복호화할 수 없습니다. 다시 시도하거나 보낸 사람에게 재전송을 요청해 주세요.',
			'common.microphone' => '마이크',
			'common.microphonePermissionNotObtained' => '마이크 권한을 얻지 못했습니다',
			'common.moreInfo' => '더 많은 정보',
			'common.nearbyPeopleTips' => '주변 사람들과 연락처를 교환하고 새 친구를 사귀세요',
			'common.needContinueWorkHard' => '계속 노력이 필요합니다',
			'common.networkErrorWithAction' => ({required Object param}) => '${param} 실패, 네트워크 연결을 확인하세요',
			'common.networkException' => '네트워크 연결 오류',
			'common.errorNetwork' => '네트워크 오류',
			'common.networkExceptionPlaseNeedNetworkToViewData' => '네트워크 상태 오류, 데이터를 보려면 네트워크를 켜야 합니다',
			'common.newVersionDetected' => '새 버전 감지',
			'common.newVersionDetectedWithVersion' => ({required Object param}) => '새 버전 ${param} 감지',
			'common.nextStep' => '다음 단계',
			'common.nicknameEmojiOnlyError' => '닉네임은 이모지만 포함할 수 없습니다',
			'common.nicknameEmptyError' => '닉네임은 비워둘 수 없습니다',
			'common.nicknameLengthError' => '닉네임 길이는 2-24자 사이여야 합니다',
			'common.nicknameSensitiveWordError' => '닉네임에 민감 단어가 포함되어 있습니다. 다시 입력해 주세요',
			'common.nicknameUpdateFailed' => '닉네임 수정 실패, 다시 시도해 주세요',
			'common.nicknameWhitespaceError' => '닉네임은 공백만 포함할 수 없습니다',
			'common.noAvatar' => '프로필 사진 없음',
			'common.noBarcodeFound' => '바코드를 찾지 못했습니다!',
			'common.noContacts' => '연락처 없음',
			'common.noConversationMessages' => '대화 메시지 없음',
			'common.noData' => '데이터 없음',
			'common.noMembersInCurrentTag' => '현재 태그에 구성원 없음',
			'common.noNewFriends' => '새 친구 없음',
			'common.noPermission' => '권한 없음',
			'common.noReply' => '답변 없음',
			'common.noUpdateDescription' => '업데이트 설명 없음',
			'common.notAuthorizedLatLong' => '위도 경도를 얻도록 승인하지 않았습니다',
			'common.notLoggedIn' => '로그인되어 있지 않습니다',
			'common.notBad' => '나쁘지 않음',
			'common.notBound' => '연결되지 않음',
			'common.notFilled' => '작성되지 않음',
			'common.notInstallAnyMapApp' => '지도 앱이 설치되어 있지 않습니다',
			'common.notReceiveCoeQ' => '인증 코드를 받지 못하셨나요?',
			'common.notSet' => '설정되지 않음',
			'common.notTurnedLocationService' => '위치 서비스를 켜지 않았습니다',
			'common.nowNewVersion' => '새 버전을 감지하지 못했습니다',
			'common.offlineNotification' => '오프라인 알림',
			'common.operationFailedAgainLater' => '작업 실패, 나중에 다시 시도해 주세요',
			'common.pauseDownloading' => '다운로드 일시 중지',
			'common.peerNoResponse' => '상대방이 응답하지 않습니다...',
			'common.permissionAcquisitionFailed' => '권한 획득 실패',
			'common.personalCard' => '개인 명함',
			'common.personalInformation' => '개인 정보',
			'common.pinCodeFillTips' => '격자를 채우세요',
			'common.profileSettings' => '프로필 설정',
			'common.reEdit' => '다시 편집',
			'common.regionSearchHint' => '지역 이름으로 검색',
			'common.regionSelectedLevelHint' => ({required Object region, required Object level}) => '선택됨: ${region}(레벨 ${level}). 지금 완료하거나 하위 단계를 계속 선택할 수 있습니다.',
			'common.releaseFingerCancelSending' => '손가락을 놓으면 전송 취소',
			'common.removeContactFromTag' => '태그에서 연락처 제거',
			'common.removeMember' => '구성원 제거',
			'common.atMentionYouTag' => '[@회원님] ',
			'common.atMentionLeftMember' => '@탈퇴한 멤버',
			'common.muteNotifications' => '메시지 방해 금지',
			'common.muteNotificationsHint' => '켜면 새 메시지 알림을 받지 않지만, 대화 목록에서 읽지 않음은 볼 수 있습니다',
			'common.revokeExpired' => '2분이 경과하여 회수할 수 없습니다',
			'common.quickReplyAddTitle' => '빠른 답장 추가',
			'common.quickReplyEditTitle' => '빠른 답장 편집',
			'common.removeAdmin' => '관리자 해제',
			'common.setAdminConfirm' => '이 구성원을 관리자로 설정하시겠습니까?',
			'common.removeAdminConfirm' => '이 구성원의 관리자 권한을 해제하시겠습니까?',
			'common.unmuteMemberConfirm' => '이 구성원의 채팅 금지를 해제하시겠습니까?',
			'common.kickMemberConfirm' => '이 구성원을 그룹에서 제거하시겠습니까?',
			'common.setAdminSuccess' => '관리자로 설정했습니다',
			'common.setAdminFailed' => '관리자 설정에 실패했습니다',
			'common.removeAdminSuccess' => '관리자를 해제했습니다',
			'common.removeAdminFailed' => '관리자 해제에 실패했습니다',
			'common.muteMemberSuccess' => '채팅을 금지했습니다',
			'common.muteMemberFailed' => '채팅 금지에 실패했습니다',
			'common.unmuteMemberSuccess' => '채팅 금지를 해제했습니다',
			'common.unmuteMemberFailed' => '채팅 금지 해제에 실패했습니다',
			'common.kickMemberSuccess' => '구성원을 제거했습니다',
			'common.kickMemberFailed' => '구성원 제거에 실패했습니다',
			'common.notMuted' => '채팅 금지 아님',
			'common.muteDuration' => '채팅 금지 기간',
			'common.muteDuration1hour' => '1시간',
			'common.muteDuration1day' => '1일',
			'common.muteDuration7days' => '7일',
			'common.muteDuration5min' => '5분',
			'common.muteDuration10min' => '10분',
			'common.muteDuration30min' => '30분',
			'common.muteDuration30days' => '30일',
			'common.muteUnitSeconds' => ({required Object count}) => '${count}초',
			'common.throttleWarning' => '요청이 너무 잦습니다. 나중에 다시 시도해주세요',
			'common.throttleRetryAfter' => ({required Object seconds}) => '요청이 너무 잦습니다. ${seconds}초 후에 다시 시도해주세요',
			'common.mutedCannotSend' => '채팅 금지 중에는 메시지를 보낼 수 없습니다',
			'common.resetFilters' => '필터 재설정',
			'common.saveQrCode' => 'QR코드 저장',
			'common.saveSuccess' => '저장 성공',
			'common.scanQrcodeAddFriend' => '위 QR코드 패턴을 스캔하여 친구로 추가하세요',
			'common.search' => '검색',
			'common.searchScope' => '검색 범위',
			'common.searchAll' => '모든 메시지',
			'common.searchChatContent' => '채팅 내용 검색',
			'common.searchChatRecord' => '채팅 기록 검색',
			'common.searchError' => '검색 오류',
			'common.searchHint' => '키워드를 입력하여 메시지를 검색하세요',
			'common.searchHistory' => '검색 기록',
			'common.searchLocation' => '위치 검색',
			'common.searchMessagesHint' => '채팅 내용 검색',
			'common.searchNoFound' => '검색 결과가 없습니다 :(',
			'common.searchNoResults' => '검색 결과 없음',
			'common.noSearchHistory' => '검색 기록 없음',
			'common.searchResults' => '검색 결과',
			'common.selectAll' => '모두 선택',
			'common.selectContacts' => '연락처 선택',
			'common.selectedRegion' => '선택된 지역',
			'common.sendMsgNotFriendTips' => '상대방이 친구 확인을 켰습니다. 아직 친구가 아닙니다. 먼저 친구 확인 요청을 보내주세요.',
			'common.share' => '공유',
			'common.slideUpCancelSending' => '손가락을 위로 올리면 전송 취소',
			'common.storagePermissionNotObtained' => '저장소 권한을 얻지 못했습니다',
			'common.submittedAt' => '제출 시간',
			'common.sureDeleteData' => '삭제하시겠습니까? 삭제 후 복구할 수 없습니다.',
			'common.sureDeleteGroupChatRecord' => '그룹 채팅 기록을 삭제하시겠습니까?',
			'common.switchEnvironment' => '환경 전환',
			'common.timeDaysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n, other: '${n}일 전', ), 
			'common.timeHoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n, other: '${n}시간 전', ), 
			'common.timeJustNow' => '방금',
			'common.timeMinutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ko'))(n, other: '${n}분 전', ), 
			'common.tipConnectDesc' => '네트워크 없음',
			_ => null,
		} ?? switch (path) {
			'common.tipConnectDescWithParen' => ({required Object param}) => '(${param})',
			'common.tipDeleteContact' => ({required Object param}) => '연락처 "${param}"을(를) 삭제하고 해당 연락처의 채팅 기록도 삭제합니다',
			'common.tipDeviceSpace' => ({required Object param1, required Object param2}) => '기기 공간 ${param1}% 사용(${param2})',
			'common.tipDraft' => '임시 저장',
			'common.tipFailed' => '작업 실패!',
			'common.tipSuccess' => '작업 성공!',
			'common.tipTips' => '팁',
			'common.titleContact' => '연락처',
			'common.today' => '오늘',
			'common.unknown' => '알 수 없음',
			'common.unknownMessage' => '알 수 없는 메시지',
			'common.updateLog' => '업데이트 로그',
			'common.updateNow' => '지금 업데이트',
			'common.uploading' => '업로드 중',
			'common.uploadSuccess' => '업로드했습니다',
			'common.uploadFailed' => '업로드에 실패했습니다',
			'common.userDataTips' => '앱 실행에 필요한 파일과 채팅 메시지, 친구 관계 등 모든 기록 데이터를 포함합니다.',
			'common.userDisabledOrDeleted' => '사용자가 비활성화되거나 삭제됨',
			'common.userNotExist' => '사용자가 존재하지 않습니다',
			'common.version' => '버전',
			'common.videoCall' => '비디오 통화',
			'common.viewAllGroupMember' => '모든 그룹 구성원 보기',
			'common.voiceCall' => '음성 통화',
			'common.groupCall' => '그룹 통화',
			'common.callDisconnected' => '통화가 끊어졌습니다',
			'common.connecting' => '연결 중…',
			'common.voiceInputNotImplemented' => '음성 입력 기능이 아직 구현되지 않음',
			'common.waitingDownload' => '다운로드 대기 중',
			'common.waitingPeerAccept' => '상대방의 수락을 기다리는 중...',
			'common.warning' => '경고:',
			'common.webpageLoading' => '웹페이지 로딩 중...',
			'common.yesterday' => '어제',
			'common.confirmRemoveFromDenylist' => '이 사용자를 차단 목록에서 제거하시겠습니까?',
			'common.buttonRemove' => '제거',
			'common.removedFromDenylist' => '차단 목록에서 제거됨',
			'common.newEmailAddress' => '새 이메일 주소',
			'common.emailAddress' => '이메일 주소',
			'common.enterEmailAddress' => '이메일 주소를 입력해 주세요',
			'common.getVerificationCode' => '인증 코드 받기',
			'common.confirmChange' => '변경 확인',
			'common.verificationCodeSentToEmail' => '인증 코드가 이 이메일로 전송됩니다. 유효 기간 내에 확인을 완료해 주세요.',
			'common.verificationCodeSentToMobile' => '인증 코드가 이 휴대폰으로 전송됩니다. 유효 기간 내에 확인을 완료해 주세요.',
			'common.sendFailed' => '전송 실패',
			'common.forceOffline' => '강제 오프라인',
			'common.forceDeviceOffline' => '이 기기 강제 오프라인',
			'common.forceDeviceOfflineConfirm' => '해당 기기에 강제 오프라인 명령을 보냅니다. 계속할까요?',
			'common.confirmForceOffline' => '강제 오프라인 확인',
			'common.forceOfflineCommandSent' => '강제 오프라인 명령을 전송했습니다',
			'common.feedbackSlogan' => '귀하의 제안은 우리 개선의 동력입니다',
			'common.newFeedback' => '새 피드백',
			'common.feedbackHistory' => '피드백 기록',
			'common.confirmDelete' => '삭제 확인',
			'common.verificationCode' => '인증 코드',
			'common.feedbackContent' => '피드백 내용',
			'common.officialReply' => '공식 답변',
			'common.setPasswordSecurityTips' => '계정 보안을 높이고 인증 코드를 받지 못해 로그인할 수 없는 상황을 방지하기 위해 로그인 비밀번호를 설정하세요.',
			'common.locationHidden' => '위치가 숨겨졌습니다',
			'common.locationVisible' => '위치가 표시됩니다',
			'common.noNearbyPeople' => '주변에 사람이 없습니다',
			'common.clickSearchButtonToFind' => '위쪽 검색 버튼을 클릭하여 주변 사람을 찾아주세요',
			'common.operationFailed' => _root.common.error,
			'common.featureInDevelopment' => '기능 개발 중...',
			'common.addedToDenylist' => '차단 목록에 추가됨',
			'common.groupAnnouncementPublish' => '공지 게시',
			'common.pleaseEnterAnnouncementContent' => '공지 내용을 입력해 주세요',
			'common.selectExpirationDateOptional' => '만료 날짜 선택 (선택 사항)',
			'common.groupAnnouncementDeleteConfirm' => '이 공지를 삭제하시겠습니까?',
			'common.groupAnnouncementDelete' => '삭제',
			'common.groupAnnouncementLoadFailed' => '공지를 불러오지 못했습니다. 나중에 다시 시도해주세요',
			'common.groupAnnouncementPublishFailed' => '공지 게시 실패',
			'common.groupAnnouncementPublishSuccess' => '공지가 게시되었습니다',
			'common.groupAnnouncementDeleteFailed' => '공지 삭제 실패',
			'common.groupAnnouncementDeleteSuccess' => '공지가 삭제되었습니다',
			'common.privacyClearChatHistory' => '채팅 기록 삭제',
			'common.privacyClearChatHistoryConfirm' => '모든 채팅 기록을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.',
			'common.privacyLogoutAccountConfirm' => '계정을 탈퇴할까요? 계정과 모든 데이터가 영구 삭제되며 되돌릴 수 없습니다.',
			'common.privacySettings' => '개인정보 설정',
			'common.searchSettings' => '검색 설정',
			'common.allowSearchByAccount' => '계정으로 검색 허용',
			'common.allowSearchByAccountDesc' => '다른 사용자가 계정으로 귀하를 찾을 수 있습니다',
			'common.allowAddByPhone' => '휴대폰 번호로 추가 허용',
			'common.allowAddByPhoneDesc' => '다른 사용자가 휴대폰 번호로 친구 추가할 수 있습니다',
			'common.allowAddByQR' => 'QR코드로 추가 허용',
			'common.allowAddByQRDesc' => '다른 사용자가 QR코드를 스캔하여 친구 추가할 수 있습니다',
			'common.statusSettings' => '상태 설정',
			'common.showOnlineStatus' => '온라인 상태 표시',
			'common.showOnlineStatusDesc' => '끄면 친구가 온라인 상태와 마지막 접속 시간을 볼 수 없습니다. 메시지 전달에는 영향이 없습니다',
			'common.allowNearbyVisible' => '주변 사용자에게 표시',
			'common.dataSettings' => '데이터 설정',
			'common.clearChatRecords' => '채팅 기록 삭제',
			'common.clearChatRecordsDesc' => '모든 채팅 기록을 삭제합니다. 이 작업은 되돌릴 수 없습니다',
			'common.deleteAccountAction' => '계정 탈퇴',
			'common.deleteAccountActionDesc' => '계정과 모든 데이터를 영구 삭제합니다. 되돌릴 수 없습니다.',
			'common.chatHistoryCleared' => '채팅 기록이 삭제되었습니다',
			'common.chatDeleteMessage' => '메시지 삭제',
			'common.chatCopy' => '복사',
			'common.chatSaveImage' => '이미지 저장',
			'common.chatDeleteLocalOnly' => '로컬만 삭제',
			'common.chatDeleteFailed' => '삭제 실패',
			'common.chatNetworkErrorDeleteLocal' => '네트워크 연결 실패, 로컬 메시지만 삭제하시겠습니까?',
			'common.chatDeleteConfirm' => '이 메시지를 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.',
			'common.chatDeleteOnlyLocal' => '나만 삭제, 상대방에게는 여전히 표시',
			'common.chatDeleteAll' => '모든 사용자의 채팅에서 삭제, 되돌릴 수 없음',
			'common.chatInitFailed' => '채팅 초기화 실패',
			'common.cameraShootFailed' => '촬영 실패',
			'common.cameraCapture' => '촬영',
			'common.cameraModePhoto' => '사진',
			'common.cameraModeVideo' => '동영상',
			'common.cameraRetake' => '다시 촬영',
			'common.cameraUse' => '사용',
			'common.cameraNoDevice' => '사용 가능한 카메라가 없습니다',
			'common.avatarEditAvatar' => '프로필 사진 편집',
			'common.backgroundUseCustomColor' => '사용자 지정 색상 사용',
			'common.backgroundOnlySolidColor' => '단색 배경에만 적용',
			'common.backgroundSelectColor' => '색상 선택',
			'common.profileShareProfile' => '프로필 공유',
			'common.tagClearAllConfirm' => '모든 태그를 비우시겠습니까?',
			'common.tagClearAll' => '모두 비우기 확인',
			'common.audioPlayFailed' => '재생 실패',
			'common.forcedOfflineByDevice' => ({required Object device}) => '기기 [${device}]에서 강제 로그아웃되었습니다',
			'common.loadingTagDataFailed' => '태그 데이터 로드 실패',
			'common.pleaseEnterContent' => '내용을 입력하세요',
			'common.comingSoon' => '출시 예정',
			'common.backgroundTransparency' => '배경 투명도',
			'common.defaultBackground' => '기본 배경',
			'common.solidColorBackground' => '단색 배경',
			'common.selectImageFailed' => '이미지 선택 실패',
			'common.locationSelectNotImplemented' => '위치 선택 기능이 아직 구현되지 않음',
			'common.selectLocationFailed' => '위치 선택 실패',
			'common.sendCardNotImplemented' => '명함 전송 기능이 아직 구현되지 않음',
			'common.voiceSendFailed' => '음성 전송 실패',
			'common.featureNotImplemented' => '기능이 아직 구현되지 않음',
			'common.sendCollectionNotImplemented' => '즐겨찾기 전송 기능이 아직 구현되지 않음',
			'common.fileOpenNotImplemented' => '파일 열기 기능이 아직 구현되지 않음',
			'common.fileShareNotImplemented' => '파일 공유 기능이 아직 구현되지 않음',
			'common.retrySuccess' => '재시도 성공',
			'common.deleteSuccess' => '삭제 성공',
			'common.localDeleteSuccess' => '로컬 삭제 성공',
			'common.localDeleteFailed' => '로컬 삭제 실패',
			'common.revokeSuccess' => '회수 성공',
			'common.editContentCannotBeEmpty' => '편집 내용은 비워둘 수 없습니다',
			'common.editSuccess' => '편집 성공',
			'common.enabled' => '활성화됨',
			'common.disabled' => '비활성화됨',
			'common.fontSizeSettingUpdated' => '글꼴 크기 설정이 업데이트되었습니다',
			'common.fontSizeSetting' => '글꼴 크기 설정',
			'common.fontTooSmallMayAffect' => '글꼴이 너무 작아 읽기에 영향을 줄 수 있습니다',
			'common.dragSliderAdjustFontSize' => '슬라이더를 드래그하여 글꼴 크기 조정',
			'common.personalInfo' => '개인 정보',
			'common.nicknameNotSet' => '닉네임이 설정되지 않음',
			'common.basicInfo' => '기본 정보',
			'common.contactInfo' => '연락처 정보',
			'common.editTags' => '태그 편집',
			'common.quickActions' => '빠른 작업',
			'common.noNewFriendRequests' => '현재 새 친구 요청이 없습니다',
			'common.pleaseEnterVerificationMessage' => '확인 메시지를 입력해 주세요',
			'common.unknownRegion' => '알 수 없는 지역',
			'common.noCommonGroups' => '공통 그룹 없음',
			'common.noMoreInfo' => '더 이상 정보 없음',
			'common.verificationMessage' => '확인 메시지',
			'common.burnEnabledMessage' => ({required Object duration}) => '활성화 후: 메시지가 읽힌 후 ${duration} 후 자동으로 삭제됩니다',
			'common.burnDisabledMessage' => '비활성화 후: 메시지가 자동으로 삭제되지 않습니다',
			'common.noGroupAnnouncement' => '그룹 공지 없음',
			'common.featureComingSoon' => '기능 출시 예정',
			'common.understood' => '이해함',
			'common.noProblem' => '문제 없음',
			'common.onMyWay' => '곧 도착합니다',
			'common.operationOptions' => '작업 옵션',
			'common.copyTextContent' => '텍스트 내용 복사',
			'common.shareWithOtherFriends' => '다른 친구와 공유',
			'common.addTagsToFavorites' => '즐겨찾기에 태그 추가',
			'common.addRemarkToFavorites' => '즐겨찾기에 메모 추가',
			'common.deleteThisCollection' => '이 수집 항목 삭제',
			'common.changeSuccess' => '수정 성공',
			'common.lengthOk' => '길이 적합',
			'common.confirmNewPassword' => '새 비밀번호 확인',
			'common.validationPassed' => '검증 통과',
			'common.momentsContentHint' => '무엇을 공유하시겠어요?...',
			'common.momentsAddMedia' => '미디어 추가',
			'common.momentsAllowUidsLabel' => '공개할 UID 목록 (쉼표로 구분)',
			'common.momentsNoData' => '모멘트가 없습니다',
			'common.momentsDeleteConfirm' => '이 모멘트를 삭제하시겠습니까?',
			'common.momentsDeleteCommentConfirm' => '이 댓글을 삭제하시겠습니까?',
			'common.momentsNotFound' => '모멘트가 없거나 볼 권한이 없습니다',
			'common.momentsContentOrMediaRequired' => '내용 또는 미디어 중 하나는 필수입니다',
			'common.momentsPublishFailed' => '게시 실패',
			'common.momentsAllowComment' => '댓글 허용',
			'common.momentsNoComments' => '댓글이 없습니다',
			'common.momentsCommentFailed' => '댓글 작성 실패, 나중에 다시 시도해주세요',
			'common.momentsDeleteFailed' => '삭제 실패, 나중에 다시 시도해주세요',
			'common.momentsReportSubmitted' => '신고가 접수되었습니다',
			'common.momentsReportFailed' => '신고 실패, 나중에 다시 시도해주세요',
			'common.momentReportReasonSpam' => '스팸·광고',
			'common.momentReportReasonHarassment' => '괴롭힘',
			'common.momentReportReasonPorn' => '음란물',
			'common.momentReportReasonFraud' => '사기',
			'common.momentReportReasonInfringement' => '저작권 침해',
			'common.momentReportReasonOther' => '기타',
			'common.momentReportReasonPrompt' => '사유 선택',
			'common.momentsLoadMoreComments' => '댓글 더 보기',
			'common.momentsUploadFailed' => '미디어 업로드 실패, 나중에 다시 시도해주세요',
			'common.saveFailed' => '저장 실패',
			'common.confirm' => '확인',
			'common.success' => '성공',
			'common.personalDisplay' => '개인 표시',
			'common.personalSignature' => '개인 서명',
			'common.personalBackground' => '개인 배경',
			'common.expression' => '이모티콘',
			'common.extendedInfo' => '추가 정보',
			'common.profession' => '직업',
			'common.shareFailed' => '공유에 실패했습니다',
			'common.exportSuccessThenCopiedToClipboard' => ({required Object param}) => '${param} 형식의 프로필을 내보내고 클립보드에 복사했습니다',
			'common.setRegion' => '지역 설정',
			'common.deleteOperationAbnormal' => '삭제 작업 비정상, 다시 시도하세요',
			'common.revoking' => '회수 중...',
			'common.editing' => '편집 중...',
			'common.messageIdCannotBeEmpty' => '메시지 ID가 비어있어 작업을 수행할 수 없습니다',
			'common.startRevokeMessageFlow' => '메시지 회수 흐름 시작',
			'common.revokeMessageTracking' => '메시지 회수 추적',
			'common.useNewActionMechanism' => '새 작업 메커니즘 사용',
			'common.revokeMessageSendResult' => '메시지 회수 전송 결과',
			'common.revokeRequestSendComplete' => '회수 요청 전송 완료',
			'common.revokeFailed' => '회수 실패',
			'common.revokeMessageException' => '메시지 회수 예외',
			'common.revokeOperationAbnormal' => '회수 작업 비정상',
			'common.startEditMessageFlow' => '메시지 편집 흐름 시작',
			'common.editMessageTracking' => '메시지 편집 추적',
			'common.newContent' => '새 내용',
			'common.editMessageSendResult' => '메시지 편집 전송 결과',
			'common.editRequestSendComplete' => '편집 요청 전송 완료',
			'common.editFailed' => '편집 실패',
			'common.editMessageException' => '메시지 편집 예외',
			'common.editOperationAbnormal' => '편집 작업 비정상',
			'common.error' => '오류',
			'common.cannotOpenWebpage' => '웹페이지를 열 수 없습니다',
			'common.selectImageFailedWithError' => '이미지 선택 실패',
			'common.reactionAdded' => '리액션이 추가되었습니다',
			'common.reactionCancelled' => '리액션이 취소되었습니다',
			'common.retryFailedPleaseCheckNetwork' => '재시도 실패, 네트워크 연결을 확인해 주세요',
			'common.retryAbnormal' => '재시도 비정상',
			'common.deleteFailedPleaseTryAgain' => '삭제 실패, 다시 시도해 주세요',
			'common.deleteFailedPleaseCheckNetwork' => '삭제 실패, 네트워크 연결을 확인해 주세요',
			'common.seconds' => '초',
			'common.settingFailedPleaseTryAgain' => '설정 실패, 다시 시도해 주세요',
			'common.partialDeleteSuccess' => ({required Object success, required Object fail}) => '부분 삭제 성공: ${success} 성공, ${fail} 실패',
			'common.recordingCancelled' => '녹음이 취소됨',
			'common.pullOfflineMessagesFailed' => '오프라인 메시지 가져오기 실패',
			'common.pullOfflineMessagesAbnormal' => '오프라인 메시지 가져오기 비정상',
			'common.logoutRequestFailedPleaseCheckNetwork' => '로그아웃 요청 실패, 네트워크 연결을 확인해 주세요',
			'common.permissionOnlySupportAndroidAndIos' => '권한은 Android와 iOS만 지원합니다',
			'common.retryingSend' => '재전송 중...',
			'common.quickReplyOk' => '좋아요',
			'common.quickReplyOkThanks' => '좋아요, 감사합니다',
			'common.noDetailedInfo' => '이 사용자는 개인 서명 등 세부 정보를 설정하지 않았습니다',
			'common.noNewRegisteredUsers' => '현재 새로 등록한 사용자가 없습니다 나중에 다시 확인하세요',
			'common.newRegisteredUsersTip' => '최근 등록한 사용자가 여기에 표시됩니다. 친구로 추가할 수 있습니다',
			'common.notificationFriendRequest' => '친구 요청',
			'common.notificationFriendRequestBody' => ({required Object requesterName}) => '${requesterName}님이 친구로 추가 요청했습니다',
			'common.notificationGroupInvite' => '그룹 초대',
			'common.notificationGroupInviteBody' => ({required Object inviterName, required Object groupName}) => '${inviterName}님이 ${groupName} 그룹에 초대했습니다',
			'common.youRevokedMessage' => '메시지를 회수했습니다',
			'common.otherRevokedMessage' => '상대방이 메시지를 회수했습니다',
			'common.networkFailureTryAgain' => '네트워크 오류, 다시 시도해 주세요!',
			'common.networkNotAvailable' => '현재 네트워크를 사용할 수 없습니다.',
			'common.pleaseCheckNetworkConnection' => '네트워크 연결을 확인해 주세요.',
			'common.lastSeenMinutesAgo' => ({required num n}) => _root.common.timeMinutesAgo(n: n),
			'common.lastSeenHoursAgo' => ({required num n}) => _root.common.timeHoursAgo(n: n),
			'common.lastSeenDaysAgo' => ({required num n}) => _root.common.timeDaysAgo(n: n),
			'common.fontSettings' => _root.common.fontSizeSetting,
			'common.noFavoritesYet' => '즐겨찾기가 없습니다. 흥미로운 메시지를 수집해 보세요!',
			'common.fontPreviewText' => '이것은 본문 텍스트입니다. 여기서 다른 글꼴 크기의 표시 효과를 볼 수 있습니다.',
			'common.smaller' => '더 작게',
			'common.currentFontScale' => ({required Object param1, required Object param2}) => '현재: ${param1} ${param2}%',
			'common.groupAnnouncementExpiry' => ({required Object time}) => '유효 기간: ${time}',
			'common.groupAlbumCreateFailed' => '생성 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumDeleteTitle' => '그룹 앨범 삭제',
			'common.groupAlbumDeleteConfirm' => ({required Object name}) => '앨범 "${name}"을(를) 삭제하시겠습니까?',
			'common.groupAlbumDeleted' => '앨범이 삭제되었습니다',
			'common.groupAlbumDeleteFailed' => '삭제 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumRenameFailed' => '변경 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumUploadTooltip' => '이미지 업로드',
			'common.groupAlbumDeleteTooltip' => '앨범 삭제',
			'common.groupAlbumNoAlbum' => '그룹 앨범이 없습니다',
			'common.groupAlbumPhotoReadFailed' => '이미지 읽기 실패, 다시 시도해주세요',
			'common.groupAlbumPhotoUploaded' => '이미지 업로드 완료',
			'common.groupAlbumPhotoUploadFailed' => '이미지 업로드 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumUploadRetryFailed' => ({required Object count}) => '실패한 ${count}장 다시 업로드',
			'common.groupAlbumPhotoUploadedPartial' => ({required Object success, required Object fail}) => '${success}장 업로드, ${fail}장 실패',
			'common.groupAlbumCreateTooltip' => '앨범 만들기',
			'common.groupAlbumPhotoBatchDeleteTitle' => '이미지 일괄 삭제',
			'common.groupAlbumPhotoBatchDeleteConfirm' => ({required Object count}) => '선택한 이미지 ${count}장을 삭제하시겠습니까?',
			'common.groupAlbumPhotoDeleteFailed' => '삭제 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumPhotoDeletedAll' => ({required Object count}) => '이미지 ${count}장 삭제됨',
			'common.groupAlbumPhotoDeletedPartial' => ({required Object success, required Object fail}) => '${success}장 삭제, ${fail}장 실패',
			'common.groupAlbumPhotoDeleteTitle' => '이미지 삭제',
			'common.groupAlbumPhotoDeleteConfirm' => '이 이미지를 삭제하시겠습니까?',
			'common.groupAlbumPhotoDeleted' => '이미지가 삭제되었습니다',
			'common.groupAlbumPhotoBatchDeleteTooltip' => '일괄 삭제',
			'common.groupAlbumPhotoExitSelection' => '선택 취소',
			'common.groupAlbumPhotoOpenFailed' => '이미지 링크를 열 수 없습니다',
			'common.groupAlbumPhotoNotFound' => '이미지가 없거나 삭제되었습니다',
			'common.groupAlbumPhotoOpenExternal' => '앱 내에서 열기',
			'common.groupAlbumPhotoCoverUpdated' => '앨범 표지로 설정되었습니다',
			'common.groupAlbumPhotoCoverFailed' => '표지 설정 실패, 나중에 다시 시도해주세요',
			'common.groupAlbumPhotoNext' => '다음',
			'common.groupAlbumPhotoResolution' => '해상도',
			'common.groupAlbumPhotoUploader' => '업로더',
			'common.sectionDisplay' => '표시',
			'common.sectionTheme' => '테마',
			'common.selectLanguage' => '언어 선택',
			'common.completionSuggestions' => '보완 추천',
			'common.sectionGeneral' => '일반',
			'common.sectionPrivacySecurity' => '개인정보 및 보안',
			'common.sectionHelpAbout' => '도움말 및 정보',
			'common.msgOnlyVisibleToParties' => '메시지는 발신자와 수신자만 볼 수 있습니다',
			'common.msgNotEncrypted' => '메시지가 암호화되지 않았습니다',
			'common.unreadCount' => ({required Object count}) => '읽지 않음 ${count}개',
			'common.durationMinutes' => ({required Object count}) => '${count}분',
			'common.durationSeconds' => ({required Object count}) => '${count}초',
			'common.rechargeAmountError' => '0.01위안에서 10000위안 사이의 금액을 입력하세요',
			'common.rechargeSuccess' => '충전 완료',
			'common.rechargeConfirm' => '충전 확인',
			'common.transactionHistory2' => '거래 내역',
			'common.noTransactionHistory' => '거래 내역이 없습니다',
			'common.transactionTypeIncome' => '충전',
			'common.transactionTypeExpense' => '사용',
			'common.sectionLoginCredentials' => '로그인 정보',
			'common.channelInvitations' => '채널 초대',
			'common.acceptInvitationFailed' => '초대 수락 실패',
			'common.rejectInvitationFailed' => '초대 거절 실패',
			'common.invitationAccepted' => '초대를 수락했습니다',
			'common.invitationRejected' => '초대를 거절했습니다',
			'common.invitationStatusPending' => '대기 중',
			'common.invitationStatusAccepted' => '수락됨',
			'common.invitationStatusRejected' => '거절됨',
			'common.invitationStatusExpired' => '만료됨',
			'common.invitationStatusCancelled' => '취소됨',
			'common.invitationStatusUnknown' => '알 수 없음',
			'common.noReceivedInvitations' => '받은 초대가 없습니다',
			'common.noSentInvitations' => '보낸 초대가 없습니다',
			'common.processingDots' => '처리 중...',
			'common.purchaseFailed' => '구매 실패, 나중에 다시 시도해주세요',
			'common.purchaseSuccess' => '구매 완료',
			'common.insufficientBalanceTitle' => '잔액 부족',
			'common.insufficientBalanceContent' => ({required Object currency, required Object balance, required Object price}) => '현재 잔액 ${currency} ${balance}, 결제 필요 금액 ${currency} ${price}. 먼저 충전 후 구매하세요.',
			'common.goRecharge' => '충전하러 가기',
			'common.noOrders' => '주문이 없습니다',
			'common.orderDetailLoadFailed' => '주문 상세를 불러오지 못했습니다',
			'common.orderNoLabel' => ({required Object no}) => '주문 번호: ${no}',
			'common.orderStatusCancelled' => '취소됨',
			'common.orderStatusUnknown' => '알 수 없음',
			'common.fileOpenFailed' => '이 파일을 열 수 없습니다',
			'common.e2eeLocalBackup' => '로컬 백업',
			'common.e2eeLocalBackupDesc' => '암호화된 백업 파일을 로컬 또는 클라우드에 내보냅니다',
			'common.e2eeDeleteKey' => '키 삭제',
			'common.e2eeDeleteKeyDesc' => '로컬에 저장된 키를 삭제합니다 (복구 불가)',
			'common.e2eeCurrentKeyInfo' => '현재 키 정보',
			'common.e2eeE2EEEnabled' => '종단간 암호화가 활성화되었습니다',
			'common.e2eeNoKeyDetected' => 'E2EE 키가 감지되지 않았습니다',
			'common.e2eeNoKeyDesc' => '먼저 키 쌍을 생성하거나 백업에서 복구해야 합니다',
			'common.e2eeAboutTitle' => '종단간 암호화 정보',
			'common.e2eeInfoPoint1' => '• 메시지는 전송 전에 암호화되며 서버는 내용을 볼 수 없습니다',
			'common.e2eeInfoPoint2' => '• 기기를 변경하거나 키를 삭제하면 이전 메시지를 복호화할 수 없을 수 있습니다',
			'common.e2eeInfoPoint3' => '• 데이터 손실을 방지하려면 정기적으로 키를 백업하세요',
			'common.e2eeExportBackup' => '백업 내보내기',
			'common.e2eeExportBackupDesc' => '암호화된 백업 파일 생성',
			'common.e2eeImportBackup' => '백업 가져오기',
			'common.e2eeImportBackupDesc' => '백업 파일에서 키 복구',
			'common.e2eeGenerateKeyConfirm' => '새 E2EE 키 쌍을 생성하시겠습니까?',
			'common.e2eeWarnOldMessagesLost' => '• 이전 메시지를 복호화할 수 없습니다',
			'common.e2eeWarnNeedNewBackup' => '• 백업 파일을 다시 생성해야 합니다',
			'common.e2eeConfirmGenerate' => '생성 확인',
			'common.aiPlaintextConfirmTitle' => 'AI 어시스턴트와의 평문 채팅',
			'common.aiPlaintextConfirmBody' => '이 채팅의 메시지와 첨부파일은 종단간 암호화되지 않으며 서버가 내용을 볼 수 있습니다.',
			'common.aiPlaintextConfirmNote' => '확인 후 이 기기는 확인을 기억하며, 상대의 신원 또는 키가 변경되면 다시 묻습니다.',
			'common.aiPlaintextConfirmOk' => '확인했으며 전송',
			'common.aiPlaintextConfirmCancel' => '취소',
			'common.e2eeDeleteKeyConfirm' => '현재 키를 삭제하시겠습니까?',
			'common.e2eeWarnCannotRestore' => '• 삭제 후 복구할 수 없습니다',
			'common.e2eeWarnAllMsgsLost' => '• 모든 E2EE 메시지를 복호화할 수 없습니다',
			'common.e2eeConfirmDelete' => '삭제 확인',
			'common.e2eeKeyGeneratedSuccess' => '키가 생성되었습니다',
			'common.e2eeDeviceIdInfo' => ({required Object id}) => '기기 ID: ${id}',
			'common.e2eeKeyIdInfo' => ({required Object id}) => '키 ID: ${id}',
			'common.e2eeCreatedAtInfo' => ({required Object time}) => '생성 시간: ${time}',
			'common.e2eeImportantNote' => '중요 안내',
			'common.e2eeWarnOldMayNotDecrypt' => '• 이전 메시지를 복호화할 수 없을 수 있습니다',
			'common.e2eeSuggestBackupNow' => '• 지금 백업을 내보내는 것을 권장합니다',
			'common.e2eeGoBackup' => '백업하러 가기',
			'common.e2eeKeyGenerateFailed' => '키 생성 실패, 다시 시도해주세요',
			'common.e2eeKeyDeleted' => '키가 삭제되었습니다',
			'common.e2eeDeleteFailed' => '삭제 실패, 다시 시도해주세요',
			'common.webFeatureNotification' => '데스크톱 알림',
			'common.webFeatureNotificationDesc' => '페이지를 보지 않을 때도 새 메시지 알림을 받습니다',
			'common.webQRConfirmOnPhone' => '휴대폰에서 로그인을 확인해주세요',
			'common.webQRLoginFailed' => '로그인 실패',
			'common.webQRLoginSuccess' => '로그인 완료',
			'common.webQRExpiresIn' => ({required Object seconds}) => '${seconds}초 후 만료',
			'common.webQRStatusFailed' => '로그인 실패, 다시 시도해주세요',
			'common.webQRStatusSuccess' => '이동 중...',
			'common.webLoginEmptyError' => '계정과 비밀번호를 입력하세요',
			'common.webQRGenerateFailed' => 'QR 코드 생성 실패',
			'common.webQRTokenInvalid' => '로그인 토큰이 잘못되었습니다',
			'common.e2eeErrNoRecipientKey' => '상대의 기기 키를 가져올 수 없어 메시지가 전송되지 않았습니다',
			'common.e2eeDecryptFailed' => '메시지를 복호화할 수 없습니다',
			'common.e2eeDecryptFailedReasons' => '이 메시지를 복호화할 수 없습니다. 가능한 원인',
			'common.e2eeDecryptReasonOtherDevice' => '• 다른 기기에서 로그인함',
			'common.e2eeDecryptReasonKeyExpired' => '• 기기 키가 만료됨',
			'common.e2eeDecryptReasonDataCorrupt' => '• 앱 데이터 손상',
			'common.e2eeDecryptChooseSolution' => '해결 방법을 선택하세요',
			'common.e2eeDecryptRecreateHint' => '안내: 재생성 후 상대방이 새 키를 다시 받아야 합니다. 변경 중 아직 전달되지 않은 암호화 메시지는 자동으로 재전송되지 않을 수 있습니다. 기존 메시지 기록에는 영향이 없습니다.',
			'common.e2eePeerKeyChanged' => '상대방의 보안 번호가 변경되었습니다(앱 재설치 또는 기기 변경 때문일 수 있습니다). 보안을 중요하게 생각한다면 다른 경로로 상대방의 신원을 확인하세요.',
			'common.e2eeDecryptActionRecreateKey' => '키 다시 만들기 (권장)',
			'common.e2eeDecryptActionRelogin' => '다시 로그인',
			'common.e2eeDecryptActionRemindLater' => '나중에 알림',
			'common.e2eeBackupExportTitle' => 'E2EE 백업 내보내기',
			'common.e2eeBackupPwdCantRecover' => '• 백업 비밀번호는 복구할 수 없으니 반드시 기억해주세요!',
			'common.e2eeBackupStoreMultipleNote' => '• 백업 파일을 여러 안전한 위치(이메일, 클라우드, USB)에 보관하는 것을 권장합니다',
			'common.e2eeBackupPwdLabel' => '백업 비밀번호 *',
			'common.e2eeBackupPwdHint' => '최소 12자, 대소문자/숫자/특수문자 포함',
			'common.e2eeBackupConfirmPwdLabel' => '비밀번호 확인 *',
			'common.e2eeBackupConfirmPwdHint' => '비밀번호 다시 입력',
			'common.e2eeBackupNoteLabel' => '메모 (선택)',
			'common.e2eeBackupNoteHint' => '예: 메인 휴대폰 백업 - 2026년 1월',
			'common.e2eeBackupPwdStrengthLabel' => '비밀번호 강도',
			'common.e2eeBackupPwdWeak' => '약함 - 복잡도를 높이세요',
			'common.e2eeBackupPwdMedium' => '보통 - 길이나 복잡도를 높이세요',
			'common.e2eeBackupPwdStrong' => '강함 - 사용 가능',
			'common.e2eeBackupPwdVeryStrong' => '매우 강함 - 안전',
			'common.e2eeBackupGenerateBtn' => '백업 파일 생성',
			'common.e2eeBackupFileGenerated' => '백업 파일이 생성되었습니다!',
			'common.e2eeBackupShareBtn' => '이메일/클라우드로 공유',
			'common.e2eeBackupShareContent' => '제 Imboy E2EE 키 백업 파일입니다. 안전하게 보관하고 타인에게 노출하지 마세요.',
			'common.e2eeBackupErrPwdMismatch' => '비밀번호가 일치하지 않습니다',
			'common.e2eeBackupErrNoKeyData' => '키 데이터를 가져올 수 없습니다',
			'common.e2eeBackupErrExportFailed' => '내보내기 실패, 다시 시도해주세요',
			'common.e2eeBackupErrShareFailed' => '공유 실패, 다시 시도해주세요',
			'common.e2eeBackupExportSuccessTitle' => '백업 내보내기 완료',
			'common.e2eeBackupExportSuccessBody' => 'E2EE 키 백업이 생성되었습니다.',
			'common.e2eeBackupImportantNoteColon' => '중요 안내',
			'common.e2eeBackupKeepSafe' => '• 백업 파일과 비밀번호를 안전하게 보관하세요',
			'common.e2eeBackupStoreMultipleLoc' => '• 파일을 여러 안전한 위치에 보관하세요',
			'common.e2eeBackupPwdCantRecoverNote' => '• 비밀번호는 복구할 수 없으니 반드시 기억해주세요',
			'common.e2eeBackupImportTitle' => 'E2EE 백업 가져오기',
			'common.e2eeBackupImportGuide' => '가져오기 안내',
			'common.e2eeBackupImportReplaceKey' => '• 가져오면 현재 E2EE 키가 교체됩니다',
			'common.e2eeBackupImportTrustedSource' => '• 백업 파일이 신뢰할 수 있는 출처인지 확인하세요',
			'common.e2eeBackupSelectFile' => '백업 파일 선택',
			'common.e2eeBackupSelectFileHint' => '백업 파일(.enc)을 선택하세요',
			'common.e2eeBackupInfoTitle' => '백업 정보',
			'common.e2eeBackupVersionLabel' => '버전',
			'common.e2eeBackupAlgorithmLabel' => '알고리즘',
			'common.e2eeBackupFileSizeLabel' => '파일 크기',
			'common.e2eeBackupFileBytes' => ({required Object bytes}) => '${bytes} 바이트',
			'common.e2eeBackupGeneratedFile' => ({required Object name}) => '파일: ${name}',
			'common.e2eeBackupFileValid' => '✓ 파일 형식이 유효합니다',
			'common.e2eeBackupImportPwdHint' => '백업 시 설정한 비밀번호를 입력하세요',
			'common.e2eeBackupImportBtn' => '키 가져오기',
			'common.e2eeBackupErrSelectFile' => '파일 선택 실패, 다시 시도해주세요',
			'common.e2eeBackupErrValidateFailed' => '파일 검증 실패, 파일 형식을 확인해주세요',
			'common.e2eeBackupErrImportFailed' => '가져오기 실패, 비밀번호를 확인해주세요',
			'common.e2eeBackupImportSuccessTitle' => '가져오기 완료',
			'common.e2eeBackupImportSuccessBody' => 'E2EE 키가 복구되었습니다!',
			'common.e2eeBackupImportSuccessNote' => '참고: 이 백업에 포함되고 정상적으로 저장된 그룹 세션만 해당 기록을 읽는 데 사용할 수 있습니다. 1:1 키는 기기 간에 백업되지 않으므로 개인 대화 기록은 복원할 수 없습니다.',
			'common.e2eeBackupHistoryGrantTitle' => '이전 그룹 키 복원',
			'common.e2eeBackupHistoryGrantBody' => ({required Object count}) => '이 기기에 ${count}개의 그룹 키 복원을 별도로 승인하며, 각 가입 세대와 메시지 순번 범위 안에서만 기록을 복호화합니다. 신원 키는 이미 복원되었습니다. 취소하면 이 그룹 키들은 복원하지 않습니다.',
			'common.e2eeBackupHistoryRestoreResult' => ({required Object restored, required Object omitted}) => '이전 그룹 키: ${restored}개 승인 및 복원, ${omitted}개 제외',
			'common.e2eeBackupErrAccountMismatch' => '이 백업은 다른 계정의 것이므로 복원이 거부되었습니다',
			'common.e2eeBackupErrStaleBackup' => '이 백업은 이 기기에서 가장 최근에 복원된 것보다 오래되어(재사용 의심) 거부되었습니다',
			'common.e2eeBackupRestorePartialTitle' => '부분 완료',
			'common.e2eeBackupRestorePartialBody' => ({required Object written, required Object total}) => 'E2EE 키가 복원되었습니다. 그룹 키 쓰기가 중단되었습니다(${written}/${total} 항목 완료). 동일한 백업을 다시 가져오면 나머지를 안전하게 이어서 완료할 수 있습니다',
			'common.e2eeBackupSafetyNumberChangedNote' => '기기 신원 키가 변경되어 연락처와의 안전번호가 변경됩니다. 다시 확인해 주세요',
			'common.e2eeBackupCreatedAtRow' => '생성 시간',
			'common.e2eeBackupCloudUploadBtn' => '클라우드에 백업',
			'common.e2eeBackupCloudUploadSuccess' => ({required Object version}) => '클라우드에 백업했습니다 (버전 ${version})',
			'common.e2eeBackupErrCloudUploadFailed' => '클라우드 백업 실패, 다시 시도하세요',
			'common.e2eeBackupCloudRestoreTitle' => '클라우드 백업에서 복원',
			'common.e2eeBackupCloudRestoreHint' => ({required Object version}) => '클라우드 백업 감지됨 (버전 ${version})',
			'common.e2eeBackupCloudRestoreBtn' => '클라우드에서 복원',
			'common.e2eeBackupCloudRestoreConfirmNote' => '복원하면 이 기기의 현재 E2EE 키를 덮어씁니다',
			'common.e2eeBackupCloudPwdHint' => '백업 암호를 입력하세요',
			'common.e2eeBackupErrNoCloudBackup' => '클라우드 백업이 없습니다',
			'common.e2eeBackupErrCloudPwd' => '암호가 틀렸거나 백업이 손상되었습니다',
			'common.e2eeBackupErrCloudRestoreFailed' => '클라우드 복원 실패, 다시 시도하세요',
			'common.e2eeBackupUrlImportTitle' => '또는 링크에서 가져오기',
			'common.e2eeBackupUrlImportHint' => '백업 파일 URL을 붙여넣으세요 (HTTPS만 지원); 다운로드 후 자동으로 검증합니다',
			'common.e2eeBackupUrlFieldLabel' => '백업 파일 URL',
			'common.e2eeBackupUrlFieldHint' => 'https://...',
			'common.e2eeBackupUrlImportBtn' => '다운로드 및 검증',
			'common.e2eeBackupUrlDownloading' => '다운로드 중…',
			'common.e2eeBackupErrUrlInvalid' => '잘못된 URL, HTTPS만 지원',
			'common.e2eeBackupErrUrlDownload' => '다운로드 실패, URL과 네트워크를 확인하세요',
			'common.e2eeBackupErrUrlTimeout' => '다운로드 시간 초과, 다시 시도하세요',
			'common.e2eeBackupErrUrlTls' => '보안 연결 실패, 서버 인증서를 검증할 수 없습니다',
			'common.e2eeBackupErrUrlHttp' => '서버에서 오류를 반환했습니다',
			'common.e2eeBackupErrUrlEmpty' => '서버에서 빈 콘텐츠를 반환했습니다',
			'common.e2eeBackupErrUrlTooLarge' => '파일이 너무 큽니다 (10MB 제한 초과)',
			'common.passwordEncryptFailed' => '비밀번호 암호화 실패',
			'common.initConfigTimeout' => '설정 불러오기 시간 초과: 네트워크 연결 또는 서버 상태를 확인해주세요',
			'common.initConfigNetworkError' => ({required Object code}) => '네트워크 또는 서버 오류 (HTTP ${code})',
			'common.initConfigProtocolError' => '서버 응답 프로토콜 오류',
			'common.initConfigFetchFailed' => '설정 불러오기 실패, 네트워크 연결을 확인해주세요',
			'common.saveFailedRetry' => '저장 실패, 다시 시도해주세요',
			'common.downloadFileNotFound' => '다운로드 파일이 없습니다. 다시 시도해주세요',
			'common.downloadHashRetrying' => ({required Object retry, required Object max}) => '파일 검증 실패, 다시 다운로드하는 중 (${retry}/${max})',
			'common.downloadHashFailed' => '파일 검증이 여러 번 실패했습니다. 네트워크를 확인하고 다시 시도해주세요',
			'common.buttonBackHome' => '홈으로',
			'common.featureNotEnabled' => '이 기능은 활성화되어 있지 않습니다',
			'common.featureDisabledName' => ({required Object name}) => '${name} 기능이 활성화되어 있지 않아 일시적으로 접근할 수 없습니다',
			'common.imageLoadFailed' => '불러오기 실패',
			'common.loadFailedWithError' => ({required Object error}) => '불러오기 실패: ${error}',
			'common.webAudioNotSupported' => 'Web에서는 음성 메시지 재생을 지원하지 않습니다',
			_ => null,
		} ?? switch (path) {
			'common.e2eeKeyRecreationFailed' => ({required Object error}) => '키 생성 실패: ${error}',
			'common.redPacket' => '복주머니',
			'common.transfer' => '송금',
			'common.withdraw' => '출금',
			'common.redPacketSend' => '복주머니 보내기',
			'common.redPacketDetail' => '복주머니 상세',
			'common.transferSend' => '송금하기',
			'common.greetingDefault' => '새해 복 많이 받으세요',
			'common.transferAmountYuan' => ({required Object amount}) => '송금액: ${amount}위안',
			'common.insufficientBalance' => '잔액 부족',
			'common.withdrawSuccess' => '출금 완료',
			'common.withdrawConfirm' => '출금 확인',
			'common.withdrawFeeNotice' => '수수료와 입금 시간은 실제 정산에 따릅니다',
			'common.withdrawAmountError' => '0.01위안 이상의 금액을 입력해주세요',
			'common.withdrawAccountEmpty' => '출금 계좌를 입력해주세요',
			'common.withdrawMethod' => '출금 방식',
			'common.withdrawAmountLabel' => '출금 금액',
			'common.withdrawAlipay' => 'Alipay',
			'common.withdrawWechat' => 'WeChat',
			'common.walletBalanceLabel' => ({required Object balance}) => '지갑 잔액 ￥${balance}',
			'common.withdrawAccountHintAlipay' => '출금 계좌(이메일 또는 휴대폰 번호)',
			'common.withdrawAccountHintWechat' => '출금 계좌(WeChat ID)',
			'common.withdrawAlipayFormatError' => '올바른 Alipay 이메일 또는 휴대폰 번호를 입력하세요',
			'common.withdrawWechatFormatError' => '올바른 WeChat ID(6-20자, 영문자로 시작)를 입력하세요',
			'common.withdrawConfirmAmount' => ({required Object amount}) => '출금 금액: ￥${amount}',
			'common.withdrawConfirmMethod' => ({required Object method}) => '출금 방법: ${method}',
			'common.withdrawConfirmAccount' => ({required Object account}) => '출금 계좌: ${account}',
			'common.showPassword' => '비밀번호 표시',
			'common.hidePassword' => '비밀번호 숨기기',
			'common.turnOnFlashlight' => '손전등 켜기',
			'common.turnOffFlashlight' => '손전등 끄기',
			'common.pauseScan' => '스캔 일시 중지',
			'common.resumeScan' => '스캔 재개',
			'common.enterFullscreen' => '전체 화면으로 전환',
			'common.exitFullscreen' => '전체 화면 종료',
			'common.developer' => '개발자',
			'common.fontSizeOptionSmall' => '작게',
			'common.fontSizeOptionNormal' => '표준',
			'common.fontSizeOptionMedium' => '보통',
			'common.fontSizeOptionLarge' => '크게',
			'common.fontSizeOptionExtraLarge' => '아주 크게',
			'common.fontSizeOptionHuge' => '최대',
			'common.searchFailedRetry' => '검색에 실패했습니다. 다시 시도해 주세요',
			'common.searchDisabledTitle' => '메시지 검색을 사용할 수 없음',
			'common.searchDisabledByEncryption' => '종단간 암호화가 켜져 있어 서버가 메시지를 읽을 수 없으므로 전체 검색을 제공하지 않습니다',
			'common.collectedVideoFormatIncorrectCannotFindVideoUri' => '지원하지 않는 동영상 형식이라 동영상 주소를 찾을 수 없습니다',
			'common.amountMustPositive' => '금액은 0보다 커야 합니다',
			'common.answer' => '받기',
			'common.collapse' => '접기',
			'common.complianceKeyChangedActionConfirm' => '교체 확인',
			'common.complianceKeyChangedActionKeep' => '나중에 확인',
			'common.complianceKeyChangedBody' => '서버가 내려준 컴플라이언스 감사 공개 키가 로컬 고정값과 일치하지 않습니다. 관리자가 의도한 키 교체라면 "교체 확인"을 누르고, 그렇지 않다면 암호화 메시지 전송을 중단한 후 관리자에게 확인해 주세요.',
			'common.complianceKeyChangedTitle' => '컴플라이언스 감사 키가 변경되었습니다',
			'common.declineCall' => '거절',
			'common.e2eeErrPeerNotOnboarded' => '상대방이 어떤 기기에서도 로그인한 적이 없어 암호화 전송이 일시적으로 불가합니다. 상대방이 로그인한 후 다시 시도해 주세요',
			'common.e2eeRecoveryKeyCopiedAutoClear' => ({required Object seconds}) => '복구 키가 복사되었습니다. ${seconds}초 후 클립보드에서 자동으로 지워지니 빨리 저장해 주세요',
			'common.e2eeErrAttachmentSeal' => '암호화 첨부 파일 봉인에 실패하여 파일이 업로드되지 않았습니다. 잠시 후 다시 시도해 주세요',
			'common.e2eeErrForwardPlaintextTarget' => '대화 상대가 종단 간 암호화되어 있지 않아 암호화 첨부 파일을 전달할 수 없습니다',
			'common.e2eeErrForwardUndecryptable' => '원본 암호화 첨부 파일을 이 기기에서 복호화할 수 없어 전달에 실패했습니다',
			'common.e2eeRetryFailedMessages' => '복호화에 실패한 메시지 다시 시도',
			'common.e2eeRetryFailedDone' => ({required Object count}) => '복호화에 실패한 메시지 ${count}건을 다시 시도했습니다',
			'common.e2eeRetryFailedNone' => '재시도할 메시지가 없습니다',
			'common.e2eeModeStandard' => '표준 모드',
			'common.e2eeModeCompliance' => '컴플라이언스 암호화',
			'common.e2eeModeStrict' => '종단 간 암호화',
			'common.e2eeRecoveryKeySaveNote' => '이 복구 키를 즉시 저장하세요(스크린샷 또는 비밀번호 관리자에 보관). 암호를 잊었을 때 백업을 복호화할 수 있는 유일한 수단이며, 잃어버리면 백업을 영구히 복구할 수 없습니다.',
			'common.e2eeRecoveryKeyTitle' => '복구 키',
			'common.e2eeUseRecoveryKey' => '복구 키 생성(암호 분실 시 대비용)',
			'common.enterAmount' => '금액을 입력해 주세요',
			'common.expandFull' => '펼치기',
			'common.f2fEnteringGroup' => ({required Object count}) => '${count}명이 그룹 채팅에 참여했습니다',
			'common.f2fSecretCode' => '암호',
			'common.hoursAgo' => '시간 전',
			'common.initConfigDecryptFailed' => '설정 복호화 실패: 앱과 서버의 보안 키가 일치하지 않습니다. 앱을 업데이트하거나 관리자에게 문의해 주세요',
			'common.justNow' => '방금',
			'common.me' => '나',
			'common.minimize' => '최소화',
			'common.minutesAgo' => '분 전',
			'common.momentsHasFailedUploads' => '업로드에 실패한 미디어가 있습니다. 다시 시도하거나 제거한 후 게시해 주세요',
			'common.noHistory' => '기록이 없습니다',
			'common.noNewRegisteredUsersTitle' => '새로 가입한 사용자가 없습니다',
			'common.payReceiveSuccess' => '받기 완료!',
			'common.purchaseConfirming' => '결제 확인 중입니다. 주문 상태는 잠시 후 확인해 주세요',
			'common.reconnecting' => '네트워크 상태가 좋지 않아 다시 연결 중…',
			'common.redPacketAmountTooSmall' => '총 금액은 개수 × 0.01위안 이상이어야 합니다',
			'common.redPacketBrand' => 'IMBoy 복주머니',
			'common.redPacketCount' => '복주머니 개수',
			'common.redPacketCountEmpty' => '복주머니 개수를 입력해 주세요',
			'common.redPacketCountMin' => '복주머니 개수는 1개 이상이어야 합니다',
			'common.redPacketCountUnit' => '개',
			'common.redPacketCurrentLucky' => '현재: 랜덤 복주머니',
			'common.redPacketCurrentNormal' => '현재: 일반 복주머니',
			'common.redPacketDialogSubtitle' => '좋은 일이 가득하길, 복 많이 받으세요',
			'common.redPacketDialogTitle' => '복주머니가 도착했습니다',
			'common.redPacketFetchError' => '복주머니 상세 조회 오류',
			'common.redPacketFetchFailed' => '복주머니 상세를 불러오지 못했습니다',
			'common.redPacketGreetingLabel' => '메시지 / 축하 문구',
			'common.redPacketNotFound' => '복주머니가 없거나 삭제되었습니다',
			'common.redPacketReceiverLabel' => ({required Object uid}) => '사용자: ${uid}',
			'common.redPacketSingleAmount' => '개별 금액',
			'common.redPacketStuffLucky' => '금액을 넣어 복주머니 보내기',
			'common.redPacketStuffNormal' => '지갑에 넣어 보내기',
			'common.redPacketSwitchToLucky' => '랜덤 복주머니로 변경',
			'common.redPacketSwitchToNormal' => '일반 복주머니로 변경',
			'common.redPacketTotalAmount' => '총 금액',
			'common.redPacketView' => '복주머니 보기',
			'common.switchCamera' => '카메라 전환',
			'common.timeDaysShort' => ({required Object count}) => '${count}일',
			'common.timeHoursShort' => ({required Object count}) => '${count}시간',
			'common.timeMinutesShort' => ({required Object count}) => '${count}분',
			'common.timeNowShort' => '지금',
			'common.transferAccepted' => '받기 완료',
			'common.transferAmountLabel' => '송금 금액',
			'common.transferConfirm' => '송금 확인',
			'common.transferDefaultRemark' => '친구에게 송금',
			'common.transferMinAmountError' => '송금 최소 금액은 0.01위안입니다',
			'common.transferPending' => '상대방 확인 대기 중',
			'common.transferReceiving' => '받는 중...',
			'common.transferRefunded' => '반환됨',
			'common.transferRemarkLabel' => '송금 메모',
			'common.transferTapToReceive' => '탭하여 받기',
			'common.uploadPartialFailed' => ({required Object count}) => '${count}개 항목 업로드 실패',
			'common.voiceSttConverting' => '인식 중...',
			'common.voiceSttNotConfigured' => '텍스트 변환 기능이 아직 설정되지 않았습니다',
			'common.voiceSttPreviewTitle' => '음성 텍스트 변환 미리보기',
			'common.retry' => '다시 시도',
			'common.retrying' => '다시 시도 중…',
			'common.denylistResultUnknown' => '작업 결과를 알 수 없습니다. 다시 시도하기 전에 차단 목록을 확인하세요.',
			'common.denylistLocalNotSynced' => '서버에서 처리했지만 로컬 상태가 동기화되지 않았습니다.',
			'common.friendConfirmResultUnknown' => '친구 승인 결과를 알 수 없습니다. 먼저 친구 관계를 확인하세요.',
			'common.legacyUploadRecoveryTitle' => '첨부파일 복구',
			'common.legacyUploadRecoveryBody' => '기존 업로드 기록은 유지됩니다. 대화 기록을 확인하고 원래 메시지가 전송되지 않았다면 파일을 선택해 새 메시지로 보내세요.',
			'common.legacyUploadSelectOriginal' => '파일을 선택해 새 메시지 보내기',
			'common.legacyUploadOutboxCheck' => '메시지가 이미 전송 대기 중일 수 있습니다. 다시 보내기 전에 대화 기록을 확인하세요.',
			'common.legacyUploadRecoveryMismatch' => '선택한 파일이 일치하지 않거나 복구할 수 없습니다.',
			'common.legacyUploadRecoveryContinues' => '첨부파일을 복구했습니다. 원래 메시지 처리를 계속합니다.',
			'common.legacyUploadReturnToOriginalPage' => '업로드가 완료되지 않았습니다. 원래 화면에서 파일을 다시 선택하고 제출하세요。',
			'common.f2fLocationRequired' => '위치 권한과 서비스를 켠 후 주변 친구와 다시 시도하세요.',
			'common.f2fMemberHint' => '친구의 프로필 사진을 눌러 프로필을 보고 친구로 추가하세요.',
			'common.pleaseSelectLocation' => '위치를 선택하세요',
			'common.myLocation' => '내 위치',
			'common.searchConversations' => '대화',
			'common.webpageLoadProblem' => '페이지 콘텐츠를 불러오는 중 문제가 발생했습니다. 다시 시도하세요.',
			'common.webReadOnlySettingsHint' => '웹에서는 읽기 전용입니다. 앱에서 변경하세요.',
			'common.legacyUploadCheckLocal' => '로컬 전송 상태 확인',
			'common.textTooLarge' => '텍스트가 64 KiB를 초과합니다. 수정한 후 다시 시도하세요.',
			'common.e2eeBackupDeviceKeySyncPending' => '알림: 기기 신원 동기화가 아직 완료되지 않아 이 기기에서 새 메시지를 일시적으로 복호화하지 못할 수 있습니다. 다시 로그인하면 자동으로 동기화가 완료됩니다',
			'common.e2eeBackupSetupBlockedToast' => '먼저 키 백업 설정을 완료해 주세요',
			'common.e2eeBackupSetupBody' => '복구 암호를 설정하고 클라우드 백업을 업로드해야 기기 변경이나 재설치 후 암호화된 채팅 기록을 복원할 수 있습니다. 백업이 없으면 과거 메시지를 새 기기에서 복호화할 수 없습니다.',
			'common.e2eeBackupSetupBusyHint' => '이 기기에서 암호화해 클라우드로 업로드하는 중입니다. 잠시만 기다려 주세요. 네트워크가 불안정하면 아래 「나중에」를 눌러 건너뛸 수 있습니다',
			'common.e2eeBackupSetupLater' => '나중에 하기(다음 실행 때 다시 알림)',
			'common.e2eeBackupSetupLaterConfirmBody' => '지금 설정하지 않으면 기기 변경이나 재설치 후 이 암호화 채팅 기록을 복호화하거나 찾을 수 없습니다. 다음 실행 때 다시 알림을 드립니다.',
			'common.e2eeBackupSetupLaterConfirmLeave' => '나중에 설정',
			'common.e2eeBackupSetupLaterConfirmStay' => '계속 설정',
			'common.e2eeBackupSetupLaterConfirmTitle' => '백업 설정을 건너뛸까요?',
			'common.e2eeBackupSetupPostponedToast' => '나중으로 미뤘습니다. 다음 실행 때 다시 알립니다',
			'common.e2eeBackupSetupPwdHint' => '복구 암호를 직접 정하거나 아래를 눌러 무작위 복구 키를 생성하세요',
			'common.e2eeBackupSetupPwdTooShort' => '암호는 최소 8자 이상이어야 합니다',
			'common.e2eeBackupSetupSavedNote' => '복구 암호가 이 기기의 보안 저장소에 저장되었습니다. 이후 키가 변경되면 자동으로 재사용되어 백업을 다시 업로드하므로 다시 입력할 필요가 없습니다.',
			'common.e2eeBackupSetupSubmit' => '완료하고 클라우드 백업 업로드',
			'common.e2eeBackupSetupTimeoutToast' => '업로드 시간이 초과되었습니다. 네트워크를 확인하고 재시도하거나 나중에 설정해 주세요',
			'common.e2eeBackupSetupTitle' => '암호화 기록 보호',
			'common.e2eeBackupSetupUploading' => '업로드 중…',
			'common.e2eeBackupSetupWeakHint' => '암호가 짧습니다. 12자 이상을 권장합니다. 또는 아래 「복구 키 생성」으로 무작위 키를 사용하세요',
			'common.attachmentRecoveryUnavailable' => '원본 첨부 파일을 복구할 수 없습니다. 작업은 유지됩니다.',
			'common.attachmentRecoveryContinue' => '선택한 첨부 파일 복구',
			'common.attachmentRecoveryCheckSubmission' => '원래 화면에서 전송 결과를 확인하세요.',
			'common.attachmentRecoveryReselect' => '원래 화면에서 파일을 다시 선택하세요.',
			'complaint.complaint' => '신고',
			'complaint.e2eeConsentTitle' => '암호화 메시지 증거 제출',
			'complaint.e2eeConsentBody' => '이 메시지는 종단 간 암호화되어 있어 서버가 내용을 볼 수 없습니다. 발췌를 제출하면 선택한 평문이 검토자에게 공개됩니다. 동의하시겠습니까?',
			'complaint.e2eeConsentSubmit' => '동의하고 증거 제출',
			'complaint.e2eeConsentDecline' => '콘텐츠 없이 신고만',
			'complaintReason.spam' => '스팸',
			'complaintReason.harassment' => '괴롭힘',
			'complaintReason.inappropriate' => '부적절한 내용',
			'complaintReason.other' => '기타',
			'contact.blocked' => '차단됨',
			'contact.applyChanges' => '변경사항을 적용하려면 앱을 재시작하세요',
			'contact.inputNewTag' => '새 태그 입력...',
			'contact.denylist' => '차단 목록',
			'contact.denylistEmpty' => '차단 목록이 비어있습니다',
			'contact.favoriteGroupTagsEtc' => '즐겨찾기 이름, 그룹 이름, 태그 등',
			'contact.newFriend' => '새 친구',
			'contact.recommendToFriend' => '친구에게 추천',
			'contact.remark' => '메모',
			'contact.remarksTags' => '메모 및 태그',
			'contact.selectAGroup' => '그룹 선택',
			'contact.selectFriends' => '친구 선택',
			'contact.tags' => '태그',
			'contact.suggestedTags' => '제안된 태그',
			'contact.pleaseEnterRemark' => '메모를 입력해 주세요',
			'contact.enterRemark' => '메모 이름을 입력해 주세요',
			'contact.pleaseEnterTags' => '태그를 입력하세요',
			'contact.momentsVisibilityFriends' => '친구만',
			'contact.tagLengthExceeded' => ({required Object param}) => '태그 길이는 ${param}자를 초과할 수 없습니다',
			'contact.maxTagsExceeded' => ({required Object param}) => '최대 ${param}개의 태그를 추가할 수 있습니다',
			'contact.selectedTags' => ({required Object param, required Object max}) => '선택된 태그 (${param}/${max})',
			'contact.friendRequestSent' => '전송됨',
			'contact.channelMaxTagsCount' => '태그는 최대 8개까지 추가할 수 있습니다',
			'contact.tagInputHint' => '태그 입력...',
			'customerService.actionDraftWarning' => '미전송 초안이 있습니다. 이 작업을 확인해도 초안이 전송되지 않습니다.',
			'customerService.actionSendingWarning' => '메시지 전송 중입니다. 완료를 기다리고 확인한 후 진행해 주세요.',
			'customerService.actionUnconfirmedWarning' => '미확인 메시지가 남아 있습니다. 먼저 결과를 확인해 주세요. 현재는 세션 작업을 제출할 수 없습니다.',
			'customerService.actionUploadingWarning' => '첨부 파일 업로드 중입니다. 완료를 기다리고 확인한 후 진행해 주세요.',
			'customerService.activeEmptyHint' => '대기 목록에서 배정받으면 세션이 여기에 표시됩니다',
			'customerService.activeEmptyTitle' => '처리 중인 세션 없음',
			'customerService.attachAction' => '첨부',
			'customerService.attachBinaryNoPreview' => '바이너리 콘텐츠는 미리보기를 지원하지 않습니다',
			'customerService.attachCancel' => '이후 업로드 단계 중지',
			'customerService.attachCancelled' => '첨부 파일이 업로드 시작 전에 취소되었습니다',
			'customerService.attachConfirming' => '업로드된 파일 확인 중',
			'customerService.attachPreparing' => '첨부 파일 준비 중',
			'customerService.attachPresigning' => '업로드 권한 요청 중',
			'customerService.attachPreviewTitle' => '첨부 파일 미리보기(기업 보안 채널)',
			'customerService.attachPreviewTruncated' => '일부 텍스트만 표시됩니다. 저장한 파일에는 전체 내용이 포함됩니다.',
			'customerService.attachRetry' => '첨부 파일 업로드 재시도',
			'customerService.attachSave' => '파일 저장',
			'customerService.attachSaveFailed' => '저장에 실패했습니다. 재시도할 수 있습니다.',
			'customerService.attachSaved' => '파일이 저장되었습니다',
			'customerService.attachStatusUnavailable' => ({required Object size}) => '일시적으로 사용 불가 · ${size}',
			'customerService.attachTooLarge' => '첨부 파일은 비어 있지 않아야 하며 25 MiB 이하여야 합니다.',
			'customerService.attachUnknown' => '업로드 결과가 완전히 확인되지 않았습니다. 자동 재시도나 메시지 전송을 하지 않았습니다.',
			'customerService.attachUnnamedFile' => '첨부 파일',
			'customerService.attachUnsupportedType' => '지원하지 않는 파일 형식입니다. 다른 파일을 선택해 주세요',
			'customerService.attachUploadFailed' => '첨부 파일 업로드에 실패했습니다. 재시도해 주세요',
			'customerService.attachUploadStopped' => '업로드가 완료되지 않아 이후 단계를 중지했습니다. 권한과 세션 상태를 확인한 후 파일을 다시 선택해 주세요.',
			'customerService.attachUploaded' => '첨부 파일이 업로드되었습니다',
			'customerService.attachUploadedNotSent' => '첨부 파일은 업로드되었으나 메시지 전송 결과가 미확인입니다. 전송 결과를 확인해 주세요. 다시 업로드하지 마세요.',
			'customerService.attachUploading' => ({required Object sent, required Object total}) => '바이트 업로드 중: ${sent} / ${total}',
			'customerService.channelUnavailable' => '메시지 채널을 일시적으로 사용할 수 없습니다. 서버의 세션 바인딩을 기다리는 중',
			'customerService.claimAction' => '배정받기',
			'customerService.claimConflict' => '이 세션은 다른 상담원이 배정받았거나 상태가 변경되었습니다. 최신 대기열로 갱신했습니다',
			'customerService.claimFailed' => '배정에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'customerService.claimForbidden' => '상담원이 중지되어 배정받을 수 없습니다',
			'customerService.claimOffboardingRequired' => '퇴사 인수인계 중이라 일시적으로 배정받을 수 없습니다',
			'customerService.claimSuccess' => '배정받았습니다',
			'customerService.closeAction' => '세션 종료',
			'customerService.closeBody' => '종료 후 고객에게 평가가 안내되고 세션은 읽기 전용이 됩니다.',
			'customerService.closeConflict' => '세션 상태가 변경되었습니다. 새로고침하여 확인한 후 다시 진행해 주세요.',
			'customerService.closeFailed' => '종료에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'customerService.closeReasonLabel' => '종료 사유(선택)',
			'customerService.closeReasonTooLong' => ({required Object max}) => '종료 사유는 ${max}자를 초과할 수 없습니다',
			'customerService.closeSuccess' => '세션이 종료되었습니다',
			'customerService.closeTitle' => '세션 종료 확인',
			'customerService.closedEmptyHint' => '종료된 세션은 여기에 보관 표시됩니다',
			'customerService.closedEmptyTitle' => '종료된 세션 없음',
			'customerService.closedReadonly' => '세션이 종료되었습니다. 내용은 보기만 가능합니다',
			'customerService.countUnavailable' => '--',
			'customerService.entrySubtitle' => '대기 중인 고객 세션을 배정받아 처리합니다',
			'customerService.entryTitle' => '고객지원 워크스페이스',
			'customerService.inputHint' => '답장 내용 입력…',
			'customerService.loadFailedTitle' => '불러오기 실패',
			'customerService.loadMoreFailed' => '더 불러오지 못했습니다. 위로 밀어 재시도하세요',
			'customerService.loadingMore' => '더 불러오는 중…',
			'customerService.newMessagesJump' => '새 메시지 있음 · 최신 보기',
			'customerService.noMore' => '더 이상 없습니다',
			'customerService.noSeatHint' => '활성화된 고객지원 상담원 석이 없습니다. 기업 관리자에게 개설을 요청해 주세요',
			'customerService.noSeatTitle' => '사용 가능한 상담원 석 없음',
			'customerService.offboardingRequired' => '퇴사 인수인계 중이라 세션 처리 권한이 이관되었으며 이 세션은 읽기 전용입니다',
			'customerService.offlineHint' => '네트워크를 사용할 수 없습니다. 네트워크를 확인하고 재시도해 주세요',
			'customerService.orgSelectorLabel' => '기업',
			'customerService.presenceAwayAction' => '자리비움으로 설정',
			'customerService.presenceCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 세션',
			'customerService.presenceMenuLabel' => '상담원 상태',
			'customerService.presenceResumeAction' => '자동으로 복귀',
			'customerService.presenceStatusAway' => '자리비움',
			'customerService.presenceStatusBusy' => '바쁨',
			'customerService.presenceStatusOffline' => '오프라인',
			'customerService.presenceStatusOnline' => '온라인',
			'customerService.presenceUnavailable' => '상태를 사용할 수 없음',
			'customerService.queuedEmptyHint' => '당겨서 새로고침하면 새 세션이 여기에 나타납니다',
			'customerService.queuedEmptyTitle' => '대기 중인 세션 없음',
			'customerService.ratedReadonly' => '세션이 평가되어 종료되었습니다. 내용은 보기만 가능합니다',
			'customerService.ratedTitle' => '고객이 평가를 완료했습니다',
			'customerService.ratingScoreLabel' => ({required Object score}) => '고객 평가: 별 ${score}개',
			'customerService.ratingTimeLabel' => ({required Object time}) => '평가 시각: ${time}',
			'customerService.ratingUnknownTitle' => '평가 상태 알 수 없음',
			'customerService.readOnlySuspended' => '상담원이 중지(suspend)되어 메시지 채널이 읽기 전용으로 전환되었고 백그라운드 수신/발신이 중지되었습니다',
			'customerService.seatAtCapacity' => '석 동시 한도가 찼습니다(처리 중 세션이 한도). 처리 중인 세션을 종료하거나 관리자에게 용량 조정을 요청해 주세요',
			'customerService.seatDisabledNotice' => '석이 비활성화되었습니다',
			'customerService.seatLabel' => '상담원',
			'customerService.seatSuspendedNotice' => '상담원이 중지되어 대기열은 보기만 가능합니다',
			'customerService.sendConflict' => '세션 상태가 변경되었습니다. 최신 상태로 갱신했습니다',
			'customerService.sendFailed' => '전송에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'customerService.sessionTitle' => '고객지원 세션',
			'customerService.sourceLabel' => '출처',
			'customerService.sourceWidget' => '웹',
			'customerService.tabActive' => '처리 중',
			'customerService.tabClosed' => '종료됨',
			'customerService.tabQueued' => '대기',
			'customerService.targetAvailable' => '전환 가능',
			'customerService.targetBusy' => '바쁨',
			'customerService.title' => '고객지원 워크스페이스',
			'customerService.transferAction' => '전환',
			'customerService.transferConfirmBody' => ({required Object name}) => '현재 세션을 ${name}에게 넘길까요? 전환 후 이 세션을 더 이상 담당하지 않습니다.',
			'customerService.transferConfirmTitle' => '전환 확인',
			'customerService.transferConflict' => '세션 상태가 변경되었습니다. 새로고침하여 확인한 후 다시 진행해 주세요.',
			'customerService.transferEmpty' => '전환할 수 있는 같은 기업 상담원이 없습니다',
			'customerService.transferFailed' => '전환에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'customerService.transferSuccess' => '전환되었습니다',
			'customerService.transferTitle' => '같은 기업 상담원에게 전환',
			'customerService.transferredAway' => '세션이 다른 상담원에게 넘겨졌습니다. 이 세션은 읽기 전용입니다',
			'customerService.unreadBadgeLabel' => ({required Object n}) => '읽지 않음 ${n}건',
			'customerService.visitorLabel' => '고객',
			'customerService.waitingDaysHours' => ({required Object d, required Object h}) => '${d}일 ${h}시간',
			'customerService.waitingHoursMinutes' => ({required Object h, required Object m}) => '${h}시간 ${m}분',
			'customerService.waitingJustNow' => '방금',
			'customerService.waitingMinutes' => ({required Object n}) => '${n}분',
			'customerService.waitingRatingTitle' => '세션이 종료되었습니다. 고객 평가를 기다리는 중',
			'customerService.governance.actionDone' => '작업이 적용되었습니다',
			'customerService.governance.actionFailed' => '작업에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'customerService.governance.errorForbidden' => '거버넌스 권한 없음: 고객지원 거버넌스는 기업 owner/admin만 사용할 수 있습니다',
			'customerService.governance.errorLoadFailed' => '불러오기 실패',
			'customerService.governance.errorNoDefaultWorkspace' => '기업에 기본 워크스페이스가 설정되지 않아 거버넌스 범위를 정할 수 없습니다',
			'customerService.governance.errorWithCode' => ({required Object msg, required Object code}) => '${msg}(${code})',
			'customerService.governance.limitAdjustAction' => '한도 조정',
			'customerService.governance.limitAdjustTitle' => '상담원 석 한도 조정',
			'customerService.governance.limitAtCapacity' => '한도 도달',
			'customerService.governance.limitCardTitle' => '상담원 석 한도',
			'customerService.governance.limitClearAction' => '한도 해제(무제한)',
			'customerService.governance.limitInputLabel' => '석 상한(양의 정수, 비워 두면 무제한)',
			'customerService.governance.limitInvalidInput' => '양의 정수를 입력해 주세요',
			'customerService.governance.limitSaved' => '한도가 업데이트되었습니다',
			'customerService.governance.limitUnlimited' => '무제한',
			'customerService.governance.limitValueLabel' => ({required Object used, required Object limit}) => '${used}/${limit} 석',
			'customerService.governance.resumeAction' => '상담원 활성화',
			'customerService.governance.retry' => '재시도',
			'customerService.governance.scopeNote' => '이 페이지는 기업 거버넌스 화면(owner/admin)입니다. 서버의 403이 최종 권한 판정입니다.',
			'customerService.governance.seatCapacityLabel' => ({required Object active, required Object max}) => '${active}/${max} 세션',
			'customerService.governance.seatEnabledBadge' => '활성',
			'customerService.governance.seatIdentityLabel' => ({required Object identity}) => '상담원 ${identity}',
			'customerService.governance.seatLimitExceededHint' => ({required Object used, required Object limit}) => '석 한도가 찼습니다: ${used}/${limit} 사용 중, 상담원을 추가할 수 없습니다(seat_limit_exceeded)',
			'customerService.governance.seatLoadMore' => '더 불러오기',
			'customerService.governance.seatSuspendedBadge' => '중지됨',
			'customerService.governance.seatsEmpty' => '상담원 석이 없습니다',
			'customerService.governance.seatsSectionTitle' => '상담원 석',
			'customerService.governance.suspendAction' => '상담원 중지',
			'customerService.governance.suspendConfirmBody' => '중지된 상담원은 새 세션을 받을 수 없습니다. 진행 중인 세션은 영향을 받지 않으며 언제든 다시 활성화할 수 있습니다.',
			'customerService.governance.suspendConfirmTitle' => '이 상담원을 중지할까요?',
			'customerService.governance.title' => '고객지원 거버넌스',
			'discovery.findNearbyPeople' => '주변 사람 찾기',
			'discovery.moment' => '모멘트',
			'discovery.nearbyPeopleExplain' => '주변 사용자가 귀하의 프로필을 보고 메시지를 보낼 수 있습니다. 이는 새 친구를 찾는 데 도움이 될 수 있지만 과도한 주의를 끌 수도 있습니다. 언제든지 프로필 공유를 중단할 수 있습니다.\n전화번호는 숨겨집니다.',
			'discovery.peopleNearby' => '주변 사람',
			'discovery.scanResult' => '스캔 결과',
			'discovery.myChannels' => '내 채널',
			'discovery.otherUsersCanFindMe' => '다른 사용자가 검색을 통해 찾을 수 있습니다',
			'discovery.momentsDenyUidsLabel' => '제외할 UID 목록 (쉼표로 구분)',
			'discovery.moments' => '모멘트',
			'discovery.momentsWriteComment' => '댓글을 입력하세요...',
			'discovery.momentsVisibility' => '공개 범위',
			'discovery.momentsVisibilityPublic' => '공개',
			'discovery.momentsVisibilityPartial' => '일부만',
			'discovery.momentsVisibilityExclude' => '특정 친구 제외',
			'discovery.momentsDraftRestored' => '마지막 저장된 임시글이 복원되었습니다',
			'discovery.momentsFeedStale' => '네트워크 오류로 캐시된 내용을 표시합니다',
			'discovery.momentActionLike' => '좋아요',
			'discovery.momentActionCancelLike' => '좋아요 취소',
			'discovery.momentActionComment' => '댓글',
			'discovery.momentActionDelete' => '삭제',
			'discovery.momentActionReport' => '신고',
			'discovery.momentActionCancel' => '취소',
			'discovery.momentLikedBy' => ({required Object names}) => '${names}님이 좋아합니다',
			'discovery.momentAndOthersLiked' => ({required Object names, required Object count}) => '${names} 외 ${count}명이 좋아합니다',
			'discovery.momentContentPlaceholder' => '지금 이 순간의 생각...',
			'discovery.momentShowFull' => '전체 보기',
			'discovery.momentCollapse' => '접기',
			'discovery.momentsDraftKeepTitle' => '초안을 보관하시겠습니까?',
			'discovery.momentsDraftKeepMessage' => '보관하면 다음에 이어서 편집할 수 있습니다',
			'discovery.momentsDraftDiscard' => '버리기',
			'discovery.momentsDraftKeep' => '보관',
			'discovery.openChannel' => '채널 열기',
			'discovery.paidChannelLocked' => '유료 채널 콘텐츠가 잠겨 있습니다',
			'discovery.webQRScanned' => '스캔 완료',
			'discovery.momentActionMore' => '더 보기',
			'discovery.momentAtCount' => ({required Object count}) => '${count}명',
			'discovery.momentAtReminded' => ({required Object name}) => '${name}님에게 알림을 보냈습니다',
			'discovery.momentAtRemindedMore' => ({required Object name, required Object count}) => '${name}님 외 ${count}명에게 알림을 보냈습니다',
			'discovery.momentAtWho' => '알림 받을 사람',
			'discovery.momentLikesCountOnly' => ({required Object count}) => '${count}명이 좋아합니다',
			'discovery.momentLocation' => '위치',
			'discovery.momentLocationNone' => '위치 표시 안 함',
			'enterpriseAnnouncements.title' => '기업 공지',
			'enterpriseAnnouncements.nextPage' => '다음 페이지',
			'enterpriseApp.title' => '엔터프라이즈 앱',
			'enterpriseApp.badgeAppDelegated' => '앱 대행 발송',
			'enterpriseApp.badgeHumanDelegated' => '사람이 앱 경유',
			'enterpriseApp.badgeSystemSent' => '시스템 알림',
			'enterpriseApp.originTitle' => '메시지 출처',
			'enterpriseApp.originSenderApplication' => '앱 대행 발송(Application)',
			'enterpriseApp.originSenderHuman' => '사람 대행 발송(Human sender)',
			'enterpriseApp.originSenderSystem' => '시스템 발송(System)',
			'enterpriseApp.originApplicationId' => ({required Object id}) => '출처 앱 ${id}',
			'enterpriseApp.originSystemId' => ({required Object id}) => '발신 시스템 ${id}',
			'enterpriseApp.originHosted' => '기업 호스팅(개인 대화 아님)',
			'enterpriseApp.originLabelSender' => '발신 출처',
			'enterpriseApp.originLabelEncryption' => '암호화',
			'enterpriseApp.originNonE2ee' => '종단간 암호화 아님',
			'enterpriseApp.originE2ee' => '종단간 암호화(사람 직접 발송)',
			'enterpriseApp.originMismatchTitle' => '출처 정보 불일치',
			'enterpriseApp.originMismatchHint' => '이 메시지에는 기업 앱 출처와 종단간 암호화 페이로드가 함께 있습니다. 암호화되지 않은 기업 호스팅 메시지로 표시하며, 사람이 직접 보낸 암호화 메시지로 취급하지 않습니다.',
			'enterpriseApp.originUnrecognized' => '출처 표식을 인식할 수 없어 암호화 없음으로 표시합니다',
			'enterpriseApp.actionDetails' => '상세',
			'enterpriseApp.cardLinkBadge' => '링크 카드',
			'enterpriseApp.cardLinkOpen' => '링크 열기',
			'enterpriseApp.cardActionBadge' => '업무 작업 카드',
			'enterpriseApp.cardActionOpen' => '작업 실행',
			'enterpriseApp.cardActionUnavailable' => '실행 가능한 작업이 아직 없습니다',
			'enterpriseApp.cardPayloadInvalid' => '카드 내용을 표시할 수 없습니다',
			'enterpriseApp.groupTitle' => '기업 그룹',
			'enterpriseApp.groupArchivedBadge' => '보관됨',
			'enterpriseApp.groupActionArchive' => '보관',
			'enterpriseApp.groupArchiveTitle' => '기업 그룹 보관',
			'enterpriseApp.groupArchiveHint' => '보관은 단방향입니다. 보관 후에는 모든 기업 API에서 보이지 않으며 되돌릴 수 없습니다.',
			'enterpriseApp.groupActionRename' => '그룹 이름 변경',
			'enterpriseApp.groupRenameHint' => '새 그룹 이름',
			'enterpriseApp.groupMembersTitle' => '멤버와 역할',
			'enterpriseApp.groupRoleMember' => '멤버',
			'enterpriseApp.groupRoleGuest' => '게스트',
			'enterpriseApp.groupRoleAdmin' => '관리자',
			'enterpriseApp.groupRoleOwner' => '소유자',
			'enterpriseApp.groupRoleViceOwner' => '부소유자',
			'enterpriseApp.groupRoleOwnerLocked' => '소유자 역할은 변경할 수 없으며 앱으로도 지정할 수 없습니다',
			'enterpriseApp.groupOverLimit' => '멤버 수가 페이지 상한을 초과하여 로딩을 중단했습니다',
			'enterpriseApp.groupEmpty' => '기업 그룹이 없습니다',
			'enterpriseApp.directoryTitle' => '멤버 검색',
			'enterpriseApp.directoryHint' => '이름 또는 사번으로 검색',
			'enterpriseApp.directoryEmpty' => '일치하는 멤버가 없습니다',
			'enterpriseApp.directoryBounded' => '제한 디렉터리: 페이지 단위만 제공, 전체 내보내기 없음',
			'enterpriseApp.directoryLoadMore' => '더 불러오기',
			'enterpriseApp.directoryEnd' => '목록 끝',
			'enterpriseApp.retentionTitle' => '첨부 파일 보존',
			'enterpriseApp.retentionUntil' => ({required Object time}) => '${time} 까지 보존',
			'enterpriseApp.holdNone' => '보류 없음',
			'enterpriseApp.holdHeld' => '보류 중',
			'enterpriseApp.holdReason' => ({required Object reason}) => '보류 사유: ${reason}',
			'enterpriseApp.purgeLive' => '삭제되지 않음',
			'enterpriseApp.purgePurged' => '삭제됨',
			'enterpriseApp.retentionNoDelete' => '거버넌스 기록은 삭제할 수 없습니다',
			'enterpriseApp.retentionExtendOnly' => '보존 기간은 연장만 가능하며 단축할 수 없습니다',
			'enterpriseApp.purgeBlockedHold' => '보류가 유효하여 삭제할 수 없습니다',
			'enterpriseApp.purgeBlockedRetention' => '보존 기간이 지나지 않아 삭제할 수 없습니다',
			'enterpriseApp.purgeBlockedPurged' => '이미 삭제되어 되돌릴 수 없습니다',
			'enterpriseApp.actionRetry' => '다시 시도',
			'enterpriseApp.actionSignIn' => '다시 로그인',
			'enterpriseApp.error400Title' => '요청이 거부되었습니다',
			'enterpriseApp.error400Hint' => '제출한 내용이 요구 사항에 맞지 않습니다. 확인 후 다시 시도하세요.',
			'enterpriseApp.error401Title' => '로그인이 만료되었습니다',
			'enterpriseApp.error401Hint' => '다시 로그인한 후 시도하세요.',
			'enterpriseApp.error403Title' => '기업 앱이 비활성화되었습니다',
			'enterpriseApp.error403Hint' => '이 앱 또는 소속 기업이 비활성화되었습니다. 기업 관리자에게 문의하세요.',
			'enterpriseApp.error403ScopeTitle' => '권한 범위 부족',
			'enterpriseApp.error403ScopeHint' => '현재 자격 증명에 이 작업에 필요한 범위가 부여되지 않았습니다.',
			'enterpriseApp.error403BoundaryTitle' => '기업 경계를 벗어났습니다',
			'enterpriseApp.error403BoundaryHint' => '이 리소스는 현재 앱의 기업 또는 워크스페이스에 속하지 않습니다.',
			'enterpriseApp.error404Title' => '리소스를 찾을 수 없습니다',
			'enterpriseApp.error404Hint' => '리소스가 없거나 접근 가능한 기업 범위를 벗어났습니다.',
			'enterpriseApp.error409Title' => '작업 충돌',
			'enterpriseApp.error409Hint' => '중복 제출이거나 상태가 변경되었습니다. 새로 고친 후 다시 시도하세요.',
			'enterpriseApp.error422IdentityTitle' => 'ID가 매핑되지 않음',
			'enterpriseApp.error422IdentityHint' => '이 멤버는 기업 외부 ID가 아직 연결되지 않았습니다. 먼저 연결하세요.',
			'enterpriseApp.error429Title' => '요청이 너무 많습니다',
			'enterpriseApp.error429Hint' => '기업 API 속도 제한에 도달했습니다. 잠시 후 다시 시도하세요.',
			'enterpriseApp.error500Title' => '서비스 내부 오류',
			'enterpriseApp.error500Hint' => '서비스가 일시적으로 이상합니다. 잠시 후 다시 시도하세요.',
			'enterpriseApp.error503Title' => '서비스 이용 불가',
			'enterpriseApp.error503Hint' => '기업 서비스 보안 게이트가 닫혀 있습니다. 잠시 후 다시 시도하세요.',
			'enterpriseApp.errorUnboundTitle' => '이 빌드에는 기업 채널이 연결되지 않았습니다',
			'enterpriseApp.errorUnboundHint' => '기업 거버넌스 API에는 시스템 수준 Root 자격 증명이 필요하며 클라이언트에 내장되지 않습니다. 배포 담당자가 채널을 연결해야 합니다.',
			'enterpriseApp.errorNetworkTitle' => '네트워크 사용 불가',
			'enterpriseApp.errorNetworkHint' => '연결을 확인한 후 다시 시도하세요.',
			'enterpriseApp.errorUnknownTitle' => '알 수 없는 결과',
			'enterpriseApp.errorUnknownHint' => '서비스가 알 수 없는 결과를 반환했습니다. 잠시 후 다시 시도하세요.',
			'enterpriseOa.title' => 'OA',
			'enterpriseOa.statusLoading' => '기업 워크스페이스 연결 중…',
			'enterpriseOa.statusErrorTitle' => 'OA를 불러올 수 없습니다',
			'enterpriseOa.statusErrorHint' => '네트워크 오류 또는 서비스를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.',
			'enterpriseOa.statusExpiredTitle' => '로그인 만료',
			'enterpriseOa.statusExpiredHint' => 'OA single sign-on 코드가 만료되었거나 이미 사용되었습니다. 다시 로그인해 주세요.',
			'enterpriseOa.statusLoggedOutTitle' => 'OA에서 로그아웃됨',
			'enterpriseOa.statusLoggedOutHint' => 'OA 세션이 종료되었습니다. 다시 single sign-on이 필요합니다.',
			'enterpriseOa.statusMismatchTitle' => '기업 OA 외부 이동이 차단됨',
			'enterpriseOa.statusMismatchHint' => '승인되지 않은 주소로의 이동이 감지되어 계정 보호를 위해 로딩을 중지했습니다.',
			'enterpriseOa.statusMismatchBlockedHost' => ({required Object host}) => '차단됨: ${host}',
			'enterpriseOa.statusOa401Title' => 'OA 로그인 상태 만료',
			'enterpriseOa.statusOa401Hint' => 'OA 서비스가 승인되지 않음을 반환했습니다. 다시 로그인해 주세요.',
			'enterpriseOa.actionRetry' => '다시 시도',
			'enterpriseOa.actionRestartSso' => '다시 로그인',
			'enterpriseOa.webviewSlotHint' => 'OA 페이지 컨테이너(W3 통합 예정)',
			'enterpriseOa.badgeDelegated' => 'OA 대리 전송',
			'enterpriseOa.markerNoE2ee' => '기업 호스팅 · 종단간 암호화 아님',
			'enterpriseOa.senderVia' => ({required Object origin}) => '${origin} 경유 전송',
			'enterpriseOa.ssoIssuing' => '단일 로그인 코드 요청 중…',
			'enterpriseOa.ssoCountdown' => ({required Object seconds}) => '코드가 ${seconds}초 후 만료됩니다. 빠르게 로그인해 주세요.',
			'enterpriseOa.workbenchTitle' => '워크벤치',
			'enterpriseOa.inboundTitle' => 'OA 계정으로 로그인',
			'enterpriseOa.startInbound' => 'OA에서 본인 확인',
			'enterpriseOa.accountChoice' => '기존 IMBoy 계정을 연결하거나 새 계정 생성을 명시적으로 선택하세요.',
			'enterpriseOa.confirmLink' => '현재 계정 연결 확인',
			'enterpriseOa.useExistingAccount' => '기존 IMBoy 계정에 로그인',
			'enterpriseOa.confirmCreate' => '새 IMBoy 계정 생성 확인',
			'enterpriseOa.apps' => '앱',
			'enterpriseOa.ssoInboundTitle' => '외부 계정 로그인',
			'enterpriseOa.ssoStartInbound' => '기업 계정으로 로그인',
			'error.restartRequired' => '앱 재시작 필요',
			'error.pleaseCheckNetwork' => '네트워크 설정을 확인해 주세요.',
			'error.networkTroubleshootingStep1' => '1. 휴대전화 설정을 열고 Wi-Fi 스위치를 켜 주세요.',
			'error.networkTroubleshootingStep2' => '2. 휴대전화 설정 - 일반 - 셀룰러 데이터를 열고 셀룰러 데이터 스위치를 켜 주세요.',
			'error.networkTroubleshootingStep3' => '3. 여전히 네트워크에 연결할 수 없는 경우, 휴대전화가 연결된 Wi-Fi가 인터넷에 액세스할 수 있는지 확인하거나 네트워크 운영자에게 문의해 주세요.',
			'error.suggestCheckNetwork' => '네트워크 설정을 확인하는 것이 좋습니다.',
			'error.e2eeErrTimeout' => '암호화 시간 초과, 네트워크 연결을 확인하고 다시 시도해주세요',
			_ => null,
		} ?? switch (path) {
			'error.e2eeErrNetwork' => '네트워크 오류로 암호화 실패, 메시지가 전송되지 않았습니다',
			'error.e2eeErrPolicyNotReady' => '종단 간 암호화 정책이 아직 준비되지 않았습니다. 잠시 후 다시 시도해 주세요',
			'error.liveRoomTitleRequired' => '제목을 입력해주세요',
			'group.enterSameGroup' => '주변 친구와 같은 그룹 채팅에 들어가세요',
			'group.enterTheGroup' => '그룹 입장',
			'group.groupAlias' => '그룹 내 내 닉네임',
			'group.groupAlbum' => '그룹 앨범',
			'group.groupDissolve' => '그룹 해체',
			'group.groupLeave' => '그룹 나가기',
			'group.groupMembers' => '그룹 구성원',
			'group.groupName' => '그룹 채팅 이름',
			'group.mutualGroupsWithHer' => '해당 사용자와의 공통 그룹 채팅',
			'group.groupOwner' => 'Owner',
			'group.groupAdmin' => 'Admin',
			'group.groupGuest' => '게스트',
			'group.setAdmin' => '관리자로 설정',
			'group.selectGroup' => '그룹 채팅 선택',
			'group.sureToDissolveGroup' => '이 그룹을 해체하시겠습니까?',
			'group.sureToLeaveGroup' => '이 그룹을 나가시겠습니까?',
			'group.groupAlbumNameHint' => '앨범 이름을 입력하세요',
			'group.groupAlbumRenameTitle' => '앨범 이름 변경',
			'group.groupAlbumRenamed' => '앨범 이름이 변경되었습니다',
			'group.groupAlbumUnnamed' => '이름 없는 앨범',
			'group.groupAlbumPhotoCount' => ({required Object count}) => '이미지 ${count}장',
			'group.groupAlbumPhotoIdMissing' => '이미지 ID가 없어 상세정보를 볼 수 없습니다',
			'group.groupAlbumPhotoListTitle' => '앨범 이미지',
			'group.groupAlbumPhotoSelectedCount' => ({required Object count}) => '${count}개 선택됨',
			'group.groupAlbumPhotoEmpty' => '이미지가 없습니다',
			'group.groupAlbumPhotoUrlMissing' => '이미지 주소가 없어 열 수 없습니다',
			'group.groupAlbumPhotoUrlInvalid' => '이미지 주소가 잘못되었습니다',
			'group.groupAlbumPhotoDetailTitle' => '이미지 상세',
			'group.groupAlbumPhotoSetCover' => '표지로 설정',
			'group.groupAlbumPhotoPrev' => '이전',
			'group.groupAlbumPhotoLikeCount' => '좋아요 수',
			'group.groupAlbumPhotoCommentCount' => '댓글 수',
			'group.groupAlbumPhotoMyLike' => '내 좋아요',
			'group.groupAlbumPhotoIdLabel' => '이미지 ID',
			'group.e2eeKeyManagement' => 'E2EE 키 관리',
			'group.e2eeKeyManagementSubtitle' => '종단간 암호화 키를 백업, 복구 및 관리합니다',
			'group.e2eeTitle' => '종단간 암호화',
			'group.e2eeEnableConfirm' => '활성화하면 그룹 메시지가 종단간 암호화되어 구성원의 기기에서만 복호화할 수 있습니다. 이 작업은 되돌릴 수 없습니다. 활성화하시겠습니까?',
			'group.enterGroupChat' => '그룹 채팅 입장',
			'group.groupCreated' => '그룹 채팅이 생성되었습니다',
			'group.groupCreatedSuccess' => '그룹 채팅이 생성되었습니다. 그룹 정보를 완성하거나 바로 입장하세요',
			'group.groupInfo' => '그룹 채팅 정보',
			'group.groupMemberRoleLabel' => '구성원',
			'group.moreActions' => '더 보기',
			'group.noMemberWithRole' => ({required Object roleName}) => '${roleName} 없음',
			'group.perfectionGroupInfo' => '그룹 정보 완성',
			'group.touchContactAddMember' => '연락처를 탭하여 그룹 구성원으로 추가',
			'group.transferAndLeave' => '양도 후 나가기',
			'group.sureToTransferAndLeave' => '양도 후 이 그룹에서 나가며 소유자 권한을 잃습니다. 계속할까요?',
			'group.transferredButLeaveFailed' => '소유자는 양도되었지만 나가기에 실패했습니다. 다시 시도하세요',
			'group.noEligibleSuccessor' => '양도할 수 있는 멤버가 없습니다',
			'group.searchLoadedMembers' => '불러온 멤버만 검색',
			'groupCategory.title' => '그룹 폴더',
			'groupCategory.createCategory' => '폴더 만들기',
			'groupCategory.categoryName' => '폴더 이름',
			'groupCategory.noCategory' => '폴더가 없습니다',
			'groupCategory.deleteCategory' => '폴더 삭제',
			'groupCategory.deleteCategoryConfirm' => '이 폴더를 삭제하시겠습니까? 그룹은 삭제되지 않습니다.',
			'groupCategory.categoryDeleted' => '폴더가 삭제되었습니다',
			'groupCategory.renameCategory' => '폴더 이름 변경',
			'groupCategory.categoryRenamed' => '폴더 이름이 변경되었습니다',
			'groupCategory.renameFailed' => '이름 변경 실패, 다시 시도해주세요',
			'groupCategory.deleteFailed' => '삭제 실패, 다시 시도해주세요',
			'groupCategory.categoryDetailTip' => '이 폴더의 그룹은 그룹 목록에서 "폴더로 이동"으로 관리할 수 있습니다',
			'groupDiscovery.title' => '그룹 탐색',
			'groupDiscovery.searchHint' => '공개 그룹 검색',
			'groupDiscovery.allCategories' => '전체',
			'groupDiscovery.sortPopular' => '인기순',
			'groupDiscovery.sortNewest' => '최신순',
			'groupDiscovery.emptyTitle' => '공개 그룹이 없습니다. 나중에 다시 확인해 주세요',
			'groupDiscovery.searchEmpty' => '일치하는 공개 그룹이 없습니다',
			'groupList.attrAll' => '전체',
			'groupList.attrOwner' => '내가 만듦',
			'groupList.attrManager' => '내가 관리',
			'groupList.attrJoin' => '내가 참여',
			'groupList.refresh' => '새로고침',
			'groupSchedule.title' => '그룹 일정',
			'groupSchedule.createSchedule' => '일정 만들기',
			'groupSchedule.scheduleTitle' => '일정 제목',
			'groupSchedule.selectDate' => '날짜 선택',
			'groupSchedule.selectTime' => '시간 선택',
			'groupSchedule.location' => '장소',
			'groupSchedule.noSchedule' => '일정이 없습니다',
			'groupSchedule.startTime' => '시작 시간',
			'groupSchedule.endTime' => '종료 시간',
			'groupSchedule.participants' => '참여 인원',
			'groupSchedule.statusCancelled' => '취소됨',
			'groupSchedule.statusInProgress' => '진행 중',
			'groupSchedule.statusNotStarted' => '시작 전',
			'groupSchedule.statusEnded' => '종료됨',
			'groupSchedule.cancelSuccess' => '일정이 취소되었습니다',
			'groupSchedule.cancelFailed' => '취소 실패, 나중에 다시 시도해주세요',
			'groupSchedule.confirmAttend' => '참석 확인',
			'groupSchedule.declineAttend' => '불참',
			'groupSchedule.cancelSchedule' => '일정 취소',
			'groupSchedule.scheduleIdMissing' => '일정 ID가 없어 상세정보를 볼 수 없습니다',
			'groupSchedule.untitledSchedule' => '제목 없는 일정',
			'groupSchedule.cardViewAndAttend' => '상세 보기 및 참석 확인',
			'groupSchedule.allParticipants' => ({required Object count}) => '전체 참여자(${count})',
			'groupSchedule.attendSummary' => ({required Object attending, required Object total}) => '${attending}/${total}명 참가',
			'groupSchedule.cardViewDetail' => '상세 보기',
			'groupSchedule.collapseParticipants' => '접기',
			'groupSchedule.duration' => ({required Object minutes}) => '약 ${minutes}분',
			'groupSchedule.hintToday' => '오늘',
			'groupSchedule.hintTomorrow' => '내일',
			'groupSchedule.organizer' => '주최자',
			'groupSchedule.participantAttending' => '참가함',
			'groupSchedule.participantDeclined' => '거절함',
			'groupSchedule.participantPending' => '응답 대기',
			'groupSchedule.remindBefore' => ({required Object minutes}) => '시작 ${minutes}분 전 알림',
			'groupSchedule.sectionLater' => '이후',
			'groupSchedule.sectionThisWeek' => '이번 주',
			'groupSchedule.sectionToday' => '오늘',
			'groupSchedule.startsHint' => ({required Object hint, required Object time}) => '${hint} ${time} 시작',
			'groupTag.title' => '그룹 태그',
			'groupTag.addTag' => '태그 추가',
			'groupTag.tagName' => '태그 이름',
			'groupTag.noTag' => '태그가 없습니다',
			'groupTag.removeTitle' => '태그 제거',
			'groupTag.removeConfirm' => '이 태그를 제거하시겠습니까?',
			'groupTask.title' => '할 일',
			'groupTask.createTask' => '할 일 만들기',
			'groupTask.editTask' => '할 일 편집',
			'groupTask.taskTitle' => '할 일 제목',
			'groupTask.taskDescription' => '할 일 설명',
			'groupTask.deadline' => '마감 시간',
			'groupTask.noDeadline' => '마감 시간 없음',
			'groupTask.noTask' => '할 일가 없습니다',
			'groupTask.all' => '전체',
			'groupTask.pending' => '미완료',
			'groupTask.completed' => '완료',
			'groupTask.taskSubmitted' => '할 일가 제출되었습니다',
			'groupTask.submitTask' => '할 일 제출',
			'groupTask.overdue' => '마감',
			'groupTask.daysLeft' => ({required Object days}) => '${days}일 후 마감',
			'groupTask.hoursLeft' => ({required Object hours}) => '${hours}시간 후 마감',
			'groupTask.dueSoon' => '마감 임박',
			'groupTask.submitFailed' => '제출 실패, 나중에 다시 시도해주세요',
			'groupTask.pendingReview' => '검토 대기',
			'groupTask.taskIdMissing' => '할 일 ID가 없어 상세정보를 볼 수 없습니다',
			'groupTask.taskIdMissingSubmit' => '할 일 ID가 없어 제출할 수 없습니다',
			'groupTask.publishedAt' => ({required Object time}) => '${time} 게시',
			'groupTask.completedAt' => ({required Object time}) => '${time} 완료',
			'groupVote.title' => '그룹 투표',
			'groupVote.createVote' => '투표 만들기',
			'groupVote.voteTitle' => '투표 제목',
			'groupVote.noVote' => '투표가 없습니다',
			'groupVote.voteEnded' => '투표가 종료되었습니다',
			'groupVote.totalVotes' => ({required Object count}) => '총 ${count}표',
			'groupVote.voteSuccess' => '투표 완료',
			'groupVote.cancelVoteSuccess' => '투표를 취소했습니다',
			'groupVote.eachOptionPerLine' => '한 줄에 하나씩 입력',
			'groupVote.statusInProgress' => '진행 중',
			'groupVote.updateVote' => '투표 수정',
			'groupVote.cancelMyVote' => '내 투표 취소',
			'groupVote.voteIdMissing' => '투표 ID가 없어 상세정보를 볼 수 없습니다',
			'groupVote.participantCount' => ({required Object count}) => '참여 인원: ${count}',
			'groupVote.singleChoice' => '단일 선택',
			'groupVote.multipleChoice' => '복수 선택',
			'groupVote.endVote' => '투표 종료',
			'groupVote.alreadyVoted' => '투표 완료',
			'groupVote.selectedCount' => ({required Object count}) => '${count}개 선택됨',
			'groupVote.voteCount' => ({required Object count}) => '${count}표',
			'main.totalAssets' => '총 자산',
			'main.album' => '사진',
			'main.appSize' => '앱 크기',
			'main.arSa' => '아랍어 (사우디아라비아)',
			'main.audio' => '오디오',
			'main.barcodeFound' => '바코드를 찾았습니다!',
			'main.botQianFan' => '천판 로봇',
			'main.liveRoomWhipLabel' => 'WHIP 스트리밍 주소',
			'main.liveRoomWhepLabel' => 'WHEP 수신 주소',
			'main.cache' => '캐시',
			'main.camera' => '촬영',
			'main.changeParam' => ({required Object param}) => '${param} 수정',
			'main.chooseFromAlbum' => '앨범에서 선택',
			'main.clean' => '정리',
			'main.codeSentToParam' => ({required Object param}) => '인증 코드가 ${param}으로 전송되었습니다',
			'main.collected' => '수집됨',
			'main.completed' => '완료됨',
			'main.copied' => '복사됨',
			'main.darkModel' => '다크 모드',
			'main.deDd' => '독일어 (독일)',
			'main.disable' => '비활성화',
			'main.enUs' => '미국 영어',
			'main.enable' => '활성화',
			'main.expired' => '만료됨',
			'main.e2eeCollectRotating' => '키 교체 진행 중입니다. 잠시 후 다시 시도해 주세요',
			'main.e2eeCollectUnsupported' => '서버가 종단간 암호화 즐겨찾기를 아직 지원하지 않습니다. 서버를 업그레이드해 주세요',
			'main.favorites' => '즐겨찾기',
			'main.female' => '여성',
			'main.followSystem' => '시스템 따르기',
			'main.frFr' => '프랑스어 (프랑스)',
			'main.from' => '에서',
			'main.good' => '좋음',
			'main.hangup' => '전화 끊기',
			'main.iAm' => '나는',
			'main.itIt' => '이탈리아어 (이탈리아)',
			'main.jaJp' => '일본어 (일본)',
			'main.keepSecret' => '비공개',
			'main.lastActiveTime' => '최근 활성 시간',
			'main.lastSeenHide' => '온라인 상태 숨기기',
			'main.lastSeenNever' => '온라인 한 적 없음',
			'main.lastSeenWeeksAgo' => ({required Object param}) => '${param}주 전',
			'main.lastSeenExactTime' => ({required Object param}) => '마지막 온라인 ${param}',
			'main.licenseAgreement' => '《소프트웨어 라이선스 및 서비스 약관》',
			'main.loudspeaker' => '스피커',
			'main.makeYourselfInvisible' => '자신을 보이지 않게',
			'main.makeYourselfVisible' => '자신을 보이게',
			'main.male' => '남성',
			'main.manage' => '관리',
			'main.markStar' => '즐겨찾기',
			'main.multiSelect' => '다중 선택',
			'main.myFavorites' => '내 즐겨찾기',
			'main.myLive' => '내 라이브',
			'main.name' => '이름',
			'main.numUnit' => ({required Object param}) => '${param}개',
			'main.openInBrowser' => '브라우저에서 열기',
			'main.or' => '또는',
			'main.otherParty' => '상대방',
			'main.packageSize' => '패키지 크기',
			'main.peerHasHungUp' => '상대방이 전화를 끊었습니다',
			'main.play' => '재생',
			'main.pleaseInputParam' => ({required Object param}) => '${param}을(를) 입력해 주세요',
			'main.pleaseSelect' => '선택해 주세요',
			'main.quote' => '인용',
			'main.recentlyUsed' => '최근 사용',
			'main.releaseEnd' => '놓으면 종료',
			'main.memberDetail' => '구성원 상세',
			'main.replied' => '답장됨',
			'main.ringing' => '벨 울림...',
			'main.ruRu' => '러시아어',
			'main.selectedCount' => ({required Object count}) => '선택됨 (${count})',
			'main.selected' => '선택됨',
			'main.sent' => '전송됨',
			'main.sentByMe' => '내가 보낸',
			'main.setParam' => ({required Object param}) => '${param} 설정',
			'main.setting' => '설정',
			'main.siginQ' => '이미 계정이 있으신가요?',
			'main.source' => '출처',
			'main.speakingTooShort' => '말하기 시간이 너무 짧습니다',
			'main.speed' => '속도',
			'main.stillNeeded' => '필요',
			'main.storageSpace' => '저장 공간',
			'main.text' => '텍스트',
			'main.thisWeek' => '이번 주',
			'main.titleMine' => '내 정보',
			'main.tooBad' => '너무 나쁨',
			'main.tryAgainQ' => '다시 시도하시겠습니까?',
			'main.type' => '유형',
			'main.unanswered' => '응답 없음',
			'main.unnamed' => '이름 없음',
			'main.usedSpace' => '사용된 공간',
			'main.you' => '당신',
			'main.zhCn' => '중국어 간체',
			'main.zhHant' => '중국어 번체',
			'main.bound' => '연결됨',
			'main.correct' => '올바름',
			'main.pendingInput' => '입력 대기 중',
			'main.lengthCheck' => '길이 검사',
			'main.bugReport' => '오류 보고',
			'main.deleting' => '삭제 중...',
			'main.publish' => '게시',
			'main.privacyPolicy' => '개인정보 처리방침',
			'main.termsOfService' => '서비스 이용약관',
			'main.saving' => _root.common.loading,
			'main.systemDefault' => '시스템 기본값',
			'main.gradientBlue' => '그라데이션 블루',
			'main.gradientPurple' => '그라데이션 퍼플',
			'main.copiedToClipboard' => '클립보드에 복사됨',
			'main.destroyTime' => '삭제 시간',
			'main.previewEffect' => '미리보기 효과',
			'main.thisIsTitleText' => '이것은 제목 텍스트입니다',
			'main.thisIsAuxiliaryText' => '이것은 보조 텍스트입니다',
			'main.toBeCompleted' => '미완성',
			'main.availableCount' => '선택 가능',
			'main.mostUsed' => '가장 많이 사용',
			'main.school' => '학교',
			'main.hobbiesAndInterests' => '취미 및 관심사',
			'main.interests' => '관심사',
			'main.selectFromAlbum' => '앨범에서 선택',
			'main.volumeUp' => '볼륨 높이기',
			'main.volumeDown' => '볼륨 낮추기',
			'main.fastRewind' => ({required Object seconds}) => '${seconds}초 되감기',
			'main.pleaseTryAgain' => '다시 시도해 주세요',
			'main.secret' => '비공개',
			'main.takePhoto' => '사진 촬영',
			'main.deletingInProgressPleaseWait' => '삭제 중입니다. 잠시 기다려 주세요...',
			'main.collecting' => '수집 중...',
			'main.user' => '사용자',
			'main.recommended' => '추천',
			'main.larger' => '더 크게',
			'main.fillIn' => '입력',
			'main.msgProtectedByComplianceKey' => '메시지는 규정 준수 키로 보호됩니다',
			'main.inviterLabel' => ({required Object uid}) => '초대자: ${uid}',
			'main.inviteeLabel' => ({required Object uid}) => '초대받은 사람: ${uid}',
			'main.mySentTab' => '보낸 초대',
			'main.reject' => '거절',
			'main.myOrders' => '내 주문',
			'main.purchaseUnlockHint' => '구매 시 채널의 과거 메시지와 향후 업데이트를 볼 수 있습니다.',
			'main.payingDots' => '결제 중...',
			'main.purchaseAndUnlock' => '구매하고 잠금 해제',
			'main.orderDetail' => '주문 상세',
			'main.orderAmountLabel' => ({required Object currency, required Object amount}) => '금액: ${currency} ${amount}',
			'main.channelPriceLabel' => ({required Object currency, required Object amount}) => '가격: ${currency} ${amount}',
			'main.e2eeKeyRecoveryTitle' => '종단간 암호화 키 관리',
			'main.e2eeRecoveryMethods' => '키 복구 방법',
			'main.e2eeDangerousOps' => '위험 작업',
			'main.e2eeKeyIdLabel' => '키 ID',
			'main.e2eeWarnIrreversible' => '• 이 작업은 되돌릴 수 없습니다',
			'main.e2eeWarnNeedRestoreOrNew' => '• 백업에서 복구하거나 새 키를 생성해야 합니다',
			'main.gotIt' => '확인',
			'main.webQRLoggingIn' => '로그인 중...',
			'main.webQRExpired' => 'QR 코드가 만료되었습니다',
			'main.webQRRefresh' => 'QR 코드 새로고침',
			'main.webSwitchToQR' => 'QR 코드로 로그인',
			'main.e2eeErrDefault' => '종단간 암호화 실패, 메시지가 전송되지 않았습니다',
			'main.e2eeErrPeerDeviceNotReady' => '일부 멤버의 기기에서 보안 설정이 완료되지 않아 메시지가 전송되지 않았습니다. 잠시 후 다시 시도해 주세요',
			'main.liveRoomTitleLabel' => '라이브 룸 제목',
			'main.liveRoomTitleHint' => '라이브 룸 제목을 입력하세요',
			'main.lightModel' => '라이트 모드',
			'main.complianceKeyInfoAlgorithm' => '알고리즘',
			'main.complianceKeyInfoChangedWarning' => '⚠️ 서버가 내려준 컴플라이언스 공개 키가 로컬 고정값과 일치하지 않습니다! 관리자가 의도한 교체가 아니라면 즉시 관리자에게 연락하고 암호화 메시지 전송을 중단하세요.',
			'main.complianceKeyInfoFetchedAt' => '가져온 시간',
			'main.complianceKeyInfoFingerprint' => '공개 키 지문',
			'main.complianceKeyInfoHint' => '컴플라이언스 감사 키는 compliance_e2ee 모드의 이중 암호화에 사용됩니다. 위 지문이 관리자가 공표한 지문과 일치하지 않으면 서버가 변조되었을 수 있습니다.',
			'main.complianceKeyInfoKeyId' => '키 ID',
			'main.complianceKeyInfoLocalPin' => '로컬 고정(TOFU)',
			'main.complianceKeyInfoPinnedAt' => '고정 시간',
			'main.complianceKeyInfoPinnedNone' => '아직 고정되지 않음(다음 가져오기 시 자동 고정)',
			'main.complianceKeyInfoRefreshFailed' => '가져오기 실패. 네트워크 확인 후 다시 시도해 주세요',
			'main.complianceKeyInfoServerKey' => '서버가 내려준 공개 키',
			'main.complianceKeyInfoTitle' => '컴플라이언스 감사 키',
			'main.e2eeErrComplianceChanged' => '컴플라이언스 감사 키가 변경되어 메시지를 보내지 않았습니다. 교체를 확인한 후 다시 시도해 주세요',
			'main.e2eeErrComplianceUnavailable' => '컴플라이언스 키를 일시적으로 사용할 수 없어 메시지를 보내지 않았습니다. 잠시 후 다시 시도해 주세요',
			'main.e2eeErrComplianceExpired' => '컴플라이언스 키가 만료되었습니다. 관리자에게 문의해 주세요',
			'main.complianceKeyRotationConfirmed' => '컴플라이언스 키 교체가 확인되었습니다. 메시지를 다시 보낼 수 있습니다',
			'main.complianceKeyRotationNoPending' => '확인 대기 중인 키 변경이 없습니다',
			'main.e2eeErrDeviceNotReady' => '현재 기기의 보안 초기화가 완료되지 않았습니다. 로그아웃 후 다시 로그인하고 시도해 주세요',
			'main.e2eeErrProtocolMismatch' => '암호화 프로토콜 설정에 이상이 있습니다. 앱을 업데이트한 후 다시 시도해 주세요',
			'main.e2eeErrPeerSuiteUnsupported' => '상대방 기기가 필요한 암호화 스위트를 지원하지 않아 메시지가 전송되지 않았습니다. 상대방에게 앱 업데이트를 요청한 후 다시 시도해 주세요',
			'main.e2eeErrSessionExportFailed' => '그룹 세션 키 생성에 실패했습니다. 잠시 후 다시 시도해 주세요',
			'main.safetyNumberCopied' => '복사되었습니다',
			'main.safetyNumberCopy' => '복사',
			'main.safetyNumberHint' => '대면 또는 전화로 상대방과 보안 번호를 비교해 주세요. 일치하면 두 사람의 통신에 중간자가 없는 것이고, 일치하지 않으면 즉시 대화를 중단하고 다른 경로로 상대방의 신원을 확인하세요. 검증 상태는 이 기기에만 저장됩니다.',
			'main.safetyNumberMarkVerified' => '검증됨으로 표시',
			'main.safetyNumberMarkedVerified' => '검증됨으로 표시했습니다',
			'main.safetyNumberNoDevices' => '상대방이 아직 종단간 암호화를 사용하지 않습니다',
			'main.safetyNumberPeerDevice' => '상대방 기기',
			'main.safetyNumberReportRejected' => '서버가 이 검증 이벤트를 거부했습니다(서명/시효 불일치). 표시하지 않았습니다',
			'main.safetyNumberReportUnavailable' => '기기 정보를 가져올 수 없어 보고하지 않았습니다',
			'main.safetyNumberVerified' => '✓ 확인됨',
			'main.safetyNumberNotVerified' => '확인 안 됨',
			'main.safetyNumberDeviceCount' => ({required Object count}) => '기기 ${count}대',
			'main.safetyNumberReporting' => '검증 결과 보고 중...',
			'main.safetyNumberTitle' => '보안 번호 검증',
			'main.safetyNumberVerifyFailed' => '보안 번호를 가져오지 못했습니다. 잠시 후 다시 시도해 주세요',
			'main.complianceKeyNotConfigured' => '이 배포에는 컴플라이언스 감사 키가 구성되어 있지 않습니다',
			'main.mineContent' => '내 콘텐츠',
			'main.mineCommonEntries' => '빠른 접근',
			'main.mineManagementSupport' => '관리 및 지원',
			'main.mineSettingsSupport' => '설정 및 지원',
			'main.mineStorageUsage' => '사용량 관리',
			'mention.mentionAll' => '전체',
			'mention.mentionAllHint' => '모든 그룹 구성원에게 알림',
			'mention.noMatchedMember' => '일치하는 멤버가 없습니다',
			'mention.title' => '@멘션',
			'mention.noMention' => '멘션이 없습니다',
			'mention.allRead' => '모두 읽음',
			'mention.mentionAllDenied' => '관리자만 @모두를 사용할 수 있습니다',
			'mention.navInfoMissing' => '메시지 위치 정보가 없어 이동할 수 없습니다',
			'mention.pickButtonTooltip' => '멤버 @멘션',
			'momentFriendPicker.confirm' => '확인',
			'momentFriendPicker.confirmWithCount' => ({required Object count}) => '확인(${count})',
			'momentFriendPicker.selectedCount' => ({required Object count}) => '${count}명 선택',
			'momentFriendPicker.emptyFriends' => '친구가 없습니다',
			'momentFriendPicker.tagLoadFailed' => '태그를 불러오지 못했습니다',
			'momentFriendPicker.searchHint' => '친구 검색',
			'momentNotify.title' => '활동',
			'momentNotify.emptyTitle' => '새 알림이 없습니다',
			'momentNotify.emptyHint' => '친구가 내 모멘트에 좋아요나 댓글을 남기면 여기에 표시됩니다',
			'momentNotify.actionLike' => '님이 회원님의 모멘트를 좋아합니다',
			'momentNotify.actionComment' => '님이 댓글을 남겼습니다',
			'momentNotify.markAllRead' => '모두 읽음',
			'momentNotify.clearAll' => '전체 삭제',
			'momentNotify.clearConfirmTitle' => '모든 알림을 삭제하시겠습니까?',
			'momentNotify.clearConfirmMessage' => '삭제 후에는 복구할 수 없습니다',
			'momentNotify.confirm' => '확인',
			'momentNotify.cancel' => '취소',
			'momentNotify.delete' => '삭제',
			'momentNotify.loadFailed' => '불러오기 실패, 나중에 다시 시도해주세요',
			'organization.common.moreActions' => '더보기',
			'organization.common.rename' => '이름 바꾸기',
			'organization.common.close' => '닫기',
			'organization.common.reload' => '새로고침',
			'organization.common.createFailed' => '생성 실패',
			'organization.common.addFailed' => '추가 실패',
			'organization.common.confirmArchive' => '보관 확인',
			'organization.common.forbidden403' => '이 작업을 수행할 권한이 없습니다(403)',
			'organization.common.noMembers' => '멤버가 없습니다',
			'organization.common.targetUidHint' => '상대 사용자 UID(숫자)',
			'organization.common.uidMustBePositive' => '사용자 UID는 양의 정수여야 합니다',
			'organization.common.loading' => '불러오는 중…',
			'organization.common.loadMore' => '더 불러오기',
			'organization.common.orgStatusPending' => '심사 중',
			'organization.common.orgStatusRejected' => '심사 미통과',
			'organization.home.createOrg' => '기업 만들기',
			'organization.home.orgNameLabel' => '기업 이름(1-200자)',
			'organization.home.createFailedWith' => ({required Object msg, required Object code}) => '생성 실패: ${msg} (${code})',
			'organization.home.createSubmittedPendingReview' => '제출되었습니다. 운영 심사 대기 중이며, 심사가 통과되면 기업을 정상적으로 사용할 수 있습니다',
			'organization.home.tabOrg' => '기업',
			'organization.home.myInvitations' => '내 초대',
			'organization.home.emptyHint' => '아직 가입한 기업이 없습니다\n아래로 당겨 새로고침하거나 오른쪽 위에서 만들어 보세요',
			'organization.detail.leaveOrg' => '기업 나가기',
			'organization.detail.leaveOrgBody' => '나가면 기업의 연락처, 그룹, 채널 및 파일에 접근할 수 없습니다. 기업 파일은 유지됩니다. 다시 가입하려면 초대가 필요합니다.',
			'organization.detail.leaveFailed' => '나가기 실패',
			'organization.detail.leaveOwnerHint' => '나가기 전에 기업 소유권을 이전하세요',
			'organization.detail.leaveCleanupFailed' => '기업에서 나갔지만 기기 설정을 삭제하지 못했습니다. 다시 시작하고 선택한 공간을 확인하세요',
			'organization.detail.title' => '기업 상세',
			'organization.detail.notFound' => '기업을 찾을 수 없습니다',
			'organization.detail.archiveOrg' => '기업 보관',
			'organization.detail.archiveConfirmBody' => '보관하면 기업은 읽기 전용이 되며 모든 쓰기 작업은 fail-closed로 차단됩니다. 복원(restore)으로만 잠금 해제됩니다. 멤버와 데이터는 삭제되지 않습니다.',
			'organization.detail.restoreOrg' => '기업 복원',
			'organization.detail.restoreConfirmBody' => '복원하면 기업은 active 상태로 돌아가고 쓰기가 다시 열립니다.',
			'organization.detail.confirmRestore' => '복원 확인',
			'organization.detail.restoreFailed' => '복원 실패',
			'organization.detail.archiveFailed' => '보관 실패',
			'organization.detail.renameOrgTitle' => '기업 이름 변경',
			'organization.detail.renameOrgLabel' => '기업 이름(1-200자)',
			'organization.detail.renameAction' => '이름 변경',
			'organization.detail.renameFailed' => '이름 변경 실패',
			'organization.detail.deletionPreflight' => '계정 삭제 사전 점검',
			'organization.detail.deletionPreflightDesc' => '이 계정의 삭제를 막고 있는 의존 도메인을 확인합니다',
			'organization.detail.observedAt' => ({required Object ts}) => '관찰 시각: ${ts}',
			'organization.detail.factDomains' => ({required Object domains}) => '대상 의존 도메인: ${domains}',
			'organization.detail.noBlockers' => '차단 항목 없음',
			'organization.detail.blockers' => '차단 항목:',
			'organization.detail.factUnavailable' => '의존 도메인 사실을 사용할 수 없어 삭제 사전 점검이 거부되었습니다(fail-closed)',
			'organization.detail.preflightFailed' => ({required Object msg, required Object code}) => '사전 점검 실패: ${msg} (${code})',
			'organization.detail.myRoleAndStatus' => ({required Object role, required Object status}) => '내 역할: ${role} · 상태: ${status}',
			'organization.detail.archivedBadge' => '기업이 보관됨(읽기 전용)',
			'organization.detail.archivedHint' => '보관 중에는 모든 쓰기 작업이 거부되며 복원만 가능합니다',
			'organization.detail.defaultWsSet' => ({required Object id}) => '기본 Workspace: ${id}',
			'organization.detail.defaultWsUnset' => '기본 Workspace: 미설정',
			'organization.detail.defaultWsNote' => '사실을 가리킬 뿐 어떠한 workspace 멤버십도 나타내지 않습니다',
			'organization.detail.memberList' => '멤버 목록',
			'organization.detail.memberListRestricted' => '멤버 목록(owner/admin만 볼 수 있음)',
			'organization.detail.invitationManage' => '초대 관리',
			'organization.detail.invitationManageRestricted' => '초대 관리(owner/admin만 가능)',
			'organization.detail.deptEntry' => '부서 목록',
			'organization.detail.deptEntryRestricted' => '부서 목록(관리 작업은 권한자만)',
			'organization.detail.more' => '더보기',
			'organization.detail.archiveEntrySubtitle' => '읽기 전용으로 전환, 언제든 복원 가능',
			'organization.detail.restoreEntrySubtitle' => 'active 상태로 복귀',
			'organization.members.title' => '멤버',
			'organization.members.loadMoreFailed' => ({required Object err}) => '추가 불러오기 실패: ${err}',
			'organization.members.changeRole' => '역할 변경',
			'organization.members.changeRoleBody' => ({required Object name, required Object from, required Object to}) => '‘${name}’의 역할을 ${from}에서 ${to}(으)로 변경합니다.',
			'organization.members.confirmChange' => '변경 확인',
			'organization.members.changeRoleFailed' => '역할 변경 실패',
			'organization.members.removeMember' => '멤버 제거',
			'organization.members.removeMemberBody' => ({required Object name}) => '‘${name}’을(를) 이 기업에서 제거합니다. 계정 자체는 삭제되지 않습니다.',
			'organization.members.confirmRemove' => '제거 확인',
			'organization.members.removeFailed' => '제거 실패',
			'organization.members.transferOwner' => '소유자 이전',
			'organization.members.transferOwnerBody' => ({required Object name}) => '기업에는 owner가 정확히 한 명 있습니다(C04): ‘${name}’을(를) 소유자로 지정합니다.\n당신은 일반 관리자/멤버로 강등됩니다. 이 작업은 기업 통제권에 직접 영향을 줍니다.',
			'organization.members.confirmTransfer' => '이전 확인',
			'organization.members.transferFailed' => '이전 실패',
			'organization.members.demoteToMember' => '멤버로 강등',
			'organization.members.promoteToAdmin' => '관리자로 승격',
			'organization.members.transferOwnerTo' => ({required Object name}) => '‘${name}’에게 소유자 이전',
			'organization.members.ownerCannotChangeHere' => 'Owner는 여기서 변경할 수 없습니다. ‘소유자 이전’을 사용하세요',
			'organization.members.viewDetail' => '프로필 보기',
			'organization.members.suspendMember' => '멤버 일시 중지',
			'organization.members.suspendBody' => ({required Object name}) => '${name}의 이 기업 접근 권한을 일시 중지합니다(즉시 적용, 개인 계정 및 다른 기업에는 영향 없음). 언제든 복원할 수 있습니다.',
			'organization.members.confirmSuspend' => '일시 중지 확인',
			'organization.members.suspendFailed' => '일시 중지 실패',
			'organization.members.restoreMember' => '멤버 복원',
			'organization.members.restoreBody' => ({required Object name}) => '${name}의 이 기업 접근 권한을 복원합니다.',
			'organization.members.confirmRestoreMember' => '복원 확인',
			'organization.members.restoreFailed' => '복원 실패',
			'organization.members.offboardMember' => '퇴장(최종)',
			'organization.members.offboardBody' => ({required Object name}) => '${name}이(가) 이 기업에서 퇴장합니다: removed는 최종 상태이며 되돌릴 수 없습니다. 재가입에는 새로운 초대가 필요합니다.',
			'organization.members.confirmOffboard' => '퇴장 확인',
			'organization.members.offboardFailed' => '퇴장 실패',
			'organization.members.empty' => '멤버가 없습니다',
			'organization.invitations.inviteMember' => '멤버 초대',
			'organization.invitations.invitationCreated' => '초대가 생성되었습니다',
			'organization.invitations.tokenOnceNotice' => '수령 토큰(token)은 이번 한 번만 표시됩니다. 지금 바로 복사해 상대에게 전달하세요:',
			'organization.invitations.tokenCopied' => '토큰이 복사되었습니다',
			'organization.invitations.copyToken' => '토큰 복사',
			'organization.invitations.inviteFailed' => ({required Object msg, required Object code}) => '초대 실패: ${msg} (${code})',
			'organization.invitations.acceptTitle' => '초대 수락',
			'organization.invitations.acceptBody' => ({required Object orgId}) => '수락하면 기업 ${orgId}에 가입합니다.\n초대는 일회성이며 멤버십은 서버 기준을 따릅니다.',
			'organization.invitations.confirmAccept' => '수락',
			'organization.invitations.acceptFailed' => '수락 실패',
			'organization.invitations.rejectTitle' => '초대 거절',
			'organization.invitations.rejectBody' => '거절하면 초대는 종결 상태가 되어 다시 수락할 수 없습니다.',
			'organization.invitations.confirmReject' => '거절 확인',
			'organization.invitations.rejectFailed' => '거절 실패',
			'organization.invitations.revokeTitle' => '초대 철회',
			'organization.invitations.revokeBody' => '철회하면 초대는 종결 상태가 되어 대상 사용자가 토큰으로 수락할 수 없게 됩니다.',
			'organization.invitations.confirmRevoke' => '철회 확인',
			'organization.invitations.revokeFailed' => '철회 실패',
			'organization.invitations.myInvitations' => '내 초대',
			'organization.invitations.manageInvitations' => '초대 관리',
			'organization.invitations.createInvitation' => '초대 만들기',
			'organization.invitations.empty' => '초대가 없습니다',
			'organization.invitations.emptyRecord' => '초대 기록이 없습니다',
			_ => null,
		} ?? switch (path) {
			'organization.invitations.orgLine' => ({required Object orgId}) => '기업 ${orgId}',
			'organization.invitations.invitationLine' => ({required Object invitationId}) => '초대 ${invitationId}',
			'organization.invitations.targetLine' => ({required Object targetUserId, required Object subtitle}) => '대상 ${targetUserId} · ${subtitle}',
			'organization.invitations.acceptNotice' => '초대를 탭하면 바로 수락할 수 있습니다(토큰 불필요).\n수락 후 멤버십은 서버 기준을 따릅니다.',
			'organization.invitations.revokeAction' => '철회',
			'organization.invitations.acceptAction' => '초대 수락',
			'organization.invitations.rejectAction' => '거절',
			'organization.departments.title' => '부서 관리',
			'organization.departments.statusLine' => ({required Object status}) => '상태: ${status}',
			'organization.departments.memberUidLine' => ({required Object userId}) => '멤버 ${userId}',
			'organization.departments.viewForbiddenDetail' => '이 부서를 볼 권한이 없습니다(이 기업의 재직 멤버만 가능)',
			'organization.departments.viewForbidden' => '볼 권한이 없습니다(이 기업의 재직 멤버만 가능)',
			'organization.departments.loadFailedWith' => ({required Object msg, required Object code}) => '부서 불러오기 실패: ${msg} (${code})',
			'organization.departments.loadFailed' => ({required Object err}) => '부서 불러오기 실패: ${err}',
			'organization.departments.createSubHere' => '이 아래에 하위 부서 만들기',
			'organization.departments.movePickParent' => '이동(새 상위 부서 선택)',
			'organization.departments.addMemberByUid' => '멤버 추가(UID로)',
			'organization.departments.archiveDept' => '부서 보관',
			'organization.departments.createRootDept' => '루트 부서 만들기',
			'organization.departments.deptNameLabel' => '부서 이름',
			'organization.departments.createUnder' => ({required Object parent}) => '‘${parent}’ 아래에 만들기',
			'organization.departments.renameDept' => '부서 이름 바꾸기',
			'organization.departments.newNameLabel' => '새 이름',
			'organization.departments.renameFailed' => '이름 바꾸기 실패',
			'organization.departments.moveDept' => '부서 이동',
			'organization.departments.rootLevel' => '기업 최상위',
			'organization.departments.moveFailed' => '이동 실패',
			'organization.departments.addDeptMember' => '부서 멤버 추가',
			'organization.departments.archiveConfirmBody' => ({required Object name}) => '‘${name}’을(를) 보관하면 이 부서는 읽기 전용이 됩니다(멤버십은 유지).',
			'organization.departments.archiveFailed' => '보관 실패',
			'organization.departments.emptyWithHint' => '부서가 없습니다. 오른쪽 위에서 만들어 보세요',
			'organization.departments.empty' => '부서가 없습니다',
			'organization.departments.emptySubtitle' => '겸직 모델: 한 멤버가 여러 부서에 속할 수 있으며, 부서 멤버는 먼저 이 기업의 멤버여야 합니다.',
			'organization.departments.casConflictHint' => '부서가 동시에 수정되어 최신 부서 트리로 새로고침되었습니다. 다시 시도해 주세요.',
			'organization.departments.expandNode' => ({required Object name}) => '"${name}" 펼치기',
			'organization.departments.collapseNode' => ({required Object name}) => '"${name}" 접기',
			'organization.departments.removeMemberUid' => ({required Object userId}) => '멤버 ${userId} 제거',
			'organization.departments.removeMemberConfirm' => ({required Object userId, required Object name}) => '멤버 ${userId}를 "${name}"에서 제외합니다. 기업 멤버 자격과 다른 부서에서의 신분은 영향을 받지 않습니다(겸직 모델).',
			'organization.departments.removeMemberFailed' => '부서 멤버 제거 실패',
			'organization.departments.confirmRemoveMember' => '제거 확인',
			'organization.departments.setDeptAdmin' => ({required Object userId}) => '${userId}을(를) 부서 관리자로 설정',
			'organization.departments.unsetDeptAdmin' => ({required Object userId}) => '${userId}의 부서 관리자 해제',
			'organization.departments.setAdminFailed' => '부서 관리자 설정 실패',
			'organization.departments.memberGovernActions' => '멤버 거버넌스 작업',
			'organization.picker.title' => '기업 전환',
			'organization.picker.switchEnterprise' => '기업 전환',
			'organization.picker.switchFailed' => '전환 실패',
			'organization.picker.switchFailedRecovered' => '전환 실패, 이전 선택이 복원되었습니다',
			'organization.picker.noneSelected' => '선택된 기업 없음',
			'organization.picker.emptyHint' => '아직 가입한 기업이 없습니다.\n아래 "기업 가입"을 눌러 초대 코드를 입력하세요',
			'organization.picker.joinEnterprise' => '기업 가입',
			'organization.picker.joinOrgIdLabel' => '기업 ID',
			'organization.picker.joinOrgIdHint' => '기업 관리자에게 받으세요(숫자 ID)',
			'organization.picker.joinOrgIdInvalid' => '유효한 기업 ID를 입력하세요(숫자)',
			'organization.picker.joinCodeLabel' => '기업 초대 코드',
			'organization.picker.joinSubmit' => '가입',
			'organization.picker.joinInvalidCode' => '기업 초대 코드가 유효하지 않거나 취소되었습니다',
			'organization.picker.joinExpiredCode' => '기업 초대 코드가 만료되었습니다',
			'organization.picker.joinFailed' => ({required Object msg}) => '가입 실패: ${msg}',
			'organization.picker.joinScanQr' => 'QR코드로 참여',
			'organization.picker.joinCodeOnlyHint' => '8자리 기업 초대 코드 입력',
			'organization.picker.joinConfirmTitle' => '참여 확인',
			'organization.picker.joinConfirmWith' => ({required Object name}) => '"${name}"에 참여합니다',
			'organization.picker.joinConfirmWithRole' => ({required Object role, required Object name}) => '${role} 자격으로 "${name}"에 참여하시겠습니까?',
			'organization.picker.joinRoleMember' => '일반 멤버',
			'organization.picker.joinRoleAdmin' => '관리자',
			'organization.picker.joinConfirmSubmit' => '참여 확인',
			'organization.picker.joinBack' => '뒤로',
			'organization.picker.joinQrHint' => '기업 초대 QR코드를 비춰주세요',
			'organization.picker.joinQrInvalid' => '유효한 기업 초대 QR코드가 아닙니다',
			'organization.inviteColleagues.title' => '동료 초대',
			'organization.inviteColleagues.tabInvite' => '초대',
			'organization.inviteColleagues.tabPossible' => '가능한 동료',
			'organization.inviteColleagues.wechatInvite' => '위챗으로 동료 초대',
			'organization.inviteColleagues.wechatInviteHint' => '초대 코드를 위챗 친구에게 보내고 imboy에서 참여',
			'organization.inviteColleagues.faceToFace' => '대면으로 동료 초대',
			'organization.inviteColleagues.faceToFaceHint' => 'QR 코드 스캔 또는 초대 코드 입력으로 참여',
			'organization.inviteColleagues.fromWechatGroup' => '위챗 그룹에서 추가',
			'organization.inviteColleagues.fromWechatGroupHint' => '위챗 그룹에 초대 코드를 공유하여 동료 초대',
			'organization.inviteColleagues.shareText' => ({required Object orgName, required Object code, required Object inviteUrl}) => '[${orgName}]에서 imboy로 초대합니다\n초대 코드: ${code} (7일간 유효)\n링크로 참여: ${inviteUrl}\nimboy 앱에서 \'주소록 → 기업 참여\'에 코드를 입력하세요',
			'organization.inviteColleagues.shareToWechat' => '위챗에 초대 공유',
			'organization.inviteColleagues.copyInviteCode' => '초대 코드 복사',
			'organization.inviteColleagues.codeValidityHint' => '초대 코드는 7일간 유효하며, 재생성하면 기존 코드는 즉시 만료됩니다',
			'organization.inviteColleagues.possibleLoadFailed' => '가능한 동료를 불러오지 못했습니다. 다시 시도하세요',
			'organization.inviteColleagues.revokeFailed' => '철회에 실패했습니다. 잠시 후 다시 시도하세요',
			'organization.inviteColleagues.guideCodeMissing' => '유효한 초대 코드가 없습니다. 먼저 기업 관리자에게 생성을 요청하세요',
			'organization.inviteColleagues.possibleEmptyCta' => '동료 초대하러 가기',
			'organization.inviteColleagues.codeLoadFailed' => '초대 코드를 불러오지 못했습니다. 다시 시도하세요',
			'organization.inviteColleagues.codeMissingHint' => '유효한 초대 코드가 없습니다. 생성 후 공유하세요',
			'organization.inviteColleagues.generateCode' => '초대 코드 생성',
			'organization.inviteColleagues.generateForbidden' => '기업 관리자만 초대 코드를 생성할 수 있습니다',
			'organization.inviteColleagues.possibleEmpty' => '참여 대기 중인 동료가 없습니다',
			'organization.inviteColleagues.possibleEmptyHint' => '동료를 초대해 보세요',
			'organization.inviteColleagues.invitedBy' => ({required Object name}) => '${name} 초대',
			'organization.inviteColleagues.invitedAt' => ({required Object time}) => '${time}에 초대',
			'organization.inviteColleagues.revoke' => '철회',
			'organization.inviteColleagues.revokeTitle' => '초대 철회',
			'organization.inviteColleagues.revokeBody' => ({required Object name}) => '"${name}"님의 초대를 철회하시겠습니까?',
			'organization.inviteColleagues.revoked' => '초대가 철회되었습니다',
			'organization.inviteColleagues.groupStep1' => '위챗 그룹에 초대 코드 공유',
			'organization.inviteColleagues.groupStep2' => '동료가 코드를 복사하고 imboy 앱을 엽니다',
			'organization.inviteColleagues.groupStep3' => '\'주소록 → 기업 참여\'에 코드를 입력하여 참여',
			'organization.inviteColleagues.codeLabelWith' => ({required Object code}) => '초대 코드: ${code}',
			'organization.inviteQr.orgQrcode' => '기업 QR 코드',
			'organization.inviteQr.title' => '멤버 초대',
			'organization.inviteQr.entryHint' => 'QR코드 또는 초대 코드를 보여주면 상대방이 스캔/입력으로 참여합니다',
			'organization.inviteQr.scanHint' => '상대방이 imboy 스캐너로 이 코드를 스캔하면 기업에 참여합니다',
			'organization.inviteQr.codeLabel' => '기업 초대 코드',
			'organization.inviteQr.expiresWith' => ({required Object date}) => '${date}까지 유효',
			'organization.inviteQr.generate' => '초대 코드 생성',
			'organization.inviteQr.generateFirst' => '활성 초대 코드가 없습니다. 생성 후 7일간 유효하며, 상대방은 스캔 또는 입력으로 참여할 수 있습니다.',
			'organization.inviteQr.regenerate' => '재생성',
			'organization.inviteQr.regenerateTitle' => '초대 코드를 재생성할까요?',
			'organization.inviteQr.regenerateBody' => '기존 코드는 즉시 무효화되며, 공유된 QR코드와 코드를 더 이상 사용할 수 없습니다.',
			'organization.inviteQr.generateFailed' => '초대 코드 생성에 실패했습니다. 잠시 후 다시 시도해주세요',
			'organization.inviteQr.loadFailed' => '초대 코드를 불러오지 못했습니다',
			'organization.inviteQr.notAdmin' => '기업 Owner/Admin만 초대 코드를 관리할 수 있습니다',
			'organization.inviteQr.copyCode' => '코드 복사',
			'organization.inviteQr.copied' => '초대 코드가 복사되었습니다',
			'organization.inviteQr.inviteDisabledPending' => '기업이 심사 대기 중입니다. 심사가 통과된 후에만 멤버를 초대할 수 있습니다',
			'organization.directory.currentMembersSection' => '직속 구성원',
			'organization.directory.structureSection' => '조직 구조',
			'organization.directory.title' => '디렉터리',
			'organization.directory.deptSection' => '부서',
			'organization.directory.allMembersSection' => '전체 멤버',
			'organization.directory.membersRestricted' => '전체 멤버 목록은 기업 관리자만 볼 수 있습니다. 부서를 펼쳐 해당 멤버를 확인하세요.',
			'organization.directory.imProfileEntry' => 'IM 프로필 보기',
			'organization.directory.myDepartmentsSection' => '내 부서',
			'organization.directory.membersSection' => '멤버',
			'organization.directory.memberCountWith' => ({required Object count}) => '${count}명',
			'organization.directory.searchHint' => '부서 또는 멤버 검색',
			'organization.directory.emptyDepartments' => '하위 부서 없음',
			'organization.directory.emptyMembers' => '멤버 없음',
			'organization.directory.emptySearch' => '일치하는 결과 없음',
			'organization.directory.switchVerifyFailed' => '대상 기업을 사용할 수 없거나 이미 멤버가 아닙니다',
			'organization.directory.switchShellFailed' => '새 기업의 워크스페이스를 불러오지 못했습니다',
			'organization.directory.inviteColleaguesRow' => '동료 초대...',
			'organization.directory.memberTotal' => ({required Object count}) => '총 ${count}명',
			'organization.memberDetail.roleLabel' => '기업 역할',
			'organization.memberDetail.roleRestricted' => '기업 관리자만 볼 수 있습니다',
			'organization.memberDetail.accountLabel' => '로그인 계정',
			'organization.memberDetail.joinedLabel' => '가입 시간',
			'organization.memberDetail.workspacesTitle' => '권한 있는 워크스페이스',
			'organization.memberDetail.workspacesEmpty' => '이 멤버는 이 기업에 워크스페이스가 없습니다',
			'organization.memberDetail.workspacesFailed' => '권한 있는 워크스페이스를 불러오지 못했습니다',
			'organization.manage.renameWorkspace' => '워크스페이스 이름 변경',
			'organization.manage.renameWorkspaceTitle' => ({required Object name}) => '"${name}" 이름 변경',
			'organization.manage.wsMembersEntry' => '멤버 관리',
			'organization.manage.renameGroup' => '이름 변경',
			'organization.manage.renameGroupTitle' => ({required Object name}) => '"${name}" 이름 변경',
			'organization.manage.groupGovernance' => '멤버 및 역할',
			'organization.manage.renameChannel' => '이름 변경',
			'organization.manage.channelAdmins' => '관리자',
			'organization.manage.channelSubscribersEntry' => '구독자',
			'organization.manage.entry' => '기업 관리',
			'organization.manage.entryRestricted' => '기업 관리(관리자 전용)',
			'organization.manage.title' => '기업 관리',
			'organization.manage.orgNotFound' => '기업이 없거나 볼 권한이 없습니다',
			'organization.manage.roleLine' => ({required Object role}) => '내 역할: ${role}',
			'organization.manage.readOnlyHint' => '기업 정보는 읽기 전용이며, 관리 작업은 소유자/관리자만 가능합니다',
			'organization.manage.workspaceOwnerHint' => '여기에는 본인이 소유한 워크스페이스만 표시됩니다. 기업 수준 작업(워크스페이스 생성, 기본 설정)은 기업 소유자 또는 관리자만 가능합니다.',
			'organization.manage.forbiddenTitle' => '관리 권한 없음',
			'organization.manage.forbiddenBody' => '기업 관리는 소유자와 관리자만 사용할 수 있습니다. 필요하면 관리자에게 역할 변경을 요청하세요.',
			'organization.manage.workspaceSection' => '워크스페이스',
			'organization.manage.createWorkspace' => '워크스페이스 만들기',
			'organization.manage.workspaceNameHint' => '워크스페이스 이름',
			'organization.manage.workspaceEmpty' => '워크스페이스가 없습니다',
			'organization.manage.workspaceEmptyHint' => '이 기업에서 아직 참여한 워크스페이스가 없습니다. 오른쪽 위에서 만들 수 있습니다.',
			'organization.manage.workspaceScopeNote' => '여기에는 이미 참여한 워크스페이스만 표시됩니다. 같은 기업이라도 참여하지 않은 워크스페이스는 나오지 않습니다.',
			'organization.manage.defaultBadge' => '기본 워크스페이스',
			'organization.manage.notDefaultBadge' => '기본 아님',
			'organization.manage.archivedBadge' => '보관됨',
			'organization.manage.ownerBadge' => '내가 소유자',
			'organization.manage.memberBadge' => '내가 멤버',
			'organization.manage.setDefault' => '기본 워크스페이스로 지정',
			'organization.manage.archiveWorkspace' => '워크스페이스 보관',
			'organization.manage.archiveWorkspaceTitle' => ({required Object name}) => '「${name}」을(를) 보관할까요?',
			'organization.manage.archiveWorkspaceBody' => '보관하면 워크스페이스는 읽기 전용이 되고 하위 그룹과 채널도 쓰기가 중지됩니다. 기업 기본 워크스페이스라면 먼저 대체를 지정하세요. 보관은 되돌릴 수 있습니다.',
			'organization.manage.restoreWorkspace' => '워크스페이스 복원',
			'organization.manage.resourceSection' => '그룹과 채널',
			'organization.manage.resourceNeedsWorkspace' => '그룹과 채널을 관리하려면 먼저 워크스페이스가 필요합니다.',
			'organization.manage.resourceLoadFailed' => ({required Object err}) => '불러오기 실패: ${err}',
			'organization.manage.retry' => '다시 시도',
			'organization.manage.groupSection' => '기업 그룹',
			'organization.manage.createGroup' => '그룹 만들기',
			'organization.manage.creationRecoveryUnavailable' => '생성 결과를 알 수 없습니다. 나중에 다시 시도하세요',
			'organization.manage.groupCreatedRenamePending' => ({required Object gid}) => '그룹이 생성되었지만 (ID: ${gid}) 이름은 저장되지 않았습니다',
			'organization.manage.groupNameHint' => '그룹 이름',
			'organization.manage.groupEmpty' => '기업 그룹이 없습니다',
			'organization.manage.groupMembers' => ({required Object count}) => '멤버 ${count}',
			'organization.manage.dissolveGroup' => '그룹 해산',
			'organization.manage.dissolveGroupTitle' => ({required Object name}) => '「${name}」을(를) 해산할까요?',
			'organization.manage.dissolveGroupBody' => '해산은 되돌릴 수 없습니다. 멤버 관계는 종료되지만 과거 메시지와 감사 기록은 보존됩니다.',
			'organization.manage.channelSection' => '기업 채널',
			'organization.manage.createChannel' => '채널 만들기',
			'organization.manage.channelNameHint' => '채널 이름',
			'organization.manage.channelPolicyNote' => '기업 채널은 항상 무료·비공개입니다. 공개 탐색에 노출되지 않고 멤버는 워크스페이스를 통해 구독합니다.',
			'organization.manage.channelEmpty' => '기업 채널이 없습니다',
			'organization.manage.channelSubscribers' => ({required Object count}) => '구독 ${count}',
			'organization.manage.createChannelFailed' => '채널 생성에 실패했습니다',
			'organization.manage.archiveChannel' => '채널 보관',
			'organization.manage.archiveChannelTitle' => ({required Object name}) => '「${name}」을(를) 보관할까요?',
			'organization.manage.archiveChannelBody' => '보관하면 채널이 공개 영역에서 빠지고 멤버에게도 보이지 않습니다. 보관은 되돌릴 수 있습니다.',
			'organization.manage.restoreChannel' => '복원',
			'organization.manage.archivedChannelSection' => '보관된 채널',
			'organization.contactEntry.browserEntry' => '주소록 열기',
			'organization.contactEntry.loadFailed' => '기업 정보를 불러오지 못했습니다',
			'organization.hub.sectionResources' => '기업 리소스',
			'organization.hub.sectionAdmin' => '관리자 영역',
			'organization.hub.zoneMembers' => '멤버',
			'organization.hub.zoneMembersDesc' => '기업 주소록 · 부서별 탐색',
			'organization.hub.zoneDepartments' => '부서',
			'organization.hub.zoneDepartmentsDesc' => '부서 디렉터리와 계층',
			'organization.hub.zoneGroups' => '그룹',
			'organization.hub.zoneGroupsDesc' => '기업 그룹 · 기업 관리에서 보기',
			'organization.hub.zoneChannels' => '채널',
			'organization.hub.zoneChannelsDesc' => '기업 채널 · 기업 관리에서 보기',
			'organization.hub.zoneTools' => '도구',
			'organization.hub.zoneToolsDesc' => '워크스페이스 · 프로젝트 협업',
			'organization.hub.zoneOrgTools' => '엔터프라이즈 협업 도구',
			'organization.hub.zoneOrgToolsDesc' => '이 기업에서 승인된 워크스페이스 프로젝트와 작업',
			'organization.hub.adminMembers' => '멤버 관리',
			'organization.hub.adminMembersDesc' => '역할 조정 · 멤버 제거',
			'organization.hub.adminInvitations' => '초대 관리',
			'organization.hub.adminInvitationsDesc' => '초대 생성 및 철회',
			'organization.hub.adminManage' => '기업 관리',
			'organization.hub.adminManageDesc' => '워크스페이스 · 그룹 · 채널 관리',
			'organization.hub.adminCsGovernance' => '고객지원 거버넌스',
			'organization.hub.adminCsGovernanceDesc' => '석 한도 · 상담원 활성화/중지',
			'organization.wsMembers.title' => ({required Object ws}) => '워크스페이스 멤버 · ${ws}',
			'organization.wsMembers.invite' => '멤버 초대',
			'organization.wsMembers.inviteHint' => '기존 마법사에서 연락처를 선택해 초대(워크스페이스 소유자만)',
			'organization.wsMembers.readOnlyHint' => '읽기 전용 보기입니다. 쓰기 작업은 워크스페이스 소유자만 가능합니다.',
			'organization.wsMembers.memberCount' => ({required Object count}) => '멤버 ${count}명',
			'organization.wsMembers.notFound' => '워크스페이스가 없거나 조회 권한이 없습니다',
			'organization.wsMembers.roleOwner' => '소유자',
			'organization.wsMembers.roleMember' => '멤버',
			'organization.wsMembers.roleGuest' => '게스트',
			'organization.wsMembers.changeRole' => '역할 변경',
			'organization.wsMembers.setRoleMember' => '멤버로 설정',
			'organization.wsMembers.setRoleGuest' => '게스트로 설정',
			'organization.wsMembers.transferOwner' => '소유자 이전',
			'organization.wsMembers.transferOwnerTitle' => ({required Object name}) => '"${name}"의 소유자를 이전할까요?',
			'organization.wsMembers.transferOwnerBody' => '이전 후 더 이상 소유자가 아니며 관리 권한이 상대에게 이동합니다. 새 소유자는 다시 이전할 수 있습니다.',
			'organization.wsMembers.removeMember' => '멤버 제거',
			'organization.wsMembers.removeTitle' => ({required Object name}) => '"${name}"을(를) 제거할까요?',
			'organization.wsMembers.removeBody' => '멤버가 이 워크스페이스에서 나갑니다. 프로젝트 소유자이거나 미완료 작업이 있으면 서버가 거부하고 충돌 목록을 표시합니다.',
			'organization.wsMembers.archivedReadOnly' => '워크스페이스가 보관 처리되었습니다. 관리 쓰기 작업이 서버에 의해 비활성화되었습니다.',
			'organization.tools.title' => '엔터프라이즈 도구',
			'organization.tools.titleWithOrg' => ({required Object name}) => '${name} · 엔터프라이즈 도구',
			'organization.tools.scopeNote' => '이 기업에서 가입한 워크스페이스와 해당 프로젝트만 표시됩니다. 작업과 마일스톤은 프로젝트 상세에 있습니다.',
			'organization.tools.archivedNote' => '기업이 보관 처리되었습니다. 도구 영역은 읽기 전용입니다.',
			'organization.tools.workspaceEmpty' => '가입한 워크스페이스 없음',
			'organization.tools.workspaceEmptyHint' => '같은 기업 내 가입하지 않은 워크스페이스는 여기에 나타나지 않습니다.',
			'organization.tools.projectCount' => ({required Object count}) => '프로젝트 ${count}개',
			'organization.tools.projectsEmpty' => '프로젝트가 없습니다',
			'organization.tools.projectsError' => ({required Object err}) => '프로젝트 로드 실패: ${err}',
			'organization.tools.moreInWorkspaceShell' => '모든 워크스페이스 탐색',
			'organization.tools.moreInWorkspaceShellHint' => '전역 워크스페이스 전환기 열기(기업 간).',
			'organization.chart.zoomIn' => '확대',
			'organization.chart.zoomOut' => '축소',
			'organization.chart.fit' => '창에 맞추기',
			'organization.chart.expand' => '하위 부서 펼치기',
			'organization.chart.collapse' => '하위 부서 접기',
			'organization.chart.gestureHint' => '드래그하여 이동 · 핀치로 확대/축소',
			'organization.chart.directMembers' => ({required Object count}) => '직속 ${count}명',
			'organization.experienceUi.switchSpace' => '스페이스 전환',
			'organization.experienceUi.personalSpace' => '개인 스페이스',
			'organization.experienceUi.enterpriseSpaces' => '기업 스페이스',
			'organization.experienceUi.currentSpace' => '현재 스페이스',
			'organization.experienceUi.enterpriseInfo' => '기업 정보',
			'organization.experienceUi.collaborationSpace' => '협업 스페이스',
			'organization.experienceUi.groupContent' => '그룹 콘텐츠',
			'organization.experienceUi.groupCollaboration' => '그룹 협업',
			'organization.experienceUi.defaultWorkspace' => '기본 워크스페이스',
			'organization.experienceUi.defaultAvailable' => '설정됨',
			'organization.experienceUi.defaultUnknown' => '일시적으로 가져올 수 없음',
			'organization.experienceUi.defaultHint' => '해당 워크스페이스에 가입하면 이용할 수 있습니다. 기본 설정만으로는 접근 권한이 부여되지 않습니다.',
			'organization.experienceUi.accountCheck' => '계정 삭제 전 확인',
			'organization.experienceUi.workspaceContext' => ({required Object name}) => '워크스페이스: ${name}',
			'organization.experienceUi.noIntro' => '소개가 없습니다',
			'organization.experienceUi.cleanupRecordLabel' => '기록',
			'organization.experienceUi.cleanupResourcesTruncated' => '처음 20개만 표시됩니다. 처리 후 새로고침하여 나머지를 확인해 주세요.',
			'organization.experienceUi.openPersonalTalkRecords' => '개인 대면 채팅 기록 보기',
			'organization.experienceUi.talkRecordCleanupPendingBody' => '기록은 삭제되었으나 파일 정리가 완료되지 않았습니다. 실제 진행 상황을 볼 수 있습니다. 보존 규칙이나 처리 보호는 수동으로 건너뛸 수 없습니다.',
			'organization.experienceUi.talkRecordCleanupPendingTitle' => '녹음 파일 정리 중',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingBody' => '먼저 기업 대면 채팅 기록의 관리 책임을 이관해 주세요. 이관해도 과거 신원 참조가 자동으로 해제되지는 않습니다.',
			'organization.experienceUi.talkRecordOrganizationOwnerPendingTitle' => '기업 대면 채팅 기록 미이관',
			'organization.experienceUi.talkRecordPersonalPendingBody' => '먼저 개인 대면 채팅 기록을 처리한 뒤 탈퇴 조건을 다시 확인해 주세요.',
			'organization.experienceUi.talkRecordPersonalPendingTitle' => '개인 대면 채팅 기록 처리 필요',
			'organization.experienceUi.talkRecordRetainedIdentityPendingBody' => '과거 기록이 이 신원을 참조하고 있어 현재 탈퇴를 완료할 수 없습니다. 기록 이관이 이 참조를 해제한다고 보장하지 않습니다.',
			'organization.experienceUi.talkRecordRetainedIdentityPendingTitle' => '과거 신원 참조 확인 필요',
			'organization.experienceUi.unknownBlockerTitle' => '처리할 항목이 더 있습니다',
			'organization.experienceUi.viewTalkRecordCleanup' => '정리 진행 상황 보기',
			'passport.loginHistoryToggle' => '로그인 기록 펼치기',
			'passport.hintEmail' => '이메일을 입력해 주세요',
			'passport.hintMobile' => '휴대폰 번호를 입력해 주세요',
			'passport.hintPassword' => '비밀번호를 입력해 주세요',
			'passport.hintVerifyCode' => '인증 코드를 입력해 주세요',
			'passport.getVerifyCode' => '인증 코드 받기',
			'passport.oneKeyLogin' => '원클릭 로그인',
			'passport.qrCodeExpired' => 'QR코드가 만료되었습니다. 다시 스캔해 주세요',
			'passport.qrCodeUsed' => '이 QR코드는 이미 사용되었습니다',
			'passport.qrConnecting' => '연결 중...',
			'passport.qrLoginAction' => '로그인 확인',
			'passport.qrLoginCancelled' => '로그인이 취소되었습니다',
			'passport.qrLoginCancelledByMe' => '로그인을 취소했습니다',
			'passport.qrLoginConfirming' => '로그인 중...',
			'passport.qrLoginLoggedIn' => '로그인됨',
			'passport.qrLoginSuccess' => '로그인 성공',
			'passport.qrWebLoginDesc' => '웹에서 이 계정으로 로그인하려 합니다. 확인해 주세요',
			'passport.qrWebLoginTitle' => '웹 로그인 확인',
			'passport.alipayNotSupportedWeb' => '웹에서는 Alipay 로그인을 지원하지 않습니다',
			'passport.oneKeyNotSupportedWeb' => '웹에서는 원탭 로그인을 지원하지 않습니다',
			'passport.oneKeyInitFailed' => '원탭 로그인 초기화에 실패했습니다. 나중에 다시 시도해 주세요',
			'passport.oneKeyNoSimCard' => '현재 네트워크가 지원되지 않거나 SIM카드가 없습니다',
			'passport.cannotGetScreenSize' => '화면 크기를 가져올 수 없습니다',
			'passport.oneKeyFailedRetry' => '원탭 로그인에 실패했습니다. 네트워크를 확인 후 다시 시도해 주세요',
			'splash.slogan' => '자유롭게 대화하세요',
			'talkRecord.uploadProgressRegister' => '업로드 준비 중',
			'talkRecord.uploadProgressUpload' => '오디오 업로드 중',
			'talkRecord.uploadProgressConfirm' => '오디오 확인 중',
			'talkRecord.uploadProgressSubmitting' => '저장 제출 중',
			'talkRecord.uploadProgressCompleted' => '제출됨 · 오디오 처리 대기 중',
			'talkRecord.uploadProgressFailed' => '업로드 미완료 · 다시 시도 가능',
			'talkRecord.uploadProgressParts' => ({required Object confirmed, required Object total}) => '확인된 구간 ${confirmed}/${total}',
			'talkRecord.aiServicesTitle' => 'AI 서비스',
			'talkRecord.aiServicesSubtitle' => '본인의 API 계정을 사용하며 비용은 제공업체가 청구합니다.',
			'talkRecord.aiMinimaxTitle' => 'MiniMax',
			'talkRecord.aiZhipuTitle' => 'Zhipu GLM-5.3-Flash 모델',
			'talkRecord.aiMinimaxPurpose' => '음성 전사 및 임시 화자 레이블',
			'talkRecord.aiZhipuPurpose' => '요약, 결정 사항 및 작업 초안',
			'talkRecord.aiConfigured' => '이 기기에 설정됨',
			'talkRecord.aiNotConfigured' => '설정 안 됨',
			'talkRecord.aiLoading' => '기기 설정을 읽는 중…',
			'talkRecord.aiDeviceOnlyNotice' => '키는 현재 계정의 이 기기에만 암호화하여 저장됩니다. IMBoy 업로드, 클라우드 백업 및 기기 이전에 포함되지 않습니다. 새 기기에서는 다시 입력하세요.',
			'talkRecord.aiEnterprisePolicyNotice' => '키 저장만으로 외부 처리가 허용되지는 않습니다. 기업 녹음은 기업 정책 허용과 매 처리 요청에 대한 동의가 필요합니다.',
			'talkRecord.aiMaxNotice' => '별도 과금되는 Zhipu 일반 API를 사용합니다. 연간 Coding Plan Max가 이 비용을 자동으로 포함하지는 않습니다. 전사문은 Zhipu로 전송됩니다.',
			'talkRecord.aiAudioExternalNotice' => '전사 시 오디오를 MiniMax로 전송하며 비용이 발생할 수 있습니다. 요청당 최대 500초 및 50 MB이며 처리 과정에서 검사하고 분할합니다.',
			'talkRecord.aiValidationNotice' => '저장은 키를 검증하거나 오디오 및 텍스트를 전송하지 않습니다. 실제 검증은 과금될 수 있어 별도 확인이 필요합니다.',
			'talkRecord.aiAccountChanged' => '계정 또는 배포 환경이 변경되었습니다. 뒤로 돌아가 다시 여세요. 입력은 지웠습니다.',
			'talkRecord.aiCredentialChanged' => '기기 설정이 변경되었거나 미완료 상태입니다. 키를 다시 입력해 저장하거나 돌아가서 재시도하세요.',
			'talkRecord.aiInvalidKey' => '공백, 줄 바꿈 및 제어 문자가 없는 ASCII 문자 16~4096자를 입력하세요.',
			'talkRecord.aiStorageFailed' => '기기 보안 저장소를 읽거나 쓸 수 없어 설정을 확인하지 못했습니다. 다시 시도하세요. 평문으로 저장하지 않습니다.',
			'talkRecord.aiUnsupportedPlatform' => '이 플랫폼의 기기 보안 저장소가 검증되지 않아 키를 저장할 수 없습니다.',
			'talkRecord.aiKeyPlaceholder' => 'API 키 입력',
			'talkRecord.aiReplacePlaceholder' => '새 API 키 입력(기존 키는 미리 표시하지 않음)',
			'talkRecord.aiSaveAction' => '이 기기에 저장',
			'talkRecord.aiReplaceAction' => '기기 키 교체',
			'talkRecord.aiDeleteAction' => '기기 키 삭제',
			'talkRecord.aiSaving' => '저장 중…',
			'talkRecord.aiSaved' => '이 기기에 저장했습니다. 키는 아직 검증되지 않았습니다.',
			'talkRecord.aiDeleted' => '기기 설정을 삭제했습니다. 녹음과 기존 결과는 유지됩니다.',
			'talkRecord.aiReplaceTitle' => '기기 키를 교체할까요?',
			'talkRecord.aiReplaceNotice' => '이 기기의 현재 계정에 있는 이 서비스 설정만 교체합니다. 다른 계정과 저장된 녹음에는 영향을 주지 않습니다.',
			'talkRecord.aiDeleteTitle' => '기기 키를 삭제할까요?',
			'talkRecord.aiDeleteNotice' => '이 서비스의 새 요청을 중지합니다. 기존 녹음과 결과는 유지됩니다. 제공업체에 이미 보낸 요청은 취소할 수 없습니다.',
			'talkRecord.aiCancel' => '취소',
			'talkRecord.aiDoubaoTitle' => 'Doubao 음성 2.0',
			'talkRecord.aiDoubaoPurpose' => '음성 전사 및 임시 화자 라벨',
			'talkRecord.aiDoubaoExternalNotice' => '전사 시 음성이 Volcengine Doubao Speech로 전송되며 공급자 요금이 발생할 수 있습니다. 이 기기의 API Key를 설정하세요. MiniMax 키는 재사용하지 않습니다.',
			'talkRecord.aiDoubaoPendingNotice' => 'Doubao 전사 기능은 아직 연결되지 않았습니다. 현재는 기기 설정만 저장할 수 있습니다. 저장은 연결 검증이나 전사 활성화를 의미하지 않습니다.',
			'talkRecord.aiProviderPending' => '공급자가 처리 중입니다. 진행 상황은 저장됩니다. 나중에 계속하면 결과만 조회하며 음성을 다시 제출하지 않습니다.',
			'talkRecord.aiProviderCancel' => '전사 중지',
			'talkRecord.aiProviderCancelNotice' => 'IMBoy의 음성 접근 및 작업 권한을 취소합니다. 공급자의 처리 중단이나 환불은 보장할 수 없습니다.',
			'talkRecord.aiProviderResubmit' => '음성 다시 제출',
			'talkRecord.aiProviderResubmitNotice' => '새 전사를 생성하며 중복 요금이 발생할 수 있습니다. 기존 요청은 유지됩니다. 다시 제출하고 이번 처리에 동의하시겠습니까?',
			'talkRecord.aiProviderCancelled' => '전사가 중지되었습니다. 기존 녹음은 유지됩니다.',
			'talkRecord.aiProviderResumePreparation' => '전사 준비 계속',
			'talkRecord.aiProviderResumeNotice' => '기존 작업은 공급자에게 제출되지 않았습니다. 음성 소스를 다시 준비하고 현재 권한과 동의로 계속합니다.',
			'talkRecord.actionDelete' => '기록 삭제',
			'talkRecord.actionExport' => '텍스트 내보내기',
			'talkRecord.actionPendingIntegration' => '이 기능은 이후 버전에 제공됩니다(공유/내보내기/삭제는 해당 모듈 연동 후 공개). 현재 빌드에서는 진입점만 제공합니다.',
			'talkRecord.actionShare' => '공유 관리',
			'talkRecord.aiAsrOptionalNotice' => 'AI 전사는 선택 기능입니다. 현재 설정된 MiniMax를 사용할 수 있습니다. 녹음만 사용할 때는 AI Key가 필요하지 않습니다.',
			'talkRecord.aiAsrProvider' => '전사 서비스',
			'talkRecord.aiProcessSummarize' => '이 기기에서 요약 정리 / 계속',
			'talkRecord.aiProcessTranscribe' => '이 기기에서 전사 / 계속',
			'talkRecord.aiProcessingBalance' => '제공업체 잔액이 부족합니다. 진행 상태를 보존하고 중지했습니다. 자동 재전송하지 않습니다.',
			'talkRecord.aiProcessingComplete' => '처리 결과가 제출되었습니다. 원문과 요약 초안을 확인해 주세요.',
			'talkRecord.aiProcessingConsent' => 'App은 포그라운드에서만 제출과 조회를 계속합니다. 제공업체 접수 후에는 App을 벗어나도 처리와 과금이 계속될 수 있습니다. 매 단계에서 권한과 이번 동의를 재검증합니다. 제공업체 작업 ID가 있으면 조회만 하고, ID가 없고 결과를 알 수 없으면 중지하며 자동 재제출하지 않습니다. 기기의 안내가 계정 과금 상한을 보장하지는 않습니다.',
			'talkRecord.aiProcessingKeyInvalid' => '제공업체가 Key를 거부했습니다. 설정 → AI 서비스에서 이 기기의 설정을 확인해 주세요. 중지되었으며 자동 재전송하지 않습니다.',
			'talkRecord.aiProcessingRunning' => '이 기기에서 처리 중입니다. 이 페이지를 열어 두세요.',
			'talkRecord.aiProcessingStopped' => '처리가 중지되었습니다. 녹음은 유지됩니다. 이 기기의 Key, 권한, 설정과 입력을 확인해 주세요. 이미 전송되었으나 결과 미확인인 경우 자동으로 다시 호출하지 않습니다.',
			'talkRecord.aiProcessingUnknown' => '제공업체 결과를 알 수 없습니다. 이미 과금되었을 수 있습니다. 전송을 중지했습니다. 비용과 원 실행은 수동 확인이 필요하며 바로 재전송할 수 없습니다.',
			'talkRecord.aiUnknownRecoveryConfirm' => '확인했습니다. 중복 과금 가능성을 수락합니다',
			'talkRecord.aiUnknownRecoveryIntents' => '블록 번호 / 알 수 없는 요청 번호',
			'talkRecord.aiUnknownRecoveryNotice' => '아래 이전 요청의 결과와 비용을 확인할 수 없으며 이미 과금되었을 수 있습니다. 확인하면 같은 작업으로 새 실행을 만들고 미확인 블록만 다시 요청합니다. 중복 과금이 발생할 수 있습니다. 이전 알 수 없는 사실과 결과는 유지됩니다. 취소해도 복구 요청을 보내지 않습니다.',
			'talkRecord.aiUnknownRecoveryRun' => '원 실행',
			'talkRecord.aiUnknownRecoveryTitle' => '알 수 없는 실행 확인 후 재요청',
			'talkRecord.barControlsUnavailable' => '녹음 컨트롤은 녹음 모듈이 제공하며, 현재 빌드에서는 자리표시자로 표시됩니다',
			'talkRecord.barExpandHint' => '녹음 상태 보기',
			'talkRecord.barInterrupted' => '녹음이 중단됨 · 재개는 수동으로',
			'talkRecord.barOriginOrgFallback' => '기업 공간',
			'talkRecord.barOriginPersonal' => '개인 공간',
			'talkRecord.barOriginPrefix' => '출처',
			'talkRecord.barPaused' => '일시정지 중. 녹음 시간에 포함되지 않습니다',
			'talkRecord.barRecording' => '녹음 중 · 기기에 분할 저장',
			'talkRecord.changeConfirmAction' => '변경 확인',
			'talkRecord.changeConfirmClearParticipants' => '새 위치에 적용되지 않는 참여자 선택은 초기화됩니다',
			'talkRecord.changeConfirmKeepTitle' => '입력한 제목과 메모는 유지됩니다',
			'talkRecord.changeConfirmRecheck' => '처리 방식은 새 위치의 기능에 따라 재검증됩니다',
			'talkRecord.changeConfirmTarget' => ({required Object name}) => '저장 위치: ${name}',
			'talkRecord.changeConfirmTitle' => '저장 위치 변경',
			'talkRecord.cleanupBlockedHoldBody' => '기록이 삭제되었고 첨부 파일은 리걸 홀드(Hold)로 보호되고 있습니다. Hold 해제 후 정리가 계속됩니다.',
			'talkRecord.cleanupBlockedHoldTitle' => 'Hold로 보호 중',
			'talkRecord.cleanupBlockedRetentionBody' => '기록이 삭제되었고 첨부 파일은 보존 규칙으로 보호되고 있습니다. 보존 기간 종료 후 정리가 계속됩니다.',
			'talkRecord.cleanupBlockedRetentionTitle' => '보존 기간 미경과',
			'talkRecord.cleanupCompleteBody' => '기록과 첨부 파일 정리가 모두 완료되었습니다.',
			'talkRecord.cleanupCompleteTitle' => '정리 완료',
			'talkRecord.cleanupFailedBody' => '첨부 파일 정리가 완료되지 않았습니다. 새로고침하여 상태를 확인해 주세요. 조건을 만족하면 정리를 재시도할 수 있습니다.',
			'talkRecord.cleanupFailedTitle' => '정리 실패',
			'talkRecord.cleanupNoneBody' => '기록이 아직 정리 절차에 들어가지 않았습니다.',
			'talkRecord.cleanupNoneTitle' => '정리 미제출',
			'talkRecord.cleanupPendingBody' => '정리 대기열에 제출되었습니다. 대기 등록은 첨부 파일 바이트가 삭제되었음을 의미하지 않습니다.',
			'talkRecord.cleanupPendingTitle' => '정리 진행 중',
			'talkRecord.cleanupProcessorUnconfirmed' => '처리 작업이 중지 또는 검토 중이며 임시 오디오 사본 정리 완료가 확인되지 않았습니다. 새로고침하여 진행 상황을 확인해 주세요.',
			'talkRecord.cleanupRetainedBody' => '일부 첨부 파일은 다른 합법적 업무 참조로 인해 물리 삭제가 보류됩니다.',
			'talkRecord.cleanupRetainedTitle' => '첨부 파일이 다른 업무에서 참조 중',
			'talkRecord.cleanupRetryAccepted' => '재시도가 제출되었고 최신 정리 상태를 읽는 중입니다. 대기 등록은 삭제를 의미하지 않습니다.',
			'talkRecord.cleanupRetryAction' => '정리 재시도',
			'talkRecord.cleanupRetryFailedBody' => '정리 재시도에 실패했습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.cleanupRetryPartial' => '재시도는 시도 횟수가 소진되고 정리 가능한 첨부 파일에만 적용됩니다. 보호 중인 첨부 파일은 계속 유지됩니다.',
			'talkRecord.cleanupRetryProtected' => '첨부 파일이 홀드, 보존 또는 다른 유효한 참조로 보호되어 강제 정리할 수 없습니다.',
			'talkRecord.cleanupRetryReconcile' => '동일한 재시도 요청 대조',
			'talkRecord.cleanupRetryRefreshFailed' => '최신 상태를 읽지 못했습니다. 새로고침하여 확인해 주세요.',
			'talkRecord.cleanupRetryUnavailable' => '정리 재시도 권한을 확인할 수 없습니다. 상태를 새로고침해 주세요.',
			'talkRecord.cleanupRetryUnknown' => '제출 결과가 확인되지 않았습니다. 먼저 새로고침하여 확인해 주세요. 다시 제출하면 같은 요청을 재사용합니다.',
			'talkRecord.cleanupRetryWaiting' => '아직 재시도 가능 조건이 아닙니다. 업로드 기능이나 다른 참조가 만료된 후 상태를 새로고침해 주세요.',
			'talkRecord.cleanupRetrying' => '재시도 중…',
			'talkRecord.cleanupUnknownBody' => '정리 상태를 가져올 수 없습니다. 새로고침하여 재시도할 수 있습니다.',
			'talkRecord.cleanupUnknownTitle' => '정리 상태 알 수 없음',
			'talkRecord.cleanupWriteOutcomeUnknown' => '첨부 파일 쓰기 결과가 확인되지 않아 정리가 아직 완료되지 않았습니다. 보호 상태는 유지되며 운영 담당자가 확인합니다. 새로고침하여 진행 상황을 볼 수 있습니다.',
			'talkRecord.collabParticipantsCount' => ({required Object count}) => '${count}명 선택됨',
			'talkRecord.collabParticipantsEmpty' => '참여자 미선택',
			'talkRecord.collabParticipantsLabel' => '참여자',
			'talkRecord.collabParticipantsUnavailable' => '참여자 디렉터리 미연동. 기록 생성 후 공유를 승인할 수 있습니다.',
			'talkRecord.collabSectionSubtitle' => '선택 사항, 기업 기록에만 적용',
			'talkRecord.collabSectionTitle' => '협업 정보',
			'talkRecord.confirmProcessingUpload' => '처리에 동의하고 업로드',
			'talkRecord.contextOrgFallback' => '현재 기업',
			'talkRecord.contextPersonal' => '개인 공간',
			'talkRecord.contextSectionTitle' => '현재 공간',
			'talkRecord.createRecord' => '기록 만들기',
			'talkRecord.deleteBackToList' => '목록으로',
			'talkRecord.deleteCleanupSectionTitle' => '첨부 파일 정리 상태',
			'talkRecord.deleteConfirmAction' => '삭제',
			'talkRecord.deleteConfirmBodyPoint1' => '삭제 후 기록 본문과 요약이 더 이상 표시되지 않습니다.',
			'talkRecord.deleteConfirmBodyPoint2' => '삭제 시 모든 사람의 접근이 먼저 취소됩니다. 내보내거나 저장한 사본은 회수할 수 없습니다.',
			'talkRecord.deleteConfirmBodyPoint3' => '첨부 파일은 보존 규칙과 참조 상황에 따라 정리됩니다. 제출은 바이트가 즉시 삭제되었음을 의미하지 않습니다.',
			'talkRecord.deleteConfirmDialogContent' => '삭제 후 본문이 더 이상 표시되지 않습니다. 내보내거나 저장한 사본은 회수할 수 없습니다.',
			'talkRecord.deleteConfirmTitle' => '이 기록을 삭제할까요?',
			'talkRecord.deleteConflictHint' => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요.',
			'talkRecord.deleteDeleting' => '삭제 중…',
			'talkRecord.deleteFailedBody' => '삭제에 실패했습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.deleteOnlyOwner' => '작성자만 기록을 삭제할 수 있습니다.',
			'talkRecord.deleteRefreshStatus' => '정리 상태 새로고침',
			'talkRecord.deleteStatusFixtureHint' => '컴포넌트 단계: 정리 상태는 fixture 예시이며 실제 진행 상황은 연동 후 제공됩니다.',
			'talkRecord.deleteStatusNoContentHint' => '기록 내용이 더 이상 표시되지 않습니다.',
			'talkRecord.deleteStatusTitle' => '기록 삭제됨',
			'talkRecord.deleteTitle' => '기록 삭제',
			'talkRecord.detailNoSpeechBody' => '녹음은 유지되었습니다. 이번 녹음에는 전사 가능한 음성이 없었습니다.',
			'talkRecord.detailNoSpeechTitle' => '전사 가능한 음성 없음',
			'talkRecord.detailRecordOnlyBody' => '전사를 요청하지 않아 원문과 요약이 아직 없습니다. 녹음은 다시 들을 수 있으며 회의 후 전사로 업그레이드할 수 있습니다.',
			'talkRecord.detailRecordOnlyTitle' => '이 기록은 녹음만 저장',
			'talkRecord.detailTranscribeFailedBodyEditor' => '전사에 실패했습니다. 녹음은 계속 들을 수 있습니다. 전사를 재시도할 수 있습니다.',
			'talkRecord.detailTranscribeFailedBodyViewer' => '전사에 실패했습니다. 녹음은 계속 들을 수 있습니다. 작성자에게 재시도를 요청해 주세요.',
			'talkRecord.detailTranscribeFailedTitle' => '전사 실패',
			'talkRecord.detailTranscribeRetry' => '전사 재시도',
			'talkRecord.detailTranscribingBody' => '원문이 생성되면 여기에 표시됩니다. 처리 중에는 완료 예상 시간을 표시하지 않습니다.',
			'talkRecord.detailTranscribingTitle' => '전사 처리 중',
			'talkRecord.durationLabel' => '길이',
			'talkRecord.emptyNeverCreatedSubtitle' => '대면 대화 후 여기에 녹음과 전사를 저장하세요',
			'talkRecord.emptyNeverCreatedTitle' => '대면 채팅 기록이 아직 없습니다',
			'talkRecord.emptyNoMatchSubtitle' => '현재 필터나 검색어에는 결과가 없습니다. 조건을 바꿔 다시 시도해 보세요',
			'talkRecord.emptyNoMatchTitle' => '일치하는 기록 없음',
			'talkRecord.entrySubtitleOrg' => '회의와 면담의 팀 협업 기록',
			'talkRecord.entrySubtitlePersonal' => '대면 대화의 녹음·전사 기록',
			'talkRecord.entryTitle' => '대면 채팅 기록',
			'talkRecord.exportBlockedInstancePolicy' => '현재 인스턴스는 내보내기 기능이 꺼져 있어 내보낼 수 없습니다.',
			'talkRecord.exportBlockedNoGrant' => '현재 역할에는 내보내기 권한이 부여되지 않았습니다. 작성자 승인 또는 정책 허용이 필요합니다.',
			'talkRecord.exportBlockedOrgPolicy' => '내보내기가 기업 정책으로 비활성화되어 내보낼 수 없습니다.',
			'talkRecord.exportBlockedUnknown' => '현재 내보내기 정책을 확인할 수 없어 내보낼 수 없습니다.',
			'talkRecord.exportCapabilitySectionTitle' => '내보내기 기능',
			'talkRecord.exportConflictHint' => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요.',
			'talkRecord.exportDownload' => '내보낸 파일 저장',
			'talkRecord.exportDownloadCancelled' => '저장이 취소되었습니다. 다시 저장할 수 있습니다.',
			'talkRecord.exportDownloadFailed' => '다운로드 또는 저장에 실패했습니다. 재시도할 수 있습니다',
			'talkRecord.exportDownloadReady' => '파일이 저장되었습니다. 이것은 독립 사본이며 권한을 취소해도 삭제되지 않습니다.',
			'talkRecord.exportDownloading' => '다운로드 후 저장 준비 중…',
			'talkRecord.exportExpiredBody' => '다운로드 링크가 만료되었습니다. 내보내기를 다시 생성해 주세요.',
			'talkRecord.exportExpiredTitle' => '내보내기 만료',
			'talkRecord.exportExpiresAt' => ({required Object date}) => '유효 기간: ${date}',
			'talkRecord.exportFailedBody' => '내보내기 생성에 실패했습니다. 재시도할 수 있습니다.',
			'talkRecord.exportFixtureHint' => '컴포넌트 단계: 다운로드 링크는 fixture 예시이며 실제 파일은 생성되지 않습니다.',
			'talkRecord.exportFormatHint' => '내보내기에는 텍스트만 포함되며 오디오와 미승인 참여자 정보는 포함되지 않습니다.',
			'talkRecord.exportFormatMd' => 'Markdown .md',
			'talkRecord.exportFormatSectionTitle' => '내보내기 형식',
			'talkRecord.exportFormatTxt' => '텍스트 .txt',
			'talkRecord.exportGenerate' => '내보내기 생성',
			'talkRecord.exportGenerating' => '생성 중…',
			'talkRecord.exportIndependentCopyAck' => '내보낸 독립 사본은 회수할 수 없음을 이해했습니다',
			'talkRecord.exportIndependentCopyBody' => '내보내기로 생성되는 것은 독립 사본입니다. 생성 후 기록 삭제나 권한 취소로 회수할 수 없습니다.',
			'talkRecord.exportIndependentCopyTitle' => '독립 사본 안내',
			'talkRecord.exportQueuedBody' => '생성 요청이 제출되었습니다. 대기 등록은 생성 완료를 의미하지 않으니 잠시 후 상태를 새로고침해 주세요.',
			'talkRecord.exportQueuedTitle' => '내보내기 대기 중',
			'talkRecord.exportReadyBody' => '내보낸 파일을 다운로드할 수 있습니다. 다운로드 링크는 짧은 기간만 유효하며 만료 후 다시 생성해야 합니다.',
			'talkRecord.exportReadyTitle' => '내보내기 준비 완료',
			'talkRecord.exportRefreshState' => '상태 새로고침',
			'talkRecord.exportRegenerate' => '다시 생성',
			'talkRecord.exportRemaining' => ({required Object minutes}) => '약 ${minutes}분 남음',
			'talkRecord.exportTitle' => '텍스트 내보내기',
			_ => null,
		} ?? switch (path) {
			'talkRecord.fieldTitleLabel' => '제목',
			'talkRecord.fieldTitlePlaceholder' => '선택 사항. 나중에 찾기 쉽습니다',
			'talkRecord.filterAll' => '전체',
			'talkRecord.filterOwned' => '내가 생성',
			'talkRecord.filterShared' => '나에게 공유됨',
			'talkRecord.grantEditCandidateEmpty' => '승인할 수 있는 후보가 없습니다',
			'talkRecord.grantEditCandidateSearchHint' => '이름 또는 계정 검색',
			'talkRecord.grantEditCandidateSection' => '승인할 사람 선택',
			'talkRecord.grantEditCandidatesUnavailable' => '후보 디렉터리를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.grantEditConflict' => '승인이 다른 사람에 의해 업데이트되었습니다. 돌아가서 명단을 새로고침한 후 재시도해 주세요. 설정은 유지됩니다.',
			'talkRecord.grantEditExpiresHint' => '선택 사항. 설정하면 상대가 만료 시 자동으로 접근 권한을 잃습니다.',
			'talkRecord.grantEditExpiresOn' => ({required Object date}) => '${date} 만료',
			'talkRecord.grantEditExpiresSectionTitle' => '만료 시간',
			'talkRecord.grantEditExportBlockedOrg' => '내보내기가 기업 정책으로 비활성화되어 승인에서 켤 수 없습니다.',
			'talkRecord.grantEditExportBlockedUnknown' => '현재 내보내기 정책을 확인할 수 없어 내보내기를 켤 수 없습니다.',
			'talkRecord.grantEditExportSectionTitle' => '내보내기 허용',
			'talkRecord.grantEditGranteeLabel' => '피승인자',
			'talkRecord.grantEditRoleEditorHint' => '원문과 발언자 교정, 공유 메모 편집 가능. 공유 관리나 삭제는 불가합니다.',
			'talkRecord.grantEditRoleSectionTitle' => '역할',
			'talkRecord.grantEditRoleViewerHint' => '기록 보기와 오디오 재청취 가능. 내용 수정은 불가합니다.',
			'talkRecord.grantEditSave' => '권한 저장',
			'talkRecord.grantEditSaveFailed' => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 설정은 유지됩니다.',
			'talkRecord.grantEditSaving' => '처리 중…',
			'talkRecord.grantEditTitle' => '권한 편집',
			'talkRecord.grantEditTitleNew' => '승인 추가',
			'talkRecord.invalidBack' => '뒤로',
			'talkRecord.invalidBody' => '이 내용은 현재 볼 수 없습니다. 존재하지 않거나 조회 권한이 없을 수 있습니다.',
			'talkRecord.invalidTitle' => '일시적으로 볼 수 없음',
			'talkRecord.keepRecordingLocal' => '나중에 처리, 기기에 보관',
			'talkRecord.listTitle' => '대면 채팅 기록',
			'talkRecord.loadFailedAction' => '재시도',
			'talkRecord.loadFailedTitle' => '기록을 불러오지 못했습니다',
			'talkRecord.localDraftBadge' => '기기 초안',
			'talkRecord.markDefaultText' => '수동 하이라이트',
			'talkRecord.markPillPrefix' => '하이라이트',
			'talkRecord.maxDurationHint' => ({required Object minutes}) => '녹음 1회 최대 ${minutes}분',
			'talkRecord.micDeniedMessage' => '대면 채팅 기록은 현장 소리를 녹음하기 위해 마이크 사용이 필요합니다. 현재 권한이 거부되어 있습니다. 재시도하거나 시스템 설정에서 켜주세요.',
			'talkRecord.micDeniedTitle' => '마이크 권한 필요',
			'talkRecord.micOpenSettings' => '설정으로 이동',
			'talkRecord.micRetry' => '재시도',
			'talkRecord.microphoneStopUnconfirmed' => '녹음 중지가 아직 확인되지 않았습니다. 중지를 재시도해 주세요. 계속 실패하면 앱을 종료하고 시스템 마이크 표시를 확인해 주세요.',
			'talkRecord.moreActionsCancel' => '취소',
			'talkRecord.moreActionsTitle' => '더보기',
			'talkRecord.notesCancel' => '취소',
			'talkRecord.notesConflictHint' => '메모가 다른 사람에 의해 업데이트되었습니다. 새로고침 후 다시 시도해 주세요. 현재 입력은 유지됩니다.',
			'talkRecord.notesEditAction' => '편집',
			'talkRecord.notesEmpty' => '추가 메모 없음',
			'talkRecord.notesFailedHint' => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 현재 입력은 유지됩니다.',
			'talkRecord.notesPlaceholder' => '회의 결론, 배경 정보 등을 보충하세요',
			'talkRecord.notesReadonlyHint' => '기록과 함께 공유되며 현재 읽기 전용입니다.',
			'talkRecord.notesSave' => '메모 저장',
			'talkRecord.notesSavedHint' => '메모가 저장되었습니다',
			'talkRecord.notesSharedHint' => '기록과 함께 공유되며 이 기록을 볼 수 있는 모든 사람이 볼 수 있습니다.',
			'talkRecord.notesTitle' => '공유 추가 메모',
			'talkRecord.noticeCheckbox' => '이번 녹음과 그 처리 방식을 현장 참여자에게 고지했습니다',
			'talkRecord.noticeHint' => '녹음 시작 전 고지 완료를 먼저 확인해야 합니다',
			'talkRecord.notificationRequiredMessage' => '백그라운드 녹음 가시성을 유지하려면 앱 알림을 허용하고 시스템 설정에서 녹음 알림 채널을 켜주세요. 켠 후 이 페이지로 돌아와 재시도해 주세요. 이번 녹음은 아직 시작되지 않았습니다.',
			'talkRecord.notificationRequiredTitle' => '녹음 알림 켜기',
			'talkRecord.openNotificationSettings' => '알림 설정으로 이동',
			'talkRecord.participantsAddGuest' => '게스트 추가',
			'talkRecord.participantsConflict' => '명단이 업데이트되어 최신 내용으로 갱신되었습니다. 확인 후 다시 편집해 주세요.',
			'talkRecord.participantsGuestLabel' => '게스트 이름 또는 태그',
			'talkRecord.participantsInfoHint' => '참여자는 실제 참석자 기록에만 사용되며 기록을 자동 공유하지 않고 발언자 확인을 의미하지도 않습니다.',
			'talkRecord.participantsInvalid' => '최대 100명까지 선택하세요. 게스트 태그는 1–120자이며 중복되지 않아야 합니다. 구성원 자격은 변경되었을 수 있으니 명단을 확인해 주세요.',
			'talkRecord.participantsNoResults' => '일치하는 연락처나 동료가 없습니다. 검색해 보세요.',
			'talkRecord.participantsRemove' => '참여자 제거',
			'talkRecord.participantsSaveFailed' => '저장 결과를 확인하지 못했습니다. 현재 선택은 유지됩니다. 재시도하거나 새로고침해 주세요.',
			'talkRecord.playbackPauseLabel' => '일시정지',
			'talkRecord.playbackPlayLabel' => '재생',
			'talkRecord.playbackProgressLabel' => ({required Object position, required Object duration}) => '재생 진행 ${position} / ${duration}',
			'talkRecord.playbackTicketFailed' => '재생 세션을 사용할 수 없습니다. 재시도할 수 있습니다',
			'talkRecord.playbackUnavailable' => '현재 재생 권한이 없습니다',
			'talkRecord.prepareTitle' => '대면 채팅 기록 만들기',
			'talkRecord.processingReasonLoadFailed' => '처리 능력을 가져오지 못해 이번에는 녹음만으로 처리합니다.',
			'talkRecord.processingReasonQuota' => '전사 할당량을 일시적으로 사용할 수 없어 이번에는 녹음만 저장합니다. 녹음에는 영향이 없습니다.',
			'talkRecord.processingReasonUnavailable' => '현재 인스턴스에는 전사 서비스가 설정되지 않아 이번에는 녹음만 저장합니다.',
			'talkRecord.processingRecordOnly' => '녹음만',
			'talkRecord.processingRecordOnlyHint' => '녹음만 저장하며 언제든 다시 들을 수 있습니다. 회의 후 상세 페이지에서 전사로 업그레이드할 수 있습니다.',
			'talkRecord.processingRecoveryHint' => '처리 고지 또는 프로세서 설정이 업데이트되었습니다. 확인 후 아래 현재 버전으로 업로드하고 처음 선택한 처리 방식을 실행합니다. 녹음 시점의 과거 고지는 변경되지 않습니다.',
			'talkRecord.processingRecoveryTitle' => '녹음 처리 확인',
			'talkRecord.processingRecoveryUnavailable' => '현재 프로세서를 사용할 수 없습니다. 녹음은 기기에 보관되며 복구 후 다시 업로드할 수 있습니다.',
			'talkRecord.processingSectionTitle' => '처리 방식',
			'talkRecord.processingSummarize' => '전사 + 요약',
			'talkRecord.processingTranscribe' => '텍스트 전사',
			'talkRecord.recordingUnavailableMessage' => '종료되지 않은 녹음, 마이크 권한, 기기 저장 공간을 확인해 주세요. 초안과 기존 분할 데이터는 유지됩니다.',
			'talkRecord.recordingUnavailableTitle' => '일시적으로 녹음을 시작할 수 없음',
			'talkRecord.resultBack' => '뒤로',
			'talkRecord.retentionPolicyLabel' => '보존 기간',
			'talkRecord.retryRecordingUpload' => '업로드 재시도',
			'talkRecord.returnToPlayback' => '재생 위치로 돌아가기',
			'talkRecord.roleEditor' => '편집자',
			'talkRecord.roleEditorHint' => '원문과 발언자 교정, 공유 메모 편집이 가능합니다. 공유와 삭제는 작성자가 관리합니다.',
			'talkRecord.roleOwner' => '작성자',
			'talkRecord.roleViewer' => '독자',
			'talkRecord.saveLocationEmpty' => '선택 가능한 저장 위치가 없습니다',
			'talkRecord.saveLocationOrgSection' => '권한 있는 기업',
			'talkRecord.saveLocationPersonalSection' => '개인',
			'talkRecord.saveLocationTitle' => '저장 위치',
			'talkRecord.saveLocationWorkspaceOptional' => '워크스페이스 지정 안 함',
			'talkRecord.saveToChangeAction' => '변경',
			'talkRecord.saveToSectionTitle' => '저장 위치',
			'talkRecord.searchHint' => '대면 채팅 기록 검색',
			'talkRecord.segmentAdoptServer' => '서버 원고 채택',
			'talkRecord.segmentConflictBody' => '입력은 유지됩니다. 서버 최신 원고와 비교한 뒤 다시 제출할 수 있습니다. 저장 시에는 입력이 우선합니다.',
			'talkRecord.segmentConflictTitle' => '버전 충돌: 원문이 다른 사람에 의해 수정됨',
			'talkRecord.segmentEditLabel' => '텍스트 교정',
			'talkRecord.segmentEditPlaceholder' => '전사 텍스트 수정',
			'talkRecord.segmentEditTitle' => '구간 교정',
			'talkRecord.segmentHumanEditedPill' => '수동 수정',
			'talkRecord.segmentListenLabel' => ({required Object time}) => '${time} 다시 듣기',
			'talkRecord.segmentOriginalLabel' => '원고',
			'talkRecord.segmentResubmit' => '다시 제출',
			'talkRecord.segmentRowSemanticLabel' => ({required Object speaker, required Object time}) => '${speaker}의 ${time} 발언',
			'talkRecord.segmentSave' => '교정 저장',
			'talkRecord.segmentSaveFailed' => '저장에 실패했습니다. 잠시 후 다시 시도해 주세요. 입력은 유지됩니다.',
			'talkRecord.segmentTimeLabel' => ({required Object time}) => '시점 ${time}',
			'talkRecord.shareAddEntryOrg' => '동료 추가',
			'talkRecord.shareAddEntryPersonal' => '연락처 추가',
			'talkRecord.shareAddHintOrg' => '현재 기업에서 워크스페이스 권한을 만족하는 동료를 승인할 수 있습니다',
			'talkRecord.shareAddHintPersonal' => '기존 연락처를 승인할 수 있습니다',
			'talkRecord.shareAllowExportPill' => '내보내기 가능',
			'talkRecord.shareCardSendCancelled' => '전송이 취소되었습니다. 새 카드는 전송되지 않았습니다.',
			'talkRecord.shareCardSendFailed' => '전송에 실패했습니다. 재시도할 수 있습니다',
			'talkRecord.shareCardSendPending' => '전송 대기열에 추가되었고 서버 확인을 기다리고 있습니다. 대화에서 확인해 주세요. 재시도해도 메시지가 중복 생성되지 않습니다.',
			'talkRecord.shareCardSenderUnavailable' => '일시적으로 대화 선택기를 열 수 없습니다. 돌아간 후 재시도해 주세요.',
			'talkRecord.shareCardSending' => '처리 중…',
			'talkRecord.shareCardSent' => '카드가 전송되었습니다(예시)',
			'talkRecord.shareConflictHint' => '승인이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 재시도해 주세요.',
			'talkRecord.shareEditorCannotManageAcl' => '편집자는 공유 권한 관리나 기록 삭제를 할 수 없습니다. 조정이 필요하면 작성자에게 문의해 주세요.',
			'talkRecord.shareEmptyBody' => '이 기록은 기본적으로 나만 볼 수 있습니다. 명시적으로 승인해야 상대가 보고 다시 들을 수 있습니다.',
			'talkRecord.shareEmptyTitle' => '아직 아무도 승인하지 않음',
			'talkRecord.shareExpiresPill' => ({required Object date}) => '유효 기간: ${date}',
			'talkRecord.shareGrantEditAction' => '편집',
			'talkRecord.shareGrantRevokeAction' => '취소',
			'talkRecord.shareGrantRoleEditor' => '교정·편집 가능',
			'talkRecord.shareGrantRoleViewer' => '보기·재청취 가능',
			'talkRecord.shareManageTitle' => '공유 관리',
			'talkRecord.shareMyPermissionNone' => '현재 이 기록의 승인 정보가 없습니다. 공유는 작성자가 관리합니다.',
			'talkRecord.shareMyPermissionReadonly' => '이 기록을 보고 다시 들을 수 있습니다. 공유 권한은 작성자가 관리합니다.',
			'talkRecord.shareMyPermissionTitle' => '내 권한',
			'talkRecord.shareOwnerRowHint' => '작성자는 항상 보기와 공유 관리가 가능합니다',
			'talkRecord.shareOwnerRowLabel' => '나 · 작성자',
			'talkRecord.shareRevokeConfirmAction' => '취소',
			'talkRecord.shareRevokeConfirmBody' => '원래 기록에 더 이상 접근할 수 없게 됩니다. 내보내거나 저장한 사본은 회수할 수 없습니다.',
			'talkRecord.shareRevokeConfirmTitle' => ({required Object name}) => '${name}의 접근 권한을 취소할까요?',
			'talkRecord.shareRevokeFailedBody' => '취소에 실패했습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.shareRevokeFailedTitle' => '취소하지 못했습니다',
			'talkRecord.shareRosterSectionTitle' => '볼 수 있는 사람',
			'talkRecord.shareSaveFeedback' => '권한이 저장되었습니다',
			'talkRecord.shareSendCard' => '카드 보내기',
			'talkRecord.shareSendCardHint' => '대면 채팅 기록 카드를 생성해 동료에게 보냅니다. 상대는 자신의 권한으로 봅니다.',
			'talkRecord.shareSendNeedsGrant' => '먼저 승인을 추가해야 공유 카드를 보낼 수 있습니다.',
			'talkRecord.shareVisibilityOfRecord' => ({required Object visibility}) => '현재 기록 공개 범위: ${visibility}',
			'talkRecord.shareVisibilityOwnerOnly' => '나만 보기',
			'talkRecord.shareVisibilitySectionTitle' => '현재 공개 범위',
			'talkRecord.shareVisibilityShared' => ({required Object count}) => '${count}명에게 공유됨',
			'talkRecord.speakerAnonymousPill' => '익명',
			'talkRecord.speakerAudition' => '구간 미리듣기',
			'talkRecord.speakerClaimConflict' => '이 화자는 다른 사람이 이미 인증 주장했습니다. 작성자가 수동으로 수정해 주세요.',
			'talkRecord.speakerClaimSelf' => '내가 이 화자임',
			'talkRecord.speakerDirectoryUnavailable' => '참여자 디렉터리 미연동으로 현재 동료를 선택할 수 없습니다. 표시 이름을 먼저 설정할 수 있습니다.',
			'talkRecord.speakerManualPill' => '수동 표시',
			'talkRecord.speakerMarkColleague' => '동료로 표시',
			'talkRecord.speakerSelfClaimPill' => '본인 인증됨',
			'talkRecord.speakerSetName' => '표시 이름 설정',
			'talkRecord.speakerSetNameConfirm' => '저장',
			'talkRecord.speakerSetNameTitle' => '표시 이름 설정',
			'talkRecord.speakerSourceHint' => '이 서명은 수동 표시 또는 본인 주장이며 신원 인증이 아닙니다.',
			'talkRecord.speakerUnknown' => '알 수 없는 화자',
			'talkRecord.speakersEntry' => '발언자 교정',
			'talkRecord.speakersScopeHint' => '화자 설정은 이 기록에만 적용됩니다. 수동 표시는 본인 인증이 아니며 성문 프로필도 만들지 않습니다.',
			'talkRecord.speakersTitle' => '발언자 교정',
			'talkRecord.startRecording' => '녹음 시작',
			'talkRecord.statusAssembling' => '오디오 결합 중',
			'talkRecord.statusNoSpeech' => '전사 가능한 음성 없음',
			'talkRecord.statusRecordOnly' => '녹음만',
			'talkRecord.statusRecording' => '녹음 중',
			'talkRecord.statusTranscribeFailed' => '전사 실패, 녹음은 계속 들을 수 있음',
			'talkRecord.statusTranscribeQueued' => '전사 대기 중',
			'talkRecord.statusTranscribeReady' => '전사 완료',
			'talkRecord.statusTranscribeRunning' => '전사 중',
			'talkRecord.statusUploadFailed' => '업로드 실패, 재시도 가능',
			'talkRecord.statusUploading' => '업로드 중',
			'talkRecord.statusVerifying' => '업로드 검증 중',
			'talkRecord.summaryActionsTitle' => '할 일 초안',
			'talkRecord.summaryAssigneeUnset' => '담당자 미정',
			'talkRecord.summaryDecisionsTitle' => '논의 사항',
			'talkRecord.summaryDraftBadge' => 'AI 정리 초안 · 사용 전 확인하세요',
			'talkRecord.summaryFailed' => '요약 생성에 실패했습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.summaryJumpToSource' => '원문 출처 보기',
			'talkRecord.summaryNoSource' => '원문이 아직 없어 요약을 생성할 수 없습니다.',
			'talkRecord.summaryNotGenerated' => '원문은 생성되었으나 요약이 요청되지 않았습니다.',
			'talkRecord.summaryQueued' => '요약이 대기 중입니다. 생성 후 표시됩니다.',
			'talkRecord.summaryRunning' => '요약 정리 중. 생성 후 표시됩니다.',
			'talkRecord.summarySectionTitle' => '요약',
			'talkRecord.summaryStaleBanner' => '원문 또는 서명이 업데이트되어 요약이 오래되었을 수 있습니다',
			'talkRecord.summaryUnavailable' => '현재 인스턴스에는 요약 서비스가 설정되지 않았습니다.',
			'talkRecord.tabSummary' => '요약',
			'talkRecord.tabTranscript' => '원문',
			'talkRecord.transcriptEmpty' => '원문 구간이 없습니다',
			'talkRecord.transcriptHitCount' => ({required Object count}) => '${count}곳 일치. 시점을 눌러 재생 위치로 이동',
			'talkRecord.transcriptNoHit' => '일치하는 구간 없음',
			'talkRecord.transcriptSearchHint' => '원문 키워드 검색',
			'talkRecord.transferBackToDetail' => '상세로 돌아가기',
			'talkRecord.transferCandidateEmpty' => '조건을 만족하는 후보 동료가 없습니다',
			'talkRecord.transferCandidateHint' => '후보는 현재 기업에서 워크스페이스 권한을 만족하는 동료입니다. 최종 자격은 서버가 판정합니다.',
			'talkRecord.transferCandidateSectionTitle' => '새 책임자 선택',
			'talkRecord.transferConfirmAction' => '이관 확인',
			'talkRecord.transferConfirmKeepOff' => '이관 후 조회 권한이 유지되지 않으며 이 기록을 관리할 수도 없습니다.',
			'talkRecord.transferConfirmKeepOn' => '이관 후에도 조회 권한은 유지되지만 관리 권한은 새 책임자에게 이전됩니다.',
			'talkRecord.transferConfirmTarget' => ({required Object name}) => '관리 책임을 이관합니다: ${name}',
			'talkRecord.transferConfirmTitle' => '관리 책임을 이관할까요?',
			'talkRecord.transferConflictHint' => '기록이 다른 사람에 의해 업데이트되었습니다. 새로고침 후 재시도해 주세요.',
			'talkRecord.transferCreatedByHint' => '작성자 기록은 변경되지 않습니다. 이 동작은 공유 권한과 독립적입니다.',
			'talkRecord.transferFailedBody' => '이관에 실패했습니다. 잠시 후 다시 시도해 주세요.',
			'talkRecord.transferKeepDefaultHint' => '기본값은 미유지입니다: 이관 후 이 기록에 더 이상 접근할 수 없습니다.',
			'talkRecord.transferKeepOnHint' => '유지하면 계속 보고 다시 들을 수 있지만 공유와 삭제는 새 책임자가 관리합니다.',
			'talkRecord.transferKeepSectionTitle' => '이전 책임자 접근',
			'talkRecord.transferKeepViewer' => '이관 후 내 조회 권한 유지',
			'talkRecord.transferOnlyOwner' => '현재 관리 책임자만 관리 책임을 이관할 수 있습니다.',
			'talkRecord.transferPersonalUnsupported' => '개인 기록은 현재 관리 책임 이관을 지원하지 않습니다.',
			'talkRecord.transferScopeHint' => '이관은 관리 책임자만 변경합니다. 기록 귀속(기업과 워크스페이스)은 변경되지 않습니다.',
			'talkRecord.transferSubmit' => '관리 책임 이관',
			'talkRecord.transferSubmitting' => '이관 중…',
			'talkRecord.transferSuccessKeptAccess' => '조회 권한은 계속 유지됩니다. 공유 관리는 새 책임자가 담당합니다.',
			'talkRecord.transferSuccessOwner' => ({required Object name}) => '새 책임자: ${name}',
			'talkRecord.transferSuccessScopeUnchanged' => '기록 귀속은 변경되지 않았습니다(기업과 워크스페이스 불변).',
			'talkRecord.transferSuccessTitle' => '관리 책임이 이관되었습니다',
			'talkRecord.transferTitle' => '관리 책임 이관',
			'talkRecord.untitledRecord' => '제목 없는 기록',
			'talkRecord.uploadNoticeHint' => '현재 녹음 고지를 확인해 주세요. 이번 확인은 지금 업로드에 사용됩니다. 녹음 시작 시점의 과거 확인을 다시 쓰지 않으며 저장 공간도 변경하지 않습니다.',
			'talkRecord.uploadNoticeTitle' => '업로드 전 확인',
			'talkRecord.uploadRecording' => '녹음 업로드',
			'talkRecord.visibilityOwnerOnly' => '나만 보기',
			'talkRecord.visibilityShared' => '공유됨',
			'welcome.step1Title' => '간단한 연결',
			'welcome.step1Desc' => '원활한 소통의 즐거움을 경험해 보세요. 언제 어디서든.',
			'welcome.step2Title' => '안전하고 개인적인',
			'welcome.step2Desc' => '엔드투엔드 암호화 당신의 개인 순간을 완벽하게 보호합니다.',
			'welcome.step3Title' => '탐색할 준비가 되셨나요?',
			'welcome.step3Desc' => '활기찬 커뮤니티에 참여하세요. 대화를 시작해 보세요!',
			'welcome.next' => '다음',
			'welcome.getStarted' => '시작하기',
			'welcome.skip' => '건너뛰기',
			'workspace.navOverview' => '개요',
			'workspace.navProjects' => '프로젝트',
			'workspace.navChannels' => '채널',
			'workspace.navGroups' => '그룹',
			'workspace.pickerTitle' => '내 워크스페이스',
			'workspace.switchWorkspace' => '워크스페이스 전환',
			'workspace.pickerEmptyTitle' => '아직 워크스페이스가 없습니다',
			'workspace.pickerEmptySubtitle' => '워크스페이스를 만들어 3분 만에 팀 협업을 시작하세요(Announcements 채널과 General 그룹이 자동 생성됩니다)',
			'workspace.archivedBadge' => '보관됨',
			'workspace.emptyNoWorkspace' => '먼저 워크스페이스를 선택하거나 만들어 주세요',
			'workspace.experienceModePersonal' => '개인',
			'workspace.switchToPersonal' => '개인으로 전환',
			'workspace.createTitle' => '워크스페이스 만들기',
			'workspace.createDesc' => '한 번에 자동 생성: 워크스페이스, 본인(Owner 워크스페이스 구성원 신분), Announcements 채널, General 그룹. 전부 성공하거나 전부 롤백됩니다.',
			'workspace.createNameLabel' => '워크스페이스 이름',
			'workspace.createNameHint' => '예: 공식 홈페이지 리뉴얼 팀',
			'workspace.createNameRequired' => '워크스페이스 이름은 필수입니다',
			'workspace.createSubmit' => '만들기',
			'workspace.createEntry' => '워크스페이스 만들기',
			'workspace.createSuccess' => '워크스페이스가 생성되었습니다',
			'workspace.createIdempotentHit' => '같은 이름의 워크스페이스가 이미 있습니다. 해당 워크스페이스로 이동합니다',
			'workspace.createTemplateTitle' => '자동 초기화 항목',
			'workspace.createTemplateChannel' => 'Announcements 채널(채널 게시자이자 구독자가 됩니다)',
			'workspace.createTemplateGroup' => 'General 그룹(그룹 구성원이 됩니다)',
			'workspace.createTemplateOwner' => '워크스페이스 Owner가 됩니다(워크스페이스 구성원)',
			'workspace.overviewTitle' => '개요',
			'workspace.overviewResources' => '리소스 요약',
			'workspace.overviewPinnedContent' => '채널 고정 콘텐츠',
			'workspace.overviewPinnedEmpty' => '채널에 고정된 콘텐츠가 없습니다. 그룹 공지는 여기에 집계되지 않습니다(그룹 공지는 각 그룹에 속함)',
			'workspace.overviewRecentFiles' => '최근 파일',
			'workspace.overviewRecentFilesEmpty' => '최근 업로드한 파일이 여기에 표시됩니다. 각 채널에서도 첨부파일을 볼 수 있습니다',
			'workspace.membersTitle' => '워크스페이스 구성원',
			'workspace.membersCountLabel' => ({required Object count}) => '구성원 ${count}명',
			'workspace.membersEmpty' => '워크스페이스 구성원이 없습니다',
			'workspace.membersEmptySubtitle' => '가입한 사용자를 워크스페이스 구성원으로 초대하세요(Owner / Member / Guest)',
			'workspace.membersViewAll' => '전체 보기',
			'workspace.projectsEmptyTitle' => '아직 프로젝트가 없습니다',
			'workspace.projectsEmptySubtitle' => '프로젝트는 명확한 전달 목표를 추적합니다. 채널과 그룹만 있는 커뮤니티형 워크스페이스에서도 똑같이 적용됩니다',
			'workspace.channelsEmptyTitle' => '아직 워크스페이스 채널이 없습니다',
			'workspace.channelsEmptySubtitle' => '채널은 콘텐츠(공지/자료)를 지속적으로 게시하는 공간입니다. 토론은 그룹을 이용해 주세요',
			'workspace.channelTileSubtitle' => ({required Object count}) => '구독자 ${count}명',
			'workspace.channelDetailTitle' => '채널',
			'workspace.groupsEmptyTitle' => '아직 참여한 워크스페이스 그룹이 없습니다',
			'workspace.groupsEmptySubtitle' => '그룹은 워크스페이스 안의 실시간 토론 공간입니다(유일한 채팅 창구)',
			'workspace.groupTileSubtitle' => ({required Object count}) => '그룹 구성원 ${count}명',
			'workspace.inviteTitle' => '워크스페이스 구성원 초대',
			'workspace.inviteDesc' => '가입한 사용자만 초대할 수 있습니다. 워크스페이스 가입이 자동으로 그룹 가입이나 채널 구독으로 이어지지 않습니다. General 그룹에 동시 가입시키고 Announcements 채널 초대를 보낼 수 있습니다',
			'workspace.inviteSearchHint' => '사용자 이름 / 사용자 ID로 검색',
			'workspace.inviteEntry' => '워크스페이스 구성원 초대',
			'workspace.inviteJoinGroupOption' => 'General 그룹에 동시 가입(그룹 구성원이 됨)',
			'workspace.inviteSubscribeChannelOption' => 'Announcements 채널 초대 동시 발송',
			'workspace.inviteOptionUnavailable' => '해당 리소스를 찾을 수 없어 이 옵션을 사용할 수 없습니다',
			'workspace.inviteSubmit' => '초대 보내기',
			'workspace.inviteResultsTitle' => '결과(3개 독립)',
			'workspace.inviteResultWorkspace' => '워크스페이스 가입(워크스페이스 구성원이 됨)',
			'workspace.inviteResultGroup' => 'General 그룹 가입(그룹 구성원이 됨)',
			'workspace.inviteResultChannel' => 'Announcements 채널 초대 발송(수락 시 구독자가 됨)',
			'workspace.resultIdle' => '실행 안 함',
			'workspace.resultRunning' => '진행 중',
			'workspace.resultSuccess' => '성공',
			'workspace.resultFailed' => '실패',
			'workspace.joinEntry' => '워크스페이스 가입',
			'workspace.joinByTeamCode' => '팀 코드로 워크스페이스 참여',
			'workspace.joinTitle' => '워크스페이스 가입',
			'workspace.joinDesc' => '팀 코드를 입력하면 워크스페이스에 가입할 수 있습니다',
			'workspace.joinCodeLabel' => '팀 코드',
			'workspace.joinCodeHint' => '영문 대문자 또는 숫자 8자',
			'workspace.joinSubmit' => '가입',
			'workspace.joinSuccess' => ({required Object name}) => '「${name}」에 가입했습니다',
			'workspace.joinAlreadyMember' => '이미 이 워크스페이스에 속해 있습니다',
			'workspace.joinInvalidCode' => '팀 코드가 잘못되었거나 만료되었습니다',
			'workspace.joinExpiredCode' => '팀 코드가 만료되었습니다',
			'workspace.inviteCodeSectionTitle' => '팀 코드 초대',
			'workspace.inviteCodeGenerate' => '팀 코드 생성',
			'workspace.inviteCodeCopy' => '복사',
			'workspace.inviteCodeRevoke' => '무효화',
			'workspace.inviteCodeExpiresAt' => ({required Object expiresAt}) => '${expiresAt}까지 유효',
			'workspace.roleOwner' => 'Owner',
			'workspace.roleMember' => 'Member',
			'workspace.roleGuest' => 'Guest',
			'workspace.removeMemberTitle' => ({required Object name}) => '워크스페이스 구성원 ${name} 제거',
			'workspace.removeMemberDesc' => '제거하면 해당 구성원의 워크스페이스 접근이 즉시 해제됩니다. 미완료 작업이나 담당 프로젝트가 남아 있으면 서버가 충돌 목록을 반환하며 이번 제거를 취소합니다',
			'workspace.removeMemberConfirm' => '제거 확인',
			'workspace.changeRoleTitle' => ({required Object name}) => '${name}의 워크스페이스 역할 변경',
			'workspace.transferTitle' => ({required Object name}) => '메인 Owner를 ${name}에게 이전',
			'workspace.transferDesc' => '이전 후 본인은 일반 워크스페이스 구성원(Member)이 되고 상대방이 전체 거버넌스 권한을 갖습니다',
			'workspace.transferConfirm' => '이전 확인',
			'workspace.governanceTitle' => '워크스페이스 거버넌스',
			'workspace.brandingEntry' => '브랜드 설정(이름 / Logo / 기본 색상)',
			'workspace.archiveEntry' => '워크스페이스 보관',
			'workspace.restoreEntry' => '워크스페이스 복원',
			'workspace.archiveTitle' => '워크스페이스 보관',
			'workspace.archiveDesc' => '보관 후 전원 읽기 전용이 됩니다(쓰기 작업은 서버에서 거부). 언제든지 복원할 수 있습니다',
			'workspace.archiveConfirm' => '보관 확인',
			'workspace.restoreTitle' => '워크스페이스 복원',
			'workspace.restoreDesc' => '복원 후 워크스페이스는 읽기/쓰기가 다시 활성화됩니다',
			'workspace.restoreConfirm' => '복원 확인',
			'workspace.archivedBanner' => '워크스페이스가 보관되었습니다: 콘텐츠는 볼 수 있지만 쓰기 작업은 비활성화됩니다. Owner는 구성원 페이지에서 복원할 수 있습니다',
			'workspace.brandingTitle' => '워크스페이스 브랜드',
			'workspace.brandingNameLabel' => '브랜드 이름',
			'workspace.brandingLogoLabel' => 'Logo 주소',
			'workspace.brandingLogoHint' => 'https://…(워크스페이스 Logo 이미지 주소)',
			'workspace.brandingColorLabel' => '기본 색상 primaryColor',
			'workspace.brandingColorHint' => '#2474E5',
			'workspace.brandingColorHelper' => '#RRGGBB / #AARRGGBB만 지원합니다. 잘못된 값은 기본 테마 색상으로 대체됩니다',
			'workspace.brandingColorInvalid' => '기본 색상 형식이 잘못되었습니다. #RRGGBB / #AARRGGBB만 지원합니다',
			'workspace.brandingSaved' => '브랜드 설정이 저장되었습니다',
			'workspace.brandingPreview' => '기본 색상 미리보기',
			'workspace.brandingPreviewApplied' => '현재 기본 색상은 워크스페이스 안에서 적용됩니다',
			'workspace.brandingPreviewFallback' => '설정되지 않았거나 잘못된 값이면 기본 테마 색상을 사용합니다',
			'workspace.projectCreateEntry' => '새 프로젝트',
			'workspace.projectCreateTitle' => '새 프로젝트',
			'workspace.projectNameLabel' => '프로젝트 이름',
			'workspace.projectNameHint' => '예: 공식 홈페이지 리뉴얼',
			'workspace.projectNameRequired' => '프로젝트 이름은 필수입니다',
			'workspace.projectDescLabel' => '프로젝트 설명(선택)',
			'workspace.projectDescHint' => '이 프로젝트로 무엇을 전달하나요?',
			'workspace.projectSubmit' => '만들기',
			'workspace.projectCreateSuccess' => '프로젝트가 생성되었습니다',
			'workspace.projectDetailTitle' => '프로젝트 상세',
			'workspace.projectOwnerLabel' => '담당자',
			'workspace.projectStatusLabel' => '상태',
			'workspace.projectStatusActive' => '진행 중',
			'workspace.projectStatusDone' => '완료됨',
			'workspace.projectMarkDone' => '완료로 표시',
			'workspace.projectReopen' => '프로젝트 다시 열기',
			'workspace.projectStatusChanged' => '프로젝트 상태가 업데이트되었습니다',
			'workspace.projectTasksSection' => '작업',
			'workspace.taskNewEntry' => '새 작업',
			'workspace.taskFormCreateTitle' => '새 작업',
			'workspace.taskFormEditTitle' => '작업 편집',
			'workspace.taskTitleLabel' => '작업 제목',
			'workspace.taskTitleRequired' => '작업 제목은 필수입니다',
			'workspace.taskAssigneeLabel' => '담당자(워크스페이스 구성원)',
			'workspace.taskAssigneeNone' => '지정 안 함',
			'workspace.taskAssigneeRefresh' => '담당자 후보 새로 고침',
			'workspace.taskSubmitCreate' => '작업 만들기',
			'workspace.taskSubmitSave' => '저장',
			'workspace.taskCreatedToast' => '작업이 생성되었습니다',
			'workspace.taskExistingToast' => '같은 제목의 작업이 이미 있습니다. 기존 작업을 그대로 사용합니다',
			'workspace.taskUpdatedToast' => '작업이 저장되었습니다',
			'workspace.taskFilterAll' => '전체',
			'workspace.taskStatusTodo' => '할 일',
			'workspace.taskStatusDoing' => '진행 중',
			'workspace.taskStatusReview' => '검토 중',
			'workspace.taskStatusDone' => '완료됨',
			'workspace.taskAdvanceTo' => ({required Object status}) => '「${status}」 상태로 진행',
			'workspace.taskFallbackMenuTitle' => ({required Object title}) => '${title} 상태로 되돌리기…',
			'workspace.taskStatusMovedToast' => ({required Object status}) => '「${status}」 상태로 변경되었습니다',
			'workspace.taskEmptyTitle' => '아직 작업이 없습니다',
			'workspace.taskEmptySubtitle' => '4단계 상태로 실행을 추적합니다: 할 일 → 진행 중 → 검토 중 → 완료',
			'workspace.projectsLoadMore' => '더 로드',
			'workspace.projectW2SectionTitle' => '프로젝트 협업',
			'workspace.projectMembersEntry' => '구성원',
			'workspace.projectMilestonesEntry' => '마일스톤',
			'workspace.projectChannelsEntry' => '프로젝트 채널',
			'workspace.projectInsightsEntry' => '콘텐츠 집계',
			'workspace.projectNoPermission' => '권한 없음: 프로젝트 구성원, 프로젝트 담당자 또는 워크스페이스 Owner만 볼 수 있습니다',
			'workspace.projectGuestReadonly' => '게스트(Guest) 신분은 프로젝트가 읽기 전용입니다',
			'workspace.projectLoadMore' => '더 로드',
			'workspace.projectMembersTitle' => '프로젝트 구성원',
			'workspace.projectMemberEmptyTitle' => '아직 프로젝트 구성원이 없습니다',
			'workspace.projectMemberEmptySubtitle' => '프로젝트 담당자가 가입한 사용자를 이 프로젝트에 초대할 수 있습니다',
			'workspace.projectMemberInviteTitle' => '프로젝트 구성원 초대',
			'workspace.projectMemberInviteFieldHint' => '초대할 가입 사용자 ID',
			'workspace.projectMemberInviteInvalidUid' => '올바른 사용자 ID를 입력해 주세요',
			'workspace.projectMemberInviteSubmit' => '초대',
			'workspace.projectMemberInviteSuccess' => '프로젝트 구성원으로 추가되었습니다',
			'workspace.projectMemberInviteExisting' => '이 사용자는 이미 프로젝트 구성원입니다',
			'workspace.projectMemberRemoveConfirmTitle' => ({required Object name}) => '프로젝트 구성원 ${name} 제거',
			'workspace.projectMemberRemoveConfirmDesc' => '제거 후 해당 사용자는 이 프로젝트 콘텐츠에 접근할 수 없습니다(다시 초대 가능)',
			'workspace.projectMemberRemoveSubmit' => '제거',
			'workspace.projectMemberRemovedToast' => '제거되었습니다',
			'workspace.projectMemberAlreadyRemovedToast' => '해당 사용자는 이미 프로젝트 구성원이 아닙니다',
			'workspace.projectMemberTransferTitle' => ({required Object name}) => '${name}에게 프로젝트 담당자 이전',
			'workspace.projectMemberTransferDesc' => '이전 후 상대방이 이 프로젝트의 전체 관리 권한을 갖습니다',
			'workspace.projectMemberTransferConfirm' => '이전 확인',
			'workspace.projectMemberTransferDoneToast' => '프로젝트 담당자가 이전되었습니다',
			'workspace.projectMilestonesTitle' => '마일스톤',
			'workspace.projectMilestoneEmptyTitle' => '아직 마일스톤이 없습니다',
			'workspace.projectMilestoneEmptySubtitle' => '마일스톤으로 프로젝트의 핵심 지점을 표시합니다(계획됨 → 달성됨, 단방향)',
			'workspace.projectMilestoneCreateTitle' => '새 마일스톤',
			'workspace.projectMilestoneNameLabel' => '이름',
			'workspace.projectMilestoneNameRequired' => '마일스톤 이름은 필수입니다',
			'workspace.projectMilestoneDueDateLabel' => '마감일(YYYY-MM-DD, 선택)',
			'workspace.projectMilestoneDueDateInvalid' => '날짜 형식은 YYYY-MM-DD이어야 합니다',
			'workspace.projectMilestoneCreateSubmit' => '만들기',
			'workspace.projectMilestoneCreatedToast' => '마일스톤이 생성되었습니다',
			'workspace.projectMilestoneFilterAll' => '전체',
			'workspace.projectMilestoneFilterPlanned' => '계획됨',
			'workspace.projectMilestoneFilterReached' => '달성됨',
			'workspace.projectMilestoneReach' => '달성으로 표시',
			'workspace.projectMilestoneReachedToast' => '마일스톤이 달성되었습니다',
			'workspace.projectMilestoneAlreadyReachedToast' => '이 마일스톤은 이미 달성되었습니다',
			'workspace.projectMilestoneReachedHint' => '달성됨(되돌릴 수 없음)',
			'workspace.projectMilestoneDueLabel' => '마감',
			'workspace.projectChannelsTitle' => '프로젝트 채널',
			'workspace.projectChannelEmptyTitle' => '아직 연결된 채널이 없습니다',
			'workspace.projectChannelEmptySubtitle' => '워크스페이스 채널을 연결하면 고정 콘텐츠와 최근 게시물이 이 프로젝트에 집계됩니다',
			'workspace.projectChannelLinkTitle' => '연결할 채널 선택',
			'workspace.projectChannelNoCandidate' => '연결 가능한 후보 채널이 없습니다',
			'workspace.projectChannelLinkedToast' => '채널이 연결되었습니다',
			'workspace.projectChannelLinkExistingToast' => '이 채널은 이미 연결되어 있습니다',
			'workspace.projectChannelUnlinkTitle' => ({required Object name}) => '${name} 연결 해제',
			'workspace.projectChannelUnlinkDesc' => '해제 후 해당 채널의 콘텐츠는 더 이상 이 프로젝트에 집계되지 않습니다',
			'workspace.projectChannelUnlinkSubmit' => '연결 해제',
			'workspace.projectChannelUnlinkedToast' => '연결이 해제되었습니다',
			'workspace.projectInsightsTabPinned' => '고정 메시지',
			'workspace.projectInsightsTabResources' => '리소스 링크',
			'workspace.projectInsightsTabActivity' => '프로젝트 활동',
			'workspace.projectInsightsTabPosts' => '관련 게시물',
			'workspace.projectInsightsPinnedEmpty' => '연결된 채널에 고정된 콘텐츠가 없습니다',
			'workspace.projectInsightsResourcesEmpty' => '프로젝트에 리소스 링크가 없습니다',
			'workspace.projectInsightsActivityEmpty' => '프로젝트에 활동이 없습니다',
			'workspace.projectInsightsPostsEmpty' => '연결된 채널에 게시물이 없습니다',
			'workspace.projectInsightsPostAuthor' => ({required Object name}) => '${name} 게시',
			'workspace.advancedFeatures' => '고급 기능',
			'workspace.assistantEntry' => '스마트 어시스턴트',
			'workspace.comingSoon' => '곧 출시 예정',
			'workspace.createOrJoinEnterprise' => '기업 만들기 / 가입',
			'workspace.featureComingSoon' => '기능 개발 중',
			'workspace.filterDm' => '다이렉트 메시지',
			'workspace.filterEdit' => '편집',
			'workspace.filterEmptyTitle' => '일치하는 대화가 없습니다',
			'workspace.filterExternalChat' => '외부 채팅',
			'workspace.filterFlagged' => '표시됨',
			'workspace.filterInternalChat' => '내부 채팅',
			'workspace.filterMentions' => '멘션',
			'workspace.filterUnread' => '읽지 않음',
			'workspace.filterUnreadEmptyTitle' => '읽지 않은 대화가 없습니다',
			'workspace.myCard' => '내 명함',
			'workspace.orgUnverified' => '미인증',
			'workspace.recordFaceChat' => '대면 채팅 기록',
			'workspace.smartSummary' => '스마트 요약',
			'workspace.tabSchedule' => '일정',
			'workspace.tabTodo' => '할 일',
			'workspace.takeABreak' => '잠시 쉬어가세요',
			'workspace.todoEmptyTitle' => '할 일이 없습니다',
			'workspace.contentProtectedPending' => '콘텐츠가 일시적으로 숨겨져 있습니다. 재인증을 기다리는 중',
			'workspace.contentProtectedRetry' => '다시 인증',
			'workspace.contentRevoked' => '이 워크스페이스 콘텐츠에 대한 접근 권한이 없습니다',
			_ => null,
		};
	}
}
